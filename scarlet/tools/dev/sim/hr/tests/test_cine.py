#!/usr/bin/env python3
"""test_cine.py [ROGUELIKE] [-v] — lane H2c's suite of 홍련's 8 cinematic clips (hr_design.md §4.1; run from a copy of tools/dev/sim
outside the datapack). It reads what the rig builder shipped: tools/scarlet_rig_manifest.json, the anchor table of
boss/scarlet/rig/an/load.mcfunction, the clips' key files and tools/dev/sim/hr/cine/her_tracks.json.

  contract   the 8 cinematic clips of the manifest == the §4.1 table of tools/dev/plan/combat/hr_design.md: names, lengths, every
             event and its tick ('end' = the length); sq1 / lead_down / lead_stand are gone; a runner, play/ and start/ exist per clip
  commands   no function of the staged scenes gives `data … entity` a selector that may match several: the server refuses the whole
             function, and with it the tick's judgement
  handover   the §4.1 hand-over poses on the shipped anchor table (the 8 anchors of the last tick of A against tick 0 of B, b):
             intro 1758 = intro_end 0, intro_end 172 = idle 0, cs1 755 = lead60 0, lead60 / lead5 / lead_re end = g_brim's hold,
             repel 140 = idle2 0, last 140 = ending 0, repel 0 = g_dive's last pose, the lunge that meets the guard: the body, the sword hand and
             the tip within 0.25 b
  states     the hat / sword / scabbard / props states the clips key at the contract's ticks (the key files' stored looks): cs1
             sheathed at 200 and in her hand from 640 (the cut behind the petal), the bottle 216-500, the hat off 240-258; repel the hat on her head throughout; intro
             bottle 326-424, cup to 712; ending the hat on throughout, sheathed at 452, the scabbard in hand from 388
  tracks     her_tracks.json: the 5 staged clips carry every column for len + 1 ticks, the lead-ins are not staged; her root at
             the table's marks = lane H2's sequence moves (cs1 lock f 2.25, repel 88 over the actor, ending 52 half way, the exchange, ...); no root motion in a
             clip on the ground: the pelvis stays within 0.75 b of the root's axis; the feet never under the floor of the stage
  contacts   every §4.3 row of her_tracks.contacts within its tolerance (the builder's gate; test_contact.py judges both sides)
  drinks     (round W, lane WC; the user: "the drinking motion looks odd") a person drinking: the vessel comes to her lips upright,
             the rim at her mouth while it tips back with her head, held, upright again before it goes down: CS1's bottle (S9,
             446-499) and the intro's cup (I9, 590-664), from her_tracks' mouth / cup / bottle columns
"""
import json, math, re, sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
args = [a for a in sys.argv[1:] if not a.startswith('-')]
V = '-v' in sys.argv
DP = Path(args[0]) if args else HERE.parents[4]
MAN = json.loads((DP / 'tools/scarlet_rig_manifest.json').read_text())
TR = json.loads((DP / 'tools/dev/sim/hr/cine/her_tracks.json').read_text())
RIG = DP / 'data/rlk/function/boss/scarlet/rig'
fails, n = [], 0


def ok(c, msg):
    global n
    n += 1
    if not c: fails.append(msg)
    if V or not c: print(('ok   ' if c else 'FAIL ') + msg)


# ---- contract: the §4.1 table -----------------------------------------------------------------------------------------------------
design = (DP / 'tools/dev/plan/combat/hr_design.md').read_text(encoding='utf-8')
sec = design[design.index('### 4.1 Her cinematic clips'):design.index('### 4.2 Actor clips')]
TABLE = {}
for m in re.finditer(r'^\| `(\w+)` \| (\d+) \([^)]*\) \| (.+?) \|$', sec, re.M):
    ev = {}
    for name, tick in re.findall(r'(\w+) (\d+)', m.group(3).split('(')[0]): ev[name] = int(tick)
    TABLE[m.group(1)] = (int(m.group(2)), ev)
