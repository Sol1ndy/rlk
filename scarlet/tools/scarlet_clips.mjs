// The clips of the 홍련 (Scarlet) rig (S:hr/PLAN.md §2.5, §4.3-4.5, §7.3.2; contract tools/mboss_scarlet/api.py CLIPS:
// names, lengths, loops and event ticks are frozen, this file only authors the motion). S2a authors the 39 fight /
// gauntlet / event clips here (api.CLIP_OWNER 'S2a'); the 8 cinematic clips belong to S2b's tools/scarlet_cine.mjs, and
// until it exists build_scarlet_rig.mjs uses CINE_PLACEHOLDER below (static poses with the contract lengths / events).
// HR rebuild (11-11, hr_design.md §2.3 / §8.3): lane H1c authors the 12 new fight clips (api.CLIP_OWNER 'H1': grog_in d4 tri rings
// ult hcut blue kcut mx nb q_grab q_air) in the section "the rebuilt fight kit" below; a7_tell, a7_throw and g_deflect stay in the
// rig unused.
// Format and sampling: mboss_rig_clips.mjs (keys [tick, sparse pose, ease] merged onto DEFAULT_POSE; ease of the segment
// arriving at a key: 'io' smooth, 'i' accelerate into the key (strikes, falls), 'o' decelerate (leaps, settles), 'l'
// linear (spins)). Pose channels: scarlet_pose.mjs. Clip ticks are played ticks; the module schedules its hits on the
// events. Root motion is never in a clip (the module / sequence moves the body); a clip only poses her about the anchor.
//
// Per clip (beyond keys): cuts (ticks where every part takes a 1-tick key), fresh (cuts to another pose: it has settled at that tick), src (the footage the motion follows), note.
import {accumulate as accumulateLib, sampleClip as sampleLib} from './mboss_rig_clips.mjs';
import {q, mul, rot as rotQ, slerp, smoothK} from './mboss_rig_math.mjs';
import {bladeChannels} from './scarlet_retarget.mjs';
import {HIP_Y, bladeQ} from './scarlet_pose.mjs';

// ---- default pose: the fight stance (model.md §3: upright, hat on, the blade low at her left side pointing down and
// across her front; left-handed: the sword in the left hand, the scabbard at the right hip) ---------------------------------
export const DEFAULT_POSE = {
  pos: [0, -.04, 0], rot: [0, 0, 0], tor: [-4, 6, 0], head: [-4, -4, 0],
  fL: [.13, .1, -.12], fR: [-.14, .1, .1], kL: [.12, 0, -1], kR: [-.12, 0, -1], lf: 0,
  hold: 1, gB: -32, gE: -50, gD: .6, gF: 0, gL: .5, cB: 38, cR: 0, th: -40, ed: -1, tw: 0, rh: 0,
  aL: [0, 8, .97], aR: [6, 10, .96], plL: [.3, .1, -.4], plR: [-.3, .1, -.4], plwL: 0, plwR: 0,
  pL: [.55, -.35, .75], pR: [.55, -.35, .75], frL: 0, frR: 0, bwL: 0, bwR: 0, bzL: 35, bzR: 35, hiL: 0, hsR: 0, scHip: [0, 0],
  hairF: 0, hairS: 0, vis: 1, sh: 0, shW: 0, skF: 1, skG: 0, skIF: 0, skIB: 0,
  hwP: [.95, .02, -.35], hwE: [0, 0, 0], hatT: [0, 0, 0], hhB: 0, hhE: -90, hhN: [90, 0], scB: 0, scE: 80, scR: 0, scOff: 0, skW: 0,
  cupP: [.32, .46, -.18], botP: [-.3, .46, -.16], cupT: 0, botT: 0,
  hat: 'worn', sword: 'hand', scab: 'hip', face: 'calm', hL: 'grip', hR: 'open', cup: 'none', bottle: 'none',
};
export const DISCRETE = ['hat', 'sword', 'scab', 'face', 'hL', 'hR', 'cup', 'bottle'];
export const K = (t, pose, ease = 'io') => [t, pose, ease];
const DEG = Math.PI / 180;
const S_LEG_SRC = .765625 / 1.18;     // (= scarlet_retarget.mjs S_LEG: blocks per source unit of the feet)
const HIP_SRC = .125 / S_LEG_SRC - .105;     // (what the retarget adds to a sole's x at rest: the avatar's hip joint, in source units)
// the blade: plane bearing cB, roll cR (0 vertical through the bearing, 90 horizontal: th + toward her left; -45 = the plane's
// up tilted to her right: high-right <-> low-left diagonals; +45 high-left <-> low-right), angle th in the plane (vertical:
// 0 forward, 90 up, 180 back), edge leading toward +th (ed 1) or -th (ed -1). Grip: gF 1 = on the lever gL from her LEFT
// shoulder along the blade (one hand; the chest centre with rh 1)
export const B = (cB, cR, th, ed, x = {}) => ({cB, cR, th, ed, gF: 1, ...x});
// a flat sweep: the blade at bearing b (+ = her right) d deg below the horizontal, its edge leading a sweep toward her left
// (dir -1) or her right (dir 1); the hand on the swing sphere (gF 0) at bearing hb, elevation he, distance hd (waist-level
// cuts; the B lever from the shoulder puts flat blades at shoulder height)
export const SW = (b, d, dir, hb, he, hd, x = {}) => ({cB: b, cR: 0, th: -d, ed: 1, tw: dir < 0 ? 90 : -90, gF: 0, gB: hb, gE: he, gD: hd, ...x});
// feet
export const F_ST = {fL: [.13, .1, -.12], fR: [-.14, .1, .1]};
export const F_WIDE = {fL: [.25, .1, -.2], fR: [-.25, .1, .24]};
export const F_LUNGE = {fL: [.16, .1, -.58], fR: [-.17, .1, .46]};      // left foot forward (her sword side leads)
export const F_LUNGE_R = {fL: [.17, .1, .44], fR: [-.15, .1, -.55]};    // right foot forward
export const F_TOG = {fL: [.1, .1, -.03], fR: [-.1, .1, .04]};
// the stance (= DEFAULT_POSE's body) and the low / crouched / airborne families
export const ST = {pos: [0, -.04, 0], rot: [0, 0, 0], tor: [-4, 6, 0], head: [-4, -4, 0], ...F_ST, kL: [.12, 0, -1], kR: [-.12, 0, -1], lf: 0,
  hold: 1, gB: -32, gE: -50, gD: .6, gF: 0, gL: .5, cB: 38, cR: 0, th: -40, ed: -1, tw: 0, rh: 0, aL: [0, 8, .97], aR: [6, 10, .96],
  pL: [.55, -.35, .75], pR: [.55, -.35, .75], frL: 0, frR: 0, bwL: 0, bwR: 0, hiL: 0, hsR: 0, scHip: [0, 0], plwL: 0, plwR: 0, hairF: 0, hairS: 0, vis: 1, sh: 0, shW: 0,
  skF: 1, skG: 0, hat: 'worn', sword: 'hand', scab: 'hip', face: 'calm', hL: 'grip', hR: 'open'};
export const CROUCH = {pos: [0, -.24, 0], tor: [-16, 6, 0], head: [-2, -4, 0], ...F_WIDE};
export const LOW = {pos: [0, -.42, 0], tor: [-26, 6, 0], head: [10, -4, 0], fL: [.25, .1, -.3], fR: [-.25, .1, .32]};
export const AIR = {pos: [0, .02, 0], tor: [-6, 4, 0], lf: 1, fL: [.13, .6, -.22], fR: [-.13, .5, .08], kL: [.12, -.2, -1], kR: [-.12, -.2, -1]};
// the P2 stance (idle2: lower, the blade further out)
export const ST2 = {...ST, pos: [0, -.12, 0], tor: [-9, 10, 0], head: [-2, -8, 0], ...F_WIDE, gB: -40, gE: -42, gD: .7, cB: 52, th: -30};

// the blade lock (g_deflect's end = the pose S2b's `repel` starts from, PLAN §3.4 R0): leaning in, both hands on the grip, the
// blade crossed vertically against the player's position
export const LOCK = {...ST, pos: [0, -.14, -.04], tor: [-14, -6, 0], head: [-8, 6, 0], ...F_LUNGE, ...B(0, 0, 96, -1, {gF: 0, gB: -6, gE: 6, gD: .5}), rh: 1, aR: [60, 0, .9], hR: 'grip',
  pL: [.75, -.65, .1], pR: [.75, -.65, .1]};
// lying on her back (the down window, CS3 / CS4's start): the feet toward her front, the head turned aside, the sword along the
// ground at her left, the hat beside her right leg (hat world)
export const DOWN = {...ST, rot: [88, 0, 0], pos: [0, -1.04, 0], tor: [2, 0, 0], head: [-12, 24, 0], lf: 1, fL: [.15, .1, -.06], fR: [-.15, .1, -.02],
  kL: [.12, 0, -1], kR: [-.12, 0, -1], gF: 0, gB: -90, gE: -58, gD: .62, cB: 0, cR: 90, th: 6, ed: -1, aR: [6, 24, 1], hairF: 1, skG: .5, skIB: .08,
  hat: 'world', hwP: [-1.05, .02, -.5], hwE: [0, 30, 0], scHip: [-70, 0]};
// ---- the H pose: the ending's last pose (PLAN §3.7 C3 at 1030-1042). S2b's `ending`
// must end exactly in it: standing, facing the player, the left hand at the brim (hand brim), the hat worn, eyes open (face
// calm), the sheathed sword (the scabbard with the hilt seated) upright-ish in her right hand
export const H_POSE = {...ST, pos: [0, -.02, 0], tor: [-2, 0, 0], head: [-6, 0, 0], ...F_TOG, hold: 0, sword: 'sheathed', scab: 'hand',
  hR: 'grip', hL: 'brim', bwL: 1, bzL: 40, aL: [120, 30, .9], pL: [.7, -.2, .2], aR: [14, 14, .94], scB: 8, scE: -22, scR: 0, face: 'calm'};

// ---- clip table ------------------------------------------------------------------------------------------------------------------
const clips = [];
const C = (name, keys, extra = {}) => clips.push({name, keys, ...extra});
// ---- flow clips (12-22f) ----------------------------------------------------------------------------------------------------------
// F(name, len, layers, extra): a clip authored in LAYERS. Each layer is its own list of keys K(tick, sparse pose, ease) with its own
// timing (legs, hips and torso, head, blade, free arm, ...), so the parts of the body start, peak and settle at different ticks. A
// channel is a track through the keys that NAME it (it is not held at the ticks where another channel has a key); between two keys
// it runs on a monotone cubic with a continuous velocity: a key passed in the middle of a move is passed at speed, a key where the
// channel turns round is a smooth turning point, two equal keys are a hold. A key's ease still shapes the segment arriving at it:
//   (none) / 'c' the smooth track   'i' accelerate into the key (its speed is carried on into the next segment)
//   'o' decelerate into the key     'l' steady speed     'io' start and end at rest
// The first key (tick 0) and the last (tick len) are full poses: extra.from / extra.to (default ST); the layers start from the
// first and end in the last (a layer need not repeat them). A loop's tracks are periodic (from = to).
// extra.lag = {channel: ticks}: the channel follows its track that many ticks late (the head and the free arm trail the torso; the
// blade is never lagged: the hits stand on its ticks); the lag fades out at both ends of the clip.
// extra.live = {channel: amplitude, ..., per: ticks}: a slow breath added to the channel (a wind-up held for half a second is not a
// still picture), nought at both ends of a one-shot clip.
// extra.frame 'clip': the feet (fL, fR) and the bearings of the blade and its hand (cB, gB) are written in the clip's own frame (0 = the
// player), not in the hips' yaw frame: the hips may turn (rot yaw) under a planted foot and a held blade. extra.spin = [[tick, deg,
// ease], ...]: a whole turn of that frame on top (feet, hips, blade and all go round with it).
// extra.soles 'floor' (with frame 'clip'): fL / fR are spots on the floor, not offsets from the point under the pelvis: a standing foot
// keeps its spot while the pelvis moves and turns over it.
// extra.eyes = weight, or [[tick, weight], ...]: the head keeps level and on the player whatever the body does (as far as a neck
// turns: EYES_MAX; it lets go of them in the far half of a turn and finds them again first), blended over the authored head.
// The builder keys the runs of consecutive ticks of the layer named `blade` tick by tick (denseTicks).
const mergeLayers = lists => {
  const by = new Map();
  for (const list of lists) for (const [t, pose, ease] of list) {
    if (!by.has(t)) by.set(t, [t, {}, 'c', {}]);
    const k = by.get(t);
    for (const [ch, v] of Object.entries(pose)) { k[1][ch] = v; k[3][ch] = ease ?? 'c'; }
  }
  return [...by.values()].sort((a, b) => a[0] - b[0]);
};
export const KF = (t, pose, ease = 'c') => [t, pose, ease];
const F = (name, len, layers, extra = {}) => {
  const {from = ST, to = from, ...rest} = extra;
  const lists = Object.values(layers);
  const keys = mergeLayers([[KF(0, from), KF(len, to)], ...lists]);     // (a layer's own key on tick 0 or len wins)
  clips.push({name, keys, flow: true, denseKeys: layers.blade || [], ...rest});
};
// steps of a flow clip: [foot, t0, t1, x, z, lift = .1]: the foot ('fL' / 'fR') leaves its spot at t0, is lifted `lift` b and comes
// down on [x, z] at t1; between its steps it stands. `from`: where the feet stand at tick 0
const feet = (from, ...list) => {
  const at = {fL: from.fL, fR: from.fR}, out = [];
  for (const [ch, t0, t1, x, z, lift = .1] of list) {
    const a = at[ch], b = [x, .1, z], r3 = v => +v.toFixed(3);
    // (up at once and down late: a foot that travels does not skim the floor)
    const mid = u => { const k = u * u * (3 - 2 * u); return KF(r3(t0 + (t1 - t0) * u), {[ch]: [r3(a[0] + (b[0] - a[0]) * k), r3(.1 + lift * Math.sin(Math.PI * u) ** .6 / S_LEG_SRC), r3(a[2] + (b[2] - a[2]) * k)]}); };
    out.push(KF(t0, {[ch]: a}), mid(.2), mid(.5), mid(.8), KF(t1, {[ch]: b}));
    at[ch] = b;
  }
  return out;
};

// ---- locomotion (12-22f) ---------------------------------------------------------------------------------------------------------
// the guard sway: she breathes, her weight drifts from foot to foot and the blade's point draws a slow low arc; idle2 lower, the
// blade further out (P2), slower and wider
F('idle', 40, {
  body: [KF(10, {pos: [.012, -.055, 0], rot: [0, -2, 1]}), KF(20, {pos: [.02, -.075, .005], rot: [0, -3, 1.5]}), KF(30, {pos: [.008, -.05, 0], rot: [0, -1.5, .8]})],
  chest: [KF(9, {tor: [-6, 9, 0]}), KF(19, {tor: [-7.5, 11, -.5]}), KF(31, {tor: [-4, 7, 0]})],
  head: [KF(14, {head: [-3, -6, 1]}), KF(24, {head: [-2, -8, 1.5]}), KF(34, {head: [-4.5, -5, .5]})],
  blade: [KF(12, {gB: -34, gE: -51, gD: .605, cB: 41, th: -42}), KF(23, {gB: -37, gE: -49, gD: .615, cB: 46, th: -45}), KF(33, {gB: -34, gE: -50, gD: .605, cB: 41, th: -42})],
  arm: [KF(13, {aR: [8, 13, .95]}), KF(25, {aR: [11, 16, .94]}), KF(35, {aR: [7, 12, .96]})],
}, {blend: 5, src: 'v1 8.0-9.6 / v3 6.5-8.2 (the stance: blade low across her front); a breath of 40 t'});
F('idle2', 40, {
  body: [KF(10, {pos: [-.014, -.14, 0], rot: [0, 2, -1]}), KF(20, {pos: [-.024, -.165, .01], rot: [0, 3, -1.5]}), KF(30, {pos: [-.01, -.135, 0], rot: [0, 1.5, -.6]})],
  chest: [KF(9, {tor: [-11.5, 13, 0]}), KF(19, {tor: [-13.5, 15, .5]}), KF(31, {tor: [-9, 11, 0]})],
  head: [KF(14, {head: [0, -11, -1]}), KF(24, {head: [1, -14, -1.5]}), KF(34, {head: [-2, -9, -.5]})],
  blade: [KF(12, {gB: -43, gE: -41, gD: .705, cB: 57, th: -32}), KF(23, {gB: -47, gE: -39, gD: .715, cB: 63, th: -34}), KF(33, {gB: -43, gE: -41, gD: .705, cB: 57, th: -32})],
  arm: [KF(13, {aR: [12, 16, .94]}), KF(25, {aR: [16, 20, .92]}), KF(35, {aR: [9, 13, .95]})],
}, {from: ST2, blend: 5, src: 'P2: lower, the blade further out (PLAN §2.5); a breath of 40 t'});
// the stride: the feet of a walk that does not slide. T ticks a cycle, v blocks a tick (the speed the module moves her at: mv/toward,
// ai/step), along the bearing `dir` (0 forward, + to her right); each foot stands for `duty` of the cycle, carried back under her at
// v, and swings back over the floor in the rest (lift b high). Written tick by tick in the yaw frame of yawAt(t), in the clips'
// source units (scarlet_retarget.mjs S_LEG)
const stride = ({T, v, dir = 0, duty = .5, lift = .11, wide = .115, yawAt = () => 0, back = 0}) => Array.from({length: T + 1}, (_, t) => {
  const out = {}, A = v * duty * T / 2, d = [-Math.sin(dir * DEG), -Math.cos(dir * DEG)], y = yawAt(t) * DEG;
  for (const [ch, s, ph0] of [['fL', 1, 0], ['fR', -1, .5]]) {
    const ph = ((t / T + ph0) % 1 + 1) % 1;
    let a, h = 0;
    if (ph <= duty) a = A * (1 - 2 * ph / duty);
    else {
      const u = (ph - duty) / (1 - duty), m = -.55 * v * (1 - duty) * T, u2 = u * u, u3 = u2 * u;
      a = (2 * u3 - 3 * u2 + 1) * -A + (u3 - 2 * u2 + u) * m + (-2 * u3 + 3 * u2) * A + (u3 - u2) * m;
      h = lift * Math.sin(Math.PI * u ** .6) ** .6;                        // (up at once and down late: the shin leans back in the swing, its toe hangs)
    }
    const X = d[0] * (a - back), Z = d[1] * (a - back);
    out[ch] = [+(s * wide + (X * Math.cos(y) - Z * Math.sin(y)) / S_LEG_SRC).toFixed(3), +(.1 + h / S_LEG_SRC).toFixed(3), +((X * Math.sin(y) + Z * Math.cos(y)) / S_LEG_SRC).toFixed(3)];
  }
  return KF(t, out, 'l');
});
// a flat blade sweeping toward her left, for the layers of a flow clip (= SW(b, d, -1, hb, he, hd) with the hand's three numbers in order):
// the blade at bearing b (+ = her right) d deg below the horizontal, the hand at bearing hb, elevation he, distance hd
const SWf = (b, d, hb, he, hd) => ({cB: b, cR: 0, th: -d, ed: 1, tw: 90, gF: 0, gB: hb, gE: he, gD: hd});
// a wave over a loop of T ticks: mean + a cos(2 pi n (t - at) / T)
const wave = (T, t, mean, a, at = 0, n = 1) => +(mean + a * Math.cos(2 * Math.PI * n * (t - at) / T)).toFixed(3);
const each = (T, f, step = 1) => Array.from({length: T / step + 1}, (_, i) => KF(i * step, f(i * step)));
{
  // the walk in (P1, 0.12 b/t): a long low stride of 14 t, contacts at 0 (left foot forward) and 7 (right); the hips swing with the
  // legs, the chest against them, the free right arm with the left leg, the blade low across her front with its point trailing
  const T = 14, v = .12, yaw = t => wave(T, t, 0, 7);
  F('walk', T, {
    legs: stride({T, v, duty: .5, lift: .18, yawAt: yaw, back: .02}),
    hips: each(T, t => ({pos: [wave(T, t, 0, .03, T / 4), wave(T, t, -.15, -.035, .6, 2), 0], rot: [-3, yaw(t), wave(T, t, 0, 2.5, T / 4 + 1)]})),
    chest: each(T, t => ({tor: [wave(T, t, -8, 1.5, 1, 2), wave(T, t, 4, -11, .8), wave(T, t, 0, -2, T / 4 + 1)]})),
    head: each(T, t => ({head: [wave(T, t, 2, -1.5, 2, 2), wave(T, t, -4, 4, 1.2), 0]})),
    blade: each(T, t => ({gB: wave(T, t, -36, 5, 8.5), gE: wave(T, t, -49, 2, 2, 2), gD: .74, cB: wave(T, t, 44, 7, 9.5), th: wave(T, t, -37, 3, 3, 2)})),
    arm: each(T, t => ({aR: [wave(T, t, 4, 26, 1.2), wave(T, t, 14, 3, 5), wave(T, t, .94, .02, 1)]})),
  }, {from: ST, blend: 5, src: 'v1 8-26 (P1 walking between attacks), v5 9-13.5 (the walk-in); the feet at mv/toward 0.12 b/t'});
  // P2 walk-in (glide, 0.18 b/t): a ghost's glide: leaning into it on close feet that hardly touch the ground, rising and sinking
  // once a loop, the blade trailing low behind her left side
  const G0 = {...ST2, pos: [0, -.13, 0], rot: [-12, 0, 0], tor: [-14, 4, 0], head: [10, -2, 0], lf: .35, fL: [.1, .14, -.2], fR: [-.1, .17, .3], gB: -110, gE: -40, gD: .62,
    cB: -150, th: -14, aR: [-34, 20, .96], hairS: -.55, skW: .6};
  F('glide', 16, {
    hips: each(16, t => ({pos: [wave(16, t, 0, .015, 4), wave(16, t, -.11, -.025), 0], rot: [wave(16, t, -13, -1.5, 2), wave(16, t, 0, 2.5, 3), wave(16, t, 0, 1.5, 6)]})),
    legs: each(16, t => ({fL: [.1, wave(16, t, .15, -.025, 1), wave(16, t, -.2, .05, 2)], fR: [-.1, wave(16, t, .19, .035, 3), wave(16, t, .32, .06, 5)]})),
    chest: each(16, t => ({tor: [wave(16, t, -14, -1.5, 3), wave(16, t, 5, 3, 5), 0], head: [wave(16, t, 11, 1.5, 3), wave(16, t, -4, -3, 6), 0]})),
    blade: each(16, t => ({gE: wave(16, t, -40, -2, 6), cB: wave(16, t, -151, 5, 7), th: wave(16, t, -13, -3, 7)})),
    arm: each(16, t => ({aR: [wave(16, t, -34, -5, 5), wave(16, t, 21, 4, 7), .96]})),
  }, {from: G0, blend: 5, src: 'P2 walk-in (PLAN §2.5; the ghost glide D2 on foot)'});
  // circling the player (0.12 b/t sideways): the hips and the feet turn into the way she goes and walk it, the chest, the eyes and the
  // blade stay on the player. sd +1 to her left, -1 to her right
  const strafe = sd => {
    const Y0 = -sd * 52, yw = t => wave(T, t, Y0, 6), turn = v0 => v0 - Y0;
    return {
      legs: stride({T, v, dir: -sd * 90, duty: .5, lift: .19, wide: .1, yawAt: yw}),
      hips: each(T, t => ({pos: [0, wave(T, t, -.15, -.03, .6, 2), 0], rot: [-2, yw(t), wave(T, t, 0, 2, T / 4 + 1)]})),
      chest: each(T, t => ({tor: [wave(T, t, -7, 1.2, 1, 2), wave(T, t, -Y0 * .78, -8, .8), wave(T, t, 0, -1.5, T / 4 + 1)]})),
      head: each(T, t => ({head: [wave(T, t, 0, -1.2, 2, 2), wave(T, t, -Y0 * .2 - 2, 3, 1.2), 0]})),
      blade: each(T, t => ({gB: wave(T, t, turn(-36), 4, 8.5), gE: wave(T, t, -46, 2, 2, 2), gD: sd > 0 ? .64 : .76, cB: wave(T, t, turn(46), 6, 9.5), th: wave(T, t, -36, 3, 3, 2)})),
      arm: each(T, t => ({aR: [wave(T, t, 12, 14, 1.2), wave(T, t, 20, 3, 5), .94]})),
      ...(sd > 0 && {sheath: [KF(0, {scHip: SC_L}), KF(T, {scHip: SC_L})]}),
    };
  };
  // (to her left the hips turn the scabbard out to her right side, where it stood beside the blade like a second sword: it hangs back)
  const SC_L = [0, 34];
  const S0 = sd => ({...ST, rot: [-2, -sd * 52, 0], ...(sd > 0 && {scHip: SC_L})});
  F('strafe_l', T, strafe(1), {from: S0(1), blend: 5, src: 'circling the player (P1 / P2 recoveries); the feet at ai/step 0.12 b/t'});
  F('strafe_r', T, strafe(-1), {from: S0(-1), blend: 5, src: 'circling the player; the feet at ai/step 0.12 b/t'});
}
{
  // the backstep (HR-13: the module carries her straight back, 0.3 b a tick over the first 10; the retreat of mx plays it over a low
  // arc), 12-22f: a flat hop. The hips sink and shoot back off the front foot (it stays on its spot to 2.4), the chest bows over them,
  // the sword arm and the free arm lag toward the player; in the air the legs hang after her, the blade keeps its point on him; the rear
  // foot takes the ground first (land 10), the front foot a tick later, the hips sink over the rear leg and come up into the guard
  // (a sole standing on the floor moves 0.46 forward a tick in her frame until the hop ends at 11)
  // the blade at bearing `b`, `up` deg above the horizontal, the edge down; the hand `at` [left, forward, up] b from the chest's middle
  const held = (b, up, at) => {
    const r = Math.hypot(at[0], at[1]);
    return {cB: b, cR: 0, th: up, ed: -1, tw: 0, gF: 0, gB: Math.atan2(-at[0], at[1]) / DEG, gE: Math.atan2(at[2], r) / DEG, gD: Math.hypot(r, at[2]) / .724};
  };
  const END = {...ST, pos: [0, -.16, .03], rot: [-3, 2, 0], tor: [-9, 7, 0], fL: [.14, .1, -.2], fR: [-.15, .1, .2], aR: [10, 18, .95], ...held(38, -28, [.2, .42, -.36])};
  F('backstep', 12, {
    hips: [KF(2, {pos: [0, -.2, .02], rot: [-13, 8, 0]}), KF(3.5, {pos: [0, .02, .02], rot: [-10, 14, 0]}), KF(5.5, {pos: [0, .14, 0], rot: [-3, 15, 0]}), KF(8, {pos: [0, .06, 0], rot: [-3, 11, 0]}),
      KF(10, {pos: [0, -.16, .02], rot: [-8, 6, 0]}), KF(11.2, {pos: [0, -.32, .05], rot: [-7, 3, 0]})],
    legs: [KF(2, {fL: [.13, .1, -.58], fR: [-.14, .2, .16]}), KF(3, {fL: [.13, .2, -.78], fR: [-.14, .3, .3]}), KF(5.5, {fL: [.12, .42, -.5], fR: [-.13, .38, .42]}),
      KF(8, {fL: [.13, .32, -.34], fR: [-.14, .24, .56]}),
      KF(10, {fL: [.14, .18, -.06], fR: [-.15, .1, .62]}), KF(11, {fL: [.14, .1, -.2], fR: [-.15, .1, .2]})],
    chest: [KF(2, {tor: [-16, 8, 0]}), KF(4.5, {tor: [-6, 12, 0]}), KF(7.5, {tor: [-4, 10, 0]}), KF(10, {tor: [-11, 8, 0]}), KF(11.3, {tor: [-15, 7, 0]})],
    head: [KF(2, {head: [12, -8, 0]}), KF(6, {head: [0, -12, 0]}), KF(11, {head: [10, -6, 0]})],
    blade: [KF(2, held(20, -14, [.24, .58, -.34])), KF(3.5, held(16, -8, [.26, .6, -.28])), KF(6, held(24, -16, [.26, .5, -.3])), KF(8.5, held(30, -22, [.24, .44, -.34])),
      KF(11, held(35, -26, [.2, .4, -.38]))],
    arm: [KF(2, {aR: [34, 22, .95]}), KF(5, {aR: [10, 52, .95]}), KF(8, {aR: [-14, 50, .95]}), KF(11, {aR: [14, 30, .94]})],
  }, {to: END, frame: 'clip', blend: 2, eyes: .6, src: 'a hop back (recovery spacing)'});
  // the flinch (6 t; every 4th hit taken in a recovery, and a perfect parry on a last hit), 12-22f: her guard is knocked open. The blow
  // takes the chest first (2: thrown back and round over her left side, the sword arm knocked out and up, the free arm flung wide), the
  // hips after it, the head last (the chin still in at 2, whipped back at 3); the right foot catches her half a step behind and she
  // pulls herself forward again over it (4-6), the blade home last
  F('flinch', 6, {
    hips: [KF(1, {pos: [0, -.05, .05], rot: [4, -4, 0]}), KF(2.6, {pos: [0, -.12, .13], rot: [9, -8, 0]}), KF(4, {pos: [0, -.12, .1], rot: [3, -5, 0]}),
      KF(5.2, {pos: [0, -.08, .03], rot: [-1, -1, 0]})],
    legs: [...feet(ST, ['fR', .4, 2.4, -.16, .46, .06], ['fR', 3.8, 5.8, -.14, .1, .05]), KF(1, {fL: [.13, .1, -.17]}), KF(2.6, {fL: [.13, .1, -.25]}), KF(4, {fL: [.13, .1, -.22]}),
      KF(5.2, {fL: [.13, .1, -.15]})],
    chest: [KF(1, {tor: [9, -6, -3]}), KF(2, {tor: [16, -12, -6]}), KF(3.6, {tor: [8, -6, -3]}), KF(5, {tor: [-6, 4, 0]})],
    head: [KF(1, {head: [-14, 2, 1]}), KF(2, {head: [-7, 5, 3]}), KF(3.1, {head: [15, 8, 4]}), KF(4.7, {head: [3, 0, 1]})],
    blade: [KF(1, held(12, -10, [.36, .38, -.24])), KF(2, held(-22, 10, [.5, .28, -.12])), KF(3, held(-28, 14, [.5, .26, -.1])), KF(4.5, held(10, -14, [.34, .34, -.28]))],
    arm: [KF(1, {aR: [-10, 40, .95]}), KF(2.3, {aR: [-24, 74, .96]}), KF(4, {aR: [4, 48, .95]})],
  }, {frame: 'clip', blend: 2, src: 'hit reaction'});
}

// ---- P1 attacks (S3 p1.py; PLAN §4.3). Left-handed: the sword in her left hand. Edge sense: a cut that sweeps th upward keys
// ed 1, downward ed -1 (the edge leads). Flat blades: B(0, -88, th, -1) has th + toward her right (90 = right, edge forward) ----
// a flip about her centre of mass (c b above the pelvis pivot): the pelvis offset keeping it in place at pitch pt; y0 lifts it
const flipPos = (pt, c = .5, y0 = 0) => [0, +(y0 + c * (1 - Math.cos(pt * DEG))).toFixed(3), +(-c * Math.sin(pt * DEG)).toFixed(3)];
{
  // A1 the turning crescent (glint 6, lock 7, hit 14), 12-22f: the rear foot slides back as she coils to her right, the blade drawn
  // back WIDE and high at her right, seen past the avatar (reached at 4 = hit - 10; till 11 the coil only winds tighter); the front
  // foot steps in 10-13, the hips fire first, then the chest, the arm and the blade: a flat crescent from her right to her left (hit
  // 14) that carries on round her left side 18; the feet gather and the blade comes home over the front 18-26
  F('a1', 34, {
    legs: feet(ST, ['fR', 0, 4.5, -.42, .52, .17], ['fL', 9.5, 13, .2, -.98, .15], ['fR', 17, 21.5, -.14, .1, .16], ['fL', 20.5, 25, .13, -.12, .12]),
    hips: [KF(4, {pos: [-.08, -.22, .14], rot: [3, 14, 3]}), KF(10, {pos: [-.1, -.31, .22], rot: [4, 22, 5]}), KF(12, {pos: [-.04, -.32, .02], rot: [-6, 8, 1]}),
      KF(14, {pos: [.03, -.36, -.22], rot: [-12, -14, -4]}), KF(16.5, {pos: [.05, -.34, -.27], rot: [-11, -24, -6]}), KF(24, {pos: [.01, -.12, -.05], rot: [-2, -6, -1]}), KF(28, {pos: ST.pos, rot: ST.rot})],
    chest: [KF(3, {tor: [-8, 24, 4]}), KF(5, {tor: [-11, 34, 6]}), KF(11, {tor: [-14, 44, 9]}), KF(13, {tor: [-18, 14, 2]}), KF(14, {tor: [-20, -4, -2]}), KF(16, {tor: [-18, -28, -7]}),
      KF(18, {tor: [-15, -34, -9]}), KF(25, {tor: [-6, 0, 0]}), KF(28, {tor: ST.tor})],
    head: [KF(5, {head: [-8, -34, -6]}), KF(11, {head: [-10, -44, -8]}), KF(14, {head: [6, 6, 4]}), KF(18, {head: [-2, 30, 8]}), KF(26, {head: ST.head})],
    blade: [KF(1, {...SWf(57, 28, 8, -39, .6), tw: 160}), KF(2, {...SWf(82, 9, 32, -27, .6), tw: 134}), KF(3, {...SWf(106, -11, 50, -15, .62), tw: 108}), KF(4, {...SWf(121, -23, 60, -7, .66), tw: 94}), KF(5, SWf(126, -27, 63, -5, .69)), KF(8, SWf(129, -29, 66, -5, .76)), KF(11, SWf(131, -28, 72, -10, .75)),
      KF(12, SWf(118, -8, 66, -20, .68), 'i'), KF(13, SWf(74, 7, 27, -28, .76)), KF(14, SWf(12, 8, -15, -32, .95)), KF(15, SWf(-52, 5, -46, -34, .98)), KF(16, SWf(-94, -2, -80, -28, .92)),
      KF(18, SWf(-124, -14, -104, -13, .78)), KF(20, {...SWf(-114, -9, -97, -19, .74), tw: 118}), KF(22, {...SWf(-82, -3, -76, -28, .78), tw: 150}), KF(24, {...SWf(-38, 14, -52, -38, .78), ed: .3, tw: 101}), KF(26, {cB: 12, cR: 0, th: -36, ed: -.4, tw: 47, gB: -42, gE: -45, gD: .72}), KF(28, {cB: 38, cR: 0, th: -40, ed: -1, tw: 0, gB: -32, gE: -50, gD: .6})],
    arm: [KF(4, {aR: [40, 34, .95]}), KF(11, {aR: [56, 42, .95]}), KF(14, {aR: [-6, 60, .95]}), KF(17, {aR: [-38, 46, .95]}), KF(25, {aR: [8, 16, .96]})],
    cloth: [KF(3, {hairS: .4}), KF(9, {hairS: 0}), KF(15, {hairS: -.45}), KF(20, {hairS: .15}), KF(26, {hairS: 0})],
  }, {frame: 'clip', soles: 'floor', eyes: .6, lag: {aR: 1}, src: 'v1 9.667-10.400 (cr_v1_a1, v1s_a2_*): the pivot, the glint, the flat crescent; footage glint -> hit 6 t, stretched to 14'});
  {
    // A2 the counter (glint 0, lock 5, the glow 6-9, hit 12), 12-22f: one parryable diagonal from her upper right to her lower left.
    // She drops back onto the rear foot at once (the wind-up stands at 2) and coils on until 9. The left foot lunges, the hips, the
    // chest and the arm follow one after the other, the blade runs out at her left and comes home low while the feet gather.
    // plant() turns the spots of the soles on the floor into leg keys for every tick: a standing foot keeps its spot while the pelvis
    // moves and turns over it. A step is [foot, start, end, x, z, lift]
    const spots = {fL: [.13, -.12], fR: [-.14, .1]};
    const plant = (len, hips, at, ...steps) => {
      const tr = tracksOf({keys: mergeLayers([[KF(0, ST), KF(len, ST)], hips])}, DEFAULT_POSE), W = .0877;
      return Array.from({length: len + 1}, (_, t) => {
        const p = trackAt(tr.pos, t), y = trackAt(tr.rot, t)[1] * DEG, out = {};
        for (const [ch, s] of [['fL', 1], ['fR', -1]]) {
          let [x, z] = at[ch], h = 0;
          for (const [f, t0, t1, x1, z1, lift = .1] of steps) {
            if (f !== ch || t <= t0) continue;
            const u = Math.min(1, (t - t0) / (t1 - t0)), k = u * u * (3 - 2 * u);
            x += (x1 - x) * k; z += (z1 - z) * k; h = lift * Math.sin(Math.PI * u);
          }
          out[ch] = [x + s * W * (1 - Math.cos(y)) - p[0], .1 + h / S_LEG_SRC, z + s * W * Math.sin(y) - p[2]].map(v => +v.toFixed(4));
        }
        return KF(t, out, 'l');
      });
    };
    const D2 = (th, cR, hb, he, hd) => ({cB: 0, cR, th, ed: -1, tw: 0, gF: 0, gB: hb, gE: he, gD: hd});
    const hips = [KF(2, {pos: [-.11, -.17, .14], rot: [2, 12, 4]}), KF(5, {pos: [-.15, -.25, .22], rot: [3, 20, 6]}), KF(9, {pos: [-.17, -.29, .25], rot: [4, 25, 7]}),
      KF(11, {pos: [-.03, -.33, .02], rot: [-5, 6, 1]}), KF(12, {pos: [.03, -.38, -.13], rot: [-9, -7, -3]}), KF(13, {pos: [.06, -.41, -.2], rot: [-11, -16, -5]}), KF(15, {pos: [.07, -.4, -.22], rot: [-11, -22, -5]}),
      KF(22, {pos: [0, -.1, -.03], rot: [-1, -3, 0]}), KF(25, {pos: ST.pos, rot: ST.rot})];
    F('a2', 30, {
      legs: plant(30, hips, spots, ['fR', 0, 3, -.46, .52, .1], ['fL', 7.5, 11, .2, -.7, .12], ['fR', 11, 14, -.4, .4, .02], ['fR', 15.5, 19.5, -.14, .1, .08], ['fL', 18.5, 22.5, .13, -.12, .06]),
      hips,
      chest: [KF(2, {tor: [-2, 26, 3]}), KF(5, {tor: [-4, 33, 4]}), KF(9, {tor: [-6, 38, 5]}), KF(11, {tor: [-12, 22, 2]}), KF(12, {tor: [-16, 2, -1]}), KF(13, {tor: [-18, -14, -5]}), KF(15, {tor: [-17, -27, -8]}), KF(17, {tor: [-14, -26, -7]}), KF(22, {tor: [-5, 2, 0]}), KF(25, {tor: ST.tor})],
      head: [KF(2, {head: [-8, -24, -4]}), KF(9, {head: [-10, -36, -7]}), KF(12, {head: [2, 4, 2]}), KF(15, {head: [0, 26, 7]}), KF(23, {head: ST.head})],
      blade: [KF(2, D2(114, -45, 36, 11, .74)), KF(5, D2(117, -45, 37, 9, .86)), KF(9, D2(120, -45, 38, 7, .9)), KF(10, D2(109, -45, 36, 12, .92)), KF(11, D2(66, -45, 14, 5, .92)), KF(12, D2(4, -47, -7, -10, .92)),
        KF(13, D2(-50, -56, -44, -18, 1.02)), KF(14, SWf(-80, 24, -70, -17, 1.08)), KF(15, SWf(-98, 23, -84, -16, 1.1)), KF(17, SWf(-111, 16, -95, -15, 1.06)), KF(19, {...SWf(-85, 7, -83, -21, .98), tw: 132}), KF(21, {...SWf(-42, 10, -60, -34, .84), tw: 158}),
        KF(23, {cB: 14, cR: 0, th: -33, ed: 0, tw: 80, gB: -40, gE: -48, gD: .62}), KF(25, {cB: 38, cR: 0, th: -40, ed: -1, tw: 0, gB: -32, gE: -50, gD: .6})],
      arm: [KF(2, {aR: [20, 36, .95]}), KF(9, {aR: [36, 44, .95]}), KF(12, {aR: [-14, 64, .97]}), KF(14, {aR: [-34, 64, .97]}), KF(18, {aR: [-26, 44, .96]}), KF(24, {aR: ST.aR})],
      cloth: [KF(2, {hairS: .4}), KF(8, {hairS: 0}), KF(13, {hairS: -.45}), KF(18, {hairS: .15}), KF(24, {hairS: 0})],
    }, {blend: 2, frame: 'clip', eyes: .6, lag: {aR: 1}, src: 'v1 19.050-19.500 (cr_v1_a2a6a5, v1s_a8_*): glint -> hit 4.3 t (the fastest), stretched to 12; recovery v1 19.65-19.90'});
  }
}
{
  // A3 five crescents (hits 14 / 30 / 45 / 57 / 69, locks at hit - 7), 12-22f: one phrase, five steps (left, right, left, right, left).
  // Every follow-through carries the blade into the next wind-up while the feet change places under her. She hops back into the high
  // guard; the left lunge brings the vertical cut (14). The blade swings round her left side up into the falling diagonal of the right
  // lunge (30), on past her right side, and from low there the left foot drives the rising cut (45), which lifts her onto her toes. She
  // takes the sword in both hands over the raised right knee, stamps and chops (57). The blade runs out at her left and the left foot
  // brings the last rising diagonal (69). The short form (a3s) leaves the clip at 34-40, low and with the blade at her right side.
  // plant() turns the spots of the soles on the floor into leg keys for every tick: a standing foot keeps its spot while the pelvis
  // moves and turns over it. A step is [foot, start, end, x, z, lift, late]; late > 1 moves the top of the lift toward the end
  const spots = {fL: [.13, -.12], fR: [-.14, .1]};
  const plant = (len, hips, at, ...steps) => {
    const tr = tracksOf({keys: mergeLayers([[KF(0, ST), KF(len, ST)], hips])}, DEFAULT_POSE), W = .0877;
    return Array.from({length: len + 1}, (_, t) => {
      const p = trackAt(tr.pos, t), y = trackAt(tr.rot, t)[1] * DEG, out = {};
      for (const [ch, s] of [['fL', 1], ['fR', -1]]) {
        let [x, z] = at[ch], h = 0;
        for (const [f, t0, t1, x1, z1, lift = .1, late = 1] of steps) {
          if (f !== ch || t <= t0) continue;
          const u = Math.min(1, (t - t0) / (t1 - t0)), k = u * u * (3 - 2 * u);
          x += (x1 - x) * k; z += (z1 - z) * k; h = lift * Math.sin(Math.PI * u ** late);
        }
        out[ch] = [x + s * W * (1 - Math.cos(y)) - p[0], .1 + h / S_LEG_SRC, z + s * W * Math.sin(y) - p[2]].map(v => +v.toFixed(4));
      }
      return KF(t, out, 'l');
    });
  };
  // A blade key: the hand on the swing sphere (gB, gE, gD), the sword arm open (the elbow 125 degrees or more). gD stays on
  // one side of the switch in the retarget's gripDistance() from key to key, so that the hand does not jump between two of them
  const b = (cB, th, tw, gB, gE, gD, x) => ({cB, cR: 0, th, ed: -1, tw, gF: 0, gB, gE, gD, ...x});
  const hips = [
    KF(2, {pos: [-.02, -.03, .08], rot: [3, -3, 0]}), KF(3, {pos: [-.04, -.1, .13], rot: [4, -5, 1]}), KF(4, {pos: [-.06, -.08, .17], rot: [5, -7, 2]}), KF(5.5, {pos: [-.08, -.2, .22], rot: [6, -9, 4]}), KF(8, {pos: [-.05, -.23, .21], rot: [6, -11, 3]}), KF(11, {pos: [-.07, -.32, .22], rot: [5, -13, 4]}), KF(13, {pos: [.03, -.36, -.05], rot: [-5, 4, 0]}),
    KF(14, {pos: [.05, -.41, -.19], rot: [-8, 11, -1]}), KF(15.5, {pos: [.06, -.45, -.24], rot: [-9, 12, -1]}), KF(18, {pos: [.09, -.34, -.1], rot: [-5, 0, -2]}), KF(21.5, {pos: [.14, -.24, .14], rot: [2, -17, -5]}),
    KF(27, {pos: [.18, -.32, .24], rot: [4, -26, -7]}), KF(29, {pos: [.03, -.36, -.04], rot: [-4, -2, -1]}), KF(30, {pos: [-.05, -.43, -.18], rot: [-7, 10, 2]}), KF(31.5, {pos: [-.09, -.46, -.23], rot: [-8, 20, 4]}),
    KF(33, {pos: [-.12, -.42, -.16], rot: [-7, 25, 5]}), KF(35.5, {pos: [-.14, -.34, 0], rot: [-5, 28, 5]}), KF(41, {pos: [-.17, -.43, .14], rot: [-4, 32, 7]}), KF(43, {pos: [-.08, -.4, 0], rot: [-4, 19, 3]}), KF(45, {pos: [.03, -.22, -.18], rot: [0, -4, 0]}),
    KF(46.5, {pos: [.06, -.07, -.19], rot: [5, -10, -1]}), KF(48, {pos: [.07, .06, -.1], rot: [7, -8, -1]}), KF(49.5, {pos: [.07, .02, .01], rot: [8, -6, -2]}), KF(51.5, {pos: [.09, -.03, .07], rot: [9, -4, -3]}),
    KF(54, {pos: [.07, -.02, .04], rot: [9, -2, -2]}), KF(55.3, {pos: [.03, -.13, -.08], rot: [2, 0, 0]}), KF(57, {pos: [-.03, -.42, -.25], rot: [-9, -4, 1]}), KF(58.5, {pos: [-.02, -.47, -.28], rot: [-10, -8, 0]}),
    KF(62, {pos: [.11, -.35, .07], rot: [-4, -24, -5]}), KF(66, {pos: [.17, -.4, .17], rot: [-3, -29, -7]}), KF(68, {pos: [.07, -.34, -.05], rot: [-3, -8, -2]}), KF(69, {pos: [0, -.25, -.16], rot: [-1, 6, 1]}),
    KF(71, {pos: [-.05, -.13, -.21], rot: [3, 21, 3]}), KF(73, {pos: [-.05, -.16, -.17], rot: [3, 22, 3]}), KF(75, {pos: [-.04, -.17, -.09], rot: [2, 15, 2]}), KF(79, {pos: ST.pos, rot: ST.rot})];
  F('a3', 96, {
    legs: plant(96, hips, spots, ['fR', 0, 4.6, -.42, .5, .14], ['fL', 1.6, 5.6, .2, -.34, .1], ['fR', 7, 9.8, -.4, .32, .08], ['fL', 10.4, 13.4, .24, -.74, .13],
      ['fR', 15, 18, -.26, -.14, .1], ['fL', 18, 21.5, .42, .46, .1], ['fR', 25.8, 29.3, -.26, -.74, .13], ['fL', 31.5, 34.5, .24, -.12, .1], ['fR', 34.5, 38, -.42, .44, .1], ['fL', 41, 44.4, .24, -.68, .13],
      ['fL', 45.3, 49.3, .18, .24, .07], ['fR', 45.6, 56.4, -.24, -.72, .44, 1.5], ['fR', 58.5, 62, -.36, -.06, .08], ['fL', 60, 63, .42, .5, .06], ['fL', 65, 68.3, .26, -.68, .13],
      ['fR', 68.5, 71, -.36, .36, .04], ['fR', 72.5, 76, -.14, .1, .08], ['fL', 75, 78.5, .13, -.12, .06]),
    hips,
    chest: [
      KF(3, {tor: [5, -9, -4]}), KF(8, {tor: [7, -17, -5]}), KF(11, {tor: [8, -20, -6]}), KF(12, {tor: [2, -13, -3]}), KF(13, {tor: [-6, -2, 0]}), KF(14, {tor: [-12, 7, 1]}), KF(16, {tor: [-14, 10, 2]}),
      KF(18, {tor: [-10, -5, -2]}), KF(22, {tor: [-1, -24, -6]}), KF(27, {tor: [-1, -33, -8]}), KF(28.4, {tor: [-3, -23, -5]}), KF(30, {tor: [-11, 6, 3]}), KF(31, {tor: [-14, 18, 6]}), KF(33, {tor: [-15, 28, 7]}),
      KF(35.5, {tor: [-12, 28, 6]}), KF(41, {tor: [-16, 33, 7]}), KF(43, {tor: [-11, 21, 4]}), KF(45, {tor: [-2, 0, 0]}), KF(46.5, {tor: [5, -9, -3]}), KF(49.5, {tor: [2, -3, -1]}), KF(53, {tor: [1, 1, 0]}),
      KF(55, {tor: [1, 0, 0]}), KF(56, {tor: [-7, 0, 0]}), KF(57, {tor: [-16, 0, 0]}), KF(58.5, {tor: [-18, -3, 0]}), KF(60, {tor: [-15, -14, -2]}), KF(62, {tor: [-10, -28, -5]}), KF(66, {tor: [-11, -34, -6]}), KF(68, {tor: [-9, -16, -3]}), KF(69, {tor: [-4, 4, 1]}),
      KF(70, {tor: [1, 18, 4]}), KF(72, {tor: [5, 29, 6]}), KF(75, {tor: [1, 20, 4]}), KF(79, {tor: ST.tor})],
    head: [
      KF(3, {head: [-6, 12, 2]}), KF(11, {head: [-8, 20, 3]}), KF(14, {head: [18, -12, 0]}), KF(16, {head: [20, -14, 0]}), KF(22, {head: [2, 28, 5]}), KF(27, {head: [2, 40, 8]}), KF(30, {head: [16, -8, -2]}),
      KF(33, {head: [20, -32, -6]}), KF(41, {head: [20, -42, -7]}), KF(45, {head: [14, 0, 0]}), KF(47, {head: [17, 4, 0]}), KF(53, {head: [18, 0, 0]}), KF(57, {head: [22, 2, 0]}), KF(62, {head: [16, 30, 4]}), KF(66, {head: [16, 44, 7]}),
      KF(69, {head: [6, -5, -1]}), KF(72, {head: [-4, -32, -5]}), KF(78, {head: ST.head})],
    blade: [KF(1, b(20, 18, 0, -43, 13, .89)), KF(2, b(24, 76, 0, -69, 27, .94)), KF(3, b(28, 98, 0, -85, 31, .96)), KF(4, b(18, 104, 0, -91, 32, .96)),
        KF(8, b(16, 107, 0, -99, 32, .94)), KF(11, b(14, 109, 0, -102, 33, .93)), KF(12, b(12, 98, 0, -85, 36, .96)), KF(13, b(-4, 60, 0, -43, 30, .97)),
        KF(14, b(0, 0, 0, -16, 8, 1.01)), KF(15, b(-7, -26, 0, -18, -8, 1.05)), KF(16, b(-24, -26, -44, -26, -11, 1.27)),
        KF(17, b(-45, -22, -76, -42, -10, 1.06)), KF(18, b(-67, -14, -100, -61, -4, 1.28)), KF(19, b(-86, -3, -118, -77, 3, 1.07)),
        KF(20, b(-103, 12, -140, -92, 10, 1.3)), KF(21, b(-118, 26, -165, -104, 14, 1.29)), KF(22, b(-129, 38, -190, -112, 17, 1.28)),
        KF(23, b(-130, 37, -212, -115, 17, 1.28)), KF(24, b(-131, 37, -232, -119, 17, 1.08)), KF(27, b(-134, 36, -241, -124, 17, 1.08)),
        KF(28, b(-117, 42, -251, -104, 20, 1.22)), KF(29, b(-55, 39, -294, -56, 17, .98)), KF(30, b(-4, 4, -315, -13, 4, .98)),
        KF(31, b(32, -28, -307, 17, -9, .98)), KF(32, b(66, -29, -277, 33, -13, .98)), KF(33, b(77, -26, -262, 39, -14, .98)),
        KF(34, b(81, -25, -242, 42, -13, .96)), KF(35, b(82, -24, -218, 43, -12, .93)), KF(36, b(80, -25, -195, 43, -11, .93)),
        KF(37, b(77, -26, -175, 42, -10, .94)), KF(38, b(73, -27, -160, 42, -10, .95)), KF(41, b(66, -28, -150, 43, -10, .98)),
        KF(42, b(58, -27, -146, 34, -8, .97)), KF(43, b(40, -19, -146, 13, 1, .95)), KF(44, b(17, 0, -164, -11, 13, .91)),
        KF(45, b(0, 42, -180, -33, 29, .86)), KF(46, b(0, 75, -180, -56, 44, .83, {rh: 0})), KF(47, b(0, 87, -170, -60, 51, .78)),
        KF(48, b(0, 88, -135, -34, 44, .66)), KF(49, b(0, 86, -95, -15, 38, .56)), KF(50, b(0, 83, -55, -7, 36, .57)),
        KF(51, b(0, 81, -20, -4, 35, .58, {rh: 1})), KF(52, b(0, 81, 0, -4, 35, .56)), KF(54, b(0, 82, 0, -6, 37, .57, {rh: 1})),
        KF(55, b(0, 78, 0, -5, 36, .68, {rh: 1})), KF(56, b(0, 54, 0, -5, 24, .83, {rh: 1})), KF(57, b(0, 2, 0, -6, 0, .89, {rh: 1})),
        KF(58, b(-10, -24, -22, -18, -13, .89, {rh: 1})), KF(59, b(-38, -26, -58, -46, -10, 1.06)), KF(60, b(-70, -25, -86, -71, -11, 1.07)),
        KF(61, b(-93, -23, -110, -92, -9, 1.29, {rh: 0})), KF(62, b(-97, -22, -134, -100, -9, 1.28, {rh: 0})), KF(63, b(-97, -22, -160, -102, -9, 1.27)),
        KF(64, b(-97, -22, -188, -103, -9, 1.07)), KF(65, b(-97, -22, -215, -103, -10, 1.26)), KF(66, b(-97, -22, -235, -104, -10, 1.26)),
        KF(67, b(-88, -25, -246, -92, -8, 1.23)), KF(68, b(-57, -33, -234, -65, -3, .99)), KF(69, b(-6, -6, -225, -23, 10, .89)),
        KF(70, b(29, 26, -232, 11, 23, .83)), KF(71, b(65, 42, -253, 33, 29, .79)), KF(72, b(96, 45, -274, 45, 29, .75)),
        KF(73, b(111, 43, -285, 48, 28, .72)), KF(74, b(114, 41, -310, 46, 27, .69)), KF(75, b(104, 30, -332, 36, 19, .66)),
        KF(76, b(88, 12, -350, 22, 8, .66)), KF(77, b(70, -8, -360, 3, -7, .69)), KF(78, b(54, -24, -360, -16, -22, .71)),
        KF(80, b(38, -40, -360, -32, -47, .64))],
    arm: [KF(3, {aR: [43, 67, .88]}), KF(8, {aR: [28, 75, .87]}), KF(11, {aR: [25, 74, .87]}), KF(14, {aR: [-4, 55, .97]}), KF(17, {aR: [-19, 50, .97]}),
        KF(22, {aR: [-10, 58, .92]}), KF(27, {aR: [1, 69, .88]}), KF(30, {aR: [-5, 66, .97]}), KF(32, {aR: [-22, 74, .97]}), KF(35, {aR: [-18, 97, .96]}),
        KF(41, {aR: [-12, 110, .96]}), KF(45, {aR: [-25, 51, .97]}), KF(46, {aR: [5, 67, .96]}), KF(47, {aR: [59, 64, .96]}), KF(48, {aR: [76, -77, .96]}),
        KF(50, {aR: [58, -91, .94]}), KF(58, {aR: [79, -106, .95]}), KF(60, {aR: [57, 61, .94]}), KF(62, {aR: [13, 51, .92]}), KF(66, {aR: [8, 64, .9]}),
        KF(69, {aR: [-25, 62, .97]}), KF(72, {aR: [-28, 76, .97]}), KF(79, {aR: ST.aR})],
    cloth: [KF(4, {hairS: .3}), KF(9, {hairS: 0}), KF(15, {hairS: -.4}), KF(21, {hairS: .3}), KF(27, {hairS: .1}), KF(31, {hairS: -.4}), KF(38, {hairS: 0}), KF(47, {hairS: .35}), KF(53, {hairS: .1}), KF(58, {hairS: -.45}), KF(64, {hairS: .1}), KF(70, {hairS: .4}), KF(79, {hairS: 0})],
  }, {frame: 'clip', eyes: [[0, .75], [43, .75], [46, .15], [53.5, .15], [56.5, .75], [96, .75]], lag: {aR: 1}, src: 'v1 23.150-26.300 (cr_v1_a3_leads, v1s_a12*, v1s_combo5): gaps 16 / 15 / 12 / 12; open after hit 5'});
}
{
  // A4 moon-leap dive + A5 aerial ring spin (the module leaps her 6 b and dives her onto the locked spot), 12-22f. The spring: the
  // hips drop and both arms swing down (crouch 0 - leap 2), then the legs push her long and the arms throw up (3-5). The hang: the
  // blade raised high at her left, its point leaning out past the hat (reached at 7 = hit - 13, seen from the front), the free arm
  // spread, one knee high; till 12 she only arches back and draws the knees in. The forward flip about her centre 12-19 is tucked and
  // eased (it gathers, races through the middle, slows as she opens out), the blade trailing behind her head all the way round; the legs
  // reach for the ground, the second hand comes on and the blade chops down in front of her (hit 20), she sinks past the landing to 22
  // (crouch2) and comes up out of it into the slash to her right (25).
  // A5: coiled over the right leg (lock2 27), the jump off both feet turns her to her left: hips, chest, then the blade, flat at chest
  // height, which whips past them through her front (hit2 34) and runs out at her left; she lands on the left foot, then the right (38-40),
  // and gathers into the guard by 46. The pitch stays at -360 after the flip and the yaw at -360 after the ring (the same rotations)
  // the blade on a wheel at her left side: at the angle `a` (0 forward, 90 up, 180 back; it runs down through 0 as she goes over), its
  // point leaning `o` deg out to her left, the edge leading the way round
  const wheel = (a, o, gL, x = {}) => {
    const sa = Math.sin(a * DEG), ca = Math.cos(a * DEG), so = Math.sin(o * DEG), co = Math.cos(o * DEG), d = [so, co * sa, -co * ca], e = [0, -ca, -sa];
    const cB = Math.atan2(-d[0], -d[2]), th = Math.asin(d[1]), E = [Math.sin(th) * Math.sin(cB), Math.cos(th), Math.sin(th) * Math.cos(cB)];
    const s = d[0] * (E[1] * e[2] - E[2] * e[1]) + d[1] * (E[2] * e[0] - E[0] * e[2]) + d[2] * (E[0] * e[1] - E[1] * e[0]), c = E[0] * e[0] + E[1] * e[1] + E[2] * e[2];
    return {cB: cB / DEG, cR: 0, th: th / DEG, ed: 1, tw: Math.atan2(s, c) / DEG, gF: 1, gL, ...x};
  };
  // a blade at bearing `b`, `up` deg above the horizontal, its roll `tw` (90: flat, the edge toward her left; 180: the edge down), the hand
  // `at` [left, forward, up] b from the middle of her chest, her chest turned by `y`
  const held = (b, up, y, at, tw = 90, x = {}) => {
    const C = Math.cos(y * DEG), S = Math.sin(y * DEG), l = at[0] * C - at[1] * S, f = at[0] * S + at[1] * C, r = Math.hypot(l, f);
    return {cB: b, cR: 0, th: up, ed: 1, tw, gF: 0, gB: Math.atan2(-l, f) / DEG, gE: Math.atan2(at[2], r) / DEG, gD: Math.hypot(r, at[2]) / .724, ...x};
  };
  // a foot standing on [x, z] while the frame has turned by `y`
  const stand = (x, z, y, h = .1) => [x * Math.cos(y * DEG) - z * Math.sin(y * DEG), h, x * Math.sin(y * DEG) + z * Math.cos(y * DEG)];
  const flip = (t, pt, y0 = .12) => KF(t, {rot: [pt, 0, 0], pos: flipPos(pt, .42, y0)});
  F('a4', 60, {
    hips: [KF(2, {pos: [0, -.4, .07], rot: [-6, 0, 0]}), KF(3, {pos: [0, -.02, -.03], rot: [-9, 0, 0]}), KF(4.5, {pos: [0, .08, -.02], rot: [4, 0, 0]}), KF(7, {pos: [0, .1, 0], rot: [5, -4, -1]}),
      KF(10, {pos: [0, .18, .01], rot: [6, -11, -4]}),
      KF(12, {pos: [0, .22, .03], rot: [11, -14, -4]}), KF(13, {rot: [-18, -11, -2], pos: flipPos(-18, .42, .2)}), flip(14, -80), flip(15, -162), flip(16, -244), flip(17, -316), flip(18, -354, .08),
      KF(19, {pos: [0, .02, 0], rot: [-367, 0, 0]}), KF(20, {pos: [0, -.16, -.05], rot: [-372, 0, 0]}), KF(21, {pos: [0, -.42, -.06], rot: [-371, 0, 0]}),
      KF(22, {pos: [0, -.5, -.04], rot: [-368, 0, 0]}),
      KF(25, {pos: [-.05, -.33, .06], rot: [-358, 10, 3]}), KF(27, {pos: [-.07, -.38, .08], rot: [-360, 14, 4]}), KF(28.5, {pos: [-.02, -.08, .02], rot: [-362, 6, 0]}),
      KF(30, {pos: [0, .06, 0], rot: [-362, 0, 0]}),
      KF(34, {pos: [0, .08, 0], rot: [-364, -6, 0]}), KF(37, {pos: [0, .02, 0], rot: [-365, -10, 0]}), KF(38, {pos: [.01, -.04, 0], rot: [-364, -10, -1]}),
      KF(40.5, {pos: [.02, -.36, -.03], rot: [-365, -8, -2]}),
      KF(46, {pos: [0, -.1, 0], rot: [-361, -1, 0]}), KF(50, {pos: ST.pos, rot: [-360, 0, 0]})],
    legs: [KF(2, {fL: ST.fL, fR: ST.fR, lf: 0}), KF(3, {fL: [.12, .1, -.04], fR: [-.13, .12, .08], lf: .2}), KF(4, {fL: [.11, .14, .16], fR: [-.13, .4, -.12], lf: 1}),
      KF(5, {fL: [.11, .2, .28], fR: [-.13, .62, -.3]}),
      KF(7, {fL: [.12, .42, .38], fR: [-.13, .7, -.36]}), KF(10, {fL: [.13, .64, .36], fR: [-.14, .82, -.38]}), KF(12, {fL: [.13, .76, .1], fR: [-.13, .86, -.32]}),
      KF(13, {fL: [.12, .84, -.14], fR: [-.12, .86, -.28]}), KF(16, {fL: [.12, .82, -.3], fR: [-.12, .82, -.26], lf: 1}),
      KF(17, {fL: [.13, .56, -.44], fR: [-.13, .6, -.2]}), KF(18, {fL: [.16, .26, -.36], fR: [-.15, .36, .02], lf: 1}), KF(19, {fL: [.2, .16, -.32], fR: [-.19, .2, .18], lf: .5}),
      KF(20, {fL: [.24, .1, -.34], fR: [-.3, .1, .44], kR: ST.kR, lf: 0}),
      KF(21.5, {kR: [-.9, 0, -.5]}), KF(22, {fL: [.24, .1, -.35], fR: [-.3, .1, .43]}), KF(25, {fL: [.29, .1, -.45], fR: [-.25, .1, .33]}), KF(26.5, {kR: [-.8, 0, -.6]}),
      KF(27, {fL: [.31, .1, -.47], fR: [-.23, .1, .31]}),
      KF(28, {fL: stand(.28, -.44, -10), fR: stand(-.26, .34, -10), kR: ST.kR, lf: 0}), KF(29, {fL: stand(.2, -.26, -40), fR: stand(-.2, .3, -40, .3), lf: .6}),
      KF(30, {fL: [.1, .22, .04], fR: [-.13, .5, -.1], lf: 1}),
      KF(32, {fL: [.09, .2, .06], fR: [-.13, .62, -.24]}), KF(35, {fL: [.1, .16, -.04], fR: [-.15, .46, .06], lf: 1}), KF(38, {fL: [.13, .1, -.24], fR: [-.2, .28, .3], lf: 0}),
      KF(40, {fL: [.13, .1, -.24], fR: [-.22, .1, .34]}),
      KF(41.5, {fR: [-.22, .1, .34]}), KF(43, {fL: [.13, .1, -.24], fR: [-.18, .2, .22]}), KF(44.5, {fL: [.13, .16, -.18], fR: ST.fR}), KF(46, {fL: ST.fL, fR: ST.fR})],
    chest: [KF(2, {tor: [-24, 8, 0]}), KF(3.5, {tor: [6, 4, 2]}), KF(5, {tor: [10, -4, 5]}), KF(7, {tor: [3, -8, 7]}), KF(12, {tor: [6, -7, 10]}), KF(14, {tor: [-22, -4, 2]}),
      KF(16, {tor: [-24, 0, 0]}), KF(18, {tor: [10, -4, 2]}),
      KF(19, {tor: [-6, 0, 0]}), KF(20, {tor: [-26, 2, 0]}), KF(22, {tor: [-32, 4, 0]}), KF(24, {tor: [-16, 26, 4]}), KF(25, {tor: [-14, 38, 8]}), KF(27, {tor: [-16, 46, 10]}),
      KF(28, {tor: [-10, 38, 6]}), KF(29, {tor: [-8, 20, 2]}), KF(30, {tor: [-6, 5, 0]}),
      KF(32, {tor: [-6, -10, -2]}), KF(34, {tor: [-9, -28, -5]}), KF(36, {tor: [-10, -40, -7]}), KF(38, {tor: [-11, -34, -6]}), KF(41, {tor: [-14, -16, -3]}), KF(46, {tor: [-7, 3, 0]}),
      KF(50, {tor: ST.tor})],
    head: [KF(2, {head: [18, -4, 0]}), KF(4, {head: [-14, -2, 0]}), KF(8, {head: [-40, 10, -6]}), KF(12, {head: [-46, 16, -8]}), KF(14, {head: [-22, 0, 0]}), KF(16, {head: [-20, 0, 0]}),
      KF(18, {head: [-14, 0, 0]}), KF(20, {head: [12, 0, 0]}),
      KF(22, {head: [16, -4, 0]}), KF(27, {head: [4, -40, -8]}), KF(29.5, {head: [4, -6, -2]}), KF(31, {head: [2, -8, 0]}), KF(33, {head: [2, -10, 0]}), KF(35, {head: [2, 26, 4]}),
      KF(38, {head: [2, 28, 5]}), KF(46, {head: ST.head})],
    blade: [KF(2, {cB: 8, cR: 0, th: -14, ed: -1, tw: 0, gB: -77, gE: -45, gD: .84, gF: 0, gL: .74}), KF(3, held(5, -2, 0, [.36, .54, -.14], 180)),
      KF(4, {cB: 2, cR: 22, th: 26, ed: -1, tw: 0, gF: 1, gL: .76}), KF(5, {cB: 0, cR: 30, th: 70, gL: .78}),
      KF(6, {cB: 0, cR: 33, th: 108, gL: .78}), KF(7, {cB: 0, cR: 34, th: 124, gL: .78}), KF(9, {th: 128, gL: .78}), KF(12, {cB: 0, cR: 34, th: 130, ed: -1, tw: 0, gF: 1, gL: .76}),
      KF(13, wheel(114, 24, .76)), KF(14, wheel(54, 24, .76)), KF(15, wheel(-24, 24, .76)), KF(16, wheel(-104, 24, .76)), KF(17, wheel(-184, 22, .76)), KF(18, wheel(-252, 14, .76)),
      KF(19, held(-8, 40, 0, [.16, .56, .26], 180, {rh: .7})), KF(20, held(0, -26, 0, [.05, .64, -.32], 180, {rh: .8})), KF(21, held(0, -20, 0, [.04, .64, -.42], 180, {rh: .8})),
      KF(22, held(4, -17, 0, [.03, .62, -.42], 176, {rh: .8})),
      KF(23, held(32, 4, 14, [0, .52, -.26], 150)), KF(24, held(77, 15, 34, [-.08, .42, -.1], 112)), KF(25, held(100, 14, 50, [-.14, .5, -.08])), KF(26, held(105, 13, 56, [-.15, .51, -.08])),
      KF(27, held(109, 12, 60, [-.16, .51, -.08])), KF(28, held(113, 8, 44, [-.15, .44, 0])),
      KF(29, held(112, 4, 24, [-.14, .42, .03])), KF(30, held(108, 1, 5, [-.14, .4, .04])), KF(31, held(100, 0, -6, [-.14, .4, .04])), KF(32, held(88, 0, -13, [-.12, .43, .04])),
      KF(33, held(58, 0, -22, [-.03, .5, .03])), KF(34, held(10, -1, -34, [.12, .6, 0])),
      KF(35, held(-38, -2, -46, [.32, .66, -.04])), KF(36, held(-64, -3, -52, [.46, .62, -.1])), KF(37, held(-76, -6, 0, [.79, .06, -.16])), KF(38, held(-81, -9, 0, [.8, .08, -.2])),
      KF(40, held(-76, -12, 0, [.76, .24, -.29], 118)), KF(42, held(-50, -10, 0, [.6, .36, -.34], 150)),
      KF(44, held(-6, -20, 0, [.4, .34, -.38], 168)), KF(46, {cB: 26, cR: 0, th: -36, ed: -1, tw: 0, gB: -40, gE: -51, gD: .62}), KF(48, {cB: 38, th: -40, gB: -32, gE: -50, gD: .6})],
    grip: [KF(2, {rh: 0}), KF(18, {rh: 0}), KF(23, {rh: 0})],
    arm: [KF(2, {aR: [-40, 26, .96]}), KF(3, {aR: [10, 30, .96]}), KF(5, {aR: [78, 64, .96]}), KF(7, {aR: [52, 66, .96]}), KF(10, {aR: [28, 68, .96]}), KF(11.5, {aR: [34, 66, .96]}),
      KF(12.7, {aR: [76, 44, .95]}), KF(14, {aR: [66, 18, .9]}), KF(16, {aR: [66, 14, .9]}),
      KF(18, {aR: [126, 6, .95]}), KF(20, {aR: [60, 0, .95]}), KF(22, {aR: [50, 0, .95]}), KF(25, {aR: [-20, 52, .95]}), KF(27, {aR: [-34, 58, .95]}), KF(30, {aR: [16, 34, .94]}),
      KF(33, {aR: [4, 46, .95]}), KF(35, {aR: [-22, 60, .96]}),
      KF(38, {aR: [-36, 44, .95]}), KF(43, {aR: [-4, 24, .95]}), KF(48, {aR: ST.aR})],
  }, {to: {...ST, rot: [-360, 0, 0]}, frame: 'clip', spin: [[0, 0], [27, 0], [28, -10], [29, -44], [30, -108], [31, -188], [32, -266], [33, -324], [34, -352], [35, -363], [36.5, -366], [40, -360], [60, -360]],
    eyes: [[0, .5], [4, .6], [7, .45], [11.5, .45], [13, 0], [17.5, 0], [19.5, .6], [27, .6], [28.5, .3], [30, 0], [32.5, 0], [35, .6], [60, .6]],
    src: 'v1 10.800-12.550 (cr_v1_a4, v1s_a3_*, v1s_a4_*): leap, apex glint, flip, the S-ribbon dive; the ring spin; apex 7 t'});
}
{
  // A6 back-blink: inside the bubble she kicks off the front (left) foot and is snatched back 0-3 (the module glides her 12 b back
  // in 3 t): the hips go first, the chest folded, the front leg, both arms and the blade streaming after them toward the player.
  // She appears at 4 on the right leg braced far behind her and slides on to 7.5, the hips sinking back over it, the straight front
  // leg dragging its heel, the tip scraping along the floor, the right arm held out for balance; she draws the front foot in and
  // rises through the sweep of the blade to her stance (settles 10-12)
  // (the feet on their own spots of the floor: the solver hangs them from the point under the pelvis, so its way is taken off)
  const planted = (len, hips, steps) => {
    const T = tracksOf({keys: mergeLayers([[KF(0, ST), KF(len, ST)], hips, steps])}, {pos: ST.pos, fL: ST.fL, fR: ST.fR});
    return Array.from({length: len + 1}, (_, t) => {
      const p = trackAt(T.pos, t), f = ch => trackAt(T[ch], t).map((v, i) => +(i === 1 ? v : v - p[i]).toFixed(3));
      return KF(t, {fL: f('fL'), fR: f('fR')}, 'l');
    });
  };
  const hips = [KF(2, {pos: [0, -.14, .28], rot: [-14, 4, 0]}), KF(3, {pos: [0, -.14, .06], rot: [-10, 12, 0]}), KF(4, {pos: [0, -.27, -.08], rot: [-6, 18, 0]}), KF(5, {pos: [0, -.42, .08], rot: [-1, 21, 0]}), KF(7, {pos: [0, -.53, .29], rot: [1, 23, 0]}, 'o'),
    KF(8, {pos: [0, -.51, .3], rot: [0, 22, 0]}), KF(10.5, {pos: [0, -.18, .12], rot: [-2, 9, 0]}), KF(12.5, {pos: ST.pos, rot: ST.rot})];
  const steps = [KF(2, {fL: [.14, .36, -.56], fR: [-.17, .56, -.22]}), KF(3, {fL: [.18, .44, -.8], fR: [-.24, .38, .36]}), KF(4, {fL: [.22, .3, -.92], fR: [-.3, .29, .76]}), KF(5, {fL: [.23, .24, -.88], fR: [-.3, .2, .8]}),
    KF(7.5, {fL: [.22, .24, -.7], fR: [-.3, .1, .86]}, 'o'), KF(8.7, {fL: [.18, .36, -.44]}), KF(9.9, {fL: ST.fL}), ...feet({fR: [-.3, .1, .86]}, ['fR', 9.7, 12.4, -.14, .1, .3])];
  F('a6', 20, {
    legs: planted(20, hips, steps), hips,
    chest: [KF(2, {tor: [-32, 6, 0]}), KF(3, {tor: [-27, 8, 0]}), KF(4, {tor: [-20, 8, 0]}), KF(5.5, {tor: [-25, 8, 0]}), KF(8, {tor: [-25, 8, -3]}), KF(10.5, {tor: [-8, 6, 0]}), KF(13, {tor: ST.tor})],
    head: [KF(2, {head: [28, -8, 0]}), KF(4, {head: [8, -22, 0]}), KF(8, {head: [8, -28, -3]}), KF(12, {head: ST.head})],
    blade: [KF(2, {cB: 2, cR: 0, th: -4, ed: -1, tw: 0, gB: -10, gE: -16, gD: 1}), KF(3, {cB: -8, th: -12, gB: -22, gE: -24, gD: .96}), KF(4, {cB: -24, th: -20, gB: -40, gE: -34, gD: .9}), KF(5.5, {cB: -42, th: -19, gB: -58, gE: -36, gD: .88}),
      KF(8, {cB: -30, th: -24, gB: -50, gE: -40, gD: .8}), KF(10, {cB: 12, th: -36, gB: -37, gE: -46, gD: .73}), KF(12, {cB: ST.cB, th: ST.th, gB: ST.gB, gE: ST.gE, gD: ST.gD})],
    arm: [KF(2, {aR: [80, 14, .96]}), KF(3, {aR: [56, 34, .96]}), KF(4.5, {aR: [4, 66, .96]}), KF(6.5, {aR: [-22, 74, .97]}), KF(8.5, {aR: [-18, 60, .96]}), KF(12, {aR: ST.aR})],
  }, {frame: 'clip', eyes: .7, live: {tor: [1, 0, 0], per: 14}, src: 'v1 16.233-16.367 (cr_v1_a6, v1s_a7_*): the back-blink, then line 12'});
}
{
  // A9 yellow-ring grand slash: she winds up to her right over her left foot 0-3 (a lilac streak at her right), spins once to her
  // left on that foot 3-9 with the blade flat at the waist (the ring at 4; eased in and out, the right foot sweeping round low, the
  // head letting go of the player and finding them first), steps out of the turn into the deep iai crouch by 10: side-on, the left
  // foot forward, the weight back over the right leg, the blade drawn back level at her right, the right hand on the scabbard's
  // throat (the yellow tell 8-16, the star 17). It sinks and coils on until 25 (lock 22, the full-screen magenta 24). The dash 26-28
  // (the module glides her) is one long lunge, the rear leg stretched, the cut 28 back-right -> front-left at the waist; the feet
  // skid to a stop 28-32 under a low zanshin, the blade out behind her left; from 33 she sits back out of the lunge and rises
  // the feet on their own spots of the floor: the solver hangs them from the point under the pelvis, so its way is taken off
  const planted = (len, hips, steps) => {
    const T = tracksOf({keys: mergeLayers([[KF(0, ST), KF(len, ST)], hips, steps])}, {pos: ST.pos, fL: ST.fL, fR: ST.fR});
    return Array.from({length: len + 1}, (_, t) => {
      const p = trackAt(T.pos, t), f = ch => trackAt(T[ch], t).map((v, i) => +(i === 1 ? v : v - p[i]).toFixed(3));
      return KF(t, {fL: f('fL'), fR: f('fR')}, 'l');
    });
  };
  const hips = [KF(3, {pos: [.13, -.17, -.12], rot: [-3, 20, 2]}), KF(4, {pos: [.13, -.19, -.12], rot: [-4, 8, -2]}), KF(5, {rot: [-5, -8, -4]}), KF(6, {rot: [-5, -14, -5]}), KF(7, {rot: [-5, -8, -4]}),
    KF(8, {pos: [.13, -.29, -.1], rot: [-4, 8, -2]}), KF(10, {pos: [0, -.5, .22], rot: [-4, 24, 0]}), KF(13, {pos: [0, -.54, .26], rot: [-4, 26, 0]}), KF(21, {pos: [-.01, -.57, .28], rot: [-5, 28, 0]}),
    KF(25, {pos: [-.02, -.63, .3], rot: [-6, 32, 0]}), KF(26, {pos: [0, -.46, .16], rot: [-15, 20, 0]}), KF(27, {pos: [.02, -.28, .02], rot: [-22, 0, 0]}),
    KF(28, {pos: [.03, -.46, -.02], rot: [-18, -12, -2]}), KF(29, {pos: [.03, -.51, -.1], rot: [-14, -20, -3]}), KF(32, {pos: [.04, -.5, -.24], rot: [-9, -27, -4]}, 'o'), KF(33, {pos: [.04, -.48, -.23], rot: [-8, -26, -4]}),
    KF(35, {pos: [.02, -.41, -.15], rot: [-5, -20, -2]}), KF(37, {pos: [0, -.31, -.04], rot: [-3, -10, -1]}), KF(39.5, {pos: [0, -.14, .02], rot: [-1, -2, 0]}), KF(42, {pos: ST.pos, rot: ST.rot})];
  // (a rear foot on its toes under a stretched leg: the sole stands steep, its middle up to .13 b off the floor, y .3)
  const steps = [KF(2.4, {fR: ST.fR}), KF(3, {fR: [-.17, .16, .14]}), KF(4, {fR: [-.26, .28, .16]}), KF(5, {fR: [-.3, .3, .34]}), KF(6.5, {fR: [-.32, .3, .52]}), KF(8, {fR: [-.3, .2, .66]}), KF(9, {fR: [-.28, .1, .72]}),
    KF(8, {fL: ST.fL}), KF(9, {fL: [.16, .25, -.36]}), KF(10.4, {fL: [.2, .1, -.6]}),
    KF(25.2, {fR: [-.28, .1, .72], fL: [.2, .1, -.6]}), KF(26, {fR: [-.27, .13, .76], fL: [.19, .26, -.62]}), KF(27, {fR: [-.24, .2, .95], fL: [.17, .36, -.74]}), KF(28, {fR: [-.21, .3, .99], fL: [.17, .1, -.8]}),
    KF(32, {fR: [-.19, .3, .75], fL: [.17, .1, -1.02]}, 'o'), KF(33.4, {fR: [-.19, .28, .74], fL: [.17, .1, -1.02]}), KF(35, {fL: [.15, .24, -.64]}), KF(36.6, {fR: [-.19, .1, .7], fL: [.13, .1, -.16]}),
    ...feet({fR: [-.19, .1, .7]}, ['fR', 37, 40.4, -.14, .1, .3])];
  F('a9', 64, {
    legs: planted(64, hips, steps), hips,
    chest: [KF(3, {tor: [-8, 30, 2]}), KF(4, {tor: [-8, 28, 0]}), KF(5, {tor: [-8, 18, -2]}), KF(6, {tor: [-8, 12, -3]}), KF(7, {tor: [-10, 14, -2]}), KF(8, {tor: [-14, 26, 0]}), KF(10, {tor: [-22, 38, 0]}),
      KF(21, {tor: [-25, 41, -2]}), KF(25, {tor: [-29, 46, -3]}), KF(26, {tor: [-24, 44, -3]}), KF(27, {tor: [-20, 14, -2]}), KF(28, {tor: [-18, -12, -1]}), KF(30, {tor: [-14, -34, 0]}), KF(33, {tor: [-11, -40, 0]}),
      KF(37, {tor: [-7, -12, 0]}), KF(40, {tor: [-4, 4, 0]}), KF(43, {tor: ST.tor})],
    head: [KF(3, {head: [-4, -26, 0]}), KF(4, {head: [-4, -32, 0]}), KF(5, {head: [-6, -28, 2]}), KF(6, {head: [-6, -28, 3]}), KF(7, {head: [-4, -42, 2]}), KF(10, {head: [2, -46, -4]}), KF(25, {head: [4, -54, -6]}), KF(28, {head: [4, 8, 2]}), KF(32, {head: [-2, 40, 4]}), KF(40, {head: ST.head})],
    blade: [KF(3, SWf(112, 6, 90, -24, .62)), KF(4, SWf(114, 6, 92, -25, .62)), KF(5, SWf(109, 6, 88, -26, .63)), KF(6, SWf(102, 6, 84, -26, .63)), KF(7, SWf(100, 6, 84, -26, .63)), KF(8, SWf(110, 6, 92, -27, .62)),
      KF(9, SWf(121, 6, 100, -29, .62)), KF(10, SWf(124, 5, 104, -30, .62)), KF(17, SWf(127, 4, 107, -30, .62)), KF(25, SWf(131, 3, 110, -30, .62)), KF(26, SWf(110, 5, 92, -30, .63), 'i'), KF(27, SWf(52, 6, 38, -29, .65)),
      KF(28, SWf(-20, 6, -20, -28, .68)), KF(29, SWf(-86, 4, -74, -24, .74)), KF(30, SWf(-118, 0, -98, -18, .9)), KF(31, SWf(-131, -4, -106, -14, 1)), KF(33, SWf(-134, -8, -108, -12, 1.02)), KF(35, {...SWf(-108, -8, -98, -20, .88), tw: 136}),
      KF(37, {...SWf(-62, 6, -76, -38, .7), tw: 160}), KF(39, {cB: 2, cR: 0, th: -32, ed: 0, tw: 80, gB: -44, gE: -50, gD: .62}), KF(41, {cB: 33, cR: 0, th: -40, ed: -1, tw: 0, gB: -32, gE: -50, gD: .6}), KF(43, {cB: ST.cB, cR: 0, th: ST.th, ed: -1, tw: 0, gB: ST.gB, gE: ST.gE, gD: ST.gD})],
    arm: [KF(3, {aR: [10, 50, .95]}), KF(6, {aR: [-14, 62, .95], hsR: 0}), KF(10, {aR: [34, 30, .94], hsR: 1, hR: 'grip'}), KF(25, {aR: [44, 36, .93], hsR: 1}), KF(27, {hsR: 0, hR: 'open'}), KF(28, {aR: [-20, 56, .95]}), KF(31, {aR: [-38, 66, .96]}), KF(35, {aR: [-24, 48, .96]}), KF(40, {aR: ST.aR})],
  }, {frame: 'clip', eyes: [[0, .6], [3, .6], [4, .15], [5, 0], [7, 0], [8.5, .7], [27, .7], [40, .6]], lag: {aR: 1}, live: {tor: [1.3, 0, 0], per: 9},
    spin: [[3, 0], [4, -40], [5, -115], [6, -200], [7, -280], [8, -334], [9, -356], [10, -360]],
    src: 'v1 13.067-14.733 (cr_v1_a9_ring*, cr_yellow_cmp, v1s_a5_*, v1s_a6_*): spin, the ring, the yellow tell, the star, the magenta screen, the iai cut'});
}
{
  // A10 yellow plunge (the module lifts her 5 b, hangs her there and drops her on the locked spot), 12-22f. The spring (crouch 0 - spring 2):
  // the hips drop, both arms swing down, the legs push her long (3-5) while both hands bring the blade up. The hang: a high guard at her
  // left, the blade's point up, out past the hat (reached at 6 = hit - 16), the left knee drawn up, the right leg trailing; she floats on,
  // the hips turn further away under the raised blade, the knees tuck, the back arches (the yellow tell 10-18, lock 14). The plunge
  // (dive 20): the legs shoot down, the hips snap round to the front, then the chest, the arms and the blade: down in front with both
  // hands (hit 22) into a long stance, the rear knee turned out; the landing sinks through to 24, springs back a little (the blade with
  // it), and she comes up over the front foot, the right foot stepping up to it, into the guard by 32
  // (scarlet_retarget.mjs A10-HIGH holds the grip before her chin in the hips' frame and th at 95 over 8-19: the blade is turned by its plane)
  const unit3 = v => { const n = Math.hypot(...v); return v.map(x => x / n); }, dot3 = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
  const cross3 = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
  // the raised blade: its point at the angle `a` (0 forward, 90 up, 180 back), leaning `o` deg out to her left, the edge down the front;
  // written with th 95 (the plane's bearing and roll carry the direction), the hand in the hips' frame turned by `y`
  const raised = (a, o, y, gE = 25, gD = .76, x = {}) => {
    const sa = Math.sin(a * DEG), ca = Math.cos(a * DEG), so = Math.sin(o * DEG), co = Math.cos(o * DEG), d = [so, co * sa, -co * ca], c95 = Math.cos(95 * DEG), s95 = Math.sin(95 * DEG);
    const b = Math.atan2(-d[0], -d[2]) + Math.acos(c95 / Math.hypot(d[0], d[2])), u = [-Math.sin(b), 0, -Math.cos(b)], v = d.map((k, i) => (k - c95 * u[i]) / s95);
    const cR = Math.atan2(dot3(cross3([0, 1, 0], v), u), v[1]), E = u.map((k, i) => -s95 * k + c95 * v[i]), e0 = [0, -ca, -sa], e = unit3(e0.map((k, i) => k - dot3(e0, d) * d[i]));
    return {cB: b / DEG, cR: cR / DEG, th: 95, ed: 1, tw: Math.atan2(dot3(cross3(E, e), d), dot3(E, e)) / DEG, gF: 0, gB: y, gE, gD, ...x};
  };
  // a blade at bearing `b`, `up` deg above the horizontal, its edge down (tw 180), the hand `at` [left, forward, up] b from the middle of her chest
  const held = (b, up, at, tw = 180, x = {}) => {
    const r = Math.hypot(at[0], at[1]);
    return {cB: b, cR: 0, th: up, ed: 1, tw, gF: 0, gB: Math.atan2(-at[0], at[1]) / DEG, gE: Math.atan2(at[2], r) / DEG, gD: Math.hypot(r, at[2]) / .724, ...x};
  };
  // a foot in the air on [x, z] of the hips' own frame, the hips turned by `y`
  const ride = (x, h, z, y) => [x * Math.cos(y * DEG) + z * Math.sin(y * DEG), h, -x * Math.sin(y * DEG) + z * Math.cos(y * DEG)];
  F('a10', 56, {
    hips: [KF(2, {pos: [0, -.42, .07], rot: [-6, 0, 0]}), KF(3, {pos: [0, -.03, -.03], rot: [-8, -3, 0]}), KF(4.5, {pos: [0, .09, 0], rot: [3, -20, 0]}), KF(6, {pos: [0, .14, 0], rot: [7, -37, 0]}),
      KF(9, {pos: [0, .23, 0], rot: [4, -43, 0]}),
      KF(14, {pos: [0, .33, .02], rot: [7, -48, -2]}), KF(18.3, {pos: [0, .41, .05], rot: [13, -54, -4]}), KF(20, {pos: [0, .24, -.02], rot: [-8, -26, 0]}),
      KF(21, {pos: [0, .06, -.06], rot: [-15, -6, 0]}), KF(22, {pos: [0, -.1, -.08], rot: [-14, 0, 0]}),
      KF(23, {pos: [0, -.41, -.09], rot: [-10, 0, 0]}), KF(24, {pos: [0, -.49, -.09], rot: [-7, 0, 0]}), KF(25.7, {pos: [0, -.4, -.1], rot: [-9, 0, 0]}),
      KF(27.3, {pos: [.01, -.39, -.11], rot: [-8, 1, 0]}), KF(30, {pos: [.02, -.2, -.12], rot: [-5, 2, 0]}), KF(32.5, {pos: [0, -.06, -.02], rot: [-2, 0, 0]}), KF(36, {pos: ST.pos, rot: ST.rot})],
    legs: [KF(2, {fL: ST.fL, fR: ST.fR, lf: 0}), KF(3, {fL: [.12, .1, -.04], fR: [-.13, .12, .08], lf: .2}), KF(4, {fL: ride(.12, .15, .08, -12), fR: ride(-.13, .16, .2, -12), lf: 1}),
      KF(5.5, {fL: ride(.12, .34, -.08, -32), fR: ride(-.13, .22, .32, -32)}),
      KF(8, {fL: ride(.12, .56, -.28, -42), fR: ride(-.13, .4, .46, -42)}), KF(12, {fL: ride(.12, .64, -.34, -46), fR: ride(-.13, .48, .52, -46)}),
      KF(18.3, {fL: ride(.12, .8, -.34, -54), fR: ride(-.13, .64, .54, -54), lf: 1}),
      KF(20, {fL: ride(.14, .42, -.2, -26), fR: ride(-.15, .36, .34, -26)}), KF(21, {fL: [.18, .2, -.24], fR: [-.18, .22, .46], lf: .8}),
      KF(22, {fL: [.2, .1, -.36], fR: [-.26, .1, .5], kR: ST.kR, lf: 0}), KF(23.5, {kR: [-.9, 0, -.5]}), KF(27, {kR: [-.8, 0, -.6]}), KF(30, {kR: ST.kR}),
      ...feet({fL: [.2, .1, -.36], fR: [-.26, .1, .5]}, ['fR', 27, 30.6, -.14, .1, .08], ['fL', 30, 33, .13, -.12, .06])],
    chest: [KF(2, {tor: [-26, 6, 0]}), KF(3.5, {tor: [4, 2, 0]}), KF(5, {tor: [8, -6, 3]}), KF(7, {tor: [6, -8, 4]}), KF(10, {tor: [2, -4, 3]}), KF(14, {tor: [6, -6, 4]}),
      KF(18.5, {tor: [12, -10, 5]}), KF(20, {tor: [4, -6, 2]}),
      KF(21, {tor: [-12, 0, 0]}), KF(22, {tor: [-26, 0, 0]}), KF(23, {tor: [-33, 2, 0]}), KF(24.3, {tor: [-36, 2, 0]}), KF(26, {tor: [-26, 3, 0]}), KF(27.6, {tor: [-27, 3, 0]}),
      KF(30.3, {tor: [-14, 5, 0]}), KF(33, {tor: [-6, 7, 0]}), KF(37, {tor: ST.tor})],
    head: [KF(2, {head: [18, -4, 0]}), KF(4, {head: [-12, 2, 0]}), KF(9, {head: [-22, 22, 0]}), KF(18.5, {head: [-34, 36, 0]}), KF(20.5, {head: [-6, 12, 0]}), KF(22, {head: [12, 0, 0]}),
      KF(24, {head: [18, -2, 0]}), KF(32, {head: ST.head})],
    blade: [KF(2, {cB: 8, cR: 0, th: -14, ed: 1, tw: 180, gB: -77, gE: -45, gD: .84, gF: 0}), KF(3, held(-2, 2, [.32, .52, -.16])), KF(4, held(-20, 42, [.28, .52, .06])),
      KF(5, raised(86, 27, -28, 16, .78)), KF(6, raised(108, 27, -37)), KF(7, raised(111, 27, -39)), KF(8, raised(111, 27, -41)),
      KF(13, raised(112, 28, -47)), KF(18, raised(116, 30, -54)), KF(19, raised(115, 30, -46)), KF(20, raised(90, 32, -46, 25, .84)), KF(21, held(-5, 32, [.18, .76, .02])),
      KF(22, held(0, -28, [.05, .68, -.3])), KF(23, held(0, -26, [.04, .64, -.42])), KF(24, held(0, -20, [.04, .62, -.43])),
      KF(25.7, held(1, -9, [.05, .62, -.36])), KF(27.3, held(3, -15, [.07, .6, -.36])), KF(29.5, held(13, -25, [.15, .52, -.32])),
      KF(32.5, {cB: 34, cR: 0, th: -38, ed: -1, tw: 0, gB: -34, gE: -48, gD: .66}), KF(36, {cB: 38, th: -40, gB: -32, gE: -50, gD: .6})],
    grip: [KF(3, {rh: 0}), KF(4, {rh: .5}), KF(5, {rh: 1}), KF(27, {rh: 1}), KF(29, {rh: 0})],
    arm: [KF(2, {aR: [-40, 26, .96]}), KF(3, {aR: [10, 20, .96]}), KF(4, {aR: [56, 0, .95]}), KF(6, {aR: [80, -10, .95]}), KF(27, {aR: [56, -6, .95]}), KF(30, {aR: [16, 22, .95]}),
      KF(34, {aR: ST.aR})],
  }, {frame: 'clip', eyes: [[0, .5], [4, .6], [9, .5], [18.5, .5], [20, .4], [23, .55], [56, .6]],
    src: 'v1 20.000-21.700 (v1s_a10_*, cr_yellow_cmp): spring, the yellow tell in the air, the dive, the radial burst'});
}
{
  // A7 moon disc (R2, A13): a7_tell: a step back 0, the yellow tell 2-10 (blade raised across), the retreat 4-14 (the module glides
  // her 6 b back), settle 14. a7_throw: crouch with the sword flat to her right 0, blade up 4, the crescent over her right 6, the
  // spin to her left 7-11 (the ring thickens into the disc), release 12 (the throw toward the player)
  C('a7_tell', [K(0, ST), K(3, {pos: [0, -.1, .04], tor: [4, 20, 0], head: [-8, -14, 0], ...B(-10, -45, 78, -1, {gL: .52}), fR: [-.14, .1, .22], aR: [20, 30, .95]}),
    K(4, {pos: [0, -.14, .06], tor: [10, 18, 0], fL: [.12, .12, .04], fR: [-.12, .1, .2], hairS: .6, skW: -.6}, 'o'),
    K(10, {pos: [0, -.12, .04], tor: [8, 16, 0]}), K(13, {...B(20, -20, 20, -1, {gL: .55}), pos: [0, -.12, 0], tor: [-2, 14, 0], hairS: .2, skW: -.2}), K(16, {...ST2})],
    {src: 'v3 14.63-15.10 (cr_v3_tell_zoom, mg_yellow_cmp): the yellow tell, the retreat'});
  C('a7_throw', [K(0, {...ST2, ...CROUCH, ...B(0, -88, 90, -1, {gL: .6}), tor: [-14, 30, 0]}), K(4, {...B(0, 0, 100, -1, {gL: .5}), tor: [0, 20, 0], pos: [0, -.12, 0]}),
    K(6, {...B(30, 0, -20, -1, {gL: .58}), tor: [-8, 30, 0], pos: [0, -.2, 0]}, 'l'),
    K(7, {rot: [0, -40, 0], ...B(0, -88, 70, -1, {gL: .62}), tor: [-6, 22, 0]}, 'l'), K(8, {rot: [0, -120, 0], ...B(0, -88, 90, -1, {gL: .64})}, 'l'),
    K(9, {rot: [0, -200, 0]}, 'l'), K(10, {rot: [0, -275, 0]}, 'l'), K(11, {rot: [0, -345, 0], ...B(0, -88, 66, -1, {gL: .64}), tor: [-8, 26, 0]}, 'l'),
    K(12, {rot: [0, -360, 0], ...B(0, -88, 0, -1, {gL: .66}), tor: [-10, -10, 0], ...F_LUNGE}, 'l'), K(13, {...B(0, -88, -64, -1, {gL: .62}), tor: [-10, -22, 0]}, 'o'),
    K(16, {...B(0, -70, -70, -1, {gL: .58}), tor: [-8, -16, 0], pos: [0, -.16, 0]})],
    {src: 'v3 15.10-16.90 (v3r_d1/d2/d3_*, cr_v3_disc1_gold): crouch, blade up, the crescent, the spin, the release'});
}

// ---- the ghost gauntlet move set (S4 p_ghost.py; PLAN §4.5): one clip per move; the scripts play the next over the previous ----
{
  // 12-22f: the nine cuts are one phrase. A clip is written in the player's frame (frame 'clip') and starts in the very pose the clip
  // before it ends in (the shared poses below): the follow-through of a cut is the first half of the next wind-up. blend 1: a clip whose
  // hit is its tick 3 has its first ticks authored too (the default blend would draw one straight line from the pose before to the hit).
  // The blade as one direction: bearing b (+ = her right), elevation e, the edge turned r deg from up (90 her left, -90 her right, 180 down:
  // it leads the cut), the hand on the swing sphere at bearing hb, elevation he, distance hd.
  const bl = (b, e, r, hb, he, hd) => ({cB: b, cR: 0, th: e, ed: 1, tw: r, gF: 0, gB: hb, gE: he, gD: hd});
  // Feet that really stand: a spot [x, z] of the floor is written like a stance's fL / fR; sole() gives the channel's value for a pelvis at
  // pos, turned yaw and spun spin deg (s 1 left, -1 right); stand() puts a pose on two spots.
  const JX = .125 / S_LEG_SRC - .105, turnY = (x, z, y) => { const c = Math.cos(y * DEG), s = Math.sin(y * DEG); return [x * c + z * s, z * c - x * s]; };
  const sole = (s, [x, z], pos, yaw, spin = 0) => { const a = turnY(x + s * JX - pos[0], z - pos[2], -spin), b = turnY(s * JX, 0, yaw); return [a[0] - b[0], a[1] - b[1]]; };
  const stand = (p, L, R) => { const a = sole(1, L, p.pos, p.rot[1]), b = sole(-1, R, p.pos, p.rot[1]); return {...p, lf: 0, fL: [a[0], .1, a[1]], fR: [b[0], .1, b[1]]}; };
  // walk: the feet of the ticks t0..t1, tick by tick: each stands on its spot whatever the pelvis does above it and goes to the next one in
  // its steps [foot, t0, t1, x, z, lift (blocks), way]; lift 0 = the foot slides (a pivot); way [[tick, x, y, z], ...]: in the middle of the
  // step the body carries the foot along these points of the clip's (spinning) frame. hips: the layers that move the pelvis, spin: the clip's.
  const walk = (t0, t1, len, from, to, hips, L, R, steps, spin) => {
    const T = tracksOf({keys: mergeLayers([[KF(0, from), KF(len, to)], hips])}, {pos: from.pos, rot: from.rot}), curve = (v, d) => tracksOf({keys: v.map(([t, x, e]) => KF(t, {x}, e))}, {x: d}).x;
    const S = spin && curve(spin, 0), sm = u => { const x = Math.max(0, Math.min(1, u)); return x * x * (3 - 2 * x); };
    return Array.from({length: t1 - t0 + 1}, (_, i) => {
      const t = t0 + i, pos = trackAt(T.pos, t), yaw = trackAt(T.rot, t)[1], sp = S ? trackAt(S, t) : 0, out = {};
      for (const [ch, s, W] of [['fL', 1, L], ['fR', -1, R]]) {
        let at = W, y = 0, q = null, w = 0;
        for (const [f, a, b, x, z, lift = .1, way] of steps) {
          if (f !== ch || t <= a) continue;
          const u = Math.min(1, (t - a) / (b - a)), k = sm(u);
          at = [at[0] + (x - at[0]) * k, at[1] + (z - at[1]) * k]; y = lift * Math.sin(Math.PI * u ** .85);
          if (way && u < 1) { const p = way[0], e = way[way.length - 1]; w = sm((t - a) / (p[0] - a)) * sm((b - t) / (b - e[0])); q = trackAt(curve([[0, p.slice(1)], ...way.map(([n, ...v]) => [n, v])], p.slice(1)), t); }
        }
        const p = sole(s, at, pos, yaw, sp), v = [p[0], .1 + y / S_LEG_SRC, p[1]];
        out[ch] = (q ? v.map((x, j) => x + (q[j] - x) * w) : v).map(x => +x.toFixed(3));
      }
      return KF(t, out, 'l');
    });
  };
  // the poses the clips hand over in (all wind-ups: the blade stands clear of her body and hat, wide or high, seen from the front)
  // RING0: braking on the stretched right leg, her weight on the bent left one, coiled to her left, the blade drawn back wide at her left
  const L_RING = [.26, .6], R_RING = [-.16, -.74];
  const RING0 = stand({...ST2, pos: [.03, -.42, .16], rot: [2, -32, -5], tor: [-8, -24, -5], head: [-4, 44, 6], ...bl(-128, 22, -115, -106, 2, 1.1), aR: [44, 30, .95]}, L_RING, R_RING);
  // RISE0: the mirror of it: the left leg stretched in front, coiled to her right over the bent right leg, the blade low and wide at her right
  const L_RISE = [.15, -.78], R_RISE = [-.28, .56];
  const RISE0 = stand({...ST2, pos: [-.04, -.42, .18], rot: [2, 32, 5], tor: [-8, 26, 7], head: [-6, -46, -8], ...bl(114, -13, 105, 78, -26, .64), aR: [50, 40, .95]}, L_RISE, R_RISE);
  // LEAP0: the right foot in front, turned to her left, the blade raised behind her left shoulder
  const L_LEAP = [.26, .36], R_LEAP = [-.14, -.48];
  const LEAP0 = stand({...ST2, pos: [.05, -.3, .1], rot: [2, -30, -4], tor: [2, -22, -5], head: [-6, 44, 6], ...bl(-130, 42, -135, -104, 12, 1.1), aR: [36, 36, .95]}, L_LEAP, R_LEAP);
  // SWEEP0: the lowest of them: sliding on the stretched left leg, coiled to her right, the blade held back wide just above the floor
  const L_SWEEP = [.16, -.84], R_SWEEP = [-.3, .52];
  const SWEEP0 = stand({...ST2, pos: [-.04, -.5, .2], rot: [4, 38, 7], tor: [-12, 26, 7], head: [-6, -52, -10], ...bl(120, -8, 95, 86, -20, .62), aR: [66, 36, .95]}, L_SWEEP, R_SWEEP);
  // X0: hanging in the air, coiled to her right with one knee up, the blade drawn back high at her right
  const X0 = {...ST2, pos: [0, -.12, 0], rot: [6, 28, 12], tor: [4, 28, 6], head: [-10, -46, -12], lf: 1, fL: [.15, .8, -.34], fR: [-.13, .5, .38], ...bl(126, 34, 95, 64, -6, .82), aR: [60, 44, .95]};
  // WRAP0: landed on the right foot, coiled to her left, the blade back at her left, a little above the floor's level
  const L_WRAP = [.26, .54], R_WRAP = [-.16, -.62];
  const WRAP0 = stand({...ST2, pos: [.03, -.44, .1], rot: [0, -34, -5], tor: [-10, -24, -5], head: [-2, 46, 6], ...bl(-126, 17, -115, -106, -2, 1.1), aR: [50, 30, .95]}, L_WRAP, R_WRAP);
  // DOME0: over the bent right leg, the left one stretched in front, coiled to her right, the blade raised before her right shoulder
  const L_DOME = [.16, -.76], R_DOME = [-.28, .52];
  const DOME0 = stand({...ST2, pos: [-.04, -.36, .18], rot: [4, 28, 6], tor: [0, 22, 6], head: [-6, -44, -10], ...bl(62, 50, 90, 54, -4, .78), aR: [44, 46, .95]}, L_DOME, R_DOME);
  // g_brim: the right hand rises to the brim (the "ultimate incoming" pose) and stays (loop 6-14): the chin dips to meet the hand, the weight
  // sinks onto the back foot, then a slow breath under the hat
  const BR = {...ST2, hR: 'brim', bwR: 1, bzR: 30, pR: [.8, -.2, .3], head: [-8, -6, 0]};
  F('g_brim', 14, {
    hips: [KF(3, {pos: [0, -.18, .03], rot: [0, 4, 0]}), KF(6, {pos: BR.pos, rot: [0, 0, 0]}, 'o'), KF(10, {pos: [0, -.15, .02], rot: [0, 2, 0]}), KF(14, {pos: BR.pos, rot: [0, 0, 0]})],
    chest: [KF(3, {tor: [-13, 14, 2]}), KF(6, {tor: BR.tor}, 'o'), KF(10, {tor: [-13, 11, 1]})],
    head: [KF(3, {head: [-16, -10, 3]}), KF(6, {head: BR.head}, 'o'), KF(10, {head: [-11, -8, 2]})],
    arm: [KF(0, {bwR: 0, hR: 'open', aR: ST2.aR, pR: ST2.pR}), KF(1, {hR: 'brim'}), KF(3, {aR: [96, 40, .93], pR: BR.pR, bwR: .4}), KF(6, {bwR: 1}, 'o'), KF(14, {bwR: 1})],
    cloth: [KF(4, {hairS: .15, skW: -.1}), KF(8, {hairS: 0, skW: 0})],
  }, {from: ST2, to: BR, src: 'v2 f540-f550, v3 f440-f448 (cr_pretell_*): the hand to the brim'});
  // g_tell: the hat pose (the lilac switch is the module's look/form/ghost at 0), she gathers herself under the brim 1, then opens - the free
  // hand swept off the brim, the chest and the cloth flung out as the mist bursts 3 -, gone 4
  F('g_tell', 12, {
    hips: [KF(1, {pos: [0, -.24, .02], rot: [0, 4, 0]}), KF(2, {pos: [0, -.2, .02], rot: [2, 0, 0]}), KF(3, {pos: [0, -.06, 0], rot: [6, -10, -3]})],
    chest: [KF(1, {tor: [-16, 14, 2]}), KF(2, {tor: [-8, 8, 0]}), KF(3, {tor: [6, -12, -4]})],
    head: [KF(1, {head: [-14, -8, 2]}), KF(3, {head: [4, 14, 4]})],
    arm: [KF(1, {hR: 'brim', bwR: 1, pR: BR.pR, aR: [100, 40, .93]}), KF(2, {hR: 'open', bwR: .4, aR: [130, 46, .98]}, 'l'), KF(3, {bwR: 0, pR: ST2.pR, aR: [30, 84, .97]}, 'l')],
    sword: [KF(1, {gD: .78}), KF(2, {gD: .86}), KF(3, {gB: -58, gE: -34, gD: .96, cB: 20, th: -34})],
    cloth: [KF(1, {hairS: 0, skW: 0}), KF(3, {vis: 1, hairS: .8, skW: -.7}), KF(4, {vis: 0}, 'l'), KF(12, {vis: 0})],
  }, {from: BR, blend: 1, src: 'v2 f582-f620, v3 f492-f523 (cr_tell_T0): one-tick lilac switch, burst, ribbons', cuts: [4]});
  // g_reform: out of the pose she is caught in - the dive that landed (the gauntlet's fail: the module lets her down 1 b in 2 ticks) or the
  // lunge of the grab that missed (on the floor, the right foot in front) - she comes down onto the right foot and folds deep over it 2-4
  // (solid 4), the free arm thrown back, the blade swept out low at her left; then she straightens up and gathers the feet into the guard 10.
  // blend 2: the landing is her first own pose, the two ticks before it are the way there from either
  {
    const L = [.28, .46], R = [-.2, -.5], hips = [KF(0, {pos: [0, -.36, 0], rot: [-20, -12, 0]}), KF(2, {pos: [0, -.42, -.04], rot: [-16, -12, 0]}), KF(3.4, {pos: [-.01, -.56, -.08], rot: [-12, -12, 0]}), KF(4.4, {pos: [-.01, -.55, -.07], rot: [-10, -12, 0]}),
      KF(6.5, {pos: [0, -.41, -.03], rot: [-5, -8, 0]}), KF(8.6, {pos: [0, -.18, 0], rot: [1, -2, 0]})];
    const S0 = stand({...ST2, pos: ST2.pos}, [F_WIDE.fL[0], F_WIDE.fL[2]], [F_WIDE.fR[0], F_WIDE.fR[2]]);
    F('g_reform', 10, {
      hips, legs: walk(0, 10, 10, S0, S0, hips, L, R, [['fR', 5.2, 7.7, F_WIDE.fR[0], F_WIDE.fR[2], .08], ['fL', 7, 9.7, F_WIDE.fL[0], F_WIDE.fL[2], .07]]),
      chest: [KF(0, {tor: [-18, -4, 0]}), KF(2, {tor: [-22, -4, 0]}), KF(4, {tor: [-29, -6, 0]}), KF(6.5, {tor: [-19, 2, 0]}), KF(8.6, {tor: [-8, 9, 0]})],
      head: [KF(0, {head: [2, 8, 0]}), KF(2, {head: [2, 8, 0]}), KF(4, {head: [5, 12, 0]}), KF(6.5, {head: [10, 3, 0]}), KF(8.6, {head: [0, -7, 0]})],
      sword: [KF(0, bl(-40, -40, 160, -40, -34, 1.1)), KF(2, bl(-54, -30, 146, -56, -32, 1.06)), KF(3.6, bl(-78, -14, 126, -76, -28, 1.05)), KF(5, bl(-66, -14, 126, -72, -31, 1.02)), KF(7.5, bl(8, -25, 160, -48, -41, .86))],
      arm: [KF(0, {aR: [20, 60, .95], rh: 0}), KF(2, {aR: [0, 64, .95]}), KF(4, {aR: [-40, 56, .95]}), KF(7, {aR: [-8, 38, .95]})],
      cloth: [KF(0, {vis: 1, hairS: .6, skW: -.7}), KF(2, {hairS: .8, skW: -.7}), KF(4, {hairS: -.4, skW: .4}), KF(6.5, {hairS: .2, skW: -.1}), KF(9, {hairS: 0, skW: 0})],
    }, {from: {...ST2, ed: 1, tw: 180}, to: {...S0, ed: 1, tw: 180}, frame: 'clip', eyes: [[0, .2], [3, .4], [10, .5]], blend: 2, src: 'the ghost reforms (R1 / R3, A8 fail)'});
  }
  // D1 g_dash: a small ghost far away, side-on in the air with the blade drawn back (the wind-up of the ring it leads into, from its first
  // shown tick): she floats up, then draws back like a bow 3-5, the free arm aimed at the player, the straight dash 6-10 (flat along the way,
  // the legs trailing), the legs swing through and brake at the player's right 10
  F('g_dash', 12, {
    hips: [KF(0, {rot: [4, -28, 0], pos: [0, .1, .02]}), KF(2.5, {rot: [7, -30, -1], pos: [0, .2, .06]}), KF(5, {rot: [17, -39, -5], pos: [0, -.02, .16]}), KF(6, {rot: [-14, -30, -1], pos: [0, .06, .02]}),
      KF(7, {rot: [-44, -20, 0], pos: [0, .09, -.06]}), KF(8, {rot: [-52, -18, 0], pos: [0, .08, -.08]}), KF(9, {rot: [-22, -24, -2], pos: [0, 0, 0]}), KF(10, {rot: [6, -32, -4], pos: [.03, -.4, .08]}),
      KF(11, {rot: [4, -33, -5], pos: [.03, -.48, .14]})],
    chest: [KF(0, {tor: [-4, -26, 0]}), KF(5, {tor: [-14, -36, -4]}), KF(7, {tor: [-8, -24, 0]}), KF(9, {tor: [-10, -24, 0]}), KF(10, {tor: [-14, -22, -3]})],
    legs: [KF(0, {fL: [.12, .2, .22], fR: [-.1, .58, -.26], lf: 1}), KF(2.5, {fL: [.12, .22, .22], fR: [-.1, .62, -.3]}), KF(5, {fL: [.13, .56, .16], fR: [-.11, .88, -.36]}), KF(7, {fL: [.11, .13, .1], fR: [-.11, .24, .2]}),
      KF(8, {fL: [.11, .12, .16], fR: [-.11, .28, .16], lf: 1}, 'l'), KF(9, {fL: [.18, .3, .3], fR: [-.14, .34, -.5], lf: .8}, 'l'), KF(10, {fL: RING0.fL, fR: RING0.fR, lf: 0}, 'l')],
    head: [KF(0, {head: [-4, 34, 0]}), KF(5, {head: [6, 46, 4]}), KF(8, {head: [40, 26, 0]}), KF(10, {head: [2, 34, 2]})],
    // (the hand keeps its place in the world while the body dives under it: the wind-up stands from the hover to the cut)
    hand: [KF(0, {gE: -8}), KF(4, {gE: -10}), KF(6, {gE: -14, gB: -107}), KF(8, {gE: -14, gB: -109}), KF(9, {gE: -10, gB: -107}), KF(10, {gE: 6}), KF(11, {gE: 7})],
    arm: [KF(0, {aR: [40, 46, .95]}), KF(2.5, {aR: [42, 60, .95]}), KF(5, {aR: [36, 78, .97]}), KF(8, {aR: [-44, 18, .97]}), KF(10, {aR: [30, 40, .95]})],
    cloth: [KF(0, {vis: .6, hairS: 0, skW: 0}), KF(2, {vis: 1}, 'l'), KF(5, {hairS: .3, skW: -.3}), KF(7, {hairS: -.8, skW: 1}), KF(9, {hairS: -.7, skW: .8}), KF(11, {hairS: .3, skW: -.2})],
  }, {from: RING0, frame: 'clip', eyes: .7, blend: 1, src: 'v2 10.433 / 15.00, v3 8.933 / 11.550 (v2f_b1_dash): far reappear, hover, straight dash'});
  // D2 g_glide: appears crouched at the player's side 0, drops into a long low slide 2-9 (the left leg stretched ahead, leaning back against
  // it, the sword arm already back), the stop throws her weight and her skirts forward over the front leg 9-10 and she sinks back into the coil
  {
    const hips = [KF(0, {pos: [-.02, -.34, .02], rot: [-6, 34, 3]}), KF(2.5, {pos: [-.04, -.48, .2], rot: [9, 40, 8]}), KF(5.5, {pos: [-.06, -.56, .28], rot: [14, 45, 11]}), KF(8, {pos: [-.05, -.56, .23], rot: [9, 41, 8]}),
      KF(10, {pos: [-.03, -.56, .06], rot: [-4, 35, 3]})];
    F('g_glide', 12, {
      hips, legs: walk(0, 12, 12, SWEEP0, SWEEP0, hips, [.15, -.4], [-.26, .36], [['fL', 0, 2.5, ...L_SWEEP, .06], ['fR', 0, 2.5, ...R_SWEEP, 0], ['fR', 2.5, 6, -.35, .62, 0], ['fR', 7.5, 10.5, ...R_SWEEP, 0]]),
      chest: [KF(0, {tor: [-12, 22, 4]}), KF(2.5, {tor: [-9, 25, 6]}), KF(5.5, {tor: [-1, 30, 10]}), KF(8, {tor: [-6, 27, 8]}), KF(10, {tor: [-24, 22, 4]})],
      head: [KF(3, {head: [-10, -54, -12]}), KF(8, {head: [-10, -54, -12]}), KF(10, {head: [0, -50, -6]})],
      hand: [KF(0, {gB: 76, gE: -16, gD: .7}), KF(3, {gB: 86, gE: -20, gD: .62}), KF(8, {gB: 86, gE: -20, gD: .62}), KF(10, {gB: 80, gE: -22, gD: .74})],
      // (the free arm trails behind her through the slide and is thrown forward when she stops)
      arm: [KF(0, {aR: [40, 40, .95]}), KF(2, {aR: [-8, 62, .95]}), KF(4.5, {aR: [-52, 58, .95]}), KF(8, {aR: [-54, 50, .95]}), KF(10.5, {aR: [40, 42, .95]})],
      cloth: [KF(0, {vis: .6, hairS: 0, skW: 0}), KF(2, {vis: 1}, 'l'), KF(3, {hairS: -.7, skW: .8}), KF(8, {hairS: -.7, skW: .8}), KF(10, {hairS: .6, skW: -.6}), KF(12, {hairS: .1, skW: 0})],
    }, {from: SWEEP0, frame: 'clip', eyes: .65, blend: 1, src: 'v2 13.350, v3 13.100 (v3 f810-f813): side reappear, the glide'});
  }
  // D3 g_drop: the white-violet flash 0 (she winds down from the ring's end pose), dissolves 2 (gone 2-6), rematerialises up-right of the
  // player 7, tucked in the air and already coiled for the wrap (the blade back at her left), the legs reach for the floor 9-11, lands on
  // the right foot 12 and gives in the knees 13
  F('g_drop', 14, {
    hips: [KF(1, {pos: [-.04, -.52, .14], rot: [-6, 36, 6]}), KF(2, {pos: [-.03, -.3, .04], rot: [-4, 20, 4]}), KF(7, {pos: [0, .1, 0], rot: [10, -24, -9]}), KF(9, {pos: [0, .04, 0], rot: [4, -28, -8]}),
      KF(11, {pos: [.02, -.08, .06], rot: [-4, -32, -6]}), KF(12, {pos: [.03, -.34, .1], rot: [-4, -34, -5]}), KF(13, {pos: [.03, -.5, .12], rot: [-2, -36, -6]})],
    legs: [...walk(0, 1, 14, RISE0, WRAP0, [KF(1, {pos: [-.04, -.52, .14], rot: [-6, 36, 6]})], L_RISE, R_RISE, []), KF(6, {lf: 1}, 'l'), KF(7, {lf: 1, fL: [.16, .5, .42], fR: [-.15, .84, -.32]}, 'l'), KF(9, {fL: [.17, .5, .4], fR: [-.15, .7, -.42]}),
      KF(11, {lf: .6, fL: [.24, .26, .36], fR: [-.16, .26, -.5]}, 'l'), ...walk(12, 14, 14, RISE0, WRAP0, [KF(12, {pos: [.03, -.34, .1], rot: [-4, -34, -5]}), KF(13, {pos: [.03, -.5, .12], rot: [-2, -36, -6]})], L_WRAP, R_WRAP, []), KF(12, {lf: 0}, 'l')],
    chest: [KF(1, {tor: [-14, 30, 8]}), KF(7, {tor: [8, -26, -6]}), KF(9, {tor: [2, -28, -6]}), KF(11, {tor: [-8, -26, -5]}), KF(13, {tor: [-16, -26, -5]})],
    head: [KF(7, {head: [-14, 40, 8]}), KF(11, {head: [0, 46, 8]}), KF(13, {head: [4, 48, 6]})],
    sword: [KF(1, bl(114, -13, 105, 74, -27, .78)), KF(2, bl(114, -13, 105, 74, -27, .78)), KF(6, bl(-134, 26, -115, -106, -8, 1.05)), KF(7, bl(-134, 26, -115, -106, -8, 1.05)), KF(10, bl(-131, 24, -115, -106, -4, 1.07)), KF(12, bl(-127, 20, -115, -106, 0, 1.1)), KF(13, bl(-126, 18, -115, -106, 1, 1.1))],
    arm: [KF(1, {aR: [30, 40, .95]}), KF(7, {aR: [-64, 62, .95]}), KF(9, {aR: [-58, 70, .95]}), KF(11, {aR: [-10, 76, .95]}), KF(12.5, {aR: [36, 50, .95]})],
    cloth: [KF(1, {vis: 1}), KF(2, {vis: 0}, 'l'), KF(6, {vis: 0, hairS: 0, skW: 0}), KF(7, {vis: 1, hairS: .3, skW: -.2}, 'l'), KF(10, {hairS: .8, skW: -.6}), KF(12, {hairS: .5, skW: -.4}), KF(13, {hairS: -.4, skW: .3}), KF(14, {vis: 1, hairS: 0, skW: 0})],
  }, {from: RISE0, to: WRAP0, frame: 'clip', eyes: .65, blend: 1, src: 'v2 16.067-16.733 (mg_v2_blink): flash, blink, drop', cuts: [2, 7]});
  // D4 g_run: appears 0 in full stride, a low sprint 2-10 (1.5 b a tick: a leg cycle of 6 ticks, each foot on the floor for the one tick it
  // passes under her - left 1 and 7, right 4 -, long bounds between, the free arm pumping against the legs, the blade carried still at her
  // left back = the wind-up of the wrap), then the right foot is planted out in front 10 and she brakes down into the coil, the left foot
  // gathering behind her 11.5
  {
    const leg = (x, c, a, b) => { const C = [[0, .1], [.8, .28], [.58, .8], [-.05, .6], [-.6, .56], [-.72, .24]]; return Array.from({length: b - a + 1}, (_, i) => { const [z, y] = C[(((a + i - c) % 6) + 6) % 6]; return [a + i, [x, y, z]]; }); };
    const L = leg(.13, 1, 0, 10), R = leg(-.13, 4, 0, 9);
    const hips = [KF(0, {pos: [0, -.14, 0], rot: [-22, 6, 0]}), KF(1, {pos: [0, -.24, 0], rot: [-24, 0, 0]}), KF(2.5, {pos: [0, -.14, 0], rot: [-24, -14, 2]}), KF(4, {pos: [0, -.24, 0], rot: [-25, -6, 0]}), KF(5.5, {pos: [0, -.14, 0], rot: [-25, 6, -2]}),
      KF(7, {pos: [0, -.24, 0], rot: [-25, -4, 0]}), KF(8.5, {pos: [0, -.16, 0], rot: [-20, -20, 1]}), KF(10, {pos: [.02, -.38, .06], rot: [-2, -32, -4]}), KF(11.5, {pos: [.03, -.5, .16], rot: [3, -35, -6]})];
    F('g_run', 14, {
      hips, legs: [...L.slice(0, 10).map(([t, v], i) => KF(t, {fL: v, fR: R[i][1], lf: 0}, 'l')), ...walk(10, 14, 14, WRAP0, WRAP0, hips, [.2, .95], R_WRAP, [['fL', 9.4, 11.8, ...L_WRAP, .2]])],
      chest: [KF(0, {tor: [-8, -30, 0]}), KF(2.5, {tor: [-8, -18, 0]}), KF(5.5, {tor: [-8, -38, 0]}), KF(8.5, {tor: [-10, -18, 0]}), KF(10, {tor: [-14, -24, -4]}), KF(11.5, {tor: [-12, -26, -6]})],
      head: [KF(0, {head: [28, 24, 0]}), KF(7, {head: [30, 28, 0]}), KF(9, {head: [22, 34, 2]}), KF(11, {head: [0, 46, 6]})],
      sword: [KF(0, bl(-132, 12, -115, -106, -12, 1.08)), KF(7, bl(-131, 12, -115, -106, -12, 1.08)), KF(10, bl(-128, 16, -115, -106, -3, 1.1)), KF(11.5, bl(-126, 18, -115, -106, 0, 1.1))],
      arm: [KF(0, {aR: [30, 20, .95]}), KF(2.5, {aR: [-56, 24, .95]}), KF(5.5, {aR: [64, 14, .95]}), KF(8.5, {aR: [-50, 28, .95]}), KF(11, {aR: [44, 40, .95]})],
      cloth: [KF(0, {vis: .5, hairS: -.7, skW: .8}), KF(2, {vis: 1}, 'l'), KF(9, {hairS: -.8, skW: .8}), KF(11, {hairS: .5, skW: -.4}), KF(14, {hairS: 0, skW: 0})],
    }, {from: WRAP0, frame: 'clip', eyes: [[0, .5], [8, .5], [11, .65]], blend: 1, src: 'v3 17.667 (v3r_s7..): the run-in'});
  }
  // A8.1 g_ring: the arc wraps down from her upper left into a flat ring round the player at waist / knee height (hit 3, sweeping her left ->
  // right): the weight drives over the front foot, which becomes the pivot of a low compass turn to her right that carries the sweep on 4-11
  // (deep on the right leg, the left one stretched and drawn round over the floor; a turn no faster than bent legs can follow), the blade
  // unwinding to low behind her right = the next wind-up
  {
    const spin = [[0, 0], [3, 0], [4, 38], [5, 98], [6, 160], [7, 221], [8, 276], [9, 317], [10, 343], [11, 356], [12, 360], [14, 360]];
    // the left leg on its way round: [tick, from behind her (0) over her left (90) to the front (180), the stretch, her hips' yaw]
    const round = [[4, 20, .86, 18], [5, 45, 1.04, 20], [6, 72, 1.09, 21], [7, 101, 1.09, 21], [8, 134, 1.03, 22], [9, 164, .92, 25]].map(([t, a, r, y]) =>
      [t, .105 * Math.cos(y * DEG) + r * Math.sin((a + y) * DEG), .12, -.105 * Math.sin(y * DEG) + r * Math.cos((a + y) * DEG)]);
    const hips = [KF(1, {pos: [.02, -.44, .06], rot: [0, -26, -4]}), KF(2, {pos: [0, -.47, -.1], rot: [-5, -10, -2]}), KF(3, {pos: [-.03, -.5, -.23], rot: [-9, 10, 0]}), KF(4, {pos: [-.05, -.54, -.22], rot: [-9, 18, 2]}),
      KF(5.5, {pos: [-.05, -.57, -.14], rot: [-7, 20, 3]}), KF(8, {pos: [-.04, -.55, -.04], rot: [-3, 22, 4]}), KF(10, {pos: [-.04, -.48, .12], rot: [0, 28, 5]}), KF(12, {pos: [-.04, -.43, .17], rot: [2, 31, 5]})];
    F('g_ring', 14, {
      hips, legs: walk(0, 14, 14, RING0, RISE0, hips, L_RING, R_RING, [['fR', 2.5, 6, -.1, -.14, 0], ['fL', 3, 10, ...L_RISE, .03, round], ['fR', 8.8, 12, ...R_RISE, .06]], spin),
      chest: [KF(1, {tor: [-10, -18, -3]}), KF(2, {tor: [-14, -2, 0]}), KF(3, {tor: [-17, 14, 2]}), KF(4, {tor: [-15, 24, 3]}), KF(6, {tor: [-12, 26, 4]}), KF(9, {tor: [-8, 22, 5]})],
      head: [KF(3, {head: [4, -10, 0]}), KF(5, {head: [6, 0, 0]}), KF(7, {head: [6, 14, 0]}), KF(9, {head: [-2, -10, -4]})],
      blade: [KF(1, bl(-108, 14, -112, -92, -6, 1.05)), KF(2, bl(-70, -4, -104, -58, -20, 1)), KF(3, bl(-15, -12, -92, -10, -29, 1.08)), KF(4, bl(20, -11, -92, 14, -28, .94)), KF(5, bl(38, -11, -118, 25, -26, .94)),
        KF(6, bl(54, -10, -165, 34, -25, .88)), KF(7, bl(70, -10, -212, 47, -24, .81)), KF(8, bl(84, -10, -245, 52, -23, .72)), KF(9, bl(95, -10, -254, 59, -24, .66)), KF(10, bl(103, -11, -255, 66, -25, .64)),
        KF(11, bl(108, -12, -255, 71, -26, .63)), KF(12, bl(112, -12, -255, 75, -26, .63)), KF(14, bl(114, -13, -255, 78, -26, .64))],
      arm: [KF(2, {aR: [10, 56, .95]}), KF(4, {aR: [-24, 62, .95]}), KF(8, {aR: [-14, 58, .95]}), KF(12, {aR: [44, 42, .95]})],
      cloth: [KF(2, {hairS: .3, skW: -.2}), KF(5, {hairS: -.6, skW: .6}), KF(8, {hairS: -.5, skW: .5}), KF(11, {hairS: .3, skW: -.2})],
    }, {from: RING0, to: {...RISE0, tw: -255}, frame: 'clip', spin, eyes: [[0, .6], [3, .5], [5, .15], [6, .1], [8, .35], [10, .6], [14, .6]], lag: {aR: 1}, blend: 1, src: 'v2 11.050, v3 9.583 (v2f_s1_1f): the ring cut'});
  }
  // A8.2 g_rise: coils down over the back foot 0-6 (the sword held low and wide at her right), the front foot lunges in, the rising diagonal
  // from the player's lower left (her lower right) to the upper right (her upper left) 7-10 (hit 9), the whole body driving up through it
  // into a small hop 10-12 in which the feet change over; the wrist rolls the edge over at the top: she lands 13 in the next wind-up
  // (round V: the spin 0-7 is gone - a wind-up is a pose held, not a whirl: coiled low, the blade low and wide behind her right)
  {
    const hips = [KF(3, {pos: [-.05, -.45, .2], rot: [2, 34, 6]}), KF(6.5, {pos: [-.06, -.5, .22], rot: [3, 38, 7]}), KF(8, {pos: [-.01, -.44, -.04], rot: [-6, 14, 2]}), KF(9, {pos: [.02, -.3, -.2], rot: [-6, -4, -1]}),
      KF(10, {pos: [.04, -.06, -.25], rot: [0, -16, -4]}), KF(11, {pos: [.05, .16, -.18], rot: [5, -24, -6]}), KF(12, {pos: [.05, .08, -.06], rot: [5, -29, -6]}), KF(13, {pos: [.05, -.26, .06], rot: [3, -31, -5]})];
    F('g_rise', 14, {
      hips, legs: walk(0, 14, 14, RISE0, LEAP0, hips, L_RISE, R_RISE, [['fL', 6, 8.2, .16, -.84, .1], ['fR', 9, 13, ...R_LEAP, .16, [[11, -.1, .5, .16]]], ['fL', 10, 13.2, ...L_LEAP, .14, [[11.5, .12, .26, .2]]]]),
      chest: [KF(3, {tor: [-10, 30, 8]}), KF(6.5, {tor: [-13, 36, 9]}), KF(8, {tor: [-14, 18, 3]}), KF(9, {tor: [-8, -6, -2]}), KF(10, {tor: [3, -20, -6]}), KF(12, {tor: [9, -28, -8]})],
      head: [KF(6, {head: [-8, -52, -10]}), KF(9, {head: [4, 4, 2]}), KF(11, {head: [2, 34, 6]})],
      blade: [KF(3, bl(115, -13, 105, 81, -27, .67)), KF(6, bl(116, -13, 105, 84, -28, .72)), KF(7, bl(102, -23, 98, 66, -33, .78)), KF(8, bl(64, -30, 72, 24, -38, .85)), KF(9, bl(0, 6, 57, -16, -18, .84)),
        KF(10, bl(-56, 44, 45, -58, 12, .88)), KF(11, bl(-94, 58, 8, -78, 24, 1)), KF(12, bl(-115, 55, -45, -92, 22, 1.07)), KF(13, bl(-126, 47, -100, -100, 16, 1.1)), KF(14, bl(-130, 42, -135, -104, 12, 1.1))],
      arm: [KF(3, {aR: [54, 42, .95]}), KF(6.5, {aR: [60, 44, .95]}), KF(9, {aR: [-6, 62, .95]}), KF(11, {aR: [-36, 52, .95]})],
      cloth: [KF(3, {hairS: .2}), KF(9, {hairS: -.4, skW: .3}), KF(12, {hairS: .3, skW: -.2})],
    }, {from: RISE0, to: LEAP0, frame: 'clip', eyes: .6, lag: {aR: 1}, src: 'v2 11.683, v3 10.200 (cr_a82_windup): spin, arms up, the band'});
  }
  // A8.3 g_leap: drops into a deep crouch 0-2 (the blade stays raised behind her left shoulder), leaves the floor 3 with straight legs, arches
  // back with one knee up at the top 5-7, the leaping diagonal (her upper left -> lower right) 8-10 (hit 9), its force rolls her over: one
  // forward tumble above the player about her centre 10-16 (round the blade, stretched out to her right: it stays the axis of the roll), gone 17
  {
    const hips = [KF(1, {pos: [.05, -.44, .1], rot: [-2, -30, -4]}), KF(2, {pos: [.04, -.54, .06], rot: [-8, -28, -3]}), KF(3, {pos: [.02, -.14, -.06], rot: [-5, -20, 0]}), KF(4, {pos: [0, .02, 0], rot: [-2, -16, -3]}),
      KF(6, {pos: [0, .03, 0], rot: [9, -22, -9]}), KF(7, {pos: [0, .04, 0], rot: [11, -23, -11]}), KF(8, {pos: [0, .08, 0], rot: [2, -10, -3]}), KF(9, {pos: [0, .16, .04], rot: [-9, 0, 6]})];
    const tum = [[10, -24, .3], [11, -62, .5], [12, -122, .6], [13, -188, .6], [14, -254, .6], [15, -312, .6], [16, -352, .6]];
    // the hand on a spot h of the turning body (blocks from her centre), as the swing sphere's numbers
    const held = (pt, y0, h) => {
      const c = Math.cos(pt * DEG), s = Math.sin(pt * DEG), p = flipPos(pt, .5, y0), v = [h[0] - p[0], y0 - .05 + h[1] * c - h[2] * s - p[1], h[1] * s + h[2] * c - p[2]], d = Math.hypot(...v);
      return {gF: 0, gB: Math.atan2(-v[0], -v[2]) / DEG, gE: Math.asin(v[1] / d) / DEG, gD: d / .724};
    };
    const near = (a, b) => b + ((a - b + 540) % 360 + 360) % 360 - 180;
    let gb = 38;
    F('g_leap', 18, {
      hips: [...hips, ...tum.map(([t, pt, y]) => KF(t, {rot: [pt, 0, t === 10 ? 6 : 0], pos: flipPos(pt, .5, y)})), KF(18, {rot: [-360, 0, 0], pos: flipPos(0, .5, .6)})],
      legs: [...walk(0, 3, 18, LEAP0, LEAP0, hips, L_LEAP, R_LEAP, []), KF(3, {lf: 0}), KF(4, {lf: 1, fL: [.13, .14, .04], fR: [-.14, .13, .2]}), KF(5.5, {fL: [.16, .34, -.12], fR: [-.17, .28, .32]}),
        KF(7, {fL: [.2, .72, -.36], fR: [-.2, .42, .42]}), KF(8, {fL: [.17, .54, -.16], fR: [-.16, .46, .2]}), KF(9, {fL: [.14, .36, .06], fR: [-.13, .5, -.1]}), KF(11, {fL: [.12, .72, -.3], fR: [-.12, .74, -.32]}),
        KF(14, {fL: [.12, .74, -.3], fR: [-.12, .7, -.26], lf: 1}), KF(16, {fL: [.12, .6, -.2], fR: [-.12, .5, -.04], lf: 1}), KF(18, {fL: [.12, .5, -.14], fR: [-.12, .4, .04], lf: 1})],
      chest: [KF(1, {tor: [-6, -22, -3]}), KF(2, {tor: [-12, -22, -2]}), KF(4, {tor: [0, -26, -4]}), KF(7, {tor: [12, -34, -6]}), KF(8, {tor: [2, -16, 0]}), KF(9, {tor: [-18, 8, 2]}), KF(10, {tor: [-26, 20, 4]}), KF(12, {tor: [-18, 14, 0]}), KF(18, {tor: [-14, 10, 0]})],
      head: [KF(2, {head: [6, 30, 2]}), KF(7, {head: [-12, 42, 6]}), KF(10, {head: [8, -8, 0]}), KF(12, {head: [-8, 0, 0]}), KF(18, {head: [-4, 0, 0]})],
      blade: [KF(1, bl(-130, 42, -135, -104, 26, 1.1)), KF(2, bl(-130, 42, -135, -104, 32, 1.1)), KF(3, bl(-131, 42, -135, -104, 16, 1.1)), KF(4, bl(-131, 43, -135, -104, 5, 1.1)), KF(5, bl(-132, 43, -135, -104, 4, 1.1)), KF(6, bl(-133, 44, -135, -104, 4, 1.1)),
        KF(7, bl(-134, 45, -135, -104, 5, 1.1)), KF(8, bl(-45, 35, -135, -44, 6, .86)), KF(9, bl(4, -4, -135, 0, -25, .91)),
        ...tum.map(([t, pt, y], i) => { const g = held(pt, y, [-.04, .02, [-.79, -.7, -.64, -.62, -.62, -.62, -.62][i]]); g.gB = gb = near(g.gB, gb); return KF(t, {cB: [51, 76, 86, 90, 90, 90, 90][i], cR: 0, th: [-38, -20, -8, 0, 0, 0, 0][i], ed: 1, tw: [-140, -105, -45, 21, 87, 145, 185][i], ...g}); })],
      arm: [KF(2, {aR: [10, 44, .95]}), KF(4, {aR: [20, 50, .95]}), KF(7, {aR: [60, 50, .95]}), KF(10, {aR: [-30, 50, .95]}), KF(12, {aR: [-10, 60, .95]}), KF(18, {aR: [-10, 60, .95]})],
      cloth: [KF(3, {hairS: -.4, skW: .4}), KF(7, {hairS: .3, skW: -.4}), KF(9, {hairS: -.3, skW: .3}), KF(15, {vis: 1}), KF(16, {vis: .3}, 'l'), KF(17, {vis: 0}, 'l'), KF(18, {vis: 0})],
    }, {from: LEAP0, frame: 'clip', eyes: [[0, .6], [8, .6], [10, .4], [12, 0], [18, 0]], lag: {aR: 1}, blend: 1, src: 'v2 12.450, v3 10.92 (v2f_s3_*): coil, the leaping cut, tumbling, vanishes', cuts: [17]});
  }
  // A8.4 g_sweep: from the low coil the very wide flat sweep at ground level (hit 3), her weight thrown over the front leg; it throws the blade on
  // round her left side and up over the front of her hat while she springs straight up 4 and hangs in the air, arched, one knee up, turning
  // slowly to her right 7-14 = the wind-up of the X
  {
    const hips = [KF(1, {pos: [-.03, -.54, .12], rot: [-2, 32, 6]}), KF(2, {pos: [.01, -.57, -.06], rot: [-9, 14, 2]}), KF(3, {pos: [.04, -.58, -.2], rot: [-13, -8, -4]}), KF(4, {pos: [.05, -.4, -.2], rot: [-7, -22, -7]}),
      KF(5, {pos: [.03, .08, -.08], rot: [1, -27, -14]}), KF(6, {pos: [.02, .16, -.03], rot: [6, -24, -16]}), KF(7.5, {pos: [0, .14, 0], rot: [9, -10, -8]}), KF(10, {pos: [0, 0, 0], rot: [8, 13, 9]})];
    F('g_sweep', 14, {
      hips, legs: [...walk(0, 4, 14, SWEEP0, X0, hips, L_SWEEP, R_SWEEP, []), KF(3.5, {lf: 0}), KF(5, {lf: 1, fL: [.14, .12, .1], fR: [-.16, .16, .44]}, 'l'), KF(6.5, {fL: [.16, .46, -.12], fR: [-.17, .42, .5]}), KF(9, {fL: [.16, .82, -.36], fR: [-.15, .5, .46]}), KF(14, {lf: 1})],
      chest: [KF(1, {tor: [-16, 20, 5]}), KF(2, {tor: [-20, 6, 1]}), KF(3, {tor: [-22, -10, -3]}), KF(4, {tor: [-14, -24, -6]}), KF(5, {tor: [6, -28, -6]}), KF(7, {tor: [16, -8, 0]}), KF(10, {tor: [8, 22, 6]})],
      head: [KF(2, {head: [10, -10, 0]}), KF(4, {head: [8, 30, 6]}), KF(7, {head: [-10, 16, 0]}), KF(10, {head: [-10, -32, -6]})],
      blade: [KF(1, bl(108, -12, 92, 70, -27, .7)), KF(2, bl(70, -18, 90, 23, -33, .8)), KF(3, bl(0, -19, 90, -23, -31, .98)), KF(4, bl(-70, -17, 84, -63, -24, 1.02)), KF(5, bl(-112, 12, 52, -88, -6, 1.02)),
        KF(6, bl(-112, 48, 20, -88, 20, .98)), KF(7, bl(-58, 66, -40, -56, 34, .86)), KF(8, bl(16, 62, -130, -12, 34, .76)), KF(9, bl(78, 54, -210, 34, 21, .76)), KF(10, bl(110, 43, -252, 54, 4, .8)), KF(12, bl(125, 35, -265, 63, -5, .82)), KF(14, bl(126, 34, -265, 64, -6, .82))],
      arm: [KF(2, {aR: [10, 60, .95]}), KF(4, {aR: [-40, 46, .95]}), KF(7, {aR: [-10, 60, .95]}), KF(10, {aR: [50, 50, .95]})],
      cloth: [KF(1, {hairS: 0, skW: 0}), KF(3, {hairS: -.3, skW: .3}), KF(5, {hairS: -.6, skW: .5}), KF(8, {hairS: .3, skW: -.3}), KF(12, {hairS: 0, skW: 0})],
    }, {from: SWEEP0, to: {...X0, tw: -265}, frame: 'clip', eyes: .65, lag: {aR: 1}, blend: 1, src: 'v2 13.700, v3 13.583 (v2f_s4_*): the low sweep, the spring'});
  }
  // A8.5 g_x: drops at the player's right 0-2 (the legs reach for the floor, the blade stays up behind her right shoulder), gives in the knees 3,
  // the left foot lunges in 4-6, the big crescent her upper right -> lower left (hit 6) crossing the sweep into an X; the blade runs on round
  // her left side and she stays bent over the front leg, breathing, 7-13, gone 14
  {
    const L_LAND = [.18, -.3], R_LAND = [-.28, .46], L_X = [.2, -.84];
    const hips = [KF(1, {pos: [-.02, -.12, .02], rot: [2, 28, 9]}), KF(2, {pos: [-.03, -.32, .1], rot: [-2, 30, 7]}), KF(3.3, {pos: [-.05, -.5, .16], rot: [0, 32, 7]}), KF(5, {pos: [-.01, -.44, -.04], rot: [-7, 12, 2]}), KF(6, {pos: [.03, -.48, -.2], rot: [-11, -8, -3]}),
      KF(7, {pos: [.05, -.52, -.26], rot: [-12, -20, -6]}), KF(9, {pos: [.05, -.48, -.25], rot: [-10, -25, -7]}), KF(13, {pos: [.04, -.42, -.2], rot: [-8, -23, -6]})];
    const END = stand({...ST2, pos: [.04, -.42, -.2], rot: [-8, -23, -6], tor: [-12, -26, -7], head: [0, 40, 6], ...bl(-108, -14, 110, -92, -23, 1.08), aR: [-30, 46, .95]}, L_X, R_LAND);
    F('g_x', 16, {
      hips, legs: [KF(1, {lf: .8, fL: [.16, .2, -.2], fR: [-.2, .14, .3]}, 'l'), KF(1.9, {lf: 0}, 'l'), ...walk(2, 16, 16, X0, END, hips, L_LAND, R_LAND, [['fL', 3.6, 5.8, ...L_X, .12]])],
      chest: [KF(1, {tor: [0, 30, 7]}), KF(3.3, {tor: [-10, 34, 9]}), KF(5, {tor: [-14, 16, 3]}), KF(6, {tor: [-20, -8, -3]}), KF(7, {tor: [-20, -26, -7]}), KF(9, {tor: [-16, -32, -8]})],
      head: [KF(3, {head: [-4, -50, -10]}), KF(6, {head: [8, 6, 2]}), KF(8, {head: [2, 40, 8]})],
      blade: [KF(1, bl(126, 34, 95, 64, -4, .84)), KF(2, bl(126, 34, 95, 62, 1, .88)), KF(3, bl(127, 35, 95, 63, 3, .9)), KF(4, bl(122, 38, 95, 54, 5, .96)), KF(5, bl(60, 44, 108, 24, 11, .92)), KF(6, bl(1, 7, 128, -17, -18, .92)),
        KF(7, bl(-42, -26, 130, -52, -25, 1.04)), KF(8, bl(-76, -28, 122, -70, -26, 1)), KF(9, bl(-96, -23, 115, -83, -26, 1.06)), KF(11, bl(-107, -16, 110, -91, -24, 1.08))],
      arm: [KF(3, {aR: [56, 48, .95]}), KF(6, {aR: [0, 62, .95]}), KF(8, {aR: [-36, 48, .95]})],
      cloth: [KF(1, {hairS: .4, skW: -.4}), KF(3, {hairS: -.3, skW: .2}), KF(6, {hairS: -.3, skW: .3}), KF(9, {hairS: .15, skW: 0}), KF(13, {vis: 1}), KF(14, {vis: 0}, 'l'), KF(16, {vis: 0})],
    }, {from: X0, to: END, frame: 'clip', eyes: .65, lag: {aR: 1}, blend: 1, src: 'v2 14.317, v3 14.183 (v2f_s5_*): the X', cuts: [14]});
  }
  // A8.6 g_wrap: from the coil at the player's side the flat crescent from the lower left round the legs, rising to the right (hit 3), her weight
  // thrown over the front foot; the blade wraps on round behind her right 4-6 while the left foot passes through, and she rises out of it onto
  // the back foot with the blade swung up before her right shoulder 7-10 = the wind-up of the dome
  {
    const hips = [KF(1, {pos: [.02, -.49, .02], rot: [-3, -28, -4]}), KF(2, {pos: [-.01, -.53, -.12], rot: [-8, -10, -2]}), KF(3, {pos: [-.04, -.54, -.22], rot: [-11, 10, 1]}), KF(4, {pos: [-.06, -.52, -.22], rot: [-10, 26, 5]}), KF(5.5, {pos: [-.06, -.46, -.12], rot: [-6, 36, 7]}),
      KF(8, {pos: [-.05, -.36, .1], rot: [3, 32, 6]}), KF(10, {pos: [-.04, -.33, .19], rot: [5, 27, 6]})];
    F('g_wrap', 12, {
      hips, legs: walk(0, 12, 12, WRAP0, DOME0, hips, L_WRAP, R_WRAP, [['fL', 3.4, 6.6, ...L_DOME, .14], ['fR', 6.4, 9, ...R_DOME, .08]]),
      chest: [KF(1, {tor: [-14, -20, -4]}), KF(2, {tor: [-18, -4, -1]}), KF(3, {tor: [-20, 12, 2]}), KF(4, {tor: [-18, 28, 6]}), KF(5.5, {tor: [-14, 36, 8]}), KF(8, {tor: [-3, 26, 7]}), KF(10, {tor: [3, 20, 6]})],
      head: [KF(3, {head: [8, -10, 0]}), KF(5, {head: [6, -46, -6]}), KF(8, {head: [-2, -40, -6]}), KF(10, {head: [-8, -42, -10]})],
      blade: [KF(1, bl(-105, 8, -104, -88, -10, 1.04)), KF(2, bl(-57, 13, -92, -48, -20, 1)), KF(3, bl(19, -2, -100, 9, -28, .94)), KF(4, bl(84, -11, -92, 52, -25, .89)), KF(5, bl(122, -6, -70, 74, -18, .86)), KF(6, bl(140, 8, -45, 82, -10, .84)),
        KF(7, bl(136, 28, -10, 70, -3, .82)), KF(8, bl(114, 46, 34, 65, -2, .8)), KF(9, bl(86, 54, 68, 60, -2, .79)), KF(10, bl(70, 54, 84, 56, -3, .78)), KF(12, bl(62, 50, 90, 54, -4, .78))],
      arm: [KF(2, {aR: [16, 56, .95]}), KF(4, {aR: [-36, 50, .95]}), KF(6, {aR: [-40, 44, .95]}), KF(9, {aR: [30, 56, .95]})],
      cloth: [KF(2, {hairS: .2, skW: -.2}), KF(4, {hairS: -.5, skW: .5}), KF(7, {hairS: .3, skW: -.3}), KF(10, {hairS: 0, skW: 0})],
    }, {from: WRAP0, to: DOME0, frame: 'clip', eyes: .65, lag: {aR: 1}, blend: 1, src: 'v2 ~16.91, v3 ~18.300 (v2f_s6_*): the wrap-around'});
  }
  // A8.7 g_dome: the raised blade swirls down over her right side into the flat 0-2 while she drops onto the left foot, a low compass turn to her
  // left on it with the blade out at the waist (hit 3; the right leg stretched out and drawn round over the floor), the turn eases out 6-9 and
  // she rises again with the blade swung back up before her right shoulder = the same wind-up (domes in a row are one wave)
  {
    const spin = [[0, 0], [1, -14], [2, -60], [3, -118], [4, -176], [5, -233], [6, -284], [7, -324], [8, -348], [9, -358], [10, -360], [12, -360]];
    const hips = [KF(1, {pos: [0, -.46, .06], rot: [-3, 14, 0]}), KF(2, {pos: [.04, -.55, -.02], rot: [-6, 4, -3]}), KF(3.5, {pos: [.05, -.57, -.04], rot: [-7, -6, -4]}), KF(6, {pos: [.05, -.55, -.03], rot: [-5, -4, -3]}), KF(8, {pos: [.01, -.48, .04], rot: [0, 10, 1]}), KF(10, {pos: [-.04, -.34, .19], rot: [5, 27, 6]})];
    // the right leg on its way round: [tick, from behind her (0) toward her right (90), the stretch, her hips' yaw]
    const round = [[2, 48, .92, 4], [3, 55, 1.05, -4], [4, 66, 1.09, -5], [5, 66, 1.08, -5], [6, 60, 1, -4], [7, 58, .88, 3]].map(([t, a, r, y]) =>
      [t, -.105 * Math.cos(y * DEG) - r * Math.sin((a - y) * DEG), .12, .105 * Math.sin(y * DEG) + r * Math.cos((a - y) * DEG)]);
    F('g_dome', 12, {
      hips, legs: walk(0, 12, 12, DOME0, DOME0, hips, L_DOME, R_DOME, [['fL', .2, 2.6, .1, -.1, 0], ['fR', .4, 9, ...R_DOME, .03, round], ['fL', 7.8, 10, ...L_DOME, .06]], spin),
      chest: [KF(1, {tor: [-6, 20, 4]}), KF(2, {tor: [-12, 6, 0]}), KF(3, {tor: [-14, -12, -3]}), KF(5, {tor: [-13, -20, -4]}), KF(7, {tor: [-8, -10, -2]}), KF(8.5, {tor: [-2, 6, 2]}), KF(10, {tor: [3, 21, 6]})],
      head: [KF(2, {head: [4, 4, 0]}), KF(4, {head: [6, 4, 0]}), KF(6, {head: [4, -12, 0]}), KF(8, {head: [-2, -10, -2]}), KF(10, {head: [-8, -42, -10]})],
      blade: [KF(1, bl(72, 14, 104, 44, -9, .73)), KF(2, bl(50, -4, 98, 11, -22, .76)), KF(3, bl(28, -3, 90, -14, -28, .8)), KF(4, bl(10, -4, 90, -22, -27, .84)), KF(5, bl(6, 0, 80, -25, -23, .8)), KF(6, bl(14, 12, 62, -19, -14, .74)), KF(7, bl(32, 32, 62, -11, -2, .78)),
        KF(8, bl(48, 45, 76, 12, 1, .73)), KF(9, bl(57, 50, 86, 33, 0, .74)), KF(10, bl(61, 51, 89, 47, -2, .77)), KF(12, bl(62, 50, 90, 54, -4, .78))],
      arm: [KF(1, {aR: [40, 50, .95]}), KF(3, {aR: [-10, 66, .95]}), KF(6, {aR: [-20, 60, .95]}), KF(9, {aR: [30, 52, .95]})],
      cloth: [KF(1, {hairS: 0, skW: 0}), KF(3, {hairS: .5, skW: -.5}), KF(6, {hairS: .6, skW: -.6}), KF(9, {hairS: -.3, skW: .3}), KF(11, {hairS: 0, skW: 0})],
    }, {from: DOME0, frame: 'clip', spin, eyes: [[0, .65], [1, .5], [3, .15], [5, .1], [7, .35], [9, .65], [12, .65]], lag: {aR: 1}, blend: 1, src: 'v2 ~17.36, v3 18.767 (v2f_s7_*): the spin dome'});
  }
  // A8.8 g_vert: out of the dome's end pose (the blade up at her right; the pink glow 1-4 is the module's look/blade/pink) she coils once more 1-3,
  // steps in and cuts the falling diagonal, her upper right -> lower left (hit 5), folds over the front leg 6 and springs from there: the body
  // stretched out like an arrow, the blade swung up her left side overhead 7-10 (the module lifts her), then the slow forward flip out of view
  // 11-17, gone 18
  {
    const hips = [KF(2, {pos: [-.05, -.42, .21], rot: [4, 31, 7]}), KF(3.3, {pos: [-.04, -.42, .14], rot: [0, 26, 5]}), KF(4, {pos: [-.02, -.43, .02], rot: [-6, 12, 2]}), KF(5, {pos: [.02, -.49, -.2], rot: [-12, -8, -3]}), KF(6, {pos: [.04, -.55, -.24], rot: [-14, -18, -5]}),
      KF(7, {pos: [.03, -.18, -.14], rot: [-2, -20, -8]}), KF(8, {pos: [0, .22, -.02], rot: [7, -26, -13]}), KF(9, {pos: [0, .3, 0], rot: [8, -24, -12]}), KF(10, {pos: [0, .36, 0], rot: [0, -12, -5]}), KF(12, {pos: [0, .56, 0], rot: [-50, 0, 0]}), KF(14, {pos: [0, .85, 0], rot: [-120, 0, 0]}), KF(17, {pos: [0, 1.1, 0], rot: [-215, 0, 0]})];
    // the flip 11-17: the blade goes out to her left and stays the axis of the roll; the hand on one spot h of the turning body (blocks from the
    // pelvis, x left, y up, z back) as the swing sphere's numbers
    const flip = [[11, -18], [12, -50], [13, -86], [14, -120], [15, -152], [16, -184], [17, -215]];
    const held = (pt, h) => { const c = Math.cos(pt * DEG), s = Math.sin(pt * DEG), v = [h[0], h[1] * c - h[2] * s - .55, h[1] * s + h[2] * c], d = Math.hypot(...v); return {gF: 0, gB: Math.atan2(-v[0], -v[2]) / DEG, gE: Math.asin(v[1] / d) / DEG, gD: d / .724}; };
    F('g_vert', 20, {
      hips, legs: [...walk(0, 6, 20, DOME0, DOME0, hips, L_DOME, R_DOME, [['fL', 3, 5, .2, -.84, .08]]), KF(6.4, {lf: 0}), KF(7.4, {lf: .8, fL: [.15, .1, -.02], fR: [-.15, .3, .3]}, 'l'), KF(8, {lf: 1, fL: [.14, .1, .12], fR: [-.14, .56, -.08]}, 'l'), KF(9, {fL: [.13, .12, .26], fR: [-.14, .82, -.34]}), KF(10, {fL: [.12, .2, .3], fR: [-.13, .8, -.36]}),
        KF(12.5, {lf: 1, fL: [.12, .6, -.24], fR: [-.12, .62, -.12]}), KF(17, {lf: 1, fL: [.12, .56, -.16], fR: [-.12, .5, -.02]}), KF(20, {lf: 1})],
      chest: [KF(2, {tor: [2, 27, 7]}), KF(3.3, {tor: [2, 27, 7]}), KF(4, {tor: [-6, 20, 4]}), KF(5, {tor: [-20, -6, -3]}), KF(6, {tor: [-22, -24, -7]}), KF(7, {tor: [-6, -24, -5]}), KF(8, {tor: [10, -20, -5]}), KF(10, {tor: [8, -6, -2]}), KF(12, {tor: [-16, 0, 0]}), KF(17, {tor: [-14, 0, 0]})],
      head: [KF(3, {head: [-8, -48, -11]}), KF(5, {head: [6, 4, 2]}), KF(6, {head: [6, 34, 6]}), KF(8, {head: [-10, 40, 8]}), KF(10, {head: [-14, 12, 2]}), KF(13, {head: [-24, 0, 0]})],
      blade: [KF(1, bl(63, 50, 90, 55, -4, .78)), KF(2, bl(65, 50, 92, 57, -3, .79)), KF(3, bl(68, 51, 96, 57, -2, .8)), KF(4, bl(96, 46, 108, 33, 1, .88)), KF(5, bl(4, 10, 122, -9, -16, .92)), KF(6, bl(-63, -24, 124, -62, -30, 1.08)), KF(7, bl(-98, -14, 88, -82, -16, 1.02)),
        KF(8, bl(-104, 26, 40, -88, 12, .88)), KF(9, bl(-88, 58, 6, -87, 29, .88)), KF(10, bl(-84, 60, -10, -86, 38, 1)),
        ...flip.map(([t, pt], i) => KF(t, {cB: -90, cR: 0, th: [56, 34, 16, 6, 0, 0, 0][i], ed: 1, tw: pt - 14, ...held(pt, [.88, .6, -.2])}))],
      arm: [KF(3, {aR: [52, 48, .95]}), KF(5, {aR: [-6, 62, .95]}), KF(6.5, {aR: [-40, 50, .95]}), KF(8, {aR: [-34, 26, .97]}), KF(10, {aR: [-24, 24, .97]}), KF(14, {aR: [30, 40, .95]})],
      cloth: [KF(3, {hairS: 0, skW: 0}), KF(5, {hairS: -.3, skW: .3}), KF(7, {hairS: .2, skW: -.2}), KF(9, {hairS: -.8, skW: .6}), KF(13, {hairS: -.5, skW: .5}), KF(16, {vis: 1}), KF(17, {vis: .4}, 'l'), KF(18, {vis: 0}, 'l'), KF(20, {vis: 0})],
    }, {from: DOME0, frame: 'clip', eyes: [[0, .65], [7, .6], [10, .2], [12, 0], [20, 0]], lag: {aR: 1}, src: 'v2 ~18.11, v3 ~19.500 (mg_pink_glint): the pink glow, the rising vertical cut, rising out of view', cuts: [18]});
  }
  // A8.9 g_dive (contract len 22, slam 3, crouch 4, lunge 11, hit 18): the end of the sequence, in her normal colours. She falls head first out of the
  // sky, both hands on the sword, its point ahead of her, and drives it into the ground 3 (the module lets her down); her legs swing down behind it 4-5
  // and she is low on the floor 6, small under her hat - the brim hides the face -, the right foot in front, the sword drawn back past her left hip;
  // she sinks a little deeper 6-11, the brim comes up 12-13, then the left foot goes past the right one and the blade comes round from behind her
  // left side to the front 14-18: it meets the guard at 18 (the very pose the scene `repel` begins with: tools/scarlet_cine.mjs R0) and presses on
  {
    const at = (x, y, z, lf = 0) => [x, y, z].map(v => +(v / (lf > .75 ? 1 : S_LEG_SRC)).toFixed(4));       // the pelvis from its place at rest, in blocks
    // the sword by its place: the hand G (left, up, back; blocks from her feet), the way the blade points, the way its edge looks; pos: the pelvis (blocks)
    const held = (G, d, edge, pos, x = {}) => ({...bladeChannels(G, bladeQ(unit(d), edge), [pos[0], HIP_Y + pos[1], pos[2]], [0, 0, 0, 1]), gN: 1, ...x});
    const unit = v => v.map(x => x / Math.hypot(...v));
    // tick: [the pelvis (blocks), lf, its turn], [hand, blade, edge]
    const way = [[0, [0, 2.3, .05], 1, [-152, 0, 0], [0, 1.62, -.06], [0, -1, -.06], [0, 0, -1]], [2, [0, 2.1, .05], 1, [-164, 0, 0], [0, 1.42, -.06], [0, -1, -.05], [0, 0, -1]],
      [3, [0, 1.62, .06], 1, [-168, 0, 0], [0, .92, -.17], [0, -1, -.05], [0, 0, -1]], [4, [0, 1.12, .16], 1, [-112, -8, 0], [.22, 1.26, -.16], [.4, -.9, .12], [0, 0, -1]],
      [5, [0, .3, .2], 1, [-52, -14, 0], [.56, 1.02, .06], [.78, -.36, .5], [0, -1, 0]], [6, [0, -.24, .12], 0, [-22, -18, 0], [.62, .74, .24], [.72, .24, .66], [0, -1, 0]],
      [7.5, [0, -.345, .1], 0, [-18, -20, 0], [.58, .64, .3], [.62, .5, .6], [0, -1, 0]], [10, [0, -.335, .11], 0, [-18, -22, 0], [.57, .63, .33], [.58, .55, .6], [0, -1, 0]],
      [12, [0, -.37, .15], 0, [-17, -26, 0], [.55, .6, .4], [.52, .6, .62], [0, -1, 0]], [13, [0, -.35, .1], 0, [-22, -22, 0], [.58, .63, .36], [.6, .54, .6], [0, -1, 0]],
      [14, [0, -.29, 0], 0, [-28, -12, 0], [.66, .74, .22], [.8, .34, .5], [0, -1, -.3]], [15, [0, -.24, -.1], 0, [-30, 4, 0], [.76, .88, -.06], [.96, .1, .2], [0, -.5, -1]],
      [16, [0, -.21, -.13], 0, [-26, 20, 0], [.66, 1, -.34], [.8, .14, -.58], [-.6, -.3, -1]], [17, [0, -.2, -.08], 0, [-18, 33, 0], [.36, 1.07, -.48], [.3, .34, -.9], [-1, -.4, 0]],
      [18, [0, -.2, .02], 0, [-12, 40, 0], [.1, 1.09, -.45], [-.1, .46, -.85], [0, -1, 0]], [20, [0, -.21, .02], 0, [-12, 41, 0], [.1, 1.09, -.45], [-.1, .46, -.85], [0, -1, 0]]];
    const hips = way.map(([t, p, lf, r]) => KF(t, {pos: at(...p, lf), rot: r}));
    const L0 = [.34, .5], R0 = [-.26, -.44], L1 = [.24, -.42], R1 = [-.25, .44];                            // the feet: the crouch, the lunge
    const low = {...ST2, pos: at(0, -.24, .12), rot: [-22, -18, 0]}, last = way[way.length - 1];
    const end = {...ST2, ...held(last[4], last[5], last[6], last[1]), ...hips[hips.length - 1][1], lf: 0, tor: [-14, 12, 0], head: [6, -36, 0], fL: [L1[0], .1, L1[1]], fR: [R1[0], .1, R1[1]]};
    F('g_dive', 22, {
      hips,
      legs: [KF(0, {lf: 1, fL: [.12, .16, .2], fR: [-.13, .46, .06]}), KF(3, {lf: 1, fL: [.12, .14, .08], fR: [-.13, .4, .22]}), KF(4, {lf: 1, fL: [.18, .3, .16], fR: [-.18, .5, -.1]}, 'l'), KF(5, {lf: 1, fL: [.24, .4, .3], fR: [-.22, .44, -.3]}, 'l'),
        ...walk(6, 22, 22, low, end, hips, L0, R0, [['fL', 13.4, 17.4, ...L1, .13], ['fR', 14, 18, ...R1, 0]]), KF(6, {lf: 0}, 'l')],
      chest: [KF(0, {tor: [-6, 0, 0]}), KF(3, {tor: [-10, 0, 0]}), KF(4, {tor: [-24, -4, 0]}), KF(6, {tor: [-34, -14, 0]}), KF(8, {tor: [-38, -18, 0]}), KF(12, {tor: [-37, -22, 0]}), KF(14, {tor: [-24, -14, 0]}), KF(16, {tor: [-14, 4, 0]}), KF(18, {tor: [-14, 12, 0]})],
      head: [KF(0, {head: [10, 0, 0]}), KF(3, {head: [16, 0, 0]}), KF(5, {head: [-8, 4, 0]}), KF(7, {head: [-2, 16, 0]}), KF(11, {head: [0, 20, 0]}), KF(13, {head: [22, 26, 0]}), KF(15, {head: [26, 6, 0]}), KF(18, {head: [6, -36, 0]})],
      blade: way.map(([t, p,, , G, d, e]) => KF(t, {...held(G, d, e, p), rh: 0})),
      free: [KF(0, {rh: 1}), KF(3, {rh: 1}), KF(4, {rh: 0}), KF(5, {aR: [70, 40, .95]}), KF(7, {aR: [58, 16, .95]}), KF(12, {aR: [54, 12, .95]}), KF(14, {aR: [40, 30, .95]}), KF(16, {aR: [-20, 52, .95]}), KF(18, {aR: [-10, 46, .9]})],
      cloth: [KF(0, {vis: 1, hairS: .8, skW: -.8}), KF(3, {hairS: .8, skW: -.8}), KF(5, {hairS: -.6, skW: .5}), KF(8, {hairS: .2, skW: -.1}), KF(11, {hairS: 0, skW: 0}), KF(15, {hairS: .8, skW: -.7}), KF(18, {hairS: -.3, skW: .3}), KF(21, {hairS: 0, skW: 0})],
    }, {from: {...ST, ...AIR}, to: end, frame: 'clip', eyes: 0, blend: 1, src: 'v2 213.95-215.55: out of the sky head first, the blow into the ground, low under the hat, the lunge'});
  }
  // g_deflect: halts 1 b above the player 0 (recoiling upright), falls into the blade lock 2-10 (both hands, the blade crossed
  // vertically against the player's position, leaning in) = the pose `repel` (S2b) starts from
  C('g_deflect', [K(0, {...ST, ...AIR, lf: .8, rot: [-60, 0, 0], ...B(0, 0, 60, -1, {gF: 0, gB: 0, gE: 10, gD: .5}), rh: 1, hairS: -.3}), K(2, {rot: [-10, 0, 0], tor: [10, 0, 0], ...B(0, 0, 110, -1, {gF: 0, gB: 0, gE: 30, gD: .5}), hairS: 0, pL: [.75, -.65, .1], pR: [.75, -.65, .1]}, 'o'),
    K(6, {...ST, ...CROUCH, rot: [0, 0, 0], lf: 0, pos: [0, -.3, 0], ...B(0, 0, 100, -1, {gF: 0, gB: 0, gE: 4, gD: .55}), rh: 1}, 'i'),
    K(10, {...LOCK}), K(12, {...LOCK, pos: [0, -.12, -.04]})], {src: 'v2 19.10-19.28 (the parried dive), v2f_c1 (the lock)'});
}

// ---- the down window (core-driven; PLAN §3.5): lying on her back, the hat beside her; the kip-up (the natural end) -------------
// FELL: the way she lies after the fall (DOWN's place and hat): the arms flung wide on the floor, the sword arm straight out with the
// blade flat beside her, the right knee drawn up, the head rolled aside, the eyes shut
const FELL = {...DOWN, pos: [0, -1.04, .1], tor: [-14, -5, 2], head: [-10, 20, 4], fL: [.17, .17, -.04], fR: [-.16, .5, -.04], kL: [.35, 0, -1], kR: [-.3, 0, -1],
  gB: -110, gE: -24, gD: 1.6, cB: -38, cR: 0, th: -2.6, ed: -1, tw: 90, aR: [-22, 74, .97], face: 'closed'};
{
  // down: heavy breaths 0-19; she opens her eyes 21, strains her head and shoulders off the floor 27-31 and falls back 35. The core
  // leaves the loop at phase 28 (100 t from the break to the end of the kip-up): the kip-up starts out of that effort
  F('down', 40, {
    chest: [KF(6, {tor: [-19, -5, 2]}), KF(13, {tor: [-13, -4, 1]}), KF(19, {tor: [-17, -3, 0]}), KF(27, {tor: [-29, -8, 2]}), KF(30, {tor: [-27, -8, 2]}), KF(35, {tor: [-12, -5, 2]}, 'i'), KF(37, {tor: [-15, -5, 2]})],
    hips: [KF(17, {rot: [88, 0, 0]}), KF(25, {rot: [78, 0, 0]}), KF(31, {rot: [78, 0, 0]}), KF(35, {rot: [88, 0, 0]})],
    head: [KF(7, {head: [-7, 14, 3]}), KF(16, {head: [-12, -12, -3]}), KF(27, {head: [-18, 2, -1]}), KF(31, {head: [-12, 6, 1]}), KF(35, {head: [-2, 14, 3]}), KF(37, {head: [-13, 18, 4]})],
    legs: [KF(12, {kR: [-.5, 0, -1], fL: [.18, .19, -.05]}), KF(25, {kR: [-.08, 0, -1], fL: [.17, .24, -.06], fR: [-.16, .55, -.05]}), KF(35, {kR: [-.4, 0, -1], fL: [.17, .16, -.04], fR: [-.16, .5, -.04]})],
    arms: [KF(8, {aR: [-19, 73, .97]}), KF(16, {aR: [-21.5, 70, .97]}), KF(20.5, {aR: [-20, 63, .985]}), KF(27, {aR: [-34, 52, .92]}), KF(31, {aR: [-30, 56, .93]}), KF(36, {aR: [-20, 76, .97]}), KF(14, {cB: -35}), KF(28, {cB: -41, th: -3})],
    look: [KF(21, {face: 'calm'}), KF(33, {face: 'closed'})],
  }, {from: FELL, src: 'v2 24.95 -> v3 4.10 (v2f_d_*, cr_v2_down): lying on her back, the hat beside her'});
  // kipup: the knees drawn to the chest 3, a roll back onto the shoulders 4, the legs whipped up and forward 5 (she leaves the floor),
  // arched in the air 6, the left foot reaching for the floor 7 (up 8), crouched 8-10 with the right hand on the hat's brim
  // (retarget patch KNEEL-K), the rise 11-15 with the hat swung up before her and the left foot stepping back under her, the hat on
  // 16-17, a dip of the chin 18, the hand off the brim 18-20 (still on its way down at 20: the next clip's blend carries it); the
  // blade sweeps round from behind her into the guard 12-20
  F('kipup', 20, {
    hips: [KF(3, {pos: [0, -1, .14], rot: [104, 0, 0]}), KF(4, {pos: [0, -1, .24], rot: [108, 0, 0]}), KF(5, {pos: [0, -.36, .2], rot: [66, 0, 0]}), KF(6, {pos: [0, -.1, .1], rot: [44, 0, 0]}), KF(7, {pos: [0, -.1, .06], rot: [53, 0, 0]}),
      KF(8, {pos: [0, -.44, 0], rot: [-20, 0, 0]}), KF(10, {pos: [0, -.44, -.02], rot: [-24, 0, 0]}), KF(12, {pos: [0, -.34, -.03], rot: [-18, 2, 0]}), KF(14, {pos: [0, -.14, 0], rot: [-5, 0, 0]}), KF(16, {pos: [0, -.04, .03], rot: [3, -4, 0]}),
      KF(17, {pos: [0, -.05, .02], rot: [2, -3, 0]}), KF(18.4, {pos: [0, -.1, 0], rot: [-2, 0, 0]})],
    legs: [KF(3, {fL: [.1, 1.21, -.65], fR: [-.11, 1.1, -.46], lf: 1}), KF(4, {fL: [.1, 1.57, -1], fR: [-.11, 1.43, -.83], lf: 1}), KF(5, {fL: [.1, 1, -1.13], fR: [-.11, 1.29, -1], lf: 1}), KF(6, {fL: [.11, .39, -.6], fR: [-.13, .71, -.31], lf: 1}),
      KF(7, {fL: [.12, .7, -.75], fR: [-.13, .93, -.48], lf: .5}), KF(8, {fL: [.15, .1, -.54], fR: [-.17, .33, .33], lf: 0}), KF(12, {fL: [.15, .1, -.54]}), KF(13.5, {fL: [.14, .22, -.34]}), KF(15, {fL: ST.fL}), KF(12.5, {fR: [-.17, .33, .33]}), KF(14, {fR: [-.16, .3, .3]}), KF(16, {fR: [-.15, .2, .18]}), KF(17.5, {fR: ST.fR})],
    knees: [KF(5, {kL: [.3, 0, -1], kR: [-.3, 0, -1]}), KF(9, {kL: ST.kL, kR: ST.kR})],
    chest: [KF(3, {tor: [-26, -3, 0]}), KF(4, {tor: [-10, 0, 0]}), KF(5, {tor: [30, 0, 0]}), KF(6, {tor: [12, -4, 0]}), KF(7, {tor: [-1, -6, 0]}), KF(8, {tor: [-48, -10, 0]}), KF(10, {tor: [-54, -10, 0]}), KF(12, {tor: [-36, -18, 0]}), KF(14, {tor: [-8, -8, 2]}), KF(15.5, {tor: [5, 2, 3]}), KF(16.6, {tor: [3, 4, 2]}), KF(18.3, {tor: [-9, 8, 0]})],
    head: [KF(3, {head: [-26, 4, 0]}), KF(4, {head: [-20, 2, 0]}), KF(5, {head: [4, 0, 0]}), KF(6, {head: [2, 0, 0]}), KF(7, {head: [0, 0, 0]}), KF(8, {head: [30, 8, 0]}), KF(10, {head: [38, 10, 0]}), KF(12, {head: [24, 14, 0]}), KF(14, {head: [4, 8, 0]}), KF(16, {head: [-2, 0, -2]}), KF(18.3, {head: [-13, -6, 2]})],
    blade: [KF(3, {gB: -112, gE: -34.5, gD: 1.6, cB: -42, th: 0, tw: 76}), KF(4, {gB: -110, gE: -38, gD: 1.6, cB: -50, th: 4, tw: 60}), KF(5, {gB: -108, gE: -34, gD: 1.6, cB: -60, th: 8, tw: 36}), KF(6, {gB: -104, gE: -24, gD: 1.4, cB: -74, th: 10, tw: 14}), KF(7, {gB: -104, gE: 10, gD: .9, cB: -87, th: 2, tw: 4}), KF(8, {gB: -96, gE: -26, gD: .9, cB: -100, th: -6, tw: 0}),
      KF(10, {gB: -92, gE: -28, gD: .8, cB: -108, th: -12}), KF(12, {gB: -88, gE: -28, gD: .92, cB: -98, th: -4}), KF(14, {gB: -72, gE: -30, gD: .84, cB: -66, th: 8}), KF(16, {gB: -52, gE: -36, gD: .72, cB: -14, th: -8}), KF(18, {gB: -36, gE: -46, gD: .62, cB: 26, th: -33, tw: 0})],
    arm: [KF(3, {aR: [-8, 80, .97]}), KF(5, {aR: [4, 84, .97]}), KF(6, {aR: [22, 84, .97]}), KF(7, {aR: [52, 62, .97]}), KF(8, {aR: [62, 44, .97]}), KF(10, {aR: [56, 40, .97]}), KF(12, {aR: [82, 44, .96]}), KF(14, {aR: [130, 40, .94]}), KF(15.5, {aR: [150, 34, .92]}), KF(17, {aR: [132, 34, .92]}), KF(18.5, {aR: [100, 34, .92]}), KF(20, {aR: [58, 27, .94]}),
      KF(6, {plwR: 0}), KF(7, {plwR: .3}), KF(8, {plR: [-.32, .06, -.5], plwR: .96}), KF(10, {plR: [-.3, .1, -.5], plwR: .96}), KF(12, {plwR: 0}), KF(13, {bwR: 0}), KF(16, {bwR: 1, bzR: 30}), KF(17, {bwR: 1}), KF(18.5, {bwR: .5}), KF(20, {bwR: 0})],
    hat: [KF(10, {hat: 'hand', hhB: 90, hhE: 0, hhN: [0, 90]}), KF(12, {hhB: 72, hhE: -16, hhN: [70, 66]}), KF(14, {hhB: 34, hhE: -20, hhN: [50, 74]}), KF(16, {hhB: 20, hhE: -16, hhN: [0, 84]}), KF(17, {hat: 'worn'})],
    look: [KF(8, {hR: 'grip'}), KF(17, {hR: 'brim'}), KF(20, {hR: 'open'})],
    cloth: [KF(4, {scHip: [-70, 0], hairF: .2}), KF(6, {scHip: [-50, 0], hairF: .6, skG: .3}), KF(8, {scHip: [0, 0], hairF: .2, skG: 0, skIB: 0}), KF(12, {hairF: 0})],
  }, {from: {...FELL, rot: [78, 0, 0], tor: [-28, -8, 2], head: [-17, 3, -1], fL: [.17, .23, -.06], fR: [-.16, .54, -.05], aR: [-33, 53, .92], face: 'calm'}, to: ST, eyes: [[0, 0], [8, 0], [13, .6], [20, .6]],
    src: 'v3 4.10 (v3r_a_kipup, cr_v3_kipup): the kip-up; the hat picked up and put on (v3 4.7-6.5)'});
}

// ---- the rebuilt fight kit (lane H1c, 11-11; tools/dev/plan/combat/hr_design.md §2.2-§2.3, §8.2): the 12 new fight clips.
// Names, lengths and event ticks are the contract's (api.CLIPS); the reference is the user's video (video_notes.md §2.2:
// P-d, P-i, P-j, U, P-h, P-blue, P-k, P-m, P-n, P-q), its wind-ups stretched to the telegraph rule. The poses are drawn for the
// raised F5 camera (she is seen from the front, a little above): big silhouettes, one idea per beat. Left-handed as ever; a
// parry cue (the pink glint at blade_mid, hit - 7) falls on a coiled pose with the blade clear of her body.
// Bz: B after a flat sweep (SW leaves tw +-90 on the blade)
const Bz = (cB, cR, th, ed, x = {}) => B(cB, cR, th, ed, {tw: 0, ...x});
// SWr: SW sweeping toward her right, its roll written with ed -1 (the same blade: 90 (1 - ed) + tw = -90 = 270), so the keys to and
// from the stance and the B cuts (ed -1) roll the blade the short way
const SWr = (b, d, hb, he, hd, x = {}) => ({...SW(b, d, 1, hb, he, hd), ed: -1, tw: 90, ...x});
const mix = (a, b, u) => +(a + (b - a) * u).toFixed(2);
// one turn of the body keyed every tick: yaw y0 -> y1 at a steady rate over t0 .. t0 + n while the flat blade opens from bearing
// b0 to b1 (relative to her; its edge leading toward her left: dir -1, her right: +1); x(u) adds channels
const spin = (t0, n, y0, y1, b0, b1, dir, he, hd, x = () => ({})) => Array.from({length: n + 1}, (_, i) => {
  const u = i / n, b = mix(b0, b1, u);
  return K(t0 + i, {rot: [0, mix(y0, y1, u), 0], ...SW(b, 4, dir, +(b * .8).toFixed(1), he, hd), ...x(u)}, 'l');
});
// a cut keyed every tick: the blade in the plane (cB, cR) from th0 to th1 over t0 .. t0 + n (linear), the hit at t0 + n / 2
const cut = (t0, n, cB, cR, th0, th1, ed, gl, x = () => ({})) => Array.from({length: n + 1}, (_, i) => {
  const u = i / n;
  return K(t0 + i, {...Bz(cB, cR, mix(th0, th1, u), ed, {gL: mix(gl[0], gl[1], Math.sin(Math.PI * u))}), ...x(u)}, 'l');
});
{
  // grog_in (the balance break): the guard smashed open 0-2 (both arms flung wide, the head and chest thrown back), the right foot
  // caught behind her 3, the knees buckle 3-5, she folds and falls backward over her heels, the hat leaving her head 6 (up, over
  // and down beside her right leg 10: DOWN's spot); the hips hit the floor 8, the back 10 with the legs kicked up, a small
  // bounce of the head, the arms and the legs 11 (the hips stay down: no airborne span), settling 12 into `down`. blend 2: the snap
  // out of whatever she was doing is the hit
  // (the builder hangs this path between the hat worn at 5 and the leg spot: only its bulge off the straight line counts; the first
  // points stand high so that its first pass finds the hat clear of her body and pushes it nowhere)
  const HATP = [[0, 2.6, 1.3], [-.4, 2.68, .79], [-.88, 2.22, .3], [-1.18, 1.35, -.13], [-1.05, .02, -.5]];
  F('grog_in', 12, {
    hips: [KF(2, {pos: [0, -.04, .12], rot: [9, -4, 3]}), KF(3, {pos: [0, -.1, .17], rot: [14, -4, 3]}), KF(4, {pos: [0, -.26, .22], rot: [23, -3, 2]}), KF(5, {pos: [0, -.45, .25], rot: [34, -2, 1]}),
      KF(6, {pos: [0, -.67, .25], rot: [46, 0, 0]}), KF(7, {pos: [0, -.86, .23], rot: [59, 0, 0]}), KF(8, {pos: [0, -.93, .2], rot: [71, 0, 0]}), KF(9, {pos: [0, -1.04, .115], rot: [83, 0, 0]}), KF(10, {pos: [0, -1.04, .1], rot: [90, 0, 0]}),
      KF(11, {pos: [0, -1.03, .1], rot: [90, 0, 0]}), KF(12, {pos: FELL.pos, rot: FELL.rot})],
    legs: [KF(2, {fL: [.11, .1, -.24], fR: [-.14, .22, .2]}), KF(3, {fL: [.11, .1, -.29], fR: [-.14, .1, .34]}), KF(4, {fL: [.11, .1, -.34], fR: [-.15, .1, .26]}), KF(5, {fL: [.12, .1, -.38], fR: [-.16, .16, .07]}),
      KF(6, {fL: [.13, .1, -.47], fR: [-.16, .25, -.17]}), KF(7, {fL: [.13, .1, -.66], fR: [-.16, .35, -.41]}), KF(8, {fL: [.13, .1, -.91], fR: [-.16, .5, -.63], lf: 0}), KF(9, {fL: [.14, .37, -.33], fR: [-.16, .6, -.46], lf: 1}),
      KF(10, {fL: [.14, .57, -.79], fR: [-.16, .66, -.66]}), KF(11, {fL: [.14, .66, -.88], fR: [-.16, .71, -.72]}), KF(12, {fL: [.16, .41, -.57], fR: [-.16, .59, -.47], lf: 1})],
    chest: [KF(2, {tor: [20, -12, 6]}), KF(3, {tor: [23, -9, 5]}), KF(5, {tor: [6, -4, 2]}), KF(7, {tor: [-12, 0, 0]}), KF(8, {tor: [-16, 0, 0]}), KF(9, {tor: [-16, -2, 1]}), KF(10, {tor: [-9, -5, 2]}), KF(11, {tor: [-20, -5, 2]}), KF(12, {tor: [-11, -5, 2]})],
    head: [KF(2, {head: [16, 8, 4]}), KF(3, {head: [24, 7, 4]}), KF(5, {head: [8, 5, 2]}), KF(7, {head: [-14, 6, 0]}), KF(9, {head: [-14, 8, 0]}), KF(10, {head: [-3, 10, 2]}), KF(11, {head: [-14, 13, 3]}), KF(12, {head: [-6, 17, 4]})],
    blade: [KF(1, {gB: -60, gE: 4, gD: .68, cB: -40, th: 24}), KF(2, {gB: -78, gE: 26, gD: .72, cB: -80, th: 64}), KF(3, {gB: -80, gE: 32, gD: .72, cB: -84, th: 76}), KF(5, {gB: -80, gE: 38, gD: .7, cB: -78, th: 82, tw: 0}), KF(7, {gB: -84, gE: 30, gD: .72, cB: -66, th: 72, tw: 10}),
      KF(8, {gB: -90, gE: 16, gD: .84, cB: -58, th: 56, tw: 30}), KF(9, {gB: -101, gE: -10, gD: 1.12, cB: -48, th: 32, tw: 60}), KF(10, {gB: -110, gE: -30, gD: 1.6, cB: -38, th: -3, tw: 90}), KF(11, {gE: -20, th: 9}), KF(12, {th: -1, gB: -110, gE: -24, gD: 1.6, cB: -38, tw: 90})],
    arm: [KF(2, {aR: [18, 96, .97]}), KF(4, {aR: [46, 100, .95]}), KF(6, {aR: [84, 74, .95]}), KF(8, {aR: [94, 52, .95]}), KF(9, {aR: [50, 64, .97]}), KF(10, {aR: [-20, 78, .97]}), KF(11, {aR: [4, 76, .95]}), KF(12, {aR: [-16, 76, .97]})],
    hat: [KF(5, {hwP: HATP[0], hwE: [50, 0, 0]}), KF(6, {hwP: HATP[0], hwE: [50, 0, 0]}), KF(7, {hwP: HATP[1], hwE: [44, 10, 10]}), KF(8, {hwP: HATP[2], hwE: [32, 20, 16]}), KF(9, {hwP: HATP[3], hwE: [14, 27, 8]}), KF(10, {hwP: HATP[4], hwE: [0, 30, 0]}), KF(12, {hwP: HATP[4], hwE: [0, 30, 0]})],
    look: [KF(6, {hat: 'world', hR: 'open'}), KF(10, {face: 'closed'})],
    cloth: [KF(2, {hairS: .3, skW: 0}), KF(8, {scHip: [-70, 0], hairS: 0}), KF(3, {scHip: [-8, 0]})],
  }, {from: ST, to: {...FELL, tor: [-11, -5, 2], head: [-6, 17, 4], fL: [.16, .41, -.57], fR: [-.16, .59, -.47], th: -1, aR: [-16, 76, .97]},
    blend: 2, src: 'no footage (video_notes §1.7: the video never reaches a balance break); the fall = repel 68-75 (v2f_c_throw) from her feet'});
}
{
  // kd_fly (the thrown knockdown): the root is moved by core/kd/path (PERM, thousandths of the way behind her at the end of tick 1, 2 ..), the height is in here
  const DEG_ = Math.PI / 180, HIP = .765625, r3 = v => +v.toFixed(3);
  // the hip line's height (b) in the air: off the floor at 1, highest at 5, the back on the floor at 11 (0.063 b / t2)
  const air = t => .72 + .2585 * (t - 1) - .03155 * (t - 1) ** 2;
  // a leg by the angle at the hip (deg in front of the straight body) and how far it is stretched (1 = straight); source units
  const leg = (x, a, c) => [x, r3(1.28 - 1.18 * c * Math.cos(a * DEG_)), r3(-1.18 * c * Math.sin(a * DEG_))];
  // the sword hand by its place from the hip line [left, up, back] (b), the blade by its bearing and its angle over the horizontal
  const arm = ([x, y, z], cB, th, tw) => { const Y = y - .55, h = Math.hypot(x, z);
    return {gB: r3(Math.atan2(-x, -z) / DEG_), gE: r3(Math.atan2(Y, h) / DEG_), gD: r3(Math.hypot(h, Y) / .724), cB, th, tw}; };
  const P = (t, z, x = 0) => ({pos: [x, r3(air(t) - HIP), z]});
  const LYING = {...FELL, rot: [84.8, 0, 0], tor: [-18.2, -3.2, .1], head: [-14.7, -8.8, -2.7], fL: [.174, .216, -.055], fR: [-.16, .535, -.047], kR: [-.22, 0, -1],
    cB: -37.4, th: -2.9, aR: [-20.1, 63.8, .984]};      // (= `down` at its tick 20, where the core goes on)
  // the hat over the ground: it leaves her head at 6 with her speed, the air brakes it to a glide at once, it rises a little, falls swinging and lies beside her right leg at
  // 23, as she comes to rest (rig frame [left, up, back]: the root's way is taken off). Only the bulge over the straight line A -> B counts (scarlet_retarget.mjs, K_ARC)
  const PERM = [0, 66, 132, 198, 264, 330, 396, 462, 528, 594, 660, 697, 733, 770, 806, 843, 876, 905, 930, 952, 969, 983, 992, 998, 1000], WAY = 6;
  const HA = [-.358, 2.008, 1.185], HB = [-1, .02, -.4], K = 2.00 / 2.42, NL = 17;            // (HA: the worn hat at 5 as solved; NL: the ticks it flies)
  const VY = [.17, .12, .07, .02, -.03, -.08, -.12, -.155, -.18, -.195, -.205, -.21, -.215, -.215, -.215, -.21, -.2], VS = VY.reduce((a, b) => a + b, 0);
  const HATY = t => { const n = Math.min(NL, t - 6); return HA[1] + VY.slice(0, n).reduce((a, b) => a + b, 0) + (HB[1] - HA[1] - VS) * (n / NL) ** 2; };
  const HATW = t => {
    const n = Math.min(NL, t - 6), root = WAY * PERM[t - 1] / 1000, h0 = WAY * PERM[5] / 1000 + HA[2], T = 2.5, e = 1 - Math.exp(-NL / T), g = (WAY + HB[2] - h0 - .396 * T * e) / (NL - T * e);
    const u = n / NL, x = HA[0] + (HB[0] - HA[0]) * u * u * (3 - 2 * u) + .13 * Math.sin(n * .66) * u * (1 - u) * 4;
    return [x, HATY(t), h0 + g * n + (.396 - g) * T * (1 - Math.exp(-n / T)) - root];
  };
  const SA = [0, 2.4, .4], SB = DOWN.hwP;
  const HATS = t => { const u = (t - 6) / 19, W = HATW(t); return W.map((w, i) => r3(SA[i] + (SB[i] - SA[i]) * u + (w - (HA[i] + (HB[i] - HA[i]) * u)) / K)); };
  // (its rim stays off the floor: 0.66 b to the edge)
  const HATR = t => { const n = t - 6, k = Math.max(0, Math.min(1, (HATY(t) - .05) / .45)); return [r3((-30 * Math.exp(-n / 3) + 13 * Math.sin(n * .62)) * k), 0, r3(12 * Math.sin(n * .62 + 1.9) * k)]; };
  F('kd_fly', 26, {
    hips: [KF(1, {pos: [0, -.07, .19], rot: [7, -5, 2]}), KF(2, {pos: [0, r3((air(2) - HIP) / .963), .23], rot: [20, -9, 4]}),
      KF(3, {...P(3, .24), rot: [35, -11, 6]}), KF(4, {...P(4, .23), rot: [49, -12, 7]}), KF(5, {...P(5, .21), rot: [61, -13, 8]}), KF(6, {...P(6, .19), rot: [71, -13, 9]}),
      KF(7, {...P(7, .17), rot: [79, -13, 10]}), KF(8, {...P(8, .14), rot: [86, -13, 11]}), KF(9, {...P(9, .12), rot: [93, -13, 12]}), KF(10, {...P(10, .1), rot: [99, -13, 12]}),
      KF(11, {pos: [0, -1.04, .1], rot: [103, -13, 11]}), KF(12, {pos: [0, -.49, .1], rot: [100, -13, 7]}), KF(13, {pos: [0, -.45, .1], rot: [95, -12, 3]}), KF(14, {pos: [0, -.49, .1], rot: [90, -11, -1]}),
      KF(15, {pos: [0, -1.04, .1], rot: [86.5, -10, -3]}), KF(17, {rot: [87.5, -7.4, -1.5]}), KF(19.5, {rot: [86.5, -4, 1]}), KF(22, {rot: [85.6, -1.6, .3]}), KF(25, {pos: LYING.pos, rot: LYING.rot})],
    legs: [KF(1, {fL: [.13, .1, -.24], fR: [-.14, .1, -.02], lf: 0}), KF(2, {fL: leg(.12, 27, .97), fR: leg(-.14, 17, .94), lf: .8}), KF(3, {fL: leg(.12, 34, .97), fR: leg(-.14, 22, .92), lf: 1}),
      KF(4, {fL: leg(.12, 32, .975), fR: leg(-.14, 19, .91)}), KF(5, {fL: leg(.12, 26, .98), fR: leg(-.15, 13, .9)}), KF(6, {fL: leg(.13, 20, .98), fR: leg(-.15, 7, .89)}), KF(7, {fL: leg(.13, 16, .98), fR: leg(-.15, 4, .88)}),
      KF(8, {fL: leg(.14, 15, .98), fR: leg(-.16, 5, .87)}), KF(9, {fL: leg(.14, 19, .975), fR: leg(-.16, 9, .86)}), KF(10, {fL: leg(.15, 29, .97), fR: leg(-.16, 18, .86)}), KF(11, {fL: leg(.15, 45, .955), fR: leg(-.16, 33, .86)}),
      KF(12, {fL: leg(.16, 60, .94), fR: leg(-.17, 48, .86)}), KF(13, {fL: leg(.16, 64, .93), fR: leg(-.17, 54, .85)}), KF(14, {fL: leg(.17, 52, .94), fR: leg(-.17, 51, .82)}), KF(15, {fL: leg(.17, 34, .95), fR: leg(-.17, 45, .77)}),
      KF(16, {fL: leg(.17, 16, .97), fR: leg(-.17, 37, .72)}), KF(17, {fL: leg(.17, 4, .97), fR: leg(-.17, 30, .68)}), KF(18, {fL: leg(.17, 8, .955), fR: leg(-.17, 26, .66)}), KF(19, {fL: leg(.17, 5.5, .94), fR: leg(-.167, 21, .65)}),
      KF(21, {fL: leg(.173, 3.5, .915), fR: leg(-.163, 13, .64)}), KF(25, {fL: LYING.fL, fR: LYING.fR, kL: LYING.kL, kR: LYING.kR})],
    chest: [KF(1, {tor: [-26, -4, 1]}), KF(2, {tor: [-36, -2, 2]}), KF(3, {tor: [-31, 0, 3]}), KF(4, {tor: [-21, 0, 3]}), KF(5, {tor: [-12, 0, 3]}), KF(6, {tor: [-6, 1, 3]}), KF(7.5, {tor: [-3, 1, 2]}), KF(9, {tor: [-9, 2, 2]}), KF(10, {tor: [-16, 2, 1]}), KF(11, {tor: [-21, 1, 0]}),
      KF(12, {tor: [-18, 0, 0]}), KF(13.5, {tor: [-10, -2, 0]}), KF(15, {tor: [-13, -4, 1]}), KF(16, {tor: [-19, -5, 1]}), KF(18, {tor: [-15, -5, 2]}), KF(21, {tor: [-18.5, -4, 1]}), KF(25, {tor: LYING.tor})],
    head: [KF(1, {head: [-18, 2, 0]}), KF(2, {head: [-31, 4, 0]}), KF(3, {head: [-24, 5, -1]}), KF(4, {head: [-8, 6, -2]}), KF(5, {head: [6, 6, -3]}), KF(6.5, {head: [15, 6, -3]}), KF(8, {head: [6, 5, -1]}), KF(9, {head: [-9, 5, 0]}), KF(10.5, {head: [-29, 4, 2]}), KF(11.5, {head: [-28, 3, 2]}),
      KF(13, {head: [-6, 0, 0]}), KF(15, {head: [-8, -4, -1]}), KF(16, {head: [-21, -8, -2]}), KF(17.5, {head: [-13, -13, -4]}), KF(20.5, {head: [-16, -11, -3]}), KF(25, {head: LYING.head})],
    blade: [KF(1, {gB: -30, gE: -32, gD: .72, cB: 26, th: -26, tw: 0}), KF(2, arm([.42, .48, -.62], 4, -4, 8)), KF(3, arm([.44, .66, -.56], -8, 6, 16)), KF(4, arm([.47, .8, -.34], -16, 15, 26)), KF(5, arm([.5, .87, -.12], -22, 24, 38)),
      KF(6, arm([.53, .9, .12], -28, 33, 50)), KF(7, arm([.56, .84, .34], -33, 41, 61)), KF(8, arm([.61, .72, .5], -38, 46, 71)), KF(9, arm([.68, .56, .6], -43, 44, 79)), KF(10, arm([.76, .38, .63], -48, 36, 85)),
      KF(11, arm([.84, .22, .62], -53, 24, 88)), KF(12, arm([.89, .08, .6], -57, 10, 90)), KF(13, arm([.9, .04, .59], -59, 1, 90)), KF(14, arm([.91, .06, .57], -58, 2, 90)), KF(15, arm([.93, .06, .54], -56, -1, 90)),
      KF(17, arm([.95, .06, .49], -51, -1.5, 90)), KF(19, arm([.97, .07, .44], -46, -2, 90)), KF(21, arm([.985, .07, .4], -42, -2.5, 90)), KF(25, {gB: LYING.gB, gE: LYING.gE, gD: LYING.gD, cB: LYING.cB, th: LYING.th, tw: 90})],
    arm: [KF(1, {aR: [50, 18, .93]}), KF(2, {aR: [82, 22, .95]}), KF(3.5, {aR: [89, 28, .96]}), KF(5.5, {aR: [86, 38, .96]}), KF(7.5, {aR: [86, 50, .96]}), KF(9, {aR: [78, 62, .96]}), KF(10, {aR: [62, 71, .96]}), KF(11, {aR: [36, 79, .96]}), KF(12, {aR: [6, 83, .96]}),
      KF(13, {aR: [-4, 85, .96]}), KF(14, {aR: [4, 86, .95]}), KF(15, {aR: [-14, 86, .97]}), KF(17, {aR: [-17, 81, .97]}), KF(20, {aR: [-19, 72, .98]}), KF(25, {aR: LYING.aR})],
    hat: [KF(5, {hwP: SA, hwE: HATR(6)}), ...Array.from({length: 20}, (_, i) => KF(6 + i, {hwP: i === 0 ? SA : i === 19 ? DOWN.hwP : HATS(6 + i), hwE: i === 19 ? DOWN.hwE : HATR(6 + i)}, 'l')), KF(26, {hwP: DOWN.hwP, hwE: DOWN.hwE})],
    look: [KF(6, {hat: 'world', hR: 'open'}), KF(11, {face: 'closed'})],
    cloth: [KF(2, {hairS: .3}), KF(3, {scHip: [-14, 0]}), KF(8, {scHip: [-56, 0]}), KF(11, {scHip: [-70, 0], hairS: 0}), KF(12, {hairF: 1, skG: .5, skIB: .08})],
  }, {from: ST, to: LYING, blend: 2, src: 'no footage; the thrown body of repel 98-101 / 129-137, low and flat'});
}
{
  // d4 (P-d, v 112.40-114.8), 12-22f: four cuts in one phrase. The coil 1-8: the blade flat out to her right, the right foot steps
  // back, she sinks (cue 7). The ring 8-17 (h1 14): she pivots on the left foot, the hips lead, the right foot sweeps round, the head
  // finds the player first. The rising cut 18-36 (h2 34): the blade falls to her low right (cue 27), the left foot steps in, the legs
  // lift the blade. The chop 37-46 (h3 44): both hands over her left shoulder (cue 37), the left foot lunges. The forehand 47-58 (h4
  // 54): the left foot steps back as the blade runs on to her left (cue 47), the right foot comes through, the hips take the blade
  // round. The feet step home by 63, the blade by 65
  const D4 = {...ST, rot: [0, -360, 0], cB: ST.cB - 360, gB: ST.gB - 360};     // (the end: the stance, one turn round)
  const HL = [.1412, -.0779], HR = [-.1477, .0649];                          // the stance's feet (blocks)
  // her feet by their spots on the floor (blocks from her axis: x to her left, z backward, h the height of the sole). The rig measures a
  // sole from the point under the pelvis and from the hips' own side, so a planted foot keeps its spot only when every tick is written
  // against the pelvis of that tick. hips: the layer with pos and rot; L, R: [tick, x, z, h, ease]
  const spots = (len, from, to, hips, L, R) => {
    const H = tracksOf({keys: mergeLayers([[KF(0, from), KF(len, to)], hips])}, {pos: from.pos, rot: from.rot});
    const P = [L, R].map(list => tracksOf({keys: list.map(([t, x, z, h = 0, e]) => KF(t, {p: [x, h, z]}, e))}, {p: [0, 0, 0]}).p);
    return Array.from({length: len + 1}, (_, t) => {
      const pos = trackAt(H.pos, t), y = trackAt(H.rot, t)[1] * DEG, out = {};
      [['fL', 1], ['fR', -1]].forEach(([ch, s], i) => {
        const [x, h, z] = trackAt(P[i], t), side = s * (.125 / S_LEG_SRC - .105);
        out[ch] = [x / S_LEG_SRC - pos[0] - side * Math.cos(y), .1 + Math.max(0, h) / S_LEG_SRC, z / S_LEG_SRC - pos[2] + side * Math.sin(y)].map(v => +v.toFixed(4));
      });
      return KF(t, out, 'l');
    });
  };
  // a foot's way from a spot: [leaves, lands, x, z, lift, h at the new spot]; up at once and down late, so a foot that travels does not
  // skim the floor. The same spot with another h: the heel comes up over the toe
  const walk = (t, spot, ...steps) => {
    const out = [[t, ...spot]]; let a = [...spot, 0].slice(0, 3);
    for (const [t0, t1, x, z, lift, h = 0] of steps) {
      const b = [x, z, h], m = u => { const k = u * u * (3 - 2 * u); return a.map((v, i) => v + (b[i] - v) * k + (i === 2 ? lift * Math.sin(Math.PI * u) ** .6 : 0)); };
      if (out.at(-1)[0] < t0) out.push([t0, ...a]);
      out.push(...[.2, .5, .8].map(u => [t0 + (t1 - t0) * u, ...m(u)]), [t1, ...b]); a = b;
    }
    return out;
  };
  const at = ([x, z], r, b) => [x - r * Math.sin(b * DEG), z - r * Math.cos(b * DEG)];     // r b from a spot at bearing b
  const row = (t0, list, f) => list.map((v, i) => KF(t0 + i, f(v, t0 + i)));
  const PV = [.085, -.085];                                                 // the spot the turn pivots on
  const hips = [KF(2, {pos: [-.06, -.15, .07], rot: [2, 9, 2]}), KF(4, {pos: [-.11, -.26, .14], rot: [3, 20, 5]}), KF(7, {pos: [-.13, -.32, .17], rot: [3, 27, 7]}),
    ...row(8, [18, -4, -42, -88, -136, -184, -232, -279, -321, -350, -365, -371], (y, t) => ({rot: [t < 10 ? 0 : 3, y, t < 9 ? 3 : 0]})),
    KF(9, {pos: [-.01, -.34, .03]}), KF(11, {pos: [.09, -.34, -.09]}), KF(14, {pos: [.11, -.35, -.11]}), KF(17, {pos: [.02, -.32, .02]}), KF(21, {pos: [-.03, -.2, .09], rot: [0, -367, 0]}),
    KF(26, {pos: [-.08, -.3, .15], rot: [0, -350, 4]}), KF(30.5, {pos: [-.1, -.37, .18], rot: [0, -346, 6]}), KF(32, {pos: [-.06, -.35, .08], rot: [-3, -352, 2]}),
    KF(34, {pos: [.02, -.2, -.09], rot: [0, -365, -3]}), KF(36, {pos: [.02, -.1, -.08], rot: [4, -367, 0]}), KF(38.5, {pos: [-.03, -.09, .02], rot: [5, -363, 3]}), KF(41, {pos: [-.06, -.14, .07], rot: [6, -361, 4]}),
    KF(43, {pos: [.01, -.27, -.14], rot: [-6, -360, 0]}), KF(44, {pos: [.02, -.36, -.22], rot: [-10, -361, 0]}), KF(45.5, {pos: [.03, -.38, -.23], rot: [-9, -366, 0]}),
    KF(48, {pos: [.05, -.24, -.02], rot: [-1, -378, -3]}), KF(50.5, {pos: [.07, -.28, .08], rot: [1, -385, -5]}), KF(52.5, {pos: [.02, -.34, -.08], rot: [-4, -371, -1]}),
    KF(54, {pos: [-.04, -.36, -.19], rot: [-8, -350, 3]}), KF(56.5, {pos: [-.06, -.32, -.19], rot: [-5, -334, 6]}), KF(62, {pos: [-.01, -.12, -.03], rot: [-1, -353, 1]}), KF(66, {pos: ST.pos, rot: D4.rot})];
  const L = [...walk(0, HL, [2, 6, ...PV, .02], [18.5, 22.5, .125, -.03, .1], [30.5, 33.2, .16, -.36, .17], [36.6, 40, .14, -.16, .14], [41, 43.5, .19, -.54, .17],
    [45.4, 48.4, .22, .35, .24], [51.6, 54.4, .22, .35, 0, .07], [55.6, 59, ...HL, .22]), [80, ...HL]];
  const R = [...walk(0, HR, [.6, 4.8, -.37, .35, .24]), [8.2, -.37, .35],
    ...[[9, 126, .57, .22], [10, 96, .51, .26], [11, 50, .47, .24], [12, 0, .45, .24], [13, -52, .45, .24], [14, -103, .46, .24], [15, -150, .49, .26], [16, -192, .52, .25]].map(([t, b, r, h]) => [t, ...at(PV, r, b), h]),
    ...walk(17, at(PV, .54, -218), [33.5, 35.5, -.22, .36, 0, .05], [41.6, 43.8, -.25, .42, 0, .09], [45.6, 47.3, -.25, .42, 0, .03], [48.4, 52, -.19, -.4, .24], [59, 62.4, ...HR, .2]), [80, ...HR]];
  F('d4', 80, {
    legs: spots(80, ST, D4, hips, L, R),
    hips,
    chest: [KF(3, {tor: [-5, 30, 2]}), KF(5, {tor: [-6, 42, 4]}), KF(8, {tor: [-7, 48, 6]}), ...row(9, [48, 44, 38, 28, 14, 0, -13, -22, -26], y => ({tor: [-7, y, 0]})), KF(20, {tor: [-8, -14, 0]}),
      KF(26, {tor: [-10, 25, 4]}), KF(31, {tor: [-13, 34, 6]}), KF(33, {tor: [-7, 14, 0]}), KF(34, {tor: [-1, 2, -3]}), KF(36, {tor: [6, -11, 2]}), KF(38, {tor: [6, -15, 7]}), KF(41, {tor: [7, -20, 10]}),
      KF(43, {tor: [-6, 0, 0]}), KF(44, {tor: [-15, -2, 0]}), KF(45.5, {tor: [-17, -8, 0]}), KF(48, {tor: [-9, -32, -3]}), KF(51, {tor: [-9, -42, -6]}), KF(53, {tor: [-10, -16, 0]}), KF(54, {tor: [-11, 6, 3]}),
      KF(56, {tor: [-9, 32, 6]}), KF(58, {tor: [-7, 38, 6]}), KF(64, {tor: ST.tor})],
    head: [KF(4, {head: [16, -50, -4]}), KF(9, {head: [16, -56, -4]}), KF(10, {head: [-2, 0, 0]}), KF(11, {head: [0, 23, 0]}), KF(12, {head: [0, 18, 0]}), KF(13, {head: [0, -4, 0]}), KF(14, {head: [0, -26, 0]}),
      KF(15, {head: [-2, -29, 0]}), KF(16, {head: [-2, -8, 0]}), KF(17, {head: [4, 12, 0]}), KF(19, {head: [12, 24, 0]}), KF(27, {head: [24, -26, -3]}), KF(31, {head: [28, -34, -4]}), KF(35, {head: [10, 10, 6]}), KF(38, {head: [-2, 20, 8]}), KF(42, {head: [-2, 26, 9]}),
      KF(44, {head: [44, 0, 0]}), KF(49, {head: [20, 44, 3]}), KF(54, {head: [30, 0, 0]}), KF(57, {head: [18, -44, -4]}), KF(64, {head: ST.head})],
    blade: [KF(1, {...SWf(62, 28, 18, -36, .55), tw: 160}), KF(2, {...SWf(90, 6, 52, -22, .5), tw: 125}), KF(3, {...SWf(107, -4, 80, -13, .5), tw: 102}), KF(4, SWf(112, -6, 90, -11, .53)), KF(5.5, SWf(114, -6, 92, -11, .6)), KF(7, SWf(115, -6, 94, -11, .66)),
      ...row(8, [[106, -5, 86, .66], [82, -3, 63, .66], [36, 0, 20, .67], [-26, 2, -40, .69], [-100, 4, -112, .76], [-182, 4, -190, .86], [-263, 4, -269, .92], [-333, 5, -336, .92], [-380, 7, -382, .88], [-404, 10, -407, .82], [-412, 14, -415, .77]],
        ([b, d, hb, r], t) => SWf(b, d, hb, t < 12 ? -10 : t < 17 ? -9 : -14, r)),
      KF(20, {cB: -397, cR: 0, th: -24, ed: 1, tw: 70, gF: .2, gB: -406, gE: -24, gD: .72, gL: .62}), KF(23, {cB: -342, cR: 0, th: -30, ed: 1, tw: 24, gF: .7, gB: -366, gE: -34, gD: .76, gL: .73}),
      KF(26.5, {...Bz(-300, 0, -26, 1, {gL: .75}), gB: -340, gE: -34, gD: .76}), KF(30.5, {...Bz(-294, 0, -27, 1, {gL: .76}), gB: -336}),
      KF(31, Bz(-296, 0, -26, 1, {gL: .76})), KF(32, Bz(-312, 0, -19, 1, {gL: .76})), KF(33, Bz(-340, 0, 6, 1, {gL: .75})), KF(34, Bz(-360, 0, 44, 1, {gL: .75})), KF(35, {...Bz(-360, 9, 77, .85), gF: 0, gB: -414, gE: 35.5, gD: .85}),
      KF(36, {...Bz(-360, 22, 89, .4), gF: 0, gB: -409.5, gE: 34.5, gD: .78}), KF(37, {...Bz(-360, 31, 92, -.3), gF: 0, gB: -407, gE: 34, gD: .74}), KF(38, {...Bz(-360, 35, 93, -.85), gF: 0, gB: -404, gE: 34, gD: .725}),
      KF(39, {...Bz(-360, 37, 95, -1), gF: 0, gB: -404, gE: 35, gD: .71}), KF(41, {...Bz(-360, 41, 100, -1), gF: 0, gB: -405, gE: 37.5, gD: .67}),
      KF(42, {...Bz(-360, 34, 88, -1), gF: 0, gB: -391, gE: 32, gD: .82}), KF(43, {...Bz(-360, 13, 60, -1), gF: 0, gB: -372, gE: 14, gD: .875}), KF(44, {...Bz(-360, 0, 2, -1), gF: 0, gB: -370, gE: -2, gD: .94}),
      KF(45, {...Bz(-366, 0, -21, -1), tw: 14, gF: 0, gB: -376, gE: -23, gD: .925}), KF(46, {...SWr(-414, 19, -404, -32, .9), tw: 58, gF: 0}), KF(47, SWr(-460, 12, -432, -28, .9)), KF(48, SWr(-481, 8, -446, -25, .9)), KF(49, SWr(-486, 6, -451, -24, .9)), KF(51, SWr(-488, 5, -454, -23, .9)),
      KF(52, SWr(-466, 5, -438, -23, .9)), KF(53, SWr(-418, 5, -402, -23, .875)), KF(54, SWr(-356, 5, -357, -23, .88)), KF(55, SWr(-298, 4, -325, -21, .85)), KF(56, SWr(-260, 3, -304, -19, .78)), KF(57, SWr(-242, 4, -298, -18, .755)),
      KF(58, SWr(-237, 8, -298, -20, .73)), KF(60, {...SWr(-252, 22, -317, -30, .665), tw: 60}), KF(62.5, {...SWr(-296, 36, -362, -45, .63), tw: 18}), KF(65, {cB: D4.cB, cR: 0, th: -40, ed: -1, tw: 0, gB: D4.gB, gE: -50, gD: .6, gF: 0})],
    grip: [KF(34.2, {rh: 0}), KF(38.6, {rh: 1}), KF(44.3, {rh: 1}), KF(46.5, {rh: 0})],
    arm: [KF(4, {aR: [-10, 40, .96]}), KF(8, {aR: [-16, 46, .96]}), KF(11, {aR: [6, 66, .97]}), KF(15, {aR: [16, 72, .97]}), KF(19, {aR: [22, 58, .96]}), KF(25, {aR: [18, 36, .95]}), KF(31, {aR: [34, 42, .95]}), KF(33.5, {aR: [16, 40, .96]}),
      KF(35, {aR: [54, -8, .97]}), KF(36.2, {aR: [54, -56, .98]}), KF(37.5, {aR: [48, -90, .98]}), KF(41, {aR: [44, -96, .98]}), KF(43, {aR: [29, -95, .96]}), KF(44, {aR: [24, -72, .96]}), KF(45.5, {aR: [30, -18, .96]}), KF(48, {aR: [44, 60, .96]}), KF(51, {aR: [36, 80, .97]}), KF(54, {aR: [-4, 56, .96]}), KF(57, {aR: [-30, 46, .96]}), KF(64, {aR: ST.aR})],
    cloth: [KF(8, {skF: 1}), KF(12, {skF: 2}), KF(16, {skF: 2}), KF(21, {skF: .9}), KF(25, {skF: 1})],
  }, {to: D4, frame: 'clip', eyes: [[0, .4], [4, .75], [9, .75], [10.5, 0], [15, 0], [17, .7], [80, .5]], lag: {aR: 1},
    src: 'v 112.40-114.80 (P-d; vid d4): the chest glint, the flat ring, the rising fan, the vertical, the small slash; video gaps 20 / 8 / 8 -> 20 / 10 / 10'});
}
{
  // tri (P-i, v 146.9-149.4), 12-22f: the lunge and three crescents in one phrase. The chamber 1-11 (cue, lock 7): the blade level at
  // her left hip, she sinks onto the left leg behind her. The thrust 12-14 (h0 14; the module glides her <= 6 b): the left foot passes
  // into a full lunge, the reach stands two ticks. She draws the rear foot up 17-24 while the blade climbs to her upper right, steps
  // back and sinks again (cue 31). The crescents: 1 from her right into a left lunge 36-41 (h1 38); 2 from her left after a passing
  // step, the right foot in front 46-51 (h2 48; cue 41); 3 from her right with both hands and the biggest lunge 58-63 (h3 60; cue 53).
  // The feet step home by 68, the blade by 70
  const HL = [.1412, -.0779], HR = [-.1477, .0649];                          // the stance's feet (blocks)
  // her feet by their spots on the floor (d4's helper)
  const spots = (len, from, to, hips, L, R) => {
    const H = tracksOf({keys: mergeLayers([[KF(0, from), KF(len, to)], hips])}, {pos: from.pos, rot: from.rot});
    const P = [L, R].map(list => tracksOf({keys: list.map(([t, x, z, h = 0, e]) => KF(t, {p: [x, h, z]}, e))}, {p: [0, 0, 0]}).p);
    return Array.from({length: len + 1}, (_, t) => {
      const pos = trackAt(H.pos, t), y = trackAt(H.rot, t)[1] * DEG, out = {};
      [['fL', 1], ['fR', -1]].forEach(([ch, s], i) => {
        const [x, h, z] = trackAt(P[i], t), side = s * (.125 / S_LEG_SRC - .105);
        out[ch] = [x / S_LEG_SRC - pos[0] - side * Math.cos(y), .1 + Math.max(0, h) / S_LEG_SRC, z / S_LEG_SRC - pos[2] + side * Math.sin(y)].map(v => +v.toFixed(4));
      });
      return KF(t, out, 'l');
    });
  };
  // a foot's way from a spot: [leaves, lands, x, z, lift, h at the new spot] (d4's helper)
  const walk = (t, spot, ...steps) => {
    const out = [[t, ...spot]]; let a = [...spot, 0].slice(0, 3);
    for (const [t0, t1, x, z, lift, h = 0] of steps) {
      const b = [x, z, h], m = u => { const k = u * u * (3 - 2 * u); return a.map((v, i) => v + (b[i] - v) * k + (i === 2 ? lift * Math.sin(Math.PI * u) ** .6 : 0)); };
      if (out.at(-1)[0] < t0) out.push([t0, ...a]);
      out.push(...[.2, .5, .8].map(u => [t0 + (t1 - t0) * u, ...m(u)]), [t1, ...b]); a = b;
    }
    return out;
  };
  // the blade at bearing b, e deg up, its edge turned w from straight down (+ toward her right); the hand at bearing hb, hy b over
  // the hip line, hr b out from her axis
  const V = (b, e, w, hb, hy, hr) => ({cB: b, cR: 0, th: e, ed: -1, tw: w, gF: 0, gB: hb, gE: +(Math.atan2(hy - .55, hr) / DEG).toFixed(2), gD: +(Math.hypot(hy - .55, hr) / .7241).toFixed(3)});
  const hips = [KF(2, {pos: [.02, -.18, .1], rot: [1, -10, 0]}), KF(4, {pos: [.05, -.33, .19], rot: [2, -20, -2]}), KF(7, {pos: [.06, -.39, .21], rot: [2, -25, -3]}), KF(10.5, {pos: [.07, -.44, .22], rot: [2, -28, -4]}),
    KF(12, {pos: [.05, -.36, .05], rot: [-4, -9, -1]}), KF(13, {pos: [.02, -.36, -.15], rot: [-9, 12, 0]}), KF(14, {pos: [0, -.36, -.235], rot: [-10, 21, 0]}), KF(15.3, {pos: [0, -.38, -.24], rot: [-10, 23, 0]}),
    KF(17.5, {pos: [0, -.33, -.22], rot: [-8, 20, 0]}), KF(20.5, {pos: [-.01, -.19, -.15], rot: [-3, 13, 0]}), KF(22.5, {pos: [-.05, -.14, .02], rot: [0, 11, -1]}), KF(25.5, {pos: [-.03, -.13, -.01], rot: [0, 15, 0]}),
    KF(28.5, {pos: [-.05, -.2, .06], rot: [1, 23, -1]}), KF(31, {pos: [-.09, -.26, .14], rot: [2, 27, -2]}), KF(34, {pos: [-.11, -.31, .19], rot: [2, 30, -3]}), KF(35, {pos: [-.1, -.31, .16], rot: [1, 28, -3]}),
    KF(36, {pos: [-.06, -.3, .05], rot: [-2, 18, -2]}), KF(37, {pos: [-.01, -.3, -.1], rot: [-6, 3, 0]}), KF(38, {pos: [.03, -.34, -.19], rot: [-8, -11, 1]}),
    KF(39.5, {pos: [.05, -.36, -.2], rot: [-7, -21, 2]}), KF(42, {pos: [.08, -.22, -.02], rot: [-1, -26, 0]}), KF(44.4, {pos: [.1, -.28, .1], rot: [1, -30, 2]}), KF(45.2, {pos: [.09, -.28, .08], rot: [0, -27, 2]}), KF(46, {pos: [.06, -.29, .02], rot: [-2, -18, 1]}),
    KF(47, {pos: [.01, -.29, -.1], rot: [-6, -3, 0]}), KF(48, {pos: [-.03, -.34, -.19], rot: [-8, 11, -1]}), KF(49.5, {pos: [-.05, -.36, -.2], rot: [-7, 21, -2]}), KF(52, {pos: [-.06, -.2, -.05], rot: [-1, 24, -1]}),
    KF(54, {pos: [-.08, -.2, .08], rot: [1, 26, -2]}), KF(56.6, {pos: [-.1, -.31, .18], rot: [2, 28, -3]}), KF(57.4, {pos: [-.09, -.32, .15], rot: [1, 25, -3]}), KF(58, {pos: [-.06, -.32, .07], rot: [-2, 17, -2]}), KF(59, {pos: [0, -.33, -.1], rot: [-8, 1, 0]}),
    KF(60, {pos: [.03, -.37, -.21], rot: [-11, -12, 1]}), KF(61.5, {pos: [.05, -.4, -.23], rot: [-11, -22, 2]}), KF(64, {pos: [.05, -.32, -.16], rot: [-6, -22, 1]}), KF(68.5, {pos: [.01, -.08, -.02], rot: [-1, -4, 0]}), KF(71, {pos: ST.pos, rot: ST.rot})];
  const L = [...walk(0, HL, [.2, 3.2, .21, .36, .2], [11.3, 13.8, .16, -.57, .26], [20.5, 23.7, .17, -.32, .15], [35.2, 37.6, .2, -.56, .15], [39.6, 42.6, .21, .37, .27],
    [46.4, 48.4, .21, .37, 0, .075], [49.3, 51.4, .21, .37, 0, .02], [52, 55, .17, -.18, .22], [57.2, 59.4, .2, -.6, .17], [64.8, 68, ...HL, .2]), [84, ...HL]];
  const R = [...walk(0, HR, [3.2, 5.6, -.18, -.38, .2], [11.8, 14, -.2, .52, .05, .11], [16.5, 20.4, -.2, .13, .2], [25.6, 29, -.26, .43, .24], [36.4, 38, -.25, .44, 0, .085],
    [39, 40.4, -.25, .43, 0, .02], [42.6, 46.2, -.18, -.42, .23], [49, 52, -.23, .44, .27], [58.2, 60.2, -.24, .46, 0, .1], [61.8, 64.8, ...HR, .2]), [84, ...HR]];
  F('tri', 84, {
    legs: spots(84, ST, ST, hips, L, R),
    hips,
    chest: [KF(3, {tor: [-6, -26, 0]}), KF(5, {tor: [-6, -36, -2]}), KF(11, {tor: [-7, -45, -4]}), KF(12, {tor: [-8, -30, 0]}), KF(13, {tor: [-7, 2, 0]}), KF(14, {tor: [-6, 25, 0]}), KF(15.5, {tor: [-6, 31, 0]}), KF(18, {tor: [-6, 27, 0]}),
      KF(21, {tor: [0, 20, 0]}), KF(24, {tor: [2, 26, -3]}), KF(28, {tor: [2, 36, -7]}), KF(31, {tor: [2, 41, -9]}), KF(35, {tor: [2, 46, -10]}), KF(36, {tor: [-1, 40, -7]}), KF(37, {tor: [-7, 18, -1]}), KF(38, {tor: [-13, -7, 3]}), KF(39.5, {tor: [-14, -27, 5]}),
      KF(42, {tor: [-4, -36, 6]}), KF(45, {tor: [0, -41, 8]}), KF(46, {tor: [-2, -36, 5]}), KF(47, {tor: [-8, -15, 0]}), KF(48, {tor: [-13, 7, -3]}), KF(49.5, {tor: [-14, 27, -5]}), KF(52, {tor: [-5, 28, -5]}),
      KF(54.5, {tor: [0, 22, -7]}), KF(57, {tor: [2, 25, -9]}), KF(58, {tor: [0, 21, -6]}), KF(59, {tor: [-8, 8, 0]}), KF(60, {tor: [-17, -6, 3]}), KF(61.5, {tor: [-18, -28, 6]}), KF(64, {tor: [-13, -30, 4]}), KF(70, {tor: ST.tor})],
    head: [KF(4, {head: [18, 40, 0]}), KF(11, {head: [22, 50, 0]}), KF(14, {head: [22, -30, 0]}), KF(18, {head: [18, -32, 0]}), KF(23, {head: [8, -30, -2]}), KF(29, {head: [2, -46, -8]}), KF(35, {head: [2, -53, -9]}), KF(38, {head: [26, 6, 0]}), KF(41, {head: [18, 40, 3]}),
      KF(45, {head: [2, 48, 8]}), KF(48, {head: [26, -6, 0]}), KF(51, {head: [18, -36, -3]}), KF(56, {head: [2, -36, -8]}), KF(60, {head: [32, 4, 0]}), KF(63, {head: [24, 34, 3]}), KF(70, {head: ST.head})],
    blade: [KF(1, V(22, -22, 0, -50, .26, .45)), KF(2, V(6, -8, 0, -66, .25, .47)), KF(3, V(-4, 3, 0, -76, .25, .49)), KF(4, V(-9, 9, 0, -82, .26, .5)), KF(7, V(-11, 11, 0, -86, .27, .48)), KF(11, V(-12, 12, 0, -91, .27, .51)),
      KF(12, V(-9, 7, 0, -62, .4, .59)), KF(13, V(-3, 2, 0, -30, .55, .76)), KF(14, V(0, 0, 0, -14, .59, .81)), KF(15, V(0, 0, 0, -13, .59, .81)), KF(16, V(1, 2, 0, -13, .6, .8)),
      KF(18, V(5, 6, -6, -11, .63, .76)), KF(20, V(13, 15, -14, -6, .66, .68)), KF(22, V(28, 30, -26, 4, .7, .59)), KF(24, V(52, 45, -42, 18, .72, .51)), KF(26, V(77, 51, -53, 32, .73, .45)), KF(28.5, V(95, 49, -58, 41, .71, .45)), KF(31, V(101, 47, -58, 44, .69, .45)), KF(35, V(105, 48, -58, 46, .69, .46)),
      KF(36, V(98, 44, -58, 30, .71, .55)), KF(37, V(58, 27, -58, 5, .67, .64)), KF(38, V(2, 2, -58, -20, .59, .67)), KF(39, V(-46, -23, -56, -48, .48, .66)), KF(40, V(-85, -28, -44, -70, .41, .63)), KF(41, V(-108, 0, -10, -84, .5, .61)),
      KF(42, V(-116, 34, 34, -90, .69, .58)), KF(43, V(-115, 41, 50, -92, .72, .56)), KF(45, V(-114, 45, 58, -93, .76, .53)), KF(46, V(-104, 43, 58, -80, .78, .57)), KF(47, V(-62, 28, 58, -50, .73, .68)), KF(48, V(-3, 2, 58, -16, .6, .77)),
      KF(49, V(45, -23, 56, 14, .5, .73)), KF(50, V(86, -29, 44, 36, .44, .61)), KF(51, V(108, -10, 14, 44, .5, .51)), KF(52, V(113, 20, -20, 42, .6, .49)), KF(53, V(106, 39, -44, 35, .66, .49)), KF(54, V(101, 45, -52, 30, .68, .48)), KF(57, V(101, 48, -52, 30, .69, .44)),
      KF(58, V(94, 43, -52, 20, .71, .48)), KF(59, V(53, 29, -52, -1, .67, .64)), KF(60, V(1, 0, -52, -19, .5, .69)), KF(61, V(-50, -24, -50, -45, .37, .62)), KF(62, V(-84, -28, -44, -60, .33, .63)), KF(63, V(-96, -26, -34, -70, .34, .61)),
      KF(65, V(-78, -28, -14, -66, .33, .56)), KF(67, V(-22, -33, 0, -50, .31, .52)), KF(69.5, {cB: 34, cR: 0, th: -40, ed: -1, tw: 0, gB: ST.gB, gE: ST.gE, gD: ST.gD, gF: 0}), KF(71, {cB: ST.cB, th: ST.th})],
    grip: [KF(53, {rh: 0}), KF(56.3, {rh: 1}), KF(59.7, {rh: 1}), KF(61.3, {rh: 0})],
    arm: [KF(4, {aR: [44, 66, .97]}), KF(11, {aR: [48, 74, .98]}), KF(14, {aR: [-14, 76, .98]}), KF(18, {aR: [-20, 62, .97]}), KF(27, {aR: [-16, 42, .96]}), KF(35, {aR: [-10, 46, .96]}), KF(38, {aR: [-34, 52, .96]}), KF(42, {aR: [24, 68, .97]}),
      KF(45, {aR: [36, 78, .97]}), KF(48, {aR: [-6, 56, .96]}), KF(49.5, {aR: [-24, 48, .96]}), KF(51.5, {aR: [10, 20, .96]}), KF(53.5, {aR: [40, -48, .96]}), KF(55.5, {aR: [41, -79, .97]}), KF(59.4, {aR: [43, -74, .97]}), KF(60.4, {aR: [44, -34, .97]}),
      KF(61.6, {aR: [30, 22, .97]}), KF(63.5, {aR: [14, 48, .97]}), KF(70, {aR: ST.aR})],
    cloth: [KF(11, {hairS: 0, skW: 0}), KF(13, {hairS: -.6, skW: .8}), KF(16, {hairS: -.2, skW: .2}), KF(20, {hairS: .15, skW: 0}), KF(26, {hairS: 0})],
  }, {frame: 'clip', eyes: [[0, .4], [4, .75], [70, .75], [84, .5]], lag: {aR: 1},
    src: 'v 146.9-149.4 (P-i; vid tri): the lunge, then three big crescents descending across the frame; video gaps 24 / 10 / 12'});
}
{
  // rings (P-j, v 150.0-151.9; P2 262.6-264.2), 12-22f. She turns once per ring with the blade flat at chest height, each turn the other
  // way round: r1 14 to her left, r2 24 to her right, r3 34, r4 44, r5 54 (P2 only). The glint is at 0, a cue comes 7 ticks before each hit.
  // The first coil stands at 3, the blade laid flat out at her right. Until 9 she only sinks and winds up.
  // A turn works like a hammer throw. The outer foot pushes off at h - 5 and passes round in front of her while she turns on the other
  // one. It comes down in the middle at h - 1.5 and carries the second half. The first foot swings out wide and lands at h + 2: the brake.
  // The hips go first and the hand drags the blade after it, so the blade is fastest at the hit. At the brake she drops low against the
  // outer leg and its knee opens over the foot. The chest and the blade run on into the next coil on that side (h + 4, the edge turned
  // over), where the next cue falls.
  // P1 has no fifth ring. The module plays the next clip at 48 (the walk) or at 50 (`ult`), so she keeps the coil at her right until 49.
  const along = keys => { const tr = tracksOf({keys: keys.map(([t, v, e]) => KF(t, {x: v}, e))}, {x: keys[0][1]}).x; return t => trackAt(tr, t); };
  const at = o => { const f = Object.entries(o).map(([n, ks]) => [n, along(ks)]); return t => Object.fromEntries(f.map(([n, g]) => [n, g(t)])); };
  // T is a turn to her left, tick by tick from h - 5 to h + 4; a turn to her right is its mirror. The bearings are in the clip's frame
  // (+ = her right), the chest's from her hips. `push` is the foot that pushes off, `turn` the one she turns on first (x, z, lift; blocks)
  const T = {
    yaw: [-4, -34, -82, -140, -201, -258, -304, -338, -360, -370], chest: [44, 34, 20, 6, -8, -23, -36, -45, -48, -48],
    pitch: [-15, -13, -9, -7, -7, -10, -15, -19, -19, -17], roll: [-9, -8, -6, -5, -5, -3, 3, 9, 11, 10],
    look: [0, -2, -36, -118, -204, -290, -344, -360, -361, -361], nod: [-7, -6, -4, -2, -2, -3, -5, -7, -8, -7], cant: [-5, -4, -2, 1, 3, 4, 4, 5, 6, 6],
    blade: [104, 67, 2, -84, -182, -280, -366, -430, -464, -471], down: [1, 5, 6, 5, 4, 4, 3, 1, -3, -5], twist: [90, 90, 90, 90, 90, 90, 84, 40, -40, -88],
    hand: [86, 42, -30, -112, -196, -280, -352, -408, -440, -452],
    px: [-.13, -.07, -.03, 0, .04, .06, .08, .105, .135, .15], pz: [0, -.03, -.06, -.07, -.07, -.06, -.03, 0, 0, 0], y: [-.35, -.28, -.18, -.13, -.13, -.17, -.25, -.33, -.375, -.365],
    push: [[-.72, -.14, .03], [-.52, -.14, .07], [-.1, -.36, .13], [.14, -.24, .08], [.09, -.08, 0], [.09, -.08, 0], [.09, -.08, 0], [.09, -.08, 0], [.09, -.08, 0], [.09, -.08, 0]],
    turn: [[-.09, -.08, 0], [-.09, -.08, 0], [-.09, -.08, 0], [-.09, -.08, 0], [-.1, -.22, .06], [.24, -.38, .11], [.7, -.18, .06], [.72, -.14, .03], [.72, -.14, .03], [.72, -.14, .03]],
    // how far out from the way the hips look either knee points: over the outer foot at the brake, and round with her in the turn at the
    // 40 degrees per tick that the solver allows a knee (a faster pole leaves the legs behind the hips)
    kpush: [24, 14, 22, 40, 61, 78, 84, 78, 60, 58], kturn: [56, 66, 58, 40, 19, 2, -4, 2, 20, 22],
  };
  // The sword is always in her left hand, so two things are no mirror: the grip's distance (REACH) and the free right arm (FREE), for a
  // turn to her left (1) and to her right (-1)
  const REACH = {1: [.66, .66, .67, .68, .69, .7, .75, .83, .9, .92], [-1]: [.91, .87, .81, .76, .72, .69, .68, .67, .66, .66]};
  const FREE = {1: [[44, 58], [30, 70], [8, 80], [-14, 80], [-24, 74], [-24, 72], [-6, 74], [16, 70], [12, 72], [-2, 75]],
    [-1]: [[-2, 74], [12, 68], [34, 54], [48, 44], [48, 44], [32, 56], [10, 74], [6, 80], [24, 68], [40, 56]]};
  // pin() turns the spot of a sole ([x, z], h over the floor) into the channel's value under hips at yaw y and offset px, pz
  const pin = (s, [x, z, h], y, px, pz) => [(x - px - s * .05687 * Math.cos(y * DEG)) / S_LEG_SRC, .1 + h / S_LEG_SRC, (z - pz + s * .05687 * Math.sin(y * DEG)) / S_LEG_SRC];
  // face() gives the head's channel for a face that looks at the bearing `yaw` (nod, cant: its pitch and roll), whatever the body does
  const face = (rot, tor, yaw, nod, cant) => {
    const c = mul(mul(q([0, rot[1], 0]), q([rot[0], 0, rot[2]])), q(tor)), Q = mul([-c[0], -c[1], -c[2], c[3]], q([nod, yaw, cant]));
    const X = rotQ(Q, [1, 0, 0]), Y = rotQ(Q, [0, 1, 0]), Z = rotQ(Q, [0, 0, 1]);
    return [Math.atan2(Y[2], Z[2]) / DEG, Math.asin(Math.max(-1, Math.min(1, -X[2]))) / DEG, Math.atan2(X[1], X[0]) / DEG];
  };
  // knee() gives the channel's value of a knee that points `a` degrees out from the way the hips look (s: 1 the left one, -1 the right)
  const knee = (s, a) => [s * Math.sin(a * DEG), 0, -Math.cos(a * DEG)];
  const L = {legs: [], hips: [], chest: [], head: [], blade: [], arm: []};
  const put = (t, o) => {
    const rot = [o.lp ?? 0, o.yaw, o.lr ?? 0], tor = [o.pitch, o.chest, o.roll];
    L.legs.push(KF(t, {fL: pin(1, o.fL, o.yaw, o.px, o.pz), fR: pin(-1, o.fR, o.yaw, o.px, o.pz), kL: knee(1, o.kL), kR: knee(-1, o.kR)}, 'l'));
    L.hips.push(KF(t, {pos: [o.px / S_LEG_SRC, o.y, o.pz / S_LEG_SRC], rot}, 'l'));
    L.chest.push(KF(t, {tor}, 'l'));
    L.head.push(KF(t, {head: face(rot, tor, o.look, o.nod, o.cant)}, 'l'));
    L.blade.push(KF(t, {cB: o.blade, cR: 0, th: -o.down, ed: 1, tw: o.twist, gF: 0, gB: o.hand, gE: o.he ?? -10, gD: o.reach}, 'l'));
    L.arm.push(KF(t, {aR: [o.f0, o.f1, .95]}, 'l'));
  };
  // Every turn has a plane of its own. The blade runs `tilt` degrees lower toward the bearing `low` (0 the player, + her right) and `up`
  // blocks over where a flat turn has it; she sinks `sink` into it and leans toward its low side. IN: how much of that the ten ticks of
  // the turn have (the coils between two turns are the same for all).
  const PLANE = {14: {tilt: 0, low: 0, up: .12, sink: .04}, 24: {tilt: 11, low: -90, up: -.02, sink: -.04}, 34: {tilt: 15, low: 0, up: -.24, sink: -.13}, 44: {tilt: 8, low: 90, up: -.06, sink: -.05},
    54: {tilt: 9, low: 0, up: -.42, sink: -.2}};
  const IN = [.1, .45, .85, 1, 1, 1, 1, .85, .45, .15], REACH_1 = .7241;                              // (blocks of a hand's distance of 1)
  const lay = (o, {tilt, low, up, sink}, k) => {
    const cos = a => Math.cos((a - low) * DEG), el = (o.he ?? -10) * DEG, r = REACH_1 * o.reach * Math.cos(el);
    const y = REACH_1 * o.reach * Math.sin(el) + up * k - r * Math.tan(tilt * k * DEG) * cos(o.hand);
    return {...o, down: o.down + tilt * k * cos(o.blade), he: Math.atan2(y, r) / DEG, reach: Math.hypot(r, y) / REACH_1, y: o.y + sink * k,
      lp: -.8 * tilt * k * cos(o.yaw), lr: -.8 * tilt * k * Math.sin((o.yaw - low) * DEG)};
  };
  const turn = (h, sd, from = 0) => {
    const Y = sd > 0 ? 0 : -360, side = ([x, z, l]) => [sd * x, z, l];
    for (let i = from; i < 10; i++) {
      const o = Object.fromEntries(Object.entries(T).map(([n, v]) => [n, v[i]]));
      for (const n of ['yaw', 'look', 'blade', 'hand']) o[n] = Y + sd * o[n];
      for (const n of ['chest', 'roll', 'cant', 'twist', 'px']) o[n] *= sd;
      Object.assign(o, lay({...o, reach: REACH[sd][i]}, PLANE[h], IN[i]));
      put(h - 5 + i, {...o, f0: FREE[sd][i][0], f1: FREE[sd][i][1], [sd > 0 ? 'fL' : 'fR']: side(o.turn), [sd > 0 ? 'fR' : 'fL']: side(o.push), [sd > 0 ? 'kL' : 'kR']: o.kturn, [sd > 0 ? 'kR' : 'kL']: o.kpush});
    }
  };
  const step = (a, b, u, h) => [a[0] + (b[0] - a[0]) * u, a[1] + (b[1] - a[1]) * u, a[2] + (b[2] - a[2]) * u + h * Math.sin(Math.PI * u)];
  const L0 = [.1412, -.0779, 0], R0 = [-.1477, .0649, 0], OUT = [.72, -.14, .03], MID = [.09, -.08, 0];     // the soles of the stance, the outer foot (on its edge), the foot in the middle
  // The first coil 0-9: the right foot steps out wide, she drops against it and the left foot follows
  {
    const A = at({yaw: [[0, 0], [4, 10], [7, 11], [9, -3]], chest: [[0, 6], [2, 32], [4, 43], [7.5, 52], [9, 46]], pitch: [[0, -4], [4, -13], [9, -16]], roll: [[0, 0], [4, -7], [9, -10]],
      look: [[0, 2], [5, 0], [9, 0]], nod: [[0, -8], [9, -6]], cant: [[0, 0], [4, -3], [9, -4]], blade: [[0, 38], [1, 62], [2, 88], [3, 105], [4, 111], [7, 117], [9, 108]], down: [[0, 40], [1, 26], [2, 8], [3, -2], [4, -5], [7, -6], [9, 0]], twist: [[0, 180], [3, 90], [9, 90]],
      hand: [[0, -32], [1, 6], [2, 52], [3, 82], [4, 92], [7, 95], [9, 89]], he: [[0, -50], [1, -40], [2, -24], [3, -13], [4, -10], [9, -10]], reach: [[0, .6], [2, .62], [4, .66], [9, .66]],
      px: [[0, 0], [3.5, -.13], [6, -.155], [9, -.13]], pz: [[0, 0], [9, 0]], y: [[0, -.04], [3.5, -.21], [8, -.38], [9, -.37]], f0: [[0, 6], [4, 38], [7, 46], [9, 44]], f1: [[0, 10], [4, 48], [9, 58]],
      r: [[0, 0], [3.4, 1]], l: [[2.6, 0], [5.6, 1]], kR: [[0, 7], [3.4, 66], [6, 70], [9, 24]], kL: [[0, 7], [3, 7], [6, 30], [9, 56]]});
    for (let t = 0; t < 10; t++) { const o = A(t); put(t, {...o, fR: step(R0, [-OUT[0], OUT[1], OUT[2]], o.r, .07), fL: step(L0, [-MID[0], MID[1], 0], o.l, .05)}); }
  }
  turn(14, 1, 1); turn(24, -1); turn(34, 1); turn(44, -1); turn(54, 1);
  // After the fifth ring she comes up. The left foot and then the right one step back in under her, the blade sinks home over her front
  // (near the guard at 64, the P2 end of the pattern)
  {
    const A = at({yaw: [[58, -370], [60.5, -371], [63.5, -363], [66, -360]], chest: [[58, -48], [60.5, -30], [63, -8], [66, 6]], pitch: [[58, -17], [61.5, -9], [66, -4]], roll: [[58, 10], [61.5, 3], [65, 0]],
      look: [[58, -361], [63, -359], [66, -358]], nod: [[58, -7], [66, -8]], cant: [[58, 6], [62, 3], [66, 0]], blade: [[58, -471], [59, -468], [60.5, -452], [62, -420], [63.5, -380], [65, -346], [66.5, -326], [68, -322]], down: [[58, -5], [59.5, 2], [61, 14], [62.5, 27], [64, 36], [65.5, 41], [68, 40]],
      twist: [[58, -88], [59.5, -96], [62, -135], [65.5, -180]], hand: [[58, -452], [59.5, -449], [61, -438], [63, -414], [65.5, -393], [68, -392]], he: [[58, -10], [59.5, -14], [62, -40], [65.5, -51], [68, -50]],
      reach: [[58, .92], [61, .79], [64, .69], [68, .6]], px: [[58, .155], [61, .08], [65, 0]], pz: [[58, 0], [68, 0]], y: [[58, -.35], [60.5, -.24], [64, -.09], [67, -.04]], f0: [[58, -2], [61, 12], [66, 6]], f1: [[58, 75], [61, 36], [66, 10]],
      l: [[58.3, 0], [61.4, 1]], r: [[60.9, 0], [64, 1]], kL: [[58, 22], [61.4, 12], [64, 7]], kR: [[58, 58], [61, 14], [64, 7]]});
    for (let t = 59; t < 69; t++) { const o = A(t); put(t, {...o, fL: step(OUT, L0, o.l, .07), fR: step(MID, R0, o.r, .06)}); }
  }
  F('rings', 78, L, {to: {...ST, rot: [0, -360, 0], cB: -322, gB: -392, ed: 1, tw: -180}, frame: 'clip',
    src: 'v 150.0-151.9 (P-j; vid rings): flat rings at her chest height while she turns, one every 8-12 t -> 10 t'});
}
{
  // ult (U, v 151.93-155.2), 12-22f. She drops into the iai stance 0-4 (yellow 0): low and side-on, the right foot back and out with the
  // knee over it, the blade laid back along the scabbard at her right hip, the right hand on its throat. Through star1 12 she only sinks
  // and winds up tighter until 20.
  // The draw is 21-26. The left foot steps out (down at 23) and the right one drags in behind it, the hips throw the chest and the arm
  // after them, and the right hand flies back off the scabbard. The blade whips flat across her front (cut1 24, the white) and on to
  // full reach at her left.
  // Through the web 26-42 the blade hangs there. She comes up, turns the edge over at star2 34 and sinks into the next coil under it.
  // The return cut 43-48 runs across her front to her right (cut2 46) while the right foot steps out under it. The blade runs out
  // along the scabbard at 50. Then the left foot and the right one step home under her and it sinks back into the guard (58, PAT_END).
  const along = keys => { const tr = tracksOf({keys: keys.map(([t, v, e]) => KF(t, {x: v}, e))}, {x: keys[0][1]}).x; return t => trackAt(tr, t); };
  const at = o => { const f = Object.entries(o).map(([n, ks]) => [n, along(ks)]); return t => Object.fromEntries(f.map(([n, g]) => [n, g(t)])); };
  // foot() gives the spot of a sole per tick: it starts at [x, z] and takes the steps [t0, t1, x, z, lift, toes] (blocks, the clip's
  // frame). `toes` is how far the middle of the sole stays up where she lands on her toes
  const foot = (x0, z0, ...steps) => t => {
    let p = [x0, z0, 0], up = 0;
    for (const [a, b, x, z, h, toes = 0] of steps) if (t > a) { const u = smoothK(a, b, t); p = [p[0] + (x - p[0]) * u, p[1] + (z - p[1]) * u, p[2] + (toes - p[2]) * u]; up = t < b ? h * Math.sin(Math.PI * (t - a) / (b - a)) : 0; }
    return [p[0], p[1], p[2] + up];
  };
  // pin() turns such a spot into the channel's value under hips at yaw y and offset px, pz
  const pin = (s, [x, z, h], y, px, pz) => [(x - px - s * .05687 * Math.cos(y * DEG)) / S_LEG_SRC, .1 + h / S_LEG_SRC, (z - pz + s * .05687 * Math.sin(y * DEG)) / S_LEG_SRC];
  // knee() gives the way a knee points (a bearing in the clip's frame) as the channel's value under hips at yaw y
  const knee = (b, y) => [-Math.sin((b - y) * DEG), 0, -Math.cos((b - y) * DEG)];
  // face() gives the head's channel for a face that looks at the bearing `yaw` (nod, cant: its pitch and roll), whatever the body does
  const face = (rot, tor, yaw, nod, cant) => {
    const c = mul(mul(q([0, rot[1], 0]), q([rot[0], 0, rot[2]])), q(tor)), Q = mul([-c[0], -c[1], -c[2], c[3]], q([nod, yaw, cant]));
    const X = rotQ(Q, [1, 0, 0]), Y = rotQ(Q, [0, 1, 0]), Z = rotQ(Q, [0, 0, 1]);
    return [Math.atan2(Y[2], Z[2]) / DEG, Math.asin(Math.max(-1, Math.min(1, -X[2]))) / DEG, Math.atan2(X[1], X[0]) / DEG];
  };
  const A = at({
    // (the hips, the pelvis in blocks from the middle and its height; the chest from the hips; the bearing she looks at)
    yaw: [[0, 0], [4, 20], [12, 23], [20, 26], [21.5, 22], [22.5, 12], [24, -14], [26, -30], [28, -34], [33, -31], [41, -38], [42.5, -36], [44, -16], [45, 4], [46, 20], [48, 32], [50, 34], [53, 27], [56, 11], [58, 4], [61, 0]],
    tilt: [[0, 0], [5, -4], [21, -6], [24, -10], [28, -6], [34, -3], [42, -6], [46, -8], [52, -4], [58, 0]],
    px: [[0, 0], [4, -.04], [12, -.05], [20, -.06], [22, -.02], [24, .03], [28, .06], [34, .03], [41, .08], [43, .07], [46, -.08], [48, -.13], [51, -.12], [55, -.04], [59, 0]],
    pz: [[0, 0], [4, .06], [12, .09], [20, .13], [21, .12], [22, .04], [23, -.07], [24, -.135], [26, -.145], [30, -.13], [35, -.08], [41, -.1], [44, -.05], [47, .02], [51, .02], [58, 0]],
    y: [[0, -.04], [3, -.26], [5, -.34], [11, -.37], [13.5, -.425], [18, -.45], [20.5, -.49], [21, -.485], [22.5, -.4], [24, -.4], [25.5, -.46], [28, -.43], [33, -.36], [35, -.37], [41.5, -.46], [43, -.44], [46, -.42], [47.5, -.43], [50, -.4], [53, -.29], [56, -.14], [58, -.07], [61, -.04]],
    chest: [[0, 6], [4, 36], [11, 39], [13.5, 43], [20, 46], [21.5, 44], [23, 20], [24, 0], [25, -16], [26, -28], [28, -40], [33, -37], [41, -43], [43, -38], [44, -24], [45, -4], [46, 14], [48, 32], [50, 36], [53, 33], [56, 18], [59, 8], [62, 6]],
    pitch: [[0, -4], [4, -14], [12, -17], [20, -21], [22, -24], [24, -20], [26, -16], [30, -12], [34, -12], [41, -18], [44, -20], [46, -18], [48, -17], [51, -15], [56, -9], [61, -4]],
    roll: [[0, 0], [4, -8], [12, -10], [20, -14], [22, -10], [24, 0], [26, 8], [30, 9], [36, 7], [41, 10], [44, 2], [46, -6], [48, -10], [51, -8], [58, 0]],
    look: [[0, 2], [4, 2], [20, 6], [24, 0], [28, -6], [34, -4], [41, -12], [45, 0], [48, 3], [50, 6], [56, 2], [62, 2]],
    nod: [[0, -8], [4, -8], [20, -11], [24, -3], [28, -2], [41, -7], [46, -5], [50, -8], [62, -8]],
    cant: [[0, 0], [4, 5], [20, 9], [24, 0], [28, -6], [34, -5], [41, -9], [46, 3], [48, 7], [52, 5], [59, 0]],
    // (the blade: its bearing, how far down it points, its roll; the hand's bearing, height and distance)
    blade: [[0, 38], [1, 74], [2, 112], [3, 134], [4, 143], [5, 145], [11, 145], [13, 148], [19, 150], [21, 149], [22, 128], [23, 64], [24, -14], [25, -76], [26, -109], [27, -119], [28, -121], [33, -113], [41, -119], [42, -117], [43, -108],
      [44, -64], [45, -6], [46, 50], [47, 100], [48, 132], [49, 145], [50, 149], [52, 149], [53, 143], [54, 131], [55, 114], [56, 94], [57, 75], [58, 60], [59, 49], [60, 42], [61.5, 38]],
    down: [[0, 40], [2, 30], [4, 20], [11, 19], [13, 23], [21, 23], [22, 16], [23, 7], [24, 0], [25, -8], [26, -14], [28, -18], [33, -12], [41, -20], [42, -18], [43, -14], [44, -7], [45, 0], [46, 6], [47, 12], [48, 17], [50, 20], [52, 16], [54, 10], [56, 14], [58, 26], [61, 40]],
    twist: [[0, 180], [4, 90], [31.5, 90], [33, 140], [34, 200], [35, 255], [36, 270], [50, 270], [54, 226], [58, 190], [60, 180]],
    hand: [[0, -32], [2, 20], [4, 60], [12, 64], [20, 70], [21, 70], [22, 64], [23, 32], [24, -16], [25, -64], [26, -95], [27, -103], [28, -105], [34, -102], [42, -104], [43, -97], [44, -58], [45, -8], [46, 36], [47, 60], [48, 68], [50, 66],
      [52, 64], [54, 50], [56, 20], [58, -11], [60, -28], [61.5, -32]],
    he: [[0, -50], [4, -44], [12, -49], [20, -52], [22, -40], [23, -26], [24, -12], [25, -4], [26, 2], [28, 4], [42, 4], [43, 1], [44, -6], [45, -14], [46, -24], [47, -34], [48, -42], [50, -48], [61, -50]],
    reach: [[0, .6], [4, .6], [20, .62], [22, .68], [24, .84], [25, .98], [26, 1.04], [28, 1.04], [34, 1], [42, 1], [44, .94], [45, .86], [46, .77], [48, .67], [50, .63], [53, .65], [57, .66], [61, .6]],
    // (where the left and the right knee point: over the foot they stand on)
    kl: [[0, -7], [4, -12], [21, -12], [24, -8], [42, -10], [46, -8], [51, -6], [58, -7]],
    kr: [[0, 7], [3, 84], [20, 92], [23, 34], [26, 12], [42, 14], [44, 40], [46, 76], [52, 72], [56, 20], [59, 7]],
    // (the right hand: its weight on the scabbard's throat, else the arm free: forward, out)
    hs: [[0, 0], [3, 1], [21.5, 1], [23.5, 0]],
    f0: [[0, 6], [3, 20], [22, 10], [24, -26], [26, -44], [28, -40], [34, -30], [41, -14], [43, -6], [45, -4], [47, -26], [49, -36], [52, -22], [56, 0], [61, 6]],
    f1: [[0, 10], [3, 10], [22, 16], [24, 46], [26, 60], [28, 62], [34, 60], [41, 70], [43, 76], [46, 78], [49, 56], [52, 44], [56, 22], [61, 10]],
  });
  const fL = foot(.1412, -.0779, [2, 5, .18, -.21, .05], [20.4, 23.4, .2, -.52, .12], [50, 53.6, .1412, -.0779, .07]);
  const fR = foot(-.1477, .0649, [0, 3.4, -.54, .32, .06], [21, 23.8, -.33, .43, .04, .03], [42.6, 45.2, -.6, .08, .09], [53.4, 57, -.1477, .0649, .06]);
  const L = {body: [], blade: [], hand: [KF(3, {hR: 'grip'}), KF(23, {hR: 'open'})]};
  for (let t = 0; t <= 62; t++) {
    const o = A(t), rot = [o.tilt, o.yaw, 0], tor = [o.pitch, o.chest, o.roll];
    L.body.push(KF(t, {pos: [o.px / S_LEG_SRC, o.y, o.pz / S_LEG_SRC], rot, tor, head: face(rot, tor, o.look, o.nod, o.cant), fL: pin(1, fL(t), o.yaw, o.px, o.pz), fR: pin(-1, fR(t), o.yaw, o.px, o.pz), kL: knee(o.kl, o.yaw), kR: knee(o.kr, o.yaw), hsR: o.hs, aR: [o.f0, o.f1, .95 - .15 * o.hs]}, 'l'));
    if (t % 3 === 0 || (t > 19 && t < 30) || t > 41) L.blade.push(KF(t, {cB: o.blade, cR: 0, th: -o.down, ed: 1, tw: o.twist, gF: 0, gB: o.hand, gE: o.he, gD: o.reach}));
  }
  F('ult', 86, L, {to: {...ST, ed: 1, tw: 180}, frame: 'clip',
    src: 'v 151.93-155.2 / 264.40-267.6 (U; ref ult_space_cut): yellow, the star, the slash into the white, the web, the star, the second white'});
}
{
  // hcut (P-h, v 129.0-130.2 / 231.2-232.6): from far: she drops into a long low lunge 0-5 (yellow 2), side-on: the right knee
  // deep under her, the left leg stretched far behind, the chest wound to her left, the blade level behind her left side, the
  // right hand reaching out low before her. She comes up a little with a breath 8 (the sparkle 8-16), then sinks and winds on
  // (lock 19) and draws back once more 19-23.
  // Go 24 (the module dashes her <= 16 b in 2 t): the right foot pushes off, the left leg swings through, one long low line at 25;
  // the left foot stamps down with the flat cut at knee-to-waist height (cut 26) from behind her left across her front round to
  // her right 24-28. The feet skid to a stop to 30 under the held blade, the right arm thrown back against it; from 32 she sits
  // back, draws the front foot in, steps up with the right and is in the stance by 40
  // (the feet on their own spots of the floor: the solver hangs them from the point under the pelvis, so its way is taken off)
  const planted = (len, hips, steps) => {
    const T = tracksOf({keys: mergeLayers([[KF(0, ST), KF(len, ST)], hips, steps])}, {pos: ST.pos, fL: ST.fL, fR: ST.fR});
    return Array.from({length: len + 1}, (_, t) => {
      const p = trackAt(T.pos, t), f = ch => trackAt(T[ch], t).map((v, i) => +(i === 1 ? v : v - p[i]).toFixed(3));
      return KF(t, {fL: f('fL'), fR: f('fR')}, 'l');
    });
  };
  const hips = [KF(2, {pos: [.02, -.26, 0], rot: [-5, -10, 0]}), KF(5, {pos: [0, -.52, -.05], rot: [-10, -25, 0]}), KF(8.5, {pos: [0, -.46, -.04], rot: [-8, -23, 0]}), KF(14, {pos: [0, -.53, 0], rot: [-10, -27, 0]}), KF(19, {pos: [0, -.575, .02], rot: [-11, -29, 0]}),
    KF(23, {pos: [0, -.61, .08], rot: [-12, -32, 0]}), KF(24, {pos: [0, -.41, .02], rot: [-20, -24, 0]}), KF(25, {pos: [0, -.42, -.06], rot: [-25, -4, 0]}), KF(26, {pos: [0, -.48, -.08], rot: [-20, 12, 2]}),
    KF(27, {pos: [0, -.52, -.13], rot: [-15, 22, 3]}), KF(30, {pos: [0, -.52, -.24], rot: [-10, 30, 4]}, 'o'), KF(32, {pos: [0, -.49, -.23], rot: [-8, 28, 3]}), KF(35, {pos: [0, -.3, -.06], rot: [-4, 14, 1]}), KF(38, {pos: [0, -.1, .02], rot: [-1, 2, 0]}), KF(40.5, {pos: ST.pos, rot: ST.rot})];
  // (a rear foot on its toes under a stretched leg: the sole stands steep, its middle up to .13 b off the floor, y .3)
  const steps = [KF(.6, {fL: ST.fL}), KF(2, {fL: [.24, .36, .34]}), KF(4.4, {fL: [.46, .29, .95]}, 'o'), KF(1.6, {fR: ST.fR}), KF(3.2, {fR: [-.18, .26, -.2]}), KF(5, {fR: [-.21, .1, -.48]}, 'o'),
    KF(23, {fL: [.46, .28, .95], fR: [-.21, .1, -.48]}), KF(24, {fL: [.27, .38, .14], fR: [-.2, .13, .42]}), KF(25, {fL: [.19, .32, -.78], fR: [-.19, .22, .94]}), KF(26, {fL: [.18, .1, -.9], fR: [-.2, .3, .93]}),
    KF(30, {fL: [.18, .1, -1.05], fR: [-.19, .3, .75]}, 'o'), KF(31.6, {fL: [.18, .1, -1.05], fR: [-.19, .28, .74]}), KF(33, {fL: [.16, .36, -.62]}), KF(34.6, {fR: [-.19, .1, .7], fL: [.13, .1, -.14]}),
    ...feet({fR: [-.19, .1, .7]}, ['fR', 35, 38.4, -.14, .1, .3])];
  F('hcut', 52, {
    legs: planted(52, hips, steps), hips,
    chest: [KF(2, {tor: [-14, -14, 0]}), KF(5, {tor: [-25, -31, 0]}), KF(8.5, {tor: [-19, -27, -1]}), KF(14, {tor: [-25, -33, 1]}), KF(19, {tor: [-27, -36, 0]}), KF(23, {tor: [-29, -40, 0]}), KF(24, {tor: [-26, -32, 0]}), KF(25, {tor: [-22, -14, 0]}), KF(26, {tor: [-20, 10, 0]}), KF(27, {tor: [-19, 30, 0]}), KF(29, {tor: [-17, 42, 0]}),
      KF(32, {tor: [-15, 42, 0]}), KF(36, {tor: [-8, 20, 0]}), KF(40, {tor: ST.tor})],
    head: [KF(2, {head: [6, 20, 0]}), KF(5, {head: [12, 46, 0]}), KF(23, {head: [16, 58, 0]}), KF(26, {head: [12, -10, 0]}), KF(29, {head: [8, -46, 0]}), KF(38, {head: ST.head})],
    blade: [KF(1, {cB: 8, cR: 0, th: -30, ed: -1, tw: 20, gB: -40, gE: -47, gD: .64}), KF(2, SWr(-36, 20, -58, -44, .69, {tw: 46})), KF(3, SWr(-78, 15, -82, -42, .75, {tw: 70})), KF(4, SWr(-108, 11, -102, -40, .79, {tw: 86})), KF(5, SWr(-121, 9, -113, -39, .8)), KF(8.5, SWr(-121, 6, -114, -37, .79)), KF(14, SWr(-123, 9, -115, -39, .8)), KF(19, SWr(-125, 9, -116, -39, .8)), KF(23, SWr(-129, 8, -120, -38, .8)),
      KF(24, SWr(-115, 9, -106, -40, .78), 'i'), KF(25, SWr(-60, 9, -52, -42, .74)), KF(26, SWr(5, 7, 4, -42, .72)), KF(27, SWr(72, 5, 58, -39, .7)), KF(28, SWr(116, 3, 92, -34, .67)), KF(29, SWr(134, 1, 108, -30, .65)), KF(31, SWr(141, 0, 114, -28, .64)), KF(33, SWr(127, 3, 102, -35, .62, {tw: 76})),
      KF(35, {cB: 90, cR: 0, th: -12, ed: -1, tw: 40, gB: 58, gE: -47, gD: .6}), KF(37, {cB: 52, cR: 0, th: -31, ed: -1, tw: 12, gB: -6, gE: -51, gD: .59}), KF(39, {cB: ST.cB, cR: 0, th: ST.th, ed: -1, tw: 0, gB: ST.gB, gE: ST.gE, gD: ST.gD})],
    arm: [KF(2, {aR: [36, 24, .95]}), KF(5, {aR: [66, 36, .95]}), KF(9, {aR: [55, 46, .95]}), KF(14, {aR: [66, 46, .95]}), KF(19, {aR: [62, 43, .95]}), KF(23, {aR: [50, 40, .93]}), KF(26, {aR: [0, 60, .95]}), KF(29, {aR: [-24, 66, .96]}), KF(33, {aR: [-16, 44, .96]}), KF(38, {aR: ST.aR})],
  }, {frame: 'clip', eyes: .7, lag: {aR: 1}, live: {tor: [1.2, 0, 0], per: 9},
    src: 'v 129.0-130.2, 231.2-232.6 (P-h): the far yellow, the sparkle at her, the huge flat disc swept at knee-to-waist height; video yellow -> cut 18 t -> 24'});
}
{
  // blue (P-blue, v 136.80-137.85), 12-22f. She draws herself up 0-4, the feet together, the blade swept high and out at her left on a
  // straight arm (the yellow ring 0, inside the blue sphere 4-19). It is a long diagonal, clear of the brim and flat to the viewer.
  // The left foot steps far out and back 8-11, its knee opens over it, and she drops into the thrust chamber (there at 11, lock 15).
  // She stands side-on like a drawn bow: the sword hand back at her left, the point toward the player, the right arm stretched out at
  // him. Until 19 she only draws it further.
  // The lunge starts at 20 (the module, <= 9 b). The hips and the chest turn through, the left foot flies past and lands in front of her
  // with the thrust at full reach (hit 22), and the right arm is thrown back. She sinks into it 23-24.
  // Then the right foot and the left one step home under her and the blade sinks back into the guard (32, PAT_END).
  const along = keys => { const tr = tracksOf({keys: keys.map(([t, v, e]) => KF(t, {x: v}, e))}, {x: keys[0][1]}).x; return t => trackAt(tr, t); };
  const at = o => { const f = Object.entries(o).map(([n, ks]) => [n, along(ks)]); return t => Object.fromEntries(f.map(([n, g]) => [n, g(t)])); };
  // foot() gives the spot of a sole per tick: it starts at [x, z] and takes the steps [t0, t1, x, z, lift, toes] (blocks, the clip's
  // frame). `toes` is how far the middle of the sole stays up where she lands on her toes
  const foot = (x0, z0, ...steps) => t => {
    let p = [x0, z0, 0], up = 0;
    for (const [a, b, x, z, h, toes = 0] of steps) if (t > a) { const u = smoothK(a, b, t); p = [p[0] + (x - p[0]) * u, p[1] + (z - p[1]) * u, p[2] + (toes - p[2]) * u]; up = t < b ? h * Math.sin(Math.PI * (t - a) / (b - a)) : 0; }
    return [p[0], p[1], p[2] + up];
  };
  // pin() turns such a spot into the channel's value under hips at yaw y and offset px, pz
  const pin = (s, [x, z, h], y, px, pz) => [(x - px - s * .05687 * Math.cos(y * DEG)) / S_LEG_SRC, .1 + h / S_LEG_SRC, (z - pz + s * .05687 * Math.sin(y * DEG)) / S_LEG_SRC];
  // knee() gives the way a knee points (a bearing in the clip's frame) as the channel's value under hips at yaw y
  const knee = (b, y) => [-Math.sin((b - y) * DEG), 0, -Math.cos((b - y) * DEG)];
  // face() gives the head's channel for a face that looks at the bearing `yaw` (nod, cant: its pitch and roll), whatever the body does
  const face = (rot, tor, yaw, nod, cant) => {
    const c = mul(mul(q([0, rot[1], 0]), q([rot[0], 0, rot[2]])), q(tor)), Q = mul([-c[0], -c[1], -c[2], c[3]], q([nod, yaw, cant]));
    const X = rotQ(Q, [1, 0, 0]), Y = rotQ(Q, [0, 1, 0]), Z = rotQ(Q, [0, 0, 1]);
    return [Math.atan2(Y[2], Z[2]) / DEG, Math.asin(Math.max(-1, Math.min(1, -X[2]))) / DEG, Math.atan2(X[1], X[0]) / DEG];
  };
  const A = at({
    // (the hips, the pelvis in blocks from the middle and its height; the chest from the hips; the bearing she looks at)
    yaw: [[0, 0], [4, -4], [8, -7], [11, -26], [19, -31], [20, -22], [21, 2], [22, 24], [23.5, 29], [26, 27], [30, 10], [33.5, 0]],
    tilt: [[0, 0], [4, 1], [11, -2], [19, -4], [20, -11], [21, -17], [22, -16], [25, -10], [31, 0]],
    px: [[0, 0], [8, 0], [11, .03], [19, .045], [22, .02], [26, .02], [32, 0]],
    pz: [[0, 0], [4, .01], [8, .02], [11, .1], [15, .125], [19, .15], [20, .08], [21, -.06], [22, -.15], [24, -.155], [27, -.12], [32, 0]],
    y: [[0, -.04], [4, 0], [7, .01], [8.5, -.04], [11, -.3], [13, -.335], [18, -.37], [19, -.41], [20, -.4], [21, -.34], [22, -.39], [23.5, -.45], [26, -.4], [29, -.24], [33.5, -.04]],
    chest: [[0, 6], [4, -8], [8, -11], [11, -36], [13, -40], [19, -46], [20, -34], [21, -6], [22, 23], [23.5, 28], [26, 26], [30, 14], [34, 6]],
    pitch: [[0, -4], [4, 3], [8, 4], [11, -8], [19, -12], [20, -16], [21, -20], [22, -18], [24, -16], [28, -10], [34, -4]],
    roll: [[0, 0], [4, -3], [8, -4], [11, 6], [19, 11], [20, 6], [22, -4], [24, -6], [29, -1], [34, 0]],
    look: [[0, 2], [4, 0], [11, -3], [19, -8], [22, 3], [26, 4], [34, 2]],
    nod: [[0, -8], [4, 0], [8, 2], [11, -6], [19, -9], [21, -2], [22, -3], [26, -6], [34, -8]],
    cant: [[0, 0], [4, 3], [8, 5], [11, 4], [19, 7], [22, -5], [26, -4], [33, 0]],
    // (the blade: its bearing, how far up it points, its roll; the hand on the sphere round her chest, or `lever` on the arm's own line)
    blade: [[0, 38], [1, 10], [2, -36], [3, -74], [4, -90], [8, -93], [9, -84], [10, -55], [11, -25], [12, -21], [19, -18], [20, -11], [21, -3], [22, 0], [26, 0], [28, 3], [31, 20], [34, 38]],
    up: [[0, -40], [1, -26], [2, -4], [3, 34], [4, 50], [6, 53], [8, 55], [9, 49], [10, 30], [11, 11.5], [12, 9], [19, 7], [20, 4], [21, 1], [22, 0], [24, -2], [26, -3], [29, -17], [34, -40]],
    twist: [[0, 0], [4, 90], [26, 90], [33, 0]],
    lever: [[0, 0], [2, .8], [4, 1], [8, 1], [11, 0], [19, 0], [20, .1], [21, .6], [22, 1], [26, 1], [32.5, 0]],
    len: [[0, .6], [1, .72], [4, .8], [8, .82], [9.8, .92], [12, .84], [22, .82], [24, .82], [28, .79], [32.5, .7]],
    hand: [[0, -32], [4, -90], [8, -100], [10, -118], [11, -126], [19, -134], [20, -108], [21, -55], [22, -20], [26, -20], [32.5, -32]],
    he: [[0, -50], [4, 10], [8, 20], [11, 13], [19, 13], [21, 2], [22, 0], [26, -4], [31, -44], [34, -50]],
    reach: [[0, .6], [1, .74], [4, .84], [8, .9], [9.8, 1], [11, .93], [13, .92], [19, .98], [20, 1.06], [21, 1.02], [22, .95], [26, .9], [30, .8], [32, .7], [34, .6]],
    // (where the left and the right knee point: out over the rear foot in the chamber)
    kl: [[0, -7], [8, -14], [11, -78], [19, -84], [20, -58], [21, -26], [22, -8], [26, -6], [34, -7]],
    kr: [[0, 7], [8, 2], [11, 6], [19, 8], [21, 20], [22, 32], [26, 30], [30, 14], [34, 7]],
    // (the right arm: forward, out)
    f0: [[0, 6], [4, -6], [8, -10], [10, 18], [12, 15], [19, 12], [20, 10], [21, 6], [22, 4], [23.5, 0], [26, 2], [31, 6], [34, 6]],
    f1: [[0, 10], [4, 22], [8, 28], [10, 62], [12, 84], [19, 89], [20, 86], [21, 92], [22, 102], [23.5, 108], [26, 88], [31, 28], [34, 10]],
  });
  const fL = foot(.1412, -.0779, [0, 2.6, .125, -.02, .04], [8, 10.8, .56, .28, .08], [19.4, 22, .19, -.56, .17], [28.4, 32, .1412, -.0779, .06]);
  const fR = foot(-.1477, .0649, [1, 3.6, -.125, .025, .03], [9.4, 11.6, -.17, -.34, .05], [19.6, 22, -.31, .53, .05, .03], [24.8, 28.7, -.1477, .0649, .07]);
  const L = {body: [], blade: []};
  for (let t = 0; t <= 34; t++) {
    const o = A(t), rot = [o.tilt, o.yaw, 0], tor = [o.pitch, o.chest, o.roll];
    L.body.push(KF(t, {pos: [o.px / S_LEG_SRC, o.y, o.pz / S_LEG_SRC], rot, tor, head: face(rot, tor, o.look, o.nod, o.cant), fL: pin(1, fL(t), o.yaw, o.px, o.pz), fR: pin(-1, fR(t), o.yaw, o.px, o.pz), kL: knee(o.kl, o.yaw), kR: knee(o.kr, o.yaw), aR: [o.f0, o.f1, .97]}, 'l'));
    if (t < 13 || t > 17 || t === 15) L.blade.push(KF(t, {cB: o.blade, cR: 0, th: o.up, ed: -1, tw: o.twist, gF: o.lever, gL: o.len, gB: o.hand, gE: o.he, gD: o.reach}));
  }
  F('blue', 46, L, {frame: 'clip',
    src: 'v 136.80-137.85 (P-blue; ref unblockable_flashes 136.88-137.85): the yellow ring turns into the blue sphere round her, then the lunge'});
}
{
  // kcut (P-k, v 158.20-159.30): she drops into a sprinter's set 0-4 (yellow 3): the left foot forward, the right leg stretched far
  // behind, the chest pressed down over the front knee, the right hand on the floor before her, the blade held up and back behind
  // her left shoulder like a tail. A breath lifts her 6-9 (the sparkle 9); in the charge 12-19 (the lilac glow is the module's
  // look) she trembles, creeps forward over the hand, sinks (lock 15) and coils back once more 18. Go 20 (the module dashes her
  // <= 10 b in 2 t): the hand leaves the floor, the right knee drives through, one long line at 21; the right foot stamps down with
  // the flat cut from behind her left across her front to her right (cut 22), the left leg stretched behind. The blade loops up
  // over her right 23-24 and cuts back across, down to her left 25-26, while the feet skid to a stop; a low zanshin to 28, then she
  // draws the front foot back under her, steps up with the left and is in the stance by 35
  // (the feet and the planted hand on their own spots of the floor: the solver hangs them from the point under the pelvis, so its
  // way and turn are taken off)
  const planted = (len, hips, steps, hand) => {
    const T = tracksOf({keys: mergeLayers([[KF(0, ST), KF(len, ST)], hips, steps])}, {pos: ST.pos, rot: ST.rot, fL: ST.fL, fR: ST.fR});
    return Array.from({length: len + 1}, (_, t) => {
      const p = trackAt(T.pos, t), f = ch => trackAt(T[ch], t).map((v, i) => +(i === 1 ? v : v - p[i]).toFixed(3));
      const y = trackAt(T.rot, t)[1] * DEG, x = hand[0] - p[0], z = hand[2] - p[2];
      return KF(t, {fL: f('fL'), fR: f('fR'), plR: [+(x * Math.cos(y) - z * Math.sin(y)).toFixed(3), hand[1], +(x * Math.sin(y) + z * Math.cos(y)).toFixed(3)]}, 'l');
    });
  };
  const hips = [KF(1.5, {pos: [.02, -.26, -.02], rot: [-14, 2, 1]}), KF(3.4, {pos: [.02, -.55, -.06], rot: [-40, 6, 4]}), KF(6.5, {pos: [.02, -.485, -.05], rot: [-38, 6, 4]}), KF(9.5, {pos: [.02, -.495, -.05], rot: [-38, 6, 4]}), KF(12.5, {pos: [.02, -.53, -.07], rot: [-40, 6, 4]}),
    KF(15, {pos: [.02, -.57, -.11], rot: [-41, 6, 5]}), KF(17, {pos: [.02, -.58, -.12], rot: [-41, 7, 5]}), KF(18.4, {pos: [.02, -.62, -.03], rot: [-41, 9, 5]}), KF(20, {pos: [0, -.41, -.04], rot: [-28, 3, 2]}), KF(21, {pos: [0, -.41, -.08], rot: [-27, -8, 0]}), KF(22, {pos: [0, -.52, -.1], rot: [-20, -4, -2]}),
    KF(23, {pos: [0, -.51, -.15], rot: [-16, 10, -2]}), KF(24, {pos: [0, -.47, -.19], rot: [-13, 13, 0]}), KF(25, {pos: [.02, -.5, -.22], rot: [-14, -6, 2]}), KF(26.5, {pos: [.03, -.55, -.23], rot: [-13, -20, 3]}), KF(28.3, {pos: [.03, -.545, -.23], rot: [-11, -22, 3]}),
    KF(30.5, {pos: [.02, -.39, -.1], rot: [-7, -13, 2]}), KF(33, {pos: [0, -.15, 0], rot: [-2, -3, 0]}), KF(35.5, {pos: ST.pos, rot: ST.rot})];
  const steps = [KF(.6, {fR: ST.fR}), KF(1.8, {fR: [-.2, .4, .5]}), KF(3.6, {fR: [-.26, .3, 1.0]}, 'o'), KF(1.4, {fL: ST.fL}), KF(2.6, {fL: [.22, .24, -.22]}), KF(3.8, {fL: [.27, .1, -.34]}),
    KF(18.3, {fR: [-.26, .3, 1.0]}), KF(18.6, {fL: [.27, .1, -.34]}), KF(20, {fR: [-.18, .34, -.14], fL: [.24, .15, .5]}), KF(21, {fR: [-.15, .22, -.92], fL: [.21, .22, .93]}), KF(22, {fR: [-.13, .1, -.96], fL: [.2, .3, .93]}),
    KF(26, {fR: [-.14, .1, -1.07], fL: [.2, .3, .76]}, 'o'), KF(28, {fR: [-.14, .1, -1.07], fL: [.2, .28, .75]}), KF(29.4, {fR: [-.15, .4, -.56], fL: [.2, .12, .68]}), KF(30.3, {fR: [-.145, .34, -.12]}), KF(31.3, {fR: [-.14, .1, .06]}), KF(31.2, {fL: [.2, .1, .66]}), KF(32, {fL: [.19, .34, .56]}), KF(32.9, {fL: [.17, .46, .18]}), KF(34.2, {fL: ST.fL}), KF(35, {fR: ST.fR})];
  F('kcut', 50, {
    legs: planted(50, hips, steps, [-.44, .23, -1.5]), hips,
    chest: [KF(1.5, {tor: [-14, -8, 4]}), KF(3.4, {tor: [-32, -36, 16]}), KF(6.5, {tor: [-29, -35, 14]}), KF(9.5, {tor: [-29, -35, 14]}), KF(12.5, {tor: [-32, -38, 16]}), KF(15, {tor: [-34, -41, 17]}), KF(18.5, {tor: [-33, -44, 15]}), KF(20, {tor: [-28, -32, 6]}), KF(21, {tor: [-20, 6, 0]}), KF(22, {tor: [-20, 30, -3]}),
      KF(23, {tor: [-14, 32, 0]}), KF(24, {tor: [-8, 28, 3]}), KF(25, {tor: [-15, 6, 2]}), KF(26, {tor: [-21, -14, 0]}), KF(27.5, {tor: [-22, -21, 0]}), KF(28.6, {tor: [-20, -21, 0]}), KF(32, {tor: [-9, -6, 0]}), KF(35.5, {tor: ST.tor})],
    head: [KF(1.5, {head: [14, 6, 0]}), KF(3.4, {head: [50, 28, 0]}), KF(18, {head: [52, 30, 0]}), KF(20, {head: [34, 24, 0]}), KF(22, {head: [20, -20, 0]}), KF(24, {head: [8, -34, 0]}), KF(26.5, {head: [16, 28, 0]}), KF(28.6, {head: [14, 28, 0]}), KF(35, {head: ST.head})],
    blade: [KF(1, {cB: 2, cR: 0, th: -31, ed: -1, tw: 20, gB: -46, gE: -46, gD: .66}), KF(2, SWr(-44, 14, -73, -40, .7, {tw: 48})), KF(3, SWr(-88, -10, -100, -32, .67, {tw: 74})), KF(4, SWr(-116, -30, -118, -26, .63)), KF(5, SWr(-125, -40, -125, -22, .62)), KF(6.5, SWr(-124, -43, -125, -19, .62)), KF(9.5, SWr(-126, -43, -126, -19, .62)), KF(13, SWr(-130, -42, -128, -22, .62)), KF(17, SWr(-133, -44, -130, -22, .62)), KF(18, SWr(-133, -42, -131, -21, .62)), KF(19, SWr(-126, -28, -116, -28, .64)),
      KF(20, SWr(-90, 4, -80, -36, .69)), KF(21, SWr(-14, 6, -10, -40, .72)), KF(22, SWr(70, 2, 58, -36, .7)), KF(23, {cB: 112, cR: 0, th: 22, ed: -1, tw: 36, gB: 88, gE: -24, gD: .62}), KF(24, {cB: 86, cR: 0, th: 35, ed: -1, tw: -38, gB: 58, gE: -10, gD: .6}),
      KF(25, {cB: 8, cR: 0, th: 2, ed: -1, tw: -76, gB: 2, gE: -28, gD: .7}), KF(26, {cB: -74, cR: 0, th: -16, ed: -1, tw: -90, gB: -62, gE: -36, gD: .72}), KF(27, {cB: -108, cR: 0, th: -19, ed: -1, tw: -90, gB: -94, gE: -36, gD: .7}), KF(28, {cB: -117, cR: 0, th: -14, ed: -1, tw: -82, gB: -102, gE: -36, gD: .69}),
      KF(29, {cB: -114, cR: 0, th: -6, ed: -1, tw: -59, gB: -102, gE: -35, gD: .68}), KF(30, {cB: -100, cR: 0, th: 3, ed: -1, tw: -32, gB: -94, gE: -36, gD: .69}), KF(31, {cB: -76, cR: 0, th: 4, ed: -1, tw: -16, gB: -80, gE: -39, gD: .7}), KF(32, {cB: -44, cR: 0, th: -7, ed: -1, tw: -8, gB: -65, gE: -43, gD: .68}), KF(33, {cB: -6, cR: 0, th: -22, ed: -1, tw: -3, gB: -48, gE: -47, gD: .64}), KF(35, {cB: ST.cB, cR: 0, th: ST.th, ed: -1, tw: 0, gB: ST.gB, gE: ST.gE, gD: ST.gD})],
    arm: [KF(1, {plwR: 0, aR: [30, 14, .95]}), KF(3.2, {plwR: 1, hR: 'open'}), KF(18.6, {plwR: 1, aR: [70, 24, .95]}), KF(20, {plwR: 0, aR: [40, 40, .95]}), KF(21, {aR: [-6, 42, .95]}), KF(22, {aR: [-36, 38, .96]}), KF(23.5, {aR: [-40, 40, .96]}), KF(25, {aR: [0, 62, .96]}), KF(26.5, {aR: [38, 60, .96]}), KF(28.6, {aR: [46, 50, .96]}), KF(35, {aR: ST.aR, hR: ST.hR})],
  }, {frame: 'clip', eyes: .75, lag: {aR: 1}, live: {tor: [1.2, 0, 0], per: 4},
    src: 'v 158.20-159.30 (P-k; ref tells_p2 158.45-159.20): the crouch, the big yellow, the lilac charge, the dash through with long cut lines; video yellow -> cuts 15 t -> 19'});
}
{
  // ---- the crimson phase's own patterns (mx, nb, q_grab, q_air), 12-22f: flow clips (F above). What they share:
  // sweep([[t, b, e, hb, he, hd, r, more], ...]): the blade's keys in plain terms: the blade at bearing b (+ = her right) and elevation e, the hand on the swing
  // sphere at bearing hb, elevation he, distance hd, the edge looking r (seen along the blade: 0 up, 90 toward her left, 180 down as in the stance, 270 toward
  // her right; left out: the way the blade is going, from the keys on both sides), more: further channels
  const sweep = keys => {
    const dir = ([, b, e]) => [-Math.sin(b * DEG) * Math.cos(e * DEG), Math.sin(e * DEG), -Math.cos(b * DEG) * Math.cos(e * DEG)];
    let last = null;
    return keys.map((k, i) => {
      let [t, b, e, hb, he, hd, r, more] = k;
      if (r == null) {
        const p = dir(keys[i - 1] || k), n = dir(keys[i + 1] || k), v = [0, 1, 2].map(j => n[j] - p[j]), sb = Math.sin(b * DEG), cb = Math.cos(b * DEG), se = Math.sin(e * DEG);
        r = Math.atan2(v[0] * cb - v[2] * sb, v[0] * sb * se + v[1] * Math.cos(e * DEG) + v[2] * cb * se) / DEG;
      }
      r = ((r % 360) + 360) % 360;
      if (last && t - last[0] > 1) while (Math.abs(r - last[1]) > 180) r += 360 * Math.sign(last[1] - r);      // (the short way over a gap)
      last = [t, r];
      return KF(t, {cB: b, cR: 0, th: e, ed: -1, tw: +(r - 180).toFixed(1), gF: 0, gB: hb, gE: he, gD: hd, ...more});
    });
  };
  // P2(name, len, layers, extra, {on, steps, gaze}): F with her feet on the floor written tick by tick. on = [[t0, t1], ...] the ticks she stands (the rest: the
  // layer `air`), steps = [[foot, t0, t1, x, z, lift, via], ...]: a foot stands on its spot (source units from her axis, the player's frame) whatever the hips and
  // a turn do over it; a step goes round with the turn, through `via` [x, z] (the turning frame) at its middle. gaze = [[t, pitch, weight], ...], in place of
  // extra.eyes: her head keeps on the player, looking `pitch` degrees up. In the air she looks down at them (the fight camera sees her from below there: a level
  // head shows it the chin and the dark of the brim)
  const P2 = (name, len, layers, extra, {on = [[0, len]], steps = [], gaze = null} = {}) => {
    const from = extra.from || ST2, to = extra.to || from, off = .0569 / S_LEG_SRC, legs = [];
    const turn = extra.spin ? tracksOf({keys: extra.spin.map(([t, x, e]) => KF(t, {x}, e))}, {x: 0}).x : null;
    const T = tracksOf({keys: mergeLayers([[KF(0, from), KF(len, to)], ...Object.values(layers)])}, {pos: from.pos, rot: from.rot, tor: from.tor, head: from.head});
    const ry = (a, x, z) => [x * Math.cos(a) + z * Math.sin(a), z * Math.cos(a) - x * Math.sin(a)], S = t => (turn ? trackAt(turn, t) * DEG : 0);
    for (const [ch, s] of [['fL', 1], ['fR', -1]]) {
      const own = steps.filter(x => x[0] === ch);
      const rel = (t, w) => { const p = trackAt(T.pos, t); return ry(-S(t), w[0] - p[0], w[1] - p[2]); };      // (a spot of the floor from the pelvis, in the turning frame)
      for (const [a, b] of on) for (let t = a; t <= b; t++) {
        let w = [from[ch][0] + from.pos[0], from[ch][2] + from.pos[2]], step = null;
        for (const x of own) { if (t > x[1] && t < x[2]) step = x; if (step) break; if (t >= x[2]) w = [x[3], x[4]]; }
        let g = rel(t, w), y = .1;
        if (step) {
          const [, t0, t1, x, z, lift = .1, via] = step, u = (t - t0) / (t1 - t0), k = u * u * (3 - 2 * u), A = rel(t0, w), B = rel(t1, [x, z]);
          g = [0, 1].map(i => { const c = via ? 2 * via[i] - (A[i] + B[i]) / 2 : (A[i] + B[i]) / 2; return (1 - k) ** 2 * A[i] + 2 * k * (1 - k) * c + k * k * B[i]; });
          y += lift / S_LEG_SRC * Math.sin(Math.PI * u ** .85);
        }
        const yaw = trackAt(T.rot, t)[1] * DEG, h = ry(-yaw, g[0] + ry(-S(t), s * off, 0)[0], g[1] + ry(-S(t), s * off, 0)[1]), f = ry(yaw, h[0] - s * off, h[1]);
        legs.push(KF(t, {[ch]: [+f[0].toFixed(3), +y.toFixed(3), +f[1].toFixed(3)]}, 'l'));
      }
    }
    if (gaze) {
      const W = tracksOf({keys: gaze.map(([t, p, w]) => KF(t, {p, w}))}, {p: gaze[0][1], w: gaze[0][2]});
      layers = {...layers, head: Array.from({length: len + 1}, (_, t) => {
        const R = trackAt(T.rot, t), C = mul(mul(q([0, R[1], 0]), q([R[0], 0, R[2]])), q(trackAt(T.tor, t)));
        let Q = mul([-C[0], -C[1], -C[2], C[3]], q([trackAt(W.p, t), 0, 0])); if (Q[3] < 0) Q = Q.map(v => -v);
        const a = 2 * Math.acos(Math.min(1, Q[3])) / DEG; if (a > 62) Q = slerp([0, 0, 0, 1], Q, 62 / a);
        Q = slerp(q(trackAt(T.head, t)), Q, trackAt(W.w, t));
        const X = rotQ(Q, [1, 0, 0]), Y = rotQ(Q, [0, 1, 0]), Z = rotQ(Q, [0, 0, 1]);
        return KF(t, {head: [Math.atan2(Y[2], Z[2]) / DEG, Math.asin(Math.max(-1, Math.min(1, -X[2]))) / DEG, Math.atan2(X[1], X[0]) / DEG].map(v => +v.toFixed(1))}, 'l');
      })};
    }
    F(name, len, {legs, ...layers}, {from, to, frame: 'clip', ...extra});
  };
  {
    // mx (P-m, v 236.25-236.9, 244.40-246.2), 12-22f. The crouch 0: the left foot steps back, the right one out, a wide diagonal stance with the knees over the
    // feet, the blade drawn wide and low behind her left (reached at 4 = the purple star; till 12 she only sinks and coils; lock 9). Go 14 (the module streaks
    // her to 1.6 b from the lock): the hips fire first, then the X in two strokes about its tick: the rising diagonal her lower left -> upper right 13-15, the
    // blade turned over above her 16 (x 16), a switch step, the falling one her upper left -> lower right 17-19 into a long lunge. The blade carries on up over
    // her right 20-23 (cue 21) = the wind-up of the dome: one turn to her left on the left foot 22-34, the right foot sweeping wide, the blade trailing first and
    // then overtaking her, flat at chest height and fastest at 28 (the dome). The right foot brakes 30, two steps gather her into the P2 stance 41
    const steps = [['fL', 0, 3.2, .47, .5, .1], ['fR', 2, 5, -.5, -.38, .08], ['fR', 13, 16, -.28, -.56, .12], ['fL', 13.8, 18.4, .24, -.84, .2, [.34, .55]], ['fR', 16.4, 18.6, -.44, .56, .06],
      ['fL', 19.6, 22, .08, -.34, .07], ['fR', 22.6, 30.5, -.74, .38, .1, [-.9, .3]], ['fL', 32.5, 35.5, .25, -.2, .07], ['fR', 34.5, 38.5, -.25, .24, .07]];
    P2('mx', 60, {
      hips: [KF(2, {pos: [.06, -.3, .08], rot: [-4, -14, -2]}), KF(4, {pos: [.12, -.42, .12], rot: [-6, -24, -3]}), KF(9, {pos: [.14, -.48, .14], rot: [-7, -28, -3]}), KF(12, {pos: [.15, -.54, .15], rot: [-9, -31, -4]}),
        KF(13, {pos: [.1, -.46, .05], rot: [-18, -16, -2]}), KF(14, {pos: [.01, -.34, -.14], rot: [-26, 4, 2]}), KF(15, {pos: [-.03, -.2, -.22], rot: [-14, 18, 4]}), KF(16, {pos: [-.01, -.13, -.22], rot: [-2, 10, 0]}),
        KF(17, {pos: [.02, -.22, -.23], rot: [-4, 0, -4]}), KF(18, {pos: [.03, -.4, -.24], rot: [-12, 14, 0]}), KF(19, {pos: [.01, -.52, -.24], rot: [-17, 28, 5]}), KF(20, {pos: [0, -.52, -.23], rot: [-14, 34, 6]}),
        KF(22, {pos: [.03, -.46, -.19], rot: [-8, 36, 4]}), KF(25, {pos: [.05, -.4, -.18], rot: [-8, 14, -4]}), KF(28, {pos: [.05, -.4, -.17], rot: [-9, 0, -6]}), KF(31, {pos: [-.06, -.48, -.03], rot: [-9, -14, -4]}),
        KF(33, {pos: [-.06, -.42, .02], rot: [-7, -14, -2]}), KF(37, {pos: [0, -.18, .02], rot: [-2, -4, -1]}), KF(41, {pos: ST2.pos, rot: ST2.rot})],
      chest: [KF(2, {tor: [-16, -10, 0]}), KF(4, {tor: [-20, -28, 2]}), KF(9, {tor: [-22, -35, 3]}), KF(12, {tor: [-25, -40, 4]}), KF(13, {tor: [-24, -26, 0]}), KF(14, {tor: [-14, 4, 2]}), KF(15, {tor: [2, 26, 8]}),
        KF(16, {tor: [9, 8, 0]}), KF(17, {tor: [5, -22, -6]}), KF(18, {tor: [-14, 0, -2]}), KF(19, {tor: [-28, 26, 6]}), KF(20, {tor: [-26, 38, 8]}), KF(21, {tor: [-18, 44, 8]}), KF(23, {tor: [-16, 48, 9]}),
        KF(24, {tor: [-16, 44, 8]}), KF(26, {tor: [-14, 20, 2]}), KF(28, {tor: [-14, -4, -4]}), KF(30, {tor: [-16, -24, -8]}), KF(32, {tor: [-18, -32, -8]}), KF(36, {tor: [-11, -6, -2]}), KF(41, {tor: ST2.tor})],
      head: [KF(4, {head: [14, 30, 0]}), KF(12, {head: [18, 38, 0]}), KF(15, {head: [0, -14, -4]}), KF(17, {head: [-4, 14, 4]}), KF(20, {head: [26, -26, -6]}), KF(24, {head: [14, -34, -6]}), KF(30, {head: [12, 20, 4]}),
        KF(40, {head: ST2.head})],
      blade: sweep([[1, 20, -34, -46, -44, .7, 190], [2, -36, -30, -66, -38, .76, 208], [3, -86, -22, -92, -28, .92, 218], [4, -108, -17, -106, -22, 1, 216], [8, -115, -14, -110, -20, 1.02, 218],
        [12, -119, -12, -113, -18, 1.04, 222], [13, -84, -26, -92, -28, 1], [14, -8, -8, -34, -22, 1.08], [15, 60, 44, 20, 16, .95], [16, -50, 73, -38, 34, .9], [17, -92, 44, -72, 26, .96], [18, -14, 8, -30, -6, 1.08],
        [19, 70, -30, 28, -32, 1.17, 228], [20, 100, -4, 62, -22, 1.08, 176], [21, 116, 14, 88, -8, .84, 132], [22, 119, 15, 92, -7, .76, 126], [23, 124, 12, 96, -10, .72, 112], [24, 122, 6, 94, -14, .72, 90],
        [25, 108, 2, 80, -18, .74, 90], [26, 84, 0, 56, -20, .76, 90], [27, 54, 0, 28, -20, .8, 90], [28, 14, 0, -10, -20, .84, 90], [29, -22, -2, -42, -20, .98, 90], [30, -54, -4, -70, -21, 1.06, 90],
        [31, -76, -8, -88, -23, 1.08, 92], [32, -88, -11, -97, -25, 1.06, 96], [33, -88, -13, -97, -27, 1.03, 108], [35, -64, -17, -84, -36, .93, 138], [37, 2, -26, -58, -42, .82, 168], [39, 42, -31, -43, -42, .7, 178],
        [41, 52, -30, -40, -42, .7, 180]]),
      arm: [KF(4, {aR: [-8, 70, .97]}), KF(12, {aR: [-18, 78, .97]}), KF(14, {aR: [-10, 60, .97]}), KF(15.5, {aR: [-34, 50, .97]}), KF(17, {aR: [10, 74, .97]}), KF(19, {aR: [-38, 44, .97]}), KF(22, {aR: [-20, 62, .97]}),
        KF(27, {aR: [10, 80, .97]}), KF(32, {aR: [-16, 72, .97]}), KF(36, {aR: [8, 36, .96]}), KF(40, {aR: ST2.aR})],
      knees: [KF(3, {kL: [1, 0, -.6], kR: [-.9, 0, -1]}), KF(12, {kL: [1, 0, -.6], kR: [-.9, 0, -1]}), KF(15.5, {kL: [.2, 0, -1], kR: [-.2, 0, -1]}), KF(18.5, {kL: [.35, 0, -1], kR: [-1, 0, -.6]}),
        KF(22, {kL: [.3, 0, -1], kR: [-1, 0, -.6]}), KF(33, {kL: [.3, 0, -1], kR: [-1, 0, -.6]}), KF(39, {kL: ST2.kL, kR: ST2.kR})],
      cloth: [KF(3, {hairS: .4, skW: -.2}), KF(10, {hairS: 0, skW: 0}), KF(14.5, {hairS: -.8, skW: .9}), KF(19, {hairS: .3, skW: .1}), KF(28, {hairS: -.4, skW: .4}), KF(34, {hairS: .3, skW: -.1}), KF(40, {hairS: 0, skW: 0})],
    }, {eyes: .65, lag: {aR: 1}, spin: [[22, 0], [23, -12], [24, -38], [25, -80], [26, -130], [27, -182], [28, -233], [29, -279], [30, -315], [31, -340], [32, -354], [34, -360]],
      src: 'v 236.25-236.9, 244.40-246.2 (P-m; ref tells_p2): the purple star, two crossing crescents with a star burst, the dome'}, {steps});
  }
  {
    // nb (P-n, v 261.00-262.05), 12-22f. The crouch 0-2, the leap 2 (the module: up till 8, <= 6 b toward the player), the left knee driving up, the right leg
    // trailing. She hangs over the player and looks down at them, the blade wound out at her upper right (reached at 7; till 17 the twist only tightens; cue +
    // lock 13). Three bands thrown down, each from the hips, the legs scissoring against the cut: from her upper right down to her left front 19-21 (b1 20; its
    // plane 30 deg to the left of her aim), the blade scooped on round to her upper left (24; cue 23); from there down to her right front 29-31 (b2 30; 30 deg to
    // the right); the blade brought up before the brim in both hands, the body arched, the heels drawn up behind her (34; cue 33), the straight chop as the body
    // snaps shut 39-41 (b3 40). She drops 40-46 (the module), the legs reach for the floor, a low, heavy landing 46-48, two steps up into the P2 stance 53
    P2('nb', 66, {
      hips: [KF(1, {pos: [0, -.3, .03], rot: [-4, 0, 0]}), KF(2, {pos: [0, -.5, .04], rot: [-8, 4, 0]}), KF(3, {pos: [0, -.14, -.04], rot: [-6, 8, 0]}), KF(4, {pos: [0, .06, -.06], rot: [0, 10, 2]}),
        KF(6, {pos: [0, .26, -.03], rot: [2, 18, 6]}), KF(8, {pos: [0, .34, 0], rot: [-3, 24, 9]}), KF(13, {pos: [0, .38, .01], rot: [-5, 27, 10]}), KF(17, {pos: [0, .41, .02], rot: [-7, 30, 11]}),
        KF(19, {pos: [0, .36, -.02], rot: [-10, 6, 2]}), KF(20, {pos: [0, .28, -.06], rot: [-13, -12, -6]}), KF(21, {pos: [0, .23, -.07], rot: [-13, -24, -10]}), KF(22.5, {pos: [0, .24, -.05], rot: [-9, -29, -11]}),
        KF(25, {pos: [0, .32, 0], rot: [-4, -30, -10]}), KF(27, {pos: [0, .36, .01], rot: [-5, -32, -11]}), KF(29, {pos: [0, .32, -.02], rot: [-10, -6, -2]}), KF(30, {pos: [0, .25, -.05], rot: [-13, 12, 6]}),
        KF(31, {pos: [0, .21, -.06], rot: [-12, 24, 10]}), KF(32.5, {pos: [0, .25, -.03], rot: [-4, 22, 7]}), KF(34, {pos: [0, .37, -.01], rot: [6, 8, 2]}), KF(37, {pos: [0, .43, -.03], rot: [10, 2, 0]}),
        KF(38, {pos: [0, .43, -.03], rot: [10, 2, 0]}), KF(39, {pos: [0, .37, 0], rot: [2, 3, 0]}), KF(40, {pos: [0, .26, .03], rot: [-15, 4, 0]}), KF(41, {pos: [0, .17, .03], rot: [-22, 5, 0]}),
        KF(43, {pos: [0, .1, 0], rot: [-13, 4, 0]}), KF(45, {pos: [0, -.02, -.02], rot: [-5, 2, 0]}), KF(46, {pos: [0, -.3, -.04], rot: [-6, 4, 0]}), KF(47.5, {pos: [0, -.54, -.06], rot: [-9, 8, 0]}),
        KF(49, {pos: [0, -.49, -.05], rot: [-8, 7, 0]}), KF(53, {pos: ST2.pos, rot: ST2.rot})],
      chest: [KF(1, {tor: [-18, 6, 0]}), KF(2, {tor: [-34, 4, 0]}), KF(3, {tor: [-12, 2, 0]}), KF(4, {tor: [10, 12, 4]}), KF(6, {tor: [8, 30, 8]}), KF(8, {tor: [3, 38, 8]}), KF(13, {tor: [0, 41, 8]}), KF(17, {tor: [-1, 44, 8]}),
        KF(19, {tor: [-6, 26, 4]}), KF(20, {tor: [-15, -4, -4]}), KF(21, {tor: [-18, -26, -8]}), KF(22, {tor: [-14, -35, -8]}), KF(24, {tor: [-3, -40, -8]}), KF(27, {tor: [0, -46, -8]}), KF(29, {tor: [-6, -26, -4]}),
        KF(30, {tor: [-15, 4, 4]}), KF(31, {tor: [-18, 26, 8]}), KF(32, {tor: [-12, 32, 8]}), KF(33, {tor: [2, 22, 5]}), KF(34, {tor: [8, 10, 2]}), KF(35, {tor: [10, 5, 0]}), KF(37, {tor: [13, 3, 0]}), KF(38, {tor: [13, 3, 0]}),
        KF(39, {tor: [4, 8, 0]}), KF(40, {tor: [-24, 11, 0]}), KF(41, {tor: [-34, 12, 0]}), KF(43, {tor: [-22, 8, 0]}), KF(45, {tor: [-10, 0, 0]}), KF(46, {tor: [-16, -4, 0]}), KF(47.5, {tor: [-28, -4, 0]}),
        KF(49.5, {tor: [-22, 4, 0]}), KF(53, {tor: ST2.tor})],
      head: [KF(2, {head: [20, -4, 0]}), KF(4, {head: [-4, -8, 0]}), KF(8, {head: [-6, -36, -10]}), KF(17, {head: [-4, -44, -12]}), KF(20, {head: [6, 4, 4]}), KF(22, {head: [8, 30, 10]}), KF(27, {head: [-4, 44, 12]}),
        KF(30, {head: [6, -4, -4]}), KF(32, {head: [4, -30, -10]}), KF(35, {head: [2, 0, 0]}), KF(38, {head: [2, 0, 0]}), KF(40, {head: [10, 0, 0]}), KF(42, {head: [20, 0, 0]}), KF(47, {head: [20, -4, 0]}),
        KF(53, {head: ST2.head})],
      air: [KF(2, {lf: 0}), KF(3, {fL: [.18, .3, -.2], fR: [-.2, .1, .36], lf: .6}), KF(4, {fL: [.2, .5, -.38], fR: [-.2, .1, .5], lf: 1}), KF(6, {fL: [.26, .68, -.5], fR: [-.24, .14, .56]}),
        KF(8, {fL: [.32, .72, -.52], fR: [-.3, .2, .52]}), KF(13, {fL: [.33, .7, -.54], fR: [-.32, .16, .5]}), KF(17, {fL: [.34, .74, -.56], fR: [-.34, .2, .52]}), KF(20, {fL: [.26, .5, .06], fR: [-.24, .46, .04]}),
        KF(21.5, {fL: [.3, .24, .5], fR: [-.28, .68, -.46]}), KF(24, {fL: [.32, .18, .52], fR: [-.32, .72, -.52]}), KF(27, {fL: [.34, .2, .5], fR: [-.34, .72, -.54]}), KF(30, {fL: [.24, .46, .04], fR: [-.26, .5, .06]}),
        KF(31.5, {fL: [.28, .64, -.42], fR: [-.28, .28, .46]}), KF(33, {fL: [.24, .62, .1], fR: [-.24, .5, .5]}), KF(35, {fL: [.2, .7, .7], fR: [-.2, .62, .78]}), KF(37.5, {fL: [.2, .78, .84], fR: [-.2, .7, .88]}),
        KF(39, {fL: [.2, .78, .3], fR: [-.2, .64, .5]}), KF(40, {fL: [.2, .84, -.44], fR: [-.2, .6, -.1]}), KF(41, {fL: [.2, .82, -.56], fR: [-.2, .5, -.2]}), KF(43, {fL: [.22, .42, -.36], fR: [-.22, .28, .04], lf: 1}),
        KF(45, {fL: [.3, .14, -.26], fR: [-.3, .12, .24], lf: .6}), KF(46, {lf: 0})],
      blade: sweep([[1, 40, -36, -36, -48, .74, 180, {rh: 0}], [2, 34, -36, -30, -50, .8, 180], [3, 44, -18, -10, -30, .76, 176], [4, 58, 12, 20, -10, .7, 168], [5, 72, 34, 46, -9, .76, 160], [6, 82, 45, 60, -11, .84, 152],
        [7, 87, 49, 65, -13, .9, 147], [8, 88, 50, 67, -14, .92, 145], [13, 89, 50, 68, -13, .94, 142], [17, 90, 50, 69, -13, .96, 140], [18, 87, 50, 67, -10, .96, 138], [19, 45, 34, 51, -2, .98], [20, -18, 12, 0, -6, 1],
        [21, -66, -26, -50, -28, 1.02], [22, -106, -34, -90, -32, 1.02, 150], [23, -124, 10, -106, -6, 1.04, 178], [24, -98, 44, -96, 17, .98, 205], [25, -93, 48, -92, 20, .94, 216], [27, -91, 48, -91, 20, .94, 222],
        [28, -86, 49, -87, 20, .96, 226], [29, -40, 44, -58, 14, 1], [30, 18, 12, -14, -4, 1.04], [31, 66, -26, 34, -26, .98], [32, 96, -6, 64, -14, .84, 236, {rh: 0}], [33, 60, 48, 38, 6, .76, 210, {rh: 0}],
        [34, 12, 62, 8, 0, .66, 190, {rh: .6}], [35, 0, 61, 0, 0, .62, 184, {rh: 1}], [37, 0, 62, 0, 2, .62, 182], [38, 0, 62, 0, 2, .62, 182, {rh: 1}], [39, 0, 48, 0, 0, .84, 180], [40, 0, -3, 0, -12, 1, 180],
        [41, 0, -34, 0, -28, .86, 180, {rh: 1}], [42, 0, -42, -2, -34, .82, 180], [43, 2, -38, -8, -32, .82, 180, {rh: .4}], [44, 4, -26, -18, -24, .84, 180, {rh: 0}], [45, 6, -16, -28, -16, .86, 180],
        [46, 10, -22, -36, -28, .9, 180], [47, 16, -32, -42, -36, .94, 180], [48, 22, -35, -43, -39, .94, 180], [50, 38, -33, -42, -41, .86, 180], [53, 52, -30, -40, -42, .7, 180]]),
      hands: [KF(34, {hR: 'grip'}), KF(43, {hR: 'open'})],
      arm: [KF(1, {aR: [-20, 20, .97]}), KF(2, {aR: [-50, 24, .97]}), KF(3, {aR: [20, 30, .97]}), KF(4, {aR: [90, 30, .97]}), KF(6, {aR: [70, 14, .97]}), KF(8, {aR: [46, 6, .97]}), KF(17, {aR: [40, 6, .97]}),
        KF(20, {aR: [0, 50, .97]}), KF(21.5, {aR: [-40, 62, .97]}), KF(24, {aR: [-44, 74, .97]}), KF(27, {aR: [-46, 78, .97]}), KF(30, {aR: [10, 50, .97]}), KF(31.5, {aR: [-20, 44, .97]}), KF(33.5, {aR: [60, 20, .95]}),
        KF(43, {aR: [70, 60, .97]}), KF(45, {aR: [70, 88, .97]}), KF(47.5, {aR: [10, 64, .97]}), KF(53, {aR: ST2.aR})],
      knees: [KF(2, {kL: [.6, 0, -1], kR: [-.8, 0, -1]}), KF(4, {kL: [.2, 0, -1], kR: [-.2, 0, -1]}), KF(44, {kL: [.2, 0, -1], kR: [-.2, 0, -1]}), KF(46, {kL: [.7, 0, -1], kR: [-1, 0, -.8]}),
        KF(49, {kL: [.7, 0, -1], kR: [-1, 0, -.8]}), KF(53, {kL: ST2.kL, kR: ST2.kR})],
      cloth: [KF(4, {hairS: -.6, skW: .5}), KF(9, {hairS: .3, skW: -.2}), KF(16, {hairS: .1, skW: 0}), KF(21, {hairS: -.4, skW: .4}), KF(26, {hairS: .1, skW: 0}), KF(31, {hairS: -.4, skW: .4}), KF(36, {hairS: .3, skW: -.1}),
        KF(43, {hairS: .6, skW: -.5}), KF(48, {hairS: -.3, skW: .3}), KF(54, {hairS: 0, skW: 0})],
    }, {lag: {aR: 1}, blend: 2,
      // she rises turning once round to her right, 2-8, the blade going before; from 8 on the wind-up holds
      spin: [[0, -360], [2, -360], [3, -330], [4, -256], [5, -168], [6, -80], [7, -18], [8, 0], [66, 0]],
      src: 'v 261.00-262.05 (P-n; ref tells_p2 261.20 / 262.05): two huge diagonal bands from above, then a third; video gaps 6-12 t / 8 t -> 10 / 10'},
      {on: [[0, 2], [46, 66]], steps: [['fL', 45, 46, .32, -.3, 0], ['fR', 45, 46, -.32, .32, 0], ['fR', 48.6, 51, -.25, .24, .06], ['fL', 50, 52.6, .25, -.2, .06]],
        gaze: [[0, -3, .6], [2, -3, .6], [6, -30, .75], [18, -34, .8], [31, -35, .8], [34, -22, .8], [38, -22, .8], [40, -34, .8], [42, -28, .7], [46, -8, .6], [53, -3, .6]]});
  }
  // the grab: q_grab 20-21 = q_air 0. The deep lunge on the right foot, the right shoulder and the arm thrown ahead, the fist closed, the blade left behind
  const G0 = {...ST2, pos: [0, -.42, -.2], rot: [-10, 0, 0], tor: [-14, -30, 0], head: [6, 24, 0], fL: [.26, .1, .84], fR: [-.2, .1, -.6], kL: [.5, 0, -1], kR: [-.25, 0, -1], ...sweep([[0, -140, -14, -118, -32, .96, 214]])[0][1], rh: 0,
    aR: [100, -12, .95], hR: 'grip'};
  {
    // q_grab (P-q, v 247.00-247.60; ref hr_grab_4fps), 12-22f. From far: the glint 0, she drops into a wide prowling crouch, the right foot ahead, the blade
    // trailing behind her left, the open right hand reaching out at the player (reached at 4, till 15 she sinks and coils; the ghost form 4 and the purple star 8
    // are the module's; lock 13). The ghost lunge 16-20 (the module, <= 14 b): pushed off the rear foot, flat out 17-19, the arm stretched ahead; the right foot
    // slams down and the hand closes at the player's chest (grab 20), held 21 (landed: the module goes on with q_air at 21 = api.Q_AIR_T0). After 21 the miss:
    // she pulls the empty fist in and steps back up into the P2 stance 34
    P2('q_grab', 40, {
      hips: [KF(2, {pos: [.02, -.34, .02], rot: [-5, -6, -1]}), KF(4, {pos: [.05, -.5, .1], rot: [-8, -11, -3]}), KF(9, {pos: [.06, -.52, .11], rot: [-9, -13, -3]}), KF(13, {pos: [.07, -.54, .13], rot: [-10, -15, -4]}),
        KF(15, {pos: [.07, -.56, .15], rot: [-14, -16, -4]}), KF(16, {pos: [.03, -.38, .02], rot: [-34, -8, -1]}), KF(17, {pos: [0, -.06, -.12], rot: [-52, 0, 0]}), KF(18, {pos: [0, -.02, -.14], rot: [-54, 0, 0]}),
        KF(19, {pos: [0, -.14, -.16], rot: [-38, 0, 0]}), KF(20, {pos: G0.pos, rot: G0.rot}), KF(21, {pos: G0.pos, rot: G0.rot}), KF(23, {pos: [0, -.46, -.18], rot: [-10, 2, 0]}), KF(27, {pos: [0, -.32, -.06], rot: [-6, 4, 0]}),
        KF(34, {pos: ST2.pos, rot: ST2.rot})],
      chest: [KF(2, {tor: [-14, -10, 0]}), KF(4, {tor: [-20, -24, 2]}), KF(9, {tor: [-21, -28, 2]}), KF(13, {tor: [-23, -33, 3]}), KF(15, {tor: [-26, -37, 3]}), KF(17, {tor: [0, -16, 0]}), KF(18.5, {tor: [4, -14, 0]}),
        KF(20, {tor: G0.tor}), KF(21, {tor: G0.tor}), KF(23, {tor: [-18, -18, 0]}), KF(28, {tor: [-12, 2, 0]}), KF(34, {tor: ST2.tor})],
      head: [KF(4, {head: [14, 28, 0]}), KF(14, {head: [18, 36, 0]}), KF(17, {head: [36, 10, 0]}), KF(20, {head: G0.head}), KF(21, {head: G0.head}), KF(28, {head: [2, 0, 0]}), KF(34, {head: ST2.head})],
      air: [KF(16, {lf: 0}), KF(17, {fL: [.16, .12, .3], fR: [-.17, .3, .12], lf: .8}), KF(18, {fL: [.16, .14, .34], fR: [-.18, .5, -.14], lf: .9}), KF(19, {fL: [.2, .16, .3], fR: [-.19, .4, -.56], lf: .6}), KF(20, {lf: 0})],
      blade: sweep([[1, 18, -34, -46, -44, .72, 190], [2, -40, -29, -68, -38, .78, 208], [3, -92, -20, -94, -30, .88, 214], [4, -118, -14, -108, -24, .95, 216], [9, -124, -12, -112, -22, .97, 218],
        [13, -128, -11, -115, -20, .98, 220], [15, -131, -9, -118, -18, .98, 222], [16, -138, -4, -122, -16, 1, 222], [17, -144, 0, -127, -12, 1, 222], [18, -145, -1, -127, -13, 1, 220], [19, -144, -5, -125, -18, .98, 218],
        [20, -140, -14, -118, -32, .96, 214], [21, -140, -14, -118, -32, .96, 214], [23, -136, -16, -114, -34, .92, 212], [25, -116, -22, -104, -38, .88, 206], [27, -74, -30, -88, -42, .86, 200], [29, -18, -34, -70, -44, .84, 192],
        [31, 26, -32, -52, -43, .77, 184], [34, 52, -30, -40, -42, .7, 180]]),
      hands: [KF(20, {hR: 'grip'}), KF(27, {hR: 'open'})],
      arm: [KF(2, {aR: [70, 8, .95]}), KF(4, {aR: [116, 4, .95]}), KF(9, {aR: [120, 3, .96]}), KF(13, {aR: [124, 2, .97]}), KF(15, {aR: [120, 4, .97]}), KF(17, {aR: [140, -4, 1]}), KF(18, {aR: [142, -4, 1]}), KF(20, {aR: G0.aR}),
        KF(21, {aR: G0.aR}), KF(24, {aR: [70, 0, .84]}), KF(28, {aR: [30, 12, .9]}), KF(34, {aR: ST2.aR})],
      knees: [KF(3.5, {kL: [1, 0, -.6], kR: [-.9, 0, -1]}), KF(15, {kL: [1, 0, -.6], kR: [-.9, 0, -1]}), KF(17, {kL: G0.kL, kR: G0.kR}), KF(23, {kL: G0.kL, kR: G0.kR}), KF(31, {kL: ST2.kL, kR: ST2.kR})],
      cloth: [KF(3, {hairS: .4, skW: -.2}), KF(10, {hairS: .05, skW: 0}), KF(17, {hairS: -.8, skW: 1}), KF(20, {hairS: -.2, skW: .3}), KF(21, {hairS: -.2, skW: .3}), KF(24, {hairS: .3, skW: -.2}), KF(32, {hairS: 0, skW: 0})],
    }, {eyes: .65, lag: {aR: .5}, src: 'v 247.00-247.60 (P-q; ref hr_grab_4fps 246.80-247.55): the far lilac glint, the lilac ghost lunge = the grab'},
      {on: [[0, 16], [20, 40]], steps: [['fR', 0, 2.6, -.42, -.42, .07], ['fL', 1.6, 4.4, .44, .52, .08], ['fR', 19, 20, -.2, -.8, 0], ['fL', 19, 20, .26, .64, 0], ['fR', 23.5, 27.5, -.25, .24, .08], ['fL', 27, 31, .25, -.2, .07]]});
  }
  {
    // q_air (P-q, v 247.8-258.2; ref hr_grab_4fps, p2_aerial_grab), 12-22f. From the grab both arms heave upward out of the lunge (throw 0); she rises with the
    // motion 2-10 (the module) in one whole turn to her left 2-9, the right leg flung out flat in it (the kick 4-6), then tucks: she hangs before the player, the knees high, the blade wound out at her upper right (reached at 7; cue +
    // lock 15). The diagonal beam cut from the hips 21-23 (beam 22), the legs opening. The blade is turned point down before her breast in both hands, the left
    // knee drawn up (29; cue + lock 31); the dive 34 (the module): the arms drive the blade down, the legs trail behind (hit 38), a low, heavy landing 40. The
    // blade swept back low at her left, the second leap 46; from the apex 52 she floats, the blade thrust up at the sky, the free arm spread, the right knee up
    // and out, swaying slowly (the purple star 62, lock 67); it whips down to point at the player, the body folding after it 72-74 (the pillar 74). She drops 78
    // (the module), lands 84, the P2 stance 94
    P2('q_air', 96, {
      hips: [KF(1, {pos: [0, -.3, -.17], rot: [-7, 0, 0]}), KF(2, {pos: [0, 0, -.1], rot: [3, 2, 0]}), KF(3, {pos: [0, .16, -.05], rot: [8, 6, 4]}), KF(5, {pos: [0, .26, -.02], rot: [4, 12, 17]}), KF(6.5, {pos: [0, .3, -.01], rot: [0, 20, 13]}),
        KF(8, {pos: [0, .34, 0], rot: [-4, 26, 9]}), KF(13, {pos: [0, .37, .01], rot: [-6, 29, 10]}), KF(19, {pos: [0, .41, .02], rot: [-9, 33, 11]}), KF(21, {pos: [0, .37, -.02], rot: [-11, 10, 3]}),
        KF(22, {pos: [0, .29, -.06], rot: [-14, -8, -5]}), KF(23, {pos: [0, .24, -.07], rot: [-14, -22, -9]}), KF(24.5, {pos: [0, .26, -.05], rot: [-10, -26, -9]}), KF(27, {pos: [0, .5, .01], rot: [-3, -9, -3]}),
        KF(30, {pos: [0, .74, .04], rot: [2, 7, 4]}), KF(33, {pos: [0, .81, .05], rot: [4, 9, 5]}), KF(34, {pos: [0, .8, .03], rot: [0, 7, 3]}), KF(35, {pos: [0, .69, -.03], rot: [-17, 0, 0]}),
        KF(36, {pos: [0, .49, -.09], rot: [-30, 0, 0]}), KF(37, {pos: [0, .22, -.1], rot: [-29, 0, 0]}), KF(38, {pos: [0, -.08, -.1], rot: [-19, 0, 0]}), KF(39, {pos: [0, -.38, -.1], rot: [-12, 2, 0]}),
        KF(40.5, {pos: [0, -.56, -.1], rot: [-11, 4, 0]}), KF(43, {pos: [0, -.44, -.05], rot: [-8, 0, 0]}), KF(46, {pos: [.03, -.56, .06], rot: [-9, -10, -2]}), KF(47, {pos: [0, -.16, .02], rot: [-4, -6, 0]}),
        KF(48, {pos: [0, .06, -.04], rot: [2, -4, 0]}), KF(50, {pos: [0, .26, -.03], rot: [5, -4, -2]}), KF(53, {pos: [.02, .34, 0], rot: [5, -5, -4]}), KF(58, {pos: [.04, .31, 0], rot: [4, -7, -5]}),
        KF(64, {pos: [.02, .37, .01], rot: [6, -3, -4]}), KF(70, {pos: [0, .42, .02], rot: [8, -4, -3]}), KF(72, {pos: [0, .4, 0], rot: [5, -4, -1]}), KF(73, {pos: [0, .33, -.04], rot: [-6, 0, 0]}),
        KF(74, {pos: [0, .24, -.07], rot: [-17, 6, 1]}), KF(75, {pos: [0, .2, -.07], rot: [-19, 8, 1]}), KF(78, {pos: [0, .24, -.04], rot: [-13, 6, 0]}), KF(82, {pos: [0, .06, -.02], rot: [-4, 3, 0]}),
        KF(83, {pos: [0, -.12, -.03], rot: [-4, 3, 0]}), KF(84, {pos: [0, -.36, -.04], rot: [-6, 4, 0]}), KF(85.5, {pos: [0, -.48, -.05], rot: [-8, 5, 0]}), KF(88, {pos: [0, -.38, -.03], rot: [-6, 4, 0]}),
        KF(94, {pos: ST2.pos, rot: ST2.rot})],
      chest: [KF(1, {tor: [2, -20, 0]}), KF(2, {tor: [14, -6, 2]}), KF(3, {tor: [18, 6, 4]}), KF(5, {tor: [12, 24, 7]}), KF(8, {tor: [3, 36, 8]}), KF(13, {tor: [0, 39, 8]}), KF(19, {tor: [-2, 43, 8]}), KF(21, {tor: [-6, 28, 4]}),
        KF(22, {tor: [-15, 0, -3]}), KF(23, {tor: [-19, -24, -8]}), KF(24, {tor: [-16, -31, -8]}), KF(26, {tor: [-6, -20, -5]}), KF(29, {tor: [-2, -3, -2]}), KF(32, {tor: [-2, -4, -5]}), KF(34, {tor: [-4, -7, -3]}),
        KF(36, {tor: [-4, 0, 0]}), KF(38, {tor: [-15, 2, 0]}), KF(40.5, {tor: [-23, 4, 0]}), KF(43, {tor: [-24, -4, 0]}), KF(46, {tor: [-28, -18, 0]}), KF(48, {tor: [6, -10, 2]}), KF(50, {tor: [13, -6, 8]}),
        KF(53, {tor: [10, -6, 12]}), KF(59, {tor: [8, -9, 13]}), KF(65, {tor: [11, -4, 12]}), KF(70, {tor: [15, -6, 11]}), KF(72, {tor: [13, -6, 8]}), KF(73, {tor: [-6, 2, 2]}), KF(74, {tor: [-24, 10, 0]}),
        KF(75, {tor: [-29, 13, 0]}), KF(78, {tor: [-21, 10, 0]}), KF(82, {tor: [-10, 6, 0]}), KF(84, {tor: [-20, 6, 0]}), KF(85.5, {tor: [-26, 6, 0]}), KF(94, {tor: ST2.tor})],
      head: [KF(2, {head: [4, 4, 0]}), KF(5, {head: [-4, -22, -6]}), KF(8, {head: [-6, -34, -10]}), KF(19, {head: [-2, -42, -12]}), KF(22, {head: [6, 0, 4]}), KF(24, {head: [8, 28, 9]}), KF(29, {head: [-8, 0, 0]}),
        KF(34, {head: [-10, 0, 0]}), KF(38, {head: [10, 0, 0]}), KF(41, {head: [20, -2, 0]}), KF(46, {head: [18, 22, 0]}), KF(50, {head: [-10, 6, 6]}), KF(53, {head: [-16, 8, 10]}), KF(62, {head: [-14, 10, 11]}),
        KF(70, {head: [-20, 8, 9]}), KF(73, {head: [-4, 0, 0]}), KF(74, {head: [16, -10, 0]}), KF(75.5, {head: [24, -14, 0]}), KF(78, {head: [18, -12, 0]}), KF(82, {head: [8, -8, 0]}), KF(85, {head: [18, -8, 0]}),
        KF(94, {head: ST2.head})],
      air: [KF(1, {lf: 0}), KF(2, {fL: [.17, .12, .3], fR: [-.18, .1, -.3], lf: .5}), KF(3, {fL: [.15, .1, .5], fR: [-.5, .6, -.05], lf: 1}), KF(4, {fL: [.16, .24, .36], fR: [-1.05, 1.24, -.28]}), KF(5, {fL: [.18, .42, .14], fR: [-1.18, 1.4, -.3]}), KF(6, {fL: [.21, .58, -.12], fR: [-1.05, 1.3, -.24]}), KF(7, {fL: [.25, .72, -.32], fR: [-.62, .96, -.04]}),
        KF(8, {fL: [.28, .84, -.46], fR: [-.28, .6, .1]}), KF(13, {fL: [.29, .86, -.48], fR: [-.3, .62, .12]}), KF(19, {fL: [.3, .9, -.5], fR: [-.31, .66, .14]}), KF(22, {fL: [.26, .5, .08], fR: [-.24, .5, -.02]}),
        KF(23.5, {fL: [.28, .26, .5], fR: [-.28, .68, -.44]}), KF(26, {fL: [.24, .26, .54], fR: [-.24, .56, -.06]}), KF(28, {fL: [.28, .5, .2], fR: [-.22, .5, .32]}), KF(30, {fL: [.34, .7, -.16], fR: [-.2, .42, .56]}),
        KF(33, {fL: [.36, .8, -.24], fR: [-.2, .46, .64]}), KF(34, {fL: [.34, .76, -.1], fR: [-.2, .48, .68]}), KF(35, {fL: [.26, .56, .28], fR: [-.19, .46, .68]}), KF(36, {fL: [.18, .34, .5], fR: [-.18, .44, .66]}),
        KF(37, {fL: [.2, .42, .2], fR: [-.2, .4, .5]}), KF(38, {fL: [.27, .2, -.26], fR: [-.28, .2, .34], lf: .5}), KF(39, {lf: 0}), KF(46, {lf: 0}), KF(47, {fL: [.2, .12, .02], fR: [-.2, .12, .2], lf: .6}),
        KF(48, {fL: [.14, .1, .2], fR: [-.16, .18, .12], lf: 1}), KF(50, {fL: [.11, .1, .18], fR: [-.13, .4, .02]}), KF(53, {fL: [.1, .12, .12], fR: [-.06, .6, -.08]}), KF(59, {fL: [.1, .13, .18], fR: [-.05, .56, -.06]}),
        KF(65, {fL: [.1, .12, .13], fR: [-.06, .64, -.1]}), KF(71, {fL: [.11, .16, .26], fR: [-.1, .7, -.1]}), KF(73, {fL: [.14, .34, .3], fR: [-.2, .7, -.4]}), KF(74.5, {fL: [.18, .4, .5], fR: [-.22, .74, -.5]}),
        KF(78, {fL: [.2, .36, .4], fR: [-.22, .6, -.36]}), KF(81, {fL: [.24, .16, .04], fR: [-.24, .24, .08], lf: .9}), KF(82, {fL: [.27, .12, -.14], fR: [-.27, .12, .2], lf: .6}), KF(83, {lf: 0})],
      blade: sweep([[1, -128, 24, -106, -8, .96, 210], [2, -108, 68, -86, 26, .96, 204], [3, -70, 77, -52, 26, .96, 194], [4, -8, 74, -4, 10, .98, 176], [5, 48, 67, 34, 0, .96, 164], [6, 76, 57, 52, -7, .94, 154],
        [7, 86, 51, 62, -11, .92, 148], [8, 88, 50, 65, -13, .92, 145], [13, 89, 50, 66, -13, .93, 142], [19, 90, 50, 67, -13, .95, 140], [20, 87, 50, 66, -10, .95, 140], [21, 60, 44, 56, -2, .96], [22, 8, 9, 16, -4, 1],
        [23, -46, -30, -34, -26, 1.02], [24, -92, -40, -78, -34, 1.02, 160], [25, -104, -46, -88, -24, 1, 176, {rh: 0}], [26, -94, -58, -68, -16, .94, 190], [27, -66, -68, -42, -22, .82, 194, {rh: 0}],
        [28, -26, -74, -14, -34, .7, 186, {rh: .6}], [29, -4, -77, -2, -40, .64, 181, {rh: 1}], [32, 0, -80, 0, -40, .62, 180], [33, 0, -80, 0, -38, .62, 180], [34, 0, -78, 0, -32, .66, 180], [35, 0, -70, 0, -22, .78, 180],
        [36, 0, -57, 0, -20, .7, 180], [37, 0, -45, 0, -20, .88, 180], [38, 0, -36, 0, -19, 1.1, 180], [39, 0, -30, 0, -18, 1.06, 180], [40, 0, -26, 0, -16, 1.03, 180, {rh: 1}], [41, -1, -25, -2, -16, 1.02, 180, {rh: .7}],
        [42, -5, -27, -9, -17, 1, 180, {rh: .1}], [43, -20, -30, -26, -20, 1, 182, {rh: 0}], [44, -46, -34, -50, -24, 1.03, 188], [45, -78, -32, -76, -32, 1, 196], [46, -94, -26, -92, -27, .99, 204],
        [47, -76, 6, -72, -10, 1, 204], [48, -66, 36, -62, 10, 1, 200], [49, -72, 57, -68, 30, .99, 197], [50, -84, 69, -80, 46, .98, 195], [51, -91, 75, -84, 54, .97, 194], [52, -92, 77, -82, 57, .96, 194],
        [58, -96, 77, -80, 58, .96, 196], [65, -84, 79, -74, 58, .96, 192], [70, -96, 80, -74, 58, .96, 194], [71, -90, 79, -72, 56, .97, 192], [72, -46, 66, -50, 38, 1.04, 186], [73, -10, 28, -18, 14, 1.06, 181],
        [74, 0, -32, 0, -16, 1, 180], [75, 3, -52, 3, -30, .98, 180], [76, 5, -52, 4, -32, .94, 180], [78, 8, -46, -2, -32, .88, 180], [81, 16, -37, -16, -31, .92, 180], [84, 26, -33, -32, -29, .96, 180],
        [86, 32, -32, -36, -31, .97, 180], [89, 43, -31, -39, -37, .87, 180], [94, 52, -30, -40, -42, .7, 180]]),
      hands: [KF(1, {hR: 'open'}), KF(28, {hR: 'grip'}), KF(42, {hR: 'open'})],
      arm: [KF(1, {aR: [142, -2, .96]}), KF(2, {aR: [144, 40, 1]}), KF(3, {aR: [142, 50, .99]}), KF(5, {aR: [100, 40, .97]}), KF(8, {aR: [50, 8, .97]}), KF(19, {aR: [42, 6, .97]}), KF(22, {aR: [0, 50, .97]}),
        KF(24, {aR: [-42, 66, .97]}), KF(26, {aR: [50, 40, .98]}), KF(27, {aR: [84, 12, 1]}), KF(28, {aR: [84, -28, .98]}), KF(39, {aR: [90, 6, .96]}), KF(41, {aR: [84, 24, .96]}), KF(43, {aR: [40, 52, .97]}),
        KF(46, {aR: [-40, 40, .97]}), KF(48, {aR: [40, 50, .97]}), KF(50, {aR: [30, 82, .97]}), KF(53, {aR: [4, 90, .98]}), KF(59, {aR: [-6, 94, .98]}), KF(66, {aR: [6, 88, .98]}), KF(71, {aR: [24, 92, .98]}),
        KF(74.5, {aR: [-40, 60, .97]}), KF(78, {aR: [-30, 66, .97]}), KF(83, {aR: [20, 84, .97]}), KF(86, {aR: [14, 54, .97]}), KF(94, {aR: ST2.aR})],
      knees: [KF(3, {kL: [.2, 0, -1], kR: [-.2, 0, -1]}), KF(26, {kL: [.2, 0, -1]}), KF(30, {kL: [.8, 0, -1]}), KF(34, {kL: [.8, 0, -1]}), KF(37, {kL: [.2, 0, -1], kR: [-.2, 0, -1]}), KF(39, {kL: [.8, 0, -1], kR: [-1, 0, -.8]}),
        KF(46, {kL: [.6, 0, -1], kR: [-.7, 0, -1]}), KF(48, {kL: [.2, 0, -1], kR: [-.4, 0, -1]}), KF(52, {kL: [.2, 0, -1], kR: [-1, 0, -.45]}), KF(71, {kL: [.2, 0, -1], kR: [-1, 0, -.45]}),
        KF(74, {kL: [.2, 0, -1], kR: [-.4, 0, -1]}), KF(81, {kL: [.2, 0, -1], kR: [-.2, 0, -1]}), KF(84, {kL: [.6, 0, -1], kR: [-.8, 0, -1]}), KF(87, {kL: [.6, 0, -1], kR: [-.8, 0, -1]}), KF(94, {kL: ST2.kL, kR: ST2.kR})],
      cloth: [KF(1, {hairS: .3, skW: 0}), KF(3, {hairS: -.7, skW: .6}), KF(9, {hairS: .2, skW: -.2}), KF(17, {hairS: .1, skW: 0}), KF(23, {hairS: -.4, skW: .4}), KF(29, {hairS: .3, skW: -.2}), KF(36, {hairS: .8, skW: -.7}),
        KF(41, {hairS: -.3, skW: .3}), KF(46, {hairS: .1, skW: 0}), KF(49, {hairS: -.6, skW: .5}), KF(55, {hairS: .2, skW: -.1}), KF(62, {hairS: -.1, skW: .1}), KF(69, {hairS: .1, skW: 0}), KF(74, {hairS: -.4, skW: .4}),
        KF(81, {hairS: .7, skW: -.6}), KF(86, {hairS: -.2, skW: .2}), KF(94, {hairS: 0, skW: 0})],
    }, {from: G0, to: ST2, lag: {aR: 1}, blend: 2, spin: [[0, 0], [1, 0], [2, -14], [3, -62], [4, -132], [5, -206], [6, -274], [7, -326], [8, -352], [9, -360], [96, -360]],
      src: 'v 247.8-258.2 (P-q; ref hr_grab_4fps 247.80-257.80): the throw upward, the diagonal beam 252.80, the dive 254.00, she floats high 256.4, the pillar 257.40'},
      {on: [[0, 1], [39, 46], [83, 96]], steps: [['fL', 0, 2.4, .2, .1, .12], ['fL', 38, 39, .3, -.4, 0], ['fR', 38, 39, -.32, .3, 0], ['fR', 42.6, 45, -.26, .22, .05], ['fL', 82, 83, .27, -.26, 0], ['fR', 82, 83, -.27, .26, 0],
        ['fR', 88, 91, -.25, .24, .05], ['fL', 90, 93, .25, -.2, .05]],
        gaze: [[0, -3, .65], [2, 6, .3], [5, -26, .7], [8, -32, .8], [19, -36, .8], [33, -36, .8], [36, -26, .7], [40, -8, .6], [46, -4, .6], [50, -20, .7], [53, -28, .8], [70, -32, .8], [75, -34, .8], [80, -20, .7], [85, -5, .6],
          [96, -3, .6]]});
  }
}
// ---- the cinematic placeholder (S2b replaces it with tools/scarlet_cine.mjs): every cine clip holds a static pose with the
// contract's length and events; the looks keyed where the plan's table says (hat / sword / scabbard / face) -----------------------
const P = (name, pose, extra = {}) => ({name, keys: [K(0, pose), K(1, pose)], placeholder: true, note: 'placeholder (S2b: tools/scarlet_cine.mjs)', ...extra});
// HR rebuild (hr_design §4.1): the cinematic clips of the new contract (the three lead-ins replace sq1 / lead_down / lead_stand).
// build_scarlet_rig.mjs uses an entry while scarlet_cine.mjs (lane H2c) does not author that clip at the contract's length.
export const CINE_PLACEHOLDER = [
  P('intro', H_POSE),
  P('intro_end', ST),
  P('cs1', {...ST, ...CROUCH}),
  P('lead60', ST),
  P('lead5', ST),
  P('lead_re', ST),
  P('repel', LOCK),
  P('ending', H_POSE),
];
// ---- export --------------------------------------------------------------------------------------------------------------------
export const CLIPS = clips;
const phaseOf = (cl, x) => (cl.loop ? x / cl.len : x / 40) % 1;
export const accumulate = (c, defaults = DEFAULT_POSE) => { const ks = accumulateLib(c, defaults); if (c.flow) ks.tracks = tracksOf(c, defaults); return ks; };
export const sampleClip = (c, t, ks, defaults = DEFAULT_POSE) => (ks.tracks ? sampleFlow(c, t, ks, defaults)
  : sampleLib(c, t, ks, {defaults, discrete: DISCRETE, phase: phaseOf}));
// the tracks of a flow clip: channel -> [{t, v, m0, m1}] (m0 / m1: the slope per tick at the key on its left / right side)
function tracksOf(c, defaults) {
  const len = c.keys[c.keys.length - 1][0], loop = !!c.loop, out = {};
  for (const ch of Object.keys(defaults)) {
    if (DISCRETE.includes(ch) || typeof defaults[ch] === 'string') continue;
    const ks = [];
    for (const [t, pose, ease, own] of c.keys) if (pose[ch] !== undefined) ks.push({t, v: pose[ch], e: (own && own[ch]) || ease || 'c'});
    if (!ks.length || ks[0].t > 0) ks.unshift({t: 0, v: defaults[ch], e: 'c'});
    if (ks[ks.length - 1].t < len) ks.push({t: len, v: ks[ks.length - 1].v, e: 'c'});
    const n = ks.length, arr = Array.isArray(defaults[ch]), dim = arr ? defaults[ch].length : 1, get = (k, i) => (arr ? ks[k].v[i] : ks[k].v);
    for (const k of ks) { k.a = new Array(dim).fill(0); k.b = new Array(dim).fill(0); }
    for (let i = 0; i < dim; i++) {
      const h = [], d = [];
      for (let k = 1; k < n; k++) { h.push(ks[k].t - ks[k - 1].t); d.push((get(k, i) - get(k - 1, i)) / h[k - 1]); }
      // the slopes an explicit ease prescribes at the two ends of its segment
      const L = new Array(n).fill(null), R = new Array(n).fill(null);   // L[k]: slope arriving at key k, R[k]: slope leaving key k
      for (let k = 1; k < n; k++) {
        const e = ks[k].e, D = d[k - 1];
        if (e === 'i') { R[k - 1] = 0; L[k] = 2 * D; } else if (e === 'o') { R[k - 1] = 2 * D; L[k] = 0; } else if (e === 'l') { R[k - 1] = D; L[k] = D; } else if (e === 'io') { R[k - 1] = 0; L[k] = 0; }
      }
      const pchip = (h0, d0, h1, d1) => (d0 * d1 <= 0 ? 0 : (h0 + h1) * 3 / ((2 * h1 + h0) / d0 + (h1 + 2 * h0) / d1));
      const fit = (m, D) => (D === 0 || m * D <= 0 ? 0 : Math.sign(D) * Math.min(Math.abs(m), 3 * Math.abs(D)));   // (the monotone limit)
      for (let k = 0; k < n; k++) {
        const wrap = loop && (k === 0 || k === n - 1);
        const kl = wrap ? n - 2 : k - 1, kr = wrap ? 0 : k;             // the segments on its left / right
        const dl = kl >= 0 ? d[kl] : null, dr = kr < n - 1 ? d[kr] : null;
        const el = wrap ? L[n - 1] : L[k], er = wrap ? R[0] : R[k];
        const free = dl == null || dr == null ? 0 : pchip(h[kl], dl, h[kr], dr);
        // a smooth segment takes over the speed its neighbour prescribes at the shared key, within its own monotone limit
        ks[k].a[i] = el != null ? el : er != null && dl != null ? fit(er, dl) : free;
        ks[k].b[i] = er != null ? er : el != null && dr != null ? fit(el, dr) : free;
      }
    }
    out[ch] = ks;
  }
  return out;
}
function trackAt(ks, t) {
  const n = ks.length, arr = Array.isArray(ks[0].v);
  if (t <= ks[0].t) return arr ? [...ks[0].v] : ks[0].v;
  if (t >= ks[n - 1].t) return arr ? [...ks[n - 1].v] : ks[n - 1].v;
  let k = 1; while (ks[k].t < t) k++;
  const a = ks[k - 1], b = ks[k], h = b.t - a.t, u = (t - a.t) / h, u2 = u * u, u3 = u2 * u;
  const h00 = 2 * u3 - 3 * u2 + 1, h10 = u3 - 2 * u2 + u, h01 = -2 * u3 + 3 * u2, h11 = u3 - u2;
  const f = (x, y, m0, m1) => h00 * x + h10 * h * m0 + h01 * y + h11 * h * m1;
  return arr ? a.v.map((x, i) => f(x, b.v[i], a.b[i], b.a[i])) : f(a.v, b.v, a.b[0], b.a[0]);
}
// the head's pose relative to the chest that keeps it level and facing the player (extra.eyes)
const EYES_MAX = 62, EYES_LOST = 130, EYES_PITCH = -3;
function eyesOn(o, w) {
  const C = mul(mul(q([0, o.rot[1], 0]), q([o.rot[0], 0, o.rot[2]])), q(o.tor)), iC = [-C[0], -C[1], -C[2], C[3]];
  let H = mul(iC, q([EYES_PITCH, 0, 0])); if (H[3] < 0) H = H.map(v => -v);
  const a = 2 * Math.acos(Math.min(1, H[3])) / DEG, k = w * (1 - smoothK(EYES_MAX + 20, EYES_LOST, a));
  if (k <= 0) return o.head;
  if (a > EYES_MAX) H = slerp([0, 0, 0, 1], H, EYES_MAX / a);
  const Q = slerp(q(o.head), H, k), X = rotQ(Q, [1, 0, 0]), Y = rotQ(Q, [0, 1, 0]), Z = rotQ(Q, [0, 0, 1]);     // (the columns of Rz Ry Rx)
  return [Math.atan2(Y[2], Z[2]) / DEG, Math.asin(Math.max(-1, Math.min(1, -X[2]))) / DEG, Math.atan2(X[1], X[0]) / DEG];
}
const curveOf = v => (typeof v === 'number' ? null : tracksOf({keys: v.map(([t, x, e]) => KF(t, {x}, e))}, {x: v[0][1]}).x);
function sampleFlow(c, t, ks, defaults) {
  const len = c.keys[c.keys.length - 1][0], loop = !!c.loop, o = {};
  let acc = ks[0].p;
  for (const k of ks) if (k.tick <= t + 1e-9) acc = k.p;
  for (const ch of Object.keys(defaults)) {
    const tr = ks.tracks[ch];
    if (!tr) { o[ch] = acc[ch]; continue; }
    const L = c.lag?.[ch] || 0;
    let x = t;
    if (L) x = loop ? ((t - L) % len + len) % len : t - L * Math.min(1, t / (2 * L + 1), Math.max(0, len - t) / (2 * L + 1));
    o[ch] = trackAt(tr, x);
    const A = c.live?.[ch];
    if (A != null) {
      const per = c.live.per || 20, w = loop ? 1 : Math.min(1, t / 5, Math.max(0, len - t) / 5), s = w * Math.sin(2 * Math.PI * t / per);
      o[ch] = Array.isArray(o[ch]) ? o[ch].map((v, i) => v + (A[i] || 0) * s) : o[ch] + A * s;
    }
  }
  if (c.frame === 'clip') {
    const y = o.rot[1] * DEG, C = Math.cos(y), S = Math.sin(y);
    for (const [ch, s] of [['fL', 1], ['fR', -1]]) {
      let [x, h, z] = o[ch];
      if (c.soles === 'floor') { x += s * HIP_SRC * (1 - C) - o.pos[0]; z += s * HIP_SRC * S - o.pos[2]; }
      o[ch] = [x * C - z * S, h, x * S + z * C];
    }
    o.cB -= o.rot[1]; o.gB -= o.rot[1];
  }
  if (c.spin) o.rot = [o.rot[0], o.rot[1] + trackAt(ks.spin ??= curveOf(c.spin), t), o.rot[2]];
  if (c.eyes) { const w = typeof c.eyes === 'number' ? c.eyes : trackAt(ks.eyes ??= curveOf(c.eyes), t); if (w > 0) o.head = eyesOn(o, w); }
  return {...o, ph: phaseOf(c, Math.max(0, t))};
}
export const restPose = () => ({...structuredClone(DEFAULT_POSE), ph: 0});
