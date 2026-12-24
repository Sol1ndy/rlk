"""The P1 kit of 홍련 on the new combat (hr_design §2.1-2.2; lane H1): A1 회전 반월참, A2 역습 일섬, A3 오연 반월, A3s 쌍월참,
A4 월하 낙참 + 공중 원륜, A6 후방 섬보 (+ line 12), A9 황광 원참, A10 황광 낙참, D4 원월 사연, TRI 돌진 삼월참, RINGS 회전 월륜,
ULT 공간 참 (only after RINGS at a full gauge), HCUT 황광 섬월, BLUE 청광 돌파, KCUT 황광 난참. P2 plays the same entries
(shorter cooldowns and recoveries) + p_ghost.py's three.

Every hit tick comes from api.ev (the clip events), every shape / size / tier / knockback / parry class from api.HITS. A
parryable hit (P) is announced by the parry cue exactly api.CUE_LEAD t before it (the white-gold star at her blade + its chime,
PB.hit adds it), an unparriable hit (N) by the module's own flash on her chest (api.FLASH_AT: yellow >= 12 t before, purple
exactly 12 t before, blue: the sphere 15 t) and is made with hz_opts(noparry=1). Every hazard is quiet,
Physical (api.HIT_EL), without any floor decal. The aim (body yaw, the locked spot) locks api.LOCK_LEAD ticks before each hit; chains
re-aim <= TRACK deg / t and step TRACK step b / t toward the player (stop at TRACK min); only the last hit of a chain
knocks back. Every end point (landing, dash end, blink) passes mv/ok inside api.MOVE_R. A perfect parry on the last / single
hit of a ground pattern ends it early (PB.pp_window -> core/pp: the flinch, api.PP_FLINCH t).

TABLE[key] = the recorded hits (tick, HITS index, first visible motion, volley group, kb, shape, tier, dims, parry, cue,
flash, phase) for the tests (pat_p1.py); MOVES[key] = the body move ticks; CUES / FLASHES[key] the cue / flash ticks.
"""
from . import api
from . import s3lib as S
from .s3lib import PB, sset, fn, num, part, placed
from . import blade as B
from . import glow as GL

K = api.K

E = api.ev
OBJ = api.OBJ
CY = api.CY
FACE = 'function rlk:mboss/mv/face'
P2 = f'if score #ph {OBJ} matches {api.PH["p2"]}'
TABLE, MOVES, CUES, FLASHES, PPW = {}, {}, {}, {}, {}
TRAILS = {}                         # F1 (HR-28): key -> the pattern ticks of its trail (tests)
TAILS = {}                          # F1 round 1 (HR-14): key -> the pattern tick her tail move starts (ai/tail; tests)
TRK = api.TRACK


def look(ch, v):
    return api.rig(f'look/{ch}/{v}')


def track_to(pb, prev, t, deg=TRK['deg']):
    """Re-face: turn toward the player from prev + 1 until LOCK_LEAD ticks before the hit at t (the aim locks there)."""
    pb.track(prev + 1, t - S.LOCK, deg)


def step_in(pb, prev, t):
    """The chain step: TRACK step b / t toward the player on prev + 2 .. t - 2 while farther than TRACK min."""
    pb.advance(prev + 2, t - 2, TRK['step'], TRK['min'])


def afterimage(length=20):
    """The lilac afterimage of a leap / dash / blink (kit afterimage {len}); P2 only (PLAN §4.4)."""
    return [S.gate(P2, c) for c in S.fx('afterimage', pos=f'{S.AT_BODY} positioned ~ ~1.2 ~', len=int(length))]


def trail(pb, ticks, length=15):
    """F1 (HR-28, lead decision 11-05): the trail of a leap / spring / dive along her motion, in both phases (PLAN §4.3 A4 /
    A10, and the blink A6; the P2-only afterimage stays on A3 / A9, §4.4): the kit afterimage {len} at her body on each of `ticks` (the
    move's start, middle and end: the fading silhouettes trace the path; each with a short streak)."""
    for t in ticks:
        pb.at(t, S.fx('afterimage', pos=f'{S.AT_BODY} positioned ~ ~1.2 ~', len=int(length)))
        TRAILS.setdefault(pb.key, []).append(t)


def tail(pb, last_hit, end, moved=0):
    """F1 (HR-14, lead decision 11-05): the pattern ends PAT_END (8-12 t after its last hit); in the tail kept she turns to
    track the player on every tick and (F1 round 1, VF1R-01: "she walks / strafes facing and tracking the player") after
    api.TAIL_MOVE t of the clip's follow-through (and not before `moved`: A4 lands first) moves as the recovery does
    (ai/tail: walk / P2 glide in beyond 6 b, else a strafe, with its clip; ai/tail_step each later tick); the AI recovery
    keeps that move (the punish window)."""
    pb.track(last_hit + 1, end - 1, TRK['deg'])
    t = max(last_hit + api.TAIL_MOVE, moved)
    assert last_hit < t < end - 1, (pb.key, last_hit, t, end)
    pb.at(t, fn('ai/tail'))
    pb.rng(t + 1, end - 1, fn('ai/tail_step'))
    pb.motions.append((t + 1, end - 1, 'tail move'))
    TAILS[pb.key] = t
    pb.end(end)


def follow(lines):
    """F2 (HR-23): kit lines whose cards follow her body (fx/follow_on .. follow_off; @s = the body in a pattern tick)."""
    lines = [x for x in lines if x]
    on, off = api.K.fixed('follow_on'), api.K.fixed('follow_off')
    return [on] + lines + [off] if lines and on else lines


def at_anchor(anchor, lines):
    """Kit lines at a rig anchor (rig/anchor/<a> moves the one rlk_hr_anchor marker; the stand-in rig places it too)."""
    lines = [x for x in lines if x]
    if not lines:
        return []
    return [api.rig(f'anchor/{anchor}')] + placed(lines, f'at {S.ANCHOR_M} rotated as @s')


def lock_fn(pb, key):
    """p/<key>/lockp: the lock marker (rlk_hr_lock + the pattern tags) at the player's feet on the floor, pulled toward
    the axis until mv/ok passes (core/clamp: inside MOVE_R, feet and head free)."""
    pb.W.w(f'p/{key}/lockp', [
        f'# {key.upper()}: lock the player\'s spot (@s = the body). The marker rlk_hr_lock carries the pattern tags (its cancel',
        '# kills it); core/clamp pulls it toward the arena axis until mv/ok passes there.',
        f'kill @e[type=minecraft:marker,tag={S.LOCK_T}]',
        f'execute at {S.PLAYER} positioned ~ {CY} ~ run summon minecraft:marker ~ ~ ~ '
        f'{{Tags:{S.tags_nbt(api.TAGS["pat"], S.tag_p(key), S.LOCK_T)}}}',
        sset('#t4', 0),
        f'execute as {S.LOCK_M} at @s run {fn("core/clamp")}'])
    return fn(f'p/{key}/lockp')


def ground(pb):
    """A cancel of an airborne pattern puts her back on the floor (core/ground: the spot below when mv/ok, else C)."""
    pb.cancel_lines.append(f'execute as {S.BODY} at @s run {fn("core/ground")}')


def finish(pb, key):
    trail_of(pb, key)
    pb.write()
    TABLE[key] = pb.hits
    MOVES[key] = pb.motions
    CUES[key], FLASHES[key], PPW[key] = sorted(pb.cues), sorted(pb.flashes, key=lambda x: x[1]), pb.pp
    TRAILS[key] = sorted(set(TRAILS.get(key, [])))
    return pb


# ================================================================================================= the blade's trail (round W)
# Round W (lane WB; w_brief.md §2 WB): nothing shows where the blade is going to go (round V's drawn path, its head, the dash /
# dive target lines, the tall mark and kcut's / nb's standing lines are gone); the blade leaves a trail of where it has been
# (blade.py: the band on the blade, the pieces it sweeps, the ribbon behind her where her body carries it, the wave of a line
# struck beyond its reach on the hit tick). Every pattern's trail is generated from the clips it plays (blade.Shown) when it is
# written (finish -> trail_of); the builders only name the moves her body carries the blade on (rib) and the struck lines (wave).
DASH_SHORT = 2.0     # b: a dash-through stops this far before the locked spot (v_brief §3 VB 4: never within 1.2 b of the
#                      player: the F5 lens ended up inside her; the blade and the hazard still reach through the spot)
LAND_SHORT = 1.6     # b: a dive lands this far from the locked spot on her side (the blade comes down on the spot; round X: 1.4 -> the body rule's stop)
WAVE_Y = 1.0         # b over the floor: a struck line's wave (the blade's height in the dash)
CAM_BACK, CAM_R, CAM_STEP = 4.0, 1.3, 1.8    # b: the camera line behind the player's eyes; her body's clearance from it; the step out
BODY_STOP = api.BODY['stop']   # round X: no stop point of hers nearer the avatar's feet (core/cam_ok's body clause, core/guard)
# round X (x_brief ruling 1): a hazard centred on the locked spot (her dash's disc, a dive's disc, kcut's lines, nb's bands, the
# pillar, the gauntlet cuts) knocks the player back along the line from HER to them (the framework's #hzKBDir 2, mboss/kb_src),
# not away from the spot: a player who stepped in past the spot was knocked into her
KB_FROM_HER = 2
_RT = set()


