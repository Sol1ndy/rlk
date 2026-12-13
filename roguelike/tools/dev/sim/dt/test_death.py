#!/usr/bin/env python3
"""test_death.py <roguelike> [--only a,b] [-v]: the death sequence of round D, lane DS (tools/dev/plan/combat/d_brief.md 1 and 4).

Runs the whole `rlk:tick` on lane ZE's simulator (tools/dev/sim/ze: entity NBT, riding, attributes, blocks, physics) and kills
the player the way the game does (curHealth 0 -> player/health_tick -> player/die). T = ticks after that tick.

Sections (each on its own world):
  timeline   a forced death in the lobby (F5, 루미네): not killed, dead 1, the title commands of the fade at their ticks, the
             room at T 52, the crosshair back after the lift, the buttons dead until T 80, hover, 각성 (deny, nothing changes),
             돌아가기 (black, player/on_respawn, the lobby, the fade-in), the state a respawn gives; the constants of `load`
             move the timeline; lane DM's #dmHead moves the fade start
  locked     after T 0 nothing changes the player: hits (player/take_damage), reaction damage, heals, knockback, a second
             death signal, clicks, right clicks, Shift+F; a pushed body is put back; gold and heal orbs stay where they are
  room       a death in a room fight with mobs alive: the run state at T 60 and T 150 equals T -1 (#active, #combat, zones,
             doors, mobs and their health); 돌아가기 -> run/fail without the big title and without a chat line (12-13c), the lobby
  boss       a death in a boss test (파수꾼): the fight pauses and stays (body, health, #mbLive) until 돌아가기 ->
             mboss/test/defeat; the same fight as a run's boss fight -> run/fail
  raiden     돌아가기 with a 나루카미 test flagged -> boss/raiden/test/defeat (precedence over the other two)
  dev        developer mode (the body is the player): locked in place, the room, the click through the room's interaction
  vanilla    a real death (/kill: vanilla health 0, deathCount) without and during the sequence (each phase): the old path
             (dead 1 while on the death screen, player/on_respawn at the respawn, run/fail with its big title)
  reload     /reload (rlk:load) in each phase, a relog (rlkLeave) in each phase: resolved to 돌아가기's result
  outside    rlk:fix in the room (alive again -> back at the death spot), run/stop and rlk:reset in the room, the room's UI
             killed from outside (drawn again), death in the selection space, during 로노바's revive
  hold       a death while a boss's camera holds the player (mboss/cam/hold): released in the tick of the death, on the seat
             again the next tick, the sequence as anywhere else, 돌아가기 -> mboss/test/defeat
  pose       with lane DM's motion in the tree (char/motion/death/on; skipped on the stubs): a rig character out of a running
             attack clip and a mannequin character - the pose is on from T 0, the fade starts #dthFadeBf before #dmHead, the
             rig rides the avatar into the room and still shows the end frame, pose_off at 돌아가기 / rlk:fix / a real death
  cost       commands a tick the pack pays for the sequence while nobody is dying, and during each phase
"""
import collections
import math
import sys
import threading
import time
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / 'ze'))
from zworld import (Meter, new_world, start_run, click, doors, move_body, zone_of, mobs, body, pctx, face, ROOT)  # noqa: E402
from zprofile import set_mobs, fighter, set_char  # noqa: E402
from zsim import Ctx, Byte  # noqa: E402

ARGS = [a for a in sys.argv[1:] if not a.startswith('-')]
VERBOSE = '-v' in sys.argv[1:]
ONLY = None
if '--only' in sys.argv:
    ONLY = set(sys.argv[sys.argv.index('--only') + 1].split(','))
    ARGS = [a for a in ARGS if a != sys.argv[sys.argv.index('--only') + 1]]
DP = ARGS[0]
FAILS = []
N = [0]
ROOM = (120.5, 195.0, 3.5)
LOBBY = (93.5, 193.0, 32.5)
AVR = (120.5, 196.0, 7.8)       # the avatar in the room
FADE = '"font":"rlk:fade"'
XHAIR = '"font":"rlk:hud"'


def ck(name, ok, detail=''):
    N[0] += 1
    if ok:
        if VERBOSE:
            print('   ok  ', name)
    else:
        FAILS.append(name)
        print('   FAIL', name, '|', str(detail)[:600])


def P(s):
    return ('e', s.player.id)


def sc(s, o, h=None):
    return s.sc(h or P(s), o) or 0


def near(a, b, d=0.05):
    return math.dist(a, b) <= d


def av(s):
    return next((e for e in s.ents if e.alive and 'rlk_av' in e.tags), None)


def ui(s, tag='rlk_dth'):
    return [e for e in s.ents if e.alive and tag in e.tags]


def titles(s):
    return [o[0] for o in s.out if o[0].startswith('title ') and ' actionbar ' not in o[0]]


def tick(s, n=1, log=None):
    for _ in range(n):
        s.tick()
        if log is not None:
            log.append((sc(s, 'dthP'), sc(s, 'dthT'), titles(s), list(s.player.pos), [o[0] for o in s.out]))


def kill0(s, log=None):
    """Health 0 as a hit leaves it; the next tick is T 0 (player/health_tick -> player/die)."""
    s.setsc(P(s), 'curHealth', 0)
    tick(s, 1, log)


def to_T(s, t, log=None):
    """Run until the tick T = t has been processed (dthT counts the ticks done in phases 1 and 2)."""
    k = 0
    while sc(s, 'dthP') in (1, 2) and sc(s, 'dthT') <= t and k < 5000:
        tick(s, 1, log)
        k += 1


def aim(s, x, y=194.41, z=9.92):
    e = (s.player.pos[0], s.player.pos[1] + s.player.data.get('eye', 1.62), s.player.pos[2])
    dx, dy, dz = x - e[0], y - e[1], z - e[2]
    s.player.rot = [math.degrees(math.atan2(-dx, dz)), -math.degrees(math.atan2(dy, math.hypot(dx, dz)))]


def aim_awaken(s):
    aim(s, 121.8)


def aim_back(s):
    aim(s, 119.2)


def press(s):
    """A left click as the client sends it: on the input shield in front of the eyes (F5), on the room's own interaction in
    developer mode (no input shield there)."""
    if sc(s, 'devMode') == 1:
        for e in ui(s, 'rlk_dth_int'):
            e.nbt['attack'] = {'player': [0, 0, 0, 1], 'timestamp': s.gt}
            return True
        return False
    return click(s)


def go_back(s, log=None):
    """Aim at 돌아가기, press, and run until the sequence is over."""
    aim_back(s)
    tick(s, 2, log)
    press(s)
    k = 0
    while sc(s, 'dthP') != 0 and k < 60:
        tick(s, 1, log)
        k += 1
    return k


def called(s, fid, c0):
    return s.incl[fid] - c0.get(fid, 0) > 0


def snap(s):
    return collections.Counter(s.incl)


def world(char=None):
    s = new_world(DP)
    if char:
        set_char(s, char)
    tick(s, 20)
    s.errors.clear()
    s.trace_out = True
    # the simulator's player has no Dimension tag (the game's has): the death spot's `ret.dim` (as lvup/toggle's) reads it
    s.player.nbt['Dimension'] = 'minecraft:overworld'
    return s


def errs(s, name):
    ck(f'{name}: no simulator error', not s.errors, s.errors.most_common(6))


def alive_state(s, name, where=LOBBY):
    """What a respawn gives today (player/on_respawn) plus the sequence's own state gone."""
    p = P(s)
    a = av(s)
    ck(f'{name}: dthP 0, dthT 0, #dthOn 0, dead 0', (sc(s, 'dthP'), sc(s, 'dthT'), sc(s, '#dthOn', '#dthOn') if False else s.sc('#dthOn', 'tmp') or 0, sc(s, 'dead')) == (0, 0, 0, 0),
       (sc(s, 'dthP'), sc(s, 'dthT'), s.sc('#dthOn', 'tmp'), sc(s, 'dead')))
    ck(f'{name}: health full, shield 0', sc(s, 'curHealth') == sc(s, 'maxHealth') > 0 and sc(s, 'shieldHP') == 0, (sc(s, 'curHealth'), sc(s, 'maxHealth')))
    ck(f'{name}: no entity of the death room is left', not ui(s), [sorted(e.tags) for e in ui(s)])
    ck(f'{name}: no lock modifier is left on the player',
       not any('rlk:death' in str(v) for v in s.player.attrs.values()), s.player.attrs)
    if where is not None:
        ck(f'{name}: the player is at {where}', near(body(s).pos, where, 1.0), (s.player.pos, body(s).pos))
    if sc(s, 'devMode') != 1:
        ck(f'{name}: the avatar is the body again, with gravity, not invulnerable',
           a is not None and 'rlk_body' in a.tags and not a.nbt.get('NoGravity') and not a.nbt.get('Invulnerable'),
           (a and sorted(a.tags), a and a.nbt.get('NoGravity'), a and a.nbt.get('Invulnerable')))


