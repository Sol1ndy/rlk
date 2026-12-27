// The armour falls (2 -> 3). One thing breaks, there is a silence, the next one breaks: 0 the last drum bursts and throws the armour back as in p2_burst, but no ring turns any more; 16 the shaft of the glaive gives way under the blade it still holds up, 26 the blade is in the water;
// 36, 44 the rope tears at its right and at its left knot: the knot falls into the water, a loose end is left hanging from the ring, and each time everything drops at once and swings; 52 her feet are on the water. 58 .. 78 the great hands rise from the floor and close round her. 84 .. 114 nothing moves. 108 the line; 114 what lies above it goes down along it as one mass, the lower halves fall open.
// The frame is the world: the water is at 0. (The four drums before have let the armour down by .4; here that is part of the clip.) The rows of keys are written .4 higher, as in all the other clips: `after` lowers everything.
import {add, sub, mul, unit, len, cross, dot, qa, qm, qr, qAim, D, clamp, lerp, lerp3, smooth} from '../raiden_kit.mjs';
import {SK, P2, bend} from '../raiden_rig.mjs';
import {flesh, qslerp, qc, rotvec, tilt, arc, way, angles, rooted, giant, herArm, armRest, swingRopes, ropeRoot, PIVOT, RA, ROPE, HANG} from '../raiden2_pose.mjs';
import {SHUT, SAG, CUT, KNOTS} from '../raiden_p2_out.mjs';
const DOWN = .4, o = {lead: 0}, stop = {stop: true}, w = p => [p[0], p[1] + DOWN, p[2]], NONE = [.0005, .0005, .0005];
// a smooth curve through [tick, [numbers]] without overshoot
export const curve = L => { const n = L.length, T = L.map(k => k[0]), V = L.map(k => k[1]), d = V[0].map((_, c) => T.slice(1).map((t, i) => (V[i + 1][c] - V[i][c]) / (t - T[i]))), m = V[0].map((_, c) => T.map((_, i) => { if (!i || i === n - 1) return 0; const a = d[c][i - 1], b = d[c][i], p = T[i] - T[i - 1], q = T[i + 1] - T[i]; return a * b <= 0 ? 0 : 3 * (p + q) / ((2 * q + p) / a + (q + 2 * p) / b); }));
  return t => { let i = 0; while (i < n - 2 && T[i + 1] <= t) i++; const h = T[i + 1] - T[i], u = clamp((t - T[i]) / h), a = u * u * (3 - 2 * u); return V[0].map((_, c) => V[i][c] * (1 - a) + V[i + 1][c] * a + h * u * (1 - u) * ((1 - u) * m[c][i] - u * m[c][i + 1])); }; };

