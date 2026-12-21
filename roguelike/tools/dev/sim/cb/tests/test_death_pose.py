#!/usr/bin/env python3
"""test_death_pose.py: round D, lane DM (tools/dev/plan/combat/d_brief.md 3, dm_progress.md): the avatar's death motion.

    python3 test_death_pose.py <datapack root> --rp=<resource pack> [section ...] [--report]
      sections: static floor timeline start hold off sched dev cost       (default: all)
    (run from a copy of tools/dev/sim outside the datapack, as every suite)

The avatar kneels - both knees land - then the head drops, and the end pose is held (rlk:player/death/pose_on) until
rlk:player/death/pose_off. One body track (tools/player_motion/beat/clips.json `death`): 아를레키노 · 스커크 · 나비아 play it on
their rig (clips death / death_i), 루미네 · 클로린드 · 로노바 · 네페르 on the stand-in rig (char/motion/lite/k). The runtime is
char/motion/death/* with a driver of its own (death/run, scheduled every tick: it runs at the end of the server tick).

  static    the two contract functions are one call each; the published constants (#dmKnee / #dmHead / #dmLen tmp in load) are
            the clip's marks; the frames exist for every kind (0..length, no more) and every #charN has a kind; the frames are
            pose lines only and the clip has no particles, no sounds, no events; every entry that could take the rig returns
            while the pose is on; nothing in death/* teleports anything; vanilla sounds only
  floor     (--rp) the REAL frames with the REAL part and weapon models of the pack (the offline rasteriser's geometry,
            preview/raiden_preview.py): on every tick of every kind no corner of any part is lower than the standing rig's own
            sole (the overlay layer dips 0.016 b under the feet in every pose of the game) and no corner of a weapon is under the
            floor; the stand-in rig's sword = the band of the vanilla sword sprite; the knees are down on #dmKnee and the head is
            lowest-pitched on #dmHead
  timeline  every kind: k game ticks after pose_on (called on the tick path) the rig shows frame min(k, length); the knee sound
            plays once, on tick #dmKnee, at the avatar; no other sound; no part glows
  start     from a running attack clip (a rig character) and from a running beat clip (the stand-in rig): the same displays
            are kept and blended over two ticks (no rebuild, no pop), the rig keeps the heading it shows and the avatar is
            turned to it; after char/motion/cleanup (the old first line of player/die): a cut to frame 0
  hold      the end pose for 220 ticks with everything thrown at it: char/motion/tick every tick (dead 1 and dead 0), attack
            requests and clip starts, the guard clip, the beat's parry / dodge motions and its glow / tint calls, the three
            dodge clips, knockback, a tp and a turn of the avatar (followed in the same tick), char/motion/cleanup, stop,
            lite/stop, beat/off, a reload (char/motion/init), a new avatar, the avatar gone for some ticks, a character swap, a
            second pose_on, the player offline: at the end of every tick the whole rig shows the end pose, rides the avatar,
            faces as it does, the mannequin is hidden, no clip is active, nothing glows, no sound
  off       pose_off: the state a fresh spawn has (every pm* / pl* / dm* / pb* score, the clip storage, no rig, the mannequin
            shown with its weapon) and the same ticks after it (the gait rig of a rig character stands again); twice and with
            no pose on: nothing
  sched     pose_on from a scheduled function: the driver's first run is the next tick (every tick of the timeline + 1)
  dev       no avatar (developer mode): nothing is built and nothing fails; the pose appears when an avatar does
  cost      commands per held tick (printed; bounded)
Prints one line per check; exit 1 on any failure.
"""
import importlib.util
import json
import math
import re
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
# The world of test_follow.py (FSim: passengers, rotate, the 1 t schedule, the avatar's physics; world(), new_avatar(), ck()):
# its head is a library, its tail runs its own sections.
_SRC = (HERE / 'test_follow.py').read_text(encoding='utf-8')
_MARK = '# ================================================================================================== the client model'
assert _MARK in _SRC, 'test_follow.py: the client model marker is gone'
exec(compile(_SRC[:_SRC.index(_MARK)], str(HERE / 'test_follow.py'), 'exec'), globals())
__doc__ = None

M = 'rlk:char/motion'
MD = FN / 'char/motion'
RIG = {5: 'arle', 3: 'skirk', 6: 'navia'}
LITE = {1: 'lumine', 4: 'clorinde', 7: 'ronova', 8: 'nefer'}
# (label, #charN, the score that selects the second weapon, kind id, frame function of tick t)
KINDS = [('arle/death', 5, None, 1, 'clips/arle/death/pose/%d'), ('arle/death_i', 5, 'arM', 2, 'clips/arle/death_i/pose/%d'),
         ('skirk/death', 3, None, 3, 'clips/skirk/death/pose/%d'), ('skirk/death_i', 3, 'skM', 4, 'clips/skirk/death_i/pose/%d'),
         ('navia/death', 6, None, 5, 'clips/navia/death/pose/%d')] + [(f'{n}/stand-in', c, None, 9, 'lite/k/%d') for c, n in LITE.items()]
SOLE = -0.02                      # b: the standing rig's own sole (the overlay layer: -0.016) - no part may be lower
XF = re.compile(r'transformation:\{[^{}]*\}')
PART = re.compile(r'tag=(rlk_p[ml]_\w+)')


def const(name):
    m = re.search(rf'^scoreboard players set #{name} tmp (-?\d+)$', (FN / 'load.mcfunction').read_text(encoding='utf-8'), re.M)
    return int(m.group(1)) if m else None


KNEE, HEAD, LEN = const('dmKnee'), const('dmHead'), const('dmLen')


