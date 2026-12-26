// The ponytail (skins.json: "hair"), three displays hair1 .. hair3 that hang from the back of her head. Its motion is worked out here, once, when the pack is built:
// a rope of NODES points swings through every clip tick by tick, and three rigid links are laid along it. What it looks like: hair_look.mjs.
//
// A clip is a list of poses (the fields of build_player_rig.mjs transform()). hang() gives each of them `pose.hair` = the frames of the three links in the rig's
// authoring frame A (+X her left, +Y up, -Z forward, like cine/lib.mjs frames()): t = the joint, q = the link lies along its -Y, its flat side to +Z. transform() writes
// them out like any other part, and they are sent to the client like any other part, as long as the head: wherever a clip breaks in, hair and head go over into it together
// and the hair never leaves her. The rope swings in the world: what the figure does besides its poses (a run, a dodge, a jump, a turn) comes in as `way`.
import {frames} from './cine/lib.mjs';
import {BACK} from './avatar/moves.mjs';
import {add, sub, times, lerp, dot, cross, unit, mul, q, rot, slerp, unit4, qAngle} from '../mboss_rig_math.mjs';

export const TIE = [0, 6.5 / 16, 5.6 / 16];             // where the hair is tied, in the head's frame
export const LINKS = [.5, .5, .46];                      // the links' lengths: the tip hangs behind her knees
const NODES = 14, STEPS = 6, PULLS = 4;                  // points under the tie; steps a tick; passes over the joints a step
const G = .10;                                           // b / tick^2: about 1.2 times what this game lets things fall with. Hair that falls slower looks like cloth
const AIR = [.14, .26];                                  // how much of its motion against the air it loses in a tick, at the tie and at the tip
const INNER = .12;                                       // how much of its motion against her head it loses in a tick: a heavy, combed tail does not swing on for long
const STIFF = [.5, .25];                                 // how much it straightens itself in a step, at the tie and at the tip
const WHOLE = .008;                                      // and as a whole, between points five apart: a bend is shared out along the hair, there is no hook at its end
const TURN = [50, .8];                                   // degrees a link turns in a tick at most, and the share of the head's own turn that comes on top
const FOLDS = [[2, 1.93], [5, 4.1], [10, 8]];            // points so many steps apart stay at least so many steps away from each other: how sharply the rope bends
const BEND = 42;                                         // degrees: the most a link is bent against the one before
const THICK = [.09, .055];                               // half its thickness at the tie and at the tip: how far its middle stays off the body
const BED = .3;                                          // how fast it settles on the floor in a step
const RUB = .10;                                         // how much of its sliding along the body it loses in a step
const OUT = unit([0, -.80, .60]);                        // the way it leaves the tie, in the head's frame
// Real hair would fly round her neck in a cut that spins her in a fifth of a second. This one is heavy and behaves: it goes along with a share of what the head does in
// a pose (spin: turning about the upright axis, go / rise: moving; where she goes with her whole body it trails), is drawn to its place behind her (home), is never faster than FAST (the
// tip against the tie) and hangs down all along: no point of it is higher than the one before, as long as she stands upright and does not drop (high).
const SPIN = .6, GO = .3, RISE = .6, HOME = .035, FAST = .32, UNDER = .12, DOWN = .35, THROW = .25;
// On her back on the floor it lies beside her head, swept to her left, and not under her: LAID = degrees from the way her head points, at the tie and at the tip;
// LAY = the share of the way there that it is laid in a step
const LAID = [85, 60], LAY = .1;
// a twist follows the head by this share a tick, at most so many degrees: further down later
const TWIST = [[.6, 30], [.45, 25], [.35, 22]];
const TOTAL = LINKS.reduce((a, b) => a + b, 0), SEG = TOTAL / NODES, RAD = Math.PI / 180, REST = 60;      // ticks in which it comes to rest
// node tools/build_player_rig.mjs … --no-hair: a quick trial build, the hair hangs straight down
const OFF = process.argv.includes('--no-hair');
const conj = Q => [-Q[0], -Q[1], -Q[2], Q[3]];

