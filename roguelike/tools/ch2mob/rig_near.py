"""Round Z (lane ZM): the every-tick path of the chapter 2 / 3 display rigs, made cheaper with the same result.
A pass over the Writer's files after every module has written (build_ch2_mobs.py, build_ch3_mobs.py), so the modules keep
the text they have always produced; the chapter-1 rigs get the same from tools/cm_rig_near.mjs.

Swarm rigs (ns sl ss sp dr / fu em sb cw): the tick already finds its root part within 6 blocks and the other parts at the
root, but every later selector on the working tag (`rlk_c2this` / `rlk_c3this`: keep-alive mark, move, flash, pose, untag,
the 48-tick count) walked every loaded entity. All tagged parts are within 6.01 blocks of the function's place, so those
selectors get `distance=..7`: the same entities, found in the brain's own entity sections.

Elite rigs (kr nj cc ci / cs rv pc): rig/select walked every loaded entity twice (untag, tag by cmId) and the tick walked
them again for the count, the mark, the move, the flash, the pose and the untag. rig/near looks within R blocks of the
brain (the parts were moved onto it in the previous tick); when the whole rig is not there (a dash or teleport farther than
R in one tick, a missing part, /reload) rig/far runs the old whole-world select, count and rebuild and puts the parts on
the brain - rig/face does that in every state anyway - so that the rest of the tick finds them near. The legacy rig/select
stays for hurt / die / death_tick / rebuild.
"""
import re

R = 8          # elites: the rig is looked for within R blocks of the brain
RS = 7         # swarm: every tagged part is within 6.01 blocks


MOVED = re.compile(r' at @s | at @e\[| positioned | summon ')      # another place inside the function: `distance=` would measure from there


def _second_place(text, tag):
    """True when some command uses the working tag after it has moved to another place (`at @s` once the brain has been
    carried in the same tick, …): `distance=` would then be measured from that place, where the parts are not."""
    for line in text.split('\n'):
        if line.startswith('#'):
            continue
        m = MOVED.search(line)
        if m and tag in line[m.end():]:
            return True
    return False


def _swarm(files, ns, ids):
    tag = f'@e[tag=rlk_{ns}this'
    # a tick that works from a second place (sb: `at @s` after the brain has surfaced elsewhere in the same tick) keeps its
    # whole-world selectors, and then so does the frozen function every kind of the chapter shares
    keep = [i for i in ids if _second_place(files[f'cm/{i}/rig/tick'], tag)]
    ids = [i for i in ids if i not in keep]
    pat = re.compile(r'cm/(%s)/rig/(tick|check|pose/[^/]+)' % '|'.join(ids))
    n = 0
    for path in list(files):
        if pat.fullmatch(path) or (path == f'cm/{ns}/rig_frozen' and not keep):
            t = files[path]
            if tag in t:
                files[path] = t.replace(tag, f'{tag},distance=..{RS}')
                n += 1
    return n


def _elite(files, m):
    this = f'rlk_{m}_this'
    tick = files[f'cm/{m}/rig/tick']
    c = re.search(r'execute unless score #c2n tmp matches (\d+) run function rlk:cm/%s/rig/rebuild\n' % m, tick)
    if not c:
        raise RuntimeError(f'rig_near: no part count in cm/{m}/rig/tick')
    n = c.group(1)
    sel = (f'function rlk:cm/{m}/rig/select\n'
           f'execute store result score #c2n tmp if entity @e[tag={this}]\n'
           f'execute unless score #c2n tmp matches {n} run function rlk:cm/{m}/rig/rebuild\n')
    if tick.count(sel) != 1:
        raise RuntimeError(f'rig_near: select block of cm/{m}/rig/tick not found')
    face = files[f'cm/{m}/rig/face']
    moves = [l for l in face.split('\n') if l.endswith(f'as @e[tag={this}] run tp @s ~ ~ ~ ~ 0')]
    if not moves or not (len(moves) == 1 and moves[0].startswith('execute facing ') or len(moves) == 2):
        raise RuntimeError(f'rig_near: cm/{m}/rig/face does not move every part in every state')
    for rel in ('tick', 'face', 'frozen'):
        if _second_place(files[f'cm/{m}/rig/{rel}'], f'@e[tag=rlk_{m}_this'):
            raise RuntimeError(f'rig_near: cm/{m}/rig/{rel} works from a second place; its selectors cannot be bounded')
    files[f'cm/{m}/rig/tick'] = tick.replace(sel, f'function rlk:cm/{m}/rig/near\n')
    tag = f'@e[tag={this}'
    for path in list(files):
        if path in (f'cm/{m}/rig/tick', f'cm/{m}/rig/face', f'cm/{m}/rig/frozen') or path.startswith(f'cm/{m}/rig/pose/'):
            files[path] = files[path].replace(tag, f'{tag},distance=..{R}')
    files[f'cm/{m}/rig/near'] = '\n'.join([
        f'# round Z: this brain\'s rig, looked for within {R} blocks only (tools/ch2mob/rig_near.py). Not all there -> rig/far',
        'scoreboard players operation #c2r tmp = @s cmId',
        f'execute as @e[tag=rlk_{m}_rig,distance=..{R}] if score @s cmId = #c2r tmp run tag @s add {this}',
        f'execute store result score #c2n tmp if entity @e[tag={this},distance=..{R}]',
        f'execute unless score #c2n tmp matches {n} run function rlk:cm/{m}/rig/far']) + '\n'
    files[f'cm/{m}/rig/far'] = '\n'.join([
        f'# round Z: the rig is not whole within {R} blocks (the brain went far in one tick, a part is missing, /reload): the',
        '# whole-world select, count and rebuild as before, then the parts onto the brain (rig/face moves them there anyway)',
        f'function rlk:cm/{m}/rig/select',
        f'execute store result score #c2n tmp if entity @e[tag={this}]',
        f'execute unless score #c2n tmp matches {n} run function rlk:cm/{m}/rig/rebuild',
        f'tp @e[tag={this}] ~ ~ ~']) + '\n'


def apply(w, ns, swarm_ids, elite_ids=()):
    """w = the Writer (w.files: path -> text), ns = 'c2' / 'c3'. Returns (swarm files changed, elite rigs changed)."""
    s = _swarm(w.files, ns, list(swarm_ids))
    for m in elite_ids:
        _elite(w.files, m)
    return s, len(list(elite_ids))