# ============================================================================================================ timeline
def timeline():
    s = world()
    p = P(s)
    c = lambda n: s.sc(n, 'tmp')  # noqa: E731
    ck('load: the timeline constants', (c('#dthFade'), c('#dthFadeBf'), c('#dthFadeN'), c('#dthRoom'), c('#dthLift'), c('#dthLiftN'), c('#dthBtn'), c('#dthOut'),
                                       c('#dthOutH'), c('#dthIn')) == (20, 2, 30, 52, 58, 12, 80, 10, 2, 15), '')
    ck('load: objectives dthP / dthT', 'dthP' in s.criteria and 'dthT' in s.criteria, '')
    pos0 = list(body(s).pos)
    log = []
    kill0(s, log)
    ck('T 0: the player entity is alive (not killed), dead 1, curHealth 0, phase 1', s.player.alive and sc(s, 'dead') == 1 and sc(s, 'curHealth') == 0 and sc(s, 'dthP') == 1,
       (s.player.alive, sc(s, 'dead'), sc(s, 'curHealth'), sc(s, 'dthP')))
    ck('T 0: vanilla health untouched (1024)', float(s.player.nbt.get('Health', 0)) >= 1024.0, s.player.nbt.get('Health'))
    out0 = log[0][4]
    ck('T 0: one low vanilla sound', sum(o.startswith('playsound minecraft:block.beacon.deactivate') for o in out0) == 1, [o for o in out0 if o.startswith('playsound')])
    ck('T 0: the title slot is cleared after the tick\'s crosshair', 'title @s clear' in log[0][2] and log[0][2][-1] == 'title @s clear', log[0][2])
    ck('T 0: the avatar is invulnerable, still the body, the camera still rides it',
       av(s) is not None and av(s).nbt.get('Invulnerable') and 'rlk_body' in av(s).tags and s.player.vehicle is not None and 'rlk_vseat' in s.player.vehicle.tags, '')
    to_T(s, 51, log)
    fades = {i: [t for t in tl if t.startswith('title @s times')] for i, (_, _, tl, _, _) in enumerate(log) if any(FADE in t for t in tl)}
    ck('T 20: the fade to black starts (title times 30 60 0 + the black glyph)', fades.get(20) == ['title @s times 30 60 0'], fades)
    ck('T 50: full black re-sent (times 0 26 0)', fades.get(50) == ['title @s times 0 26 0'], fades)
    ck('T 1-51: no other title command (no crosshair, nothing of another system)',
       all(not tl or i in (20, 50) for i, (_, _, tl, _, _) in enumerate(log) if 1 <= i <= 51), [(i, l[2]) for i, l in enumerate(log) if l[2]])
    ck('T 0-51: phase 1, the player stays on the seat at the death spot', all(l[0] == 1 for l in log) and near(body(s).pos, pos0, 0.01) and s.player.vehicle is not None,
       (body(s).pos, pos0))
    tick(s, 1, log)       # T 52
    a = av(s)
    ck('T 52: phase 2, the player in the death room, off the seat, scale back', sc(s, 'dthP') == 2 and near(s.player.pos, ROOM) and s.player.vehicle is None
       and not [e for e in s.ents if e.alive and 'rlk_vseat' in e.tags], (sc(s, 'dthP'), s.player.pos))
    ck('T 52: the player looks south, level (yaw 0, pitch 0)', abs(s.player.rot[0]) < 0.01 and abs(s.player.rot[1]) < 0.01, s.player.rot)
    ck('T 52: the avatar stands in the middle (120.5 196 7.8), faces the camera (yaw 180), no gravity, not the body',
       a is not None and near(a.pos, (120.5, 196.0, 7.8)) and abs(abs(a.rot[0]) - 180) < 0.01 and a.nbt.get('NoGravity') and 'rlk_body' not in a.tags,
       a and (a.pos, a.rot, sorted(a.tags)))
    ck('T 52: full black re-sent in the same tick', fades.get(52) is None and [t for t in log[52][2] if t.startswith('title @s times')] == ['title @s times 0 26 0']
       and any(FADE in t for t in log[52][2]), log[52][2])
    ck('T 52: the room is built (black box, pillar, barriers, light at the avatar)',
       s.block_at((120, 194, 3)) == 'minecraft:barrier' and s.block_at((113, 195, 5)) == 'minecraft:black_concrete'
       and s.block_at((127, 195, 5)) == 'minecraft:black_concrete' and s.block_at((120, 195, 4)) == 'minecraft:barrier'
       and s.block_at((120, 197, 7)).startswith('minecraft:light') and s.block_at((120, 195, 7)) == 'minecraft:air',
       [s.block_at(q) for q in ((120, 194, 3), (113, 195, 5), (120, 195, 4), (120, 197, 7))])
    t = {tuple(sorted(e.tags)): e for e in ui(s) if e.etype == 'text_display'}
    ck('T 52: the title text and the two buttons on the wall (각성 left = +x, 돌아가기 right)', len(t) == 3
       and '사망했습니다!' in str(t[('rlk_dth', 'rlk_dth_ttl')].nbt.get('text')) and '각성' in str(t[('rlk_dth', 'rlk_dth_b1', 'rlk_dth_btn')].nbt.get('text'))
       and '돌아가기' in str(t[('rlk_dth', 'rlk_dth_b2', 'rlk_dth_btn')].nbt.get('text'))
       and t[('rlk_dth', 'rlk_dth_b1', 'rlk_dth_btn')].pos[0] > 120.5 > t[('rlk_dth', 'rlk_dth_b2', 'rlk_dth_btn')].pos[0], list(t))
    bg = ui(s, 'rlk_dth_bg')
    sc_ = (bg[0].nbt.get('transformation') or {}).get('scale') if bg else None
    ck('T 52: the black lining (12-13c: night vision shows the texture of the concrete): one item_display with the model rlk:fade/room in '
       'the middle of the room, scaled to its inside; its south face (z 9.96) is behind the texts (z 9.92) and in front of the wall (z 10)',
       len(bg) == 1 and bg[0].etype == 'item_display' and 'rlk:fade/room' in str(bg[0].nbt.get('item')) and near(bg[0].pos, (120.5, 195.5, 5.5))
       and sc_ is not None and [round(float(x), 2) for x in sc_] == [12.98, 12.98, 8.98]
       and 9.92 < 5.5 + 8.98 / 2 - 0.03 < 10.0 and all(e.pos[2] <= 9.92 for e in t.values()), (len(bg), sc_))
    lay = layout(s)
    ck('layout: the three elements are on screen and do not overlap (title / avatar / buttons, vertical angles)', lay['ok'], lay)
    to_T(s, 57, log)
    ck('T 53-57: still black: no title command', all(not log[i][2] for i in range(53, 58)), [(i, log[i][2]) for i in range(53, 58)])
    to_T(s, 58, log)
    ck('T 58: the black lifts (title times 0 0 12, the title itself is not re-sent)', log[58][2] == ['title @s times 0 0 12'], log[58][2])
    to_T(s, 74, log)
    first_x = next((i for i, l in enumerate(log) if i > 0 and any(XHAIR in t for t in l[2])), None)
    ck('the crosshair comes back after the lift (first sent at T 70-74), then every 10 ticks', first_x is not None and 70 <= first_x <= 74, first_x)
    ck('T 59-first crosshair: no title command', all(not log[i][2] for i in range(59, first_x or 59)), '')
    # the buttons are dead until T 80: aim at 돌아가기 and click (T 75-78)
    hp = (sc(s, 'curHealth'), sc(s, 'dead'))
    aim_back(s)
    tick(s, 1, log)
    press(s)
    tick(s, 2, log)
    ck('before T 80 an aimed button does not react and a click does nothing', sc(s, 'dthT') <= 80 and sc(s, 'dthP') == 2 and not ui(s, 'rlk_dth_hl')
       and (s.sc('#dthHov', 'tmp') or 0) == 0, (sc(s, 'dthT'), sc(s, 'dthP')))
    s.player.rot = [0.0, 0.0]
    to_T(s, 82, log)
    ck('T 80-: looking at the avatar (straight ahead): no button aimed', (s.sc('#dthHov', 'tmp') or 0) == 0 and not ui(s, 'rlk_dth_hl'), s.sc('#dthHov', 'tmp'))
    # hover 각성
    aim_awaken(s)
    tick(s, 1, log)
    b1 = ui(s, 'rlk_dth_b1')[0]
    b2 = ui(s, 'rlk_dth_b2')[0]
    ck('aiming at 각성: it grows and brightens (scale 1.85, the brighter background), one hover tick sound', s.sc('#dthHov', 'tmp') == 1 and 'rlk_dth_hl' in b1.tags
       and abs(float(b1.nbt['transformation']['scale'][0]) - 1.85) < 1e-6 and int(b1.nbt['background']) == -665833424 and 'rlk_dth_hl' not in b2.tags
       and sum('note_block.hat' in o for o in log[-1][4]) == 1, (s.sc('#dthHov', 'tmp'), sorted(b1.tags), b1.nbt.get('transformation'), [o for o in log[-1][4] if 'playsound' in o]))
    tick(s, 3, log)
    ck('holding the aim: no more hover sounds, no more writes', not any('note_block.hat' in o for l in log[-3:] for o in l[4]), '')
    # the hit zone: every point of the drawn button counts, the gap between the buttons and the avatar do not
    hits = {}
    for x, y, want in ((121.8, 194.41, 1), (121.0, 194.41, 1), (122.6, 194.41, 1), (121.8, 194.25, 1), (121.8, 194.62, 1), (119.2, 194.41, 2), (118.4, 194.41, 2),
                       (120.0, 194.41, 2), (120.5, 194.41, 0), (121.8, 195.2, 0), (119.2, 193.6, 0), (120.5, 196.6, 0), (123.3, 194.41, 0), (117.7, 194.41, 0)):
        aim(s, x, y)
        tick(s, 1, log)
        hits[(x, y)] = (s.sc('#dthHov', 'tmp') or 0, want)
    ck('the hit zones: both buttons over their whole face, nothing between them, above, below or at the avatar', all(g == w for g, w in hits.values()), hits)
    # 각성: deny sound + one line, nothing else changes
    aim_awaken(s)
    tick(s, 2, log)
    before = (sc(s, 'dthP'), sc(s, 'dead'), sc(s, 'curHealth'), list(s.player.pos), len(ui(s)), s.sc('#active', 'room'))
    press(s)
    tick(s, 1, log)
    o = log[-1][4]
    ck('각성: the deny sound and the line 아직 준비 중입니다 (action bar)', any('note_block.bass' in x for x in o) and any('아직 준비 중입니다' in x and 'actionbar' in x for x in o),
       [x for x in o if 'playsound' in x or 'actionbar' in x])
    tick(s, 6, log)
    ck('각성: nothing else changes (phase, dead, health, place, the room\'s entities)',
       before == (sc(s, 'dthP'), sc(s, 'dead'), sc(s, 'curHealth'), list(s.player.pos), len(ui(s)), s.sc('#active', 'room')), before)
    ck('각성: the click\'s second recognition is swallowed (one deny line, 4 ticks)', sum(any('아직 준비 중입니다' in x for x in l[4]) for l in log[-7:]) == 1, '')
    # long stay: nothing drifts
    tick(s, 300, log)
    ck('300 ticks in the room: phase 2, the player and the avatar in place, the crosshair re-sent every 10 ticks and no other title',
       sc(s, 'dthP') == 2 and near(s.player.pos, ROOM) and near(av(s).pos, (120.5, 196.0, 7.8))
       and all(all(XHAIR in t or t == 'title @s times 0 25 0' for t in l[2]) for l in log[-300:])
       and sum(any(XHAIR in t for t in l[2]) for l in log[-300:]) == 30, (s.player.pos, av(s).pos))
    ck('in the room the action bar (health line) rests', not any(' actionbar ' in o_ and '❤' in o_ for l in log[-300:] for o_ in l[4]), '')
    # 돌아가기
    c0 = snap(s)
    aim_back(s)
    tick(s, 2, log)
    ck('aiming at 돌아가기: it is the one highlighted', s.sc('#dthHov', 'tmp') == 2 and 'rlk_dth_hl' in b2.tags and 'rlk_dth_hl' not in b1.tags, '')
    press(s)
    i0 = len(log)
    tick(s, 1, log)
    ck('돌아가기: phase 3, the screen goes black over 10 ticks (times 10 40 0 + the black glyph), a soft sound', sc(s, 'dthP') == 3
       and log[-1][2][-2:-1] == ['title @s times 10 40 0'] and FADE in log[-1][2][-1] and any('portal.trigger' in x for x in log[-1][4]),
       log[-1][2])
    press(s)
    k = 0
    while sc(s, 'dthP') != 0 and k < 40:
        tick(s, 1, log)
        k += 1
    ck('돌아가기: the result comes 12 ticks after the press (10 black + 2), no title command in between', k == 12 and all(not l[2] for l in log[i0 + 1:-1]),
       (k, [l[2] for l in log[i0 + 1:-1] if l[2]]))
    last = log[-1][2]
    ck('돌아가기 with no run and no test: player/on_respawn, then lobby/go (the "none of these" case)', called(s, 'rlk:player/on_respawn', c0) and called(s, 'rlk:lobby/go', c0)
       and not called(s, 'rlk:run/fail', c0) and sc(s, 'lobRoom') == 1, '')
    ck('the lobby fades in: times 0 3 15 + the black glyph is the last title command of that tick', last[-2:-1] == ['title @s times 0 3 15'] and FADE in last[-1], last)
    alive_state(s, 'after 돌아가기')
    ck('after 돌아가기: view/sync put the avatar at the player', near(av(s).pos, s.player.pos, 0.01) or s.player.vehicle is not None, (av(s).pos, s.player.pos))
    tick(s, 40, log)
    xs = [i for i, l in enumerate(log[-40:]) if any(XHAIR in t for t in l[2])]
    ck('the crosshair is back after the fade-in (first at +19..+24), nothing else on the title slot before it, the camera rides again',
       xs and 18 <= xs[0] <= 24 and all(not l[2] for l in log[-40:][:xs[0]]) and s.player.vehicle is not None and 'rlk_vseat' in s.player.vehicle.tags, xs)
    ck('the action bar is back', any('❤' in o_ for l in log[-10:] for o_ in l[4]), '')
    errs(s, 'timeline')
    # the constants move the timeline; lane DM's head-drop tick moves the fade start
    s.setsc('#dthRoom', 'tmp', 40)
    s.setsc('#dthLift', 'tmp', 44)
    s.setsc('#dthLiftN', 'tmp', 6)
    s.setsc('#dthBtn', 'tmp', 55)
    s.setsc('#dmHead', 'tmp', 16)
    log = []
    kill0(s, log)
    to_T(s, 60, log)
    f = {i: [t for t in l[2] if 'times' in t] for i, l in enumerate(log) if l[2] and not any(XHAIR in t for t in l[2])}
    ck('constants: #dmHead 16 -> the fade starts at 14 (2 ticks before), 24 ticks long (black by 38), room at 40, lift 44 over 6',
       f.get(14) == ['title @s times 24 60 0'] and f.get(38) == ['title @s times 0 24 0'] and f.get(40) == ['title @s times 0 24 0'] and f.get(44) == ['title @s times 0 0 6']
       and log[39][0] == 1 and log[40][0] == 2, f)
    aim_back(s)
    tick(s, 2, log)
    ck('constants: the buttons react from #dthBtn 55', s.sc('#dthHov', 'tmp') == 2, s.sc('#dthHov', 'tmp'))
    go_back(s, log)
    alive_state(s, 'after the second 돌아가기')
    errs(s, 'timeline (constants)')
    return s, log


