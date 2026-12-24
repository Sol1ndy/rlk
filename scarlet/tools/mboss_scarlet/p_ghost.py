"""P2's entries and the gauntlets of 홍련 on the new combat (hr_design §2.2, §2.4; lane H1): MX 자광 십자참, NB 낙월 사선,
Q 자영 포박 · 천공 낙월 (P2 only) and the gauntlets G1 = A8 자영 연참 (60 %) / G2 = A13 필살 · 자영 연참 (5 %), with the
shared ghost helpers g/**. Written by tools/build_mboss_scarlet.py through api.Writer('S4', api.OWN['S4']) (outputs
F:boss/scarlet/p/{mx,nb,q,a8,a13}/** and F:boss/scarlet/g/**).

MX / NB / Q are built with s3lib.PB like the P1 kit (api.HITS rows, the parry cue of every P hit, the flashes of every N
hit). The gauntlets come from api.SCRIPTS (the rows: a clip's start on the pattern clock, the cut made at that step) and
api.ev (every effect / sound / move at its clip event); every cut through api.cut() (g/cut/make / aim / lock): a quiet,
parryable physical disc of api.CUT_R that follows the player until its lock = strike - 7, where the parry cue plays (the
white-gold star at her blade + its chime). The shield is the 5-segment gauge (shield.py): a cut whose hit is judged a perfect
parry takes one segment (the core's shield/tick after every gauntlet tick); a perfect dodge, a tier 2 / 1 parry or walking
out takes none.

Runtime (api.Pattern; @s = the body, at it; clock #pt hr = played ticks since start; the shown clip tick == #pt):
- p/<key>/start (tick 0), p/<key>/tick -> the 16-tick block p/<key>/b/<i> -> the tick file p/<key>/k/<t> (gauntlets),
  p/<key>/cancel (any executor, idempotent). #done hr 1 on the last tick: G1 at JUDGE_T 220 with a deflect (the core
  starts seq/repel in that tick) or FAIL60_P2_T 240 after the fail; G2 at 242 with a deflect, 254 after a survived fail.
- Spots g/spot/<name> (@s = the body): a marker rlk_hr_gsp at the first candidate passing mv/ok (inside MOVE_R 22.5, feet
  and head free), the candidates relative to the player's facing (api.REAPPEAR), else the guaranteed fallback: the point
  on the player -> C line at the move's distance (<= FALLBACK_R from C), walked toward the axis until mv/ok passes.
- The ghost: rlk_hr_ghost on the body + the rig look form/ghost from the lilac switch (T0); the core keeps rlk_mb_inv
  then; off at the dive's reappearance (form normal, A8.9). Q's grab: ghost 4-20.
- The gauntlet frame: the judge at api.JUDGE_T calls shield/judge; the warning banner goes. Gauge 0: #done in the same
  tick (the repel's first frames are the gold deflect; g_deflect is no longer played). Fail by the gauntlet's switch: not
  lethal (G1 by default) = ult/fail60 at the player's floor spot, she lands on the impact point, g_reform, #done at
  FAIL60_P2_T; lethal (G2 by default) = the black overlay 3 t before the judge when segments are left, at the judge the
  pink-white overlay + scarlet_line + petal_burst + the slash sound + ult/fatal as the player, she lands 2 b in front.
- Cancel (pause / reload / death / cleanup / tests): every entity of the pattern (rlk_hr_p_<key>, rlk_hr_cut, the spot
  marker), the body back to normal (ghost tag off, form normal, blade off, visible, no glide, on the floor); a gauntlet
  also turns the banner off. Never #ph, the gauge or the bars. The field stays crimson: no dark look is requested.

TABLE[key] = the recorded hits and EVENTS[key] = (tick, kind, name, source) of every effect / sound / rig call of a
gauntlet for the tests (pat_ghost.py) and renders; MOVES[key] = the body moves; CUES[key] the parry cue ticks.
"""
import math
from collections import defaultdict

from . import api
from . import s3lib as S
from .s3lib import PB, sset, fn, part, placed
from . import blade as B
from . import glow as GL

L, K = api.L, api.K
E = api.ev
OBJ, NS, CY = api.OBJ, api.NS, api.CY
BODY, PLAYER, PL, ARENA_M = S.BODY, S.PLAYER, S.PL, S.ARENA_M
OK = 'function rlk:mboss/mv/ok'
FACE = 'function rlk:mboss/mv/face'
STOP = 'function rlk:mboss/mv/stop'
TAG_P, TAG_CUT, TAG_GHOST = api.TAGS['pat'], api.TAGS['cut'], api.TAGS['ghost']
CNT_T = 'rlk_hr_cnt'                 # the hazard marker of a counting cut
SPOT_T = 'rlk_hr_gsp'                # the transient spot marker of g/spot/<name>
FACE_LOCK = f'execute at @s facing entity {S.LOCK_M} feet run tp @s ~ ~ ~ ~ 0'   # she faces the lock marker
SPOT_M = f'@e[type=minecraft:marker,tag={SPOT_T},limit=1]'
SPOT_ALL = f'@e[type=minecraft:marker,tag={SPOT_T}]'
KILL_SPOT = f'kill {SPOT_ALL}'
BLOCK = 16                           # ticks per dispatch block of p/<key>/tick
FIRST_PERSON, AVATAR = 'if entity @a[tag=rlk_body]', 'unless entity @a[tag=rlk_body]'   # F2 (HR-45): no avatar = first person
DUST = S.DUST
GAUNT = api.GAUNTLETS
TABLE, EVENTS, MOVES, CUES, FLASHES, PPW = {}, {}, {}, {}, {}, {}
P1F_KB = 2                           # round X: = p1.KB_FROM_HER (the framework's #hzKBDir 2: knocked back from her)


def num(v, nd=3):
    return L.num(v, nd)


def cut_sel(s):
    return f'@e[type=minecraft:marker,tag={TAG_CUT},scores={{{OBJ}={int(s)}}},limit=1]'


def at_cut(s, h=0.0):
    """Execute subcommands: at the cut of strike s (its lock point, on the floor), rotated as the player's facing."""
    up = f' positioned ~ ~{num(h, 2)} ~' if h else ''
    return f'at {cut_sel(s)} rotated as {PL} rotated ~ 0{up}'


def at_player(h=0.0):
    up = f' positioned ~ ~{num(h, 2)} ~' if h else ''
    return f'at {PLAYER} rotated as {PL} rotated ~ 0 positioned ~ {CY} ~{up}'


def at_body(h=0.95):
    return f'{S.AT_BODY} positioned ~ ~{num(h, 2)} ~'


def ring_fb(r, c='lilac', n=None):
    """Vanilla stand-in of a flat sword-qi ring of radius r (while the kit is missing)."""
    return [part(DUST[c], r * 0.55, 0.05, r * 0.55, 0, n or int(10 + 6 * r)), part('minecraft:sweep_attack', r * 0.4, 0.05, r * 0.4, 0, 3)]


def puff_fb(c='lilac', n=16):
    return [part(DUST[c], 0.35, 0.7, 0.35, 0.02, n), part('minecraft:end_rod', 0.25, 0.6, 0.25, 0.04, 4)]


# ================================================================================================= the shared helpers g/**
# Spot candidates (PLAN §4.1 movement safety, §4.5 approaches; api.REAPPEAR): (basis, yaw offset deg, distance b).
# Bases (all on the floor): 'face' = the player's spot rotated as the player's facing (+ = right); 'tobody' = from the
# player toward her; 'frombody' = beyond the player, away from her; 'away' = from her, away from the player. The tail is
# the guaranteed fallback's distance along the player -> C line (None: her own spot).
RE = api.REAPPEAR
_D1F = RE['D1']['fallback_dist']
SPOTS = {
    'd1': ([('face', RE['D1']['bearing'], RE['D1']['dist'])] + [('face', b, _D1F) for b in RE['D1']['fallback']],
           RE['D1']['dist'], 'D1 far reappear: 14 b at -40 (front-left); else +40 / 0 / +-90 at 10 b'),
    'side': ([('face', RE['D1']['end'][1], RE['D1']['end'][0]), ('face', -RE['D1']['end'][1], RE['D1']['end'][0]),
              ('face', 0, RE['D1']['end'][0]), ('face', 180, RE['D1']['end'][0])], RE['D1']['end'][0],
             'the station before the player (2.2 b at +35, their front right): the D1 dash end, the chain cuts, the D3 / D4 landings'),
    'd2': ([('face', RE['D2']['bearing'], RE['D2']['dist']), ('face', -RE['D2']['bearing'], RE['D2']['dist']),
            ('face', 0, RE['D2']['dist']), ('face', RE['D2']['bearing'], 6.0), ('face', -RE['D2']['bearing'], 6.0)],
           RE['D2']['dist'], f"D2 side reappear: {num(RE['D2']['dist'])} b at {RE['D2']['bearing']:+d} (low, the player's front-right); "
           f"else {-RE['D2']['bearing']:+d} / 0 / +-{abs(RE['D2']['bearing'])} at 6 b"),
    'd2e': ([('face', RE['D2']['end'][1], RE['D2']['end'][0]), ('face', -RE['D2']['end'][1], RE['D2']['end'][0]),
             ('face', 0, RE['D2']['end'][0])], RE['D2']['end'][0], 'the D2 glide stop: 1.6 b at +45 (front-right)'),
    'd3': ([('face', RE['D3']['bearing'], RE['D3']['dist']), ('face', -RE['D3']['bearing'], RE['D3']['dist']),
            ('face', 0, RE['D3']['dist'])], RE['D3']['dist'], 'D3 blink: 2.5 b at +60 (up-right; the caller adds 3 b up)'),
    'd4': ([('face', RE['D4']['bearing'], RE['D4']['dist']), ('face', -RE['D4']['bearing'], RE['D4']['dist']),
            ('face', 0, RE['D4']['dist']), ('face', RE['D4']['bearing'], 8.0), ('face', -RE['D4']['bearing'], 8.0)],
           RE['D4']['dist'], f"D4 far reappear: {num(RE['D4']['dist'])} b at {RE['D4']['bearing']:+d} (the player's front-left); "
           f"else {-RE['D4']['bearing']:+d} / 0 / +-{abs(RE['D4']['bearing'])} at 8 b"),
    # round V (v_brief §3 VB 4): never on the player's own spot (the F5 lens ended up inside her): 1.3 b before them; round X
    # (x_brief ruling 2): beside the player, not over their head (1.3 b ahead and 2.5 b up was 0.03 b off the avatar's axis for a
    # player who walked in): 2.0 b at +60 (their front right), else -60 / +90 / -90
    'over': ([('face', 60, 2.0), ('face', -60, 2.0), ('face', 90, 2.0), ('face', -90, 2.0)], 2.0,
             '2.0 b beside the player at +60 (the A8.3 leap adds the height)'),
    'dv': ([('face', a, RE['A8.9']['dist']) for a in (-28, 28, 0, -50, 50)], RE['A8.9']['dist'],
           f'the A8.9 blow into the ground: {num(RE["A8.9"]["dist"], 1)} b before the player, on their left (the avatar would hide her straight ahead; the bolt strikes on their right; '
           'the caller adds DIVE_UP): there she is low under her hat until the lunge'),
    'land': ([('tobody', 0, 2.0), ('face', 0, 2.0), ('face', 90, 2.0), ('face', -90, 2.0)], 2.0,
             'the A8.9 lunge\'s end and the fail landing 2 b from the player: on her own side, else in front of them'),
    # the grab's two leaps: she hangs in the player's picture, before them (else on her own side, else where she is)
    # (4.16 / 4.17 b from the feet of the player; in 12-24b 3.81 / 3.94 b: the same skills of the player reach her as before)
    'hang1': ([('face', 0, 3.4), ('face', 20, 3.4), ('face', -20, 3.4), ('tobody', 0, 3.4), ('face', 40, 3.4), ('face', -40, 3.4)], None,
              '3.4 b in front of the player (the caller adds api.LEAP_H q)'),
    'hang2': ([('face', 0, 3.0), ('face', 20, 3.0), ('face', -20, 3.0), ('tobody', 0, 3.0), ('face', 40, 3.0), ('face', -40, 3.0)], None,
              '3 b in front of the player (the caller adds api.LEAP_H q2)'),
}


