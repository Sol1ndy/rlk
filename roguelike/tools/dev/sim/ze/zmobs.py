#!/usr/bin/env python3
"""zmobs.py (round Z, lane ZM): the per-mob, per-tick cost of the custom mobs (`cm/**`), kind by kind, and the before /
after trace of the same fights. Built on lane ZE's simulator (zsim.py / zworld.py / zprofile.py / ztrace.py).

  python3 zmobs.py prof  <roguelike> [--kinds sw,ar,..] [--n 6] [--ticks 160] [--json out.json] [--top 14]
      a room of a run (the first zone, no wave), then for every kind: n mobs from `rlk:cm/test {t:<kind>}` in a ring around
      the body, 1 000 000 HP, a player who faces the nearest one, walks at it and clicks every 9 ticks. Printed per kind:
      the cost of ONE mob for ONE tick (the row minus the same room without mobs, over n) by cost kind, an estimate in
      microseconds from the real server's unit costs (z_prof.md section 3), and the dearest functions.
  python3 zmobs.py trace <roguelike A> <roguelike B> [--kinds ..] [--n 4] [--ticks 220] [--skip a,b] [--jobs 3]
      the same kind scenarios on two trees compared tick for tick like ztrace.py (entities, scores, storage, output, schedule,
      blocks); in the second half the mobs' own health is set low so that they die (corpse, clean-up, drops).

Kinds: chapter 1 sw ar fm im sh cn, chapter 2 ns sl ss sp dr kr nj cc ci, chapter 3 fu em sb cw cs rv pc; `mix1` `mix2` `mix3`
= one of each of a chapter (crowd effects between kinds: the drummer's haste, the healer).
"""
import collections
import json
import math
import subprocess
import sys
import threading
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import zsim  # noqa: E402
from zworld import Meter, new_world, start_run, click, body, pctx, face  # noqa: E402

CH1 = ['sw', 'ar', 'fm', 'im', 'sh', 'cn']
CH2 = ['ns', 'sl', 'ss', 'sp', 'dr', 'kr', 'nj', 'cc', 'ci']
CH3 = ['fu', 'em', 'sb', 'cw', 'cs', 'rv', 'pc']
ALL = CH1 + CH2 + CH3
MIX = {'mix1': CH1, 'mix2': CH2, 'mix3': CH3}
LIVING = ('husk', 'zombie', 'mannequin', 'skeleton', 'vindicator', 'pillager', 'slime', 'silverfish', 'armor_stand', 'wolf',
          'iron_golem')
# microseconds per unit, from the real 26.3 server (z_prof.md 3). An estimate for ranking, not a measurement.
US = {'cmds': 1.3, 'visits': 0.018, 'near': 0.5, 'nbt_r_mob': 33.0, 'nbt_r_disp': 12.0, 'nbt_r_other': 2.3, 'nbt_w_mob': 40.0,
      'nbt_w_disp': 16.0, 'nbt_w_other': 3.0, 'tp': 3.5, 'macro_new': 10.0, 'particle': 3.0, 'sound': 3.0, 'summon': 15.0}
KEYS = ('cmds', 'scans', 'visits', 'near', 'nbt_r_mob', 'nbt_r_disp', 'nbt_r_other', 'nbt_w_mob', 'nbt_w_disp', 'nbt_w_other',
        'nbt_wc', 'macro', 'macro_new', 'tp', 'pkt', 'particle', 'sound', 'summon', 'kill')


def _patch():
    """Count entity NBT traffic by what is serialised: a living mob (33 us), a display (12-18), a marker / interaction."""
    if getattr(zsim.ZSim, '_zm', False):
        return
    old = zsim.ZSim._nbt_touch

    def touch(self, e, write=False):
        old(self, e, write)
        if e is None or e.etype == 'player':
            return
        cls = 'mob' if e.etype in LIVING else ('disp' if e.etype in zsim.DISPLAYS else 'other')
        self.bump(('nbt_w_' if write else 'nbt_r_') + cls)
    zsim.ZSim._nbt_touch = touch
    zsim.ZSim._zm = True


def est(c):
    return sum(c.get(k, 0) * v for k, v in US.items())


def cmobs(s):
    return [e for e in s.ents if e.alive and 'rlk_cmb' in e.tags]


def fighter(period=9):
    def before(s, k):
        ms = cmobs(s)
        b = body(s)
        if ms:
            tgt = min(ms, key=lambda e: math.dist(e.pos, b.pos))
            face(s, tgt.pos)
            s.inputs = {'f'} if math.dist(tgt.pos, b.pos) > 2.2 else set()
        else:
            s.inputs = set()
        if k % period == 0:
            click(s)
        P = ('e', s.player.id)                  # the scripted player does not dodge: keep it alive between ticks
        if (s.sc(P, 'curHealth') or 0) * 2 < (s.sc(P, 'maxHealth') or 0):
            s.setsc(P, 'curHealth', s.sc(P, 'maxHealth'))
    return before


def room(dp):
    _patch()
    s = new_world(dp)
    start_run(s)
    s.errors.clear()
    return s