def layout(s):
    """The picture from the player's eye (the camera of every F5 setting and of first person: off the seat the camera sits at
    the eye, Camera.alignWithEntity with camera_distance 0). Vertical angles of the three elements (deg, up positive)."""
    eye = (ROOM[0], ROOM[1] + 1.62, ROOM[2])
    ang = lambda y, z: math.degrees(math.atan2(y - eye[1], z - eye[2]))  # noqa: E731
    t = next(e for e in ui(s, 'rlk_dth_ttl'))
    b = [e for e in ui(s, 'rlk_dth_btn')]
    a = av(s)
    title = (ang(t.pos[1], t.pos[2]), ang(t.pos[1] + 0.25 * 2.6, t.pos[2]))
    btn = (ang(b[0].pos[1] - 0.05, b[0].pos[2]), ang(b[0].pos[1] + 0.25 * 1.85 + 0.05, b[0].pos[2]))
    out = {'title': title, 'buttons': btn}
    ok = btn[0] > -30 and title[1] < 30
    if a is not None:
        # the avatar: kneeling it is about 1.3 high; even standing (1.8) it stays under the title
        body_ = (ang(a.pos[1], a.pos[2] - 0.45), ang(a.pos[1] + 1.3, a.pos[2] - 0.45), ang(a.pos[1] + 1.8, a.pos[2] - 0.45))
        out['avatar (feet, kneeling top, standing top)'] = body_
        ok = ok and btn[1] < body_[0] and body_[2] < title[0]
    bx = sorted(math.degrees(math.atan2(-(e.pos[0] - eye[0]), e.pos[2] - eye[2])) for e in b)
    out['buttons yaw'] = bx
    out['ok'] = ok and bx[0] < -8 and bx[1] > 8
    return out


