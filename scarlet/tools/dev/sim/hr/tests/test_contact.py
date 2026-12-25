#!/usr/bin/env python3
"""test_contact.py [ROGUELIKE] [--actor MANIFEST] [-v] — the cutscene contacts of hr_design.md §4.3, both sides.

Her side comes from tools/dev/sim/hr/cine/her_tracks.json (the rig builder writes it: per cinematic clip tick her sword's grip
and tip, her hands, the left elbow, the soles, the pelvis, the head, the crown top and the brim in the stage frame, on the root
track her clips are choreographed to: tools/scarlet_cine.mjs ROOTS). The actor's side comes from lane H3's
tools/player_motion/cine/manifest.json (per tick shift / hilt / tip / hand_r / hand_l / pommel / foot_r / foot_l / head / shoulder_r);
without it (the lane not merged yet) only her side is judged and the mutual rows are skipped.

  table    the rows this test judges == the §4.3 table of tools/dev/plan/combat/hr_design.md (ids, clips, ticks, points)
  her      at every tick of a row her part is on the stage point: blade rows = the grip-to-tip line within 0.08 b; KW her left
           grip, KH her crown top, KS her left forearm (elbow -> grip), KT her pelvis pivot, KK her pelvis / torso / thigh boxes
           (from the builder's own row in her_tracks.contacts), KG the rim of her hat brim; the others within 0.12 b
  actor    (with --actor) the same rows for the actor's parts as its manifest's `contact` block names them
  meet     (with --actor) the two sides meet each other, not only the point: blade rows = the two blade lines pass within
           0.12 b of each other at the row's ticks and neither blade enters the other's head box (0.25 b half, reported:
           fails below -0.05 b); KW / KH / KK the two parts within 0.20 b
  mutual   (with --actor; fix lane HF-B, HB-01) the grab / hold / throw beats on both bodies (hr_design §4.3 "Mutual rows",
           written out here): KW.grip, KH.hilt, KS.hook, KT.grip_r 78-96 / KT.grip_l 86-91 (the actor's hands on her sword
           forearm), KT.over (her pelvis 0-0.6 b over the actor's right shoulder, <= 0.5 b off it, at her highest tick of
           84-92), KK.kick; and through the throw (79-96) the actor's head >= 0.30 b off her torso (pelvis -> head: no head
           through her body); the builders' own mutual tables are these rows
  approach (with --actor; round Y, y_brief "YC" 2) every approach of the two figures to a blade contact (api.CINE_APPROACH: CS1's
           lunge, the ending's lunge and its burst E4) is a coil of >= 4 t, a burst of <= 8 t closing >= 2 b at a peak of
           >= 0.8 b/t, a hard stop and a freeze of both hilts on the two ticks after the contact; no other run of ticks closes
           the two by 1.5 b or more (the declared walks and the contact rows excepted)
  gap      (with --actor; round W, w_brief §4.5: "it's a sword fight but it feels like they are talking with their bodies") in
           every blade lock / clash span the two torsos keep a swordfighter's distance: her torso's axis (pelvis -> 0.8 of the
           way to her head) and the actor's (waist -> chest, its manifest) >= GAP_MIN b apart on every tick; the scripted
           grab / strike / hook / throw / kick rows (KW KH KS KT KK) are the exceptions
"""
import json, math, re, sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
args = [a for a in sys.argv[1:] if not a.startswith('-')]
V = '-v' in sys.argv
ACT = None
if '--actor' in sys.argv:
    ACT = Path(sys.argv[sys.argv.index('--actor') + 1]); args = [a for a in args if a != str(ACT)]
DP = Path(args[0]) if args else HERE.parents[4]
TR = json.loads((DP / 'tools/dev/sim/hr/cine/her_tracks.json').read_text())
if ACT is None and (DP / 'tools/player_motion/cine/manifest.json').exists():
    ACT = DP / 'tools/player_motion/cine/manifest.json'
AM = json.loads(ACT.read_text()) if ACT else None
fails, n = [], 0


def ok(c, msg):
    global n
    n += 1
    if not c: fails.append(msg)
    if V or not c: print(('ok   ' if c else 'FAIL ') + msg)