export default ({swing, led, GH0, KEEP}) => {
  const THROWN = {t0: 0, tp: 1.66, rise: .8}, [e, dir] = swing('dir', [[3, -12], [-44, 10], [-98, 33]], 1, {...THROWN, H: 2.16, end: 4.2}), [f, at] = swing('at', [[-.88, 2.20, 1.66], [-1.75, 3.0, 1.85], [-2.9, 3.6, 1.0]], 1, {...THROWN, H: 2.2, end: 4}), fling = [];
  for (let t = .5; t < 4.25; t += .5) fling.push([t, {g_dir: dir(Math.min(t, e)), g_at: at(Math.min(t, f))}, o]);
  const h = (n, t, at, dir, roll, x) => [t, {['gh_' + n]: {at: w(at), dir, roll}}, x], a = (t, root, off) => [t, {root, off}, o];
  // a limp thin arm, frame of the armour: the way of its upper arm, the way of its forearm. They keep their order from front to back (1 and 3 before 2), so that none goes through another one or through the ring
  const limp = (i, t, W, U = [[.68, -.25, .68], [.79, -.53, .30], [.35, -.67, .66]][i - 1]) => { const A = RA[i - 1], E = add(A.R, mul(unit(U), P2.raU)), p = add(E, mul(unit(W), len(A.grip))); return [t, {['ra' + i]: {at: p, el: sub(E, lerp3(A.R, p, .5))}}]; };
  // the armour by the place of the middle of its ring (over the water), and a thin arm that lies on the water by the places of its hand and its elbow, while the armour hangs so
  const hung = (root, at) => ({root, off: sub(w(at), add(PIVOT, qr(rooted([0, 0, 0, ...root]).q, sub(P2.halo, PIVOT))))}), ring = (t, root, at) => [t, hung(root, at), o];
  const lie = (i, root, at, hand, elbow, stick) => { const h = hung(root, at), H = rooted([...h.off, ...root]), back = v => qr(qc(H.q), v); return {['ra' + i]: {at: w(hand), el: back(sub(w(elbow), lerp3(H.p(RA[i - 1].R), w(hand), .5))), ...(stick ? {stick: angles(back(way(...stick)))} : {}), in: 'clip'}}; };
  const HANGS = [[47.4, [2, 12, 13], [.10, 1.77, -.40]], [49.8, [1, 10, 7], [.04, 1.86, -.42]], [56, [.5, 12, 17], [.16, 1.67, -.55]], [64, SAG, SHUT.halo.t]];
  //           hand, elbow at each of these four ticks                                                                                                                  the way of the stick
  const LIES = [[1, [[1.87, .10, .44], [1.73, 1.61, .42]], [[2.19, .10, .42], [1.54, 1.46, .24]], [[2.70, .10, .47], [1.47, .97, .26]], [[2.88, .11, .46], [1.42, .51, .19]], [15, -4]],
    [2, [[2.13, .10, -.15], [2.02, 1.61, -.15]], [[2.50, .10, -.25], [1.85, 1.00, -.20]], [[2.95, .10, -.30], [1.85, .75, -.40]], [[3.12, .12, -.33], [1.61, .12, -.61]], [30, -4]],
    [3, [[1.84, .10, .76], [1.26, 1.18, .87]], [[2.07, .10, .84], [.95, .53, .54]], [[2.20, .10, .93], [1.08, .27, .41]], [[2.28, .10, 1.00], [1.16, .15, .46]], [60, -4]]];
  const LAST = {...hung(SAG, SHUT.halo.t), g_at: w([-3.30, .37, -.40]), g_dir: [-66, 14], g_s: 5.4, g_go: 0, g_sode: [0, -30], 'move.g_sode': [-.50, .18, 0], nod: [0, 0, 0], look: 0, ...Object.assign({}, ...LIES.map(([i, ...L]) => lie(i, SAG, SHUT.halo.t, ...L[3], L[4]))),
    gh_l: {at: w(SHUT.gh_l.t), dir: qr(SHUT.gh_l.q, [0, 0, 1]), roll: 0}, gh_r: {at: w(SHUT.gh_r.t), dir: qr(SHUT.gh_r.q, [0, 0, 1]), roll: 0}};
  // meant: the great hands reach into each other because they are folded over her head (the check measures with a box as long as the open hand); at `cut` a hand changes its model while it stands still, and that is the point: joined, the halves are the uncut hand
  // cuts, at_once: the body of the third phase, the halves, the blade are there from one tick to the next, in the place of what was there: blended, they would be seen to grow
  const ok = [/^the great hands in each other/, /^gh_[lr] changes its shape while it is slow \S+ at 108$/];
  return {p2_out: {from: ['p2_drum5', 'h8'], start: {drum_is: 's4', drums_is: 'n4'}, to: LAST, lead: {root: 0, off: 0, g_at: 0}, early: [[0, 1.5], [5, 1], [12, -1.5], ['len', -1.5]], parts: ['g_blade', 'knot_r', 'knot_l', 'gh_l2', 'gh_r2', 'halo2'], cuts: ['strip', 'cut'], at_once: {g_blade: ['snap'], knot_r: ['rope1'], knot_l: ['rope2']}, dig: [[0, 'len', -9]], far: true, touch: true, ok, after, keys: [
    [0, {drum_is: 'rim'}], ['snap', {glaive_is: 'stump'}], ['rope1', {halo_is: 'torn1'}], ['rope2', {halo_is: 'torn2'}],
    // the fingers close in four steps, the left hand one tick before the right one
    [69, {gh_l_is: 'bent1'}], [70, {gh_l_is: 'bent2', gh_r_is: 'bent1'}], [71, {gh_l_is: 'mid', gh_r_is: 'bent2'}], [72, {gh_r_is: 'mid'}], [75, {gh_l_is: 'shell'}], [76, {gh_r_is: 'shell'}], ['cut', {gh_l_is: 'shell_lo', gh_r_is: 'shell_lo', halo_is: 'lo'}],
    // the armour: thrown back, over to her left, then hanging over to the side of the weapon it still holds up
    a(4.6, [-9.5, -12, -6], [-.10, .02, -.36]), a(9, [6, 2, 8], [.16, -.12, -.02]), a(13, [-4, 5, -7], [-.12, -.08, .04]), a(16, [-5, 6.5, -8.5], [-.15, -.12, .06]), a(18.9, [-5.7, 7, -10], [-.16, -.155, .06]), [19.4, {root: [-5.8, 7, -10.2], off: [-.16, -.16, .06]}, {...stop, ...o}],
    // free of the weight, once the last fibres have let go, it springs up on that side, sways out, and sags with the shoulder
    a(22.4, [2, 0, 5], [.08, -.02, -.05]), a(25.4, [-1, 4, -2], [-.03, -.08, .02]), a(27.8, [0, 4, 0], [0, -.05, .02]), a(31, [-5, 9, -5], [-.08, -.16, .08]), a(35, [-3, 8, -3], [-.05, -.12, .06]), a(36, [-3, 8, -3], [-.05, -.12, .06]),
    // the right rope: down and over to that side; the left one
    a(37, [-3.5, 8.3, -5], [-.06, -.16, .06]), a(38.6, [-5, 10, -10], [-.10, -.45, .08]), a(40.8, [-4, 8, -7.5], [-.07, -.39, .05]), a(43, [-4, 9, -8.5], [-.08, -.42, .06]), a(44, [-4, 9, -8.5], [-.08, -.42, .06]),
    ring(45, [-3.5, 9.3, -6.6], [-.16, 2.17, -.43]), ring(46, [-1.9, 10, -1], [-.08, 2.05, -.41]), ...HANGS.map(h => ring(...h)), ring(52.5, [1, 11, 11.5], [.10, 1.79, -.46]), ring(60, [0, 11.4, 25], [.22, 1.48, -.65]),
    // the pauldron does not go over with the ring: it slips off to the outside, where its arm lies, and hangs down there
    [44, {g_sode: [0, 0], 'move.g_sode': [0, 0, 0]}], [50, {g_sode: [0, -7], 'move.g_sode': [-.10, .02, 0]}], [56, {g_sode: [0, -16], 'move.g_sode': [-.25, .07, 0]}], [64, {g_sode: LAST.g_sode, 'move.g_sode': LAST['move.g_sode']}],
    // the top hide, the disc, the ring that sticks: nothing is left that it could bring up
    [.6, {hit: 0}], [1.6, {hit: .24}, {snap: true}], [4.4, {hit: -.05}], [7.4, {hit: .025}], [10.5, {hit: 0}, stop], [3, {disc: 20}, o], [8, {disc: -11}, o], [13, {disc: 5}, o], [18, {disc: 0}, stop], [2.4, {ring: -6}, {snap: true}], [6, {ring: 3.5}], [10, {ring: -1.6}], [14, {ring: 0}, stop],
    // the weapon: it swings out, then it is held up at her side, heavier every tick; then a fist with a stick in it. The fist comes to the front before the pauldron falls back, and stays there: that plate hangs down as far as the elbow, a fist farther back would be in it
    ...fling, [0, {g_go: 0}], [3.8, {g_s: 5.4}], [5, {g_edge: 'down'}], [5.8, {g_at: w([-3.08, 3.34, 1.06]), g_dir: [-106, 38]}], [8.6, {g_at: w([-2.96, 3.14, 1.64]), g_dir: [-104, 32]}], [11.4, {g_at: w([-2.95, 3.04, 1.88]), g_dir: [-105, 30]}], [14, {g_at: w([-2.95, 2.94, 1.95]), g_dir: [-106, 26]}], [16, {g_at: w([-2.93, 2.82, 1.95]), g_dir: [-106, 22]}],
    // the blade drags the stump down by its last fibres, faster and faster; the moment they tear the fist flies up
    [18.9, {g_at: w([-2.90, 2.59, 1.94]), g_dir: [-106, 15]}], [19.4, {g_at: w([-2.90, 2.55, 1.94]), g_dir: [-106, 14]}, stop], [21, {g_at: w([-2.88, 3.0, 1.86]), g_dir: [-106, 34]}], [22.9, {g_at: w([-2.85, 3.38, 1.7]), g_dir: [-105, 50]}], [24.8, {g_at: w([-2.85, 3.34, 1.61]), g_dir: [-103, 48]}], [26.6, {g_at: w([-2.87, 3.17, 1.53]), g_dir: [-100, 43]}], [30.5, {g_at: w([-3.15, 1.25, 1.0]), g_dir: [-82, -4]}], [33, {g_at: w([-3.1, .95, .5]), g_dir: [-75, -10]}], [36, {g_at: w([-3.1, 1.0, .45]), g_dir: [-74, -7]}],
    [38.4, {g_at: w([-3.42, .37, .05]), g_dir: [-70, 14]}, stop], [44, {g_at: w([-3.42, .37, .05]), g_dir: [-70, 14]}, stop], [47.4, {g_at: w([-3.60, .37, -.15]), g_dir: [-68, 14]}, stop], [52, {g_at: w([-3.58, .37, -.18]), g_dir: [-68, 14]}, stop], [64, {g_at: w([-3.30, .37, -.40]), g_dir: [-66, 14]}, stop],
    // the thin arms fly up and drop, the lowest first: limp from their roots, elbows down; later their hands lie on the water at her left, behind the way of the great one
    [3, {ra1: {at: [2.05, 5.6, -.7], el: [.9, .2, -.4], stick: [150, 40]}}, {snap: 'ra1'}], limp(1, 6, [.62, .75, -.05], [.85, .42, .05]), limp(1, 8.5, [.86, -.35, .30], [.80, -.02, .50]), limp(1, 10.8, [.30, -.94, -.02], [.70, -.32, .62]), limp(1, 13.4, [-.05, -.98, -.14]), limp(1, 17, [.18, -.98, -.10]), limp(1, 21, [.03, -.99, -.10]), limp(1, 26, [.07, -.99, -.08]), limp(1, 36, [.07, -.99, -.08]), limp(1, 39, [.17, -.98, -.10]), limp(1, 42, [.03, -.99, -.06]), limp(1, 45, [.07, -.99, -.08]),
    limp(2, 6.5, [.93, .35, 0], [.90, .30, .10]), limp(2, 8.5, [.80, -.60, 0], [.85, -.18, .30]), limp(2, 10.5, [.35, -.93, -.10], [.80, -.52, .30]), limp(2, 13, [-.12, -.98, -.12]), limp(2, 17.5, [.28, -.95, -.10]), limp(2, 22, [.05, -.99, -.10]), limp(2, 27, [.11, -.99, -.08]), limp(2, 36, [.11, -.99, -.08]), limp(2, 39.4, [.22, -.97, -.10]), limp(2, 42.5, [.07, -.99, -.06]), limp(2, 45, [.11, -.99, -.08]),
    limp(3, 6.5, [.90, .30, .25], [.80, -.20, .55]), limp(3, 8.5, [.75, -.65, .10], [.50, -.62, .60]), limp(3, 10, [.20, -.97, -.05]), limp(3, 12.5, [-.15, -.98, -.10]), limp(3, 16.5, [.26, -.96, -.10]), limp(3, 21.5, [.05, -.99, -.10]), limp(3, 26, [.10, -.99, -.10]), limp(3, 36, [.10, -.99, -.10]), limp(3, 38.6, [.24, -.95, -.17]), limp(3, 45, [.24, -.95, -.17]), ...LIES.flatMap(([i, ...L]) => HANGS.map(([t, root, at], k) => [t, lie(i, root, at, ...L[k], k > 1 && L[4]), k === 3 ? stop : undefined])),
    // the great hands are pushed apart, fall on the water on their backs and lie there; then they rise about their heels, slowly, and close
    h('r', 4.2, [-3.6, 1.35, .2], [-74, 16], 30), h('r', 9.4, [-2.45, .33, 2.08], [-50, 6], 0, stop), h('r', 11.4, [-2.40, .40, 2.11], [-49, 4], 4), h('r', 13.4, [-2.35, .29, 2.14], [-48, 2], 0, stop), h('r', 58, [-2.35, .29, 2.14], [-48, 2], 0, stop),
    h('l', 5, [3.8, 1.95, .2], [74, 16], 30), h('l', 11.2, [2.45, .33, 2.08], [50, 6], 0, stop), h('l', 13.2, [2.40, .39, 2.11], [49, 4], 4), h('l', 15.2, [2.35, .29, 2.14], [48, 2], 0, stop), h('l', 58, [2.35, .29, 2.14], [48, 2], 0, stop),
    // she: thrown back with open arms, then hanging in her harness, her face down
    [4.6, {nod: [6, -26, 5]}], [2.8, {look: .1}], [10, {nod: [-7, 20, -9]}], [16, {nod: [4, 28, 6]}], [19.2, {nod: [5, 29, 7]}], [22, {nod: [-6, 20, -6]}], [27, {nod: [0, 28, 0]}], [31, {nod: [3, 34, 5]}], [37.5, {nod: [2, 30, 3]}], [39.2, {nod: [0, 26, 0]}], [41.2, {nod: [-3, 39, -5]}], [46, {nod: [0, 30, 0]}], [49, {nod: [3, 40, 3]}], [54, {nod: [0, 34, 0]}],
    [3, {her_r: [-.25, -.12, .54], her_l: [.60, -.22, .10]}], [7.6, {her_r: [-.62, .18, .10], her_l: [.62, .20, .08]}], [9.2, {her_r: [-.66, .02, .06], her_l: [.64, .06, .10]}], [13.4, {her_r: [-.44, -.52, .14], her_l: [.44, -.50, .10]}], [17, {her_r: [-.46, -.53, .06], her_l: [.40, -.54, .12]}], [26, {her_r: [-.40, -.56, .10], her_l: [.40, -.56, .10]}], [44, {her_r: [-.40, -.56, .12], her_l: [.40, -.56, .12]}],
    [1.6, {chest: [4, 5, 1]}], [5.4, {chest: [0, -7, 0]}], [9.4, {chest: [3, 6, 4]}], [15.4, {chest: [-3, 8, -4]}], [30, {chest: [0, 10, 0]}],
  ]}};
};