# ============================================================================================================ room
def run_state(s):
    """What 'the run' is for the brief: the room flow's globals, every zone and door with all their scores, the mobs and their health."""
    def allsc(e, skip=()):
        return tuple(sorted((o, v) for (h, o), v in s.scores.items() if h == ('e', e.id) and o not in skip))
    g = {h: v for (h, o), v in s.scores.items() if o == 'room' and isinstance(h, str)}
    zones = sorted((s.sc(('e', e.id), 'zid') or 0, tuple(round(x, 3) for x in e.pos), allsc(e)) for e in s.ents if e.alive and 'rlk_zone' in e.tags)
    drs = sorted((tuple(round(x, 3) for x in e.pos), allsc(e)) for e in s.ents if e.alive and 'rlk_door' in e.tags)
    ms = sorted((e.id, e.etype, s.sc(('e', e.id), 'mhpC'), s.sc(('e', e.id), 'mhpM')) for e in mobs(s))
    return {'globals': g, 'zones': zones, 'doors': drs, 'mobs': ms}


def state_diff(a, b):
    out = []
    for k in a:
        if a[k] != b[k]:
            if isinstance(a[k], dict):
                out.append((k, {q: (a[k].get(q), b[k].get(q)) for q in set(a[k]) | set(b[k]) if a[k].get(q) != b[k].get(q)}))
            else:
                out.append((k, [x for x in a[k] if x not in b[k]][:3], [x for x in b[k] if x not in a[k]][:3]))
    return out


def fight_world(n=5):
    s = world()
    start_run(s)
    d = doors(s, 1)[0]
    b = body(s)
    dx, dz = d.pos[0] - b.pos[0], d.pos[2] - b.pos[2]
    L = math.hypot(dx, dz)
    s.inputs = set()
    move_body(s, (d.pos[0] - dx / L * 3.2, 201.0, d.pos[2] - dz / L * 3.2))
    tick(s, 6)
    move_body(s, (d.pos[0] - dx / L * 2.0, 201.0, d.pos[2] - dz / L * 2.0))
    tick(s, 5)
    z2 = zone_of(s, 2)
    move_body(s, (z2.pos[0], z2.pos[1], z2.pos[2]))
    tick(s, 30)
    set_mobs(s, n, hp=200000)
    f = fighter()
    for k in range(30):
        f(s, k)
        s.tick()
    s.inputs = set()
    s.errors.clear()
    return s


# scores of the player that move by themselves in any 51 ticks of standing still (clocks, periodic scans, the combo winding
# down, the body's position stamp to 0.01, the swing hold the old `dead` guard drops) and the sequence's own (dthT, hpOk)
PLAYER_TICKING = {'dthT', 'vBig', 'hudHold', 'sneakT', 'vTtp', 'ttlT', 'hpOk', 'lcSeen', 'scanTick', 'manageTick', 'cboIdle', 'comboStep', 'swHold',
                  'dashPX', 'dashPZ', 'dmT',      # dmT: lane DM's frame clock (when the tree carries the motion)
                  'swT', 'swPrev'}                # the swing slow's tick count (12-13; player/swing/tick winds it down with atkCD)


def pscores(s):
    return {o: v for (h, o), v in s.scores.items() if h == P(s)}


def throw(s, k):
    """Everything that used to reach a player, thrown at the dying one in one tick (between ticks: as functions other systems call)."""
    c = pctx(s)
    s.setsc('#dmgIn', 'tmp', 500)
    s.setsc(P(s), 'hurtElem', 1)
    s.call('rlk:player/take_damage', c)
    s.setsc('#dmg', 'tmp', 300)
    s.setsc('#elem', 'tmp', 2)
    s.call('rlk:player/hurt_elem', c)
    s.setsc('#heal', 'tmp', 50)
    s.call('rlk:player/heal', c)
    s.call('rlk:player/die', c)
    s.call('rlk:combat/rclick_do', c)
    s.call('rlk:lvup/toggle', c)
    s.call('rlk:view/map_toggle', c)
    if k % 3 == 0:
        click(s)
    s.inputs = {'f', 'jump', 'sprint'} if k % 2 else {'b', 'l', 'sneak'}


def room():
    s = fight_world(5)
    ck('room: a fight with 5 mobs alive', len(mobs(s)) == 5 and (s.sc('#combat', 'room') or 0) >= 1 and s.sc('#active', 'room') == 1, (len(mobs(s)), s.sc('#combat', 'room')))
    for e in mobs(s):                     # they do not die of the fight's leftovers while we compare
        s.setsc(('e', e.id), 'mhpC', 200000)
    tick(s, 3)
    st0 = run_state(s)
    gold0 = sc(s, 'gold')
    log = []
    kill0(s, log)
    pos0 = list(body(s).pos)
    ck('room T 0: not killed, phase 1', s.player.alive and sc(s, 'dthP') == 1 and sc(s, 'dead') == 1, '')
    ps0 = pscores(s)
    b = body(s)
    gold = s.add_ent('item', (b.pos[0] + 3.0, b.pos[1] + 0.5, b.pos[2]), (0.0, 0.0), ['rlk_gold'])
    s.setsc(('e', gold.id), 'life', 20)
    s.setsc(('e', gold.id), 'gval', 7)
    orb = s.add_ent('marker', (b.pos[0] + 0.5, b.pos[1], b.pos[2]), (0.0, 0.0), ['rlk_healorb'])
    gpos = list(gold.pos)
    moved = []
    snds = 0
    for k in range(1, 52):
        throw(s, k)
        if k in (8, 9, 10, 30):
            av(s).motion = [0.6, 0.0, -0.4]       # a mob pushes the body
        tick(s, 1, log)
        snds += sum('beacon.deactivate' in o for o in log[-1][4])
        moved.append(math.hypot(av(s).pos[0] - pos0[0], av(s).pos[2] - pos0[2]))
    ps1 = pscores(s)
    diff = {o: (ps0.get(o), ps1.get(o)) for o in set(ps0) | set(ps1) if ps0.get(o) != ps1.get(o) and o not in PLAYER_TICKING}
    ck('locked: hits, reaction damage, heals, a second death signal, clicks, right clicks, Shift+F, the map key, movement keys for 51 ticks: '
       'no score of the player changes (but the sequence\'s clock and the HUD\'s)', not diff, diff)
    ck('locked: health 0, dead 1, phase 1 on its own clock (T 51 done)', sc(s, 'curHealth') == 0 and sc(s, 'dead') == 1 and sc(s, 'dthP') == 1 and sc(s, 'dthT') == 52,
       (sc(s, 'curHealth'), sc(s, 'dthT')))
    ck('locked: the death sound and the pose start are not repeated by the second death signals', snds == 0, snds)
    ck('locked: a pushed body (ticks 8-10 and 30) is back on its spot one tick after the push ends, never further than one push',
       max(moved) < 0.75 and all(m < 0.021 for i, m in enumerate(moved, 1) if i not in (8, 9, 10, 30)), [round(m, 3) for m in moved[6:14]])
    ck('locked: no knockback carrier, no selection space, no map', not [e for e in s.ents if e.alive and 'rlk_plkb' in e.tags] and sc(s, 'pkMode') == 0 and sc(s, 'vMap') == 0, '')
    ck('locked: gold and the heal orb stay where they are (not flown to the body, not absorbed)', gold.alive and orb.alive and near(gold.pos, gpos, 0.6) and sc(s, 'gold') == gold0,
       (gold.alive, orb.alive, gold.pos, gpos))
    ck('locked: the mobs are all still there', len(mobs(s)) == 5, len(mobs(s)))
    to_T(s, 60, log)
    ck('room T 52: the player is in the death room, nothing is the body in the world', near(s.player.pos, ROOM) and not [e for e in s.ents if e.alive and 'rlk_body' in e.tags], '')
    for k in range(5):
        throw(s, k)
        tick(s, 1, log)
    st1 = run_state(s)
    ck('room: the run state at T 60+ equals T -1 (#active, #combat and the other room globals, zones, doors, mobs and their health)', st1 == st0, state_diff(st0, st1))
    tick(s, 90, log)
    st2 = run_state(s)
    ck('room: and at T 155', st2 == st0, state_diff(st0, st2))
    ck('room: the room globals say the fight is on', s.sc('#active', 'room') == 1 and (s.sc('#combat', 'room') or 0) >= 1, '')
    ck('room: gold and the heal orb are still in the fight room', gold.alive and orb.alive, '')
    errs(s, 'room (dying, in the room)')
    c0 = snap(s)
    n0 = len(log)
    go_back(s, log)
    outs = [o for l in log[n0:] for o in l[4]]
    ck('room 돌아가기: player/on_respawn -> run/fail (run/end, player/reset_one, lobby/go), no test defeat',
       all(called(s, f, c0) for f in ('rlk:player/on_respawn', 'rlk:run/fail', 'rlk:run/end', 'rlk:player/reset_one', 'rlk:lobby/go'))
       and not called(s, 'rlk:mboss/test/defeat', c0) and not called(s, 'rlk:boss/raiden/test/defeat', c0), '')
    ck('room 돌아가기: no big 런 실패 title on this path, and no chat line (the user 12-13c: the retry-by-command line is gone)', not any('런 실패' in o for o in outs) and not any('처음부터 다시 시작합니다' in o for o in outs)
       and sum(o.startswith('tellraw') and '쓰러졌습니다' in o for o in outs) == 0, [o[:80] for o in outs if 'title' in o and 'actionbar' not in o][-6:])
    ck('room 돌아가기: the run is over (#active 0, no mobs, #combat 0)', s.sc('#active', 'room') == 0 and not mobs(s) and (s.sc('#combat', 'room') or 0) == 0, (s.sc('#active', 'room'), len(mobs(s))))
    alive_state(s, 'room 돌아가기')
    tick(s, 30)
    errs(s, 'room (돌아가기)')
    return s