def frame(rel, t):
    """-> {part tag: its transformation} of a frame function"""
    out = {}
    for l in code(MD / ((rel % t) + '.mcfunction')):
        m, x = PART.search(l), XF.search(l)
        if m and x:
            out[m.group(1)] = x.group(0)
    return out


# ================================================================================================== the world
class DSim(FSim):
    """FSim + what the pose needs: `schedule clear`, sounds, what a display shows (its last transformation, glow), the
    mannequin's invisibility and hand."""

    def __init__(self, root):
        super().__init__(root)
        self.sounds = []
        self.gt = 0

    def call(self, fid, ctx, macro=None):
        if fid == 'test:pose_on':                           # a scheduled function of another lane that starts the pose
            return super().call('rlk:player/death/pose_on', pctx(self))
        return super().call(fid, ctx, macro)

    def cmd(self, t, ctx):
        c = t[0]
        if c == 'schedule' and t[1] == 'clear':
            self.n += 1
            self.sched = [f for f in self.sched if f != t[2]]
            return 1
        if c == 'playsound':
            self.n += 1
            self.sounds.append((self.gt, t[1], tuple(round(v, 3) for v in self.coords(t[4:7], ctx))))
            return 1
        if c == 'effect' and len(t) >= 3:
            for e in self.one(t[2], ctx):
                if t[1] == 'give' and 'invisibility' in t[3]:
                    e.data['invis'] = True
                elif t[1] == 'clear' and (len(t) == 3 or 'invisibility' in t[3]):
                    e.data['invis'] = False
        if c == 'item' and t[1] == 'replace' and t[2] == 'entity' and not t[3].startswith('@s') and t[4] == 'weapon.mainhand':
            for e in self.one(t[3], ctx):
                e.data['hand'] = 'air' if t[5:7] == ['with', 'minecraft:air'] else 'held'
        if c == 'data' and len(t) >= 5 and t[1] == 'merge' and t[2] == 'entity':
            x, d = XF.search(t[4]), re.search(r'interpolation_duration:(\d+)', t[4])
            for e in self.one(t[3], ctx):
                if x:
                    e.data['xf'] = x.group(0)
                if d:
                    e.data['dur'] = int(d.group(1))
                if 'Glowing:1b' in t[4] or '_glow"' in t[4]:
                    e.data['glow'] = True
                if 'Glowing:0b' in t[4]:
                    e.data['glow'] = False
        if c == 'summon':
            r = super().cmd(t, ctx)
            x = XF.search(t[5]) if len(t) > 5 else None
            if x:
                self.ents[-1].data['xf'] = x.group(0)
            return r
        return super().cmd(t, ctx)


def dworld(charn, sub=None):
    """as test_follow.world(), on a DSim; `sub` = the score that selects the character's second weapon"""
    Ent._n = 0
    s = DSim(FN)
    pl = Ent('player', (0.5, 64.0, 0.5), (0.0, 0.0), ['player'])
    s.ents.append(pl)
    s.player = pl
    s.call('rlk:load', C0)
    s.sched = []
    pid = ('e', pl.id)
    for o in ('dead', 'vMap', 'pkMode', 'pmActive', 'pmMoveLock', 'dashMoveT', 'swHold', 'vAimT', 'buT', 'nvA', 'clAuto', 'arSk', 'javQ',
              'skBurst', 'clBurst', 'rnQ', 'nfPT', 'nfQ', 'rnDie', 'skDash', 'rdCam', 'devMode', 'pmVisible'):
        s.setsc(pid, o, 0)
    s.setsc(pid, 'moveSpeed', 100)
    s.setsc('#charN', 'tmp', charn)
    for o, v in (('#active', 'room'), ('#combat', 'room'), ('#mbLive', 'mb'), ('#inStale', 'view')):
        s.setsc(o, v, 0)
    if sub:
        s.setsc(pid, sub, 1)
    av = new_avatar(s, (0.5, 64.0, 0.5))
    s.sounds = []
    return s, pl, av


def P(s, o, v=None):
    pid = ('e', s.player.id)
    if v is None:
        return s.sc(pid, o)
    s.setsc(pid, o, v)


def dtick(s, av, pre=None, motion=True):
    """One server tick: `pre` (what other functions of rlk:tick do before player/tick's last line), char/motion/tick (the last
    line of player/tick), the scheduled functions, the entities. -> commands of char/motion/tick + the scheduled functions."""
    s.keys = set()
    s.synced = set()
    if pre:
        pre(s)
    n0 = s.n
    if motion and s.player in s.ents:
        s.call(f'{M}/tick', pctx(s))
    n1 = s.n - n0
    n0 = s.n
    s.end_tick(av if av is not None and av.alive else None)
    return n1 + (s.n - n0)


def on(s):
    return s.call('rlk:player/death/pose_on', pctx(s))


def off(s):
    return s.call('rlk:player/death/pose_off', pctx(s))


def parts(s, pre):
    return [e for e in s.ents if e.alive and e.etype == 'item_display' and pre in e.tags]


def shown(s, pre):
    """-> {part tag: transformation} of what the rig shows"""
    out = {}
    for e in parts(s, pre):
        tag = next(t for t in e.tags if t.startswith(pre + '_'))
        out[tag] = e.data.get('xf')
    return out