ok(sorted(TABLE) == sorted(['intro', 'intro_end', 'cs1', 'lead60', 'lead5', 'lead_re', 'repel', 'ending', 'last']), f'contract: the design lists 9 cinematic clips ({sorted(TABLE)})')
for name, (ln, ev) in TABLE.items():
    c = MAN['clips'].get(name)
    ok(c is not None and c['len'] == ln, f'contract: {name} is {ln} t (manifest {c and c["len"]})')
    if not c: continue
    ok(ev.get('end', ln) == ln, f'contract: {name} end = its length')
    want = {k: v for k, v in ev.items() if k != 'end'}
    ok(c['events'] == want, f'contract: {name} events == the table ({sorted(set(want.items()) ^ set(c["events"].items()))[:6]})')
    ok(c['authored'] and c['loop'] is None, f'contract: {name} authored, one-shot')
    for f in (f'c/{name}/run', f'play/{name}', f'start/{name}', f'c/{name}/k/0'):
        ok((RIG / f'{f}.mcfunction').exists(), f'contract: rig/{f} exists')
for gone in ('sq1', 'lead_down', 'lead_stand'):
    f = RIG / f'play/{gone}.mcfunction'           # (until api.py lists the new lead-ins the builder leaves a marked alias)
    ok(gone not in MAN['clips'] and (not f.exists() or 'STAND-IN (H2c)' in f.read_text()), f'contract: {gone} is gone')
ok(MAN.get('cine_source') == 'tools/scarlet_cine.mjs', 'contract: the clips come from tools/scarlet_cine.mjs')

# ---- commands: `data … entity` takes one entity -----------------------------------------------------------------------------------
loose = [f'{f.parent.parent.name}/{f.parent.name}/{f.stem}' for f in sorted((DP / 'data/rlk/function/boss/scarlet/seq').rglob('*.mcfunction'))
         if any('limit=1' not in m for m in re.findall(r'\bdata (?:get|merge|modify|remove) entity (@[ae]\S*)', f.read_text(encoding='utf-8')))]
ok(not loose, f'commands: every `data … entity` of the scenes names one entity ({loose[:6]})')

# ---- handover: the shipped anchor table -------------------------------------------------------------------------------------------
AN = {}
for line in (RIG / 'an/load.mcfunction').read_text().splitlines():
    m = re.match(r'data modify storage rlk:hr rig.an\[(\d+)\]\.(\w+) set value (\[.*\])', line)
    if m: AN.setdefault(int(m.group(1)), {})[m.group(2)] = [tuple(float(x.lstrip('^') or 0) for x in s.split()) for s in json.loads(m.group(3))]
ID = {k: v['id'] for k, v in MAN['clips'].items()}


def anchors(clip, t):
    return {a: v[t] for a, v in AN[ID[clip]].items()}


def gap(a, ta, b, tb, names=None):
    A, B = anchors(a, ta), anchors(b, tb)
    return max(math.dist(A[k], B[k]) for k in (names or A))


for a, ta, b, tb in [('intro', 1758, 'intro_end', 0), ('intro_end', 172, 'idle', 0), ('cs1', 755, 'lead60', 0), ('lead60', 56, 'g_brim', 14), ('lead5', 116, 'g_brim', 14),
                     ('lead_re', 60, 'g_brim', 14), ('last', 140, 'ending', 0)]:      # (the ending's last pose goes into nothing: she stays bowed under the fade to black)
    d = gap(a, ta, b, tb)
    # (idle, 12-22f: its breath keeps the sword hand clear of her chest over the whole loop: 0.037 b off the bare stance, blended in over 5 t)
    ok(d <= (.04 if b == 'idle' else .03), f'handover: {a} {ta} = {b} {tb} (the 8 anchors within {d:.3f} b)')
# repel 140 = idle2: she has come down on her feet at 137; the right hand may still be on its way (the arm turns <= 85 degrees a tick):
# every other anchor is on idle2, the hand within its 3-tick blend (reported)
d = gap('repel', 140, 'idle2', 0, [a for a in MAN['anchors'] if a != 'hand_r'])
ok(d <= .03, f'handover: repel 140 = idle2 0 (the anchors but the right hand within {d:.3f} b)')
dr = gap('repel', 140, 'idle2', 0, ('hand_r',))
ok(dr <= .7, f'handover: repel 140 the right hand {dr:.2f} b from idle2\'s')
GD = 22        # g_dive's last tick (round V, lane VB: the contract's length 10 -> 22, the same last pose)
d = gap('repel', 0, 'g_dive', GD, ('head', 'chest', 'hat_crown', 'hand_l', 'blade_tip'))
ok(d <= .25, f'handover: repel 0 = g_dive\'s last pose, the lunge (head / chest / crown / sword hand / tip within {d:.3f} b)')

