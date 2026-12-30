// 홍련 beside the player (tools/mboss_raiden/ally.py, clock.py; the contract: tools/story/clips/al.json, ALLY3 ROUND3 GATE3 CLOCK3 THRUST3 in tools/mboss_raiden/api3.py). The sword is in her left hand, the seal on the wrist is gone.
// Written in spots of the player: [r, y, f] = to his right, up, ahead (toward 라이덴), he stands at 0. Her marker does not move in a clip: at her home (2.2 to his right, 1.0 behind him, the same way as he), in the clock in the middle of the ring
// (there it looks back, away from 라이덴). The clip goes over the ground with `at`, a foot is put on a spot and stays there. The marker of al_dash al_in al_out al_seal al_step is where she is herself.
// The left hand is a direction from its shoulder (left, up, ahead of her pelvis) and how far it is stretched out, so the arm keeps its length whatever the body does; where the blade meets a spear the hand is given and the blade goes through the spot.
import {q as quat, mul, rot} from './mboss_rig_math.mjs';
import {Rows, gaze} from './scarlet_op_b1.mjs';
const DEG = Math.PI / 180, clamp = (x, a, b) => Math.max(a, Math.min(b, x)), len = v => Math.hypot(...v), norm = v => { const n = len(v); return v.map(x => x / n); }, sub = (a, b) => a.map((x, i) => x - b[i]), add = (a, b) => a.map((x, i) => x + b[i]), mulv = (a, k) => a.map(x => x * k),
  dot = (a, b) => a.reduce((x, y, i) => x + y * b[i], 0), cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]], about = (v, n, a) => { const c = Math.cos(a), k = Math.sin(a), d = dot(v, n) * (1 - c), x = cross(n, v); return v.map((y, i) => y * c + x[i] * k + n[i] * d); };
// ---- the spears: out of the vortex V toward the player's breast, the point stops SHORT from the vortex
export const HOME = [2.2, -1.0], SHORT = 1.9, AIM = 1.1, ROUND = [140, 2.6, 1.8], RING = 3.4, HIGH = [2.2, 3.6];
const spear = V => { const d = norm(sub([0, AIM, 0], V)); return {V, d, P: add(V, mulv(d, SHORT))}; }, polar = (deg, r, y) => [r * Math.sin(deg * DEG), y, r * Math.cos(deg * DEG)];
export const SPEAR = {side: spear([3.7, 2.2, .4]), round: s => spear(polar(s * ROUND[0], ROUND[1], ROUND[2])), ring: k => { const a = 15 + 30 * k; return spear(polar(a, RING, HIGH[0] + (HIGH[1] - HIGH[0]) * (1 - Math.cos(a * DEG)) / 2)); }};
// where she holds the great wave (al_seal at 0; scene j ends in it): both hands on the hilt, the blade upright and leaning to her left; EDGE is the spot where the wave's edge stands on it, .64 from the hand; spots of her marker
export const EDGE = [-.38, 1.63, .79], SEAL0 = {at: [0, -.03], yaw: 0, hy: -.33, rot: [-11, 0, 0], tor: [-19, -12, 0], H: [0, 0, 1], reach: .55, B: [.36, .90, .24], E: [1, 0, .3], gR: 1, gP: -.17, look: [-.7, 1.5, 11.2], aR: [80, 0, .9], pR: [.7, -.6, .3], hairS: .4, skW: .4, br: 0, L: [-.20, 0, .34], R: [.24, 0, -.50]};
const HIP = .765625, REACH = .55, ROLL = 42 * DEG;

// a clip being written: `m` its marker [r, f], `back` the marker looks the other way. yaw is counted from where the marker looks, + to her right
class Part extends Rows {
  constructor(start, {m = [0, 0], back = false} = {}) {
    super({rot: [0, 0, 0], tor: [0, 0, 0], head: [0, 0, 0], look: [0, 1.6, 20], wl: 1, hy: 0, lf: 0, legL: [0, .03, .95], legR: [0, .03, .95], aR: [6, 14, .95], gR: 0, gP: -.19, gO: 0, bwR: 0, pL: [.75, -.55, .3], pR: [.7, -.6, .3], kL: [.2, 0, -1], kR: [-.2, 0, -1], reach: REACH, E: [0, -1, .2], hatT: [0, 0, 0], hairS: 0, skW: 0, br: 0, ...start});
    for (const r of Object.values(this.k)) r[0][0] = 0;
    this.m = m; this.sg = back ? -1 : 1; this.put = {0: {face: 'calm', sword: 'hand', scab: 'hip', hold: 1, hL: 'grip', hR: 'open'}};
  }
  rig([r, y, f]) { return [-(r - this.m[0]) * this.sg, y, -(f - this.m[1]) * this.sg]; }         // a spot in her rig's frame (left, up, back)
  way([r, y, f]) { return [-r * this.sg, y, -f * this.sg]; }
  // what the body is in tick t: hips, chest, the left shoulder; own(): a rig point seen from the pelvis' heading, on the floor under it
  body(t) {
    const yaw = this.val('yaw', t)[0], [r, f] = this.val('at', t), h = this.rig([r, this.val('hy', t)[0], f]), rt = this.val('rot', t), y = yaw * DEG, c = Math.cos(y), s = Math.sin(y);
    const P = mul(quat([0, yaw, 0]), quat([rt[0], 0, rt[2]])), C = mul(P, quat(this.val('tor', t))), W = add([h[0], h[1] + HIP, h[2]], rot(P, [0, .1875, 0]));
    return {yaw, h, P, C, neck: add(W, rot(C, [0, .5625, 0])), SL: add(W, rot(C, [.34375, .4375, 0])), out: ([X, Y, Z]) => [X * c + Z * s, Y, -X * s + Z * c], into: ([X, Y, Z]) => [X * c - Z * s, Y, X * s + Z * c]};
  }
  own(b, S) { const p = this.rig(S), d = b.into([p[0] - b.h[0], 0, p[2] - b.h[2]]); return [d[0], p[1], d[2]]; }
  // a spot of the ground beside her as she stands in tick t
  spot(t, left, ahead, y = 0) { const b = this.body(t), d = b.out([left, 0, -ahead]); return [this.m[0] - this.sg * (b.h[0] + d[0]), y, this.m[1] - this.sg * (b.h[2] + d[2])]; }
  // the left hand at H (left, up, ahead of the shoulder) and the blade laid through the spot C of a spear that goes along d, on that side of it from which it comes (`from`, a way in the stage)
  through(t, C, d, H, {from = [0, -1, 0], gap = .055, reach = this.val('reach', t)[0]} = {}) {
    const b = this.body(t), G = add(b.SL, b.out(mulv(norm([H[0], H[1], -H[2]]), reach))), D = this.way(d); let B = norm(sub(this.rig(C), G));
    let n = norm(cross(D, B)); if (dot(n, this.way(from)) < 0) n = mulv(n, -1); B = norm(sub(add(this.rig(C), mulv(n, gap)), G)); const o = b.into(B); return {H, reach, B: [o[0], o[1], -o[2]]};
  }
  // the left hand at the spot G
  grab(t, G) { const b = this.body(t), v = b.into(sub(this.rig(G), b.SL)); return {H: [v[0], v[1], -v[2]], reach: len(v)}; }
  hit(t, S, H, {back = .3, ...o} = {}, more = {}) { this.at(t, more); return this.at(t, this.through(t, add(S.P, mulv(S.d, -back)), S.d, H, o)); }
  step(side, t0, t1, to, lift = .06) { return this.mv(t0, t1, {[side]: to}, 'c', lift); }
  grip(t, on = true) { this.put[t] = {...this.put[t], hR: on ? 'grip' : 'open'}; return this; }
}