def sw_runtime(W):
    if id(W) not in _RT and 'core/sw/rib'.startswith(W.prefixes):      # (S4's writer calls what S3's wrote)
        _RT.add(id(W))
        B.runtime(W, fn, sset)
        # round W (review t3 T3-06: her dash ended at the camera - hat and body over half the frame): the camera is not at the
        # player but CAM_BACK b behind their eyes along their view (the seat's vanilla F5 camera: client_facts.md §1,
        # view/ride_set d 3.5); a stop point must keep her body out of that line
        pts = [k * 0.5 for k in range(int(CAM_BACK * 2) + 1)]
        W.w('core/cam_ok', [
            f'# 1 when the executing floor point keeps her out of the player\'s camera line: her body (the point + 1 b) farther than',
            f'# {num(CAM_R)} b from the player\'s eyes and from every point 0.5 .. {num(CAM_BACK)} b behind them along their view.',
            f'# Round X (x_brief ruling 1): and off the player\'s BODY - the point at least {num(BODY_STOP)} b from the avatar\'s feet (0.05 b of',
            '# slack: a stop chosen at it passes). The eyes are the seat rider\'s, high over the avatar: the line alone passed with her on it.',
            '# The avatar may be in the air (라이징 브레이크, 5 b up) and comes down again, its camera with it: both are measured as if it',
            '# stood on the floor (the body on the floor plane; the point goes up by the avatar\'s height for the camera line).',
            f'summon minecraft:marker ~ ~1 ~ {{Tags:["rlk_hr_camp","rlk_room","rlk_mb_aux"]}}', sset('#sw_c', 0),
            f'execute at {S.PLAYER} positioned ~ {CY + 1} ~ if entity @e[type=minecraft:marker,tag=rlk_hr_camp,distance=..{num(BODY_STOP - 0.05)}] '
            f'run {sset("#sw_c", 1)}',
            f'execute store result entity @e[type=minecraft:marker,tag=rlk_hr_camp,limit=1] Pos[1] double 0.001 run data get entity {S.PLAYER} Pos[1] 1000',
            'execute as @e[type=minecraft:marker,tag=rlk_hr_camp,limit=1] at @s run tp @s ~ ~1 ~']
            # (round X: `anchored eyes` takes the EXECUTOR's eye height - vanilla EntityAnchorArgument.Anchor.apply reads the source
            # entity, not the `at` one: run as the player, else her own 1.74 b went on top of the seat rider's feet, ~4 b over the
            # avatar's feet and 1.6 b over the real camera line)
            + [f'execute as {S.PL} at @s anchored eyes positioned ^ ^ ^-{num(k)} if entity @e[type=minecraft:marker,tag=rlk_hr_camp,'
               f'distance=..{num(CAM_R)}] run {sset("#sw_c", 1)}' for k in pts]
            + ['kill @e[type=minecraft:marker,tag=rlk_hr_camp]', f'execute if score #sw_c {OBJ} matches 1 run return fail', 'return 1'])
        W.w('core/cam_clear', [
            '# After a move (@s = the body): standing in the player\'s camera line (the player moved since her stop was chosen) she',
            f'# steps {num(CAM_STEP)} b out of it in 2 t - to her right, her left or back - wherever mv/ok and core/cam_ok pass.',
            f'execute at @s positioned ~ {CY} ~ if function {api.NS}core/cam_ok run return 0']
            + [f'execute at @s positioned ~ {CY} ~ rotated as @s rotated ~{yaw} 0 positioned ^ ^ ^{num(CAM_STEP)} if function rlk:mboss/mv/ok '
               f'if function {api.NS}core/cam_ok run return run function rlk:mboss/mv/glide {{t:2}}' for yaw in (-90, 90, 180)])
        W.w('core/near', [
            '# {d,t} Glide (@s = the body, facing the lock marker) in t ticks to the point d blocks before the locked spot on her',
            '# side, on the floor (round V: she never lands on / dashes through the player\'s spot); round W: nor on the player\'s',
            '# camera (core/cam_ok); a point that fails: 1.5 b farther back, else the locked spot itself (core/clamp made it safe).',
            f'$execute at {S.LOCK_M} facing entity @s feet rotated ~ 0 positioned ^ ^ ^$(d) if function rlk:mboss/mv/ok if function '
            f'{api.NS}core/cam_ok run return run function rlk:mboss/mv/glide {{t:$(t)}}',
            f'$execute at {S.LOCK_M} facing entity @s feet rotated ~ 0 positioned ^ ^ ^$(d) positioned ^ ^ ^1.5 if function rlk:mboss/mv/ok '
            f'if function {api.NS}core/cam_ok run return run function rlk:mboss/mv/glide {{t:$(t)}}',
            f'$execute positioned as {S.LOCK_M} run function rlk:mboss/mv/glide {{t:$(t)}}'])


def near(d, t):
    return f'function {api.NS}core/near {{d:{num(d, 2)},t:{int(t)}}}'


def cam_clear(pb, t, cond=None):
    """The step out of the player's camera line after a move that ended at pattern tick t - 1 (core/cam_clear)."""
    sw_runtime(pb.W)
    pb.at(t, S.gate(cond, fn('core/cam_clear')) if cond else fn('core/cam_clear'))


def rib(pb, ta, tb, idx=0, seg=99, cond=None, col=None):
    """Her body carries the blade from pattern tick ta to tb (a glide / leap called at ta): the ribbon behind her (blade.ribbon),
    in the colour of api.HITS[key][idx], or in col (a name of blade.COL)."""
    pb.ribs = getattr(pb, 'ribs', []) + [dict(ta=ta, tb=tb, idx=idx, seg=seg, cond=cond, col=col)]


def wave(pb, h, where, idx=0, length=None, store=None, cond=None):
    """A struck line beyond her blade's reach (blade.wave), ON the hit tick h."""
    pb.waves = getattr(pb, 'waves', []) + [dict(h=h, where=where, idx=idx, length=length, store=store, cond=cond)]


def spec(pb, **kw):
    """One stretch of the pattern's trail (default: the whole pattern, its first clip, all its hits): segs [(tick, clip)], only
    (HITS indices), t_lo / t_hi (pattern ticks), cond (an execute condition), t0_of {clip: its tick 0}, hidden (blade.Shown)."""
    pb.specs = getattr(pb, 'specs', []) + [kw]


def trail_of(pb, key):
    """The trail of the pattern (blade.trail + its ribbons and waves) into pb (called by finish / _finish before write)."""
    if not api.HITS.get(key):
        return
    sw_runtime(pb.W)
    specs = getattr(pb, 'specs', None) or [{}]
    pb.shown, lit = None, []
    for i, sp in enumerate(specs):
        segs = sp.get('segs') or [(0, api.HITS[key][0][0])]
        t0_of = sp.get('t0_of') or {c: t for t, c in segs}
        hits = B.pattern_hits(key, t0_of, sp.get('only'))
        t_hi = sp.get('t_hi', B.end_of(hits))
        sh = B.Shown(segs, sp.get('hidden', ()), last=t_hi + 1)
        lo = sp.get('t_lo', 0)
        t0 = next((t for t in range(lo, t_hi + 1) if sh.known(t)), t_hi)
        col_at, hot_at = B.colours(hits)
        cond = sp.get('cond')
        sh.grow = sp.get('grow')                               # (from, to): the light creeps along her blade
        out = B.Out()
        B.trail(out, key, f'{key}{i}' if len(specs) > 1 else key, sh, t0, t_hi, col_at, hot_at, (lambda t, c=cond: c), B.fast_ticks(pb.motions),
                B.reaches(key, hits, sh), gone_at=B.taken(key, hits))
        for h in hits:                                         # the second rim inside a cut's light (blade.RIM2)
            d = B.RIM2.get((key, h[4]))
            if d:
                far = B.Reach(B.reaches(key, [h], sh).rows, less=d)
                B.trail(out, key, f'{key}i{h[4]}', sh, h[5] + h[1].a, h[5] + h[1].b, col_at, hot_at, (lambda t, c=cond: c), B.fast_ticks(pb.motions),
                        far, band=False, lift=B.RIM2_LIFT)
        out.into(pb)
        GL.hit_lights(pb.at, key, hits, cond)
        lit += hits
        if pb.shown is None or sp.get('ribs'):
            pb.shown = sh
    GL.body(pb, key, lit)
    for n, r in enumerate(getattr(pb, 'ribs', [])):
        out = B.Out()
        sh = r.get('shown') or pb.shown
        B.ribbon(out, key, f'{key}r{n}', sh, r['ta'], r['tb'], B.COL[r['col']] if r.get('col') else B.colour_of(key, r['idx'])[0], cond=r['cond'], seg=r['seg'])
        out.into(pb)
    for n, w_ in enumerate(getattr(pb, 'waves', [])):
        out = B.Out()
        B.wave(out, key, f'{key}w{n}', w_['h'], B.colour_of(key, w_['idx'])[0], w_['where'], length=w_['length'],
               store=w_['store'], cond=w_['cond'])
        out.into(pb)