// ==== what the rows cannot say =============================================================================================================================================
const about = (c, q) => ({q, p: x => add(c, qr(q, sub(x, c)))}), moved = (o, m) => ({t: m.p(o.t), q: qm(m.q, o.q), s: o.s}), between = (a, b) => { const q = qm(b.q, qc(a.q)); return {q, p: x => add(b.t, qr(q, sub(x, a.t)))}; }, mixp = (a, b, u) => ({t: lerp3(a.t, b.t, u), q: qslerp(a.q, b.q, u), s: b.s}), low = L => Math.min(...L.map(p => p[1]));
const ALL = ['halo', 'disc', 'drums', 'drum', 'ra1_up', 'ra1_fo', 'ra2_up', 'ra2_fo', 'ra3_up', 'ra3_fo', 'g_sode', 'g_upper', 'g_fore', 'g_hand', 'glaive'], ABOVE = ['drums', 'drum', 'g_sode', 'g_upper', 'halo2', 'gh_l2', 'gh_r2'];

// ---- the blade ----
// The shaft gives way, but the last fibres hold the lower end of the blade for TIE ticks more, at the end of the stump, wherever the fist takes that; the blade tips over about it by its own weight, then it falls free. How strong the pull is comes out of the tick at which its tip has to meet the water.
// It plunges in and is braked almost to a stop. From there it goes straight down, slowly, and as what still stands out of the water weighs more than what is under it, it tilts flat meanwhile, until its broken end is under too
const GONE = 58, EDGES = [[.60, 0, 0], [2.3, 0, .14], [2.3, 0, -.12], [3.5, 0, .29], [4.6, 0, .18], [4.91, 0, -.34]].map(([y, x, z]) => [x, y, z]), BROKEN = .556, HEAVY = 2.9, TIE = 3.25, WATER = {brake: 1.45, sink: .017, turn: 1.7, flat: 1.9};
function fall(at, T0, T1) {
  const h = 1 / 8, g0 = at(T0), D0 = qr(g0.q, [0, 1, 0]), k = unit(cross(D0, [0, -1, 0])), om0 = Math.max(0, dot(rotvec(qm(g0.q, qc(at(T0 - .5).q))), k) * 2 * D), tied = Array.from({length: Math.round(TIE / h) + 1}, (_, i) => { const p = at(T0 + i * h); return add(p.t, qr(p.q, [0, BROKEN, 0])); });
  // B: its broken end, c: the place where its weight is, om: how fast it turns (radians a tick; k = the way its point goes down)
  const run = G => { const L = []; let q = g0.q, om = om0, v = null, c = null; for (let i = 0; i <= 80 / h; i++) { const t = i * h; L.push({t: v ? sub(c, qr(q, [0, HEAVY, 0])) : sub(tied[i], qr(q, [0, BROKEN, 0])), q}); const s = qr(q, [0, 1, 0]);
      if (t < TIE - 1e-9) { om += 1.5 * G / 4.35 * Math.hypot(s[0], s[2]) * h; q = qm(qa(k, om * h / D), q); if (t + h >= TIE - 1e-9) { const r = qr(q, [0, HEAVY - BROKEN, 0]); c = add(tied[i + 1], r); v = add(sub(tied[i + 1], tied[i + 1 - 1 / h]), mul(cross(k, r), om)); } continue; }
      if (t < T1 - T0 - 1e-9) v = add(v, [0, -G * h, 0]);
      else { const out = clamp((c[1] - s[1] * (HEAVY - BROKEN)) / Math.max(.05, -s[1]) / 4.35); v = lerp3(v, [0, -WATER.sink, 0], 1 - Math.exp(-h / WATER.brake)); om = lerp(om, -WATER.flat * D * out * Math.hypot(s[0], s[2]), 1 - Math.exp(-h / WATER.turn)); }
      c = add(c, mul(v, h)); q = qm(qa(k, om * h / D), q); } return L; };
  const deep = L => { const o = L[Math.round((T1 - T0) / h)]; return low(EDGES.map(p => add(o.t, qr(o.q, p)))); }; let a = .005, b = .4; for (let i = 0; i < 30; i++) { const m = (a + b) / 2; if (deep(run(m)) > 0) a = m; else b = m; }
  return played(run((a + b) / 2), T0, h, g0.s);
}
const played = (L, T0, h, s) => t => { const x = clamp((t - T0) / h, 0, L.length - 1.001), i = Math.floor(x); return mixp({...L[i], s}, {...L[i + 1], s}, x - i); };