def held(s, av, kind, rel, t, label):
    """-> '' when the rig of `kind` shows frame t completely, rides the avatar, faces as it does and nothing else of the pose
    is wrong; else what is."""
    pre, other = ('rlk_pm', 'rlk_pl') if kind != 9 else ('rlk_pl', 'rlk_pm')
    want, got, bad = frame(rel, t), shown(s, pre), []
    if set(got) != set(want):
        bad.append(f'parts {sorted(set(want) ^ set(got))}')
    else:
        d = [k for k in want if want[k] != got[k]]
        if d:
            bad.append(f'{len(d)} parts do not show frame {t} ({d[0]})')
    if parts(s, other):
        bad.append(f'{len(parts(s, other))} displays of the other rig')
    for e in parts(s, pre):
        if s.veh(e) is not av:
            bad.append('a display does not ride the avatar')
            break
        if any(abs(e.pos[i] - (av.pos[i] + (RIDE_Y if i == 1 else 0))) > 1e-6 for i in range(3)):
            bad.append(f'a display is not at the rider point {e.pos} / {av.pos}')
            break
        if abs((e.rot[0] - av.rot[0] + 180) % 360 - 180) > 1e-6 or abs(e.rot[1]) > 1e-6:
            bad.append(f'a display faces {e.rot}, the avatar {av.rot}')
            break
        if e.data.get('glow'):
            bad.append('a display glows')
            break
    if not av.data.get('invis') or av.data.get('hand') != 'air':
        bad.append(f'the mannequin is not hidden (invisible {av.data.get("invis")}, hand {av.data.get("hand")})')
    for o in ('pmActive', 'plActive', 'pbGlow', 'pbTint'):
        if P(s, o) not in (0, None):
            bad.append(f'{o} {P(s, o)}')
    if P(s, 'dmOn') != 1 or s.sc('#on', 'dmOn') != 1:
        bad.append('dmOn')
    if f'{M}/death/run' not in s.sched:
        bad.append('the driver is not scheduled')
    return '; '.join(bad)


def errors(s):
    return {k: v for k, v in s.errors.items() if '/death/' in k[0] or k[0].endswith(('pose_on', 'pose_off'))}


# ================================================================================================== static
if want('static'):
    for name in ('on', 'off'):
        c = code(FN / f'player/death/pose_{name}.mcfunction')
        ck(f'static: player/death/pose_{name} is one call of char/motion/death/{name}', c == [f'function {M}/death/{name}'], c)
    clips = json.loads((DP / 'tools/player_motion/beat/clips.json').read_text(encoding='utf-8'))['clips']['death']
    ck(f'static: load publishes #dmKnee {KNEE} / #dmHead {HEAD} / #dmLen {LEN} tmp = the clip\'s marks and length',
       (KNEE, HEAD, LEN) == (clips['marks']['knee'], clips['marks']['head'], clips['length']) and 0 < KNEE < HEAD < LEN, (KNEE, HEAD, LEN, clips['marks']))
    load, unin = code(FN / 'load.mcfunction'), code(FN / 'uninstall.mcfunction')
    objs = ('dmOn', 'dmT', 'dmKind', 'dmChar')
    ck('static: the pose\'s objectives are added by load and removed by uninstall',
       all(f'scoreboard objectives add {o} dummy' in load and f'scoreboard objectives remove {o}' in unin for o in objs))
    bad = []
    for label, charn, sub, kind, rel in KINDS:
        have = sorted(int(p.stem) for p in (MD / rel).parent.glob('*.mcfunction') if p.stem.isdigit())
        if have != list(range(LEN + 1)):
            bad.append((label, have[:3], len(have)))
        n = {len(frame(rel, t)) for t in range(LEN + 1)}
        if n not in ({11}, {10}):
            bad.append((label, 'parts', n))
        for t in range(LEN + 1):
            lines = code(MD / ((rel % t) + '.mcfunction'))
            rest = [l for l in lines if not l.lstrip('$').startswith('data merge entity @e[tag=rlk_p')]
            # (a rig clip's frame 0 also puts the clip's weapon model on the weapon display)
            if [l for l in rest if t or not re.match(r'(data modify entity @e\[tag=rlk_pm_weapon,limit=1\] item set value \{id:"minecraft:paper",count:1,components:\{"minecraft:item_model":"rlk:player_motion/weapons/\w+"\}\}|data remove entity @e\[tag=rlk_pm_weapon,limit=1\] brightness|scoreboard players set @s pmWModel \d)$', l) or '_glow' in l]:
                bad.append((label, t, 'not a pose line', rest[:1]))
        disp = code(MD / f'death/f/{kind}.mcfunction')
        if [l for l in disp if not re.match(r'execute if score @s dmT matches (\.\.0|\d+) run return run function ' + re.escape(f'{M}/{rel.split("%")[0]}') + r'\d+( \{step:1\})?$', l)] or len(disp) != LEN + 1:
            bad.append((label, 'dispatcher'))
    ck(f'static: frames 0..{LEN} exist for all {len(KINDS)} kinds (10 or 11 pose lines each, nothing else) and their dispatchers cover them', not bad, bad[:4])
    kind = code(MD / 'death/kind.mcfunction')
    got = {int(m.group(1)) for l in kind for m in [re.search(r'if score #charN tmp matches (\d+) ', l)] if m}
    ck('static: every character has a kind (death/kind: #charN 1, 3, 4, 5, 6, 7, 8)', got == {1, 3, 4, 5, 6, 7, 8}, got)
    bad = []
    for c in RIG.values():
        for clip in ('death', 'death_i'):
            if (MD / f'clips/{c}/{clip}').exists():
                for f in (MD / f'{c}_fx/{clip}.mcfunction', MD / f'events/{c}/{clip}.mcfunction'):
                    if code(f):
                        bad.append(str(f.relative_to(MD)))
                st = code(MD / f'clips/{c}/{clip}/start.mcfunction')
                if any(w in l for l in st for w in ('wglow_on', 'tint_on', 'sheath/spark', 'sheath/fx_', 'particle ', 'playsound ', 'audio/')):
                    bad.append(f'{c}/{clip}/start')
    ck('static: the death clips have no particles, cards, sounds, events, glow or draw sparkle', not bad, bad)
    guard = 'execute if score @s dmOn matches 1 run return 0'
    bad = [f for f in ('tick', 'start', 'beat/parry', 'beat/dodge', 'beat/wglow_on', 'beat/tint_on', 'dash', 'dash_l', 'dash_b') if code(MD / f'{f}.mcfunction')[0] != guard]
    ck('static: char/motion/tick, start, beat/parry, beat/dodge, beat/wglow_on, beat/tint_on, dash, dash_l, dash_b return first while the pose is on', not bad, bad)
    death = {p.relative_to(MD).as_posix(): code(p) for p in (MD / 'death').rglob('*.mcfunction')}
    bad = [(f, l[:80]) for f, ls in death.items() for l in ls if re.search(r'(^| run )(tp|teleport) ', l)]
    ck(f'static: nothing in char/motion/death/* ({len(death)} functions) teleports anything (a rider is never teleported)', not bad, bad[:3])
    snd = [l.split()[1] for ls in death.values() for l in ls if l.startswith('playsound ')]
    ck(f'static: the knee sound is vanilla ({", ".join(snd)})', bool(snd) and all(x.startswith('minecraft:') for x in snd), snd)
    new = [l for f in ('tick', 'lite/tick', 'lite/start_p', 'lite/start_d') for l in code(MD / f'{f}.mcfunction') if 'schedule function' in l]
    ck('static: the pose schedules only its own driver (death/run; ride/late is called, not scheduled)',
       all('ride/late' not in l for ls in death.values() for l in ls if l.startswith('schedule') or ' run schedule ' in l) and len(new) == 4, new)


