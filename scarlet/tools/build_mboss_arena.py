#!/usr/bin/env python3
"""Boss arena (경기장) generator.

    python3 tools/build_mboss_arena.py

Writes F:mboss/arena/** (F = data/rlk/function) from tools/mboss_registry.json "arenas": centre (cx, cy, cz), stand height
cy, a disc of radius r (block-centre test), walkable radius walk. Every entry whose theme module
tools/mboss_arena_<theme>.py exists gets sliced jobs (one slice per tick, #mbArBuild = slices left, rlk:mboss arjob):
  arena/<aid>/ensure   1 when built in its default look (stamp built_<aid> = "<aid>@<ver>:<looks[0]>", sentinel) and
                       loaded; else fail, and a build / look / verify job runs (one job at a time)
  arena/<aid>/build    start a full build job (s/<i> slices, done); rebuild = drop the stamp + build
  arena/<aid>/look/<look>  start a look job (l/<look>/<i> slices: the theme's look_lines(look) or the cell diff)
  arena/job_tick (the scheduler), arena/abort (drop the running job)
An arena whose theme module is missing gets stub functions (ensure stamps "<aid>@0:stub" and returns 1). emit(aid) gives
the command lists without writing. Run the functions with "in minecraft:overworld" (callers do).
"""
import mboss_lib as L

REG = L.load_registry()


def spans(cells):
    """Row spans [(z, x0, x1, block)] from {(x, z): block} at one y."""
    out = []
    rows = {}
    for (x, z), b in cells.items():
        rows.setdefault(z, []).append((x, b))
    for z in sorted(rows):
        row = sorted(rows[z])
        start, prev, cur = row[0][0], row[0][0], row[0][1]
        for x, b in row[1:]:
            if x == prev + 1 and b == cur:
                prev = x
                continue
            out.append((z, start, prev, cur))
            start, prev, cur = x, x, b
        out.append((z, start, prev, cur))
    return out


# =============================================================================================
# The arenas (arenas{}): sliced builds, looks, stamps
MAX_SLICES, MAX_FILL, MAX_CMDS = 40, 32768, 8000


def _vol(b):
    (x0, y0, z0), (x1, y1, z1) = b
    return (x1 - x0 + 1) * (y1 - y0 + 1) * (z1 - z0 + 1)


def _span_lines(cells):
    """Row spans of {(x, y, z): block} (y ascending, z ascending, x runs of equal blocks): fill / setblock ... strict."""
    by_y = {}
    for (x, y, z), b in cells.items():
        by_y.setdefault(y, {})[(x, z)] = b
    lines = []
    for y in sorted(by_y):
        for z, xa, xb, b in spans(by_y[y]):
            if xa == xb:
                lines.append(f'setblock {xa} {y} {z} {b} strict')
            else:
                lines.append(f'fill {xa} {y} {z} {xb} {y} {z} {b} strict')
    return lines


def _in(c, b):
    (x0, y0, z0), (x1, y1, z1) = b
    return x0 <= c[0] <= x1 and y0 <= c[1] <= y1 and z0 <= c[2] <= z1