# ============================================================================================================ boss
def boss_world():
    s = world()
    s.storage.setdefault('rlk:room', {})['ready'] = Byte(1)
    s.storage.setdefault('rlk:config', {})['start_picks'] = 0
    return s


def boss_start(s):
    s.call('rlk:mboss/test/start', pctx(s), {'id': 'guardian'})
    k = 0
    while s.sc('#mbLive', 'mb') != 1 and k < 6000:
        s.tick()
        k += 1
    f = fighter()
    for k in range(80):
        f(s, k)
        s.tick()
    s.inputs = set()
    s.errors.clear()


def boss_state(s):
    b = next((e for e in s.ents if e.alive and 'rlk_mb_body' in e.tags), None)
    g = {h: v for (h, o), v in s.scores.items() if o == 'mb' and isinstance(h, str) and h in ('#mbLive', '#mbOn', '#mbTest', '#mbSt', '#mbHp', '#mbHpMax', '#mbPh')}
    return {'body': b is not None and (b.id, tuple(round(x, 3) for x in b.pos), s.sc(('e', b.id), 'mhpC'), s.sc(('e', b.id), 'mhpM')), 'globals': g}


def boss():
    s = boss_world()
    boss_start(s)
    ck('boss test: the fight is live (파수꾼)', s.sc('#mbLive', 'mb') == 1 and s.sc('#mbTest', 'mb') == 1 and boss_state(s)['body'], boss_state(s))
    log = []
    kill0(s, log)
    ck('boss T 0: not killed, phase 1', s.player.alive and sc(s, 'dthP') == 1, '')
    tick(s, 2, log)
    st0 = boss_state(s)
    ck('boss T 2: the fight is paused by the old `dead` guard (#mbPause 1), its bars hidden', s.sc('#mbPause', 'mb') == 1, s.sc('#mbPause', 'mb'))
    for k in range(3, 52):
        throw(s, k)
        tick(s, 1, log)
    ck('boss: health 0, dead 1 through the phase', sc(s, 'curHealth') == 0 and sc(s, 'dead') == 1 and sc(s, 'dthP') == 1, '')
    to_T(s, 160, log)
    st1 = boss_state(s)
    ck('boss: at T 160 the fight is still there and unchanged (body, place, health, #mbLive, #mbTest, phase)', st1 == st0 and st1['body'] and s.sc('#mbLive', 'mb') == 1, (st0, st1))
    ck('boss: nothing of the engine wrote the title slot while in the room (crosshair only)',
       all(all(XHAIR in t or t == 'title @s times 0 25 0' for t in l[2]) for l in log[80:]), [l[2] for l in log[80:] if l[2]][:3])
    errs(s, 'boss test (dying, in the room)')
    c0 = snap(s)
    n0 = len(log)
    go_back(s, log)
    outs = [o for l in log[n0:] for o in l[4]]
    last = log[-1][2]
    ck('boss test 돌아가기: mboss/test/defeat (not run/fail)', called(s, 'rlk:mboss/test/defeat', c0) and not called(s, 'rlk:run/fail', c0)
       and not called(s, 'rlk:boss/raiden/test/defeat', c0), '')
    ck('boss test 돌아가기: the fade owns the title slot (empty subtitle, then times 0 3 15 + the black glyph last), the chat line stays',
       last[-3:-1] == ['title @s subtitle ""', 'title @s times 0 3 15'] and FADE in last[-1] and any(o.startswith('tellraw') for o in outs), last[-4:])
    ck('boss test 돌아가기: the fight is gone, the test flag down', s.sc('#mbLive', 'mb') != 1 and s.sc('#mbTest', 'mb') == 0 and not boss_state(s)['body'], boss_state(s))
    alive_state(s, 'boss test 돌아가기')
    tick(s, 40)
    errs(s, 'boss test (돌아가기)')
    # the same fight as a run's boss fight: the run is the consequence
    boss_start(s)
    s.setsc('#mbTest', 'mb', 0)
    s.setsc('#active', 'room', 1)
    log = []
    kill0(s, log)
    to_T(s, 90, log)
    ck('boss fight of a run: in the room, the fight still live', sc(s, 'dthP') == 2 and s.sc('#mbLive', 'mb') == 1 and s.sc('#active', 'room') == 1, '')
    c0 = snap(s)
    n0 = len(log)
    go_back(s, log)
    outs = [o for l in log[n0:] for o in l[4]]
    ck('boss fight of a run 돌아가기: run/fail (not the test defeat), no big title, the run and the fight over',
       called(s, 'rlk:run/fail', c0) and not called(s, 'rlk:mboss/test/defeat', c0) and not any('런 실패' in o for o in outs)
       and s.sc('#active', 'room') == 0 and s.sc('#mbLive', 'mb') != 1, (s.sc('#active', 'room'), s.sc('#mbLive', 'mb')))
    alive_state(s, 'boss fight of a run 돌아가기')
    tick(s, 40)
    errs(s, 'boss fight of a run')
    return s


def raiden():
    s = world()
    s.setsc('#rdTest', 'rd', 1)
    s.setsc('#mbTest', 'mb', 1)
    s.setsc('#active', 'room', 1)
    log = []
    kill0(s, log)
    to_T(s, 85, log)
    c0 = snap(s)
    go_back(s, log)
    ck('나루카미 test flagged (with the other two): boss/raiden/test/defeat only - the old precedence',
       called(s, 'rlk:boss/raiden/test/defeat', c0) and not called(s, 'rlk:mboss/test/defeat', c0) and not called(s, 'rlk:run/fail', c0), '')
    alive_state(s, 'raiden test 돌아가기')
    s.errors.clear()
    return s


# ============================================================================================================ dev
def dev():
    s = world()
    s.call('rlk:dev/on', pctx(s))
    tick(s, 5)
    s.errors.clear()
    ck('dev: no avatar, the player is the body', av(s) is None and 'rlk_body' in s.player.tags and sc(s, 'devMode') == 1, (av(s), sorted(s.player.tags)))
    log = []
    kill0(s, log)
    at = s.player.attrs
    ck('dev T 0: phase 1, the player is locked (speed, jump, knockback modifiers rlk:death)', sc(s, 'dthP') == 1 and str(at).count('rlk:death') == 3, at)
    # a vanilla hit on the player himself
    s.player.nbt['Health'] = 1000.0
    s.setsc(P(s), 'hpDmg', 24)
    tick(s, 2, log)
    ck('dev: a vanilla hit on the dying player is thrown away (health 0 stays, the vanilla bar is refilled)', sc(s, 'curHealth') == 0 and sc(s, 'dead') == 1 and sc(s, 'dthP') == 1
       and float(s.player.nbt['Health']) >= 1024.0, (sc(s, 'curHealth'), s.player.nbt['Health']))
    to_T(s, 84, log)
    ck('dev T 52+: in the room, title and buttons, the click interaction, no avatar, no crosshair title (first person has its own)',
       sc(s, 'dthP') == 2 and near(s.player.pos, ROOM) and len(ui(s, 'rlk_dth_btn')) == 2 and len(ui(s, 'rlk_dth_int')) == 1 and av(s) is None
       and not any(XHAIR in t for l in log[1:] for t in l[2]), (sc(s, 'dthP'), s.player.pos))
    fd = {i: [t for t in l[2] if 'times' in t] for i, l in enumerate(log) if l[2]}
    ck('dev: the same fade timeline (20 / 50 / 52 / 58)', (fd.get(20), fd.get(50), fd.get(52), fd.get(58)) == (['title @s times 30 60 0'], ['title @s times 0 26 0'],
                                                                                                         ['title @s times 0 26 0'], ['title @s times 0 0 12']), fd)
    aim_awaken(s)
    tick(s, 2, log)
    press(s)
    tick(s, 1, log)
    ck('dev: 각성 through the interaction: the deny line', any('아직 준비 중입니다' in o for o in log[-1][4]) and sc(s, 'dthP') == 2, '')
    tick(s, 6)
    c0 = snap(s)
    k = go_back(s, log)
    ck('dev: 돌아가기 through the interaction: 12 ticks, lobby/go', k == 12 and called(s, 'rlk:lobby/go', c0), k)
    alive_state(s, 'dev 돌아가기')
    ck('dev: still developer mode, the player is the body', sc(s, 'devMode') == 1 and 'rlk_body' in s.player.tags, '')
    tick(s, 20)
    errs(s, 'dev')
    return s