# ================================================================================================== floor
def quat_rot(q, v):
    x, y, z, w = q
    ux, uy, uz = y * v[2] - z * v[1], z * v[0] - x * v[2], x * v[1] - y * v[0]
    return (v[0] + 2 * (w * ux + y * uz - z * uy), v[1] + 2 * (w * uy + z * ux - x * uz), v[2] + 2 * (w * uz + x * uy - y * ux))


def quat_of(xf, key='left_rotation'):
    return tuple(float(v) for v in re.search(key + r':\[([^\]]*)\]', xf).group(1).replace('f', '').split(','))


if want('floor'):
    rp = flag('rp')
    if not rp or rp is True or not Path(rp).is_dir():
        ck('floor: --rp=<resource pack> (the part and weapon models are in the pack)', False, 'not checked: give the pack the datapack was generated with')
    else:
        import numpy as np
        spec = importlib.util.spec_from_file_location('preview', HERE.parent.parent / 'preview' / 'raiden_preview.py')
        PV = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(PV)
        PV.LOG.quiet = True
        assets = PV.Assets([rp], None)
        # the vanilla sword sprite a mannequin character holds (16 x 16 px, 1 px thick, the blade on the diagonal): a band along
        # the diagonal, 2 px to either side, and the guard - model px (the sprite itself is not in the repository)
        band = [(i + dx, i + dy, z) for i in range(0, 15) for dx in (0, 2) for dy in (0, 2) for z in (7.5, 8.5)]
        band += [(x, y, z) for (x0, y0, x1, y1) in ((2, 5, 5.5, 7.5), (5, 2, 7.5, 5.5)) for x in (x0, x1) for y in (y0, y1) for z in (7.4, 8.6)]
        spawns = {'arle/death': 'clips/arle/death/spawn', 'arle/death_i': 'clips/arle/death_i/spawn', 'skirk/death': 'clips/skirk/death/spawn',
                  'skirk/death_i': 'clips/skirk/death_i/spawn', 'navia/death': 'clips/navia/death/spawn'}
        rows, lows = [], {}
        for label, charn, sub, kind, rel in KINDS:
            spawn = spawns.get(label) or f'lite/spawn_{LITE[charn]}'
            body, weapon, nparts = 9.0, 9.0, set()
            for t in range(LEN + 1):
                sc = PV.Scene(DP, (0, 0, 0), scores={}, macros={'step': 1}, max_depth=4, follow=True)
                ctx = PV.Ctx((0, 0, 0), 0.0, 0.0)
                sc.run_file(f'{M}/{spawn}', ctx)
                sc.run_file(f'{M}/{rel % t}', ctx, {'step': 1})
                geo = PV.Geometry(sc, assets, hide=(), only=(), translucent=True)
                seen = set()
                for e, baked, tints, Mx, name in geo.items:
                    c = baked['corners'] @ geo.entity_matrix(e, Mx, None)[:3, :3].T + geo.entity_matrix(e, Mx, None)[:3, 3]
                    if not len(c):
                        continue
                    lo = float(c[..., 1].min())
                    tag = next(x for x in e.tags if x.startswith(('rlk_pm_', 'rlk_pl_')))
                    seen.add(tag)
                    if tag.endswith('_weapon'):
                        weapon = min(weapon, lo)
                    else:
                        body = min(body, lo)
                    lows.setdefault(label, {}).setdefault(t, {})[tag[7:]] = lo
                if kind == 9 and charn in (1, 4):               # the held sword: the display is there, its item comes from the mannequin
                    e = next(x for x in sc.entities if 'rlk_pl_weapon' in x.tags)
                    W = geo.entity_matrix(e, PV.transformation_matrix(e.nbt.get('transformation')), None)
                    c = (np.array(band, float) / 16 - 0.5) @ W[:3, :3].T + W[:3, 3]
                    weapon = min(weapon, float(c[:, 1].min()))
                    seen.add('rlk_pl_weapon')
                nparts.add(len(seen))
            rows.append((label, body, weapon, nparts))
        if flag('report'):
            for label, body, weapon, nparts in rows:
                print(f'     {label:16s} lowest body corner {body:+.3f}  lowest weapon corner {weapon if weapon < 9 else float("nan"):+.3f}  parts {sorted(nparts)}')
        bad = [(l, round(b, 3)) for l, b, w, n in rows if b < SOLE]
        ck(f'floor: no body part under the standing rig\'s sole on any tick of any kind (lowest {min(r[1] for r in rows):+.3f} b; the line {SOLE})', not bad, bad)
        bad = [(l, round(w, 3)) for l, b, w, n in rows if w < -0.005]
        ck(f'floor: no weapon corner under the floor on any tick (rig weapons: the real models; the sword: the sprite band; lowest {min(r[2] for r in rows):+.3f} b)', not bad, bad)
        bad = [(l, sorted(n)) for l, b, w, n in rows if n not in ({11}, {10})]
        ck('floor: every kind was measured with all its parts (11; 10 for the catalyst characters, who hold nothing)', not bad, bad)
        w = [(l, round(lows[l][LEN].get('weapon', 9), 3)) for l in spawns]
        ck('floor: in the end pose a rig weapon rests on the floor (its lowest corner within 0.06 b of it)', all(0 <= v <= 0.06 for _, v in w), w)
    # the two published ticks, from the frames themselves
    bad = []
    for label, charn, sub, kind, rel in KINDS:
        pre = 'rlk_pl_' if kind == 9 else 'rlk_pm_'
        flat = [abs(quat_rot(quat_of(frame(rel, t)[pre + 'right_shin']), (0, 1, 0))[1]) < 0.02 for t in range(LEN + 1)]
        pitch = []
        for t in range(LEN + 1):
            f = frame(rel, t)
            hb, hh = quat_rot(quat_of(f[pre + 'body']), (0, 1, 0)), quat_rot(quat_of(f[pre + 'head']), (0, 1, 0))
            pitch.append(math.degrees(math.acos(max(-1, min(1, sum(a * b for a, b in zip(hb, hh)))))))
        if flat.index(True) != KNEE or not all(flat[KNEE:]):
            bad.append((label, 'knee', flat.index(True)))
        if pitch.index(max(pitch)) != HEAD or pitch[HEAD] < 45 or pitch[HEAD - 4] > 10 or not 35 < pitch[LEN] < pitch[HEAD]:
            bad.append((label, 'head', pitch.index(max(pitch)), [round(p) for p in pitch[HEAD - 4:]]))
    ck(f'floor: the shins lie flat from tick {KNEE} (#dmKnee) on; the head is bent furthest on tick {HEAD} (#dmHead), from under 10 degrees four ticks before, and settles a little back', not bad, bad[:3])