def emit(aid, reg=None):
    """{'build': [[cmd]], 'looks': {look: [[cmd]]}} of an arena with a theme module (no file writes): build slices (air + row
    spans, the last one with the theme's after_build() commands; the done call is added by the writer), look jobs (the theme's look_lines or the cell diff against looks[0],
    grouped by the slices() boxes)."""
    reg = reg or REG
    a = reg['arenas'][aid]
    th = L.theme_module(a['theme'])
    assert th is not None, f'{aid}: theme module mboss_arena_{a["theme"]} missing'
    assert th.THEME == a['theme'] and th.AID == aid, (th.THEME, th.AID)
    for k, v in getattr(th, 'CHECK', {}).items():
        assert a[k] == v, f'{aid}: registry {k} {a[k]} != theme CHECK {v}'
    bx = a['box']
    box = ((bx['x0'], bx['y0'], bx['z0']), (bx['x1'], bx['y1'], bx['z1']))
    sl = th.slices()
    assert 1 <= len(sl) <= MAX_SLICES, f'{aid}: {len(sl)} slices'
    assert sum(_vol(b) for b in sl) == _vol(box), f'{aid}: the slices do not cover the box'
    for i, b in enumerate(sl):
        assert _vol(b) <= MAX_FILL, f'{aid}: slice {i} has {_vol(b)} blocks'
        assert _in(b[0], box) and _in(b[1], box), f'{aid}: slice {i} outside the box'
        for j in range(i):
            o = sl[j]
            assert any(b[1][k] < o[0][k] or o[1][k] < b[0][k] for k in range(3)), f'{aid}: slices {j} and {i} overlap'
    looks = a['looks']
    lay0 = th.arena_layout(looks[0])
    for c in lay0:
        assert _in(c, box), f'{aid}: block {c} outside the box'
    (sx, sy, sz), sb = th.SENTINEL
    assert lay0.get((sx, sy, sz)) == sb, f'{aid}: the sentinel is not in the default layout'
    build = []
    for i, b in enumerate(sl):
        (x0, y0, z0), (x1, y1, z1) = b
        cmds = [f'fill {x0} {y0} {z0} {x1} {y1} {z1} minecraft:air strict']
        cmds += _span_lines({c: v for c, v in lay0.items() if _in(c, b)})
        if i == len(sl) - 1 and hasattr(th, 'after_build'):
            cmds += th.after_build()
        assert len(cmds) <= MAX_CMDS, f'{aid}: build slice {i} has {len(cmds)} commands'
        build.append(cmds)
    out_looks = {}
    for look in looks:
        if len(looks) == 1:
            break
        if hasattr(th, 'look_lines'):
            groups = [list(g) for g in th.look_lines(look)]
        else:
            lay = th.arena_layout(look)
            diff = {c for c in set(lay) | set(lay0) if lay.get(c) != lay0.get(c)}
            if look == looks[0]:
                # the default look from any other look: every cell any other look changes, back to the default
                diff = set()
                for other in looks[1:]:
                    lo = th.arena_layout(other)
                    diff |= {c for c in set(lo) | set(lay0) if lo.get(c) != lay0.get(c)}
            groups = []
            for b in sl:
                cells = {c: lay.get(c, 'minecraft:air') for c in diff if _in(c, b)}
                if cells:
                    groups.append(_span_lines(cells))
        assert 1 <= len(groups) <= MAX_SLICES, f'{aid}: look {look} has {len(groups)} slices'
        for g in groups:
            assert len(g) <= MAX_CMDS
            for cmd in g:
                if cmd.startswith('fill '):
                    t = cmd.split()
                    v = (abs(int(t[4]) - int(t[1])) + 1) * (abs(int(t[5]) - int(t[2])) + 1) * (abs(int(t[6]) - int(t[3])) + 1)
                    assert v <= MAX_FILL, f'{aid}: look {look} fill of {v} blocks'
        out_looks[look] = groups
    return {'build': build, 'looks': out_looks}