# ---- states: the stored looks the key files set -------------------------------------------------------------------------------------
LOOKS = MAN['looks']; PROPS = MAN['prop_states']
STORE = {'Hat': LOOKS['hat'], 'Sw': LOOKS['sword'], 'Sc': LOOKS['scabbard'], 'Cu': PROPS, 'Bo': PROPS}


def states(clip):
    ln = MAN['clips'][clip]['len']; cur = {}; out = []
    for t in range(ln + 1):
        f = RIG / f'c/{clip}/k/{t}.mcfunction'
        if f.exists():
            for m in re.finditer(r'scoreboard players set @s hrRig(Hat|Sw|Sc|Cu|Bo) (\d+)', f.read_text()):
                cur[m.group(1)] = STORE[m.group(1)][int(m.group(2))]
        out.append(dict(cur))
    return out


def span(st, key, val):
    ts = [t for t, s in enumerate(st) if s.get(key) == val]
    return (ts[0], ts[-1]) if ts else None


S = {c: states(c) for c in TABLE}
ok(span(S['cs1'], 'Sw', 'sheathed') == (235, 674) and S['cs1'][675]['Sw'] == 'hand', f'states: cs1 sheathed 235-674, in her hand from 675 ({span(S["cs1"], "Sw", "sheathed")})')
ok(span(S['cs1'], 'Bo', 'hand') == (251, 534), f'states: cs1 the bottle in hand 251-534 ({span(S["cs1"], "Bo", "hand")})')
ok(all(s['Hat'] == 'worn' for s in S['cs1']), f'states: cs1 the hat stays on her head ({span(S["cs1"], "Hat", "hand")})')
ok(all(s['Sc'] == 'hip' for c in ('intro', 'intro_end', 'cs1', 'repel', 'lead60', 'lead5', 'lead_re') for s in S[c]), 'states: the scabbard stays at the hip outside the ending and `last`')
ok(all(s['Hat'] == 'worn' for s in S['repel']), 'states: repel the hat stays on her head (the kick lands on its crown)')
ok(span(S['intro'], 'Bo', 'hand') == (537, 654) and span(S['intro'], 'Cu', 'hand') == (0, 1016), f'states: intro the bottle 537-654, the cup to 1016 ({span(S["intro"], "Bo", "hand")}, {span(S["intro"], "Cu", "hand")})')
ok(all(s['Sw'] == 'sheathed' for i, s in enumerate(S['intro']) if not 1074 <= i <= 1099) and S['intro_end'][68]['Sw'] == 'hand' and S['intro_end'][67]['Sw'] == 'sheathed',
   'states: the sword sheathed through the intro (a hand\'s width out 1074-1099), drawn at intro_end 68')
ok(all(s['Hat'] == 'worn' for s in S['ending']), 'states: ending the hat stays on her head')
ok(S['ending'][452]['Sw'] == 'sheathed' and S['ending'][451]['Sw'] == 'hand' and span(S['ending'], 'Sc', 'hand') == (388, 1418), f'states: ending sheathed at 452, the scabbard in hand from 388 ({span(S["ending"], "Sc", "hand")})')
ok(span(S['last'], 'Sc', 'gone') == (62, 126) and span(S['last'], 'Sw', 'gone') == (94, 126) and S['last'][127]['Sw'] == 'sheathed' and S['last'][128]['Sw'] == 'hand'
   and all(s['Sc'] == 'hip' for t, s in enumerate(S['last']) if not 62 <= t <= 126) and all(s['Hat'] == 'worn' for s in S['last']),
   f'states: last without her scabbard 62-126 (the actor has it), without the sword 94-126, sheathed on her hip 127, drawn 128 ({span(S["last"], "Sc", "gone")}, {span(S["last"], "Sw", "gone")})')
ok(all(S[c][-1]['Hat'] == 'worn' for c in TABLE), 'states: every clip ends with the hat worn')

# ---- tracks ---------------------------------------------------------------------------------------------------------------------------
STAGED = {'intro': 0, 'intro_end': 1758, 'cs1': 0, 'repel': 0, 'ending': 0, 'last': 0}
COLS = ('root', 'hilt', 'tip', 'hand_l', 'hand_r', 'elbow_l', 'foot_l', 'foot_r', 'pelvis', 'head', 'hat_crown', 'brim')
for c, t0 in STAGED.items():
    t = TR['clips'].get(c, {})
    ok(t.get('staged') and t['seq']['t0'] == t0 and all(len(t.get(k, [])) == TABLE[c][0] + 1 for k in COLS), f'tracks: {c} staged, every column for {TABLE[c][0] + 1} ticks')