# ================================================================================================== timeline
def run_timeline(label, charn, sub, kind, rel, sched=False):
    s, pl, av = dworld(charn, sub)
    for _ in range(6):
        dtick(s, av)
    s.sounds = []
    g0 = s.gt
    if sched:
        s.sched.append('test:pose_on')
        dtick(s, av)
    else:
        dtick(s, av, pre=on)
    bad, lag = [], 1 if sched else 0
    for k in range(0, LEN + 14):
        if k:
            dtick(s, av)
        t = max(0, min(k - lag, LEN))
        why = held(s, av, kind, rel, t, label)
        if why:
            bad.append((k, why))
    thud = sorted({g - g0 for g, _, _ in s.sounds})
    at = {p for _, _, p in s.sounds}
    return s, bad, thud, at, av


if want('timeline'):
    for label, charn, sub, kind, rel in KINDS:
        s, bad, thud, at, av = run_timeline(label, charn, sub, kind, rel)
        ck(f'timeline: {label}: k ticks after pose_on the rig shows frame min(k, {LEN}), rides and faces as the avatar, the mannequin hidden (k 0..{LEN + 13})', not bad, bad[:2])
        ck(f'timeline: {label}: the knee sound plays on tick {KNEE} only, at the avatar ({len(s.sounds)} playsound lines), kind {P(s, "dmKind")}',
           thud == [KNEE] and at == {tuple(round(v, 3) for v in av.pos)} and P(s, 'dmKind') == kind and P(s, 'dmT') == LEN, (thud, at, P(s, 'dmKind')))
        ck(f'timeline: {label}: no command of the pose failed', not errors(s), errors(s))