def _origin(basis, a):
    if basis == 'face':
        return f'at {PLAYER} positioned ~ {CY} ~ rotated as {PL} rotated ~{num(a, 1)} 0'
    if basis == 'tobody':
        return f'at {PLAYER} positioned ~ {CY} ~ facing entity @s feet rotated ~{num(a, 1)} 0'
    if basis == 'frombody':
        return f'at {PLAYER} positioned ~ {CY} ~ facing entity @s feet rotated ~{num(180 + a, 1)} 0'
    if basis == 'away':
        return f'at @s positioned ~ {CY} ~ facing entity {PLAYER} feet rotated ~{num(180 + a, 1)} 0'
    raise ValueError(basis)


def spot_files(W):
    w = W.w
    put = fn('g/spot/put')
    w('g/spot/put', ['# The spot marker here (on the floor; a g/spot/<name> found it).',
                     f'summon minecraft:marker ~ ~ ~ {{Tags:{S.tags_nbt(TAG_P, SPOT_T)}}}'])
    w('g/spot/clamp', [
        '# @s = the spot marker on the floor: 0.5 b toward the arena axis until mv/ok passes (at most 60 steps, then the axis',
        '# C itself): the guaranteed fallback never stands in a block or outside MOVE_R.',
        f'execute if function {OK[9:]} run return 1',
        f'scoreboard players add #g_c {OBJ} 1',
        f'execute if score #g_c {OBJ} matches 60.. at {ARENA_M} positioned ~ {CY} ~ run return run tp @s ~ ~ ~',
        f'execute facing entity {ARENA_M} feet rotated ~ 0 positioned ^ ^ ^0.5 run tp @s ~ ~ ~',
        f'execute at @s run {fn("g/spot/clamp")}'])
    for name, (cands, tail, what) in SPOTS.items():
        lines = [f'# Spot {name} (@s = the body): {what}. The first candidate passing mv/ok (MOVE_R {num(api.MOVE_R, 1)}, feet and head',
                 '# free) gets the marker rlk_hr_gsp; ' + ('else her own spot' if tail is None else
                                                            f'else the guaranteed fallback {num(tail, 1)} b from the player toward C (at most {num(api.FALLBACK_R, 0)} b from C)')
                 + ', walked toward the axis until mv/ok passes.', KILL_SPOT]
        for basis, a, d in cands:
            # round W (review t3 T3-06): never in the player's camera line (p1.py core/cam_ok)
            lines.append(f'execute {_origin(basis, a)} positioned ^ ^ ^{num(d, 2)} if function {OK[9:]} if function {NS}core/cam_ok '
                         f'run return run {put}')
        if tail is None:
            lines.append(f'execute at @s positioned ~ {CY} ~ run {put}')
        else:
            lines.append(f'execute at {PLAYER} positioned ~ {CY} ~ facing entity {ARENA_M} feet rotated ~ 0 positioned ^ ^ ^{num(tail, 2)} '
                         f'run {put}')
            # a player near the rim: the point lies farther than FALLBACK_R from C -> the same line at FALLBACK_R from C
            lines.append(f'execute as {SPOT_M} at @s unless entity {ARENA_M[:-1].replace(",limit=1", "")},distance=..{num(api.FALLBACK_R, 1)}] '
                         f'at {ARENA_M} positioned ~ {CY} ~ facing entity {PLAYER} feet rotated ~ 0 positioned ^ ^ ^{num(api.FALLBACK_R, 1)} '
                         f'run tp @s ~ ~ ~')
        lines += [sset('#g_c', 0), f'execute as {SPOT_M} at @s run {fn("g/spot/clamp")}']
        w(f'g/spot/{name}', lines)


def cut_files(W):
    w = W.w
    r = int(round(api.CUT_R * 10))
    w('g/cut/make', [
        '# {s,t,dmg,kb,n} (api.cut; @s = the pattern\'s executor = the body): a ghost cut (PLAN §5.3) = a quiet physical disc hazard',
        f'# of radius CUT_R {num(api.CUT_R, 1)} b at the player\'s feet on the floor, striking t ticks later (at pattern tick s), active 2 t,',
        '# dmg % of the base hit, knockback kb from her to the player at the strike (round X: kbdir 2, mboss/kb_src; was the marker\'s',
        '# yaw at the lock); no outline, flash or decal;',
        '# parryable (#hzNoParry 0): a perfect parry of it takes one gauge segment (shield/tick).',
        '# g/cut/tag stamps it (objective hr = s, rlk_hr_cut, the pattern tags, rlk_hr_cnt when it counts: n 1).',
        f'$scoreboard players set #g_s {OBJ} $(s)', f'$scoreboard players set #g_n {OBJ} $(n)']
      + L.hz_opts(el=api.HIT_EL, act=2, kbdir=P1F_KB, noparry=0)
      + ['$scoreboard players set #hzKB mb $(kb)',
         f'$execute at {PLAYER} positioned ~ {CY} ~ facing entity @s feet rotated ~180 0 run function rlk:mboss/hz/disc '
         f'{{r:{r},tell:$(t),dmg:$(dmg)}}',
         f'execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run {fn("g/cut/tag")}'])
    tag = ['# @s = the cut hazard just made: its strike tick (objective hr), the cut + pattern tags of the running pattern (#pat),',
           '# rlk_hr_cnt for a counting cut (the gauntlets).',
           f'scoreboard players operation @s {OBJ} = #g_s {OBJ}', f'tag @s add {TAG_CUT}', f'tag @s add {TAG_P}',
           f'execute if score #g_n {OBJ} matches 1 run tag @s add {CNT_T}']
    for k in api.P2:
        tag.append(f'execute if score #pat {OBJ} matches {S.TID[k]} run tag @s add {S.tag_p(k)}')
    w('g/cut/tag', tag)
    w('g/cut/aim', [
        '# {s}: the cut of strike s on the player again (its marker to the player\'s floor spot, yaw her -> the player; the',
        '# framework\'s hz/aim recomputes its axis: this tick\'s hit test uses it). Until the lock (strike - LOCK_LEAD).',
        f'$execute at {PLAYER} positioned ~ {CY} ~ facing entity {BODY} feet rotated ~180 0 as @e[type=minecraft:marker,tag={TAG_CUT},'
        f'scores={{{OBJ}=$(s)}}] run {L.hz_aim()}'])
    w('g/cut/lock', [
        f'# {{s}}: the lock of the cut of strike s (strike - LOCK_LEAD {api.LOCK_LEAD}): the last aim; from now on it stays (the',
        '# parry cue of the cut plays in this tick: the pattern\'s own line).',
        f'$function {NS}g/cut/aim {{s:$(s)}}'])


def body_files(W):
    w = W.w
    w('g/ground', ['# @s = the body: back on the floor at once if airborne (a cancelled leap / hang): the spot below when mv/ok, else C.',
                   f'execute if entity @s[tag=rlk_mb_mv] run {STOP}',
                   f'execute store result score #g_y {OBJ} run data get entity @s Pos[1] 100',
                   f'execute if score #g_y {OBJ} matches ..{CY * 100 + 4} run return 0',
                   f'execute at @s positioned ~ {CY} ~ if function {OK[9:]} run return run {fn("core/ground_to")}',
                   f'execute at {ARENA_M} positioned ~ {CY} ~ run {fn("core/ground_to")}'])
    w('g/reset', ['# @s = the body (a cancelled ghost pattern): solid and visible in her normal colours, the blade glow off, no glide,',
                  '# on the floor. Idempotent.',
                  f'tag @s remove {TAG_GHOST}', api.rig('look/form/normal'), api.rig('look/blade/edge'), api.rig('state/normal'),
                  fn('g/ground')])
    w('g/bolt', [f'# The bolt that answers the A8.9 blow, here (@s any; the floor spot 3-6 b from the player): no hit box (PLAN §4.5, questions.md Q-A12).']
      + S.fx('sky_bolt', [part(DUST['yellow'], 0.05, 1.6, 0.05, 0, 14), part('minecraft:electric_spark', 0.1, 1.2, 0.1, 0.05, 6)],
             pos='positioned ~ ~ ~')
      + S.snd('deco_bolt', pos='positioned ~ ~ ~'))


_G_DONE = set()


def g_files(W):
    """g/** once per Writer (every pattern build calls it; the files are the same)."""
    if id(W) in _G_DONE:
        return
    _G_DONE.add(id(W))
    cut_files(W)
    spot_files(W)
    body_files(W)
    st_files(W)


def st_files(W):
    """Round X: the station files g/st/<name> (station_lines at ST_UP) and the live check g/st/ok (st_recheck)."""
    for name in ST_NAMES:
        up = ST_UP.get(name, 0.0)
        W.w(f'g/st/{name}', [f'# The station of a gauntlet cut at spot {name}' + (f' + {num(up, 1)} b up' if up else '') +
                             ' (@s = the body): the marker rlk_hr_gst there, facing the player.'] + station_lines(name, up))
    W.w('g/st/ok', ['# Round X (x_brief ruling 2): 1 while the station marker\'s floor point passes core/cam_ok against the live player (the',
                    f'# body clause: {num(api.BODY["stop"], 1)} b off the avatar; the camera line); fail when it is gone or does not.',
                    f'execute at {ST_M} positioned ~ {CY} ~ if function {NS}core/cam_ok run return 1', 'return fail'])