def write_arenas(out):
    """Every arenas{} entry: real sliced functions when its theme module exists, else the stub set."""
    real = []
    for aid, a in L.arenas(REG):
        P = f'mboss/arena/{aid}/'
        F = f'rlk:mboss/arena/{aid}/'
        ver, look0 = a['ver'], a['looks'][0]
        stamp0 = f'{aid}@{ver}:{look0}'
        if L.theme_module(a['theme']) is None:
            print(f'WARN theme {a["theme"]} missing: stub arena {aid}')
            out.write(P + 'ensure', [f'# STUB (theme module tools/mboss_arena_{a["theme"]}.py missing): nothing is built; the stamp says so.',
                                     f'data modify storage rlk:mboss built_{aid} set value "{aid}@0:stub"',
                                     f'data modify storage rlk:mboss look_{aid} set value "{look0}"', 'return 1'])
            for fn in ('build', 'done'):
                out.write(P + fn, [f'# STUB (theme module tools/mboss_arena_{a["theme"]}.py missing): no-op.'])
            out.write(P + 'rebuild', [f'# STUB (theme module tools/mboss_arena_{a["theme"]}.py missing): nothing is built; outside a fight the',
                                      '# forceload goes again.',
                                      f'execute unless score #spOn mb matches 1 unless score #mbLive mb matches 1 run function rlk:mboss/ar/{aid}/fl_off'])
            continue
        real.append((aid, a))
        th = L.theme_module(a['theme'])
        (sx, sy, sz), sb = th.SENTINEL
        em = emit(aid)
        n = len(em['build'])
        others = a['looks'][1:]
        bx = a['box']
        for i, cmds in enumerate(em['build']):
            tail = [f'function {F}done with storage rlk:mboss arjob'] if i == n - 1 else []
            out.write(P + f's/{i}', [f'# GENERATED build slice {i + 1}/{n} of {aid} (in minecraft:overworld, the box loaded).'] + cmds + tail)
        out.write(P + 'ensure', [
            f'# 1 when no arena job runs, the box of {aid} is loaded, the stamp is "{stamp0}" and the sentinel is right.',
            '# Otherwise fail, after making sure a job runs: a wrong / missing version -> build; the right version in another',
            '# look -> the default look job; built but not loaded -> a verify job (waits for the chunks). While another',
            "# arena's job runs nothing starts. Run in minecraft:overworld.",
            'execute if score #mbArBuild mb matches 1.. run return fail',
            f'execute unless data storage rlk:mboss {{built_{aid}:"{stamp0}"}} run function {F}restore',
            f'execute unless data storage rlk:mboss {{built_{aid}:"{stamp0}"}} run return fail',
            f'execute unless function rlk:mboss/ar/{aid}/loaded run function {F}verify',
            'execute if score #mbArBuild mb matches 1.. run return fail',
            f'execute unless block {sx} {sy} {sz} {sb} run function {F}build',
            'execute if score #mbArBuild mb matches 1.. run return fail',
            'return 1'])
        out.write(P + 'restore', [f'# The stamp of {aid} is not the default look: the right version in another look -> the look job back to',
                                  f'# "{look0}"; anything else (no stamp, an old version, a stub) -> a full build.']
                  + [f'execute if data storage rlk:mboss {{built_{aid}:"{aid}@{ver}:{lk}"}} run return run function {F}look/{look0}' for lk in others]
                  + [f'function {F}build'])
        def start(kind, look, nsl):
            return [f'execute if score #mbArBuild mb matches 1.. run return fail',
                    f'data modify storage rlk:mboss arjob set value {{aid:"{aid}",kind:"{kind}",look:"{look}",i:0,n:{nsl},wait:0}}',
                    f'scoreboard players set #mbArBuild mb {nsl}',
                    'schedule function rlk:mboss/arena/job_tick 1t replace']
        # look_<aid>: the look the arena shows, or the one a running job turns it into (set when a build or
        # look job starts, kept by done; gone after an abort), so a module reads it during a job too
        setlook = lambda lk: f'data modify storage rlk:mboss look_{aid} set value "{lk}"'
        out.write(P + 'build', [f'# Start a full build job of {aid} ({n} slices, one per tick; the stamp goes until done; look_{aid} = "{look0}").']
                  + start('build', look0, n)[:1] + [f'data remove storage rlk:mboss built_{aid}'] + start('build', look0, n)[1:]
                  + [setlook(look0)])
        out.write(P + 'rebuild', [f'# Dev / test: drop the stamp of {aid} and build it again (a running job of another arena blocks it).',
                                  f'execute if score #mbArBuild mb matches 1.. run return fail', f'data remove storage rlk:mboss built_{aid}',
                                  f'function {F}build'])
        out.write(P + 'verify', [f'# The stamp of {aid} is right but the box is not loaded: a 1-slice job that waits for the chunks, then checks',
                                 '# the sentinel (done -> stamp kept; wrong -> a full build).'] + start('verify', look0, 1))
        # outside a fight a finished job releases the forceload it needed; a special start in progress (#spOn mb 1,
        # mboss/sp/start .. sp/won) counts as a fight, and its forceload stays (mboss/cleanup releases it)
        idle = 'unless score #spOn mb matches 1 unless score #mbLive mb matches 1'
        out.write(P + 'vdone', [f'# Verify job of {aid}: the chunks are loaded. Outside a fight, the forceload goes when nothing is rebuilt.',
                                'scoreboard players set #mbArBuild mb 0', 'data remove storage rlk:mboss arjob',
                                f'execute unless block {sx} {sy} {sz} {sb} run function {F}build',
                                f'execute if score #mbArBuild mb matches 0 {idle} run function rlk:mboss/ar/{aid}/fl_off'])
        out.write(P + 'done', [f'# (macro arjob) The last slice of a job of {aid}: the stamp of the look just built, the sentinel check (a wrong',
                               '# sentinel restarts one full build: #arRedo). Outside a fight the forceload goes once it is built.',
                               'scoreboard players set #mbArBuild mb 0',
                               'data remove storage rlk:mboss arjob',
                               f'$data modify storage rlk:mboss built_{aid} set value "{aid}@{ver}:$(look)"',
                               f'$data modify storage rlk:mboss look_{aid} set value "$(look)"',
                               'scoreboard players set #arOk mb 0',
                               f'execute if block {sx} {sy} {sz} {sb} run scoreboard players set #arOk mb 1',
                               f'execute if score #arOk mb matches 1 {idle} run function rlk:mboss/ar/{aid}/fl_off',
                               'execute if score #arOk mb matches 1 run return run scoreboard players set #arRedo mb 0',
                               f'data remove storage rlk:mboss built_{aid}',
                               'execute if score #arRedo mb matches 1 run return run scoreboard players set #arRedo mb 0',
                               'scoreboard players set #arRedo mb 1',
                               f'function {F}build'])
        for look, groups in em['looks'].items():
            m = len(groups)
            out.write(P + f'look/{look}', [f'# Start the look job "{look}" of {aid} ({m} slices; the stamp goes until done stamps "{aid}@{ver}:{look}";',
                                           f'# look_{aid} = "{look}" from now on).',
                                           'execute if score #mbArBuild mb matches 1.. run return fail',
                                           f'data remove storage rlk:mboss built_{aid}'] + start('look', look, m)[1:] + [setlook(look)])
            for i, cmds in enumerate(groups):
                tail = [f'function {F}done with storage rlk:mboss arjob'] if i == m - 1 else []
                out.write(P + f'l/{look}/{i}', [f'# GENERATED look slice {i + 1}/{m} of {aid} -> {look}.'] + cmds + tail)
        # job tick of this arena: wait for the chunks (<= 200 t, then abort), else the next slice
        tick = [f'# @s = the server (arena/job_tick), in minecraft:overworld: one step of the running job of {aid}.',
                f'execute unless function rlk:mboss/ar/{aid}/loaded run return run function {F}wait',
                'data modify storage rlk:mboss arjob.wait set value 0',
                f'execute if data storage rlk:mboss arjob{{kind:"verify"}} run return run function {F}vdone',
                'execute store result score #arI mb run data get storage rlk:mboss arjob.i',
                'scoreboard players remove #mbArBuild mb 1',
                'execute store result storage rlk:mboss arjob.i int 1 run scoreboard players add #arI mb 1',
                'scoreboard players remove #arI mb 1']
        tick += [f'execute if data storage rlk:mboss arjob{{kind:"build"}} if score #arI mb matches {i} run function {F}s/{i}' for i in range(n)]
        for look, groups in em['looks'].items():
            tick += [f'execute if data storage rlk:mboss arjob{{kind:"look",look:"{look}"}} if score #arI mb matches {i} run function {F}l/{look}/{i}'
                     for i in range(len(groups))]
        out.write(P + 'tick', tick)
        out.write(P + 'wait', [f'# The box of {aid} is not loaded yet: wait (forceloaded chunks load within a few ticks); 200 t -> abort.',
                               'execute store result score #arW mb run data get storage rlk:mboss arjob.wait',
                               'scoreboard players add #arW mb 1',
                               'execute store result storage rlk:mboss arjob.wait int 1 run scoreboard players get #arW mb',
                               'execute if score #arW mb matches 200.. run function rlk:mboss/arena/abort'])
    out.write('mboss/arena/job_tick', ['# The one running arena job (rlk:mboss arjob, #mbArBuild = slices left): one step per tick, re-scheduled while',
                                       '# it runs (mboss/init re-arms it after /reload).',
                                       'execute unless score #mbArBuild mb matches 1.. run return run data remove storage rlk:mboss arjob']
              + [f'execute if data storage rlk:mboss arjob{{aid:"{aid}"}} in minecraft:overworld run function rlk:mboss/arena/{aid}/tick' for aid, _ in real]
              + ['execute unless data storage rlk:mboss arjob run scoreboard players set #mbArBuild mb 0',
                 'execute if score #mbArBuild mb matches 1.. run schedule function rlk:mboss/arena/job_tick 1t replace'])
    out.write('mboss/arena/abort', ['# Drop the running arena job (uninstall, a 200-t chunk wait): no job, the half-built arena loses its stamp',
                                    '# and its look record (look_<aid>: a half-swapped look is no look).']
              + [f'execute if data storage rlk:mboss arjob{{aid:"{aid}"}} run data remove storage rlk:mboss built_{aid}' for aid, _ in real]
              + [f'execute if data storage rlk:mboss arjob{{aid:"{aid}"}} run data remove storage rlk:mboss look_{aid}' for aid, _ in real]
              + ['scoreboard players set #mbArBuild mb 0', 'data remove storage rlk:mboss arjob', 'schedule clear rlk:mboss/arena/job_tick'])
    return real


def main():
    out = L.Out(owned_dirs=['mboss/arena'])
    real = write_arenas(out)
    removed = out.clean()
    print(f'mboss arena: {", ".join(aid for aid, _ in real) or "none built"}; {removed} stale removed.')


if __name__ == '__main__':
    main()