def spawn(s, kinds, n, hp=1000000):
    """n mobs per kind from the game's own test command, in a ring of 5 blocks around the body (the command spawns 5 blocks
    ahead of where the player looks)."""
    k = 0
    tot = n * len(kinds)
    for kind in kinds:
        for _ in range(n):
            s.player.rot[0] = (360.0 * k / tot + 180) % 360 - 180
            s.call('rlk:cm/test', pctx(s), {'t': kind})
            k += 1
    for _ in range(4):
        s.tick()
    if hp:
        for e in cmobs(s):
            s.setsc(('e', e.id), 'mhpM', hp)
            s.setsc(('e', e.id), 'mhpC', hp)
    return len(cmobs(s))


def clear(s):
    for e in cmobs(s):
        s.kill_ent(e)
    for _ in range(40):
        s.tick()


def kinds_of(names):
    out = []
    for k in names:
        out.append((k, MIX[k] if k in MIX else [k]))
    return out


def totals(m):
    n = len(m.rows)
    t = collections.Counter()
    for r in m.rows:
        t.update(r)
    return {k: t[k] / n for k in set(t) | set(KEYS)}


def prof(dp, names, n, ticks, top, out):
    s = room(dp)
    base = totals(Meter(s).run(60, fighter()))
    res = {'base': base}
    print(f'room without mobs: cmds {base["cmds"]:.0f}, est {est(base):.0f} us a tick')
    hdr = ('kind', 'mobs', 'ents/mob', 'cmds', 'scans', 'visits', 'near', 'nbtR mob', 'nbtR disp', 'nbtW disp', 'nbtW chg', 'macro new',
           'tp', 'pkt', 'est us')
    print('| ' + ' | '.join(hdr) + ' |')
    print('|' + '---|' * len(hdr))
    for name, kinds in kinds_of(names):
        e0 = len(s.ents)
        got = spawn(s, kinds, n if len(kinds) == 1 else 1)
        if not got:
            print(f'| {name} | 0 | (nothing spawned) |')
            continue
        for _ in range(20):
            s.tick()
        s.errors.clear()
        epm = (len(s.ents) - e0) / got
        m = Meter(s).run(ticks, fighter())
        t = totals(m)
        per = {k: (t.get(k, 0) - base.get(k, 0)) / got for k in KEYS}
        fn = []
        for f, c in m.fcost.items():
            cc = dict(c)
            cc['cmds'] = m.selfc[f]
            u = est(cc) / len(m.rows) / got
            if f.startswith('rlk:cm/') and u > 0.5:
                fn.append((f[4:], u, {k: round(cc.get(k, 0) / len(m.rows) / got, 2) for k in KEYS if cc.get(k)}))
        for f in m.selfc:
            if f.startswith('rlk:cm/') and f not in m.fcost:
                u = m.selfc[f] * US['cmds'] / len(m.rows) / got
                if u > 0.5:
                    fn.append((f[4:], u, {'cmds': round(m.selfc[f] / len(m.rows) / got, 2)}))
        fn.sort(key=lambda x: -x[1])
        cm_us = sum(x[1] for x in fn)
        res[name] = {'mobs': got, 'ents_per_mob': epm, 'per': per, 'est': est(per), 'cm_est': cm_us, 'fn': fn[:40],
                     'errors': [(str(a), b) for a, b in s.errors.most_common(6)]}
        print(f'| {name} | {got} | {epm:.1f} | {per["cmds"]:.0f} | {per["scans"]:.1f} | {per["visits"]:.0f} | {per["near"]:.1f} | '
              f'{per["nbt_r_mob"]:.2f} | {per["nbt_r_disp"]:.2f} | {per["nbt_w_disp"]:.2f} | {per["nbt_wc"]:.2f} | '
              f'{per["macro_new"]:.2f} | {per["tp"]:.1f} | {per["pkt"]:.1f} | {est(per):.0f} (cm {cm_us:.0f}) |', flush=True)
        for f, u, c in fn[:top]:
            print(f'    {u:6.1f} us  {f}  {c}')
        if s.errors:
            print('    sim errors:', s.errors.most_common(4))
        clear(s)
    if out:
        Path(out).write_text(json.dumps(res, ensure_ascii=False, indent=1), encoding='utf-8')


# ------------------------------------------------------------------ trace
def script(s, ticks):
    """The scripted fight of a trace: the player attacks every 5 ticks; at a quarter the first brain is carried 12 blocks away
    in one tick (as a pull or a teleport would: the rig is then not near its brain); from the half on the mobs have 1 HP and
    die one after another (corpse, clean-up, drops)."""
    f = fighter(5)
    for k in range(ticks):
        ms = cmobs(s)
        if k == ticks // 4 and ms:
            e = ms[0]
            e.pos = [e.pos[0] + 12.0, e.pos[1], e.pos[2]]
            s._carry(e)
        if k == ticks // 2:
            for e in ms:
                s.setsc(('e', e.id), 'mhpC', 1)
        f(s, k)
        s.tick()