# ================================================================================================= the pattern builder
class GB:
    """Collects the commands of one pattern by pattern tick and writes p/<key>/{start,tick,cancel}, the 16-tick blocks
    b/<i> and the tick files k/<t>; records the hits (TABLE), the effect / sound / rig events (EVENTS) and the moves."""

    def __init__(self, key, W):
        self.key, self.W = key, W
        self.ticks = defaultdict(list)
        self.hits, self.events, self.moves, self.cues = [], [], [], []
        self.start_head, self.cancel_lines = [], []
        self.end_t = None

    def at(self, t, *lines):
        for ln in lines:
            if isinstance(ln, (list, tuple)):
                self.ticks[t].extend(x for x in ln if x)
            elif ln:
                self.ticks[t].append(ln)

    def rng(self, t0, t1, *lines):
        for t in range(t0, t1 + 1):
            self.at(t, *lines)

    def ev(self, t, kind, name, src=None):
        self.events.append((t, kind, name, src))

    def fx(self, tick, name, fallback, pos, src=None, **a):
        self.at(tick, S.fx(name, fallback, pos=pos, **a))
        self.ev(tick, 'fx', name, src)

    def trail(self, tick, key, fallback, h, src=None):
        """The ghost_trail of a dash (TRAIL[key]) from her body + h, as long as her way to the player."""
        k, near = TRAIL[key], f'{S.PLAYER[:-1]},distance=..{num(TRAIL[key]["near"])}]'
        for cond, ln in (('if', k['short']), ('unless', k['len'])):
            self.at(tick, S.fx('ghost_trail', fallback, pos=f'{S.AT_BODY} {cond} entity {near} positioned ~ ~{num(h, 2)} ~', len=ln))
        self.ev(tick, 'fx', 'ghost_trail', src)

    def snd(self, t, name, pos='at @s', src=None):
        self.at(t, S.snd(name, pos=pos))
        self.ev(t, 'snd', name, src)

    def play(self, t, clip):
        self.at(t, api.play(clip))
        self.ev(t, 'clip', clip, (clip, 0))

    def look(self, t, ch, v, src=None):
        self.at(t, api.rig(f'look/{ch}/{v}'))
        self.ev(t, 'look', f'{ch}/{v}', src)

    def cut(self, c, count, step, cue_pos=None):
        made, lock, strike, tier, kb = c
        for t, ln in api.cut(made, lock, strike, tier, kb, count):
            self.at(t, ln)
        # the parry cue at the lock tick (hr_design §2.4): the star + its chime (round V: at the cut's station, over the place her
        # blade is wound at - she may still be on her way there)
        self.at(lock, S.cue(cue_pos))
        self.ev(lock, 'cue', 'parry', ('cut', strike))
        self.cues.append(lock)
        self.hits.append(dict(kind='cut', t=strike, made=made, lock=lock, tier=tier, kb=kb, n=count, step=step,
                              shape='pdisc', dims=(api.CUT_R,), dmg=api.DMG[tier], tell=made, parry='P', cue=lock))

    def end(self, t, cond=None):
        if self.end_t is None or t > self.end_t:
            self.end_t = t
        self.at(t, S.gate(cond, sset('#done', 1)) if cond else sset('#done', 1))

    def write(self, title):
        key, W = self.key, self.W
        assert self.end_t is not None, key
        name = api.PATTERN_NAMES[key]
        W.w(f'p/{key}/start', [f'# {key.upper()} {name} ({title}; S4, p_ghost.py): pattern tick 0 (@s = the body, at it; clock #pt hr).',
                               sset('#done', 0)] + self.start_head + self.ticks.get(0, []))
        ts = sorted(t for t in self.ticks if t >= 1)
        assert ts and ts[-1] <= self.end_t, (key, ts[-1:], self.end_t)
        blocks = defaultdict(list)
        for t in ts:
            W.w(f'p/{key}/k/{t}', [f'# {key.upper()} pattern tick {t}.'] + self.ticks[t])
            blocks[t // BLOCK].append(t)
        tick = [f'# {key.upper()} {name}: one pattern tick (#pt hr 1..{self.end_t}), dispatched by {BLOCK}-tick blocks to k/<t>.']
        for b in sorted(blocks):
            lo, hi = b * BLOCK, b * BLOCK + BLOCK - 1
            tick.append(f'execute if score #pt {OBJ} matches {lo}..{hi} run return run {fn(f"p/{key}/b/{b}")}')
            W.w(f'p/{key}/b/{b}', [f'# {key.upper()} ticks {lo}..{hi}.']
                + [f'execute if score #pt {OBJ} matches {t} run return run {fn(f"p/{key}/k/{t}")}' for t in blocks[b]])
        W.w(f'p/{key}/tick', tick)
        cancel = [f'# {key.upper()} cancel (pause / reload / death / cleanup / tests; any executor; idempotent): its hazards, cuts, discs and',
                  '# markers; the body solid, visible, normal colours, on the floor.' + (' The banner off, the darkness lifted.' if key in GAUNT else ''),
                  f'kill @e[tag={S.tag_p(key)}]', f'kill @e[type=minecraft:marker,tag={TAG_CUT}]', KILL_SPOT,
                  f'execute as {BODY} run {fn("g/reset")}'] + self.cancel_lines
        W.w(f'p/{key}/cancel', cancel)
        CUES[key] = sorted(self.cues)
        TABLE[key] = sorted(self.hits, key=lambda h: h['t'])
        EVENTS[key] = sorted(self.events, key=lambda e: e[0])
        MOVES[key] = self.moves


# ================================================================================================= moves (PLAN §4.5)
def spot(name):
    return fn(f'g/spot/{name}')


def up_pos(up):
    return f' positioned ~ ~{num(up, 2)} ~' if up else ''


def tp_spot(name, up=0.0):
    """The body to spot `name` (+ up) at once, facing the player (a reappearance), her model with her in the same tick; to be
    called one tick BEFORE she shows (12-22g: a client glides a moved part for one tick: shown in the tick of the move, she
    flashed up at the place where she had vanished; every vanish ends 2 t or more before the reappearance).
    (S.RIG_NOW: without it the rig's follow leaves the model where she vanished until she next moves or turns)."""
    return [spot(name), STOP, f'execute positioned as {SPOT_M}{up_pos(up)} run tp @s ~ ~ ~', KILL_SPOT, FACE] + ([S.RIG_NOW] if S.RIG_NOW else [])


def glide_spot(name, t, up=0.0):
    return [spot(name), f'execute positioned as {SPOT_M}{up_pos(up)} run function rlk:mboss/mv/glide {{t:{int(t)}}}', KILL_SPOT]


def leap_spot(name, t, h, up=0.0):
    return [spot(name), f'execute positioned as {SPOT_M}{up_pos(up)} run function rlk:mboss/mv/leap {{t:{int(t)},h:{int(h)}}}',
            KILL_SPOT]


def rise(up, t):
    return [f'execute at @s positioned ~ ~{num(up, 2)} ~ run function rlk:mboss/mv/glide {{t:{int(t)}}}']


def hide():
    return [api.rig('state/hidden')]


# Round V (lane VB; v_brief §3 VB 2, 4): the station of a gauntlet cut = the place and the yaw she cuts from, fixed STATION_LEAD t
# before the strike (an approach: when she appears) as the marker rlk_hr_gst: the drawn blade path of the cut stands THERE from
# then on (in the player's view beside the avatar while she is still far away or unseen), she arrives on it and takes its yaw.
ST_T = 'rlk_hr_gst'
ST_M = f'@e[type=minecraft:marker,tag={ST_T},limit=1]'
AT_ST = f'at {ST_M} rotated as {ST_M}'
STATION_LEAD = 10


def station_lines(name, up=0.0):
    """The station marker at spot `name` (+ up), facing the player (@s = the body)."""
    return [f'kill @e[type=minecraft:marker,tag={ST_T}]', spot(name),
            f'execute as {SPOT_M} at @s{up_pos(up)} facing entity {PLAYER} feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0',
            f'tag {SPOT_M} add {ST_T}', f'tag {ST_M} remove {SPOT_T}']


def station(name, up=0.0):
    """The station of a cut (g/st/<name>: station_lines at the height ST_UP of that spot)."""
    assert ST_UP.get(name, 0.0) == up, (name, up)
    return [fn(f'g/st/{name}')]


def st_recheck(name):
    """Round X (x_brief ruling 2): the station is checked against the live player when her move to it starts (g/st/ok: its floor
    point passes core/cam_ok - the body clause, api.BODY['stop'] b off the avatar, and the camera line); else it is chosen again
    from the spot's candidates, relative to where the player is and looks now (the next candidate). core/guard keeps the glide
    off the avatar on every tick after."""
    return f'execute unless function {NS}g/st/ok run {fn(f"g/st/{name}")}'


def glide_st(t, name, check=True):
    return ([st_recheck(name)] if check else []) + [f'execute positioned as {ST_M} run function rlk:mboss/mv/glide {{t:{int(t)}}}']


def face_st():
    return [f'execute rotated as {ST_M} run tp @s ~ ~ ~ ~ 0']


# each move's contact: its sound (round V: the sword-qi is the blade's own sweep, blade.py; the kit's hand-placed qi_ring / qi_band
# / qi_arc / qi_x / qi_dome / qi_vert at the cut spot are gone, review v S1)
CONTACT = {'A8.1': 'g_ring', 'A8.2': 'g_rise', 'A8.3': 'g_leap_cut', 'A8.4': 'g_sweep', 'A8.5': 'g_x', 'A8.6': 'g_wrap',
           'A8.7': 'g_dome', 'A8.8': 'g_vert'}
# the spot a move cuts from (the station; g/spot/<name>) and its height
ST_SPOT = {'A8.3': ('over', 1.6)}                 # (higher, she cuts from behind the HP bar and over the player's head)
APPROACH_END = {'D1': 'side', 'D2': 'd2e', 'D3': 'side', 'D4': 'side'}
ST_UP = {name: up for name, up in ST_SPOT.values()}               # the height of each station spot (g/st/<name>)
ST_NAMES = sorted({'side'} | set(APPROACH_END.values()) | set(ST_UP))
APPROACH = ('D1', 'D2', 'D3', 'D4')
# ghost_trail (len in tenths): the nominal dash / glide / run length, and the shorter one while the player is within `near` b (a
# near start is a shorter way: the full trail ran on through the player and past them)
TRAIL = {'D1': dict(len=125, near=12, short=85), 'D2': dict(len=65, near=7, short=45), 'D4': dict(len=105, near=10, short=65)}
HANG_UP, HANG_T = 3.0, 3                          # A8.4: she springs straight up and hangs (PLAN §4.5)
RISE_UP = 8.0                                     # A8.8: she rises 8 b up and out of view
LEAP_T, LEAP_H = 6, 5                             # A8.3: mv/leap {t:6,h:5} up to ST_SPOT: a flat arc, level at its end (falling there, the pieces of the blade's light come apart)
CUE_LEAP = 3.0                                    # A8.3: her star stands this high over the floor, beside the way she takes up (like the stars of the other
                                                  # cuts): on the blade where the leap ends it was behind the HP bar and behind her
DIVE_UP = RE['A8.9']['up']                        # A8.9: DIVE_UP above the spot `dv` (over the frame), straight down onto it
LUNGE_T, SWING_T = 4, 5                           # ... her body goes to the spot `land` in the last LUNGE_T ticks, the blade comes round in the last SWING_T
RESTATION_T, DROP_T = 3, 2                        # the chain cuts' small glide to the station; A8.5's drop from the hang
LAND_T = 2                                        # the fail: she settles on her spot (A8: the push ring's middle; the lethal fail: 2 b in front of the player)
# The bolt of the A8.9 blow (api.BOLTS): (bearing relative to the player's facing, distance 3-6 b)
BOLT_AT = ((48, 5.2),)
RINGS_IN, RING_T = {'a13': api.G2_STRIKES[-3:]}, 3  # the last three cuts of the 5 % sequence each draw a ring of light in
EXTRA_VANISH = api.EXTRA_VANISH                    # g_ring does not end vanished: the vanish before D2's reappearance
FAIL_END = 12                                     # G2: #done this long after a survived fail (-> the revive stance)


class Walk:
    """Builds one scripted pattern from its api.SCRIPTS rows (t >= 0)."""

    def __init__(self, key, W):
        self.key = key
        self.gb = GB(key, W)
        self.rows = [r for r in api.SCRIPTS[key] if r[0] >= 0]
        self.clip_rows = [r for r in self.rows if r[2]]
        self.strikes = {r[3][2]: r for r in self.rows if r[3]}
        self.gauntlet = key in GAUNT
        self.cuts, self.ribs, self.dive, self.mute = [], [], None, ()   # round W: the trail's hits and ribbons, the ticks without a line
        self.forms = {}                                         # tick -> the form of the ghost's body from there on (forms_out)

    # ------------------------------------------------------------------ helpers
    def next_clip_t(self, t):
        later = [r[0] for r in self.clip_rows if r[0] > t]
        return min(later) if later else None

    def prev_step(self, t):
        prev = [r for r in self.clip_rows if r[0] < t]
        return prev[-1][1] if prev else None

    def ends_vanished(self, t, clip, gone, burst=True):
        """The clip (started at t) ends vanished (S2a: g_tell 4, g_x 14, g_leap 17, g_vert 18): its 'gone' effect and
        state/hidden at its end, unless the next clip starts first (play replaces the running clip)."""
        g = self.gb
        nxt = self.next_clip_t(t)
        tg, te = t + E(clip, gone), t + E(clip, 'end')
        if burst and (nxt is None or nxt > tg):
            g.fx(tg, 'ghost_burst', puff_fb(), at_body(0.95), src=(clip, gone))
            self.scatter(tg)
        if nxt is None or nxt > te:
            g.at(te, hide())
            g.ev(te, 'rig', 'state/hidden', (clip, 'end'))

    # ------------------------------------------------------------------ the ghost's body: one glowing colour (api.FORM_TINT)
    def gather(self, t, near):
        """She shows at t: out of grains (fade3, fade2), dim while she is far away, bright from `near` on; the ball of threads round her."""
        self.forms.update({t: 'fade3', t + 1: 'fade2', t + 2: 'ghost_far' if near > t + 2 else 'ghost', near: 'ghost'})
        self.gb.at(t, S.fx('ghost_in', pos=at_body(0.95)))

    def scatter(self, t):
        """She is gone at t: the last two ticks of her come apart into grains; the pool of light under the burst."""
        self.forms.update({t - 2: 'fade1', t - 1: 'fade2', t: 'fade3', t + 1: 'ghost'})
        self.gb.at(t, GL.ground(3.0, 3))

    def forms_out(self, t_on, t_off):
        """the forms as lines, in the ticks t_on (the tell gives her the first one) .. t_off (she is herself again); a cut blazes up"""
        for s, _sw, _t0 in self.cuts:
            for t in range(s - GL.CUT_LIGHT[0], s + GL.CUT_LIGHT[1]):
                self.forms[t] = 'ghost_cut'
            self.forms.setdefault(s + GL.CUT_LIGHT[1], 'ghost')
            self.gb.at(s - 1, S.fx('halo', pos=f'{S.AT_BODY} positioned ^ ^1.1 ^-0.5'))
        last = 'ghost'
        for t in sorted(self.forms):
            if t_on < t < t_off and self.forms[t] != last:
                last = self.forms[t]
                self.gb.at(t, api.rig(f'look/form/{last}'))

    def contact_fx(self, step, s, clip, t):
        """The contact of a move at strike s (clip started at t): its sound (round W: the blade's trail is the whole script's,
        trail() below; nothing is drawn at the station before she cuts)."""
        g = self.gb
        g.snd(s, CONTACT[step], pos=at_cut(s) if s in self.strikes else at_player(), src=('hit', step))
        self.cuts.append((s, B.Swing(clip, E(clip, 'hit')), t))

    def rib(self, ta, tb, seg=99, dive=False):
        """Her body carries the blade ta -> tb (an approach, a leap, the dive): the ribbon behind her (trail())."""
        self.ribs.append((ta, tb, seg, dive))

    def trail(self):
        """Round W (lane WB): the blade's trail over the whole script (blade.trail from the clips the script plays, hidden where
        she is), white-gold toward a cut, purple toward the dive; the ribbons of the moves her body carries the blade on."""
        g = self.gb
        segs = sorted((t, name) for t, kind, name, _src in g.events if kind == 'clip')
        hidden = sorted(t for t, kind, name, _src in g.events if kind == 'rig' and name == 'state/hidden')
        hits = [(s, sw, B.COL['P'], 'P', None, t0) for s, sw, t0 in self.cuts]
        if self.dive:
            hits.append(self.dive)
        last = B.end_of(hits)
        sh = B.Shown(segs, hidden, last=last + 1)
        t0 = next(t for t in range(0, last + 1) if sh.known(t))
        col_at, hot_at = B.colours(hits)
        out = B.Out()
        # (every move of her body in a gauntlet is a glide to a station or past the player: her pieces stay behind)
        B.trail(out, self.key, self.key, sh, t0, last, col_at, hot_at, fast={t: False for a, b, *_k in g.moves for t in range(a + 1, b + 1)},
                reach=B.reaches(self.key, hits, sh), mute=self.mute)
        for n, (ta, tb, seg, dive) in enumerate(self.ribs):
            B.ribbon(out, self.key, f'{self.key}r{n}', sh, ta, tb, B.COL['purple'] if dive else B.COL['P'], seg=seg)
        for tt in sorted(out.t):
            g.at(min(tt, g.end_t), out.t[tt])              # (what is left of the lunge's pieces goes with the pattern's last tick)
        self.shown = sh
        GL.hit_lights(g.at, self.key, hits)
        self.forms_out(next(r[0] for r in self.rows if r[1] == 'A8.T'), next(r[0] for r in self.rows if r[1] == 'A8.9'))

    def restation(self, s):
        """A chain cut: at its lock (s - LOCK_LEAD) she shifts to the station beside the locked spot and faces the player."""
        lk = s - api.LOCK_LEAD
        self.gb.at(lk, st_recheck(self.st_name[s]), face_st(), glide_st(RESTATION_T, self.st_name[s], check=False))
        self.gb.moves.append((lk, lk + RESTATION_T, 'station'))

    # ------------------------------------------------------------------ steps
    def s_tell(self, t):                              # A8.T
        g = self.gb
        g.play(t, 'g_tell')
        g.look(t, 'form', 'ghost', ('g_tell', 'lilac'))
        g.at(t, f'tag @s add {TAG_GHOST}')
        g.ev(t, 'tag', 'ghost+', ('g_tell', 'lilac'))
        g.snd(t, 'g_tell', src=('g_tell', 'lilac'))
        g.fx(t + E('g_tell', 'burst'), 'ghost_burst', puff_fb(n=24), at_body(0.95), src=('g_tell', 'burst'))
        self.scatter(t + E('g_tell', 'gone'))
        self.ends_vanished(t, 'g_tell', 'gone', burst=False)   # the burst is at 3 (PLAN §4.5 A8.T)

    def s_d1(self, t):
        g = self.gb
        go, arr = t + E('g_dash', 'go'), t + E('g_dash', 'arrive')
        g.play(t, 'g_dash')
        g.at(t - 1, tp_spot('d1'))
        g.moves.append((t - 1, t - 1, 'reappear d1'))
        self.gather(t, arr - 2)
        g.snd(t, 'g_appear', src=('g_dash', 'appear'))
        g.at(go, FACE)
        g.trail(go, 'D1', [part(DUST['lilac'], 0.3, 0.4, 0.3, 0, 12)], 0.95, src=('g_dash', 'go'))
        g.at(go, glide_st(arr - go, APPROACH_END['D1']))
        g.at(arr, face_st())
        g.moves.append((go, arr, 'dash side'))
        self.rib(go, arr)
        g.snd(go, 'g_dash', src=('g_dash', 'go'))

    def s_d2(self, t):
        g = self.gb
        go, stop = t + E('g_glide', 'go'), t + E('g_glide', 'stop')
        g.play(t, 'g_glide')
        g.at(t - 1, tp_spot('d2'))
        g.moves.append((t - 1, t - 1, 'reappear d2'))
        self.gather(t, t + 6)
        g.snd(t, 'g_appear', src=('g_glide', 'appear'))
        g.at(go, FACE)
        g.trail(go, 'D2', [part(DUST['lilac'], 0.3, 0.2, 0.3, 0, 10)], 0.45, src=('g_glide', 'go'))
        g.at(go, glide_st(stop - go, APPROACH_END['D2']))
        g.at(stop, face_st())
        g.moves.append((go, stop, 'glide d2e'))
        self.rib(go, stop)
        g.snd(go, 'g_dash', src=('g_glide', 'go'))

    def s_d3(self, t):
        g = self.gb
        gone, app, land = (t + E('g_drop', k) for k in ('gone', 'appear', 'land'))
        g.play(t, 'g_drop')
        g.fx(t, 'ghost_flash', [part(DUST['white'], 0.3, 0.8, 0.3, 0, 14), part('minecraft:electric_spark', 0.3, 0.8, 0.3, 0.1, 8)],
             at_body(0.95), src=('g_drop', 'flash'))
        g.snd(t, 'g_flash', src=('g_drop', 'flash'))
        g.fx(gone, 'ghost_burst', puff_fb(c='white'), at_body(1.1), src=('g_drop', 'gone'))
        self.scatter(gone)
        self.gather(app, app + 2)
        g.at(app - 1, tp_spot('d3', RE['D3']['up']))
        g.moves.append((app - 1, app - 1, 'reappear d3 (up)'))
        g.at(app, glide_st(land - app, APPROACH_END['D3']))
        g.at(land, face_st())
        g.moves.append((app, land, 'drop side'))
        self.rib(app, land)

    def s_d4(self, t):
        g = self.gb
        run, lunge = t + E('g_run', 'run'), t + E('g_run', 'lunge')
        g.play(t, 'g_run')
        g.at(t - 1, tp_spot('d4'))
        g.moves.append((t - 1, t - 1, 'reappear d4'))
        self.gather(t, lunge - 2)
        g.at(run, FACE)
        g.trail(run, 'D4', [part(DUST['lilac'], 0.3, 0.3, 0.3, 0, 10)], 0.8, src=('g_run', 'run'))
        g.at(run, glide_st(lunge - run, APPROACH_END['D4']))
        g.at(lunge, face_st())
        g.moves.append((run, lunge, 'run side'))
        self.rib(run, lunge)
        for i in range(3):                           # footsteps x3 during the run-in
            g.snd(run + i * (lunge - run) // 3, 'g_step', src=('g_run', 'run'))

    def s_cut_move(self, t, step, clip):
        """A8.1 .. A8.8: the contact effects at the cut of strike t + hit; the station for chain cuts; the move's own motion."""
        g = self.gb
        s = t + E(clip, 'hit')
        g.play(t, clip)
        if step == 'A8.3':
            lk, lp = s - api.LOCK_LEAD, s - LEAP_T       # the lock (she takes the station's yaw), the leap (coil + 3 -> the hit, 6 t)
            g.at(lk, face_st())
            g.snd(lp, 'g_leap', src=('plan', 'A8.3 breeze.jump at 3'))
            g.at(lp, st_recheck(self.st_name[s]), f'execute positioned as {ST_M} run function rlk:mboss/mv/leap {{t:{LEAP_T},h:{LEAP_H}}}')
            g.moves.append((lp, s, f'leap beside the player ({num(ST_SPOT[step][1], 1)} b up)'))
            self.rib(lp, s, seg=2)
            self.ends_vanished(t, clip, 'gone')
        elif step == 'A8.5':
            lk = s - api.LOCK_LEAD
            g.at(lk, face_st())
            g.at(t + E('g_x', 'drop'), glide_st(DROP_T, self.st_name[s]))
            g.moves.append((t, t + DROP_T, 'drop side'))
            self.ends_vanished(t, clip, 'gone')
        elif self.prev_step(t) not in APPROACH:
            self.restation(s)
        if step == 'A8.4':
            sp = t + E('g_sweep', 'spring')
            g.at(sp, rise(HANG_UP, HANG_T))
            g.moves.append((sp, sp + HANG_T, 'spring up (hang)'))
        if step == 'A8.8':
            glow, rs, gone = (t + E('g_vert', k) for k in ('glow', 'rise', 'gone'))
            # (the blade turns pink with a sound: the last cut. Until 12-22e a glint stood at its tip as well; its colour has since become
            # the parry cue, so a second parry star came 3 t after the true one)
            g.look(glow, 'blade', 'pink', ('g_vert', 'glow'))
            g.snd(glow, 'g_glow', src=('g_vert', 'glow'))
            g.look(s, 'blade', 'edge', ('g_vert', 'hit'))
            # round V: the dive's reappearance comes before the clip's own `gone` now: she rises until 2 t before it, bursts
            # and is hidden there (the rise's height in proportion)
            nxt = self.next_clip_t(t)
            end = gone if nxt is None or nxt - 2 >= gone else max(rs + 1, nxt - 2)
            g.at(rs, rise(round(RISE_UP * (end - rs) / (gone - rs), 2), end - rs))
            g.moves.append((rs, end, 'rise out of view'))
            if end < gone:
                g.fx(end, 'ghost_burst', puff_fb(), at_body(0.95), src=('g_vert', 'gone'))
                self.scatter(end)
            g.at(end, hide())
            g.ev(end, 'rig', 'state/hidden', ('g_vert', 'gone'))
        self.contact_fx(step, s, clip, t)

    def s_dive(self, t):                              # A8.9: normal colours, out of the sky into the ground, low under the hat, the lunge (the judge)
        g = self.gb
        slam, lunge, hit = (t + E('g_dive', k) for k in ('slam', 'lunge', 'hit'))
        go, swing = hit - LUNGE_T, hit - SWING_T
        assert lunge < swing < go
        g.play(t, 'g_dive')
        g.look(t, 'form', 'normal', ('g_dive', 'appear'))
        g.at(t, f'tag @s remove {TAG_GHOST}')
        g.ev(t, 'tag', 'ghost-', ('g_dive', 'appear'))
        # out of the sky: DIVE_UP over the spot `dv` before the player's feet, above the frame, head first, straight down in 3 t. The blow meets the
        # ground, never the player: no hazard, no star, no mark; light, dust and the bolt at their right answer it
        g.at(t - 1, tp_spot('dv', DIVE_UP))
        g.moves.append((t - 1, t - 1, f'reappear {num(DIVE_UP, 1)} b up, {num(RE["A8.9"]["dist"], 1)} b before the player'))
        g.at(t, f'execute at @s positioned ~ {CY} ~ run function rlk:mboss/mv/glide {{t:{slam - t}}}')
        g.moves.append((t, slam, 'down onto the ground before the player'))
        P1F.sw_runtime(g.W)
        self.rib(t, slam)
        self.mute = range(slam, slam + 4)               # (the blow's light covers the way of the sword out of the ground)
        floor = f'at @s positioned ~ {CY + api.MARK_H} ~ rotated as {PL} rotated ~ 0'
        g.fx(slam, 'slam', [part(DUST['magenta'], 1.4, 0.3, 1.4, 0, 40), part('minecraft:flash{color:[1.0,0.85,1.0,1.0]}', 0, 0, 0, 0, 1)], floor, src=('g_dive', 'slam'))
        g.at(slam, S.reeds('cut_2'), S.kick(16))
        g.snd(slam, 'a4_impact', src=('g_dive', 'slam'))
        # low under her hat, 14 t before the judge: she turns with the player
        g.rng(slam + 1, go - 1, f'function rlk:mboss/mv/turn {{max:{TRK["deg"]}}}')
        # the gauge is empty: the lunge is met by the player's blade (the counter scene), so the star and the bell of a blow that can be parried stand
        # over her as before every cut; with a segment left nothing turns it away, and nothing says so
        g.at(lunge, [S.gate(f'if score {api.GAUGE_FP} {OBJ} matches ..0', ln) for ln in S.cue(B.cue_point('g_dive', E('g_dive', 'lunge')))])
        g.ev(lunge, 'cue', 'parry (gauge 0)', ('g_dive', 'lunge'))
        # the lunge: to 2 b from the player, on the floor, the blade round from behind her left
        g.snd(swing, 'g_dive', src=('g_dive', 'lunge'))
        g.at(go, S.kick(10), glide_spot('land', LUNGE_T))
        g.moves.append((go, hit, 'the lunge to 2 b before the player'))
        self.rib(swing, hit, dive=True)
        self.dive = (hit, B.Swing('g_dive', E('g_dive', 'hit')), B.COL['purple'], 'purple', None, t)

    def s_judge(self, jt):
        g = self.gb
        key = self.key
        g.at(jt, api.shield('judge'), *S.hud('warn', on=0))
        g.ev(jt, 'shield', 'judge', 'JUDGE_T')
        g.ev(jt, 'hud', 'warn0', 'JUDGE_T')
        g.at(jt, S.gate(f'if score #gres {OBJ} matches 2', fn(f'p/{key}/fail')))
        # gauge 0 (#gres 1): no hazard; #done in this tick: the core starts the counter scene at once (seq/repel, seq/last; REPEL_T = JUDGE_T; the
        # repel's first frames are the gold deflect: she is 2 b from the player in normal colours, the lunge's last pose)
        g.end(jt, cond=f'if score #gres {OBJ} matches 1')
        # the fail branch by the gauntlet's switch (hr_design §2.4): lethal = the instant death staged as 홍련일섬 (G2 by
        # default; G1 with ULT60_LETHAL), else the 500 per-mille dive hit (G1 by default). #done: G1 at FAIL60_P2_T (-> P2),
        # G2 FAIL_END t after the judge (-> the revive stance -> lead_re -> G2 again); a real death pauses the fight first
        # (the core cancels the gauntlet).
        lethal = api.ULT60_LETHAL if key == 'a8' else api.ULT5_LETHAL
        F = api.FAIL5_T
        black_t = jt - (F['slash'] - F['black'])
        if key == 'a13':
            assert F['slash'] == jt and F['black'] == black_t
        if lethal:
            black = [x for x in (K.ovl('black', 0, 3, 0),) if x]
            if black:
                g.at(black_t, S.gate(f'if score {api.PIPS_FP} {OBJ} matches 1..', black[0]))
            g.ev(black_t, 'hud', 'ovl black (segments left)', 'FAIL5_T black')
            fail = ([f'# {key.upper()} fail (#gres 2 at T + {jt}; lethal: ULT{60 if key == "a8" else 5}_LETHAL {lethal}; @s = the body): the instant death staged',
                     '# as 홍련일섬: the pink-white flash, the scarlet line across the player\'s view (yaw 90, as CS1) rising 13 deg',
                     '# toward their right through their chest, the petal burst, the slash; ult/fatal as the player (through i-frames,',
                     '# parries and shields). She lands 2 b in front of the player (g_reform).']
                    + [x for x in (K.fixed('keep_on'),) if x]
                    + S.fx('scarlet_line', [part(DUST['crimson'], 3.0, 0.05, 0.05, 0, 60)], pos=f'{AVATAR} {at_player(1.3)}',
                           len=600, yaw=90, roll=13)
                    + S.fx('scarlet_line', [], pos=f'{FIRST_PERSON} {at_player(1.62)} positioned ^ ^ ^1.2', len=600, yaw=90, roll=13)
                    + S.fx('petal_burst', [part('minecraft:cherry_leaves', 1.2, 0.8, 1.2, 0.05, 40)], pos=at_player(1.0), r=20)
                    + [x for x in (K.fixed('keep_off'),) if x]
                    + S.snd('fatal_slash', pos=f'at {PLAYER}')
                    + [f'execute as {PL} at @s run {api.shield("fatal")}']
                    + [x for x in (K.ovl('pinkwhite', 0, 3, 8),) if x]      # (after the blow: player/death/start clears the title of its tick)
                    + [api.play('g_reform'), FACE] + glide_spot('land', LAND_T))
            g.ev(jt, 'fail', 'fatal', 'JUDGE_T')
        else:
            fail = [f'# {key.upper()} fail (#gres 2 at T + {jt}; not lethal: ULT{60 if key == "a8" else 5}_LETHAL {lethal}; @s = the body): the lunge strikes the',
                    f'# player: ult/fail60 at the player\'s floor spot ({api.FAIL60_PM} per mille, never kills); round X (x_brief cause 6): her',
                    f'# landing point first (g/spot/land, 2 b from the player), the push ring centred THERE (ult/fail60_push: straight away',
                    f'# from her to {num(api.FAIL60_PUSH[2], 1)} b; it was centred on the player and sent them toward the arena start, through her when',
                    f'# they faced it); she settles there in {LAND_T} t, g_reform.',
                    spot('land'),
                    f'execute at {PLAYER} positioned ~ {CY} ~ run {api.shield("fail60")}',
                    f'execute at {SPOT_M} run {fn("ult/fail60_push")}', api.play('g_reform'), FACE,
                    f'execute positioned as {SPOT_M} run function rlk:mboss/mv/glide {{t:{int(LAND_T)}}}', KILL_SPOT]
            g.ev(jt, 'fail', 'fail60', 'JUDGE_T')
        g.W.w(f'p/{key}/fail', fail)
        g.at(jt + E('g_reform', 'end'), S.gate(f'if score #gres {OBJ} matches 2', api.play('idle2')))
        g.end(api.FAIL60_P2_T if key == 'a8' else jt + FAIL_END)

    # ------------------------------------------------------------------ the whole script
    def build(self):
        g, key = self.gb, self.key
        # the stations (round V): per strike s the tick its station is fixed: an approach's start for the cut the approach
        # leads into, else STATION_LEAD before the strike (never before the tick after the strike before it)
        self.st_tick, self.st_name = {}, {}
        moves = [(t, step, clip) for t, step, clip, _c in self.rows if step in CONTACT]
        self.cut_clip = {t + E(clip, 'hit'): (clip, t) for t, step, clip in moves}      # strike -> the move that delivers it
        prev_s = None
        for t, step, clip in moves:
            s = t + E(clip, 'hit')
            before = [r for r in self.clip_rows if r[0] < t]
            app = before[-1] if before and before[-1][1] in APPROACH else None
            if app:
                q, name, up = app[0], APPROACH_END[app[1]], 0.0
            else:
                q = max((prev_s or 0) + 1, s - STATION_LEAD)
                name, up = ST_SPOT.get(step, ('side', 0.0))
            self.st_tick[s] = q
            self.st_name[s] = name
            g.at(q, station(name, up))
            g.ev(q, 'station', name, (step, s))
            prev_s = s
        g.cancel_lines.append(f'kill @e[type=minecraft:marker,tag={ST_T}]')
        for t, step, clip, c in self.rows:
            if step == 'A8.T':
                self.s_tell(t)
            elif step == 'D1':
                self.s_d1(t)
            elif step == 'D2':
                self.s_d2(t)
            elif step == 'D3':
                self.s_d3(t)
            elif step == 'D4':
                self.s_d4(t)
            elif step in CONTACT:
                self.s_cut_move(t, step, clip)
            elif step == 'A8.9':
                self.s_dive(t)
            elif step == 'judge':
                self.s_judge(t)
            else:
                raise ValueError((key, step))
            if c:
                cl, ct = self.cut_clip[c[2]]
                cp = B.cue_point(cl, max(0, B.swing_of(cl, 'hit').a))
                if self.st_name[c[2]] in ST_UP:
                    cp = (cp[0], CUE_LEAP - ST_UP[self.st_name[c[2]]], cp[2])
                g.cut(c, 1 if self.gauntlet else 0, step, cue_pos=f'at {ST_M} positioned {B.car(cp)}')
        for t in EXTRA_VANISH.get(key, ()):
            g.fx(t, 'ghost_burst', puff_fb(), at_body(0.95), src=('script', 'vanish'))
            self.scatter(t)
            g.at(t, hide())
            g.ev(t, 'rig', 'state/hidden', ('script', 'vanish'))
        for s in RINGS_IN.get(key, ()):                      # a ring flies in and joins the cut that lands RING_T later
            g.fx(s - RING_T, 'ring_in', [part(DUST['magenta'], 0.8, 0.8, 0.8, 0, 12)], at_cut(s, 1.15), src=('script', f'cut {s}'))
        if self.gauntlet:
            for i, bt in enumerate(api.BOLTS[key]):
                b, d = BOLT_AT[i % len(BOLT_AT)]
                keep = bt == api.JUDGE_T[key] and K.fixed('keep_on')     # F2 (HR-17): the fail's tick: kept with its line
                g.at(bt, keep or None,
                     f'execute at {PLAYER} rotated as {PL} rotated ~{num(b, 1)} 0 positioned ^ ^ ^{num(d, 2)} positioned ~ {CY} ~ run '
                     f'{fn("g/bolt")}', (K.fixed('keep_off') if keep else None))
                g.ev(bt, 'fx', 'sky_bolt', ('BOLTS', i))
                g.ev(bt, 'snd', 'deco_bolt', ('BOLTS', i))
            g.cancel_lines += S.hud('warn', on=0)
        self.trail()
        return g


# ================================================================================================= the gauntlets
def build_gauntlet(key):
    def build(W):
        g_files(W)
        w = Walk(key, W)
        w.build().write('G1: the 60 % gauntlet' if key == 'a8' else 'G2: the 5 % ultimate gauntlet')
    return build


# ================================================================================================= P2's three entries
TRK = api.TRACK
P1F = __import__('mboss_scarlet.p1', fromlist=['p1'])     # the P1 kit's helpers (lock_fn, tail, ground, trail, at_anchor)


def _finish(pb, key):
    P1F.trail_of(pb, key)
    pb.write()
    TABLE[key] = pb.hits
    MOVES[key] = pb.motions
    CUES[key], FLASHES[key], PPW[key] = sorted(pb.cues), sorted(pb.flashes, key=lambda x: x[1]), pb.pp
    return pb


def face_lock():
    return FACE_LOCK


# ------------------------------------------------------------------------------------------------- MX 자광 십자참
def build_mx(W):
    """The purple cross (video P-m, with P-y as its retreat): a player nearer than 6 b -> she leaps back to ~9 b first (12 t,
    no flash; the pattern clock is held at 0 meanwhile); the iai crouch, the purple star 4, the lock 9, the streak to 1.6 b
    from the lock 14-16, the X on the lock 16 (unparriable), the cue 21, the dome round her 28 (parryable, kb 3). At
    <= 30 % HP the core may start it once more at once (api.MX_REPEAT)."""
    g_files(W)
    key = 'mx'
    pb = PB(key, W)
    pb.owner = 'p_ghost.py'
    lock, go, x, dome = (E(key, k) for k in ('lock', 'go', 'x', 'dome'))
    end = api.PAT_END[key]
    near, far, pre_t = api.MX_RETREAT
    assert lock == x - S.LOCK
    w = W.w
    w(f'p/{key}/retreat', [
        f'# MX retreat (@s = the body, tick 0; the player nearer than {num(near)} b): a {pre_t}-t leap straight back to about {num(far)} b',
        '# from them (probed through mv/ok), the backstep clip; the pattern clock waits (#mx_pre).',
        sset('#mx_pre', pre_t), api.play('backstep'),
        'function rlk:mboss/mv/dist',
        sset('#t', int(far * 10)), f'scoreboard players operation #t {OBJ} -= #mbDist mb',
        f'scoreboard players operation #t {OBJ} /= #c5 {OBJ}',
        f'execute if score #t {OBJ} matches ..0 run {sset("#t", 1)}',
        f'execute at @s facing entity {PLAYER} feet rotated ~180 0 run {fn("core/dash/probe")}',
        f'execute positioned as {S.PROBE_M} run function rlk:mboss/mv/leap {{t:{pre_t},h:10}}',
        f'kill @e[type=minecraft:marker,tag={S.PROBE_T}]'] + S.snd('g_leap'))
    w(f'p/{key}/pre', [
        '# MX retreat tick (@s = the body): the clock is held at 0; at its end the pattern starts from its tick 0, with all that tick 0',
        '# opens (the clip and, 12-22f, the light on her blade: it was left out after a retreat), and without a second look at the distance.',
        sset('#pt', 0), f'scoreboard players remove #mx_pre {OBJ} 1', FACE,
        f'execute if score #mx_pre {OBJ} matches 1.. run return 0',
        sset('#mx_pre', -1), fn(f'p/{key}/start')])
    pb.tick_head = [f'execute if score #mx_pre {OBJ} matches 1.. run return run {fn(f"p/{key}/pre")}']
    pb.at(0, FACE,
          f'execute unless score #mx_pre {OBJ} matches -1 {S.by_player(near)} at @s run return run {fn(f"p/{key}/retreat")}',
          sset('#mx_pre', 0), api.play(key))
    pb.motions.append((0, pre_t, 'retreat (held clock)'))
    pb.track(1, lock - 1, TRK['deg'])
    pb.at(lock, P1F.lock_fn(pb, key), FACE_LOCK)
    # the streak: to 1.6 b from the lock on her side (mv/ok-checked; else she cuts from where she stands)
    pb.at(go, f'execute at {S.LOCK_M} facing entity @s feet rotated ~ 0 positioned ^ ^ ^1.6 if function rlk:mboss/mv/ok '
              f'if function {api.NS}core/cam_ok run function rlk:mboss/mv/glide {{t:{x - go}}}',
          *S.dash(14, 9.0), S.snd('g_dash'), S.fx('afterimage', pos=at_body(1.2), len=90))
    pb.motions.append((go, x, 'streak'))
    pb.hit(0, tell_from=0, pos=f'at {S.LOCK_M} rotated as @s positioned ~ {CY} ~')
    P1F.rib(pb, go, x, 0)
    pb.at(x, S.snd('g_x'), S.reeds('cut_5', f'at {S.LOCK_M}'),
          S.fx('moon_cross', pos=f'at {S.LOCK_M} rotated as @s positioned ~ {CY} ~'))      # (gone before the dome's gold star)
    P1F.cam_clear(pb, x + 1)
    pb.track(x + 1, dome - S.LOCK, TRK['deg'])
    pb.hit(1, tell_from=x)
    pb.at(dome, S.snd('g_dome'), S.reeds('cut_5'), S.fx('moon_dome', pos=S.AT_BODY))
    pb.pp_window(dome)
    P1F.tail(pb, dome, end)
    return _finish(pb, key)


# ------------------------------------------------------------------------------------------------- NB 낙월 사선
def build_nb(W):
    """The falling moons (video P-n): she rises 2.2 b to a place 4.2 b before the player (<= 6 b toward them, back if they stand nearer), hangs
    there in their view, and throws three giant crescents from the sky down on the player's locked spot (each lock 7 t before its strip, the
    cue there; the strips are what hits), then lands. In the air 2-46 (44 t: the ceiling of hr_design §8.5)."""
    g_files(W)
    key = 'nb'
    pb = PB(key, W)
    pb.owner = 'p_ghost.py'
    leap, apex, land = E(key, 'leap'), E(key, 'apex'), E(key, 'land')
    bs = [E(key, f'b{i}') for i in (1, 2, 3)]
    end = api.PAT_END[key]
    h, travel, short = api.LEAP_H[key], api.NB_TRAVEL, int(round(api.NB_SHORT * 10))
    ln, wd = api.HITS[key][0][3]
    assert land - leap <= api.AIR_MAX
    w = W.w
    w(f'p/{key}/leap', [
        f'# NB leap (@s = the body, tick {leap}): the floor point {num(api.NB_SHORT - .5)} .. {num(api.NB_SHORT)} b short of the player (<= {num(travel)} b toward them, or back from',
        f'# them; probe), then a rise of {num(h)} b to above it in {apex - leap} t.',
        'function rlk:mboss/mv/dist',
        f'scoreboard players operation #t {OBJ} = #mbDist mb',
        # (the probe goes in half blocks: rounded up, she hangs at most `short` from the player, never up to 0.5 b farther than their skills reach)
        f'scoreboard players remove #t {OBJ} {short - 4}',
        f'execute if score #mbDist mb matches ..{short - 1} run {sset("#t", short)}',
        f'execute if score #mbDist mb matches ..{short - 1} run scoreboard players operation #t {OBJ} -= #mbDist mb',
        f'scoreboard players operation #t {OBJ} /= #c5 {OBJ}',
        f'execute if score #t {OBJ} matches {int(travel * 2) + 1}.. run {sset("#t", int(travel * 2))}',
        f'execute if score #mbDist mb matches {short}.. at @s facing entity {PLAYER} feet rotated ~ 0 run {fn("core/dash/probe")}',
        f'execute if score #mbDist mb matches ..{short - 1} at @s facing entity {PLAYER} feet rotated ~180 0 run {fn("core/dash/probe")}',
        f'execute positioned as {S.PROBE_M} positioned ~ {CY + h} ~ run function rlk:mboss/mv/glide {{t:{apex - leap}}}',
        f'kill @e[type=minecraft:marker,tag={S.PROBE_T}]'])
    pb.at(0, FACE, api.play(key))
    pb.track(1, leap - 1, TRK['deg'])
    pb.at(leap, S.kick(12), fn(f'p/{key}/leap'), S.snd('leap'))
    P1F.trail(pb, (leap, (leap + apex) // 2, apex))
    pb.motions.append((leap, apex, 'leap'))
    prev = apex
    for i, t in enumerate(bs):
        lk = t - S.LOCK
        assert lk == E(key, f'lock{i + 1}')
        pb.track(prev, lk - 1, 20)
        pb.at(lk, P1F.lock_fn(pb, key), FACE_LOCK)
        yaw = api.NB_YAW[i]
        org = f'at {S.LOCK_M} rotated as @s rotated ~{yaw} 0 positioned ^ ^ ^-{num(ln / 2)}'
        # (the star stands inside the moon before, not on its bright end)
        pb.hit(i, tell_from=0 if i == 0 else prev, pos=f'{org} positioned ~ {CY} ~', kbdir=P1F.KB_FROM_HER, cue_pos=B.cue_beside(key, lk, (0, -1, 1)[i]))
        # the strip that hits: a thin white-pink heart in a pale area, under the moon's end
        pb.at(t, S.fx('moon_strip', pos=f'at {S.LOCK_M} rotated as @s rotated ~{yaw} 0 positioned ~ {num(CY + api.MARK_H + 0.03)} ~'), S.snd('g_sweep'))
        # the moon she throws down: its first piece in the sky as the blade starts, all of it on the hit
        pb.at(t - 1, S.fx('moon_rise', pos=S.AT_BODY, c=i + 1))
        pb.at(t, S.fx('moon_fall', pos=S.AT_BODY, c=i + 1))
        prev = t + 1
    # the third one lights the ground up wide
    pb.at(bs[-1], S.fx('light', pos=f'at {S.LOCK_M} positioned ~ {num(CY + api.MARK_H + 0.01)} ~', r=58, c=1))
    # threads of silk that run round her while she hangs
    for i, t in enumerate(range(apex, land - 2, 6)):
        pb.at(t, S.fx('moon_silk', pos=S.AT_BODY, c=i % 5 + 1))
    # she drops to the floor below after the last band and lands at `land`
    pb.at(bs[-1], f'execute at @s positioned ~ {CY} ~ run function rlk:mboss/mv/glide {{t:{land - bs[-1]}}}')
    pb.motions.append((bs[-1], land, 'land'))
    pb.at(land, S.kick(10))
    P1F.tail(pb, bs[-1], end, moved=land)
    P1F.ground(pb)
    return _finish(pb, key)


# ------------------------------------------------------------------------------------------------- Q 자영 포박 · 천공 낙월
def build_q(W):
    """The ghost grab and the sky moon (video P-q; hr_design §8.2: the grab is unparriable). q_grab: a far lilac glint 0, the
    ghost form 4-20, the purple star 8, the lock 13, the ghost lunge 16-20 (<= 14 b), the grab 20 (a disc at the lock; no
    knockback: HA-08, the throw is her pose and only the pillar, the chain's last hit, pushes). The grab strikes after the module tick, so the branch is taken at api.Q_AIR_T0 (21): missed /
    perfect-dodged / left the disc -> she reforms, the end at api.Q_MISS_END; landed -> q_air from 21: she rises, the
    diagonal beam (cue, parryable), the dive (cue, parryable), a second leap, the purple star, the sky mark on the locked
    spot (a line from the sky and a line at the feet: never an area) and the pillar (unparriable). The player stays on
    the ground and in control.
    What is seen: an opaque ghost with two bands of silk dashes in (16-19) and is flesh again as she takes hold; from the hold she kicks herself off
    with a whole turn (24-27) and hangs before the player; she draws a ball of light together (38), cuts the beam out of it and is gone (GONE) while
    three thin beams cross the place it struck (no hits; over before the dive's star), comes together again for the dive, and the second time hangs
    there as a ghost until the pillar."""
    g_files(W)
    key = 'q'
    pb = PB(key, W)
    pb.owner = 'p_ghost.py'
    ghost, lock, go, grab = (E('q_grab', k) for k in ('ghost', 'lock', 'go', 'grab'))
    T0 = api.Q_AIR_T0
    A = lambda e: T0 + E('q_air', e)          # noqa: E731  a q_air event on the pattern clock
    HIT, MISS = f'if score #q_hit {OBJ} matches 1', f'unless score #q_hit {OBJ} matches 1'
    dmax = api.DASH_LEN[key]
    h1, h2 = api.LEAP_H['q'], api.LEAP_H['q2']
    GONE = (A('beam') + 2, A('lock2') - 2)     # she is not seen from .. until: between the beam's cut and the dive's star
    look = lambda v: gh([api.rig(f'look/form/{v}')])      # noqa: E731
    W.w(f'p/{key}/pause', [f'# Q paused (the player is dead or gone; @s = the body): she is hidden from tick {GONE[0]} to {GONE[1]}, and the pause can last: she is shown where she hangs.',
                           f'execute if score @s hrRigS matches 1 run {fn(f"p/{key}/show")}'])
    W.w(f'p/{key}/show', ['# Q (@s = the body): the hidden rig again, now (nothing ticks it while the fight stands still), in the pose of the tick it stopped at',
                          '# (state/normal alone starts the clip again from its tick 0).', api.rig('state/normal'),
                          f'scoreboard players operation @s hrRigT = #pt {OBJ}', f'scoreboard players remove @s hrRigT {T0 + 1}', f'execute at @s run {api.rig("tick")}'])
    W.w(f'p/{key}/resume', [f'# Q goes on (@s = the body): hidden again until tick {GONE[1]} when it was paused there.',
                            f'execute if score #q_hit {OBJ} matches 1 if score #pt {OBJ} matches {GONE[0]}..{GONE[1] - 1} run {api.rig("state/hidden")}'])
    assert lock == grab - S.LOCK
    w = W.w
    gh = lambda ls: [S.gate(HIT, x) for x in ls if x]      # noqa: E731
    # ---- q_grab
    pb.at(0, FACE, sset('#q_hit', 0), api.play('q_grab'),
          P1F.at_anchor('blade_mid', S.fx_lines('glint', [part(DUST['lilac'], 0.1, 0.1, 0.1, 0, 6)], c=api.C_LILAC)))
    pb.track(1, lock - 1, TRK['deg'])
    pb.at(ghost, api.rig('look/form/ghost'), f'tag @s add {TAG_GHOST}', S.snd('g_tell'),
          S.fx('ghost_burst', puff_fb(n=20), pos=at_body(0.95)))
    reach = num(dmax + 1.6, 2)
    pb.at(lock, P1F.lock_fn(pb, key), FACE_LOCK,
          # a locked spot beyond her reach is pulled in along her aim: the grab lands where she arrives, never farther
          f'execute at @s positioned ~ {CY} ~ unless entity {S.LOCK_M[:-1]},distance=..{reach}] rotated as @s rotated ~ 0 '
          f'positioned ^ ^ ^{reach} run tp {S.LOCK_M} ~ ~ ~')
    w(f'p/{key}/lunge', [
        f'# Q ghost lunge (@s = the body, tick {go}): along the locked aim to within 2 b of the locked spot, at most {num(dmax)} b',
        f'# (0.5 b probe steps through mv/ok), in {grab - go} t.',
        f'kill @e[type=minecraft:marker,tag={S.PROBE_T}]',
        f'execute at @s positioned ~ {CY} ~ run summon minecraft:marker ~ ~ ~ {{Tags:{S.tags_nbt(TAG_P, S.PROBE_T)}}}',
        f'execute at @s rotated as @s as {S.PROBE_M} run tp @s ~ ~ ~ ~ 0',
        sset('#t', int(dmax * 2)), sset('#t2', 0),
        f'execute as {S.PROBE_M} at @s run {fn(f"p/{key}/lstep")}',
        f'execute positioned as {S.PROBE_M} run function rlk:mboss/mv/glide {{t:{grab - go}}}',
        f'kill @e[type=minecraft:marker,tag={S.PROBE_T}]'])
    w(f'p/{key}/lstep', [
        '# Q lunge probe step (@s = the probe, at / rotated as it): 0.5 b on while mv/ok passes, until within 2 b of the lock.',
        f'execute if score #t2 {OBJ} >= #t {OBJ} run return 0',
        f'execute if entity {S.LOCK_M[:-1]},distance=..2.0] run return 0',
        'execute positioned ^ ^ ^0.5 unless function rlk:mboss/mv/ok run return 0',
        'tp @s ^ ^ ^0.5',
        f'scoreboard players add #t2 {OBJ} 1',
        f'execute at @s run {fn(f"p/{key}/lstep")}'])
    pb.at(go, fn(f'p/{key}/lunge'), S.snd('g_dash'))
    for i in range(grab - go):
        pb.at(go + i, S.fx('silk_dash', pos=at_body(0.9), c=1 + i % 4))
    for t in (go, go + 2):
        pb.at(t, GL.ground(1.6, 3))
    pb.motions.append((go, grab, 'ghost lunge'))
    pb.hit(0, tell_from=0, pos=f'at {S.LOCK_M} rotated as @s positioned ~ {CY} ~', kbdir=1)
    P1F.rib(pb, go, grab, 0)
    pb.at(grab, api.rig('look/form/fade1'), f'tag @s remove {TAG_GHOST}', S.fx('grains', puff_fb(n=20), pos=at_body(0.8)))
    for i, v in enumerate(('fade2', 'fade3', 'fade3', 'normal'), 1):
        pb.at(grab + i, api.rig(f'look/form/{v}'))
    # ---- the branch (the grab's result is this tick's #hpp: the hits of hers the core read)
    pb.at(T0, f'execute if score #hpp {OBJ} matches 1.. run {sset("#q_hit", 1)}',
          S.gate(MISS, api.play('g_reform')), S.gate(HIT, api.play('q_air')), gh(S.snd('thrown')),
          # (behind the back of the one she holds: away from her)
          gh(S.fx('grab_sparks', [part('minecraft:electric_spark', 0.3, 0.3, 0.3, 0.4, 16)],
                  pos=f'at {PLAYER} positioned ~ ~1.1 ~ facing entity @s feet rotated ~180 0')))
    turn = f'function rlk:mboss/mv/turn {{max:{TRK["deg"]}}}'
    pb.rng(T0 + 1, api.Q_MISS_END - 1, S.gate(MISS, turn))
    pb.at(T0 + E('g_reform', 'end'), S.gate(MISS, fn('ai/tail')))
    pb.rng(T0 + E('g_reform', 'end') + 1, api.Q_MISS_END - 1, S.gate(MISS, fn('ai/tail_step')))
    pb.at(api.Q_MISS_END, S.gate(MISS, sset('#done', 1)))
    # ---- q_air (only when the grab landed)
    rise, apex, dive, hit, leap2, apex2, lock3, pillar, drop, land2 = (
        A(k) for k in ('rise', 'apex', 'dive', 'hit', 'leap', 'apex2', 'lock3', 'pillar', 'drop', 'land2'))
    beam = A('beam')
    assert hit - rise <= api.AIR_MAX and land2 - leap2 <= api.AIR_MAX
    # the arc is high enough to pass over the player when she took hold of them from behind
    pb.at(rise, gh(S.kick(12)), gh(S.fx('wind_threads', pos=S.AT_BODY + f' positioned ~ {CY} ~')), gh(leap_spot('hang1', apex - rise, 16, h1)),
          gh(S.snd('leap')))
    pb.at(rise + 2, gh(S.fx('kick_ring', [part('minecraft:electric_spark', 0.7, 0.2, 0.7, 0.4, 12)], pos=at_body(0.9))))
    pb.rng(rise + 1, apex - 1, S.gate(HIT, 'function rlk:mboss/mv/turn {max:34}'))
    pb.motions.append((rise, apex, 'rise'))
    pb.rng(apex, A('lock1') - 1, S.gate(HIT, f'function rlk:mboss/mv/turn {{max:20}}'))
    pb.at(A('lock1'), gh([P1F.lock_fn(pb, key), FACE_LOCK]), look('ghost_far'))
    pb.at(A('lock1') + 2, look('ghost'), gh(S.fx('silk_ring', puff_fb(n=20), pos=at_body(0.95))), gh(S.snd('g_tell')))
    pb.hit(1, tell_from=T0, t=beam, cond=HIT, pos=f'at @s positioned ~ {CY} ~ facing entity {S.LOCK_M} feet rotated ~ 0', cue_pos=B.cue_beside('q_air', E('q_air', 'lock1')))
    pb.at(beam, gh(S.fx('cross_beam', [part(DUST['lilac'], 0.4, 1.5, 0.4, 0, 40)], pos=f'at {S.LOCK_M} rotated as @s positioned ~ {CY + 1} ~', c=4)), gh(S.snd('g_rise')))
    pb.rng(beam + 1, A('lock2') - 1, S.gate(HIT, f'function rlk:mboss/mv/turn {{max:20}}'))
    pb.at(GONE[0], gh(hide()))
    for i in range(3):
        pb.at(beam + 2 + 2 * i, gh(S.fx('cross_beam', pos=f'at {S.LOCK_M} rotated as @s positioned ~ {CY + 1} ~', c=1 + i)))
    # (state/normal starts the running clip again from its tick 0: its clock goes back to the pattern's, and the grip of its tick 28, which fell into the gap)
    pb.at(GONE[1], gh([api.rig('state/normal'), fn('rig/m/forearm_r/grip'), f'scoreboard players set @s hrRigT {GONE[1] - T0 - 1}']), look('ghost'), gh(S.fx('grains', puff_fb(n=20), pos=at_body(0.9))))
    for i, v in enumerate(('fade1', 'fade2', 'fade3', 'normal'), 1):
        pb.at(GONE[1] + i, look(v))
    pb.at(A('lock2'), gh([P1F.lock_fn(pb, key), FACE_LOCK]))
    pb.at(dive, gh([P1F.near(P1F.LAND_SHORT, hit - dive)]), gh(S.snd('g_dive')),
          gh(S.fx('afterimage', pos=at_body(1.2), len=30)))
    pb.motions.append((dive, hit, 'plunge'))
    pb.hit(2, tell_from=beam, t=hit, cond=HIT, pos=f'at {S.LOCK_M} rotated as @s positioned ~ {CY} ~', cue_pos=B.cue_beside('q_air', E('q_air', 'lock2')))
    P1F.rib(pb, dive, hit, 2, cond=HIT)
    pb.at(hit, gh(S.fx('fire_burst', [part('minecraft:flame', 1.0, 0.4, 1.0, 0.1, 30)], pos=f'at {S.LOCK_M} positioned ~ {CY + 1} ~')),
          gh(S.reeds('cut_2', f'at {S.LOCK_M}')), gh(S.kick(26, f'at {S.LOCK_M}')), gh(S.snd('a4_impact', pos=f'at {S.LOCK_M}')))
    P1F.cam_clear(pb, hit + 1, cond=HIT)
    pb.rng(hit + 1, leap2 - 1, S.gate(HIT, turn))
    pb.at(leap2, gh(S.kick(12)), gh(S.fx('wind_threads', pos=S.AT_BODY + f' positioned ~ {CY} ~')), gh(leap_spot('hang2', apex2 - leap2, 12, h2)),
          gh(S.snd('leap')))
    pb.rng(leap2 + 1, apex2 - 1, S.gate(HIT, 'function rlk:mboss/mv/turn {max:34}'))
    pb.motions.append((leap2, apex2, 'leap'))
    pb.at(leap2 + 3, look('ghost'), gh(S.fx('grains', puff_fb(n=20), pos=at_body(0.9))))
    pb.rng(apex2, lock3 - 1, S.gate(HIT, f'function rlk:mboss/mv/turn {{max:20}}'))
    # the sky mark at the lock tick: the video's only ground mark, a line (never an area)
    pb.at(lock3, gh([P1F.lock_fn(pb, key), FACE_LOCK]),
          gh(S.fx('sky_mark', [part(DUST['white'], 0.02, 6.0, 0.02, 0, 40), part(DUST['magenta'], 0.9, 0.02, 0.02, 0, 12)],
                  pos=f'at {S.LOCK_M} rotated as @s positioned ~ {CY} ~')))
    pb.hit(3, tell_from=hit, t=pillar, cond=HIT, pos=f'at {S.LOCK_M} rotated as @s positioned ~ {CY} ~', kbdir=P1F.KB_FROM_HER)
    pb.at(pillar, gh(S.fx('sky_pillar', [part(DUST['white'], 0.5, 6.0, 0.5, 0, 80), part(DUST['magenta'], 0.8, 0.3, 0.8, 0, 20)],
                          pos=f'at {S.LOCK_M} rotated as @s positioned ~ {CY} ~', r=24)),
          gh(S.fx('sky_burst', pos=f'at {S.LOCK_M} rotated as @s positioned ~ {num(CY + api.MARK_H, 2)} ~')), gh(S.snd('sky_pillar', pos=f'at {S.LOCK_M}')))
    pb.at(pillar - 1, look('ghost_cut'))
    for i, v in enumerate(('ghost', 'fade1', 'fade2', 'fade3', 'normal')):
        pb.at(pillar + 2 + i, look(v))
    pb.at(drop, gh([f'execute at @s positioned ~ {CY} ~ run function rlk:mboss/mv/glide {{t:{land2 - drop}}}']))
    pb.motions.append((drop, land2, 'drop'))
    end = T0 + 90
    pb.rng(pillar + 1, end - 1, S.gate(HIT, turn))
    pb.at(land2, gh(S.kick(10)), S.gate(HIT, fn('ai/tail')))
    pb.rng(land2 + 1, end - 1, S.gate(HIT, fn('ai/tail_step')))
    pb.motions.append((land2 + 1, end - 1, 'tail move'))
    pb.end(end)
    pb.cancel_lines += [f'execute as {BODY} run {fn("g/reset")}']
    # the trail: q_grab until the branch (both), q_air when the grab landed (the q_air ribbon follows its own clip)
    P1F.spec(pb, only=(0,), t_hi=T0 - 1)
    # (its cards are summoned from the tick of the branch on: a tick earlier #q_hit is not set yet and none would come)
    P1F.spec(pb, segs=[(0, 'q_grab'), (T0, 'q_air')], only=(1, 2, 3), t_lo=T0 + 1, cond=HIT, hidden=(GONE,))
    pb.ribs[-1]['shown'] = B.Shown([(0, 'q_grab'), (T0, 'q_air')], (GONE,), last=end)
    return _finish(pb, key)


BUILD = {'mx': build_mx, 'nb': build_nb, 'q': build_q, 'a8': build_gauntlet('a8'), 'a13': build_gauntlet('a13')}
NOTES = {'mx': 'the purple X on the locked spot (unparriable) + the dome round her (parryable); a leap back first when near',
         'nb': 'a leap, three long diagonal bands through the locked spots (parryable), the landing',
         'q': 'the ghost grab (unparriable); landed: the beam, the dive (parryable), the sky pillar (unparriable)',
         'a8': 'G1, the 60 % gauntlet: 9 parry cuts, the dive = the judge (gauge 0 -> repel, else fail60 -> P2)',
         'a13': 'G2, the 5 % ultimate: 11 parry cuts, the dive = the judge (gauge 0 -> last, else the instant death)'}
CLIPS_OF = {'mx': ('mx', 'backstep'), 'nb': ('nb',), 'q': ('q_grab', 'q_air', 'g_reform')}


def _clips(key):
    if key in CLIPS_OF:
        return CLIPS_OF[key]
    return tuple(sorted({r[2] for r in api.SCRIPTS[key] if r[2]} | {'g_reform', 'idle2'}))


PATTERNS = [api.Pattern(k, S.TID[k], _clips(k), BUILD[k], notes=NOTES[k]) for k in api.P2]
assert [p.key for p in PATTERNS] == list(api.P2)