def seg(P, A, B):
    ab = [b - a for a, b in zip(A, B)]; L = sum(x * x for x in ab) or 1e-9
    u = max(0, min(1, sum((p - a) * x for p, a, x in zip(P, A, ab)) / L))
    return math.dist(P, [a + x * u for a, x in zip(A, ab)])


def segseg(p1, q1, p2, q2, m=60):
    best = 9
    for i in range(m + 1):
        P = [a + (b - a) * i / m for a, b in zip(p1, q1)]
        best = min(best, seg(P, p2, q2))
    return best


def segbox(A, B, c, h=.25, m=40):
    best = 9
    for i in range(m + 1):
        q = [abs(a + (b - a) * i / m - cc) - h for a, b, cc in zip(A, B, c)]
        best = min(best, math.hypot(*[max(x, 0) for x in q]) + min(max(q), 0))
    return best


# ---- the table of the design ---------------------------------------------------------------------------------------------------
design = (DP / 'tools/dev/plan/combat/hr_design.md').read_text(encoding='utf-8')
sec = design[design.index('### 4.3 Contacts'):design.index('`test_contact.py` (HI')]
ROWS = []
for m in re.finditer(r'^\| (K\w+) \| `(\w+)` ([\d\- /]+) \| (.+?) \|', sec, re.M):
    kid, clip, ticks, pts = m.group(1), m.group(2), m.group(3).strip(), m.group(4)
    P = [tuple(float(x) for x in re.split(r',\s*', g)) for g in re.findall(r'ST\(([^)]*)\)', pts)]
    spans = [tuple(int(x) for x in t.strip().split('-')) for t in ticks.split('/')]
    for i, sp in enumerate(spans):
        ROWS.append((kid if len(spans) == 1 else f'{kid}.{("over", "land")[i]}', clip, sp[0], sp[-1], P[i if len(P) > 1 else 0]))
KIND = {'K1': 'blade', 'KR': 'blade', 'KW': 'hand_l', 'KH': 'hat_crown', 'KS': 'forearm_l', 'KT.over': 'pelvis', 'KT.land': 'pelvis', 'KK': 'hat_crown',
        **{k: 'blade' for k in ('KE2', 'KL2', 'KL3', 'KL4', 'KL5', 'KE5', 'KA1', 'KA5', 'KA2', 'KA3', 'KA4', 'KF1')},
        'KF2': 'hand_l', 'KF3': 'hand_l', 'KF4': 'hand_r'}
ok(len(ROWS) == 23 and {r[0] for r in ROWS} == set(KIND), f'table: the 23 rows of hr_design §4.3 ({len(ROWS)} parsed)')
built = {c['id']: c for c in TR.get('contacts', [])}
ok(set(built) == set(KIND), f'table: her_tracks.json judges the same rows ({sorted(set(KIND) ^ set(built))})')
for kid, clip, t0, t1, P in ROWS:
    b = built.get(kid)
    ok(b and b['clip'] == clip and b['ticks'] == [t0, t1] and all(abs(x - y) < 1e-9 for x, y in zip(b['point'], P)), f'table: {kid} = {clip} {t0}-{t1} ST{P} (builder {b and (b["clip"], b["ticks"], b["point"])})')

# ---- her side ------------------------------------------------------------------------------------------------------------------
BR = TR['brim_r']
for kid, clip, t0, t1, P in ROWS:
    c, kind, tol = TR['clips'][clip], KIND[kid], (.08 if KIND[kid] == 'blade' else .12)
    worst, at = 0, t0
    for t in range(t0, t1 + 1):
        if kind == 'blade': d = seg(P, c['hilt'][t], c['tip'][t]) if c['hilt'][t] else 9
        elif kind == 'forearm_l': d = seg(P, c['elbow_l'][t], c['hand_l'][t])
        elif kind == 'brim':
            ctr, nn = c['brim'][t]; v = [p - q for p, q in zip(P, ctr)]; h = sum(a * b for a, b in zip(v, nn))
            d = math.hypot(h, math.dist(v, [h * x for x in nn]) - BR)
        elif kind == 'body': d = built[kid]['worst']          # (the boxes are the builder's: its own measure)
        else: d = math.dist(P, c[kind][t])
        if d > worst: worst, at = d, t
    ok(worst <= tol, f'her: {kid} ({clip} {t0}-{t1}, {kind}) worst {worst:.3f} b at t{at} (tol {tol})')
    ok(abs(worst - built[kid]['worst']) < .004, f'her: {kid} the builder gate measured the same ({built[kid]["worst"]})')