# ============================================================================================================ vanilla
def vkill(s):
    """/kill as the server leaves it for the functions: vanilla health 0, the deathCount statistic up."""
    s.player.nbt['Health'] = 0.0
    s.setsc(P(s), 'hpDth', sc(s, 'hpDth') + 1)


def respawn(s):
    s.player.nbt['Health'] = 20.0


def vanilla():
    s = world()
    start_run(s)
    s.errors.clear()
    # no sequence: the old path
    log = []
    vkill(s)
    tick(s, 3, log)
    ck('/kill: dead 1 by the old path, no sequence (dthP 0, #dthOn 0)', sc(s, 'dead') == 1 and sc(s, 'dthP') == 0 and (s.sc('#dthOn', 'tmp') or 0) == 0 and not ui(s), sc(s, 'dthP'))
    tick(s, 20, log)
    ck('/kill: nothing happens on the death screen (still dead, the run still on)', sc(s, 'dead') == 1 and s.sc('#active', 'room') == 1, '')
    # a death signal for a player on the vanilla death screen (seen on the real server: a console call of player/die)
    s.call('rlk:player/die', pctx(s))
    tick(s, 3, log)
    ck('/kill: a death signal on the death screen starts nothing (dthP 0, #dthOn 0, no room entity)',
       sc(s, 'dthP') == 0 and (s.sc('#dthOn', 'tmp') or 0) == 0 and sc(s, 'dead') == 1 and not ui(s), (sc(s, 'dthP'), s.sc('#dthOn', 'tmp')))
    c0 = snap(s)
    n0 = len(log)
    respawn(s)
    tick(s, 2, log)
    outs = [o for l in log[n0:] for o in l[4]]
    ck('/kill, respawn: player/on_respawn -> run/fail with its big title 런 실패 as before', called(s, 'rlk:player/on_respawn', c0) and called(s, 'rlk:run/fail', c0)
       and any('런 실패' in o for o in outs) and any('title @s times 10 50 20' == o for o in outs) and sc(s, 'dead') == 0 and sc(s, 'vBig') >= 60, [o[:70] for o in outs if 'title' in o][:6])
    tick(s, 80)
    # during phase 1 (in a run)
    start_run(s)
    log = []
    kill0(s, log)
    to_T(s, 12, log)
    vkill(s)
    tick(s, 1, log)
    ck('/kill in phase 1: the sequence is dropped (dthP 0, #dthOn 0, dead 1, title cleared), the avatar the body again',
       sc(s, 'dthP') == 0 and (s.sc('#dthOn', 'tmp') or 0) == 0 and sc(s, 'dead') == 1 and 'title @s clear' in log[-1][2] and 'rlk_body' in av(s).tags
       and not av(s).nbt.get('Invulnerable'), (sc(s, 'dthP'), log[-1][2]))
    tick(s, 15, log)
    ck('/kill in phase 1: then the old death screen wait (no fade title, still dead)', sc(s, 'dead') == 1 and not any(FADE in t for l in log[-15:] for t in l[2]), '')
    c0 = snap(s)
    n0 = len(log)
    respawn(s)
    tick(s, 2, log)
    outs = [o for l in log[n0:] for o in l[4]]
    ck('/kill in phase 1, respawn: run/fail with its big title', called(s, 'rlk:run/fail', c0) and any('런 실패' in o for o in outs) and sc(s, 'dead') == 0, '')
    alive_state(s, '/kill in phase 1, respawn')
    tick(s, 80)
    # during phase 2 (the room), in a run
    start_run(s)
    log = []
    kill0(s, log)
    to_T(s, 100, log)
    vkill(s)
    tick(s, 1, log)
    ck('/kill in the room: the sequence is dropped, the room\'s entities gone, the avatar the body again (gravity back)',
       sc(s, 'dthP') == 0 and sc(s, 'dead') == 1 and not ui(s) and 'rlk_body' in av(s).tags and not av(s).nbt.get('NoGravity'), sc(s, 'dthP'))
    tick(s, 10, log)
    c0 = snap(s)
    n0 = len(log)
    respawn(s)
    tick(s, 2, log)
    outs = [o for l in log[n0:] for o in l[4]]
    ck('/kill in the room, respawn: run/fail with its big title, the lobby', called(s, 'rlk:run/fail', c0) and any('런 실패' in o for o in outs), '')
    alive_state(s, '/kill in the room, respawn')
    tick(s, 80)
    # during phase 3, no run: the respawn is the old one (no lobby/go from the hook)
    log = []
    kill0(s, log)
    to_T(s, 85, log)
    aim_back(s)
    tick(s, 2, log)
    press(s)
    tick(s, 4, log)
    ck('phase 3 reached', sc(s, 'dthP') == 3, sc(s, 'dthP'))
    vkill(s)
    tick(s, 1, log)
    ck('/kill in phase 3: the sequence is dropped', sc(s, 'dthP') == 0 and sc(s, 'dead') == 1 and not ui(s), '')
    c0 = snap(s)
    respawn(s)
    tick(s, 2, log)
    ck('/kill in phase 3, respawn with no run: player/on_respawn, the hook\'s lobby line is not taken (as before)',
       called(s, 'rlk:player/on_respawn', c0) and not called(s, 'rlk:lobby/go', c0) and sc(s, 'dead') == 0, '')
    alive_state(s, '/kill in phase 3, respawn', where=None)
    errs(s, 'vanilla')
    return s


# ============================================================================================================ reload / relog
def reload_():
    s = world()

    def phase(which):
        log = []
        kill0(s, log)
        if which == 1:
            to_T(s, 25, log)
        elif which == 2:
            to_T(s, 100, log)
        else:
            to_T(s, 85, log)
            aim_back(s)
            tick(s, 2, log)
            press(s)
            tick(s, 5, log)
        ck(f'phase {which} reached', sc(s, 'dthP') == which, sc(s, 'dthP'))
        return log

    for which in (1, 2, 3):
        log = phase(which)
        s.call('rlk:load', ROOT)
        ck(f'/reload in phase {which}: load marks the sequence for resolution (#dthOn 2)', s.sc('#dthOn', 'tmp') == 2, s.sc('#dthOn', 'tmp'))
        c0 = snap(s)
        tick(s, 1, log)
        ck(f'/reload in phase {which}: resolved in the next tick to 돌아가기\'s result (player/on_respawn, lobby/go), the fade-in sent',
           called(s, 'rlk:player/on_respawn', c0) and called(s, 'rlk:lobby/go', c0) and any(FADE in t for t in log[-1][2]) and 'title @s times 0 3 15' in log[-1][2], log[-1][2])
        tick(s, 45, log)
        alive_state(s, f'/reload in phase {which}')
        ck(f'/reload in phase {which}: the view is rebuilt, the camera rides, the crosshair is back', av(s) is not None and s.player.vehicle is not None
           and any(XHAIR in t for l in log[-25:] for t in l[2]), '')
    s.call('rlk:load', ROOT)
    tick(s, 2)
    ck('/reload with nobody dying: nothing starts (#dthOn 0, dthP 0)', (s.sc('#dthOn', 'tmp') or 0) == 0 and sc(s, 'dthP') == 0 and sc(s, 'dead') == 0, s.sc('#dthOn', 'tmp'))
    tick(s, 40)
    for which in (1, 2, 3):
        log = phase(which)
        s.setsc(P(s), 'rlkLeave', 1)          # the player left and is back: the statistic is up in the first tick
        c0 = snap(s)
        tick(s, 1, log)
        ck(f'relog in phase {which}: resolved in the first tick back (player/on_respawn, lobby/go)', called(s, 'rlk:player/on_respawn', c0) and called(s, 'rlk:lobby/go', c0)
           and sc(s, 'rlkLeave') == 0, '')
        tick(s, 45, log)
        alive_state(s, f'relog in phase {which}')
    errs(s, 'reload / relog')
    return s