// ---- the knots ----
// What the rope was tied to: the moment it tears, the knot with its tassel falls off the beam, a little away from the tear, and it goes on falling when the next rope has caught the armour. Wet straw is heavy: it goes under.
// at: its middle in the frame of the ring, v: how it springs away (b a tick; the air takes that from it again), turn: how it turns (degrees a tick), ends: the points that meet the water first
const PULL = .055, AIR = 5, SOAK = {brake: 2.4, sink: .03}, SOAKED = 14;
const KNOT = {knot_r: {on: 'rope1', at: KNOTS.r, v: [-.10, .03, .07], turn: [0, 1.2, 4], ends: [[-1.2, -1.05, .45], [-.95, -1.02, .55]]}, knot_l: {on: 'rope2', at: KNOTS.l, v: [.10, .03, -.02], turn: [0, -1, -4], ends: [[1.1, -1.26, .35], [.85, -1.2, .4]]}};
function dropped(o, T0, {at, v, turn, ends}) {
  const h = 1 / 8, L = [], k = unit(turn); let q = o.q, om = len(turn), c = add(o.t, qr(q, mul(at, o.s[0]))), wet = false;
  for (let i = 0; i <= SOAKED / h; i++) { L.push({t: sub(c, qr(q, mul(at, o.s[0]))), q}); wet ||= low(ends.map(e => add(c, qr(q, sub(e, at))))) < 0; const d = 1 - Math.exp(-h / SOAK.brake); if (wet) { v = lerp3(v, [0, -SOAK.sink, 0], d); om *= 1 - d; } else v = [v[0] * (1 - h / AIR), v[1] - PULL * h, v[2] * (1 - h / AIR)]; c = add(c, mul(v, h)); q = qm(qa(k, om * h), q); }
  return played(L, T0, h, o.s);
}