# ---- the actor's side and the meeting ---------------------------------------------------------------------------------------------
if AM is None:
    print('skipped: the actor rows and the meeting (no tools/player_motion/cine/manifest.json; --actor <manifest>)')
else:
    AC = AM['contact']
    ACLIP = {'cs1': 'cs1', 'repel': 'repel', 'ending': 'ending', 'last': 'last'}
    for kid, clip, t0, t1, P in ROWS:
        a = AM['clips'][ACLIP[clip]]['tick']; h = TR['clips'][clip]; kind = KIND[kid]
        base = kid.split('.')[0]
        if base in AC and AC[base]['what'] in ('blade', 'hand_l', 'hilt', 'tip', 'foot_r'):
            what, tol, worst, at = AC[base]['what'], AC[base]['tol'], 0, t0
            for t in range(t0, t1 + 1):
                d = seg(P, a['hilt'][t], a['tip'][t]) if what == 'blade' else min(math.dist(P, a[w][t]) for w in ((what, 'pommel') if what == 'hilt' else (what,)))
                if d > worst: worst, at = d, t
            ok(worst <= tol, f'actor: {kid} ({what}) worst {worst:.3f} b at t{at} (tol {tol})')
        # the meeting
        if kind == 'blade':
            w1 = w2 = 0; hb = ab = 9
            for t in range(t0, t1 + 1):
                w1 = max(w1, segseg(h['hilt'][t], h['tip'][t], a['hilt'][t], a['tip'][t]))
                hb = min(hb, segbox(h['hilt'][t], h['tip'][t], a['head'][t])); ab = min(ab, segbox(a['hilt'][t], a['tip'][t], h['head'][t]))
            ok(w1 <= .12, f'meet: {kid} the two blades pass within {w1:.3f} b of each other (<= 0.12)')
            ok(hb >= -.05, f'meet: {kid} her blade stays out of the actor\'s head box ({hb:+.3f} b)')
            ok(ab >= -.05, f'meet: {kid} the actor\'s blade stays out of her head box ({ab:+.3f} b)')
        elif kid == 'KW':
            w = max(math.dist(h['hand_l'][t], a['hand_l'][t]) for t in range(t0, t1 + 1)); ok(w <= .2, f'meet: KW her left grip and the actor\'s left hand within {w:.3f} b')
        elif kid == 'KH':
            w = min(math.dist(h['hat_crown'][t0], a[x][t0]) for x in ('pommel', 'hilt')); ok(w <= .2, f'meet: KH the actor\'s pommel / hilt {w:.3f} b from her crown top')
        elif kid == 'KK':
            w = math.dist(h['hat_crown'][t0], a['foot_r'][t0]); ok(w <= .2, f'meet: KK the actor\'s right foot {w:.3f} b from the crown of her hat')
# ---- the mutual rows (HF-B, HB-01): both figures' points ------------------------------------------------------------------------
MUTUAL = [('KW.grip', 36, 48, 'hand_l', ('hand_l',), .2), ('KH.hilt', 49, 49, 'hat_crown', ('pommel', 'hilt'), .2),
          ('KS.hook', 70, 78, ('elbow_l', 'hand_l'), ('shoulder_r',), .3), ('KT.grip_r', 78, 96, ('elbow_l', 'hand_l'), ('hand_r',), .15),
          ('KT.grip_l', 86, 91, ('elbow_l', 'hand_l'), ('hand_l',), .15), ('KK.kick', 129, 129, 'hat_crown', ('foot_r',), .2)]