# ============================================================================================================ outside
def outside():
    s = world()
    # rlk:fix in the room: alive again -> back at the death spot
    spot = (96.5, 193.0, 36.5)
    move_body(s, spot)
    tick(s, 3)
    log = []
    kill0(s, log)
    to_T(s, 100, log)
    ck('in the room, the death spot remembered', sc(s, 'dthP') == 2 and abs(float(s.storage['rlk:death']['ret']['x']) - spot[0]) < 0.01, s.storage.get('rlk:death'))
    s.call('rlk:fix', pctx(s))
    tick(s, 2, log)
    ck('rlk:fix in the room: the sequence is dropped, the player and the avatar are back at the death spot, the title slot cleared',
       sc(s, 'dthP') == 0 and sc(s, 'dead') == 0 and near(body(s).pos, spot, 0.3) and any('title @s clear' in l[2] for l in log[-2:]), (sc(s, 'dthP'), body(s).pos))
    alive_state(s, 'rlk:fix in the room', where=spot)
    tick(s, 30, log)
    ck('rlk:fix in the room: the camera rides again, the crosshair is back', s.player.vehicle is not None and any(XHAIR in t for l in log[-30:] for t in l[2]), '')
    # rlk:fix in phase 1
    log = []
    kill0(s, log)
    to_T(s, 20, log)
    s.call('rlk:fix', pctx(s))
    tick(s, 2, log)
    ck('rlk:fix in phase 1: the sequence is dropped in place', sc(s, 'dthP') == 0 and sc(s, 'dead') == 0 and near(body(s).pos, spot, 0.3), body(s).pos)
    alive_state(s, 'rlk:fix in phase 1', where=spot)
    # the room's UI killed from outside
    log = []
    kill0(s, log)
    to_T(s, 100, log)
    for e in ui(s):
        s.kill_ent(e)
    tick(s, 2, log)
    ck('the room\'s texts killed from outside: drawn again in the next tick', len(ui(s, 'rlk_dth_btn')) == 2 and len(ui(s, 'rlk_dth_ttl')) == 1, len(ui(s)))
    go_back(s, log)
    alive_state(s, 'after the redraw, 돌아가기')
    tick(s, 30)
    errs(s, 'outside (fix, redraw)')
    # run/stop and rlk:reset while in the room
    start_run(s)
    log = []
    kill0(s, log)
    to_T(s, 100, log)
    s.call('rlk:run/stop', pctx(s))
    c0 = snap(s)
    tick(s, 2, log)
    ck('run/stop while in the room: the player was moved out -> resolved (player/on_respawn), no run, alive',
       called(s, 'rlk:player/on_respawn', c0) and s.sc('#active', 'room') == 0, '')
    alive_state(s, 'run/stop while in the room')
    tick(s, 40)
    start_run(s)
    log = []
    kill0(s, log)
    to_T(s, 100, log)
    s.call('rlk:reset', ROOT)
    tick(s, 3, log)
    ck('rlk:reset while in the room: no run, the sequence over, alive', s.sc('#active', 'room') == 0 and sc(s, 'dthP') == 0 and sc(s, 'dead') == 0, (sc(s, 'dthP'), sc(s, 'dead')))
    alive_state(s, 'rlk:reset while in the room')
    tick(s, 40)
    start_run(s)
    log = []
    kill0(s, log)
    to_T(s, 20, log)
    s.call('rlk:run/stop', pctx(s))
    tick(s, 3, log)
    ck('run/stop in phase 1: the sequence goes on where the player was put (the lobby), then the room', sc(s, 'dthP') == 1 and sc(s, 'dead') == 1 and near(body(s).pos, LOBBY, 1.0),
       (sc(s, 'dthP'), body(s).pos))
    to_T(s, 85, log)
    ck('run/stop in phase 1: the room is reached', sc(s, 'dthP') == 2 and near(s.player.pos, ROOM), '')
    go_back(s, log)
    alive_state(s, 'run/stop in phase 1, 돌아가기')
    tick(s, 40)
    errs(s, 'outside (run/stop, reset)')
    # death while in the selection space
    s.setsc(P(s), 'pkPending', 1)
    s.call('rlk:lvup/toggle', pctx(s))
    tick(s, 6)
    ck('in the selection space', sc(s, 'pkMode') >= 1 and s.player.vehicle is None, sc(s, 'pkMode'))
    log = []
    kill0(s, log)
    tick(s, 2, log)
    ck('death in the selection space: it is closed, the camera is back on the avatar, phase 1', sc(s, 'pkMode') == 0 and not [e for e in s.ents if e.alive and 'rlk_pk' in e.tags]
       and sc(s, 'dthP') == 1 and s.player.vehicle is not None, (sc(s, 'pkMode'), s.player.vehicle))
    to_T(s, 85, log)
    ck('death in the selection space: the room is reached', sc(s, 'dthP') == 2 and near(s.player.pos, ROOM), '')
    go_back(s, log)
    alive_state(s, 'death in the selection space, 돌아가기')
    s.setsc(P(s), 'pkPending', 0)
    tick(s, 40)
    errs(s, 'outside (selection space)')
    # 로노바: the first death is her revive (no sequence); a death signal while she is down starts the sequence
    set_char(s, 'ronova')
    tick(s, 20)
    s.errors.clear()
    log = []
    kill0(s, log)
    ck('로노바: health 0 the first time is her revive (rnDie on, no sequence, dead 0)', sc(s, 'rnDie') >= 1 and sc(s, 'dthP') == 0 and sc(s, 'dead') == 0, (sc(s, 'rnDie'), sc(s, 'dthP')))
    tick(s, 10, log)
    s.setsc(P(s), 'curHealth', 0)
    s.call('rlk:player/die', pctx(s))
    tick(s, 2, log)
    ck('로노바: a death signal while she is down (the chapter boss\'s loss): the sequence starts, her downed state is folded (rnDie 0, no ronova_die modifier)',
       sc(s, 'dthP') == 1 and sc(s, 'dead') == 1 and sc(s, 'rnDie') == 0 and 'ronova_die' not in str(s.player.attrs), (sc(s, 'dthP'), sc(s, 'rnDie'), s.player.attrs))
    to_T(s, 85, log)
    go_back(s, log)
    alive_state(s, '로노바 돌아가기')
    tick(s, 30)
    errs(s, 'outside (로노바)')
    # a rig character (아를레키노): the sequence end to end (lane DM's pose functions are whatever the tree carries)
    set_char(s, 'arlecchino')
    tick(s, 30)
    s.errors.clear()
    log = []
    # an attack clip is running when the health reaches 0: player/die leaves it for the death motion to take over (pose_on starts
    # "on whatever the avatar is"); what the motion does not take is ended by char/motion/tick's `dead` line in the same tick
    s.call('rlk:combat/on_attack', pctx(s))
    tick(s, 3)
    ck('아를레키노: an attack clip is running before the death', sc(s, 'pmActive') == 1, sc(s, 'pmActive'))
    die = Path(DP, 'data/rlk/function/player/die.mcfunction').read_text(encoding='utf-8').split('\n')
    cl = [l for l in die if 'char/motion/cleanup' in l and not l.startswith('#')]
    ck('player/die: the clip cleanup is on 로노바\'s revive line only (the death motion starts from the pose shown)',
       len(cl) == 1 and cl[0].startswith('execute if score #charN tmp matches 7 unless score @s rnRev matches 1..'), cl)
    kill0(s, log)
    ck('아를레키노: at the end of T 0 no clip runs (pmActive 0) and the sequence is on', sc(s, 'pmActive') == 0 and sc(s, 'dthP') == 1, (sc(s, 'pmActive'), sc(s, 'dthP')))
    to_T(s, 85, log)
    ck('아를레키노: the room is reached', sc(s, 'dthP') == 2 and near(s.player.pos, ROOM), '')
    go_back(s, log)
    alive_state(s, '아를레키노 돌아가기')
    tick(s, 30)
    errs(s, 'outside (아를레키노)')
    return s