export default ({ST, SHEATHED, FULL, Keys, clip, nP, nF, nH, kOf, blade}, LEN) => {
  const out = [], base = FULL({...ST, ...SHEATHED});
  // the rows of a clip into keys, one a tick
  const done = (name, s, extra = {}) => {
    const N = LEN[name], ks = s.k.B, loop = extra.round;
    // the blade goes evenly over the great circle from key to key; the edge goes ahead where it is quick, turns slowly where it is not
    const B = [], E = [], rigB = [], W = [];
    for (let t = 0; t <= N; t++) {
      let i = ks.length - 1; while (i > 0 && ks[i][0] > t) i--; const a = norm(ks[i][1]), z = ks[i + 1] && norm(ks[i + 1][1]), w = z ? Math.acos(clamp(dot(a, z), -1, 1)) : 0;
      const v = !z ? a : w < 50 * DEG ? norm(s.val('B', t)) : about(a, norm(cross(a, z)), w * clamp((t - ks[i][0]) / (ks[i + 1][0] - ks[i][0]), 0, 1));
      W[t] = s.body(t); B[t] = [v[0], v[1], -v[2]]; rigB[t] = W[t].out(B[t]);
    }
    const flat = (e, b) => sub(e, mulv(b, dot(e, b))), wish = t => {
      const a = rigB[Math.max(0, t - 1)], b = rigB[Math.min(N, t + 1)], v = flat(sub(b, a), rigB[t]), w = clamp((len(v) / 2 - .10) / .22, 0, 1), e = s.val('E', t), k = flat(W[t].out([e[0], e[1], -e[2]]), rigB[t]);
      return add(len(k) > .1 ? mulv(norm(k), 1 - w) : [0, 0, 0], len(v) > 1e-6 ? mulv(norm(v), w * (loop ? 0 : 1)) : [0, 0, 0]);
    };
    for (let t = 0; t <= N; t++) {
      const b = rigB[t], want = flat(wish(t), b); if (!t) { E[0] = norm(want); continue; }
      const n = cross(rigB[t - 1], b), k = len(n), e = norm(flat(k > 1e-6 ? about(E[t - 1], mulv(n, 1 / k), Math.atan2(k, dot(rigB[t - 1], b))) : E[t - 1], b));
      E[t] = len(want) < .12 ? e : about(e, b, clamp(Math.atan2(dot(cross(e, want), b), dot(e, want)), -ROLL, ROLL));
    }
    // how high the hips can be over the feet that stand: a leg does not get longer; the limit comes and goes by .02 a tick
    const room = t => { if (s.val('lf', t)[0] > .5) return 9; return Math.min(...[['L', 1], ['R', -1]].map(([side, k]) => { const [a, up, b] = s.own(W[t], s.val(side, t)); return up + Math.sqrt(Math.max(.16, .555 - (a - k * .125) ** 2 - b * b)) - HIP; })); };
    const ROOM = Array.from({length: N + 1}, (_, t) => room(t)), low = t => { let m = 9; for (let k = -14; k <= 14; k++) { const u = loop ? (t + k + N) % N : t + k; if (u >= 0 && u <= N) m = Math.min(m, ROOM[u] + .02 * Math.abs(k)); } return m; };
    const keys = Keys();
    for (let t = 0; t <= N; t++) {
      const c = s.get(t), w = c.lf < .5 ? Math.min(c.hy, low(t)) : c.hy, sink = w - c.hy, b = W[t], br = c.br * Math.sin(2 * Math.PI * t / (extra.breath || 64)), hip = [b.h[0], w, b.h[2]];
      const leg = (side, [a, o, k]) => { const l = HIP * k; return [side * (.125 + o), HIP - l * Math.cos(a * DEG), -l * Math.sin(a * DEG)]; }, sole = (side, S, air) => { const a = s.own(b, S), e = leg(side, air); return a.map((x, i) => x + (e[i] - x) * c.lf); };
      const SL = [b.SL[0], b.SL[1] + sink, b.SL[2]], H = norm([c.H[0], c.H[1], -c.H[2]]), D = sub(add(b.SL, b.out(mulv(H, c.reach))), SL), G = add(SL, mulv(D, Math.min(1, .585 / len(D)))), hilt = add(G, add(mulv(rigB[t], c.gP), mulv(norm(sub(b.neck, add(G, [0, .1, 0]))), c.gO))), hR = b.into([hilt[0] - hip[0], 0, hilt[2] - hip[2]]);
      const L = s.rig(c.look), f = rot(b.C, [0, 0, -1]), d = sub(L, b.neck), y0 = Math.atan2(-f[0], -f[2]), dy = Math.atan2(-d[0], -d[2]) - y0, y1 = y0 + clamp(dy - 2 * Math.PI * Math.round(dy / 2 / Math.PI), -66 * DEG, 66 * DEG), r = Math.hypot(d[0], d[2]);
      keys.k(t, {...(t ? {} : base), pos: c.lf > 0 ? hip.map(x => x / kOf(c.lf)) : nP(...hip), rot: [c.rot[0], b.yaw, c.rot[2]], tor: [c.tor[0] + 1.1 * br, c.tor[1], c.tor[2]], head: gaze(b.C, b.neck, [b.neck[0] - r * Math.sin(y1), L[1], b.neck[2] - r * Math.cos(y1)]).map((x, i) => x * c.wl + c.head[i]), lf: c.lf, fL: nF('L', ...sole(1, c.L, c.legL)), fR: nF('R', ...sole(-1, c.R, c.legR)),
        aL: [40, 14, .92], aR: c.aR, pL: c.pL, pR: c.pR, kL: c.kL, kR: c.kR, plR: nH(hR[0], hilt[1], hR[2]), plwR: c.gR, bwR: c.bwR, bzR: 34, hatT: c.hatT, hairS: c.hairS, skW: c.skW, ...blade(G, rigB[t], {pos: hip, yaw: b.yaw, edge: E[t]}), ...s.put[t]}, 'l');
    }
    delete extra.round; delete extra.breath;
    const m = [s.m[0], s.m[1]]; out.push({...clip(name, keys, {blend: 3, flow: true, denseKeys: [], ...extra}), marker: {at: m, back: s.sg < 0}});
    return s;
  };

  // ================================================================ on guard at her home, turned away from him to the right and a little back; the sword low before her, across her knees
  const G0 = {at: HOME, yaw: 90, hy: -.135, rot: [-4, 0, 0], tor: [-7, -14, 0], H: [-.02, -.80, .60], reach: .55, B: [-.62, -.30, .72], aR: [2, 18, .95], look: [7, 1.4, .4], br: 1};
  const WIDE = [.19, .30, -.20, -.34], stand = s => { s.k.L = [[0, s.spot(0, WIDE[0], WIDE[1]), 'l', 0]]; s.k.R = [[0, s.spot(0, WIDE[2], WIDE[3]), 'l', 0]]; return s; };
  const home = (o = {}, w = {m: HOME}) => { const z = stand(new Part({...G0, L: [0, 0, 0], R: [0, 0, 0], at: o.at || HOME}, w)); return new Part({...G0, L: z.val('L', 0), R: z.val('R', 0), ...o}, w); };
  const {look: AWAY, ...REST} = G0, back = (s, t, o = {}) => s.at(t, {...REST, ...o});
  // steps on the way: a foot comes down at every tick of `falls`, the first one with `first`; it stands where she is in the middle of its stand
  const walk = (s, falls, first, w = .14, lift = .06, ahead = .03) => { for (let i = 1; i < falls.length; i++) { const side = (i % 2 === 1) === (first === 'L') ? 'L' : 'R', t = falls[i], d = t - falls[i - 1]; s.step(side, falls[i - 1], t, s.spot(t + d * .6, side === 'L' ? w : -w, ahead), lift); } return s; };
  const FEET = (() => { const s = home(); return {L: s.val('L', 0), R: s.val('R', 0)}; })();
  {
    const s = home();
    s.at(20, {at: [2.225, -1.02], hy: -.150, tor: [-8.6, -12, .8], H: [.0, -.82, .57], B: [-.60, -.34, .72], aR: [5, 16, .955]});
    s.hold(23, 'look').at(28, {look: [4, 1.5, 6]}).hold(39, 'look').at(45, {look: AWAY});
    s.at(43, {at: [2.18, -.985], hy: -.128, tor: [-6.4, -17, -.6], H: [-.04, -.79, .61], B: [-.65, -.27, .71], aR: [1, 19, .95]}); back(s, 64);
    done('al_stand', s, {round: true});
  }
  { // ---- on the spot: two quick low steps, the hips stay level
    const s = home({br: 0, hy: -.20, rot: [-8, 0, 0], tor: [-10, -14, 0]}); const L = FEET.L, R = FEET.R, near = (P, k) => P.map((x, i) => (i === 1 ? 0 : x + ([HOME[0], 0, HOME[1]][i] - x) * k));
    s.at(0, {L: near(L, .1), R: near(R, .1)}); s.step('L', 0, 3, near(L, .5), .06).step('L', 3, 6, near(L, .1), .02).hold(12, 'L'); s.hold(6, 'R').step('R', 6, 9, near(R, .5), .06).step('R', 9, 12, near(R, .1), .02);
    s.at(3, {hy: -.18, tor: [-11, -9, 0], aR: [10, 20, .94]}).at(6, {hy: -.20, tor: [-10, -14, 0]}).at(9, {hy: -.18, tor: [-11, -19, 0], aR: [-6, 20, .94]}).at(12, {hy: -.20, tor: [-10, -14, 0], aR: G0.aR});
    done('al_step', s, {round: true});
  }
  { // ---- out of the petals: down on both feet, deep, up
    const s = home({hy: .70, lf: 1, yaw: 30, rot: [5, 0, 0], tor: [2, 24, 0], H: [.70, .50, .50], B: [.55, .80, .22], aR: [70, 70, .93], legL: [48, .05, .70], legR: [-30, .05, .84], hairS: -.6, skW: -.5, look: [4, .4, 1]});
    s.at(3, {hy: .46}, 'l').at(5.9, {hy: -.06, legL: [22, .07, .90], legR: [-24, .07, .92]}, 'l').hold(5, 'lf').at(6, {lf: 0}, 'l');
    s.at(6, {yaw: 62, rot: [-5, 0, 0], tor: [-12, 6, 0], H: [.66, -.10, .74], B: [.42, .20, .88], aR: [50, 60, .93], hairS: .2, skW: .3});
    s.at(8.4, {hy: -.38, yaw: 78, rot: [-9, 0, 0], tor: [-24, -10, 0], H: [.36, -.72, .58], B: [-.10, -.24, .96], aR: [34, 40, .92], hairS: .8, skW: .7, look: [5, .8, .4]}).at(10, {hy: -.39}).hold(12, 'look').at(17, {look: AWAY}); back(s, 20); s.at(20, {hairS: 0, skW: 0});
    done('al_in', s, {blend: 1});
  }
  { // ---- a short turn over the right shoulder, gone
    const s = home(); s.at(2.4, {yaw: 104, hy: -.21, tor: [-12, 14, 0], H: [.10, -.70, .70], B: [-.62, -.20, .76], look: [5, 1.5, -4], hairS: .3}); s.at(5, {yaw: 196, hy: -.07, tor: [-5, 12, 0], H: [.72, -.30, .60], B: [.78, .10, .60], aR: [20, 50, .93], hairS: .9, skW: .9, look: [-1, 1.6, -7]}).at(10, {yaw: 232, hy: -.10, tor: [-7, 0, 0]});
    s.step('R', 1, 5, s.spot(8, -.17, -.14), .09).step('L', 3.6, 7.6, s.spot(9, .17, .22), .06); done('al_out', s);
  }

  // ================================================================ a spear out of his right side, his beat and hers: she stays to the right of it, so that the blow is seen between the two
  const SIDE = SPEAR.side, ST2 = [.21, .36, -.20, -.36], guard = {
    al_b1: s => { // over the shoulder and down on it with the weight, through to the ground
      s.at(3, {at: [2.30, -1.16], yaw: 62, hy: -.05, rot: [0, 0, 0], tor: [4, -22, 0], H: [.52, .72, -.30], B: [.10, .60, -.80], look: SIDE.P, aR: [50, 30, .93]});
      s.at(5.6, {at: [2.32, -1.04], yaw: 52, hy: -.08, tor: [0, -8, 0], H: [.26, .94, .20], B: [.02, .96, -.10], hairS: -.4, skW: -.2});
      s.at(8, {at: [2.30, -.90], yaw: 44, hy: -.26, tor: [-15, 10, 0], rot: [-8, 0, 0]}).hit(8, SIDE, [.10, .02, .98], {from: [0, 1, 0], back: .16}, {aR: [-34, 40, .96], hairS: .6, skW: .6});
      s.hit(9.4, SIDE, [.12, -.18, .96], {from: [0, 1, 0], back: .16}, {at: [2.29, -.88], hy: -.31, tor: [-20, 13, 0]});
      s.at(11, {H: [.44, -.66, .60], B: [.62, -.42, .66], hy: -.38, tor: [-28, 16, 0]}).at(13, {H: [.50, -.76, .36], B: [.74, -.36, .50], hy: -.36, tor: [-24, 10, 0], hairS: .1, skW: .1}).at(16.4, {H: [.26, -.86, .42], B: [.20, -.40, .88], hy: -.25, tor: [-15, -4, 0]});
    },
    al_b2: s => { // the flat from below, the whole body rises with it
      s.at(3.6, {at: [2.34, -1.04], yaw: 74, hy: -.34, rot: [-8, 0, 0], tor: [-24, 18, 0], H: [-.14, -.90, .40], B: [-.72, -.42, .30], look: SIDE.P, aR: [36, 26, .92]});
      s.at(8, {at: [2.30, -.92], yaw: 48, hy: -.16, tor: [-9, -2, 0], rot: [-5, 0, 0]}).hit(8, SIDE, [.16, -.50, .85], {from: [0, -1, 0], back: .16}, {aR: [-20, 36, .95], hairS: .3, skW: .4});
      s.hit(9.4, SIDE, [.18, -.30, .93], {from: [0, -1, 0], back: .16}, {hy: -.10, tor: [-3, -6, 0]});
      s.at(11.4, {H: [.34, .72, .60], B: [.42, .88, -.16], hy: -.02, yaw: 44, tor: [7, -18, 0], rot: [0, 0, 0], aR: [-38, 40, .96]}).at(13.4, {H: [.44, .82, .30], B: [.56, .56, -.60], hy: -.04, tor: [6, -22, 0], hairS: -.2, skW: 0});
    },
    al_b3: s => { // once round over the right shoulder; the blade, upright, comes round with her and carries it on
      s.at(1.8, {yaw: 120, hy: -.22, tor: [-13, 18, 0], H: [.10, -.70, .70], B: [-.50, -.20, .84], look: [3, 1.5, -5]}); s.hold(.4, 'wl').at(2, {wl: 0}).hold(5.4, 'wl').at(7.8, {wl: 1}); s.at(5.2, {at: [2.34, -.98], yaw: 300, hy: -.13, tor: [-6, -4, 0], H: [.90, -.28, .34], B: [.80, .58, .10], look: SIDE.P, aR: [20, 70, .95], hairS: 1, skW: 1});
      s.at(8, {at: [2.30, -.90], yaw: 404, hy: -.21, tor: [-9, 4, 0], rot: [-6, 0, 0]}).hit(8, SIDE, [.30, -.48, .82], {from: [0, 0, -1], back: .16}, {aR: [-30, 50, .95]});
      s.hit(9.4, SIDE, [.22, -.42, .88], {from: [0, 0, -1], back: .16}, {yaw: 410, hy: -.23}); s.at(11.6, {H: [-.30, -.22, .93], B: [-.78, .44, .44], yaw: 420, hy: -.20, tor: [-8, 24, 0], hairS: .4, skW: .5}).at(13.4, {H: [-.44, -.44, .80], B: [-.94, .06, .30], tor: [-8, 26, 0]});
    },
  };
  for (const [name, go] of Object.entries(guard)) {
    const s = home(), turn = name === 'al_b3' ? 360 : 0; go(s); s.hold(13.4, 'at', 'yaw').hold(13, 'look').at(18, {look: AWAY}); back(s, 22, {yaw: G0.yaw + turn}); s.at(22, {hairS: 0, skW: 0});
    if (turn) s.step('R', 1.6, 4.8, s.spot(8, ST2[2], ST2[3]), .09).step('L', 3.6, 7.4, s.spot(8, ST2[0], ST2[1]), .10); else s.step('R', 1, 4, s.spot(8, ST2[2], ST2[3]), .05).step('L', 4, 7.4, s.spot(8, ST2[0], ST2[1]), .09);
    s.step('L', 14, 18, FEET.L, .05).step('R', 17, 21, FEET.R, .04); done(name, s);
  }

  { // ================================================================ one cut through her; the marker carries her along. The sword trails wide on her left, one sweep across at the enemy's breast, out of it in a long low slide with her back to her
    const s = home({at: [0, 0]}, {m: [0, 0]});
    s.at(1.7, {B: [.50, -.62, .50], H: [.40, -.80, .40]}).at(3.8, {yaw: 34, hy: -.42, rot: [-12, 0, 0], tor: [-24, -24, 0], H: [.74, -.62, .02], B: [.62, -.12, -.77], look: [0, 1.4, 12], aR: [54, 26, .90], hairS: -.4, skW: -.3});
    s.at(6, {yaw: 14, hy: -.32, rot: [-26, 0, 0], tor: [-17, -26, 0], H: [.80, -.46, -.10], B: [.66, .02, -.75], aR: [30, 34, .90], hairS: 1, skW: 1}).at(8.6, {yaw: 8, hy: -.30, tor: [-16, -34, 0], H: [.92, -.24, .02], B: [.80, .10, -.59], aR: [64, 24, .92]});
    s.at(10, {yaw: 0, hy: -.34, rot: [-20, 0, 0], tor: [-13, 2, 0], H: [.36, .02, .93], B: [.42, .10, .90], aR: [-20, 44, .95]}).at(11.4, {yaw: -4, tor: [-10, 30, 0], H: [-.44, .16, .88], B: [-.86, .20, .46], rot: [-14, 0, 0]});
    s.at(13.4, {hy: -.40, tor: [-14, 42, 0], H: [-.60, .30, .74], B: [-.88, .34, -.32], rot: [-10, 0, 0], aR: [-46, 40, .96], hairS: .9, skW: .9}).at(16.6, {hy: -.41, yaw: -6, tor: [-17, 38, 0], H: [-.60, .20, .78], B: [-.90, .24, -.36], aR: [-40, 38, .96], hairS: -.3, skW: -.2});
    s.at(20, {hy: -.22, yaw: 0, tor: [-7, 10, 0], rot: [-5, 0, 0], H: [.34, .06, .94], B: [.30, .62, .72], aR: [-8, 24, .95], hairS: 0, skW: 0}).at(22, {hy: -.14, tor: [-4, -8, 0], H: [.60, -.72, .34], B: [.66, -.66, .36]}).at(28, {hy: -.10, yaw: 2, tor: [-3, -10, 0], rot: [-3, 0, 0], H: [.54, -.78, .32], B: [.58, -.68, .46], aR: [4, 16, .95]});
    s.step('R', .4, 2.8, [.24, 0, -.44], .04).step('L', 2, 3.8, [-.18, 0, .30], .05).step('R', 4, 6.4, [.15, 0, .58], .18).hold(4.4, 'L').step('L', 4.4, 6.6, [-.16, 0, -.62], .05).step('L', 6.8, 9.4, [-.16, 0, .60], .18).step('R', 7, 9.6, [.16, 0, -.56], .05).step('R', 9.8, 12.4, [.22, 0, .56], .12).step('L', 10.6, 13, [-.24, 0, -.52], .02);
    s.hold(17, 'L', 'R').step('L', 17.4, 20.6, [-.17, 0, -.18], .04).step('R', 19.4, 22.6, [.16, 0, .16], .04); done('al_dash', s);
  }

  // ================================================================ the great wave: she holds it as scene j leaves her (SEAL0), it presses her back a hand's breadth; at 30 one cut from her left low up to the right, at 44 it is over
  {
    const N1 = 24, hold = t => { const j = t % 2 ? 1 : -1, w = Math.sin(t * 1.9), p = Math.min(1, t / N1), k = .3 + .7 * p; return {w, j, p, k, B: norm(SEAL0.B), P: add(EDGE, [.010 * w * k - .08 * Math.max(0, 1 - t / 12) ** 2, .010 * j * k - .03 * p, -.05 * p])}; };
    const s = new Part({...SEAL0}, {}), B0N = norm(SEAL0.B);
    for (let t = 0; t <= N1; t++) {
      const {w, j, p, k, P} = hold(t); if (t) s.at(t, {at: [0, -.03 - .05 * p + .003 * w * k], hy: -.33 - .03 * p - .004 * j * k, tor: [-19 - .8 * j * k + 3 * p, -12 + .8 * w * k, .5 * w * k], hatT: [2 * p, .8 * w * k, 0]}, 'l');
      s.at(t, {...s.grab(t, add(P, mulv([-B0N[0], B0N[1], B0N[2]], -.64))), B: [B0N[0] + .012 * w * k, B0N[1], B0N[2] - .10 * p]}, 'l');
    }
    s.grip(0); s.hold(N1, 'yaw', 'rot', 'look', 'hairS', 'skW'); s.hold(N1, 'gR').at(26.4, {gR: 0, aR: [36, 40, .92]}); s.grip(25, false); s.at(28, {at: [-.04, -.20], hy: -.44, yaw: -24, tor: [-24, -34, 0], rot: [-11, 0, 0], H: [.80, -.54, .26], reach: .55, B: [.70, -.40, -.60], look: [-.5, 1.6, 9], hatT: [0, 0, 0]});
    s.at(30, {at: [.0, .04], yaw: -4, hy: -.26, tor: [-10, 4, 0], H: [.18, .0, .98], B: [.30, .32, .90], aR: [-20, 50, .94], hairS: 1, skW: 1}).at(31.4, {H: [-.34, .60, .72], B: [-.60, .70, .38]});
    s.at(33.4, {at: [.04, .14], hy: -.12, yaw: 10, tor: [4, 30, 0], rot: [-3, 0, 0], H: [-.44, .80, .40], B: [-.72, .62, -.30], aR: [-44, 40, .96], hatT: [-4, 0, .02]}).at(39, {at: [.04, .17], hy: -.15, tor: [2, 30, 0], H: [-.34, .88, .33], B: [-.62, .56, -.55], hairS: .6, skW: .5});
    s.at(47, {hy: -.12, tor: [-3, 10, 0], yaw: 34, H: [.02, .0, 1], B: [-.10, .52, .84], hairS: .1, skW: .1, hatT: [0, 0, 0], aR: [0, 20, .95]}).hold(46, 'look').at(54, {look: AWAY});
    s.hold(44, 'at').at(60, {...REST, at: [0, 0]}); s.hold(N1, 'L', 'R').step('L', 25, 29.4, [-.20, 0, .44], .07).step('R', 28.6, 32.4, [.24, 0, -.34], .03); const E = home({at: [0, 0]}, {}); s.step('R', 43, 49, E.val('R', 0), .06).step('L', 48, 55, E.val('L', 0), .06); done('al_seal', s);
  }

  // ================================================================ the great blade from behind: down under the one that passes over his head at 22, then she takes the next two from under it (it turns level at 1.5, her hat stays below that), both hands on the hilt; each throws her half a step.
  // She stands to the side of it, not between it and the lens: he sees the two blades meet past her hat
  for (const [name, m] of [['al_gate_a', 1], ['al_gate_b', -1]]) {
    const s = home(), a = m > 0, P1 = [-.85 * m, 1.5, -.85], P2 = [.85 * m, 1.5, -.85], D1 = norm([m, 0, 1]), D2 = norm([-m, 0, 1]), side = (x, k = 1) => (x * m * k > 0 ? x : x * .55) * m * k, Y1 = 180 + 72 * m, Y2 = 180 - 72 * m, by = [-.8 * m, 1.3, -4];
    s.at(5, {at: [1.95, -1.10], yaw: 118, hy: -.28, rot: [-9, 0, -6], tor: [-13, 6, 0], H: [.10, -.78, .62], B: [-.30, -.26, .92], aR: [30, 40, .93], look: [2, 1.2, -5]});
    s.at(12, {at: [1.0, -1.46], yaw: 158, hy: -.36, rot: [-10, 0, -10], tor: [-18, 4, 0], H: [.66, -.66, .30], B: [.86, -.16, .20], hairS: .6, skW: .8}).at(19, {at: [.32 * m + .1, -1.60], yaw: 184, hy: -.45, rot: [-10, 0, -4], tor: [-30, 2, 0], H: [.70, -.66, .20], B: [.90, -.10, -.06], look: by});
    s.at(24, {at: [.32 * m, -1.62], yaw: 180 + 22 * m, hy: -.45, tor: [-30, 0, 0], hairS: .2, skW: .3}); s.hold(10, 'bwR').at(15, {bwR: 1}).hold(23, 'bwR').at(27, {bwR: 0, aR: [30, 30, .9]}); s.put[14] = {hR: 'brim'}; s.grip(27, false);
    // from below, with the hips
    s.at(30, {yaw: Y1 - 16 * m, hy: -.41, rot: [-7, 0, 0], tor: [-20, a ? -18 : 14, 0], H: a ? [.50, -.80, .30] : [-.10, -.86, .50], B: a ? [.72, -.42, -.42] : [-.62, -.46, .60]}); s.hold(30, 'gR').at(33, {gR: .9}); s.grip(31);
    s.at(34, {at: [side(.42), -1.52], yaw: Y1, hy: -.42, rot: [-10, 0, 0], tor: [-19, a ? 8 : 0, 0]}); s.at(34, s.through(34, P1, D1, [-.40, -.16, .90], {from: [0, -1, 0]}));
    s.at(36, {at: [side(.58), -1.36], hy: -.40, tor: [-16, a ? 6 : 0, 0], rot: [-8, 0, 0]}); s.at(36, s.through(36, add(P1, mulv(D1, .16)), D1, [-.40, .04, .91], {from: [0, -1, 0]}));
    s.hold(36, 'gR').at(39, {gR: 0, aR: [20, 40, .94]}); s.grip(38, false); s.at(38.6, {at: [side(.60), -1.34], yaw: Y1 + 6 * m, hy: -.20, rot: [-2, 0, 0], tor: [2, a ? 16 : -14, 0], H: a ? [-.20, .84, .50] : [.40, .82, .40], B: a ? [-.60, .74, .10] : [.60, .74, -.10], look: [1.2 * m, 1.3, -4], hairS: -.4, skW: -.2});
    // round over the head and down on the other one
    s.at(42, {at: [.10 * m, -1.54], yaw: 180 + 8 * m, hy: -.24, tor: [-4, a ? -14 : 14, 0], H: [.26, .94, .10], B: a ? [.30, .74, -.60] : [-.20, .74, -.62], rot: [0, 0, 0], look: P2, aR: [40, 30, .92]});
    s.hold(42, 'gR').at(44.6, {gR: .9}); s.grip(44); s.at(45, {at: [side(.42, -1), -1.52], yaw: Y2, hy: -.43, tor: [-21, a ? 6 : 0, 0], rot: [-8, 0, 0], hairS: .7, skW: .7}); s.at(45, s.through(45, P2, D2, [-.40, .16, .90], {from: [0, 1, 0]}));
    s.at(47, {at: [side(.58, -1), -1.35], hy: -.46, tor: [-25, a ? 10 : -4, 0]}); s.at(47, s.through(47, add(P2, mulv(D2, .16)), D2, [-.40, .06, .91], {from: [0, 1, 0]}));
    s.hold(47.4, 'gR').at(50, {gR: 0, aR: [20, 30, .93]}); s.grip(49, false); s.at(50, {at: [side(.60, -1), -1.33], hy: -.43, tor: [-28, a ? 16 : -14, 0], H: a ? [.10, -.76, .62] : [.42, -.70, .56], B: a ? [-.30, -.42, .85] : [.78, -.36, .50]}).at(54, {hy: -.41, tor: [-25, a ? 12 : -8, 0], hairS: .1, skW: .1});
    s.hold(53, 'at', 'yaw', 'look').at(60, {look: [3, 1.5, -3]}).at(68, {look: AWAY}); s.at(61, {at: [.75, -1.30], yaw: a ? 116 : 170, hy: -.17, rot: [-6, 0, 0], tor: [-11, -4, 0], H: [.10, -.78, .60], B: [-.10, -.36, .92]}); back(s, 73); back(s, 81);
    s.step('R', 1, 4.4, s.spot(6, -.30, -.04), .06).step('L', 3.6, 7, s.spot(8, .26, .10), .06);
    for (let t = 7; t <= 20; t++) s.at(t, {L: s.spot(t, .29, .16), R: s.spot(t, -.27, -.12)}, 'l');                         // (she slides on both feet)
    s.hold(24, 'L', 'R').step('R', 24, 29, s.spot(34, -.20, -.36), .04).step('L', 28.6, 33.4, s.spot(34, .22, .38), .07);
    for (let t = 34; t <= 37; t++) s.at(t, {L: s.spot(t, .22, .38), R: s.spot(t, -.20, -.36)}, 'l');                         // (it drives her)
    s.step('R', a ? 37 : 37.2, a ? 41.6 : 40.4, s.spot(44, -.20, -.30), .07).step('L', 39.2, 43.4, s.spot(45, .22, .38), .09);
    for (let t = 45; t <= 48; t++) s.at(t, {L: s.spot(t, .22, .38), R: s.spot(t, -.22, -.36)}, 'l');
    walk(s, [54, 58, 62, 66, 70], 'L', .15, .06); s.step('L', 70, 73, FEET.L, .05).step('R', 73, 76, FEET.R, .04); done(name, s);
  }
  { // ================================================================ behind his back: a spear from the right, from the left, from the right, between his. She takes each from outside, half a block and more off the line from the lens to him; the second one with the blade across behind his back
    const s = home(), [X, Y] = [SPEAR.round(1), SPEAR.round(-1)], bk = .24, below = [0, -1, 0], above = [0, 1, 0], EAST = [1.32, -.30], MID = [1.20, -.90];
    // half a step in; the first from below, out of the knees
    s.at(9, {at: [2.02, -.94], yaw: 118, hy: -.19, tor: [-10, -8, 0], H: [.04, -.80, .60], B: [-.46, -.34, .82], aR: [14, 24, .95]}).hold(6, 'look').at(12, {look: X.V}); s.at(21, {at: [1.50, -.44], yaw: 186, hy: -.24, rot: [-7, 0, 0], tor: [-13, 6, 0], H: [.10, -.80, .59], B: [-.20, -.42, .88]});
    s.at(25, {at: [1.42, -.36], yaw: 200, hy: -.36, tor: [-21, -16, 0], H: [.50, -.80, .30], B: [.66, -.46, -.10], aR: [36, 28, .93]}); s.at(29, {at: EAST, yaw: 222, hy: -.20, tor: [-8, 6, 0], rot: [-5, 0, 0]}).hit(29, X, [-.10, -.26, .96], {from: below, back: bk}, {aR: [-22, 44, .95], hairS: .4, skW: .4});
    s.hit(30.4, X, [-.08, -.04, .99], {from: below, back: bk}, {hy: -.14, tor: [-3, 8, 0]}); s.at(31.8, {H: [-.18, .74, .64], B: [-.40, .90, .10], hy: -.12, tor: [2, 12, 0]});
    // in behind him, low, the blade over the shoulder; down on the second, across his back
    s.hold(30.8, 'at', 'yaw', 'look').at(35.4, {at: [1.25, -.85], yaw: 238, hy: -.36, rot: [-10, 0, 0], tor: [-20, 14, 0], H: [.50, .30, .81], B: [.54, .78, -.30], hairS: .8, skW: .8, aR: [50, 40, .92]}).at(37, {look: Y.V});
    s.at(39, {hy: -.24, rot: [-6, 0, 0], tor: [-8, 14, 0], H: [.48, .74, .46], B: [.50, .82, -.26], hairS: .2, skW: .3, aR: [24, 40, .94]}).at(43.6, {at: [1.22, -.90], yaw: 256, hy: -.10, tor: [5, 6, 0], H: [.34, .94, -.04], B: [.24, .76, -.60]});
    s.at(47, {at: MID, yaw: 284, hy: -.30, tor: [-14, 4, 0], rot: [-8, 0, 0]}).hit(47, Y, [.0, .02, 1], {from: above, back: .3}, {aR: [-14, 50, .95], hairS: .6, skW: .6}); s.hit(48.4, Y, [-.02, -.16, .98], {from: above, back: .3}, {hy: -.36, tor: [-20, 7, 0]});
    s.at(50, {H: [.10, -.72, .68], B: [.0, -.42, .90], hy: -.42, tor: [-26, 6, 0]});
    // back again, the blade trails over the water; up out of the knees with both hands
    s.hold(49.6, 'at', 'yaw', 'look').at(54.4, {at: [1.25, -.75], yaw: 214, hy: -.43, rot: [-12, 0, 0], tor: [-26, -8, 0], H: [.66, -.70, .30], B: [.72, -.30, .30], hairS: .7, skW: .8, aR: [50, 40, .92]}).at(56, {look: X.V});
    s.at(60.6, {at: [1.42, -.38], yaw: 196, hy: -.40, rot: [-9, 0, 0], tor: [-24, -18, 0], H: [.50, -.80, .30], B: [.64, -.42, .20], hairS: .1, skW: .1}).hold(62.2, 'gR').at(64.2, {gR: .9}); s.grip(63);
    s.at(65, {at: EAST, yaw: 226, hy: -.19, tor: [-8, 6, 0], rot: [-5, 0, 0]}).hit(65, X, [-.20, -.30, .93], {from: below, back: bk}, {hairS: .5, skW: .6}); s.hit(66.6, X, [-.18, -.06, .98], {from: below, back: bk}, {hy: -.12, tor: [-3, 9, 0]});
    s.hold(66.6, 'gR').at(69.4, {gR: 0, aR: [-14, 46, .95]}); s.grip(68, false); s.at(69, {H: [-.24, .80, .55], B: [-.44, .88, .14], hy: -.08, tor: [5, 16, 0]}).at(72.6, {H: [-.10, .70, .70], B: [-.30, .90, .30], hy: -.09, tor: [2, 10, 0], hairS: .1, skW: .1});
    // home
    s.hold(68, 'at', 'yaw').hold(72, 'look').at(79, {look: AWAY}); s.at(79, {at: [1.84, -.80], yaw: 150, H: [.20, -.30, .93], B: [.10, .30, .95], hy: -.15, rot: [-5, 0, 2], tor: [-6, -6, 0], aR: [10, 24, .95]}); back(s, 88); back(s, 92);
    s.step('L', 7, 11, s.spot(13, .20, .22), .06).step('R', 10.6, 15, s.spot(17, -.20, -.16), .07).step('L', 15, 19.4, s.spot(21, .20, .26), .06).step('R', 19, 22.6, s.spot(26, -.22, -.30), .05).step('L', 23.6, 28.4, s.spot(29, .20, .34), .07);
    s.step('R', 30.8, 33.6, s.spot(35, -.18, .16), .08).step('L', 32.6, 36, s.spot(37.6, .20, .10), .08).step('R', 35.6, 38.6, s.spot(43, -.20, -.10), .06);
    s.step('R', 40, 43, s.spot(47, -.22, -.32), .05).step('L', 42, 46.2, s.spot(47, .20, .36), .08);
    s.step('R', 49.6, 52.6, s.spot(54.4, -.20, .10), .08).step('L', 51.8, 55.6, s.spot(58, .20, .10), .08).step('R', 55, 58.6, s.spot(63, -.22, -.30), .07).step('L', 60.2, 64.4, s.spot(65, .20, .36), .07);
    s.step('R', 70, 74, s.spot(76, -.17, -.02), .06).step('L', 73.6, 77.6, s.spot(80, .17, .06), .06).step('R', 77.4, 81, s.spot(83, -.17, -.04), .05).step('L', 81, 84.6, FEET.L, .05).step('R', 84, 87.6, FEET.R, .05); done('al_round', s);
  }

  // ================================================================ the clock. a = her place round the middle (degrees clockwise from f), she looks outward, her back to his. The six spears come high out of the ring, one every d ticks; every blow ends where the next one begins
  const RINGM = {m: [0, 0], back: true}, AT = (a, r = 1.46) => [r * Math.sin(a * DEG), r * Math.cos(a * DEG)], A0 = 113;
  const B0 = {at: AT(A0), yaw: A0 - 180 + 8, hy: -.13, rot: [-4, 0, 0], tor: [-7, -8, 0], H: [.10, -.34, .93], reach: .54, B: [.34, .74, .58], look: [4.8, 2.2, -2.2], aR: [10, 26, .95], br: 1}, SET = [.19, .30, -.20, -.30];
  const inring = (o = {}) => { const mk = x => new Part({...B0, L: [0, 0, 0], R: [0, 0, 0], ...x}, RINGM), g = mk({}); return mk({L: g.spot(0, SET[0], SET[1]), R: g.spot(0, SET[2], SET[3]), ...o}); };
  // on one knee at his right, the blade low before her: so she waits for the light, and so she stays while the spears are his
  const KNEEL = {...B0, yaw: A0 - 180 + 14, hy: -.39, rot: [-6, 0, 0], tor: [-34, -4, 0], H: [.26, -.82, .50], B: [.44, -.26, .86], aR: [14, 22, .94]}, kneel = (o = {}) => { const mk = x => new Part({...KNEEL, L: [0, 0, 0], R: [0, 0, 0], ...x}, RINGM), g = mk({}); return mk({L: g.spot(0, .20, .30), R: g.spot(0, -.17, -.36), ...o}); };
  { // ---- out of the petals behind him: down, deep, the sword comes up
    const s = inring({hy: .74, lf: 1, yaw: -112, rot: [6, 0, 0], tor: [2, 22, 0], H: [.60, .62, .50], B: [.40, .88, .10], aR: [70, 70, .93], legL: [50, .05, .70], legR: [-28, .05, .84], hairS: -.6, skW: -.5, look: [2, .4, -3]});
    s.at(4, {hy: .56}, 'l').at(7.8, {hy: -.04, legL: [20, .07, .91], legR: [-22, .07, .92]}, 'l').hold(7, 'lf').at(8, {lf: 0}, 'l'); s.at(8, {yaw: -62, rot: [-5, 0, 0], tor: [-11, 6, 0], H: [.66, .02, .75], B: [.50, .30, .80], aR: [50, 60, .93], hairS: .3, skW: .4});
    s.at(10.6, {hy: -.39, yaw: -46, rot: [-9, 0, 0], tor: [-25, -10, 0], H: [.36, -.70, .60], B: [.24, -.12, .96], aR: [34, 40, .92], hairS: .8, skW: .7, look: [4, 1.6, -4]}).at(13, {hy: -.41, tor: [-25, -8, 0]}).at(21, {hy: -.35, yaw: KNEEL.yaw, tor: [-17, -6, 0], rot: [-5, 0, 0], H: [.18, -.70, .68], B: [.36, .06, .90], hairS: .1, skW: .1}).hold(20, 'look').at(26, {look: B0.look}); s.at(32, {...KNEEL, hairS: 0, skW: 0}).at(40, {...KNEEL, hairS: 0, skW: 0});
    { const z = kneel(); s.step('R', 14, 17.4, z.val('R', 0), .04).step('L', 18, 21.4, z.val('L', 0), .04); }
    done('al_ring', s, {blend: 1});
  }
  // The blows. sg: on which side of her the spear passes (1 her left, -1 her right); k how large (1 .. .5); the ticks are counted from the hit
  const below = [0, -1, 0], above = [0, 1, 0], BLOW = {
    // out of the knees, from below and across, up over the hat
    rise: (s, t, S, sg, k, w) => {
      s.at(t - 3.4, {hy: w.low - .16 * k, tor: [-18 * k - 3, 20 * sg * k, 0], rot: [-6, 0, 0], H: sg > 0 ? [-.14, -.84, .50] : [.70, -.64, .30], B: sg > 0 ? [-.74, -.34 * k, .50] : [.86, -.34 * k, .10], aR: [34, 28, .93]});
      s.at(t, {hy: w.low + .05 * k, tor: [-3, -4 * sg, 0], rot: [-3, 0, 0]}).hit(t, S, sg > 0 ? [.44, .16 + w.up, .88] : [-.40, .20 + w.up, .86], {from: below, back: w.back}, {aR: [-20, 44, .95], hairS: .4, skW: .4});
      s.hit(t + 1.3, S, sg > 0 ? [.42, .32 + w.up, .84] : [-.38, .36 + w.up, .84], {from: below, back: w.back}, {hy: w.low + .09 * k, tor: [2, -7 * sg, 0]}); s.at(t + 3.2, {H: sg > 0 ? [.50, .82, .28] : [-.34, .90, .26], B: sg > 0 ? [.62, .74, -.26] : [-.62, .74, -.26], hy: w.low + .08 * k, tor: [5, -14 * sg * k, 0]});
    },
    // over the head and down on it with the weight
    fall: (s, t, S, sg, k, w) => {
      s.at(t - 3.4, {hy: w.low + .10 * k, tor: [6, -12 * sg * k, 0], rot: [0, 0, 0], H: [.24 + .16 * sg, .92, -.04], B: [.24 * sg, .62, -.74], aR: [40, 36, .93]}); s.at(t - 1.3, {H: [.18 + .22 * sg, .92, .30], B: [.30 * sg, .94, -.06]});
      s.at(t, {hy: w.low - .05 * k, tor: [-6, 4 * sg, 0], rot: [-5, 0, 0]}).hit(t, S, sg > 0 ? [.40, .44 + w.up, .80] : [-.40, .34 + w.up, .84], {from: above, back: w.back}, {aR: [-24, 46, .95], hairS: .5, skW: .5});
      s.hit(t + 1.3, S, sg > 0 ? [.40, .28 + w.up, .88] : [-.40, .18 + w.up, .88], {from: above, back: w.back}, {hy: w.low - .11 * k, tor: [-12, 8 * sg, 0]}); s.at(t + 3.2, {H: sg > 0 ? [.62, -.52, .58] : [-.34, -.62, .70], B: sg > 0 ? [.84, -.28, .46] : [-.82, -.28, .50], hy: w.low - .15 * k, tor: [-19 * k - 3, 12 * sg * k, 0]});
    },
    // once round over the right shoulder, the blade comes round with her
    turn: (s, t, S, sg, k, w) => {
      s.hold(w.last + 1, 'wl').at(w.last + 3.6, {wl: 0}).hold(t - 2.6, 'wl').at(t - .2, {wl: 1});                                        // (the head goes round with the body)
      s.at(t - 5.4, {hy: w.low - .05, tor: [-9, 14, 0], H: [.66, .0, .75], B: [.70, .50, .55]}); s.at(t - 3, {hy: w.low - .10, tor: [-9, -6, 0], H: [.92, -.10, .36], B: [.52, .84, .16], aR: [20, 70, .95], hairS: 1, skW: 1});
      s.at(t, {hy: w.low - .02, tor: [-6, 2, 0], rot: [-4, 0, 0]}).hit(t, S, [.54, .14 + w.up, .84], {from: w.wide, back: w.back}, {aR: [-30, 56, .95]}); s.hit(t + 1.3, S, [.46, .24 + w.up, .86], {from: w.wide, back: w.back}, {hy: w.low - .05}); s.at(t + 3.2, {H: [-.20, .74, .64], B: [-.62, .76, .20], tor: [-2, 16, 0], hy: w.low - .02, hairS: .4, skW: .5});
    },
    // off both feet over the light, both hands on the hilt, down on it from the air
    leap: (s, t, S, sg, k, w) => {
      s.at(t - 5.6, {hy: w.low - .16, tor: [-20, 6 * sg, 0], rot: [-6, 0, 0]}); s.hold(t - 4.8, 'lf').at(t - 3.8, {lf: 1}, 'l').at(t - 4, {legL: [16, .05, .94], legR: [-10, .05, .95]}).at(t - 1.6, {legL: [84, .06, .56], legR: [22, .07, .62]});
      s.at(t - 3, {hy: .30, tor: [8, -8 * sg, 0], rot: [2, 0, 0], H: [-.10, .96, .06], B: [.10, .60, -.79]}).hold(t - 1.8, 'gR').at(t - .2, {gR: .9}).at(t - 1, {hy: .46}); s.grip(t - 1); s.at(t, {hy: .42, tor: [-10, 4 * sg, 0], rot: [-6, 0, 0]}).hit(t, S, [-.40, .10, .90], {from: above, back: w.back}, {hairS: -.5, skW: -.4});
      s.hit(t + 1.2, S, [-.40, -.06, .90], {from: above, back: w.back}, {hy: .26, legL: [50, .05, .74], legR: [-6, .05, .80]}); s.hold(t + 2.4, 'lf').at(t + 3.2, {lf: 0, hy: w.low - .06, legL: [24, .05, .88], legR: [-20, .05, .90], H: [.10, -.60, .78], B: [.10, -.30, .95], tor: [-20, 8, 0], rot: [-8, 0, 0], hairS: .8, skW: .6}, 'l').hold(t + 1.4, 'gR').at(t + 4.6, {gR: 0, aR: [30, 40, .92]}); s.grip(Math.round(t + 3), false); s.at(t + 3.9, {hy: w.low - .22});
    },
  };
  // the laps: [blow, a, side, how far she is turned from looking straight outward (+ to her right)]. She stands well beside the line from the lens to him, so that he is seen: three blows at his right, across behind him once, three at his left.
  // Every lap begins and ends on her knee at his right (KNEEL): after the last blow she slides across behind him under the line of sight, stays down for his six, and gets up only when his turn is over (al_up)
  const LAPS = {
    al_lap1: {d: 11, low: -.14, size: 1, blows: [['rise', 122, 1, -35], ['fall', 124, -1, 13], ['leap', 129, -1, 55], ['turn', 231, 1, -55], ['rise', 236, 1, -13], ['fall', 238, -1, 27]]},
    al_lap2: {d: 10, low: -.17, size: .9, blows: [['fall', 122, 1, -35], ['rise', 124, -1, 22], ['turn', 229, 1, -72], ['leap', 231, 1, -55], ['fall', 236, 1, -13], ['rise', 238, -1, 27]]},
    al_lap3: {d: 9, low: -.25, size: .62, blows: [['rise', 122, 1, -35], ['fall', 124, -1, 13], ['rise', 129, -1, 55], ['fall', 231, 1, -55], ['rise', 236, 1, -13], ['fall', 238, -1, 27]]},
  };
  for (const [name, {d, low, size, blows}] of Object.entries(LAPS)) {
    const s = kneel(), N = 12 * d; let round = 0;
    const ts = blows.map((_, i) => 8 + d * i), away = blows.map(([kind, a]) => { if (kind === 'turn') round += 360; return a - 180 + round; });
    // where she stands: still from two ticks before a blow to two after it, on the way between
    ts.forEach((t, i) => { const [kind, a, , turn] = blows[i], face = away[i] + turn; if (i) s.hold(ts[i - 1] + (kind === 'turn' ? 1.8 : 2.4), 'at', 'yaw'); if (kind === 'turn') s.at(t - 4.4, {at: AT((a + blows[i - 1][1]) / 2 + 2, 1.55)}); 
      if (kind === 'turn') { const T0 = ts[i - 1] + 1.8, y0 = s.val('yaw', T0)[0]; for (const u of [.2, .4, .6, .8]) s.at(T0 + (t - 1 - T0) * u, {yaw: y0 + (face - y0) * (.6 * u + .4 * u * u * (3 - 2 * u))}, 'l'); }    // (round at an even pace, no whip in the middle)
      s.at(t - (kind === 'turn' ? 1 : i ? 1.4 : 2), {at: AT(a), yaw: face}); s.hold(t - 1, 'at', 'yaw'); });
    // after the last one she drops and slides across behind him under the line of sight, and is out of the way for his six
    const last = ts[5], tired = name === 'al_lap3', X0 = last + 2.8, X1 = last + d, a5 = blows[5][1]; s.hold(X0, 'at', 'yaw');
    for (let j = 1; j <= 8; j++) { const u = j / 8, e = u * u * (3 - 2 * u), a = a5 + (A0 - a5) * e; s.at(X0 + (X1 - X0) * u, {at: AT(a, 1.46 - .16 * Math.sin(Math.PI * u)), yaw: s.val('yaw', X0)[0] * (1 - e) + (A0 - 180 + 14 + round) * e}, 'l'); }
    s.at(N, {at: KNEEL.at, yaw: KNEEL.yaw + round});
    // the feet: a step with each of them on the way to the next blow
    ts.forEach((t, i) => {
      const [kind, , sg] = blows[i], from = i ? ts[i - 1] + 2.4 : 0, w = [.20, .34, -.21, -.34], lead = sg > 0 ? 'L' : 'R', trail = lead === 'L' ? 'R' : 'L', put = side => s.spot(t, side === 'L' ? w[0] : w[2], side === lead ? w[1] : w[3]), side = x => (x === 'L' ? .16 : -.16);
      if (kind === 'leap') { s.hold(t - 3.8, 'L', 'R').at(t + 1, {L: s.spot(t, .20, .30), R: s.spot(t, -.21, -.30)}, 'l'); return; }
      if (kind === 'turn') { const p = ts[i - 1], q = t - p - 10; s.step(lead, p + 1.3, p + 3.8, s.spot(p + 4.4, side(lead), -.04), .06).step(trail, p + 2.8, p + 5.8, s.spot(t - 2.6 + q * .2, side(trail), -.10), .08).step(lead, p + 4.6, p + 7.8, put(lead), .10).step(trail, p + 7.2, t - .2, put(trail), .06); return; }
      const h = t - 1 - from, was = i && blows[i - 1][0] === 'leap' ? 1 : 0; s.step(trail, from + was, from + was + (h - was) * .5, put(trail), .06).step(lead, from + was + (h - was) * .45, t - .4, put(lead), .08);
    });
    blows.forEach(([kind, , sg], i) => { const t = ts[i], S = SPEAR.ring(i + 3); if (i) s.at(Math.max(ts[i - 1] + 3, t - 5), {look: S.V}); else s.at(3, {look: S.V}); s.hold(t + 2, 'look'); BLOW[kind](s, t, S, sg, size, {low, last: ts[i - 1], back: .2, up: [0, .06, .30, .30, .14, .06][i], wide: [Math.sin((105 + 30 * i - 90) * DEG), 0, Math.cos((105 + 30 * i - 90) * DEG)]}); });
    // on one knee at his right: a breath, a look at him over the shoulder. There she stays: his last spear passes over her hat
    const dn = tired ? -.43 : -.40, K = {hy: KNEEL.hy, rot: KNEEL.rot, tor: KNEEL.tor, H: KNEEL.H, B: KNEEL.B, aR: KNEEL.aR}; s.at(last + 4.6, {hy: dn, tor: [-24, -8, 0], hairS: .1, skW: .1, aR: [30, 40, .93], H: [-.10, -.80, .58], B: [-.34, -.24, .90], look: [0, 1.4, -4]});
    s.at(last + 6.4, {rot: [-8, 0, -6], tor: [-31, 6, 0], H: [.52, -.72, .46], B: [.86, -.12, -.10], hairS: .8, skW: .9, aR: [40, 50, .92], look: [1.6, 1.3, -4]}).at(X1 + 1.4, {hy: dn, rot: [-6, 0, 0], tor: [-32, 4, 0], H: [.34, -.80, .48], B: [.60, -.20, .76], hairS: .3, skW: .3, look: B0.look});
    s.at(X1 + 6, {...K, hy: dn + .02, hairS: 0, skW: 0}); if (tired) s.at(X1 + 10, {hy: dn, tor: [-40, -2, 0]}).at(X1 + 14, {hy: dn + .03, tor: [-33, -4, 0]}).at(X1 + 19, {hy: dn, tor: [-39, -2, 0]}).at(X1 + 24, {hy: dn + .03, tor: [-33, -4, 0]}); else s.at(X1 + 20, {hy: dn, tor: [-37, -3, 0]});
    s.hold(X1 + 8, 'look').at(X1 + 13, {look: [2.4, 1.6, 3]}).hold(X1 + 23, 'look').at(X1 + 29, {look: B0.look}); s.at(N - 10, K).at(N, K);
    // (three steps in the slide, then the knee)
    { const S = X1 - X0, z = kneel(), on = u => X0 + S * u; s.step('R', on(-.02), on(.30), s.spot(on(.42), -.16, .10), .05).step('L', on(.20), on(.68), s.spot(on(.72), .22, .16), .03).step('R', on(.56), on(1.04), z.val('R', 0), .04).step('L', on(.80), on(1.2), z.val('L', 0), .03); }
    done(name, s);
  }
  { // ---- his turn is over: she gets up and goes round to his right front, out of the line from the lens to him and to 라이덴, who lies there; she watches her, the blade ready. She is back on her knee when the next lap begins (the opening is 50 ticks long, the lap begins two later)
    const s = kneel(), z = kneel(), SIDE = AT(48, 1.9), FACE = -220, DOWN = [-1.16, .9, 2.1];
    s.hold(2, 'at', 'yaw').at(5.5, {at: AT(101, 1.52), yaw: -90}).at(9, {at: AT(77, 1.72), yaw: -146}).at(12.5, {at: AT(55, 1.88), yaw: -200}).at(15.5, {at: SIDE, yaw: FACE}).hold(38.5, 'at', 'yaw').at(42, {at: AT(64, 1.84), yaw: -186}).at(45.5, {at: AT(90, 1.62), yaw: -118}).at(49, {at: KNEEL.at, yaw: KNEEL.yaw});
    s.at(2, {hy: -.41}).at(6, {hy: -.26, rot: [-9, 0, 0], tor: [-18, 4, 0]}).at(10, {hy: -.17, tor: [-13, 6, 0]}).at(15, {hy: -.18, rot: [-5, 0, 0], tor: [-11, -4, 0]}).at(19.5, {hy: -.13, rot: [-4, 0, 0], tor: [-7, -8, 0]}).at(29, {hy: -.145, tor: [-8.4, -5, .6]}).at(37.5, {hy: -.13, rot: [-4, 0, 0], tor: [-7, -8, 0]});
    s.at(41, {hy: -.23, rot: [-9, 0, 3], tor: [-18, 8, 0]}).at(46, {hy: -.33, rot: [-8, 0, 0], tor: [-26, 4, 0]}).at(50, {hy: KNEEL.hy, rot: KNEEL.rot, tor: KNEEL.tor});
    // the blade goes up before she turns, so it does not sweep over him; there it comes down between her and 라이덴
    s.hold(2.5, 'H', 'B').at(7, {H: [.30, -.60, .74], B: [.24, .70, .67]}).at(11, {H: [.28, -.46, .84], B: [.16, .93, .33]}).at(15.5, {H: [.14, -.38, .91], B: [.10, .66, .74]}).at(19, {H: [.08, -.34, .94], B: [.06, .40, .91]}).at(29, {H: [.10, -.37, .92], B: [.08, .37, .93]}).at(38, {H: [.08, -.34, .94], B: [.06, .41, .91]});
    s.at(42, {H: [.30, -.56, .77], B: [.24, .80, .55]}).at(46, {H: [.34, -.74, .58], B: [.46, .22, .86]}).at(50, {H: KNEEL.H, B: KNEEL.B});
    s.at(8, {aR: [30, 34, .93], hairS: .6, skW: .6}).at(12.5, {hairS: .7, skW: .7}).at(16, {aR: [10, 26, .95]}).at(19, {hairS: .1, skW: .1}).at(29, {aR: [13, 24, .95], hairS: 0, skW: 0}).at(38, {aR: [8, 27, .95], hairS: 0, skW: 0}).at(43, {aR: [34, 38, .93], hairS: .7, skW: .7}).at(49, {hairS: .2, skW: .2}).at(50, {aR: KNEEL.aR}).at(52, {hairS: 0, skW: 0});
    s.hold(1, 'wl').at(4, {wl: 0}).hold(6, 'look').at(7, {look: DOWN}).hold(11, 'wl').at(16, {wl: 1}).hold(37.5, 'wl').at(40.5, {wl: 0}).hold(42, 'look').at(43, {look: B0.look}).hold(46.5, 'wl').at(51, {wl: 1});
    s.step('R', 2.6, 6.4, s.spot(7.6, -.18, .12), .06).step('L', 5.8, 9.6, s.spot(10.8, .18, .16), .07).step('R', 8.8, 12.8, s.spot(14.2, -.19, .02), .07).step('L', 12, 15.6, s.spot(17, .19, .30), .05).step('R', 15, 18.4, s.spot(19.5, -.20, -.30), .05);
    s.step('L', 38.2, 41.4, s.spot(42.4, .18, .06), .06).step('R', 40.6, 44, s.spot(45.2, -.18, .04), .07).step('L', 43.4, 46.8, s.spot(48, .18, .16), .06).step('R', 46, 49.2, z.val('R', 0), .05).step('L', 48.2, 50.6, z.val('L', 0), .03); done('al_up', s);
  }
  return out;
};