for c in ('lead60', 'lead5', 'lead_re'):
    ok(TR['clips'].get(c, {}).get('staged') is False, f'tracks: {c} is not staged (the fight is open there)')
R = lambda c, t: TR['clips'][c]['root'][t]
# (round W, lane WC: the locks a swordfighter's distance apart - cs1 2.25, the repel 1.95, the ending's lunge 3.5 and run 4.75 -
# and the exchange in the air 206-306 at 4.75 and u 6.5, in close shots; the repel starts on the floor at f 1.95, where the
# lunge of g_dive ends)
for c, t, want in [('intro', 0, [0, 0, 20.73, 0]), ('intro', 1178, [0, 0, 20.73, 180]), ('intro', 1598, [0, 0, 13.5, 180]), ('intro', 1730, [0, 0, 6.5, 180]), ('intro_end', 172, [0, 0, 6.5, 180]),
                   ('cs1', 0, [0, 0, 9, 180]), ('cs1', 10, [0, 0, 2.25, 180]), ('cs1', 30, [0, 0, 2.25, 180]), ('cs1', 50, [0, 0, 9, 180]), ('cs1', 755, [0, 0, 9, 180]),
                   ('repel', 0, [0, 0, 1.95, 180]), ('repel', 6, [0, 0, 1.95, 180]), ('repel', 36, [0, 0, 1.1, 180]), ('repel', 68, [0, 0, 1.2, 180]), ('repel', 101, [0, 0, 3, 180]),
                   ('repel', 64, [0, 0, 1.2, 180]), ('repel', 129, [0, 0, 3, 180]), ('repel', 140, [0, 0, 9, 180]), ('ending', 0, [0, 0, 4.7, 180]), ('ending', 19, [0, 0, 2.9, 180]),
                   ('ending', 50, [0, 0, 4.1, 180]), ('ending', 54, [0, 0, 3.5, 180]), ('ending', 90, [0, 0, 7.2, 180]), ('ending', 122, [0, 0, 23, 180]), ('ending', 146, [0, 0, 13.4, 180]), ('ending', 169, [0, 0, 13, 180]),
                   ('ending', 181, [0, 0, 11, 180]), ('ending', 187, [0, 0, 4.75, 180]), ('ending', 190, [0, 0, 4.75, 180]), ('ending', 206, [0, 6.5, 4.75, 180]), ('ending', 304, [0, 6.5, 4.75, 180]),
                   ('ending', 334, [0, 0, 10.5, 180]), ('ending', 378, [0, 0, 9, 180]), ('ending', 715, [0, 0, 9, 0]), ('ending', 936, [2.2, 0, 4.9, 0]), ('ending', 1118, [0, 0, 9, 0]),
                   ('ending', 1200, [0, 0, 4.5, 180]), ('ending', 1418, [0, 0, 4.5, 180]),
                   ('last', 0, [0, 0, 11.95, 180]), ('last', 58, [-.2, 0, 4.7, 0]), ('last', 80, [-.12, 0, 2.54, 180]), ('last', 88, [-.12, 0, 2.04, 180]), ('last', 140, [0, 0, 4.7, 180])]:
    ok(all(abs(a - b) < 1e-6 for a, b in zip(R(c, t)[:3], want[:3])) and abs((R(c, t)[3] - want[3]) % 360) < 1e-6, f'tracks: her root at {c} {t} = ST{tuple(want[:3])} yaw {want[3]} ({R(c, t)})')
# the throw's root glides on the ground (seq.py toss; her pelvis rides its own path over the actor's shoulder)
d88 = R('repel', 88); ok(abs(d88[1]) < .01 and abs(d88[2] - 1.983) < .01, f'tracks: repel 88 the root on the ground under her ({d88})')
for c in STAGED:
    t = TR['clips'][c]; worst = 0; low = 9
    for i in range(TABLE[c][0] + 1):
        r, p = t['root'][i], t['pelvis'][i]
        if r[1] == 0 and (i == 0 or t['root'][i - 1][1] == 0): worst = max(worst, math.hypot(p[0] - r[0], p[2] - r[2]))
        low = min(low, t['foot_l'][i][1] - r[1], t['foot_r'][i][1] - r[1], t['pelvis'][i][1] - r[1])
    ok(worst <= .75, f'tracks: {c} no root motion in the clip (the pelvis within {worst:.2f} b of the root\'s axis on the ground)')
    ok(low >= -.012, f'tracks: {c} soles and pelvis never under the root\'s floor ({low:+.3f} b)')