# ============================================================================================================ hold
def hold():
    """A death while a boss's camera holds the player (mboss/cam/hold: spectator on the live camera, off the seat). The boss
    pauses on `dead`, so its request stops and rlk:tick releases the hold in the tick of the death (without mboss/cam/back:
    a dead player's place is not the hold's); the sequence's view (player/death/view -> view/ride_tick) seats the player again."""
    s = boss_world()
    boss_start(s)
    s.cmd(['summon', 'minecraft:item_display', '200', '204', '13', '{Tags:["rlk_mb_cam1"]}'], pctx(s))
    s.call('rlk:mboss/cam/hold', pctx(s))
    p = s.player
    ck('hold: held (the tag, spectator, off the seat, the hold\'s modifiers)', 'rlk_mb_camh' in p.tags and p.gamemode == 'spectator'
       and getattr(p, 'vehicle', None) is None and 'rlk:mb_cam' in str(p.attrs), (sorted(p.tags), p.gamemode))
    spot = tuple(av(s).pos)
    log = []
    kill0(s, log)
    ck('hold: T 0 - the sequence is on and the hold is released in the same tick (no tag, adventure, no modifier of the hold)',
       sc(s, 'dthP') == 1 and 'rlk_mb_camh' not in p.tags and p.gamemode == 'adventure' and 'rlk:mb_cam' not in str(p.attrs), (sc(s, 'dthP'), sorted(p.tags), p.gamemode))
    tick(s, 1, log)
    v = getattr(p, 'vehicle', None)
    ck('hold: T 1 - the player is on the seat over the fallen avatar again, the avatar has not moved',
       v is not None and 'rlk_vseat' in v.tags and near(av(s).pos, spot, 0.05), (v and sorted(v.tags), av(s).pos))
    to_T(s, 60, log)
    ck('hold: T 60 - the room', sc(s, 'dthP') == 2 and near(p.pos, ROOM) and near(av(s).pos, AVR), (sc(s, 'dthP'), p.pos))
    to_T(s, 85, log)
    c0 = snap(s)
    go_back(s, log)
    ck('hold: 돌아가기 -> mboss/test/defeat, never held again', called(s, 'rlk:mboss/test/defeat', c0) and 'rlk_mb_camh' not in p.tags and p.gamemode == 'adventure', sorted(p.tags))
    alive_state(s, 'hold 돌아가기')
    tick(s, 30)
    errs(s, 'hold')
    return s


# ============================================================================================================ pose
def pose():
    if not Path(DP, 'data/rlk/function/char/motion/death/on.mcfunction').exists():
        print('   (the tree carries the contract stubs only: lane DM\'s motion is not here - nothing to check)')
        return None

    def rig(s):
        a = av(s)
        d = [e for e in s.ents if e.alive and e.etype.endswith('item_display') and any(x.startswith(('rlk_pm', 'rlk_pl', 'rlk_pr')) for x in e.tags)]
        return a, d, [e for e in d if getattr(e, 'vehicle', None) is a]

    for ch, clip in (('arlecchino', True), ('lumine', False)):
        s = world(ch)
        tick(s, 5)
        if clip:
            s.call('rlk:combat/on_attack', pctx(s))
            tick(s, 3)
            ck(f'{ch}: an attack clip is running before the death', sc(s, 'pmActive') == 1, sc(s, 'pmActive'))
        kill0(s)
        a, d, r = rig(s)
        head = s.sc('#dmHead', 'tmp')
        ck(f'{ch}: T 0 - the pose is on (dmOn 1), the clip runtime is not (pmActive 0), a rig rides the avatar',
           sc(s, 'dmOn') == 1 and sc(s, 'pmActive') == 0 and len(d) > 0 and len(r) == len(d), (sc(s, 'dmOn'), sc(s, 'pmActive'), len(d), len(r)))
        ck(f'{ch}: the fade starts #dthFadeBf ticks before lane DM\'s #dmHead ({head})',
           head is not None and s.sc('#dthF0', 'tmp') == head - s.sc('#dthFadeBf', 'tmp'), (head, s.sc('#dthF0', 'tmp')))
        length = s.sc('#dmLen', 'tmp')
        to_T(s, 30)
        ck(f'{ch}: T 30 - the end frame (dmT = #dmLen {length}), still at the death spot', sc(s, 'dmT') == length and sc(s, 'dthP') == 1, (sc(s, 'dmT'), sc(s, 'dthP')))
        to_T(s, 60)
        a, d, r = rig(s)
        ck(f'{ch}: T 60 - in the room: the pose is still on at the end frame, the whole rig rides the avatar there',
           sc(s, 'dthP') == 2 and sc(s, 'dmOn') == 1 and sc(s, 'dmT') == length and len(d) > 0 and len(r) == len(d)
           and near(a.pos, AVR, 0.05) and all(near(e.pos, AVR, 0.05) for e in d), (sc(s, 'dmOn'), sc(s, 'dmT'), len(d), len(r), a.pos))
        to_T(s, 200)
        a, d, r = rig(s)
        ck(f'{ch}: T 200 - held (dmOn 1, the end frame, the rig on the avatar)', sc(s, 'dmOn') == 1 and sc(s, 'dmT') == length and len(r) == len(d) > 0,
           (sc(s, 'dmOn'), sc(s, 'dmT'), len(d), len(r)))
        go_back(s)
        a, d, r = rig(s)
        ck(f'{ch}: 돌아가기 - pose_off (dmOn 0, no pose rig left on this tick), the avatar is the body again',
           sc(s, 'dmOn') == 0 and not d and a is not None and 'rlk_body' in a.tags, (sc(s, 'dmOn'), len(d)))
        alive_state(s, f'{ch} (pose) 돌아가기')
        tick(s, 30)
        errs(s, f'pose ({ch})')
        # alive again from outside while the pose is held, and a real death under it
        kill0(s)
        to_T(s, 30)
        s.call('rlk:fix', pctx(s))
        tick(s, 2)
        ck(f'{ch}: rlk:fix while kneeling - the pose is off', sc(s, 'dmOn') == 0 and sc(s, 'dthP') == 0 and sc(s, 'dead') == 0, (sc(s, 'dmOn'), sc(s, 'dthP')))
        tick(s, 10)
        kill0(s)
        to_T(s, 60)
        vkill(s)
        tick(s, 2)
        ck(f'{ch}: a real death in the room - the pose is off, the old path (dead 1, no sequence)',
           sc(s, 'dmOn') == 0 and sc(s, 'dthP') == 0 and sc(s, 'dead') == 1, (sc(s, 'dmOn'), sc(s, 'dthP'), sc(s, 'dead')))
        respawn(s)
        tick(s, 20)
        errs(s, f'pose ({ch}, outside)')
    return None


# ============================================================================================================ cost
def cost():
    s = world()
    m = Meter(s).run(100)
    idle = m.summary()['cmds']['avg']
    own = sum(v for f, v in m.selfc.items() if f.startswith('rlk:player/death/'))
    ck('cost: nobody dying - no function of player/death runs', own == 0, own)
    kill0(s)
    m1 = Meter(s).run(50)
    to_T(s, 80)
    m2 = Meter(s).run(100)
    aim_back(s)
    m3 = Meter(s).run(40)
    p1, p2, p2a = m1.summary()['cmds'], m2.summary()['cmds'], m3.summary()['cmds']
    print(f'   commands a tick: lobby idle {idle:.0f}; dying in place avg {p1["avg"]:.0f} max {p1["max"]}; in the room avg {p2["avg"]:.0f} max {p2["max"]}; '
          f'in the room aiming at a button avg {p2a["avg"]:.0f} max {p2a["max"]}')
    d1 = sum(v for f, v in m1.incl.items() if f == 'rlk:player/death/tick') / 50
    d2 = sum(v for f, v in m2.incl.items() if f == 'rlk:player/death/tick') / 100
    d3 = sum(v for f, v in m3.incl.items() if f == 'rlk:player/death/tick') / 40
    print(f'   of which player/death/tick (inclusive): phase 1 {d1:.1f}, the room {d2:.1f}, aiming {d3:.1f}')
    ck('cost: the room is not dearer than the lobby (the avatar, the HUD and the view rest)', p2['avg'] <= idle + 40 and p2a['avg'] <= idle + 40, (idle, p2['avg'], p2a['avg']))
    return s


def main():
    t0 = time.time()
    secs = [('timeline', timeline), ('room', room), ('boss', boss), ('raiden', raiden), ('dev', dev), ('vanilla', vanilla), ('reload', reload_),
            ('outside', outside), ('hold', hold), ('pose', pose), ('cost', cost)]
    for name, f in secs:
        if ONLY and name not in ONLY:
            continue
        print(f'== {name}', flush=True)
        f()
    print(f'{N[0]} checks, {len(FAILS)} failed, wall {time.time() - t0:.0f} s')
    print('TEST_DEATH: ' + ('ALL CHECKS PASSED' if not FAILS else f'{len(FAILS)} CHECK(S) FAILED'))
    sys.exit(1 if FAILS else 0)


if __name__ == '__main__':
    th = threading.Thread(target=main)
    th.start()
    th.join()
    sys.exit(1 if FAILS else 0)