# ================================================================================================== start
if want('start'):
    # a rig character in the middle of an attack clip, the body turned elsewhere than the camera and than the avatar
    s, pl, av = dworld(5)
    for _ in range(4):
        dtick(s, av)
    s.call(f'{M}/start', pctx(s), {'char': 'arle', 'clip': 'physical_2'})
    for _ in range(3):
        dtick(s, av)
    ids = sorted(e.id for e in parts(s, 'rlk_pm'))
    for e in parts(s, 'rlk_pm'):
        e.rot = [75.0, 0.0]
    av.rot = [30.0, 0.0]
    pl.rot = [-120.0, 10.0]
    was = P(s, 'pmActive')
    on(s)
    after = parts(s, 'rlk_pm')
    ck('start: from a running attack clip: the same 11 displays (no rebuild), every part blending over 2 ticks into frame 0, no clip active',
       was == 1 and sorted(e.id for e in after) == ids and len(ids) == 11 and all(e.data.get('dur') == 2 for e in after if 'rlk_pm_weapon' not in e.tags)
       and shown(s, 'rlk_pm') == frame('clips/arle/death/pose/%d', 0) and P(s, 'pmActive') == 0 and not s.storage.get('rlk:player_motion', {}).get('active'),
       (was, len(after), [e.data.get('dur') for e in after]))
    ck('start: the rig keeps the heading it shows (75) and the avatar is turned to it (was 30; the camera at -120)',
       all(abs(e.rot[0] - 75.0) < 1e-6 for e in after) and abs(av.rot[0] - 75.0) < 1e-6, (av.rot, after[0].rot))
    s.end_tick(av)
    ck('start: ... and at the end of that tick it shows frame 0 riding the avatar', held(s, av, 1, 'clips/arle/death/pose/%d', 0, '') == '', held(s, av, 1, 'clips/arle/death/pose/%d', 0, ''))
    # the stand-in rig in the middle of a beat clip
    s, pl, av = dworld(1)
    dtick(s, av)
    s.call(f'{M}/beat/parry', pctx(s))
    for _ in range(3):
        s.call(f'{M}/lite/tick', pctx(s))
        dtick(s, av)
    ids = sorted(e.id for e in parts(s, 'rlk_pl'))
    was = P(s, 'plActive')
    for e in parts(s, 'rlk_pl'):
        e.rot = [-40.0, 0.0]
    on(s)
    after = parts(s, 'rlk_pl')
    ck('start: from a running beat clip (루미네): the same stand-in displays, blending over 2 ticks into frame 0, plActive 0, the heading kept',
       was == 1 and ids and sorted(e.id for e in after) == ids and all(e.data.get('dur') == 2 for e in after) and shown(s, 'rlk_pl') == frame('lite/k/%d', 0)
       and P(s, 'plActive') == 0 and abs(av.rot[0] + 40.0) < 1e-6 and all(abs(e.rot[0] + 40.0) < 1e-6 for e in after), (was, len(ids), len(after), av.rot))
    s.end_tick(av)
    ck('start: ... and at the end of that tick it shows frame 0 riding the avatar', held(s, av, 9, 'lite/k/%d', 0, '') == '', held(s, av, 9, 'lite/k/%d', 0, ''))
    # after the lifecycle cleanup (player/die's first line today): nothing to blend from - a cut
    for charn, kind, rel, pre in ((5, 1, 'clips/arle/death/pose/%d', 'rlk_pm'), (4, 9, 'lite/k/%d', 'rlk_pl')):
        s, pl, av = dworld(charn)
        for _ in range(4):
            dtick(s, av)
        P(s, 'dead', 1)
        s.call(f'{M}/cleanup', pctx(s))
        gone = not parts(s, pre)
        dtick(s, av, pre=on)
        ck(f'start: after char/motion/cleanup (#charN {charn}): a new rig at frame 0 in the tick of pose_on (a cut)', gone and held(s, av, kind, rel, 0, '') == '', held(s, av, kind, rel, 0, ''))