// ---- she stands ----
const joints = o => { const bend = (a, b, s) => { const q = qm(qc(o[a].q), o[b].q); return s * 2 * Math.atan2(q[0], q[3]) / D; }; return {H: o.pelvis.t, P: o.pelvis.q, T: o.torso.q, head: o.head.q, arm_l: o.arm_l.q, arm_r: o.arm_r.q, elb_l: bend('arm_l', 'fore_l', -1), elb_r: bend('arm_r', 'fore_r', -1), leg_l: o.thigh_l.q, leg_r: o.thigh_r.q, knee_l: bend('thigh_l', 'shin_l', 1), knee_r: bend('thigh_r', 'shin_r', 1)}; };
const mixj = (a, b, u) => Object.fromEntries(Object.keys(a).map(k => [k, k === 'H' ? lerp3(a[k], b[k], u) : typeof a[k] === 'number' ? lerp(a[k], b[k], u) : qslerp(a[k], b[k], u)]));
// the leg from the hip at h to a sole that stands at f (its lower edge there): how far the knee is bent, then the way of the thigh
const legTo = (h, f, yaw) => { const sole = k => { const s = qa('x', k), t = add([0, -SK.thigh, 0], sub([0, 0, .125], qr(s, [0, 0, .125]))); return add(t, qr(s, [0, -SK.shin, 0])); }, Y = qa('y', yaw); let L = Y, k = 0, up = 0;
  for (let r = 0; r < 4; r++) { const d = qr(qc(Y), sub(add(f, [0, up, 0]), h)), m = len(d); let a = 0, b = 125; for (let i = 0; i < 24; i++) { const c = (a + b) / 2; if (len(sole(c)) > m) a = c; else b = c; } k = (a + b) / 2; const u = unit(sole(k)), v = unit(d), c = cross(u, v), q = [...c, 1 + dot(u, v)], l = Math.hypot(...q); L = qm(Y, q.map(x => x / l)); up = .125 * Math.hypot(...[0, 2].map(j => qr(qm(L, qa('x', k)), [0, 1, 0])[j])); }
  return {L, k}; };
