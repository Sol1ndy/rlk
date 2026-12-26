// 홍련 on the road beside the player (flow/cp; the scenes b2 and d end in op_stand's pose): op_stand and op_smile (64 t, a breath and a half), op_walk (0.2159 b a tick, the player's own
// pace) and op_run (0.34 b a tick, when she catches up). An old soldier: the sword in its sheath, the right hand on the scabbard's throat so that it does not swing, the left arm with the
// sealed wrist held close, the head quiet whatever the legs do. Flow clips (tools/scarlet_clips.mjs): every channel has its own row of keys.
const TURN = 2 * Math.PI, r3 = x => +x.toFixed(3);
// one foot of a gait, p ticks after it has come down: [how far ahead of the body, how high]. It stands for `stand` ticks and goes back under the body at the ground's speed v, exactly; then it
// swings through `air` [share of the swing, ahead, height] and comes down `reach` ahead, T ticks after the last time (the player's walk uses it too: player_motion/cine/op_de.mjs)
export const foot = ({T, v, stand, reach, air}) => {
  const off = reach - v * stand, w = T - stand, P = [[-1 / w, off + v, 0], [0, off, 0], ...air, [1, reach, 0], [1 + 1 / w, reach - v, 0]];
  return p => { p = ((p % T) + T) % T; if (p <= stand) return [reach - v * p, 0];
    const x = (p - stand) / w; let i = 1; while (i < P.length - 3 && P[i + 1][0] <= x) i++;
    const [a, b, c, d] = P.slice(i - 1, i + 3), h = c[0] - b[0], u = (x - b[0]) / h;
    return [1, 2].map(k => { const m0 = (c[k] - a[k]) / (c[0] - a[0]) * h, m1 = (d[k] - b[k]) / (d[0] - b[0]) * h, z = (2 * u ** 3 - 3 * u ** 2 + 1) * b[k] + (u ** 3 - 2 * u ** 2 + u) * m0 + (3 * u ** 2 - 2 * u ** 3) * c[k] + (u ** 3 - u ** 2) * m1; return k === 2 ? Math.max(0, z) : z; }); };
};
// what the scenes beside the road need too (scarlet_op_de.mjs): the keys of single channels, the standing pose, the body in a gait
export const ways = ({FULL, ST, SHEATHED, nF, nP}) => {
  const KF = (t, pose, ease = 'c') => [t, pose, ease];
  const merge = lists => { const by = new Map(); for (const [t, pose, ease] of lists.flat()) { if (!by.has(t)) by.set(t, [t, {}, 'c', {}]); const k = by.get(t); for (const [ch, v] of Object.entries(pose)) { k[1][ch] = v; k[3][ch] = ease; } } return [...by.values()].sort((a, b) => a[0] - b[0]); };
  const wave = (T, t, mean, a, at = 0, n = 1) => r3(mean + a * Math.cos(TURN * n * (t - at) / T));

  // ---- standing: the weight on the left leg, the right foot a little ahead; the hips so far behind the feet that the shins stand upright (there is no ankle: only then a sole lies flat); the breath is in the chest ----
  const EASY = FULL({...ST, ...SHEATHED, pos: nP(.045, -.008, .055), rot: [0, -5, 2.5], tor: [-3, 2, -5], head: [0, 1, 1.5], fL: nF('L', .165, 0, -.07), fR: nF('R', -.155, 0, -.15), kL: [.12, 0, -1], kR: [-.25, 0, -1],
    aL: [10, 3, .95], pL: [.3, -.3, .9], hsR: 1, hR: 'grip', aR: [6, 10, .9]});
  // ---- going: the left foot comes down at tick 0, the right one half a cycle later; mid: the middle of the left foot's stand ----
  const GOING = FULL({...ST, ...SHEATHED, pL: [.3, -.3, .9], hsR: 1, hR: 'grip', aR: [6, 10, .9]});
  const stride = ({T, wide, hip, bob, sway, lean, chest, turn, twist, arm, ...o}) => {
    const g = foot({T, ...o}), mid = o.stand / 2, sole = (p, side) => { const [f, h] = g(p); return nF(side, side === 'L' ? wide : -wide, h, -f); };
    return t => ({pos: nP(wave(T, t, 0, sway, mid), hip + wave(T, t, 0, -bob, mid, 2), 0), rot: [lean, wave(T, t, 0, turn), wave(T, t, 0, -1.5, mid)], tor: [wave(T, t, chest, -1, mid + .8, 2), wave(T, t, 0, -twist, .5), wave(T, t, -3, 1.5, mid)],
      head: [wave(T, t, -(lean + chest) * .8 - 1, .7, mid + 1.2, 2), wave(T, t, 0, twist - turn, .7), 0], aL: [wave(T, t, arm[0], -arm[1], 1), arm[2], arm[3]], fL: sole(t, 'L'), fR: sole(t - T / 2, 'R')});
  };
  return {KF, merge, EASY, GOING, stride};
};
export default (KIT, LEN) => {
  const {BASE, nP} = KIT, {KF, merge, EASY, GOING, stride} = ways(KIT);
  const loop = (name, from, layers) => ({name, keys: merge([[KF(0, from), KF(LEN[name], from)], ...layers]), base: BASE, flow: true, denseKeys: [], blend: 5, frame: 'clip', soles: 'floor'});
  const breathe = [
    [KF(20, {pos: nP(.05, -.008, .058), rot: [0, -5.8, 2.8]}), KF(44, {pos: nP(.039, -.008, .051), rot: [0, -4, 2.1]})],
    [KF(14, {tor: [-1.4, 1.4, -5.3]}), KF(33, {tor: [-4.4, 2.8, -4.6]}), KF(48, {tor: [-2.2, 2.2, -5]})],
    [KF(20, {head: [-1, 3.5, 1]}), KF(46, {head: [1.2, -2, 2]})],
    [KF(18, {aL: [11.5, 4, .94]}), KF(30, {aL: [15, 3, .9]}), KF(44, {aL: [9, 3, .955]})],
  ];
  // from standing the left foot stays behind while the right one takes the first step
  const go = (name, o) => { const at = stride({T: LEN[name], ...o}); return loop(name, {...GOING, ...at(0)}, [Array.from({length: LEN[name] + 1}, (_, t) => KF(t, at(t), 'l'))]); };
  return [
    loop('op_stand', EASY, breathe),
    loop('op_smile', {...EASY, face: 'smile'}, breathe),
    go('op_walk', {v: .2159, stand: 3.4, reach: .32, wide: .09, air: [[.2, -.50, .12], [.46, -.16, .23], [.72, .26, .17], [.9, .38, .05]], hip: -.055, bob: .018, sway: .012, lean: -4, chest: -4, turn: 7, twist: 10, arm: [12, 9, 3, .93]}),
    go('op_run', {v: .34, stand: 2.4, reach: .36, wide: .08, air: [[.2, -.62, .20], [.46, -.20, .36], [.72, .34, .27], [.9, .46, .08]], hip: -.065, bob: .025, sway: .01, lean: -9, chest: -8, turn: 9, twist: 14, arm: [16, 14, 5, .92]}),
  ];
};