// ---- what it lies on: the head and the trunk as walls behind which it stays (it never comes over the shoulders to her face), the limbs, the sheathed sword, the floor ----
const WALL = [['head', -.02, .53, .27], ['body', -.77, .02, .14]], CROWN = 2.5;           // bottom, top, back; over the crown of a bowed head the hair may hang to the front: by this slope at most
const BARS = [['right_arm', .1, -.25, .11], ['right_forearm', 0, -.36, .11], ['left_arm', .1, -.25, .11], ['left_forearm', 0, -.36, .11],      // top, bottom, radius
  ['right_leg', 0, -.375, .13], ['right_shin', 0, -.375, .13], ['left_leg', 0, -.375, .13], ['left_shin', 0, -.375, .13], ['weapon', 1.45, -.37, .05]];
const NAMES = [...WALL, ...BARS].map(w => w[0]);

// one tick of the figure in the world: her parts where the rig's frame stands (way: [x, y, z] in A, yaw = degrees to her right); back = the mount of the sheathed sword;
// root = the part of the pose's own shift that is her way (the scenes walk her about inside their poses)
export function bodyAt(pose, {back = null, way = [0, 0, 0], yaw = 0, root = null} = {}) {
  const f = frames(pose), Y = q([0, yaw, 0]), out = {way, Y, gone: root ? add(way, root) : way};
  const held = f.weapon, {offset, euler} = back || BACK; f.weapon = {t: add(f.body.t, rot(f.body.q, offset)), q: mul(f.body.q, q(euler))};
  if (!back && (Math.hypot(...sub(held.t, f.weapon.t)) > .15 || dot(rot(held.q, [0, 1, 0]), rot(f.weapon.q, [0, 1, 0])) < .97)) delete f.weapon;       // it is in her hand (and not in its place yet)
  for (const n of NAMES) if (f[n]) out[n] = {t: add(way, rot(Y, f[n].t)), q: mul(Y, f[n].q)};
  return out;
}
const between = (a, b, u) => {
  const out = {way: b.way, Y: b.Y, gone: b.gone};
  for (const n of NAMES) if (b[n]) out[n] = a[n] ? {t: lerp(a[n].t, b[n].t, u), q: slerp(a[n].q, b[n].q, u)} : b[n];
  return out;
};
const tieOf = b => add(b.head.t, rot(b.head.q, TIE));
// a part's frame as nine numbers and its place, for the inner loop
function matrix(o, k, {t, q: [x, y, z, w]}) {
  o[k] = 1 - 2 * (y * y + z * z); o[k + 1] = 2 * (x * y - z * w); o[k + 2] = 2 * (x * z + y * w); o[k + 3] = 2 * (x * y + z * w); o[k + 4] = 1 - 2 * (x * x + z * z); o[k + 5] = 2 * (y * z - x * w);
  o[k + 6] = 2 * (x * z - y * w); o[k + 7] = 2 * (y * z + x * w); o[k + 8] = 1 - 2 * (x * x + y * y); o[k + 9] = t[0]; o[k + 10] = t[1]; o[k + 11] = t[2];
}