//                hips up, in front   pelvis: lean, tilt   chest: lean, turn   head: down, turn   feet: height over the water of the left, the right one
const POSE = curve([[46, [.62, .07, 10, 2, 26, -2, 50, 3, .14, .17]], [48.8, [.595, .075, 11, 1.5, 28, -1, 54, 1.5, .07, .10]], [50.2, [.61, .08, 12, 1, 27, 0, 52, 0, .08, .11]], [52, [.585, .085, 14, 0, 27, 0, 52, 0, 0, .02]], [54, [.57, .07, 17, -1, 30, 0, 54, 0, 0, 0]], [57, [.555, .05, 19, 0, 32, 0, 55, 0, 0, 0]], [61, [.60, .035, 13, 0, 25, 0, 52, 0, 0, 0]], [66, [.69, .015, 6, 0, 13, 0, 44, 0, 0, 0]], [70, [.725, .005, 3, 0, 7, 0, 34, 0, 0, 0]], [72, [.73, 0, 2, 0, 5, 0, 27, 0, 0, 0]], [76, [.735, 0, 1, 0, 1, 0, -6, 0, 0, 0]], [79, [.735, 0, 1, 0, 1, 0, -5, 0, 0, 0]], [88, [.738, 0, 1, 0, 4, 0, 24, 0, 0, 0]], [126, [.738, 0, 1, 0, 4, 0, 24, 0, 0, 0]]]);
// her hands from the middle between her shoulders, frame of the chest: hanging, then both at the grip that is before her in the third phase
const REACH = curve([[46, [0]], [79, [0]], [88, [1]], [126, [1]]]), GRIP = {l: [.045, -.26, .47], r: [-.045, -.12, .47]}, FEET = {l: [.13, .03], r: [-.13, -.05]};
function standing(t) {
  const [hy, hz, pl, pt, tl, tt, hd, ht, fl, fr] = POSE(t), P = tilt(pl, pt), T = qm(qa('y', tt), tilt(tl, pt * .5)), H = [0, hy, hz], g = REACH(t)[0], j = {H, P, T, head: qm(qa('y', ht), qa('x', hd))};
  for (const n of ['l', 'r']) { const k = n === 'l' ? 1 : -1, a = armRest(n, {c: 0, d: 0}), hang = qm(qa('z', k * 7), qa('x', -tl * .12)), r = herArm(n, GRIP[n]); j['arm_' + n] = qslerp(hang, qm(T, r.q), g); j['elb_' + n] = lerp(a.bend * .7, r.bend, g); const L = legTo(add(H, qr(P, [k * SK.legX, 0, 0])), [FEET[n][0], n === 'l' ? fl : fr, FEET[n][1]], k * 5); j['leg_' + n] = L.L; j['knee_' + n] = L.k; }
  return j;
}

// ---- the great hands ----
// How far they are on their way from the water to SHUT: they rise about their heels, slowly (the left one a little earlier, so that the two are no mirror image), close in the last ticks; the moment they are shut they are not yet tight
const SHUTTING = curve([[58, [0]], [62, [.022]], [66, [.085]], [69, [.18]], [72, [.35]], [75, [.64]], [77, [.90]], [78, [.968]], [80, [.968]], [83.5, [1]], [90, [1]]]);

// ---- the line, and what comes down along it ----
// Everything above it is one mass: it does not know yet, then it goes, slowly, ever faster; when the lower halves have gone from under it it falls, and tips over the edge. She stands in the middle of it, so it parts in depth, where the player does not see it: what was behind her (ring, drums) goes down behind her,
// what was before her and over her head (the hands, and the pauldron that lies on them) comes off her towards the player, still on the face of the cut, and nods over, the fingers last. On the picture both go down the same line, and nothing goes through her. The fist of the giant lies on the water: its arm
// falls flat and pushes it outwards. Below the line the hands fall open on their backs, the right one straight to the front, out of the way of what comes down beside it, and the ring goes over backwards and drags the thin arms along behind it.
// out, soon, rest: most of the way to the player comes in the first half, so that the fingers are away from her hair before the hands nod. SHARE: how much of the way to the player, how much of the nod, how far aside (b) (the pauldron nods less than the hands and so slips off their knuckles to the outside). KEEL, OPEN: the edge a lower half stands on, the way it falls, how far, from which part of the slide on
const SLIP = {far: 1.75, pow: 2.3, edge: [-.95, .66, .4], fall: .5, tip: 8, out: 2.6, soon: 1.6, rest: 1.4, nod: 24, late: 1.6, hinge: [0, 1.0, .9]}, SHARE = {gh_l2: [1, 1, 0], gh_r2: [1, 1, 0], g_sode: [1, .5, .4], g_upper: [1, .5, .4]};
const KEEL = {l: [.62, .02, .95], r: [-.52, .02, 1.0]}, OPEN = {l: {way: unit([.80, 0, .60]), deg: 86, from: .25}, r: {way: unit([.2, 0, 1]), deg: 86, from: .17}};
const over = (dir, c, deg) => about(c, qa(cross([0, 1, 0], dir), deg));
const slid = (x, [out, nod, side] = [0, 0, 0]) => { const u = Math.max(0, x), s = SLIP.far * u ** SLIP.pow, m = about(SLIP.edge, qa('z', SLIP.tip * smooth(.45, 1.25, u) * u)), n = about(SLIP.hinge, qa('x', SLIP.nod * nod * u ** SLIP.late)), d = add(add(mul(CUT.slide, s), mul(CUT.out, SLIP.out * out * u ** SLIP.soon / (1 + SLIP.rest * u * u))), [-side * u ** 2, -SLIP.fall * Math.max(0, (u - .45) / .55) ** 2, 0]);
  return {q: qm(m.q, n.q), p: y => add(m.p(n.p(y)), d)}; };