if AM is not None:
    h, a = TR['clips']['repel'], AM['clips']['repel']['tick']
    for mid, t0, t1, her, act, tol in MUTUAL:
        worst, at = 0, t0
        for t in range(t0, t1 + 1):
            d = min((seg(a[k][t], h[her[0]][t], h[her[1]][t]) if isinstance(her, tuple) else math.dist(a[k][t], h[her][t])) for k in act)
            if d > worst: worst, at = d, t
        ok(worst <= tol, f'mutual: {mid} (repel {t0}-{t1}) her {her} to the actor\'s {"/".join(act)} worst {worst:.3f} b at t{at} (<= {tol})')
    top = max(range(84, 93), key=lambda t: h['pelvis'][t][1])
    P, Sh = h['pelvis'][top], a['shoulder_r'][top]
    du, dxz = P[1] - Sh[1], math.hypot(P[0] - Sh[0], P[2] - Sh[2])
    ok(0 <= du <= .6 and dxz <= .5, f'mutual: KT.over her pelvis at its highest (t{top}) {du:.3f} b over the actor\'s right shoulder (0-0.6), {dxz:.3f} b off it (<= 0.5)')
    hd = min(seg(a['head'][t], h['pelvis'][t], h['head'][t]) for t in range(79, 97))
    ok(hd >= .30, f'mutual: the throw 79-96: the actor\'s head stays {hd:.3f} b off her torso axis (>= 0.30: no head through her body)')
# ---- sheath (`last`): her sword goes into the scabbard the actor holds out, and his one cut goes through her -----------------------------
if AM and 'last' in TR['clips']:
    h, a = TR['clips']['last'], AM['clips']['last']
    rod = {int(k): v for k, v in a['props']['scabbard'].items()}
    off = max(seg(rod[t]['m'], h['hilt'][t], h['tip'][t]) for t in range(80, 94))
    ok(off <= .03, f'sheath: 80-93 her blade runs through the scabbard\'s mouth within {off:.3f} b (<= 0.03)')
    dirs = [sum(p * (q - r) for p, q, r in zip(rod[t]['d'], h['tip'][t], h['hilt'][t])) / math.dist(h['tip'][t], h['hilt'][t]) for t in range(80, 94)]
    ok(min(dirs) >= .999, f'sheath: 80-93 it lies along the scabbard (cosine >= {min(dirs):.4f})')
    dist = [math.dist(h['hilt'][t], rod[t]['m']) for t in range(80, 94)]
    ok(dist[0] > .5 and all(y <= x + 1e-3 for x, y in zip(dist, dist[1:])) and dist[8] < .2 and max(dist[8:]) - min(dist[8:]) < .02,
       f'sheath: her guard comes up to the mouth and stays there from 88 ({dist[0]:.2f} b at 80, {dist[8]:.2f} b at 88)')
    # the shot looks along r: the cut is judged in the picture (u, f); r is the depth, which the picture does not show
    flat = lambda p: [0, p[1], p[2]]
    cut = segseg(flat(a['tick']['hilt'][97]), flat(a['tick']['tip'][97]), flat(h['pelvis'][97]), flat(h['head'][97]))
    deep = segseg(a['tick']['hilt'][97], a['tick']['tip'][97], h['pelvis'][97], h['head'][97])
    ok(cut <= .02 and deep <= .35, f'sheath: at 97 the actor\'s blade crosses her (pelvis to head) in the side picture ({cut:.3f} b off, <= 0.02), {deep:.3f} b beside her in depth (<= 0.35)')
# ---- gap (round W; round X: every tick of every two-figure clip) ------------------------------------------------------------------
# Round W checked the torsos only on the eight lock / clash spans (GAP_SPANS); the repel's R2-R6 went 0.04-0.7 b torso to torso
# unchecked (x_brief cause 3). Round X (ruling 3): on every tick where both figures are on the stage, her torso axis (pelvis -> 0.8
# of the way to her head) and the actor's (waist -> chest) >= CINE_GAP['min'] b apart, except the declared contact rows of
# tools/mboss_scarlet/api.py CINE_GAP (the grab, the hilt strike, the pass-by, the hook, the throw, the kick): there >= the row's
# floor (>= CINE_GAP['contact']: no body through the other even in contact).
sys.path.insert(0, str(DP / 'tools'))
from mboss_scarlet import api as HA  # noqa: E402
GAP = HA.CINE_GAP
GAP_MIN = GAP['min']
PAIRS = [('intro', 'cs0', 0), ('intro_end', 'cs0', 1758), ('cs1', 'cs1', 0), ('repel', 'repel', 0), ('last', 'last', 0), ('ending', 'ending', 0)]