def trace_child(dp, name, n, ticks, skip, out):
    import ztrace
    objs, pairs = ztrace.skipper(skip)
    kinds = dict(kinds_of([name]))[name]
    s = room(dp)
    digs = []

    def hook(s_):
        s_.trace_out = True
        digs.append(ztrace.digest(s_, objs, pairs))
    zsim.TICK_HOOKS[:] = [hook]
    n0 = spawn(s, kinds, n if len(kinds) == 1 else 1, hp=4000)
    script(s, ticks)
    zsim.TICK_HOOKS[:] = []
    json.dump({'dig': digs, 'cmds': s.n, 'errors': [(str(a), b) for a, b in s.errors.most_common(5)], 'mobs': [n0, len(cmobs(s))]},
              open(out, 'w'))


def trace_full(dp, name, n, ticks, skip, stop):
    import ztrace
    objs, pairs = ztrace.skipper(skip)
    kinds = dict(kinds_of([name]))[name]
    s = room(dp)
    box = {}
    cnt = [0]

    class Stop(Exception):
        pass

    def hook(s_):
        s_.trace_out = True
        if cnt[0] == stop:
            box['st'] = ztrace.digest(s_, objs, pairs, full=True)
            raise Stop()
        cnt[0] += 1
    zsim.TICK_HOOKS[:] = [hook]
    try:
        spawn(s, kinds, n if len(kinds) == 1 else 1, hp=4000)
        script(s, ticks)
    except Stop:
        pass
    zsim.TICK_HOOKS[:] = []
    return box.get('st')


def trace(A, B, names, n, ticks, skip, jobs):
    import tempfile
    import ztrace
    tmp = Path(tempfile.mkdtemp(prefix='zmtrace'))
    todo = []
    for nm in names:
        for side, dp in (('A', A), ('B', B)):
            o = tmp / f'{side}_{nm}.json'
            todo.append((nm, side, o, [sys.executable, str(Path(__file__).resolve()), 'child', dp, nm, str(n), str(ticks),
                                       ','.join(skip), str(o)]))
    running, fails = [], 0
    while todo or running:
        while todo and len(running) < jobs:
            nm, side, o, cmd = todo.pop(0)
            running.append((nm, side, subprocess.Popen(cmd, stdout=subprocess.DEVNULL)))
        nm, side, p = running.pop(0)
        if p.wait() != 0:
            print(f'child {side} {nm} failed')
            fails += 1
    if fails:
        return 2
    bad = 0
    for nm in names:
        ra, rb = json.load(open(tmp / f'A_{nm}.json')), json.load(open(tmp / f'B_{nm}.json'))
        da, db = ra['dig'], rb['dig']
        first = next((k for k in range(min(len(da), len(db))) if da[k] != db[k]), None)
        if first is None and len(da) != len(db):
            first = min(len(da), len(db))
        if first is None:
            print(f'ok   {nm}: {len(da)} ticks equal; commands {ra["cmds"]} -> {rb["cmds"]} '
                  f'({(rb["cmds"] - ra["cmds"]) * 100.0 / max(1, ra["cmds"]):+.1f} %); brains {ra["mobs"][0]} -> {ra["mobs"][1]} left'
                  + (f'  sim errors {ra["errors"][:2]}' if ra['errors'] else ''))
            continue
        bad += 1
        which = [ztrace.PARTS[i] for i in range(len(ztrace.PARTS)) if first < len(da) and first < len(db) and da[first][i] != db[first][i]]
        print(f'DIFF {nm}: first different tick {first} of {len(da)} / {len(db)} ({", ".join(which) or "length"})')
        sa, sb = trace_full(A, nm, n, ticks, skip, first), trace_full(B, nm, n, ticks, skip, first)
        if sa and sb:
            ztrace.diff_states(sa, sb)
    print('TRACE', 'EQUAL' if not bad else f'DIFFERENT in {bad} kind(s)')
    return 1 if bad else 0


def main():
    a = sys.argv[1:]
    mode = a[0]
    if mode == 'child':
        _patch()
        trace_child(a[1], a[2], int(a[3]), int(a[4]), [x for x in a[5].split(',') if x], a[6])
        return 0
    opt = {'--kinds': ','.join(ALL), '--n': None, '--ticks': None, '--json': None, '--top': '14', '--skip': '', '--jobs': '3'}
    pos = []
    a = a[1:]
    while a:
        if a[0] in opt:
            opt[a[0]] = a[1]
            a = a[2:]
        else:
            pos.append(a[0])
            a = a[1:]
    names = opt['--kinds'].split(',')
    if mode == 'prof':
        prof(pos[0], names, int(opt['--n'] or 6), int(opt['--ticks'] or 160), int(opt['--top']), opt['--json'])
        return 0
    if mode == 'trace':
        return trace(pos[0], pos[1], names, int(opt['--n'] or 4), int(opt['--ticks'] or 220), [x for x in opt['--skip'].split(',') if x],
                     int(opt['--jobs']))
    print(__doc__)
    return 2


if __name__ == '__main__':
    box = []
    t = threading.Thread(target=lambda: box.append(main()))
    t.start()
    t.join()
    sys.exit(box[0] if box else 3)