// a thin arm on the water while its root goes away with the ring: the hand lies where it lies and is only drawn along when the arm is stretched out. DRAWN: hand and elbow at the end of it
const DRAWN = [[[2.60, .16, .11], [1.50, .80, -.75]], [[3.07, .12, -.35], [1.59, .24, -.73]], [[2.10, .12, .68], [1.31, .38, -.25]]], END = over([0, 0, -1], [0, .03, -.78], 58);
function drawn(i, o, R, k) {
  const A = RA[i - 1], u = o[`ra${i}_up`], f = o[`ra${i}_fo`], P0 = add(f.t, qr(f.q, A.grip)), S = R.p(u.t), [P1, E1] = DRAWN[i - 1], e0 = sub(f.t, lerp3(u.t, P0, .5)), e1 = sub(E1, lerp3(END.p(u.t), P1, .5)), P = lerp3(P0, P1, k), E = bend(S, P, lerp3(e0, e1, k), P2.raU, len(A.grip)), turn = (a, b, q) => qm(arc(unit(a), unit(b)), q);
  return {[`ra${i}_up`]: {...u, t: S, q: turn(sub(f.t, u.t), sub(E, S), u.q)}, [`ra${i}_fo`]: {...f, t: E, q: turn(sub(P0, f.t), sub(P, E), f.q)}};
}