def _segd(a0, a1, b0, b1, n=12):
    best = 9.0
    ab = [b1[k] - b0[k] for k in range(3)]
    for i in range(n + 1):
        u = i / n
        p = [a0[k] + (a1[k] - a0[k]) * u for k in range(3)]
        w = max(0.0, min(1.0, sum((p[k] - b0[k]) * ab[k] for k in range(3)) / max(1e-9, sum(v * v for v in ab))))
        best = min(best, math.dist(p, [b0[k] + ab[k] * w for k in range(3)]))
    return best


def _row(seq, t):
    return next((r for r in GAP['rows'] if r[0] == seq and r[1] <= t <= r[2]), None)


if AM:
    ok(all(r[3] >= GAP['contact'] for r in GAP['rows']), f'gap: every declared contact row\'s floor >= {GAP["contact"]} b ({[r[3] for r in GAP["rows"]]})')
    for hc, ac, off in PAIRS:
        Hc, Ac = TR['clips'].get(hc), AM['clips'].get(ac, {}).get('tick')
        if Hc is None or Ac is None or 'waist' not in Ac:
            ok(False, f'gap: {hc} / {ac}: her track or the actor\'s waist / chest columns missing')
            continue
        seq = hc if hc != 'intro_end' else 'intro'
        n_t = min(len(Hc['pelvis']), len(Ac['waist']) - off)
        free, rows, ticks = (9.0, None), {}, 0
        for t in range(n_t):
            hp, hh = Hc['pelvis'][t], Hc['head'][t]
            if hp is None or hh is None:
                continue
            ta = t + off
            d = _segd(hp, [hp[k] + (hh[k] - hp[k]) * 0.8 for k in range(3)], Ac['waist'][ta], Ac['chest'][ta])
            ticks += 1
            r = _row(seq, ta)
            if r is None:
                if d < free[0]:
                    free = (d, ta)
            else:
                rows[r] = min(rows.get(r, (9.0, None)), (d, ta))
        ok(free[0] >= GAP_MIN, f'gap: {hc} ({ticks} ticks) outside the declared contact rows the torsos >= {GAP_MIN} b apart '
           f'(nearest {free[0]:.3f} b at t{free[1]})')
        for r, (d, ta) in sorted(rows.items(), key=lambda x: x[0][1]):
            ok(d >= r[3], f'gap: {hc} contact row {r[1]}-{r[2]} ({r[4]}): the torsos >= {r[3]} b apart (nearest {d:.3f} b at t{ta})')


# ---- approach (round Y, lane YC: y_brief "YC" 2) --------------------------------------------------------------------------------------
# The user: "where the two close in on each other to cross blades the approach is too slow; no tension; give it speed". Every
# approach to a blade contact (api.CINE_APPROACH) is a coil, a burst and a hard stop with a freeze on the impact; no other run
# of ticks closes the two figures by 1.5 b or more, except the declared slow beats (api.CINE_WALKS) and the contact rows.
APR, RULE = HA.CINE_APPROACH, HA.CINE_APPROACH_RULE


def _gapf(Hc, Ac, t, off=0):
    p, w = Hc['pelvis'][t], Ac['waist'][t + off]
    return math.hypot(p[0] - w[0], p[2] - w[2])