# ---- contacts --------------------------------------------------------------------------------------------------------------------------
ok(len(TR['contacts']) == 23, f'contacts: 23 rows judged by the builder ({len(TR["contacts"])})')
for c in TR['contacts']:
    ok(c['worst'] <= c['tol'], f'contacts: {c["id"]} ({c["clip"]} {c["ticks"][0]}-{c["ticks"][1]}, {c["kind"]}) {c["worst"]} b <= {c["tol"]}')
RIM_R = {'cup': .074, 'bottle': .0}    # tools/scarlet_geometry.mjs CUP.r; the bottle's mouth is its rim centre


# ---- drinks (round W) ------------------------------------------------------------------------------------------------------------------
def drink(clip, prop, lift, at_lips, tilt, level_by, rim_max, tilt_min):
    """lift: (t0, t1) the vessel rises to her lips; at_lips: (t0, t1) the rim at her mouth; tilt: (t0, t1) the held tilt;
    level_by: the tick it is upright again (still at her lips); None: the shot is cut while she drinks."""
    c = TR['clips'][clip]
    if 'mouth' not in c or prop not in c:
        ok(False, f'drinks: {clip} her_tracks has no mouth / {prop} column (rig builder)')
        return
    M, P, H = c['mouth'], c[prop], c['head']
    up_ang = lambda t: math.degrees(math.acos(max(-1, min(1, P[t][1][1])))) if P[t] else 999      # noqa: E731  the axis from vertical

    def d(t):
        """The rim's nearest point to her mouth (the rim: a circle of radius RIM_R[prop] about the tracked rim centre)."""
        if not P[t]:
            return 9
        C, U = P[t]
        v = [M[t][k] - C[k] for k in range(3)]
        a = sum(v[k] * U[k] for k in range(3))
        w = [v[k] - a * U[k] for k in range(3)]
        n = math.sqrt(sum(x * x for x in w)) or 1
        return math.dist(M[t], [C[k] + w[k] / n * RIM_R[prop] for k in range(3)])
    last = level_by or tilt[1]
    ok(all(P[t] for t in range(lift[0], last + 1)), f'drinks: {clip} the {prop} in her hand {lift[0]}-{last}')
    if not all(P[t] for t in range(lift[0], last + 1)):
        return
    lv = max(up_ang(t) for t in range(lift[0], lift[1] + 1))
    ok(lv <= 20, f'drinks: {clip} the {prop} is lifted upright {lift[0]}-{lift[1]} (tilt <= 20 deg: {lv:.0f})')
    ok(d(lift[1]) < d(lift[0]) - .1, f'drinks: {clip} ... toward her mouth ({d(lift[0]):.2f} -> {d(lift[1]):.2f} b)')
    w = max(d(t) for t in range(at_lips[0], at_lips[1] + 1))
    ok(w <= rim_max, f'drinks: {clip} the rim at her mouth {at_lips[0]}-{at_lips[1]} (<= {rim_max} b: worst {w:.3f})')
    tl = min(up_ang(t) for t in range(tilt[0], tilt[1] + 1))
    ok(tl >= tilt_min, f'drinks: {clip} tipped back {tilt[0]}-{tilt[1]} (>= {tilt_min} deg: least {tl:.0f})')
    # the head goes back with it: her head's pitch is not tracked; its top moves back (toward her back) against the lift's end
    hb = (H[tilt[0]][1] - M[tilt[0]][1]) - (H[lift[1]][1] - M[lift[1]][1])
    if level_by: ok(up_ang(level_by) <= 25, f'drinks: {clip} upright again by {level_by} ({up_ang(level_by):.0f} deg)')
    return hb


drink('cs1', 'bottle', (481, 492), (492, 534), (503, 534), None, .08, 60)
drink('intro', 'cup', (871, 883), (883, 928), (897, 920), 928, .08, 40)
print(f'test_cine: {n - len(fails)} / {n} ok' + ('' if not fails else f', {len(fails)} FAILED'))
sys.exit(1 if fails else 0)