const memo = new WeakMap(); let end = null;      // (end: the last pose, once somebody has asked for it)
function after(p0, t, cx) {
  let m = memo.get(cx.C); if (!m) memo.set(cx.C, m = {}); const {solved, at} = cx, T = n => at(n), world = x => Object.fromEntries(Object.entries(solved(x).parts).map(([n, o]) => [n, {...o, t: sub(o.t, [0, DOWN, 0])}]));
  // from the closing of the hands on time runs out for the armour: breath and springs come to rest
  const th = t < 68 ? t : 68 + 8 * (1 - (1 - clamp((t - 68) / 16)) ** 2), p = t > 68 ? world(th) : Object.fromEntries(Object.entries(p0).map(([n, o]) => [n, {...o, t: sub(o.t, [0, DOWN, 0])}])), o = {...p};
  // the ring comes to stand exactly where the line will go through it, and everything that hangs on it with it
  const u = smooth(60, 72, t); if (u > 0) { const M = between(p.halo, mixp(p.halo, {...SHUT.halo, s: p.halo.s}, u)); for (const n of ALL) o[n] = moved(p[n], M); }
  // the pauldron gives way to the hand that comes up before it, and settles on it when it is shut
  { const k = smooth(69, 75, t) * (1 - smooth(78.5, 84, t)); if (k > 0) o.g_sode = {...o.g_sode, t: add(o.g_sode.t, mul([-.12, .20, -.10], k))}; }
  // the blade
  m.fall ??= fall(x => world(x).glaive, T('snap'), T('blade')); o.g_blade = t < T('snap') ? {...p.glaive, s: NONE} : m.fall(t); if (t > GONE) o.g_blade.s = NONE;
  // the knots of the rope
  for (const [n, k] of Object.entries(KNOT)) { const T0 = T(k.on); o[n] = t < T0 ? {...p.halo, s: NONE} : (m[n] ??= dropped(world(T0).halo, T0, k))(t); if (t > T0 + SOAKED) o[n].s = NONE; }
  // the great hands
  for (const n of ['l', 'r']) { const S = SHUT['gh_' + n], v = SHUTTING(n === 'l' ? t + 1.4 * smooth(58, 62, t) * (1 - smooth(68, 76, t)) : t)[0]; if (t > T('reach')) { m[n] ??= world(T('reach'))['gh_' + n]; const lift = .22 * Math.sin(Math.PI * clamp(v)), g = lerp(1.35, S.s, smooth(.05, .9, v)); o['gh_' + n] = {t: add(lerp3(m[n].t, S.t, v), [0, lift, 0]), q: qslerp(m[n].q, S.q, v), s: [g, g, g]}; } o[`gh_${n}2`] = {t: S.t, q: S.q, s: t < T('cut') ? NONE : [S.s, S.s, S.s]}; }
  o.halo2 = {...o.halo, s: t < T('cut') ? NONE : o.halo.s}; if (t >= T('cut')) o.disc = {...o.disc, s: NONE};
  if (t > T('slip')) { const a = {...o}, x = (t - T('slip')) / (T('bare') - T('slip')), f = k => clamp((x - k) / (1 - k)), k = f(.28) ** 2.3, R = over([0, 0, -1], [0, .03, -.78], 58 * k); for (const n of ABOVE) o[n] = moved(o[n], slid(x, SHARE[n])); o.halo = moved(o.halo, R); for (const i of [1, 2, 3]) Object.assign(o, drawn(i, o, R, k));
    const S = a.g_upper.t, G = a.g_hand.t, S2 = o.g_upper.t, L = len(sub(G, S)) * (1 - .05 * x), G2 = [S2[0] - Math.sqrt(Math.max(.1, L * L - (S2[1] - G[1]) ** 2 - (S2[2] - G[2]) ** 2)), G[1], G[2]], el = unit(sub(a.g_fore.t, lerp3(S, G, .5))), solve = (S, G, el) => { const g = giant(S, G, qr(a.g_hand.q, [0, 1, 0]), el); return [qAim(mul(g.a, -1), g.pin), qAim(mul(g.b, -1), g.pin)]; };
    // (the arm of the rows is rolled a little otherwise in its joints than one that is solved anew: that difference goes out over the first half of the way)
    m.arm0 ??= solve(S, G, el); const now = solve(S2, G2, lerp3(el, [-.2, -.55, -1], smooth(.25, 1, x))), was = (i, n) => qm(now[i], qslerp([0, 0, 0, 1], qm(qc(m.arm0[i]), a[n].q), 1 - smooth(0, .5, x))), up = was(0, 'g_upper');
    for (const n of ['g_hand', 'glaive']) o[n] = {...a[n], t: add(a[n].t, sub(G2, G))}; o.g_upper = {...a.g_upper, t: S2, q: up}; o.g_fore = {...a.g_fore, t: add(S2, qr(up, qr(qc(a.g_upper.q), sub(a.g_fore.t, S)))), q: was(1, 'g_fore')};
    for (const n of ['l', 'r']) o['gh_' + n] = moved(o['gh_' + n], over(OPEN[n].way, KEEL[n], OPEN[n].deg * f(OPEN[n].from) ** 2.4)); }
  // she
  const body = x => { const u = smooth(46, 49, x), j = u >= 1 ? standing(x) : mixj(joints(world(x)), standing(Math.max(46, x)), u); return flesh(j); };
  if (t > 45.5) Object.assign(o, body(t));
  if (t >= T('strip')) for (const n of ['pelvis', 'torso', 'head', 'arm_l', 'fore_l', 'arm_r', 'fore_r', 'thigh_l', 'shin_l', 'thigh_r', 'shin_r']) o[n] = {t: mul(o[n].t, 1.12), q: o[n].q, s: [1.12, 1.12, 1.12]};
  // plait and tails swing with whatever she does, over the whole clip
  if (t > 45.5) { m.hair ??= hair(x => x > 45.5 ? body(x) : world(x), world(45.5), T('strip')); const R = m.hair(t), k = t >= T('strip') ? 1.12 : 1; for (const n of HANG) o[n] = {t: mul(R[n].t, k), q: R[n].q, s: [k, k, k]}; }
  if (t >= T('bare')) end = o;
  return o;
}
// the hanging things of hers, from tick 45.5 on a quarter of a tick at a time; at the start as they hung in the harness
const HUNG = {braid: qa('x', 4), tl_l: qm(qa('z', 13), qa('x', 6)), tl_r: qm(qa('z', -13), qa('x', 6))};
function hair(body, first, end) {
  const st = {}, L = [], br = {b: 0, c: 0, d: 0}; for (const n of HANG) st[n] = {p: add(first[n].t, mul(qr(first[n].q, [0, -1, 0]), n === 'braid' ? .34 : .27)), v: [0, 0, 0], w: qr(first[n].q, [0, -1, 0])};
  for (let i = 0; i <= (end + 4 - 45.5) * 4; i++) { const b = body(45.5 + i / 4), w = swingRopes(b, st, .25, br), r = {}; for (const n of HANG) { const q0 = qm(b[ROPE[n].of].q, HUNG[n]); r[n] = {t: ropeRoot(b, n), q: qm(arc(qr(q0, [0, -1, 0]), w[n]), q0)}; } L.push(r); }
  return t => { const x = clamp((t - 45.5) * 4, 0, L.length - 1.001), i = Math.floor(x), u = x - i; return Object.fromEntries(HANG.map(n => [n, {t: lerp3(L[i][n].t, L[i + 1][n].t, u), q: qslerp(L[i][n].q, L[i + 1][n].q, u)}])); };
}
// the way every piece still goes after the last tick of the clip: where it is OUT_SINK ticks later, on a straight line from its last pose (CLIPS2.p2_out.sample(126); if it has been sampled it need not be given). null for what is gone (disc, blade, knots) and for her own fourteen parts: they belong to the third phase by then
export function shed(name, last = end) {
  if (!last) throw new Error('p2_out: the last pose is not known yet: sample the clip at its last tick, or give that pose'); const p = last[name], sink = (d, axis, deg, c = p.t) => ({t: add(add(c, qr(qa(axis, deg), sub(p.t, c))), d), q: qm(qa(axis, deg), p.q), s: p.s});
  if (name === 'gh_l2') return sink([-2.0, -3.0, .25], [.3, 0, 1], 26); if (name === 'gh_r2') return sink([-2.3, -2.8, .5], [.6, 0, 1], 34); if (name === 'halo2') return sink([-1.9, -3.7, -.2], [-.25, 0, 1], 30, [-1.2, .6, -.6]); if (ABOVE.includes(name)) return sink([-1.9, -3.0, 0], 'z', 12); if (['g_hand', 'glaive', 'g_fore'].includes(name)) return sink([-1.5, name === 'g_fore' ? -2.6 : -1.9, 0], 'z', 0);
  if (name === 'gh_l') return sink([.45, -1.6, .35], cross([0, 1, 0], OPEN.l.way), 9); if (name === 'gh_r') return sink([-.2, -1.6, .4], cross([0, 1, 0], OPEN.r.way), 9); if (name === 'halo') return sink([0, -1.8, -.5], 'x', -26, [0, .1, -1.0]); if (name.startsWith('ra')) return sink([.1, -1.5, -.5], 'x', 0);
  return null;
}