export class Rope {
  constructor(body) {
    const n = 3 * (NODES + 1), o = tieOf(body); this.body = body; this.links = null; this.high = -UNDER; this.bed = [0, 1]; this.x = new Float64Array(n); this.v = new Float64Array(n);
    for (let i = 0; i <= NODES; i++) { this.x[3 * i] = o[0]; this.x[3 * i + 1] = o[1] - SEG * i; this.x[3 * i + 2] = o[2]; }
  }
  copy() { const r = Object.create(Rope.prototype); return Object.assign(r, {body: this.body, high: this.high, bed: this.bed, x: this.x.slice(), v: this.v.slice(), links: this.links?.map(l => ({...l}))}); }
  // the whole rope goes along to the world of another clip, which has its own origin
  move(to) {
    const from = this.body, D = mul(to.Y, conj(from.Y)), go = p => add(to.way, rot(D, sub(p, from.way))), {x, v} = this;
    for (let i = 0; i < x.length; i += 3) { x.set(go([...x.subarray(i, i + 3)]), i); v.set(rot(D, [...v.subarray(i, i + 3)]), i); }
    this.links = this.links?.map(l => ({t: go(l.t), q: mul(D, l.q)})); const b = rot(D, [this.bed[0], 0, this.bed[1]]); this.bed = [b[0], b[2]];
    this.body = {...to, gone: to.way, ...Object.fromEntries(NAMES.filter(n => from[n]).map(n => [n, {t: go(from[n].t), q: mul(D, from[n].q)}]))};
  }
  // one tick: the body goes from where it was to `body`
  tick(body) {
    const from = this.body, h = 1 / STEPS, {x, v} = this, old = new Float64Array(x.length), list = NAMES.map(n => body[n]), K = NAMES.length;
    const inner = (1 - INNER) ** h, D = mul(body.head.q, conj(from.head.q)), s = 2 * Math.atan2(D[1], D[3]), yaw = Math.atan2(Math.sin(s), Math.cos(s)) * SPIN * h, cs = Math.cos(yaw), sn = Math.sin(yaw);
    let was = new Float64Array(12 * K), now = new Float64Array(12 * K); NAMES.forEach((n, k) => list[k] && matrix(was, 12 * k, from[n] || body[n]));
    const t0 = tieOf(from), t1 = tieOf(body), down = t0[1] - t1[1], fall = Math.max(0, Math.min(.5, 1.5 * down - .3)) + Math.max(0, Math.min(.5, 3 * down - 1.2)) - UNDER, high = this.high = Math.max(fall, this.high - .3), run = times(sub(body.gone, from.gone), h);
    // what does not fit under her lies on the floor in one line: where the tip hung when it came down, and dragged along by her from then on
    const tip = x.length - 3, high0 = x[tip + 1] > .25 || (t1[1] < 1 && rot(body.head.q, [0, 0, 1])[1] < -.35), by = high0 ? [x[tip] - x[0], x[tip + 2] - x[2]] : [0, 2].map((j, i) => this.bed[i] * Math.max(.4, TOTAL - t1[1]) - .3 * (t1[j] - t0[j])), far = Math.hypot(...by);
    if (!high0 || far > .08) this.bed = [by[0] / far, by[1] / far];
    const [bx, bz] = this.bed;
    for (let st = 1; st <= STEPS; st++) {
      NAMES.forEach((n, k) => list[k] && matrix(now, 12 * k, st === STEPS || !from[n] ? body[n] : {t: lerp(from[n].t, body[n].t, st * h), q: slerp(from[n].q, body[n].q, st * h)}));
      const H = i => now[i], tie = [0, 1, 2].map(j => now[9 + j] + H(3 * j) * TIE[0] + H(3 * j + 1) * TIE[1] + H(3 * j + 2) * TIE[2]), out = [0, 1, 2].map(j => H(3 * j) * OUT[0] + H(3 * j + 1) * OUT[1] + H(3 * j + 2) * OUT[2]);
      // it goes along with the head
      const o = [x[0], x[1], x[2]], go = [0, 1, 2].map(j => (tie[j] - o[j] - run[j]) * (j === 1 ? RISE : GO)), vt = [0, 1, 2].map(j => (tie[j] - o[j]) / h);
      for (let i = 0; i < x.length; i += 3) {
        const dx = x[i] - o[0], dz = x[i + 2] - o[2], vx = v[i], vz = v[i + 2];
        x[i] = o[0] + dx * cs + dz * sn + go[0]; x[i + 1] += go[1]; x[i + 2] = o[2] - dx * sn + dz * cs + go[2]; v[i] = vx * cs + vz * sn; v[i + 2] = -vx * sn + vz * cs;
      }
      old.set(x);
      // its place: straight down, a little behind the tie; laid (0 .. 1) = she comes down on her back, and it beside her head
      const back = [H(2), H(5), H(8)], up = [H(1), H(4), H(7)], laid = Math.max(0, Math.min(1, (-back[1] - .35) / .35)) * Math.max(0, Math.min(1, (1.3 - tie[1]) / .6)), fb = Math.hypot(back[0], back[2]) || 1, fu = Math.atan2(-up[0], -up[2]), throwing = Math.min(1, (.7 - back[1]) / .4), upright = Math.max(0, Math.min(1, 2 * up[1])) * (1 - laid);
      for (let i = 1; i <= NODES; i++) {
        const k = i / NODES, low = SEG * i + THICK[1] - tie[1], keep = (1 - (AIR[0] + (AIR[1] - AIR[0]) * k) - .3 * laid) ** h, p = 3 * i, a = fu + (LAID[0] + (LAID[1] - LAID[0]) * k) * RAD, pull = HOME * (1 - laid) * h;
        const home = low > 0 ? [tie[0] + bx * low, THICK[1], tie[2] + bz * low] : [tie[0] + back[0] / fb * .06, tie[1] - SEG * i, tie[2] + back[2] / fb * .06];
        for (let j = 0; j < 3; j++) v[p + j] = (vt[j] + (v[p + j] - vt[j]) * inner) * keep + (home[j] - x[p + j]) * pull;
        v[p + 1] -= G * h;
        // it fell over the crown to the front and she lifts her head: she throws it back
        const dx = x[p] - now[9], dy = x[p + 1] - now[10], dz = x[p + 2] - now[11], front = throwing > 0 && back[0] * dx + back[1] * dy + back[2] * dz < .3 && up[0] * dx + up[1] * dy + up[2] * dz > .3;
        if (front) for (let j = 0; j < 3; j++) v[p + j] += back[j] * THROW * throwing * h;
        const m = Math.hypot(v[p] - vt[0], v[p + 1] - vt[1], v[p + 2] - vt[2]), most = FAST * (.35 + .65 * k) * (front ? 2 : 1); if (m > most) for (let j = 0; j < 3; j++) v[p + j] = vt[j] + (v[p + j] - vt[j]) * most / m;
        for (let j = 0; j < 3; j++) x[p + j] += v[p + j] * h;
        if (laid) [tie[0] - Math.sin(a) * SEG * i, THICK[1], tie[2] - Math.cos(a) * SEG * i].forEach((to, j) => { const d = (to - x[p + j]) * LAY * laid; x[p + j] += d; old[p + j] += d; });
        else if (low > 0) { const w = BED * Math.max(0, Math.min(1, (.25 - x[p + 1]) / .15)); x[p] += (x[p - 3] + bx * SEG - x[p]) * w; x[p + 2] += (x[p - 1] + bz * SEG - x[p + 2]) * w; }
      }
      x[0] = tie[0]; x[1] = tie[1]; x[2] = tie[2];
      for (let n = 0; n < PULLS; n++) {
        for (let j = 0; j < 3; j++) x[3 + j] += (tie[j] + out[j] * SEG - x[3 + j]) * .5 * upright;                                       // it leaves the tie to the back
        for (let i = 1; i < NODES; i++) {                                                                                                // and bends only softly
          const k = (STIFF[0] + (STIFF[1] - STIFF[0]) * i / NODES) * .5, p = 3 * i;
          for (let j = p; j < p + 3; j++) { const d = ((x[j - 3] + x[j + 3]) / 2 - x[j]) * k; x[j] += d; x[j + 3] -= d * .5; if (i > 1) x[j - 3] -= d * .5; }
        }
        for (let p = 15; p < x.length - 15; p += 3) for (let j = p; j < p + 3; j++) { const d = ((x[j - 15] + x[j + 15]) / 2 - x[j]) * WHOLE; x[j] += d; x[j + 15] -= d * .5; if (p > 15) x[j - 15] -= d * .5; }
        for (let p = 3; p < x.length; p += 3) {
          const dx = x[p] - x[p - 3], dy = x[p + 1] - x[p - 2], dz = x[p + 2] - x[p - 1], l = Math.hypot(dx, dy, dz) || 1e-9, e = (l - SEG) / l, w = p === 3 ? 1 : .5;
          x[p] -= dx * e * w; x[p + 1] -= dy * e * w; x[p + 2] -= dz * e * w; if (p > 3) { x[p - 3] += dx * e * .5; x[p - 2] += dy * e * .5; x[p - 1] += dz * e * .5; }
        }
        for (const [far, least] of FOLDS) for (let p = 3 * far; p < x.length; p += 3) {                                                  // no fold: two points stay apart
          const o = p - 3 * far, dx = x[p] - x[o], dy = x[p + 1] - x[o + 1], dz = x[p + 2] - x[o + 2], l = Math.hypot(dx, dy, dz) || 1e-9, e = (least * SEG - l) / l; if (e <= 0) continue;
          const a = o ? .5 * e : e; x[p] += dx * a; x[p + 1] += dy * a; x[p + 2] += dz * a; if (o) { x[o] -= dx * a; x[o + 1] -= dy * a; x[o + 2] -= dz * a; }
        }
        this.lie(now, was, old, list, laid, n === PULLS - 1);
      }
      if (upright) for (let p = 3; p < x.length; p += 3) x[p + 1] -= Math.max(0, Math.min(x[p + 1] - Math.max(x[p - 2] + high * SEG, .1), DOWN * upright * h));
      for (let p = 3; p < x.length; p += 3) {                                                                                            // no stretch is left over
        const l = SEG / (Math.hypot(x[p] - x[p - 3], x[p + 1] - x[p - 2], x[p + 2] - x[p - 1]) || 1e-9);
        for (let j = p; j < p + 3; j++) x[j] = x[j - 3] + (x[j] - x[j - 3]) * l;
      }
      for (let i = 0; i < x.length; i++) v[i] = (x[i] - old[i]) / h;
      [was, now] = [now, was];
    }
    this.body = body; this.lay(TURN[0] + TURN[1] * qAngle(from.head.q, body.head.q));
  }
  // out of the body, the sheathed sword and the floor
  lie(now, was, old, list, laid, rub) {
    const {x} = this, slope = Math.hypot(1, CROWN);
    for (let i = 2; i <= NODES; i++) {
      const p = 3 * i, r = THICK[0] + (THICK[1] - THICK[0]) * i / NODES; let on = -1, lx = 0, ly = 0, lz = 0;
      for (let k = 0; k < list.length; k++) {
        if (!list[k]) continue;
        const m = 12 * k, dx = x[p] - now[m + 9], dy = x[p + 1] - now[m + 10], dz = x[p + 2] - now[m + 11];
        let a = now[m] * dx + now[m + 3] * dy + now[m + 6] * dz, b = now[m + 1] * dx + now[m + 4] * dy + now[m + 7] * dz, c = now[m + 2] * dx + now[m + 5] * dy + now[m + 8] * dz;
        if (k < WALL.length) {
          const [, y0, y1, hz] = WALL[k], over = b - y1 - r, deep = (hz + r - c) * (1 - laid), up = k ? 9 : (deep - over * CROWN) / slope;
          if (deep <= 0 || up <= 0 || b < y0 - r || (k && over > 0)) continue;
          if (over > 0 || up < deep) { b += up * CROWN / slope; c += up / slope; } else c += deep;                   // out of it the shortest way: back over the crown or to the back
        } else {
          const [n, y1, y0, R] = BARS[k - WALL.length], e = b - Math.max(y0, Math.min(y1, b)), d = Math.hypot(a, e, c) || 1e-9, deep = (R + r - d) / d;
          if (deep <= 0) continue;
          if (n === 'weapon') {                           // out of the sword on her back it goes to the back only (the trunk's: now[14], [17], [20]): it never hangs between the blade and her
            const u = now[m] * now[14] + now[m + 3] * now[17] + now[m + 6] * now[20], w = now[m + 2] * now[14] + now[m + 5] * now[17] + now[m + 8] * now[20], l = Math.hypot(u, w), s = (a * u + c * w) / l;
            const go = (Math.sqrt((R + r) ** 2 - d * d + s * s) - s) / l; a += u * go; c += w * go;
          } else { a += a * deep; b += e * deep; c += c * deep; }
        }
        x[p] = now[m + 9] + now[m] * a + now[m + 1] * b + now[m + 2] * c; x[p + 1] = now[m + 10] + now[m + 3] * a + now[m + 4] * b + now[m + 5] * c; x[p + 2] = now[m + 11] + now[m + 6] * a + now[m + 7] * b + now[m + 8] * c;
        on = m; lx = a; ly = b; lz = c;
      }
      const floor = x[p + 1] < r; if (floor) x[p + 1] = r;
      if (!rub || (on < 0 && !floor)) continue;
      for (let j = 0; j < 3; j++) {                       // it is dragged along by what it lies on
        const along = on < 0 ? 0 : now[on + 9 + j] - was[on + 9 + j] + (now[on + 3 * j] - was[on + 3 * j]) * lx + (now[on + 3 * j + 1] - was[on + 3 * j + 1]) * ly + (now[on + 3 * j + 2] - was[on + 3 * j + 2]) * lz;
        x[p + j] -= (x[p + j] - old[p + j] - along) * RUB;
      }
    }
  }
  // three links along the rope: each goes the way its piece of the rope goes from end to end. A link turns at most `most` degrees a tick
  lay(most) {
    const pt = s => { const k = Math.min(NODES - 1, Math.floor(s)); return lerp([...this.x.subarray(3 * k, 3 * k + 3)], [...this.x.subarray(3 * k + 3, 3 * k + 6)], s - k); }, dirs = [], back = rot(this.body.head.q, [0, 0, 1]);
    let at = pt(0), s = 0;
    for (const L of LINKS) {
      const from = pt(s); s += L / SEG;
      let dir = unit(sub(pt(s), from)); const last = dirs.at(-1), was = this.links && rot(this.links[dirs.length].q, [0, -1, 0]);
      if (was) dir = toWards(was, dir, most, dot(was, dir) < -.6 && dot(add(was, dir), back) < 0 ? -1 : 1);                          // (a swing of more than 130 degrees goes round behind her)
      if (last) dir = toWards(last, dir, BEND);
      if (at[1] + dir[1] * L < THICK[1]) {               // it lies on the floor, whatever the bend
        const y = Math.max(-1, Math.min(1, (THICK[1] - at[1]) / L)), way = [dir, last, was].find(d => d && Math.hypot(d[0], d[2]) > .2) || sub(pt(NODES), at), k = Math.sqrt(1 - y * y) / (Math.hypot(way[0], way[2]) || 1e-9);
        dir = unit([way[0] * k, y, way[2] * k]);
      }
      dirs.push(dir); at = add(at, times(dir, L));
    }
    this.links = turnIn(dirs, tieOf(this.body), this.body.head.q, this.links);
  }
}
// the way `b`, or, if that is more than `most` degrees from the way `a`, only so far towards it (side -1: round the other way)
function toWards(a, b, most, side = 1) {
  const c = dot(a, b); if (side > 0 && c >= Math.cos(Math.min(180, most) * RAD)) return b;
  return add(times(a, Math.cos(most * RAD)), times(unit(sub(b, times(a, c))), side * Math.sin(most * RAD)));
}
// The links' frames. A link's flat side looks the way the head's back does, laid over by the shortest turn. A twist follows late (and not at all while the hair stands up over
// the head, where there is no shortest turn), and the frame of the tick before is carried on: nothing flips over.
const lean = (Q, d) => { const y = rot(Q, [0, -1, 0]), w = 1 + dot(y, d); return w < 1e-4 ? mul(Q, [1, 0, 0, 0]) : mul(unit4([...cross(y, d), w]), Q); };      // Q laid over until its -Y is d
function turnIn(dirs, tie, head, before) {
  const out = []; let t = tie, over = head;
  dirs.forEach((d, i) => {
    let Q = lean(over, d);
    if (before) {
      const a = rot(lean(before[i].q, d), [1, 0, 0]), b = rot(Q, [1, 0, 0]), twist = Math.atan2(dot(cross(a, b), d), dot(a, b)), [share, most] = TWIST[i];     // from the carried frame to this one, about the link
      const left = twist - Math.sign(twist) * Math.min(Math.abs(twist) * share, most * RAD) * Math.min(1, 2 + 2 * dot(rot(over, [0, -1, 0]), d));
      Q = mul([...times(d, Math.sin(-left / 2)), Math.cos(left / 2)], Q);
    }
    out.push({t, q: Q}); t = add(t, times(d, LINKS[i])); over = Q;
  });
  return out;
}
// the links in the rig's own frame: rotations hung on the head of `pose`, one on the end of the other
export function chain(pose, Qs) { const h = frames(pose).head; let t = add(h.t, rot(h.q, TIE)); return Qs.map((Q, i) => { const o = {t, q: Q}; t = add(t, rot(Q, [0, -LINKS[i], 0])); return o; }); }
const inRig = (rope, Y, pose) => chain(pose, rope.links.map(l => mul(conj(Y), l.q)));
// hair nobody has worked out: straight down (a trial build with --no-hair)
export const still = pose => chain(pose, LINKS.map(() => lean(frames(pose).head.q, [0, -1, 0])));