# ================================================================================================== hold
def run_hold(label, charn, kind, rel):
    s, pl, av = dworld(charn)
    box = {'av': av}
    for _ in range(5):
        dtick(s, av)
    dtick(s, av, pre=on)
    for _ in range(LEN + 2):
        dtick(s, box['av'])
    P(s, 'dead', 1)
    s.sounds = []
    pre = 'rlk_pl' if kind == 9 else 'rlk_pm'
    name = RIG.get(charn)
    bad, rebuilt, log = [], [], []
    ids = sorted(e.id for e in parts(s, pre))
    state = {'kind': kind, 'rel': rel, 'pre': pre, 'off': False}

    def fresh(x):                                           # view/spawn: everything tagged rlk_view goes, a new avatar
        s.cmd(['kill', '@e[tag=rlk_view]'], C0)
        box['av'] = new_avatar(s, (8.5, 64.0, -3.5), 200.0)

    def gone(x):
        s.cmd(['kill', '@e[tag=rlk_view]'], C0)
        box['av'] = None

    def back(x):
        box['av'] = new_avatar(s, (2.5, 64.0, 2.5), -45.0)

    def swap(x):
        new = 1 if charn != 1 else 5
        s.setsc('#charN', 'tmp', new)
        state.update(kind=9 if new == 1 else 1, rel='lite/k/%d' if new == 1 else 'clips/arle/death/pose/%d', pre='rlk_pl' if new == 1 else 'rlk_pm')

    def unswap(x):
        s.setsc('#charN', 'tmp', charn)
        state.update(kind=kind, rel=rel, pre=pre)

    def move(x):                                            # another lane's sequence puts the avatar somewhere and turns it
        s.cmd(['tp', '@e[type=minecraft:mannequin,tag=rlk_av,limit=1]', '12.5', '64.0', '7.5'], C0)
        box['av'].rot = [135.0, 0.0]

    def knock(x):
        s.motion[box['av'].id] = [0.4, 0.36, -0.2]

    def offline(x):
        s.ents.remove(pl)
        state['off'] = True

    def online(x):
        s.ents.append(pl)
        state['off'] = False

    def fn(*names):
        return lambda x: [s.call(f'{M}/{n}', pctx(s)) for n in names]

    once = {30: ('dead 0 for ten ticks', lambda x: P(s, 'dead', 0)), 40: ('dead 1', lambda x: P(s, 'dead', 1)), 45: ('a tp and a turn of the avatar', move),
            52: ('knockback', knock), 60: ('char/motion/cleanup', fn('cleanup')), 70: ('char/motion/stop', fn('stop')), 80: ('char/motion/lite/stop', fn('lite/stop')),
            90: ('char/motion/beat/off', fn('beat/off')), 100: ('a reload (char/motion/init)', lambda x: s.call(f'{M}/init', C0)), 110: ('a new avatar', fresh),
            120: ('the avatar gone', gone), 124: ('the avatar back', back), 140: ('a character swap', swap), 150: ('the swap back', unswap),
            160: ('pose_on again', on), 170: ('the player offline', offline), 176: ('the player back', online), 185: ('pose_on in the tick of char/motion/stop', lambda x: (fn('stop')(x), on(x)))}
    expect_rebuild = {70, 80, 100, 110, 124, 140, 150, 185}
    costs = []
    for i in range(220):
        def pre_fn(x, i=i):
            if state['off']:
                return
            if i in once:
                log.append((i, once[i][0]))
                once[i][1](x)
            if i % 7 == 0:
                s.call(f'{M}/combat/request', pctx(s))
                if name:
                    s.call(f'{M}/start', pctx(s), {'char': name, 'clip': 'physical_1'})
            if i % 11 == 3:
                s.call(f'{M}/guard', pctx(s))
            if i % 13 == 5:
                s.call(f'{M}/beat/parry', pctx(s))
            if i % 17 == 7:
                s.call(f'{M}/beat/dodge', pctx(s))
            if i % 19 == 9:
                s.setsc('#dgMv', 'cb', (i // 19) % 4)
                for d in ('dash', 'dash_l', 'dash_b'):
                    s.call(f'{M}/{d}', pctx(s))
            if i % 23 == 11:
                s.call(f'{M}/beat/wglow_on', pctx(s))
                s.call(f'{M}/beat/tint_on', pctx(s))
            if i % 29 == 13 and name:
                s.call(f'{M}/start', pctx(s), {'char': name, 'clip': 'skill'})
        n = dtick(s, box['av'], pre=pre_fn)
        av = box['av']
        now = sorted(e.id for e in parts(s, state['pre']))
        if av is None:
            if parts(s, 'rlk_pm') or parts(s, 'rlk_pl'):
                bad.append((i, 'a rig without an avatar'))
            ids = now
            continue
        why = held(s, av, state['kind'], state['rel'], LEN, label)
        if why:
            bad.append((i, why))
        if now != ids:
            rebuilt.append(i)
            ids = now
        elif not state['off']:
            costs.append((n, i))
    return s, bad, rebuilt, expect_rebuild, log, costs


if want('hold') or want('cost'):
    HOLD = {}
    for label, charn, kind, rel in (('아를레키노', 5, 1, 'clips/arle/death/pose/%d'), ('나비아', 6, 5, 'clips/navia/death/pose/%d'), ('루미네', 1, 9, 'lite/k/%d'), ('네페르', 8, 9, 'lite/k/%d')):
        HOLD[label] = run_hold(label, charn, kind, rel)
if want('hold'):
    for label, (s, bad, rebuilt, expect, log, costs) in HOLD.items():
        ck(f'hold: {label}: the end pose at the end of each of 220 ticks (clip starts, attack requests, guard, parry, dodge, glow, tint, knockback, tp, cleanup, stop, reload, new avatar, swap, relog thrown at it)',
           not bad, bad[:3])
        ck(f'hold: {label}: the rig is rebuilt only by what removes it ({", ".join(str(i) for i in rebuilt)}): never by an input, a clip start, cleanup, beat/off, a tp or a second pose_on',
           set(rebuilt) <= expect and not set(rebuilt) & {45, 52, 60, 90, 160}, (rebuilt, sorted(expect)))
        ck(f'hold: {label}: no sound while held, no command of the pose failed', not s.sounds and not errors(s), (s.sounds[:2], errors(s)))
        if flag('report'):
            print('     thrown: ' + ', '.join(f'{i} {what}' for i, what in log))


# ================================================================================================== off
OBJ = re.compile(r'^(pm|pl|dm|pb)[A-Z]')


def snap(s, av):
    """the avatar's motion state: the scores (unset = 0), the clip storage, the rig, the mannequin"""
    pid = ('e', s.player.id)
    sc = {o: v for (w, o), v in s.scores.items() if w == pid and OBJ.match(o) and v}
    sc['#on'] = s.sc('#on', 'dmOn') or 0
    rigs = {pre: sorted((next(t for t in e.tags if t.startswith(pre + '_')), e.data.get('xf'), s.veh(e) is av, round(e.rot[0], 3)) for e in parts(s, pre)) for pre in ('rlk_pm', 'rlk_pl')}
    hand0 = 'air' if s.sc('#charN', 'tmp') in (7, 8) else 'held'       # (view/spawn: the catalyst characters hold nothing)
    return {'scores': sc, 'active': s.storage.get('rlk:player_motion', {}).get('active'), 'rig': rigs, 'invis': bool(av.data.get('invis')),
            'hand': av.data.get('hand', hand0), 'sched': sorted(f for f in s.sched if 'death' in f)}


def diff(a, b):
    out = []
    for k in a:
        if a[k] != b[k]:
            if isinstance(a[k], dict):
                out += [(k, x, a[k].get(x), b[k].get(x)) for x in sorted(set(a[k]) | set(b[k])) if a[k].get(x) != b[k].get(x)]
            else:
                out.append((k, a[k], b[k]))
    return out


if want('off'):
    for label, charn, kind, rel, when in (('아를레키노', 5, 1, 'clips/arle/death/pose/%d', 60), ('스커크', 3, 3, 'clips/skirk/death/pose/%d', 7),
                                          ('루미네', 1, 9, 'lite/k/%d', 60), ('로노바', 7, 9, 'lite/k/%d', 15)):
        # a fresh spawn: the pack loaded, an avatar made, nothing played yet
        f, fpl, fav = dworld(charn)
        fresh0 = snap(f, fav)
        # what any play leaves behind after the pack's own lifecycle reset (view/teardown, char/player_init: char/motion/cleanup):
        # the parameters of the last clip and of the gait (written before they are read) - the same history without the pose
        r, rpl, rav = dworld(charn)
        s, pl, av = dworld(charn)
        for w, wav in ((r, rav), (s, av)):
            for _ in range(8):
                dtick(w, wav)
            if kind != 9:
                w.call(f'{M}/start', pctx(w), {'char': RIG[charn], 'clip': 'physical_1'})
                dtick(w, wav)
        r.call(f'{M}/cleanup', pctx(r))
        left = {x[1] for x in diff(snap(r, rav), fresh0) if x[0] == 'scores'}
        ck(f'off: {label}: (the reference) the pack\'s own lifecycle reset after the same play differs from a fresh spawn only in parameter scores ({", ".join(sorted(left)) or "nothing"})',
           all(x[0] == 'scores' for x in diff(snap(r, rav), fresh0)) and not left & {'pmActive', 'pmVisible', 'plActive', 'pmAtkPending', 'pmBlend', 'pbGlow', 'pbTint', 'dmOn', 'dmT', 'dmKind', 'dmChar'}, diff(snap(r, rav), fresh0)[:6])
        dtick(s, av, pre=on)
        for _ in range(when):
            dtick(s, av)
        n0 = s.n
        off(s)
        n_off = s.n - n0
        d = [x for x in diff(snap(s, av), fresh0) if not (x[0] == 'scores' and x[1] in left)]
        ck(f'off: {label}: pose_off after {when} ticks leaves the state of a fresh spawn (scores pm* pl* dm* pb*, clip storage, no rig, the mannequin shown with its weapon; {n_off} commands)',
           not d and not fresh0['rig']['rlk_pm'] and not fresh0['rig']['rlk_pl'] and not fresh0['invis'], d[:4])
        bad = []
        for k in range(12):
            dtick(s, av)
            dtick(f, fav)
            d = [x for x in diff(snap(s, av), snap(f, fav)) if not (x[0] == 'scores' and x[1] in left)]
            if d:
                bad.append((k, d[:2]))
        n_rig = len(parts(s, 'rlk_pm'))
        ck(f'off: {label}: ... and the 12 ticks after it are those of the fresh spawn ({n_rig} gait rig displays stand again)', not bad and n_rig == (11 if kind != 9 else 0), bad[:2])
        before = snap(s, av)
        n0 = s.n
        off(s)
        off(s)
        ck(f'off: {label}: pose_off with no pose on changes nothing ({(s.n - n0) // 2} commands a call)', snap(s, av) == before and (s.n - n0) // 2 <= 3, diff(snap(s, av), before)[:3])
        ck(f'off: {label}: no command of the pose failed', not errors(s), errors(s))
    # twice on: nothing changes
    s, pl, av = dworld(6)
    dtick(s, av, pre=on)
    for _ in range(9):
        dtick(s, av)
    a = snap(s, av)
    ids = sorted(e.id for e in parts(s, 'rlk_pm'))
    on(s)
    ck('off: pose_on while the pose is on changes nothing (the frame, the rig, the scores)', snap(s, av) == a and sorted(e.id for e in parts(s, 'rlk_pm')) == ids and P(s, 'dmT') == 9, diff(snap(s, av), a)[:3])


# ================================================================================================== sched
if want('sched'):
    label, charn, sub, kind, rel = KINDS[0]
    s, bad, thud, at, av = run_timeline(label, charn, sub, kind, rel, sched=True)
    ck(f'sched: pose_on from a scheduled function: frame min(k - 1, {LEN}) k ticks after the call, the knee sound on tick {KNEE + 1}', not bad and thud == [KNEE + 1], (bad[:2], thud))


# ================================================================================================== dev
if want('dev'):
    for label, charn, kind, rel in (('아를레키노', 5, 1, 'clips/arle/death/pose/%d'), ('클로린드', 4, 9, 'lite/k/%d')):
        s, pl, av = dworld(charn)
        s.cmd(['kill', '@e[tag=rlk_view]'], C0)
        s.call(f'{M}/cleanup', pctx(s))
        on(s)
        ok = True
        for _ in range(9):
            dtick(s, None)
            ok = ok and not parts(s, 'rlk_pm') and not parts(s, 'rlk_pl')
        ck(f'dev: {label}: no avatar: pose_on builds nothing, the driver runs, no command fails', ok and P(s, 'dmOn') == 1 and f'{M}/death/run' in s.sched and not errors(s), errors(s))
        av = new_avatar(s, (3.5, 64.0, 3.5), 90.0)
        dtick(s, av)
        ck(f'dev: {label}: ... and when an avatar appears the pose is on it at the frame of that tick (9: the clock ran on)', held(s, av, kind, rel, 9, '') == '', held(s, av, kind, rel, 9, ''))
        off(s)
        ck(f'dev: {label}: pose_off: no rig, the driver stops', not parts(s, 'rlk_pm') and not parts(s, 'rlk_pl') and f'{M}/death/run' not in s.sched and P(s, 'dmOn') == 0)


# ================================================================================================== cost
if want('cost'):
    for label, (s, bad, rebuilt, expect, log, costs) in HOLD.items():
        quiet = sorted(costs)
        ck(f'cost: {label}: {quiet[len(quiet) // 2][0]} commands per held tick (char/motion/tick\'s guard + the driver: the median of {len(costs)} ticks without a rebuild; the most {quiet[-1][0]}, tick {quiet[-1][1]})',
           quiet[len(quiet) // 2][0] <= 45 and quiet[-1][0] <= 60, quiet[-5:])
    s, pl, av = dworld(5)
    for _ in range(10):
        n_stand = dtick(s, av)
    print(f'     (for scale: char/motion/tick + ride/late of a standing 아를레키노 = {n_stand} commands a tick)')

print(f'\n{NOK[0]} ok, {len(FAILS)} failed')
sys.exit(1 if FAILS else 0)