if AM:
    for seq, what, c0, b0, b1, kt in APR:
        Hc, Ac = TR['clips'][seq], AM['clips'][seq]['tick']
        g = lambda t: _gapf(Hc, Ac, t)                                   # noqa: E731
        tag = f'approach: {seq} {c0}-{kt} ({what.split(" (")[0]})'
        hold = max(abs(g(t) - g(c0)) for t in range(c0, b0))
        sink = max(Hc['pelvis'][c0][1] - min(Hc['pelvis'][t][1] for t in range(c0, b0 + 1)), Ac['waist'][c0][1] - min(Ac['waist'][t][1] for t in range(c0, b0 + 1)))
        wind = max(sum(math.dist(X['hilt'][t], X['hilt'][t - 1]) for t in range(c0 + 1, b0 + 1) if X['hilt'][t] and X['hilt'][t - 1]) for X in (Hc, Ac))
        ok(b0 - c0 >= RULE['coil'] and hold <= RULE['hold'] and (sink >= RULE['sink'] or wind >= RULE['wind']),
           f'{tag}: the coil {c0}-{b0} = {b0 - c0} t (>= {RULE["coil"]}), the gap held within {hold:.2f} b (<= {RULE["hold"]}), '
           f'a wind-up (a figure sinks {sink:.2f} b >= {RULE["sink"]} or carries its hilt {wind:.2f} b >= {RULE["wind"]})')
        closed = g(b0) - g(b1)
        peak = max(g(t - 1) - g(t) for t in range(b0 + 1, b1 + 1))
        hv = max(math.dist(Hc['root'][t][:3], Hc['root'][t - 1][:3]) for t in range(b0 + 1, b1 + 1))
        av = max(math.dist(Ac['shift'][t], Ac['shift'][t - 1]) for t in range(b0 + 1, b1 + 1))
        ok(b1 - b0 <= RULE['burst'] and closed >= RULE['closed'] and peak >= RULE['peak'],
           f'{tag}: the burst {b0}-{b1} = {b1 - b0} t (<= {RULE["burst"]}) closes {closed:.2f} b (>= {RULE["closed"]}) at a peak of {peak:.2f} b/t '
           f'(>= {RULE["peak"]}); her root {hv:.2f} b/t, the actor\'s {av:.2f} b/t')
        st = max(math.dist(Hc['root'][t][:3], Hc['root'][t - 1][:3]) for t in (b1 + 1, b1 + 2))
        sa = max(math.dist(Ac['shift'][t], Ac['shift'][t - 1]) for t in (b1 + 1, b1 + 2))
        ok(st <= RULE['stop'] and sa <= RULE['stop'], f'{tag}: the hard stop: after tick {b1} her root moves {st:.3f} b/t, the actor\'s {sa:.3f} b/t (<= {RULE["stop"]})')
        fz = max(max(math.dist(X[k][t], X[k][t - 1]) for t in (kt + 1, kt + 2)) for X, k in ((Hc, 'hilt'), (Ac, 'hilt'), (Hc, 'pelvis')))
        fa = max(math.dist(Ac['waist'][t], Ac['waist'][t - 1]) for t in (kt + 1, kt + 2))
        # (the actor's body gives under her blade in CS1's lock: its waist may sink; the blades and her body are still)
        ok(fz <= RULE['freeze'] and fa <= 0.06, f'{tag}: the freeze on the contact: on {kt + 1}-{kt + 2} both hilts and her body move {fz:.3f} b/t '
           f'(<= {RULE["freeze"]}), the actor\'s waist {fa:.3f} b/t (<= 0.06)')
    # no undeclared approach: every run of consecutive ticks in which the gap falls
    declared = [(q, b0 - 1, kt) for q, _w, _c, b0, _b1, kt in APR] + [(q, a, b) for q, a, b, _w in HA.CINE_WALKS + HA.CINE_CUTS] + [(r[0], r[1] - 8, r[2]) for r in GAP['rows']]
    slow = []
    for hc, ac, off in PAIRS:
        Hc, Ac = TR['clips'][hc], AM['clips'][ac]['tick']
        seq = hc if hc != 'intro_end' else 'intro'
        n_t = min(len(Hc['pelvis']), len(Ac['waist']) - off)
        cut = set(Hc.get('cuts', []))                                    # (at her clip's cut ticks the two are set to new places: no approach)
        t = 1
        while t < n_t:
            if t not in cut and _gapf(Hc, Ac, t, off) < _gapf(Hc, Ac, t - 1, off) - 0.02:
                t0 = t - 1
                while t < n_t and t not in cut and _gapf(Hc, Ac, t, off) < _gapf(Hc, Ac, t - 1, off) - 0.005:
                    t += 1
                closed = _gapf(Hc, Ac, t0, off) - _gapf(Hc, Ac, t - 1, off)
                a, b = t0 + off, t - 1 + off
                if closed >= 1.5 and not any(q == seq and x <= a and b <= y + 2 for q, x, y in declared):
                    slow.append((seq, a, b, round(closed, 2)))
            else:
                t += 1
    ok(not slow, f'approach: no run of ticks closes the two figures by 1.5 b or more outside the {len(APR)} declared approaches, the {len(HA.CINE_WALKS)} '
       f'declared slow beats, the {len(HA.CINE_CUTS)} cuts to a new mark and the contact rows ({slow})')


print(f'test_contact: {n - len(fails)} / {n} ok' + ('' if not fails else f', {len(fails)} FAILED'))
sys.exit(1 if fails else 0)