// ---- clips ----
// A state {rope, hair}: the rope and what is seen of it. It is at rest, or, when she goes `v` a tick, it has trailed behind her for a while.
function rested(b, v = [0, 0, 0]) {
  const by = d => ({...b, way: add(b.way, d), gone: add(b.gone, d), ...Object.fromEntries(NAMES.filter(n => b[n]).map(n => [n, {t: add(b[n].t, d), q: b[n].q}]))}), rope = new Rope(by(times(v, -REST)));
  for (let i = 1 - REST; i <= 0; i++) rope.tick(by(times(v, i)));
  return rope;
}
export function settle(pose, opt) { if (OFF) return {hair: still(pose)}; const b = bodyAt(pose, opt), rope = rested(b); return {rope, hair: inRig(rope, b.Y, pose)}; }
// list: [{pose}] tick by tick, each pose gets .hair. start = the state before tick 0; blend = in how many ticks the body goes over into the clip; back = the mount of the sheathed sword (or
// that of tick t); way(t) = {way, yaw, root} (bodyAt); keep = the ticks whose states are handed back; cuts = the ticks on which she is somewhere else
export function hang(list, {start, blend = 1, back = null, way = null, keep = [], cuts = []} = {}) {
  if (OFF) { for (const f of list) f.pose.hair = still(f.pose); return {}; }
  const at = t => bodyAt(list[t].pose, {back: typeof back === 'function' ? back(t) : back, ...way?.(t)}), kept = {}, end = list.length - 1;
  // where the clip begins without a start or cuts to: is she on her way there already?
  const here = t => { const go = i => sub(at(Math.min(end, t + i + 1)).gone, at(Math.min(end, t + i)).gone), v = go(0); return rested(at(t), Math.hypot(...sub(v, go(2))) < .5 * Math.hypot(...v) ? v : undefined); };
  let rope, shown;
  if (start) { rope = start.rope.copy(); rope.move({way: [0, 0, 0], Y: [0, 0, 0, 1]}); shown = rope.body; }
  list.forEach((f, t) => {
    const b = at(t), u = 1 / Math.max(1, blend - t);
    if (!rope || cuts.includes(t)) { rope = here(t); shown = b; } else rope.tick(shown = u < 1 ? between(shown, b, u) : b);
    f.pose.hair = inRig(rope, b.Y, f.pose);
    if (keep.includes(t)) kept[t] = {rope: rope.copy(), hair: f.pose.hair};
  });
  return kept;
}
// a loop, round after round until it closes; list = one round, speed = b / tick forward, turn = degrees / tick to her right; lively = [side, up]: what the tie does from side to side and
// up and down in a round, the rope feels so many times more. -> the state after a round
export function hangLoop(list, {back = null, speed = 0, turn = 0, rounds = 6, lively = [0, 0]} = {}) {
  if (OFF) { for (const f of list) f.pose.hair = still(f.pose); return {hair: still(list[0].pose)}; }
  const {rope} = settle(list[0].pose, {back}), ties = list.map(f => tieOf(bodyAt(f.pose))), mid = times(ties.reduce((a, b) => add(a, b)), 1 / list.length); let yaw = 0, way = [0, 0, 0];
  for (let r = 0; r < rounds; r++) for (const [i, f] of list.entries()) {
    yaw += turn; const Y = q([0, yaw, 0]), d = sub(ties[i], mid); way = add(way, rot(Y, [0, 0, -speed]));
    const b = bodyAt(f.pose, {back, way: add(way, rot(Y, [d[0] * lively[0], d[1] * lively[1], 0])), yaw}); rope.tick(b); f.pose.hair = inRig(rope, b.Y, f.pose);
  }
  return {rope, hair: list.at(-1).pose.hair};
}
// from here on she stands still in a pose with hair of its own (`rest`: its links): the last ticks before list[t] go over into it
export function toward(list, t, rest, ticks = 12) {
  for (let i = Math.max(0, t - ticks); i < list.length; i++) { const u = Math.min(1, (i - t + ticks) / ticks), k = u * u * (3 - 2 * u), p = list[i].pose; p.hair = chain(p, p.hair.map((l, j) => slerp(l.q, rest[j].q, k))); }
}