# ================================================================================================= A1 회전 반월참


def build_a1(W):
    key = 'a1'
    pb = PB(key, W)
    hit, fan, end = E(key, 'hit'), E(key, 'fan'), api.PAT_END[key]
    # the pivot (0-3: the brim swings round, <= 60 deg / t toward a player beside / behind her), then the tracking until
    # the aim locks at hit - LOCK_LEAD (7 = the clip's lock event)
    pb.at(0, api.play(key), 'function rlk:mboss/mv/turn {max:60}')
    pb.track(1, 3, 60)
    pb.track(4, hit - S.LOCK, TRK['deg'])
    # V2 (HR-48, D4-02 / DF-01): the fan back at S2a's h 16 (toward the footage's ~ 1-body-height fan; S2d's x 0.78 made it
    # 13: 189 card px from the default F5 camera), centred at the body + 1.1 so its foot stays 0.3 b over the floor
    pb.at(fan, S.snd('a1_fan'))
    pb.hit(0, tell_from=0)
    pb.at(hit, S.snd('a1_hit'))
    pb.pp_window(hit)
    tail(pb, hit, end)
    return finish(pb, key)


# ================================================================================================= A2 역습 일섬
def build_a2(W):
    key = 'a2'
    pb = PB(key, W)
    hit, draw, glow, end = E(key, 'hit'), E(key, 'draw'), E(key, 'glow'), api.PAT_END[key]
    pb.at(0, FACE, api.play(key),
          at_anchor('blade_mid', S.fx_lines('glint', [part(S.DUST['lilac'], 0.1, 0.1, 0.1, 0, 6)], c=api.C_LILAC)))
    track_to(pb, 0, hit)
    pb.at(draw, S.snd('a2_draw'))
    # F1 (HR-22, lead decision 11-05): the lilac glow along the blade 6-11 (PLAN §4.3, the clip's 'glow' event; the blade look
    # is the module's, contract §3.2), off at the hit and in the cancel (A6 may cancel the windup while it glows)
    pb.at(glow, look('blade', 'lilac'))
    pb.cancel_lines.append(f'execute as {S.BODY} run {look("blade", "edge")}')
    pb.hit(0, tell_from=0)
    pb.at(hit, S.snd('a2_hit'), look('blade', 'edge'))
    pb.pp_window(hit)
    tail(pb, hit, end)
    return finish(pb, key)


# ================================================================================================= A3 오연 반월
def build_a3(W, key='a3'):
    """A3 오연 반월 (five crescents) and A3s 쌍월참 (the same opening cut after h2: the player cannot tell the two apart
    before tick 38): clip a3, the hits of api.HITS[key]."""
    pb = PB(key, W)
    hs = [h[1] for h in api.HITS[key]]
    end = api.PAT_END[key]
    reach, glide_v, glide_t = api.A3_GLIDE
    pb.at(0, FACE, api.play('a3'),
          at_anchor('blade_mid', S.fx_lines('glint', [part(S.DUST['lilac'], 0.1, 0.1, 0.1, 0, 6)], c=api.C_LILAC)))
    # from 4.5-8 b she glides in A3_GLIDE b / t during 0-14 (the AI picks them from mid only up to MID_MAX 8 b); nearer,
    # the same steps bring her to TRACK min before h1
    pb.advance(1, glide_t - 1, glide_v, TRK['min'])
    pb.at(1, *afterimage(int(glide_v * glide_t * 10)))
    prev = 0
    for i, ev_ in enumerate(hs):
        t = E('a3', ev_)
        if i == 0:
            track_to(pb, 0, t)
        else:
            track_to(pb, prev, t)
            if ev_ == 'h2':
                # the short lunge before h2 (1.5 b in 4 t), PLAN §4.3
                pb.advance(prev + 2, t - 5, TRK['step'], TRK['min'])
                pb.advance(t - 4, t - 1, 0.375, TRK['min'])
            else:
                step_in(pb, prev, t)
        pb.hit(i, tell_from=0 if i == 0 else prev)
        pb.at(t, S.snd(f'a3_{ev_}'))
        if i == 0:                                             # (a tick after the hit the blade is at the lower end of its way)
            pb.at(t + 1, *at_anchor('blade_tip', S.fx_lines('blade_fire')))
        prev = t
    if key == 'a3s':
        spec(pb, t_hi=37)                                      # the light stays on her blade as long as in A3
    pb.pp_window(prev)
    tail(pb, prev, end)
    return finish(pb, key)


def build_a3s(W):
    return build_a3(W, 'a3s')


# ================================================================================================= A4 월하 낙참 + A5 공중 원륜
def build_a4(W):
    key = 'a4'
    pb = PB(key, W)
    leap, apex, lock, flip, dive, hit = (E(key, k) for k in ('leap', 'apex', 'lock', 'flip', 'dive', 'hit'))
    slash, lock2, ring, hit2, land = (E(key, k) for k in ('slash', 'lock2', 'ring', 'hit2', 'land'))
    end = api.PAT_END[key]
    h = api.LEAP_H[key]
    pb.at(0, FACE, api.play(key))
    pb.track(1, leap - 1, TRK['deg'])
    # the leap: rises LEAP_H b in apex - leap ticks and travels <= A4_TRAVEL b toward the player (stopping 3 b short of
    # them (round V: in the F5 frame), probed on the floor through mv/ok), then hangs at the apex until the dive
    W.w(f'p/{key}/leap', [
        f'# A4 leap (@s = the body, tick {leap}): the floor point <= {num(api.A4_TRAVEL)} b toward the player (probe), then a',
        f'# straight rise of {num(h)} b to above it in {apex - leap} t.',
        'function rlk:mboss/mv/dist',
        f'scoreboard players operation #t {OBJ} = #mbDist mb',
        f'scoreboard players remove #t {OBJ} 30',
        f'scoreboard players operation #t {OBJ} /= #c5 {OBJ}',
        f'execute if score #t {OBJ} matches ..-1 run {sset("#t", 0)}',
        f'execute if score #t {OBJ} matches {int(api.A4_TRAVEL * 2) + 1}.. run {sset("#t", int(api.A4_TRAVEL * 2))}',
        f'execute at @s facing entity {S.PLAYER} feet rotated ~ 0 run {fn("core/dash/probe")}',
        f'execute positioned as {S.PROBE_M} positioned ~ {CY + h} ~ run function rlk:mboss/mv/glide {{t:{apex - leap}}}',
        f'kill @e[type=minecraft:marker,tag={S.PROBE_T}]'])
    pb.at(leap, S.kick(12), fn(f'p/{key}/leap'), S.snd('leap'))
    trail(pb, (leap, (leap + apex) // 2, apex))         # F1 (HR-28): both phases, along the rise
    pb.motions.append((leap, apex, 'leap'))
    # (the old magenta glint at the clip's `glint` 7 is gone: a glint is the parry cue now, at 13 and 27)
    pb.track(apex, lock - 1, TRK['deg'])
    pb.at(lock, lock_fn(pb, key), f'execute at @s facing entity {S.LOCK_M} feet run tp @s ~ ~ ~ ~ 0')
    pb.at(flip, S.snd('a4_flip'))
    # round V: the plunge's way drawn from her raised blade to the locked spot (the head lands with her), the flip's and the
    # cut's sweeps as the slash; she lands LAND_SHORT before the spot, the blade on it
    rib(pb, dive, hit, 0)
    pb.at(dive, near(LAND_SHORT, hit - dive))
    pb.motions.append((dive, hit, 'dive'))
    g = pb.group(hit - 1)
    # the star at her right side, as high over the ground as q's (she hangs 1 b higher here): over her raised blade it stood at the HP bar, and
    # the somersault's light went across it for two ticks
    sx, sy, sz = B.cue_beside(key, hit - api.CUE_LEAD, -1)
    pb.hit(0, tell_from=0, grp=g, pos=f'at {S.LOCK_M} rotated as @s positioned ~ {CY} ~', cue_pos=(sx, sy - 0.9, sz))
    pb.at(hit, S.fx('dive_impact', [part(S.DUST['lilac'], 1.0, 0.1, 1.0, 0, 30)], pos=f'at {S.LOCK_M} positioned ~ {CY + api.MARK_H} ~',
                    r=26), S.snd('a4_impact', pos=f'at {S.LOCK_M}'))
    cam_clear(pb, hit + 1)
    # A5: the straight slash line (cosmetic), the aim locks again (lock2), she spins ~1 b off the ground, the ring round her
    pb.track(hit + 1, lock2 - 1, TRK['deg'])
    pb.at(ring, f'execute at @s positioned ~ {CY + 1} ~ run function rlk:mboss/mv/glide {{t:2}}')
    pb.at(E(key, 'ring') + 2, S.snd('a5_spin'))
    pb.motions.append((ring, ring + 2, 'rise'))
    pb.hit(1, tell_from=hit)
    pb.at(hit2, f'execute at @s positioned ~ {CY} ~ run function rlk:mboss/mv/glide {{t:{land - hit2}}}')
    pb.motions.append((hit2, land, 'land'))
    pb.at(hit2, S.reeds('cut_5'))
    pb.at(land, S.kick(10))
    tail(pb, hit2, end, moved=land)
    ground(pb)
    return finish(pb, key)


# ================================================================================================= A6 후방 섬보
def build_a6(W):
    key = 'a6'
    pb = PB(key, W)
    A = api.A6_TRIGGER
    gone, appear, settle = E(key, 'gone'), E(key, 'appear'), E(key, 'settle')
    back = int(A['glide'] * 2)
    side_lo, side_hi = int(A['side'][0] * 2), int(A['side'][1] * 2)
    # the blink: 12 b straight back in 3 t (probed through mv/ok); blocked short of 8 b -> 8-10 b to a side (left, then
    # right), the longest probe wins. rlk_mb_inv 0-4 is the core's (core/run/a6).
    W.w(f'p/{key}/blink', [
        f'# A6 blink (@s = the body, tick 0): probe {num(A["glide"])} b straight back from the player, else {num(A["side"][0])}-'
        f'{num(A["side"][1])} b to the left / right; glide there in {A["glide_t"]} t.',
        sset('#t', back),
        f'execute at @s facing entity {S.PLAYER} feet rotated ~180 0 run {fn("core/dash/probe")}',
        f'scoreboard players operation #{key}_n {OBJ} = #t2 {OBJ}',
        f'execute if score #{key}_n {OBJ} matches {side_lo}.. run return run {fn(f"p/{key}/go")}',
        f'kill @e[type=minecraft:marker,tag={S.PROBE_T}]',
        sset('#t', side_hi),
        f'execute at @s facing entity {S.PLAYER} feet rotated ~90 0 run {fn("core/dash/probe")}',
        f'execute if score #t2 {OBJ} matches {side_lo}.. run return run {fn(f"p/{key}/go")}',
        f'kill @e[type=minecraft:marker,tag={S.PROBE_T}]',
        f'execute at @s facing entity {S.PLAYER} feet rotated ~-90 0 run {fn("core/dash/probe")}',
        f'execute if score #t2 {OBJ} matches {side_lo}.. run return run {fn(f"p/{key}/go")}',
        f'kill @e[type=minecraft:marker,tag={S.PROBE_T}]',
        sset('#t', back),
        f'execute at @s facing entity {S.PLAYER} feet rotated ~180 0 run {fn("core/dash/probe")}',
        fn(f'p/{key}/go')])
    W.w(f'p/{key}/go', [f'# A6: glide to the probe point in {A["glide_t"]} t (the probe never leaves mv/ok ground); petals where she leaves and along her way.',
                        *S.fx('dash_petals', pos=f'at @s positioned ~ {CY} ~ facing entity {S.PROBE_M} feet rotated ~ 0', len=int(A['glide'] * 10)),
                        *S.fx('cut_petals', pos=f'{S.AT_BODY} positioned ~ ~1.1 ~'), *S.kick(12),
                        f'execute positioned as {S.PROBE_M} run function rlk:mboss/mv/glide {{t:{A["glide_t"]}}}',
                        f'kill @e[type=minecraft:marker,tag={S.PROBE_T}]'])
    pb.at(0, FACE, api.play(key), fn(f'p/{key}/blink'),
          follow(S.fx('blink_bubble', [part('minecraft:end_rod', 0.4, 0.8, 0.4, 0.02, 12)])), S.snd('a6_blink'),
          S.fx('afterimage', pos=f'{S.AT_BODY} positioned ~ ~1.2 ~', len=int(A['glide'] * 10)))
    trail(pb, range(1, A['glide_t']), 1)               # both phases: her silhouettes on the way (their own streaks would be seen end-on, as a bar)
    pb.motions.append((0, A['glide_t'], 'blink'))
    pb.at(A['glide_t'], S.snd('a6_arrive'), *S.kick(10))
    pb.at(appear, FACE)
    pb.track(appear + 1, settle, TRK['deg'])
    pb.at(A['line_t'], S.line(A['line']))
    pb.end(A['next'])
    return finish(pb, key)


# ================================================================================================= the dash-through helper
DS_T = api.TAGS['a9s']                       # the dash start marker (one dash pattern runs at a time)
DS_M = f'@e[type=minecraft:marker,tag={DS_T},limit=1]'
DASH_STO = f'{api.STORAGE} core.dash'


def dash_through(pb, key, go, cut, row=0, grp=True):
    """The dash of A9 / HCUT / BLUE / KCUT (@s = the body, tick `go`): through the locked spot to api.DASH_BEYOND b beyond it,
    at most api.DASH_LEN b, probed in 0.5 b steps through mv/ok; she glides there in cut - go ticks. The start marker
    (rlk_hr_a9s, rotated along the dash) and the probed length (storage core.dash {len,w,tell,dmg}) feed the dash-line
    hazard of api.HITS[key][row], made at cut - 1 (strikes at cut; grp: it joins the volley group the caller opened with
    pb.group(cut - 1) - a line alone must not join a stale group). Returns the hazard lines' position prefix."""
    W = pb.W
    beyond, dmax = api.DASH_BEYOND[key], api.DASH_LEN[key]
    h = api.HITS[key][row]
    assert h[2] == 'dash_line', (key, row)
    w = h[3][0]
    nb, nmax = int(beyond * 2), int(dmax * 2)
    W.w(f'p/{key}/dash', [
        f'# {key.upper()} dash (@s = the body, tick {go}): through the locked spot to {num(beyond)} b beyond it, at most {num(dmax)} b, probed',
        f'# in 0.5 b steps (mv/ok; p/{key}/pstep); the start marker and the probed length feed the dash line at tick {cut - 1}.',
        f'kill @e[type=minecraft:marker,tag={DS_T}]',
        f'execute at @s positioned ~ {CY} ~ run summon minecraft:marker ~ ~ ~ {{Tags:{S.tags_nbt(api.TAGS["pat"], S.tag_p(key), DS_T)}}}',
        f'execute at @s facing entity {S.LOCK_M} feet run tp {DS_M} ~ ~ ~ ~ 0',
        sset('#t', nmax), sset('#t2', 0),
        f'kill @e[type=minecraft:marker,tag={S.PROBE_T}]',
        f'execute at @s positioned ~ {CY} ~ run summon minecraft:marker ~ ~ ~ {{Tags:{S.tags_nbt(api.TAGS["pat"], S.PROBE_T)}}}',
        f'execute at @s facing entity {S.LOCK_M} feet as {S.PROBE_M} run tp @s ~ ~ ~ ~ 0',
        f'execute as {S.PROBE_M} at @s run {fn(f"p/{key}/pstep")}',
        f'scoreboard players operation #{key}_n {OBJ} = #t2 {OBJ}',
        f'kill @e[type=minecraft:marker,tag={S.PROBE_T}]',
        f'data modify storage {DASH_STO} set value {{len:0,w:{int(round(w * 10))},tell:1,dmg:{api.DMG[h[4]]}}}',
        f'execute store result storage {DASH_STO}.len int 5 run scoreboard players get #{key}_n {OBJ}',
        # round V (v_brief §3 VB 4): her body stops DASH_SHORT before the locked spot (in front of the avatar, in the camera's
        # view), the hazard line keeps the probed length through the spot; nearer than that already: she cuts from where she is
        f'execute at @s positioned ~ {CY} ~ unless entity {S.LOCK_M[:-1]},distance=..{num(DASH_SHORT + 0.3, 2)}] at {S.LOCK_M} facing entity @s feet '
        f'rotated ~ 0 positioned ^ ^ ^{num(DASH_SHORT, 2)} if function rlk:mboss/mv/ok if function {api.NS}core/cam_ok run return run '
        f'function {api.NS}p/{key}/go {{t:{cut - go}}}',
        # round W (T3-06): a stop in the player's camera line: 1.5 b farther back along her way, else she cuts from where she is
        f'execute at @s positioned ~ {CY} ~ unless entity {S.LOCK_M[:-1]},distance=..{num(DASH_SHORT + 1.8, 2)}] at {S.LOCK_M} facing entity @s feet '
        f'rotated ~ 0 positioned ^ ^ ^{num(DASH_SHORT + 1.5, 2)} if function rlk:mboss/mv/ok if function {api.NS}core/cam_ok run '
        f'function {api.NS}p/{key}/go {{t:{cut - go}}}'])
    W.w(f'p/{key}/pstep', [
        f'# {key.upper()} probe step (@s = the probe, at / rotated as it): 0.5 b on while mv/ok passes, at most #t steps; once within',
        f'# 0.5 b of the locked spot the cap becomes {nb} more steps ({num(beyond)} b beyond it).',
        f'execute if score #t2 {OBJ} >= #t {OBJ} run return 0',
        f'execute if entity {S.LOCK_M[:-1]},distance=..0.5,tag=!rlk_hr_a9p] run {fn(f"p/{key}/past")}',
        'execute positioned ^ ^ ^0.5 unless function rlk:mboss/mv/ok run return 0',
        'tp @s ^ ^ ^0.5',
        f'scoreboard players add #t2 {OBJ} 1',
        f'execute at @s run {fn(f"p/{key}/pstep")}'])
    W.w(f'p/{key}/go', [f'# {{t}} {key.upper()}: the dash glide to here (p/{key}/dash chose the stop).', '$function rlk:mboss/mv/glide {t:$(t)}'])
    W.w(f'p/{key}/past', [f'# {key.upper()} probe at the locked spot (once): the cap = the steps so far + {nb}, at most {nmax}.',
                          f'scoreboard players operation #t {OBJ} = #t2 {OBJ}', f'scoreboard players add #t {OBJ} {nb}',
                          f'execute if score #t {OBJ} matches {nmax + 1}.. run {sset("#t", nmax)}',
                          f'tag {S.LOCK_M} add rlk_hr_a9p'])
    pb.at(go, fn(f'p/{key}/dash'))
    pb.motions.append((go, cut, 'dash'))
    ds = f'at {DS_M} rotated as {DS_M}'
    hl = S.hz_opts(h[5], grp=grp, noparry=1 if h[6] == 'N' else 0, strong=api.HIT_STR.get(key, {}).get(row, 0))
    hl += [f'execute {ds} positioned ~ {CY} ~ run function rlk:mboss/hz/line with storage {DASH_STO}', S.hz_tag(key)]
    pb.at(cut - 1, hl)
    pb.at(cut + 1, f'kill @e[type=minecraft:marker,tag={DS_T}]')
    return ds


def reach_clamp(key):
    """After the lock (@s = the body, facing the lock marker): a locked spot farther than the dash can carry her (DASH_LEN -
    DASH_BEYOND) is pulled in along her aim to that distance, so the cut never lands where she does not go."""
    r = num(api.DASH_LEN[key] - api.DASH_BEYOND[key], 2)
    return (f'execute at @s positioned ~ {CY} ~ unless entity {S.LOCK_M[:-1]},distance=..{r}] rotated as @s rotated ~ 0 '
            f'positioned ^ ^ ^{r} run tp {S.LOCK_M} ~ ~ ~')


def lock_dash(pb, key):
    """The lock step of a dash pattern: the marker at the player's spot, she faces it, the reach clamp."""
    return [lock_fn(pb, key), f'execute at @s facing entity {S.LOCK_M} feet run tp @s ~ ~ ~ ~ 0', reach_clamp(key)]


# ================================================================================================= A9 황광 원참
A9_FOV = ((8, 0.12), (11, 0.22), (14, 0.33), (40, 0))      # (pattern tick, how far the camera steps back)


SPOT_NEAR = 3.4               # b: so near the locked spot the player is in the middle of the burst: the whole picture answers


def screen(pb, name, t, ticks, far=None):
    """The post effect rlk:<name> (tools/post_fx/yellow.py) on the player's picture for so many ticks from tick t on, if the player stands near the locked spot;
    else rlk:<far>. It is taken off by the pattern and by its cancel."""
    where = f'entity {S.LOCK_M[:-1]},distance=..{SPOT_NEAR}]'
    pb.at(t, f'execute at {S.PLAYER} if {where} run posteffect add @a[tag=player,limit=1] rlk:{name}',
          *([f'execute at {S.PLAYER} unless {where} run posteffect add @a[tag=player,limit=1] rlk:{far}'] if far else []))
    off = 'execute as @a[tag=player,limit=1] run function rlk:view/post/yellow_off'
    pb.at(t + ticks, off)
    pb.cancel_lines.append(off)


def on_spot():
    """The locked spot, on the reeds, turned as she looks: where the light of a golden attack bursts (whether the player still stands there or not)."""
    return f'at {S.LOCK_M} rotated as @s rotated ~ 0 positioned ~ {num(CY + api.MARK_H, 2)} ~'


def build_a9(W):
    key = 'a9'
    pb = PB(key, W)
    ring, flash, go, cut = (E(key, k) for k in ('ring', 'flash', 'go', 'cut'))
    end = api.PAT_END[key]
    lock = min(E(key, 'lock'), cut - S.LOCK)
    pb.at(0, FACE, api.play(key))
    pb.track(1, lock - 1, TRK['deg'])
    pb.at(lock, lock_dash(pb, key))
    pb.at(flash, S.snd('a9_flash'))
    # the camera steps back while she draws herself in and is home when she stands again
    for t, v in A9_FOV:
        pb.fov(t, v)
    # one strike group: the dash line from the start point along the dash + the disc at the locked spot (one landing);
    # the flashes of the group are the row 0's: yellow 8, purple 16 (exactly 12 t before the cut)
    g = pb.group(cut - 1)
    ds = dash_through(pb, key, go, cut)
    pb.at(go, *S.dash(14, api.DASH_LEN[key]), *afterimage(int(api.DASH_LEN[key] * 10)))
    rib(pb, go, cut, 0)
    wave(pb, cut, f'{ds} positioned ~ {num(CY + 0.58, 2)} ~', 0, store=f'#{key}_n')      # (under the light on the ground: api.MARK_H)
    pb.note_hit(0, cut, tell_from=0, grp=g)
    pb.hit(1, tell_from=0, grp=g, pos=f'at {S.LOCK_M} rotated as @s positioned ~ {CY} ~', kbdir=KB_FROM_HER)
    pb.at(cut, S.snd('a9_cut'), S.fx('a9_burst', pos=on_spot()), S.reeds('cut_5', f'at {S.LOCK_M}'))
    pb.at(cut + 2, S.fx('a9_rings', pos=on_spot()))
    screen(pb, 'a9_burst', cut, end - cut, far='a9_far')
    cam_clear(pb, cut + 1)
    tail(pb, cut, end)
    return finish(pb, key)


# ================================================================================================= A10 황광 낙참
A10_FOV = ((2, 0.12), (5, 0.24), (8, 0.33), (22, 0.20), (25, 0.08), (28, 0))      # (as A9_FOV)
A10_STAR_AT = (0.1, -0.45, 0.3)      # b from the guard of her raised blade: at the hand that holds it, before her


def build_a10(W):
    key = 'a10'
    pb = PB(key, W)
    spring, apex, lock, dive, hit = (E(key, k) for k in ('spring', 'apex', 'lock', 'dive', 'hit'))
    end = api.PAT_END[key]
    h, drift = api.LEAP_H[key], api.A10_DRIFT
    rise_t = apex - spring
    pre = round(drift * rise_t, 2)
    pb.at(0, FACE, api.play(key))
    pb.track(1, spring - 1, TRK['deg'])
    # the spring: LEAP_H b straight up while drifting <= A10_DRIFT b / t toward the player (the rise is one glide to a
    # point up to drift x rise_t b toward them, never past 1.5 b of them), then per tick at the apex until the lock
    W.w(f'p/{key}/spring', [
        f'# A10 spring (@s = the body, tick {spring}): up {num(h)} b in {rise_t} t, drifting <= {num(pre)} b toward the player.',
        'function rlk:mboss/mv/dist',
        f'scoreboard players operation #t {OBJ} = #mbDist mb',
        f'scoreboard players remove #t {OBJ} 30',
        f'scoreboard players operation #t {OBJ} /= #c5 {OBJ}',
        f'execute if score #t {OBJ} matches ..-1 run {sset("#t", 0)}',
        f'execute if score #t {OBJ} matches {int(pre * 2) + 1}.. run {sset("#t", int(pre * 2))}',
        f'execute at @s facing entity {S.PLAYER} feet rotated ~ 0 run {fn("core/dash/probe")}',
        f'execute positioned as {S.PROBE_M} positioned ~ {CY + h} ~ run function rlk:mboss/mv/glide {{t:{rise_t}}}',
        f'kill @e[type=minecraft:marker,tag={S.PROBE_T}]'])
    W.w(f'p/{key}/drift', [
        f'# A10 apex drift (@s = the body, ticks {apex + 1}-{lock - 1}): {num(drift)} b toward the player while farther than 1.5 b',
        '# (horizontal; the floor point below must pass mv/ok).',
        f'execute {S.by_player(3.0, y=CY + h)} run return 0',
        f'execute at @s facing entity {S.PLAYER} feet rotated ~ 0 positioned ^ ^ ^{num(drift)} positioned ~ {CY} ~ if function '
        f'rlk:mboss/mv/ok at @s facing entity {S.PLAYER} feet rotated ~ 0 positioned ^ ^ ^{num(drift)} run tp @s ~ ~ ~'])
    pb.at(spring, S.kick(12), fn(f'p/{key}/spring'), S.snd('leap'))
    for t, v in A10_FOV:                               # the camera steps back while she is in the air: she and her blade stay in the picture
        pb.fov(t, v)
    trail(pb, (spring, (spring + apex) // 2, apex))     # F1 (HR-28): both phases, along the rise
    pb.motions.append((spring, apex, 'rise'))
    pb.rng(apex + 1, lock - 1, fn(f'p/{key}/drift'))
    pb.motions.append((apex + 1, lock - 1, 'drift'))
    pb.track(apex + 1, lock - 1, 20)
    pb.at(lock, lock_fn(pb, key), f'execute at @s facing entity {S.LOCK_M} feet run tp @s ~ ~ ~ ~ 0')
    rib(pb, spring, apex, 0, col='P')                  # up: a thin pink band behind her hand (down: the light of a10_fall)
    pb.at(dive, near(LAND_SHORT, hit - dive), S.snd('a10_dive'))
    # she hangs: a star at the hilt of the raised blade (the blade itself lies behind the HP bar in the player's picture); she falls: a silken band of light behind her
    tr = B.track(key)
    for i, t in enumerate(range(lock, dive)):
        pb.at(t, S.fx('a10_star', pos=f'{S.AT_BODY} positioned {B.car(B.add(tr["b"][t], A10_STAR_AT))}', n=i))
    for i in (1, 2):
        pb.at(dive + i, S.fx('a10_fall', pos=S.AT_BODY, n=i))
    trail(pb, (dive, dive + 1))
    pb.motions.append((dive, hit, 'dive'))
    # the yellow flash (in the air, on her chest: api.FLASH_AT) comes with the hit row
    pb.hit(0, tell_from=0, pos=f'at {S.LOCK_M} rotated as @s positioned ~ {CY} ~', kbdir=KB_FROM_HER)
    screen(pb, 'a10_burst', hit, 8)
    pb.at(hit, S.fx('a10_burst', pos=on_spot()), S.reeds('cut_2', f'at {S.LOCK_M}'), S.kick(20, f'at {S.LOCK_M}'), S.snd('a10_impact', pos=f'at {S.LOCK_M}'))
    cam_clear(pb, hit + 1)
    tail(pb, hit, end)
    ground(pb)
    return finish(pb, key)


# ================================================================================================= D4 원월 사연
def build_d4(W):
    """The ring round her, then a fan, a vertical line and a slash (video P-d; gaps 20 / 10 / 10)."""
    key = 'd4'
    pb = PB(key, W)
    hs = [E(key, f'h{i}') for i in (1, 2, 3, 4)]
    end = api.PAT_END[key]
    pb.at(0, FACE, api.play(key),
          at_anchor('chest', S.fx_lines('glint', [part(S.DUST['lilac'], 0.1, 0.1, 0.1, 0, 6)], c=api.C_LILAC)))
    prev = 0
    for i, t in enumerate(hs):
        track_to(pb, prev, t)
        if i:
            step_in(pb, prev, t)
        else:
            pb.advance(1, t - S.LOCK, TRK['step'], TRK['min'])
        pb.hit(i, tell_from=0 if i == 0 else prev)
        pb.at(t, S.snd(('g_ring', 'a3_h2', 'a3_h4', 'a3_h5')[i]))
        prev = t
    pb.pp_window(prev)
    tail(pb, prev, end)
    return finish(pb, key)


# ================================================================================================= TRI 돌진 삼월참
def build_tri(W):
    """A lunge along the locked aim (<= 6 b, the line hazard along it), then three wide crescents (video P-i)."""
    key = 'tri'
    pb = PB(key, W)
    lock0, go, h0 = E(key, 'lock0'), E(key, 'go'), E(key, 'h0')
    hs = [E(key, f'h{i}') for i in (1, 2, 3)]
    end = api.PAT_END[key]
    reach, glide_v, glide_t = api.TRI_GLIDE
    dmax = api.DASH_LEN[key]
    pb.at(0, FACE, api.play(key),
          at_anchor('blade_mid', S.fx_lines('glint', [part(S.DUST['lilac'], 0.1, 0.1, 0.1, 0, 6)], c=api.C_LILAC)))
    # beyond 6 b she glides in 0.3 b / t during 0-12 (toward the player until the aim locks at 7, then along the locked aim)
    pb.track(1, lock0 - 1, TRK['deg'])
    pb.advance(1, go - 1, glide_v, reach)
    W.w(f'p/{key}/lunge', [
        f'# TRI lunge (@s = the body, tick {go}): along the locked aim to {num(BODY_STOP)} b before the player (round X: the body rule\'s',
        f'# stop; core/guard holds it against the live avatar on the way), at most {num(dmax)} b (probe, mv/ok),',
        f'# in {h0 - go} t.',
        'function rlk:mboss/mv/dist',
        f'scoreboard players operation #t {OBJ} = #mbDist mb',
        f'scoreboard players remove #t {OBJ} {int(round(BODY_STOP * 10))}',
        f'scoreboard players operation #t {OBJ} /= #c5 {OBJ}',
        f'execute if score #t {OBJ} matches ..-1 run {sset("#t", 0)}',
        f'execute if score #t {OBJ} matches {int(dmax * 2) + 1}.. run {sset("#t", int(dmax * 2))}',
        f'execute at @s rotated as @s rotated ~ 0 run {fn("core/dash/probe")}',
        f'execute positioned as {S.PROBE_M} run function rlk:mboss/mv/glide {{t:{h0 - go}}}',
        f'kill @e[type=minecraft:marker,tag={S.PROBE_T}]'])
    # the line along the lunge: made at `go` from her spot before the move (tell 2), the cue at h0 - 7 = the lock
    pb.hit(0, tell_from=0, made=go)
    pb.at(go, *S.dash(12, dmax), fn(f'p/{key}/lunge'), S.snd('lunge'), S.fx('afterimage', pos=f'{S.AT_BODY} positioned ~ ~1.2 ~', len=int(dmax * 10)))
    pb.motions.append((go, h0, 'lunge'))
    rib(pb, go, h0, 0)
    pb.at(h0, S.snd('a2_hit'))
    cam_clear(pb, h0 + 1)
    prev = h0
    for i, t in enumerate(hs):
        track_to(pb, prev, t)
        step_in(pb, prev, t)
        pb.hit(i + 1, tell_from=prev)
        pb.at(t, S.snd(('a3_h1', 'a3_h3', 'a3_h5')[i]))
        pb.at(t + 1, S.fx('moon_cres', pos=S.AT_BODY, c=i + 1))      # it takes over from the blade's light (before she steps on: the hit's place)
        prev = t
    pb.pp_window(prev)
    tail(pb, prev, end)
    return finish(pb, key)


# ================================================================================================= RINGS 회전 월륜
def build_rings(W):
    """Four ring cuts round her (P2: five), 10 t apart; she steps toward the player before each. At a full gauge the AI
    forces it and ULT follows (#ultq: it then ends api.ULT_AFTER t after its last ring and the core starts ult)."""
    key = 'rings'
    pb = PB(key, W)
    P1c = f'if score #ph {OBJ} matches {api.PH["p1"]}'
    P2c = f'if score #ph {OBJ} matches {api.PH["p2"]}'
    ULT, NOULT = f'if score #ultq {OBJ} matches 1', f'unless score #ultq {OBJ} matches 1'
    pb.at(0, FACE, api.play(key),
          at_anchor('blade_mid', S.fx_lines('glint', [part(S.DUST['lilac'], 0.1, 0.1, 0.1, 0, 6)], c=api.C_LILAC)))
    # the ring is the blade's own sweep (blade.ride); on the hit the disc of light in its plane (moon.py)
    ring_fx = lambda c: S.snd('g_ring') + S.reeds('cut_5') + S.fx('moon_ring', pos=S.AT_BODY, c=c)  # noqa: E731
    # the last ring of a phase: its lines are gone before ULT begins, when that follows
    last_fx = lambda c, cnd: [S.gate(f'{cnd} {q}', x) for q, n in ((ULT, 'moon_last'), (NOULT, 'moon_ring')) for x in S.fx(n, pos=S.AT_BODY, c=c)]  # noqa: E731
    ts = [E(key, f'r{i}') for i in (1, 2, 3, 4, 5)]
    prev = 0
    for i, t in enumerate(ts):
        cond = P2c if i == 4 else None
        ln = f'function rlk:mboss/mv/turn {{max:{TRK["deg"]}}}'
        st = f'execute {S.by_player(TRK["min"], far=True)} run function rlk:mboss/mv/step {{d:{num(TRK["step"], 3)}}}'
        for a in range(prev + 1, t - S.LOCK + 1):
            pb.at(a, S.gate(cond, ln) if cond else ln, S.gate(cond, st) if cond else st)
        pb.motions.append((prev + 1, t - S.LOCK, 'step'))
        if i < 3:
            pb.hit(i, tell_from=0 if i == 0 else prev)
            pb.at(t, ring_fx(i + 1))
        elif i == 3:
            pb.hit(3, tell_from=prev)          # P1: the last ring (T2, kb 3)
            pb.hit(4, tell_from=prev)          # P2: a chain ring
            pb.at(t, S.snd('g_ring'), S.reeds('cut_5'), last_fx(4, P1c), [S.gate(P2c, x) for x in S.fx('moon_ring', pos=S.AT_BODY, c=4)])
        else:
            pb.hit(5, tell_from=prev)          # P2 only: the last ring
            pb.at(t, [S.gate(P2c, x) for x in S.snd('g_ring') + S.reeds('cut_5')], last_fx(5, P2c))
        prev = t
    e1, e2 = api.RINGS_END[1], api.RINGS_END[2]
    u1, u2 = ts[3] + api.ULT_AFTER, ts[4] + api.ULT_AFTER
    # the ends: P1 r4 + 10 (or + ULT_AFTER when ult follows), P2 r5 + 10 (or + ULT_AFTER)
    pb.pp_window(ts[3], cond=P1c)
    pb.pp_window(ts[4], cond=P2c)
    for fp, last, cnd, e, u in ((1, ts[3], P1c, e1, u1), (2, ts[4], P2c, e2, u2)):
        turn = f'function rlk:mboss/mv/turn {{max:{TRK["deg"]}}}'
        pb.rng(last + 1, e - 1, S.gate(cnd, turn))
        tm = last + api.RINGS_TAIL[fp]
        pb.at(tm, S.gate(f'{cnd} {NOULT}', fn('ai/tail')))
        pb.rng(tm + 1, e - 1, S.gate(f'{cnd} {NOULT}', fn('ai/tail_step')))
        pb.motions.append((tm + 1, e - 1, f'tail move (P{fp})'))
        pb.at(u, S.gate(f'{cnd} {ULT}', sset('#done', 1)))
        if fp == 1:
            pb.at(e, S.gate(cnd, sset('#done', 1)))
    TAILS[key] = ts[3] + api.RINGS_TAIL[1]
    # the trail: r1-r4 in both phases, r5 in P2 (in P1 the pattern ends 10 t after r4: core/pat_end takes what is left)
    r4 = B.pattern_hits(key, only=(0, 1, 2, 3))
    spec(pb, only=(0, 1, 2, 3))
    spec(pb, only=(5,), t_lo=B.end_of(r4) + 1, cond=P2c)
    pb.end(e2)
    return finish(pb, key)


# ================================================================================================= ULT 공간 참 (U)
ULT_POST = {'ult_a': 4, 'ult_b': 2}      # the screen of the two cuts (tools/post_fx/ult.py): ticks from the effect's start to its cut
ULT_SEE = '@a[tag=player,scores={dead=0}]'


def build_ult(W):
    """The space-cut ultimate (video U): yellow 0, purple 12, the first cut 24 (white, the web), purple 34, the second cut
    46 (white, the burst): two whole-arena hits, both unparriable (a perfect dodge avoids each); the gauge is spent at the
    second cut. Only after RINGS at a full gauge. She is hittable throughout.
    The picture breaks at the first cut (rlk:ult_a, it holds its cracks until the second one takes over) and its pieces fall at the
    second (rlk:ult_b). Without them (an old resource pack, a shader mod) the white cards at her body and the lines in the world tell the hits."""
    key = 'ult'
    pb = PB(key, W)
    cut1, web, cut2 = E(key, 'cut1'), E(key, 'web'), E(key, 'cut2')
    end = api.PAT_END[key]
    full = f'{S.AT_BODY} positioned ~ {CY} ~'
    pb.at(0, sset('#ultq', 0), api.play(key))
    pb.track(1, cut1 - S.LOCK, TRK['deg'])
    pb.hit(0, tell_from=0, pos=full)
    a, b = cut1 - ULT_POST['ult_a'], cut2 - ULT_POST['ult_b']
    off = 'function rlk:view/post/ult_off'
    pb.cancel_lines.append(off)
    pb.at(a, f'posteffect add {ULT_SEE} rlk:ult_a')
    pb.at(cut1, S.fx('ult_white', pos=f'{S.AT_BODY} positioned ~ ~1.2 ~'), S.snd('ult_cut1'))
    pb.fov(cut1, 0.165)
    pb.at(web, S.fx('ult_web', [part(S.DUST['white'], 6.0, 1.5, 6.0, 0, 80), part(S.DUST['lilac'], 6.0, 1.5, 6.0, 0, 60)],
                    pos=f'{S.AT_BODY} positioned ~ ~1.2 ~', t=cut2 - web + 2))
    pb.fov(b - 4, 0)
    pb.hit(1, tell_from=0, pos=full)
    pb.at(b, 'function rlk:view/post/ult_b')
    pb.at(cut2, sset(api.GAUGE_FP, 0), S.fx('ult_white', pos=f'{S.AT_BODY} positioned ~ ~1.2 ~'),
          S.fx('ult_burst', [part(S.DUST['white'], 8.0, 1.5, 8.0, 0.2, 100)], pos=f'{S.AT_BODY} positioned ~ ~1.2 ~'),
          S.snd('ult_cut2'))
    pb.fov(cut2, -0.12)
    pb.at(cut2 + 3, S.fx('ult_core', pos=f'{S.AT_BODY} positioned ~ ~1.1 ~'))
    pb.at(cut2 + 5, S.fx('ult_threads', pos=f'at {S.PLAYER} facing entity @s feet rotated ~ 0 positioned ~ {CY} ~'))
    pb.fov(cut2 + 8, 0)
    # the red edge of a landed hit (view/post/hit) is put on at the blow, over the glass: a tick later the glass goes back on top of it (the client
    # gets one list a tick, so the clock of the effect runs on)
    for t, n in ((cut1 + 1, 'ult_a'), (cut2 + 1, 'ult_b')):
        pb.at(t, f'posteffect remove {ULT_SEE} rlk:{n}', f'posteffect add {ULT_SEE} rlk:{n}')
    # the second cut strikes after this module tick: its own landed hit must not charge the spent gauge
    pb.at(cut2 + 1, sset(api.GAUGE_FP, 0))
    tail(pb, cut2, end)
    return finish(pb, key)


# ================================================================================================= HCUT 황광 섬월
HCUT_GONE = (10, 19)                 # the ticks on which only the ball of light is seen of her (glow.BODY_P1 / P2: the form `gone`)


def way(name, ds):
    """The light she leaves along a dash: the kit's <name> from the start marker on, as long as the line that strikes (storage core.dash)."""
    k = api.K.pw(name, DASH_STO)
    return [f'execute {ds} positioned ~ {num(CY + 0.75, 2)} ~ run {k}'] if k else []


def build_hcut(W):
    """The far yellow dash-cut (video P-h): yellow 2, at 8 she bursts into a ball of light and is not seen but for that until the lock 19 (she can be hit
    all the while: the ball flashes); the dash through the lock 24-26 (<= 16 b), the dash line + a flat disc at the lock (one group)."""
    key = 'hcut'
    pb = PB(key, W)
    sparkle, lock, go, cut = (E(key, k) for k in ('sparkle', 'lock', 'go', 'cut'))
    end = api.PAT_END[key]
    assert lock == cut - S.LOCK
    pb.at(0, FACE, api.play(key))
    pb.track(1, lock - 1, TRK['deg'])
    spec(pb, hidden=(HCUT_GONE,))
    ball = f'{S.AT_BODY} positioned ~ ~1.4 ~'
    pb.at(sparkle, S.fx('cut_ball', pos=ball))
    pb.at(HCUT_GONE[0] - 1, f'scoreboard players operation #hcut_hp {OBJ} = @s mhpC', api.rig('flash_off'))      # (the tell's line round a body that is not to be seen)
    pb.rng(*HCUT_GONE, f'execute if score @s mhpC < #hcut_hp {OBJ} run {fn(f"p/{key}/hurt")}')
    W.w(f'p/{key}/hurt', ['# HCUT: she was hit while she is a ball of light (@s = the body): the ball flashes.',
                          f'scoreboard players operation #hcut_hp {OBJ} = @s mhpC', *S.fx('cut_ballhit', pos=ball)])
    forms = api.LOOKS['form']
    W.w(f'p/{key}/pause', ['# HCUT paused (the player is dead or gone; @s = the body): the ball was a card of the kit and went with the others, so she herself is seen again.',
                           f'execute if score @s hrRigForm matches {forms.index("fade1")}..{forms.index("gone")} run {api.rig("look/form/normal")}'])
    W.w(f'p/{key}/resume', ['# HCUT goes on (@s = the body): paused while the ball burst, it bursts again, or nothing would be seen of her until the lock.',
                            *[f'execute if score #pt {OBJ} matches {sparkle}..{HCUT_GONE[0] - 1} run {x}' for x in S.fx('cut_ball', pos=ball)]])
    pb.at(lock, lock_dash(pb, key), GL.ground(4.6, 2), S.snd('g_appear'))
    pb.fov(sparkle, 0.08)
    pb.fov(sparkle + 4, 0.165)
    pb.fov(cut, 0)
    g = pb.group(cut - 1)
    ds = dash_through(pb, key, go, cut)
    rib(pb, go, cut, 0)
    pb.at(go, *S.dash(14, api.DASH_LEN[key]), S.snd('g_dash'), S.fx('afterimage', pos=f'{S.AT_BODY} positioned ~ ~1.2 ~', len=int(api.DASH_LEN[key] * 10)))
    pb.at(go + 1, way('cut_dash', ds), S.fx('cut_needle', pos=f'{S.AT_BODY} positioned ~ ~1.1 ~'))
    pb.note_hit(0, cut, tell_from=0, grp=g)
    pb.hit(1, tell_from=0, grp=g, pos=f'at {S.LOCK_M} rotated as @s positioned ~ {CY} ~', kbdir=KB_FROM_HER)
    pb.at(cut, S.fx('cut_disc', pos=f'at {S.LOCK_M} rotated as {S.PL} rotated ~ 0 positioned ~ {num(CY + 1.15, 2)} ~'), S.reeds('cut_5', f'at {S.LOCK_M}'))
    pb.at(cut, S.snd('a9_cut'))
    cam_clear(pb, cut + 1)
    tail(pb, cut, end)
    return finish(pb, key)


# ================================================================================================= BLUE 청광 돌파
def build_blue(W):
    """The blue lunge (video P-blue): a yellow ring that turns into a blue sphere round her (flash_blue, 4-19), the lock 15,
    the lunge through the lock 20-22 (<= 9 b): the dash line."""
    key = 'blue'
    pb = PB(key, W)
    lock, go, hit = (E(key, k) for k in ('lock', 'go', 'hit'))
    end = api.PAT_END[key]
    assert lock == hit - S.LOCK
    pb.at(0, FACE, api.play(key))
    pb.track(1, lock - 1, TRK['deg'])
    pb.at(lock, lock_dash(pb, key), api.rig('outline', **S.BLUE_LINE))
    ds = dash_through(pb, key, go, hit, grp=False)
    rib(pb, go, hit, 0)
    pb.at(hit, S.fx('blue_streak', pos=f'{S.AT_BODY} positioned ~ ~1.05 ~', n=3), way('blue_lance', ds))      # (the light on the ground first)
    pb.at(go, *S.dash(14, api.DASH_LEN[key]), S.snd('lunge'), S.fx('afterimage', pos=f'{S.AT_BODY} positioned ~ ~1.2 ~', len=int(api.DASH_LEN[key] * 10)))
    for i in (1, 2):                                   # the tongue of blue light her body draws after itself
        pb.at(go + i, S.fx('blue_streak', pos=f'{S.AT_BODY} positioned ~ ~1.05 ~', n=i))
    pb.note_hit(0, hit, tell_from=0)
    pb.at(hit, S.snd('a2_hit'))
    cam_clear(pb, hit + 1)
    tail(pb, hit, end)
    return finish(pb, key)


# ================================================================================================= KCUT 황광 난참
def build_kcut(W):
    """The big yellow dash-through (video P-k): a low crouch, the big yellow flash 3, the light creeps along her blade 9-20, a sparkle ahead of it,
    the lilac body glow 12-19, the lock 15, the dash through the lock 20-22 (<= 10 b): the dash line + three lines crossing the lock (one hit)."""
    key = 'kcut'
    pb = PB(key, W)
    sparkle, glow, lock, go, cut = (E(key, k) for k in ('sparkle', 'glow', 'lock', 'go', 'cut'))
    end = api.PAT_END[key]
    assert lock == cut - S.LOCK
    pb.flash_args['yellow'] = {'t': 110}           # the big yellow: the kit reads t >= 100 as the Ø 2.0 b tell for t - 100 t (HI)
    pb.at(0, FACE, api.play(key))
    pb.track(1, lock - 1, TRK['deg'])
    spec(pb, grow=(sparkle, go))
    for t, a in ((sparkle, 'hand_r'), (sparkle + 5, 'blade_mid'), (go - 1, 'blade_tip')):
        pb.at(t, at_anchor(a, S.fx_lines('glint', [part(S.DUST['white'], 0.08, 0.08, 0.08, 0, 6)], c=api.C_YELLOW)))
    pb.at(glow, look('blade', 'lilac'))
    pb.at(go, look('blade', 'edge'))
    pb.cancel_lines.append(f'execute as {S.BODY} run {look("blade", "edge")}')
    pb.at(lock, lock_dash(pb, key))
    g = pb.group(cut - 1)
    ds = dash_through(pb, key, go, cut)
    rib(pb, go, cut, 0)
    pb.at(go, *S.dash(14, api.DASH_LEN[key]), S.snd('kcut_go'), S.fx('afterimage', pos=f'{S.AT_BODY} positioned ~ ~1.2 ~', len=int(api.DASH_LEN[key] * 10)),
          S.fx('cut_gust', pos=f'{S.AT_BODY} positioned ~ {num(CY + 0.3, 2)} ~'))
    pb.at(go + 1, way('cut_dash_k', ds))
    pb.note_hit(0, cut, tell_from=0, grp=g)
    ln = api.HITS[key][1][3][0]
    for i, yaw in enumerate(api.KCUT_YAW):
        at = f'at {S.LOCK_M} rotated as {DS_M} rotated ~{yaw} 0 positioned ^ ^ ^-{num(ln / 2)} positioned ~ {CY} ~'
        pb.hit(i + 1, tell_from=0, grp=g, pos=at, kbdir=KB_FROM_HER)
    # round W: the crossing lines flash ON the cut (round V drew them from the lock on: a path ahead)
    pb.at(cut, S.fx('cut_beams', pos=f'at {S.LOCK_M} rotated as {DS_M} rotated ~ 0 positioned ~ {num(CY + WAVE_Y, 2)} ~'), S.reeds('cut_5', f'at {S.LOCK_M}'), S.reeds('cut_2', f'at {DS_M}'))
    pb.at(cut, S.snd('a9_cut'))
    pb.at(cut + 1, 'execute as @a[tag=player] unless score @s dead matches 1 run function rlk:view/post/cut')
    pb.cancel_lines.append('function rlk:view/post/cut_off')
    cam_clear(pb, cut + 1)
    tail(pb, cut, end)
    return finish(pb, key)


BUILD = {'a1': build_a1, 'a2': build_a2, 'a3': build_a3, 'a3s': build_a3s, 'a4': build_a4, 'a6': build_a6, 'a9': build_a9,
         'a10': build_a10, 'd4': build_d4, 'tri': build_tri, 'rings': build_rings, 'ult': build_ult, 'hcut': build_hcut,
         'blue': build_blue, 'kcut': build_kcut}
NOTES = {'a1': 'counter (beside / behind): the flat crescent', 'a2': 'counter (in front): the hook slash',
         'a3': 'five crescents, tracking', 'a3s': 'the same opening, two crescents',
         'a4': 'moon-leap dive + the aerial ring (A5)', 'a6': 'back-blink + line 12 (trigger only)',
         'a9': 'yellow + purple, magenta flash, iai dash + disc', 'a10': 'yellow in the air, the plunge',
         'd4': 'ring, fan, vertical, slash', 'tri': 'the lunge line + three wide crescents',
         'rings': 'four ring cuts (P2 five); at a full gauge ult follows', 'ult': 'the space cut: two whole-arena hits',
         'hcut': 'yellow, the far dash + the flat disc', 'blue': 'the blue sphere, the lunge line',
         'kcut': 'the big yellow, the dash-through + three crossing lines'}


def _mk(key):
    def build(W):
        BUILD[key](W)
    return build


PATTERNS = [api.Pattern(k, S.TID[k], ('a3',) if k == 'a3s' else (k,), _mk(k), notes=NOTES[k]) for k in api.P1]
assert [p.key for p in PATTERNS] == list(api.P1)
