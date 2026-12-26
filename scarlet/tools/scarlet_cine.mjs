// The 9 cinematic clips of the 홍련 (Scarlet) rig, rebuilt for the 11-11 cutscenes (OWNER: lane H2c; contract
// tools/dev/plan/combat/hr_design.md §3 (the shot tables), §4.1 (names, lengths, event ticks, hand-over poses), §4.3 (contacts), §8).
// tools/build_scarlet_rig.mjs imports it: CLIPS (the nine clip objects), CONTRACT (the §4.1 table this file is authored to: the
// builder cross-checks it against api.py and, until H1's api.py carries it, builds to it), ROOTS / rootAt (her root in the stage
// frame per sequence tick, as §3 moves her: what the poses are choreographed to), CONTACTS (§4.3, her side: a build gate) and
// SEQ_OF. The builder writes her points per clip tick in the stage frame to tools/dev/sim/hr/cine/her_tracks.json (for
// test_contact.py and the shot renders). Format, pose channels and helpers: tools/scarlet_rig_api.md §5-§6, tools/scarlet_pose.mjs.
//
// Root motion is never in a clip: the sequences (H2's tools/mboss_scarlet/seq.py) move and turn the body (mboss/mv/glide|leap, rig
// face/*); the clips pose her about the anchor, time their motion to the contract events and key the hat / sword / scabbard / face /
// hands / cup / bottle states at their own ticks. Walks are walks in place whose planted foot travels back at the body's glide
// speed. Hand-overs (§4.1): intro 1758 = intro_end 0 (crouched from the landing, hat low); intro_end 172 = idle; cs1 755 = lead60 0
// (rising from the post-slash crouch); lead60 / lead5 / lead_re end in g_brim's hold (g_tell starts from it); repel 0 = g_dive's
// last pose (head down, blade down); repel 129 and ending 0 are two pictures (the kick's flash, then a cut under the seam's white);
// repel 140 = idle2; last 0-4 = repel 0 (a finger's breadth over), last 134-140 = ending 0, exact but for the smile; ending 1418 = the bow of
// the hat tip, held under the fade to black.
//
// Native keys: the clips of this rig are authored on S2a's 2.55-b skeleton and retargeted per sample (scarlet_retarget.mjs). The
// contacts are points in blocks, so the helpers below write channels that land on native targets after the retarget: nP (the
// pelvis offset), nF (a sole), nH (a planted hand), blade() (the sword's grip point and direction in the rig frame; `gN 1` tells
// the retarget that gD is already native).
import {K, B, SW, ST, ST2, CROUCH, LOW, AIR, LOCK, DOWN, H_POSE, DEFAULT_POSE, F_ST, F_WIDE, F_LUNGE, F_TOG} from './scarlet_clips.mjs';
import {hipDirChannels, bladeChannels, S_LEG, K_ARC, HAT_REST} from './scarlet_retarget.mjs';
import {SK, HIP_Y, bladeQ} from './scarlet_pose.mjs';
import {q as quat} from './mboss_rig_math.mjs';

const DEG = Math.PI / 180;
// a flip about her centre of mass (c b above the pelvis pivot): the pelvis offset keeping it in place at pitch pt; y0 lifts it
const flipPos = (pt, c = .5, y0 = 0) => [0, +(y0 + c * (1 - Math.cos(pt * DEG))).toFixed(3), +(-c * Math.sin(pt * DEG)).toFixed(3)];
// the clips' base pose: DEFAULT_POSE + gN (0: gD in S2a units, retargeted; 1: gD native, blocks)
// (round W: lipL / botW / botH = the bottle at her lips, scarlet_pose.mjs; 0 everywhere but the CS1 drink)
const BASE = {...DEFAULT_POSE, gN: 0, lipL: 0, botW: 0, botH: 0, botS: 1};
const FULL = p => ({...BASE, ...p});               // a key that resets every channel (hand-over poses)

// ---- the contract (hr_design.md §4.1; 'end' = the length) ----------------------------------------------------------------------
export const CONTRACT = {
  intro: {len: 1758, events: {l1: 460, take_bottle: 537, l2: 553, pour: 567, bottle_down: 645, l3: 690, raise: 709, l4: 786, drink: 881, l5: 995,
    cup_down: 1005, grip: 1066, glint: 1074, stand: 1108, turn: 1138, l6: 1182, l7: 1265, smile: 1271, l8: 1365, off_rock: 1466, l9: 1466, walk: 1478, l10: 1567,
    stop: 1598, tip: 1640, crouch: 1679, leap: 1690, land: 1730}},
  intro_end: {len: 172, events: {l11: 6, brim: 44, smile: 62, draw: 68, stance: 92, music: 132}},
  cs1: {len: 755, events: {lunge: 6, lock: 10, push: 30, leap: 34, land: 50, l13: 110, sheathe: 235, bottle: 251, l14: 267,
    smile: 315, raise: 335, offer: 439, drink: 493, props_off: 535, wipe: 541, l15: 621, recolour: 661, l16: 669, slash: 685, music: 741}},
  lead60: {len: 56, events: {rise: 0, stand: 20, brim: 40}},
  lead5: {len: 116, events: {stagger: 0, back: 8, refill: 60, glow: 84, brim: 100}},
  lead_re: {len: 60, events: {refill: 10, brim: 44}},
  repel: {len: 140, events: {lock: 0, heave: 22, wide: 26, grab: 36, strike: 49, cut1: 56, cut2: 62, hook: 70, throw: 78, over: 88, land: 101,
    float: 118, kick: 129, feet: 137}},
  ending: {len: 1418, events: {cut_in: 12, up: 24, raise: 28, lunge: 50, lock: 56, burst: 70, shove: 80, wheel: 94, run: 150, clash: 190, rise: 206,
    a1: 228, a2: 262, a3: 286, a4: 298, off: 306, land: 334, scab_up: 388, swing: 398, l17: 420, sheathe: 426, sheathed: 452, l18: 494, music: 631,
    l19: 643, head_down: 655, turn: 665, l20: 731, look_back: 775, hand: 815, l21: 936, gaze: 1016, pivot: 1118, l22: 1128, walk: 1140, stop: 1200,
    gesture: 1206, brim: 1262, l23: 1276, eyes: 1286, pull: 1336, open: 1406}},
  last: {len: 140, events: {burst: 7, coil: 24, top: 30, rush: 33, lotus: 37, real: 46, scatter: 50, halt: 58, take: 62, knock: 68, whirl: 72, bow: 76, lunge: 78, mouth: 80, slide: 84,
    click: 88, turn: 94, cut: 97, fling: 103, knee: 110, throw: 116, catch: 122, hip: 127, draw: 128, low: 132}},
};
const E = Object.fromEntries(Object.entries(CONTRACT).map(([n, c]) => [n, {...c.events, end: c.len}]));

// ---- her shadows: {name: [clip, tick]}, her whole figure in the pose of that tick as one item (build_scarlet_rig.mjs writeShadow -> items/mboss/scarlet/sh/<name>)
export const SHADOWS = {
  cut: ['repel', 0],                                                // the strike all eight end in: her blade on the guard
  leap: ['g_leap', 2], rise: ['g_rise', 2], vert: ['g_vert', 2], wrap: ['g_wrap', 0], ring: ['g_ring', 0], dome: ['g_dome', 0], cross: ['g_x', 0], air: ['g_leap', 7],   // as they rise
  cross4: ['g_x', 4], vert4: ['g_vert', 4], cross2: ['g_x', 2],     // low, before the rush
  fly: ['ending', 82],                                              // struck off
};

// ---- her root in the stage frame (hr_design.md §3: ST(r, u, f), origin = the avatar's feet, f toward her, r to the actor's right) --
// What the poses are choreographed to: the sequence moves her (mv/glide: linear over its ticks; mv/leap: + a parabola of apex h at
// mid-move; a move started at #sq a over n ticks stands at (s - a) / n at #sq s). yaw 0 faces +f, 180 faces the actor.
// [t0, t1, from, to, h, yaw0, yaw1]: #sq ticks; a row holds its end until the next one starts.
const R = (t0, t1, from, to = from, h = 0, y0 = 180, y1 = y0) => ({t0, t1, from, to, h, y0, y1});
// (HF-B, HB-01) the throw's root arc (= seq.py `toss`, leap h in tenths): low, so her body goes over the actor's shoulder, not over
// its head (her pelvis rides THROW.P, the actor's hands hold her sword forearm on THROW.G)
export const THROW_H = 0;
// (round Y, lane YC: y_brief "YC" 2 - the user: the two approaching each other to cross blades were too slow, no tension) the
// ending's approach E4 on its old clock (run 150 .. clash 190): the standoff from 150, the coil from E4.coil, the burst
// E4.dash .. E4.stop (her root 11 -> 4.75, the actor's 0 -> 2.5), the hard stop, the cut at 190. The same numbers are in
// tools/mboss_scarlet/seq.py (E4_COIL / E4_DASH / E4_STOP) and tools/player_motion/cine/clips.mjs (E4T).
export const E4 = {coil: 174, dash: 181, stop: 187};
export const ROOTS = {
  // CS0 (§3.1): seated at f 20.73 facing the moon; turned to the actor 1138-1178; walks 1478-1598 to f 13.5; the leap 1690-1730 to 6.5
  intro: [R(0, 1138, [0, 0, 20.73], undefined, 0, 0), R(1138, 1178, [0, 0, 20.73], undefined, 0, 0, 180), R(1178, 1478, [0, 0, 20.73]),
    R(1478, 1598, [0, 0, 20.73], [0, 0, 13.5]), R(1690, 1730, [0, 0, 13.5], [0, 0, 6.5], 10), R(1730, 1930, [0, 0, 6.5])],
  // CS1 (§3.2): f 9.0; the lunge 6-10 to 1.5; the leap back 34-50 (apex 1.2) to 9.0; her mark changes under the cuts 84, 180, 255, 311 (seq.py CS1_MARKS)
  cs1: [R(0, 6, [0, 0, 9]), R(6, 10, [0, 0, 9], [0, 0, 2.25]), R(34, 50, [0, 0, 2.25], [0, 0, 9], 1.2), R(50, 84, [0, 0, 9]), R(84, 180, [0, 0, 2.8]),
    R(180, 255, [0, 0, 9]), R(255, 311, [0, 0, 6.5]), R(311, 755, [0, 0, 9])],
  // the repel (§3.4): on the floor at f 1.95, where the lunge of g_dive ends; yanked in to 1.1 (30-36); staggers to 1.2 (56-64); thrown 78-101 over
  // the actor's shoulder (apex THROW_H; her pelvis rides its own path over the shoulder) to 3.0; kicked 129:
  // slides to 8.0 by 135, on to 9.0 by 140 (at 5 % the sequence ends at 129: the ending)
  repel: [R(0, 6, [0, 0, 1.95]), R(30, 36, [0, 0, 1.95], [0, 0, 1.1]), R(56, 64, [0, 0, 1.1], [0, 0, 1.2]), R(78, 101, [0, 0, 1.2], [0, 0, 3], THROW_H),
    R(129, 135, [0, 0, 3], [0, 0, 8]), R(135, 140, [0, 0, 8], [0, 0, 9])],
  // the ending (§3.5; ST, from E8 = 338 on ST2 with her landing mark 9.0 b ahead; = lane H2's seq.py moves): placed on her back at
  // 4.8 at tick 0 (under the seam's white); up to 5.2 (6-22); the lunge to 3.5 (50-54: at the graze tick 52 she is half way, 4.35);
  // shoved to 6.6 (80-86); springs back to 11 (116-136, apex 1.2); round Y: stands off at 11 (150-180), then covers the 6.25 b to
  // 4.75 in one burst (E4.dash-E4.stop = 181-187, 1.04 b/t; was a run of 38 t at 0.16 b/t); round W: the exchange on the ground
  // (the aerial duel is gone): a step in to 4.35 for the overhead (254-262) and back (266-274); pushed off to 5.3 (304-310); a low
  // spring back 314-334 (apex 1.0) to the mark 9.0; turned away 665-715, back to the actor 1118-1140; walks in 1140-1200 to 4.5
  ending: [R(0, 12, [0, 0, 4.7]), R(12, 19, [0, 0, 4.7], [0, 0, 2.9]), R(24, 32, [0, 0, 2.9], [0, 0, 4.1], .4), R(50, 54, [0, 0, 4.1], [0, 0, 3.5]), R(80, 90, [0, 0, 3.5], [0, 0, 7.2], .5),
    R(110, 122, [0, 0, 23]), R(122, 146, [0, 0, 23], [0, 0, 13.4]), R(150, 174, [0, 0, 20.6], [0, 0, 11]), R(E4.dash, E4.stop, [0, 0, 11], [0, 0, 4.75]),
    R(206, 306, [0, 6.5, 4.75]), R(306, 334, [0, 5.5, 4.75], [0, 0, 10.5], 2.4), R(378, 665, [0, 0, 9]),
    R(665, 715, [0, 0, 9], undefined, 0, 180, 360), R(715, 908, [0, 0, 9], undefined, 0, 0), R(908, 936, [2.2, 0, 3], [2.2, 0, 4.9], 0, 0), R(1118, 1140, [0, 0, 9], undefined, 0, 0, 180),
    R(1140, 1200, [0, 0, 9], [0, 0, 4.5]), R(1200, 1418, [0, 0, 4.5])],
  // the last one before the ending (`last`; ST = the ending's): her cut on his guard at 11.95 (he stands at 10, the heart of the flower); away 7-50; thrown
  // out of the flower 50-53 and, over the picture cut at 53, on to a dead stop at 58 (4.7); whirls round 72-76; the thrust 77-80 into her own scabbard, the
  // last half block 84-88; her sword torn away 94-96; struck 97 (snapped to 2.2 at 98), hurled back on her feet 102-108 to 4.7 = her place in the ending's first picture
  last: [R(0, 7, [0, 0, 11.95]), R(35, 50, [0, 0, 8.05], undefined, 0, 0), R(50, 53, [0, 0, 8.05], [-.2, 0, 6.3], 0, 0), R(53, 55, [-.2, 0, 6.3], [-.2, 0, 5.3], 0, 0),
    R(55, 58, [-.2, 0, 5.3], [-.2, 0, 4.7], 0, 0), R(58, 72, [-.2, 0, 4.7], undefined, 0, 0), R(72, 76, [-.2, 0, 4.7], undefined, 0, 0, 180), R(76, 77, [-.2, 0, 4.7]),
    R(77, 78, [-.2, 0, 4.7], [-.17, 0, 3.75]), R(78, 79, [-.17, 0, 3.75], [-.14, 0, 3.1]), R(79, 80, [-.14, 0, 3.1], [-.12, 0, 2.54]), R(80, 84, [-.12, 0, 2.54]),
    R(84, 85, [-.12, 0, 2.54], [-.12, 0, 2.5]), R(85, 86, [-.12, 0, 2.5], [-.12, 0, 2.4]), R(86, 87, [-.12, 0, 2.4], [-.12, 0, 2.24]), R(87, 88, [-.12, 0, 2.24], [-.12, 0, 2.04]),
    R(88, 94, [-.12, 0, 2.04]), R(94, 96, [-.12, 0, 2.04], [-.12, 0, 1.98]), R(96, 97, [-.12, 0, 1.98], [-.1, 0, 2]), R(98, 102, [-.1, 0, 2.2]),
    R(102, 103, [-.1, 0, 2.2], [-.09, 0, 3]), R(103, 104, [-.09, 0, 3], [-.07, 0, 3.7]), R(104, 105, [-.07, 0, 3.7], [-.05, 0, 4.15]), R(105, 106, [-.05, 0, 4.15], [-.03, 0, 4.45]),
    R(106, 107, [-.03, 0, 4.45], [-.01, 0, 4.62]), R(107, 108, [-.01, 0, 4.62], [0, 0, 4.7]), R(108, 140, [0, 0, 4.7])],
};
// the sequence and the #sq tick of each clip's tick 0 (the lead-ins are not staged: the fight is open there)
export const SEQ_OF = {intro: {seq: 'intro', t0: 0}, intro_end: {seq: 'intro', t0: 1758}, cs1: {seq: 'cs1', t0: 0}, repel: {seq: 'repel', t0: 0},
  ending: {seq: 'ending', t0: 0}, last: {seq: 'last', t0: 0}};
export function rootAt(clip, t) {
  const s = SEQ_OF[clip]; if (!s) return null;
  const rows = ROOTS[s.seq], T = s.t0 + t;
  let r = rows[0];
  for (const x of rows) if (T >= x.t0) r = x;
  const u = Math.max(0, Math.min(1, (T - r.t0) / Math.max(1, r.t1 - r.t0)));
  const p = r.from.map((a, i) => a + (r.to[i] - a) * u);
  p[1] += 4 * r.h * u * (1 - u);
  return {p, yaw: r.y0 + (r.y1 - r.y0) * u};
}
// stage <-> rig for a root (rig frame: +X her left, +Y up, -Z forward)
const toRig = (Rt, S) => { const a = Rt.yaw * DEG, c = Math.cos(a), s = Math.sin(a), dr = S[0] - Rt.p[0], df = S[2] - Rt.p[2]; return [-dr * c + df * s, S[1] - Rt.p[1], -dr * s - df * c]; };
const rigOf = (clip, t, S) => toRig(rootAt(clip, t), S);

// ---- the contacts (hr_design.md §4.3; her side; tolerance 0.08 b for blades, 0.12 b for hands, feet and her body) -----------------
export const TOL = {blade: .08, body: .12};
// (round W, lane WC: w_brief §4.5 / §4.6) the locks a swordfighter's distance apart (her root 1.3 b beyond K, the actor's hilt 0.55 b
// before it: the torsos >= 1.2 b apart, test_contact.py GAP), and the exchange on the ground instead of the aerial duel (KA1-KA4)
const KP = {K1: [0, 1.45, .95], KR: [0, 1.55, .65], KW: [.15, 1.95, .85], KH: [0, 2.2, 1.1], KS: [.2, 1.5, 1.6], KT1: [.28, 1.4, 2.0], KT2: [0, .25, 3], KK: [-.02, 1.24, 1.84],
  KG: [0, 2.05, 2.95], KE2: [0, 1.5, 2.2], KL2: [.14, 1.64, 2.3], KL3: [-.1, 1.42, 2.14], KL4: [.1, 1.3, 2.26], KL5: [0, 1.52, 2.2], KE5: [0, 1.5, 3.45],
  KA1: [0, 7.95, 3.5], KA2: [0, 8.35, 3.3], KA3: [0, 7.75, 3.5], KA4: [0, 8.0, 3.45], KA5: [.05, 7.9, 3.45],
  KF1: [0, 1.55, 10.65], KF2: [0, 1, 1.31], KF3: [0, 1, .81], KF4: [-.79, 1.37, 4.35]};
const CT = (id, clip, t0, t1, kind, key = id) => ({id, clip, t0, t1, kind, p: KP[key], tol: kind === 'blade' ? TOL.blade : TOL.body});
// (HF-B, HB-01) the mutual rows: her points against the actor's (lane H3's tools/player_motion/cine/manifest.json), so that
// neither side can meet a contact on its own. what: [her point | segment, the actor's point], tol (b); `over`: her pelvis no
// more than `up` b over the actor's right shoulder and within `r` b of it on the floor plane, at its highest tick of t0..t1.
// The same table is in tools/player_motion/cine/clips.mjs (MUTUAL) and tools/dev/sim/hr/tests/test_contact.py.
export const MUTUAL = [
  {id: 'KW.grip', clip: 'repel', t0: 36, t1: 48, her: 'hand_l', actor: 'hand_l', tol: .2},
  {id: 'KH.hilt', clip: 'repel', t0: 49, t1: 49, her: 'hat_crown', actor: ['pommel', 'hilt'], tol: .2},
  {id: 'KS.hook', clip: 'repel', t0: 70, t1: 78, her: ['elbow_l', 'hand_l'], actor: 'shoulder_r', tol: .3},
  {id: 'KT.grip_l', clip: 'repel', t0: 86, t1: 91, her: ['elbow_l', 'hand_l'], actor: 'hand_l', tol: .15},
  {id: 'KT.grip_r', clip: 'repel', t0: 78, t1: 96, her: ['elbow_l', 'hand_l'], actor: 'hand_r', tol: .15},
  {id: 'KT.over', clip: 'repel', t0: 84, t1: 92, over: true, up: .6, r: .5},
  {id: 'KK.kick', clip: 'repel', t0: 129, t1: 129, her: 'hat_crown', actor: 'foot_r', tol: .2},
];
export const CONTACTS = [
  CT('K1', 'cs1', 10, 30, 'blade'), CT('KR', 'repel', 0, 26, 'blade'), CT('KW', 'repel', 36, 48, 'hand_l'), CT('KH', 'repel', 49, 49, 'hat_crown'),
  CT('KS', 'repel', 70, 78, 'forearm_l'), CT('KT.over', 'repel', 88, 88, 'pelvis', 'KT1'), CT('KT.land', 'repel', 101, 101, 'pelvis', 'KT2'),
  CT('KK', 'repel', 129, 129, 'hat_crown'), CT('KE2', 'ending', 56, 58, 'blade'), CT('KL2', 'ending', 62, 63, 'blade'), CT('KL3', 'ending', 70, 71, 'blade'),
  CT('KL4', 'ending', 74, 74, 'blade'), CT('KL5', 'ending', 77, 80, 'blade'), CT('KE5', 'ending', 190, 204, 'blade'),
  CT('KA1', 'ending', 228, 230, 'blade'), CT('KA5', 'ending', 248, 249, 'blade'), CT('KA2', 'ending', 262, 264, 'blade'), CT('KA3', 'ending', 286, 288, 'blade'), CT('KA4', 'ending', 298, 304, 'blade'),
  CT('KF1', 'last', 0, 4, 'blade'), CT('KF2', 'last', 80, 84, 'hand_l'), CT('KF3', 'last', 88, 93, 'hand_l'), CT('KF4', 'last', 122, 122, 'hand_r'),
];

// ---- native keys ---------------------------------------------------------------------------------------------------------------
// the pelvis offset in blocks while she stands (lf 0: the retarget scales it by S_LEG); airborne / lying keys (lf >= .8) are native
const nP = (x, y, z) => [+(x / S_LEG).toFixed(4), +(y / S_LEG).toFixed(4), +(z / S_LEG).toFixed(4)];
// ... between (lf .3 .. .8) the retarget's own factor: a native offset there is pos / kOf(lf)
const kOf = lf => { const u = Math.max(0, Math.min(1, (lf - .3) / .5)); return S_LEG + (1 - S_LEG) * u * u * (3 - 2 * u); };
// a sole target in blocks (the yaw frame, from the floor point under the pelvis; y 0 = planted)
const nF = (side, x, y, z) => { const s = side === 'L' ? 1 : -1; return [+((x - s * SK.hipJ[0]) / S_LEG + s * .105).toFixed(4), +(y / S_LEG + .1).toFixed(4), +(z / S_LEG).toFixed(4)]; };
// a planted hand target in blocks (the yaw frame, from the floor point under the pelvis)
const nH = (x, y, z) => [+(x / S_LEG).toFixed(4), +(y / S_LEG).toFixed(4), +(z / S_LEG).toFixed(4)];
const vsub = (a, b) => a.map((x, i) => x - b[i]), vadd = (a, b) => a.map((x, i) => x + b[i]), vmul = (a, k) => a.map(x => x * k);
const vlen = a => Math.hypot(...a), vunit = a => vmul(a, 1 / vlen(a));
// the sword held with its grip centre at G pointing along dir (rig frame, blocks), the edge toward `edge`, for a pose whose pelvis
// offset is posN (native blocks, as nP takes it) and whose pelvis yaw is yaw: the grip-sphere channels (gF 0, gN 1)
function blade(G, dir, {pos = [0, 0, 0], yaw = 0, edge = [0, -1, 0]} = {}) {
  const Rp = [pos[0], HIP_Y + pos[1], pos[2]], d = vunit(dir);
  const e = Math.abs(d[0] * edge[0] + d[1] * edge[1] + d[2] * edge[2]) > .98 ? [0, 0, -1] : edge;
  const ch = bladeChannels(G, bladeQ(d, e), Rp, quat([0, yaw, 0]));
  return {gF: 0, gN: 1, gB: +ch.gB.toFixed(2), gE: +ch.gE.toFixed(2), gD: +ch.gD.toFixed(4), cB: +ch.cB.toFixed(2), cR: 0, th: +ch.th.toFixed(2), ed: -1, tw: +ch.tw.toFixed(2)};
}
// a direction turned from a to b (unit vectors) by the fraction u of the angle between them
function slerpDir(a, b, u) {
  const A = vunit(a), Bv = vunit(b), c = Math.max(-1, Math.min(1, A[0] * Bv[0] + A[1] * Bv[1] + A[2] * Bv[2])), w = Math.acos(c);
  if (w < 1e-4) return A;
  const s0 = Math.sin((1 - u) * w) / Math.sin(w), s1 = Math.sin(u * w) / Math.sin(w);
  return A.map((x, i) => x * s0 + Bv[i] * s1);
}
// ... through the point Kp at distance d from the grip (a contact: the blade's centre line passes Kp)
const bladeThru = (G, Kp, o) => blade(G, vsub(Kp, G), o);

// a key list built in any order, sorted by tick; duplicate ticks merge (later wins per channel)
function Keys() {
  const m = new Map();
  const api = {
    k(t, pose, ease = 'io') {
      if (!Number.isInteger(t) || t < 0) throw new Error(`key tick ${t}`);
      const o = m.get(t);
      m.set(t, o ? [t, {...o[1], ...pose}, ease] : [t, pose, ease]);
      return api;
    },
    all(list) { for (const [t, p, e] of list) api.k(t, p, e); return api; },
    done(len) {
      const ks = [...m.values()].sort((a, b) => a[0] - b[0]);
      if (ks[0][0] !== 0 || ks[ks.length - 1][0] !== len) throw new Error(`keys must run 0..${len}`);
      return ks;
    },
  };
  return api;
}

// ---- shared pieces -----------------------------------------------------------------------------------------------------------
// the sheathed sword at the right hip, the left arm free
const SHEATHED = {hold: 0, sword: 'sheathed', scab: 'hip', hL: 'open'};
// the sheathed sword carried in the right hand by the throat (the mouth / hilt forward of the hand), trailing back at her side
const CARRY = {scab: 'hand', hR: 'grip', scB: 172, scE: -16, scR: 0, scOff: .2, aR: [14, 16, .95], hsR: 0, pR: [.55, -.35, .75]};
// raised upright before her right shoulder (hilt up; PLAN §3.1 E10 = intro_end 0)
const UPRIGHT = {scab: 'hand', hR: 'grip', scB: 18, scE: -68, scR: 0, scOff: .25, aR: [84, -8, .62], pR: [.6, -.4, .4], hsR: 0};
// the hip scabbard (scarlet_pose SK.scabHipDir, edge up) as a hand bearing / elevation / roll and the throat grip: the hip <->
// hand hand-over key (S2d: derived from the skeleton, scarlet_retarget.mjs hipDirChannels, so the hand-overs have no jump)
const HIP_DIR = hipDirChannels();
// g_brim's hold (the right hand at the brim; S2a's BR) = the end pose of sq1 / lead_down / lead_stand (g_tell starts from it)
const BRIM_R = {...ST2, hR: 'brim', bwR: 1, bzR: 30, pR: [.8, -.2, .3], head: [-8, -6, 0], hat: 'worn'};
// the twisted post-slash crouch of 홍련일섬 (CS1 C8 = sq1 0): the blade swept out low to her left, the body twisted
const SLASHED = {...ST, pos: [0, -.42, 0], fL: [.32, .1, -.4], fR: [-.26, .1, .36], tor: [-24, -44, 0], head: [-4, 30, 0], hold: 1,
  sword: 'hand', scab: 'hip', hL: 'grip', hR: 'open', gF: 0, gB: -112, gE: -28, gD: .72, cB: -118, cR: 0, th: -14, ed: -1, tw: 0, rh: 0,
  aR: [40, 40, .9], hiL: 0, hsR: 0, hairS: -.3, skW: .3};

// a walk in place over (t0, t1] (the sequence glides the body at 2 s / (P / 2) b/t): contacts every P / 2 (left foot forward at
// t0), keys every P / 4, linear so a planted foot travels back at the glide speed; the free left arm swings against the legs
function walk(t0, t1, {P = 16, s = .6, armL = true, lean = -4} = {}) {
  const q = P / 4, out = [];
  for (let i = 1, t = t0 + q; t <= t1; i++, t += q) {
    const ph = i % 4;
    const legs = [
      {fL: [.12, .1, -s], fR: [-.12, .12, s * .85], pos: [0, -.07, 0], rot: [0, -3, 0]},
      {fL: [.12, .1, 0], fR: [-.12, .27, -.05], pos: [0, -.02, 0], rot: [0, 0, 0]},
      {fL: [.12, .12, s * .85], fR: [-.12, .1, -s], pos: [0, -.07, 0], rot: [0, 3, 0]},
      {fL: [.12, .27, -.05], fR: [-.12, .1, 0], pos: [0, -.02, 0], rot: [0, 0, 0]},
    ][ph];
    const sw = [-1, 0, 1, 0][ph];
    out.push([t, {...legs, tor: [lean, 4 * sw, 0], ...(armL ? {aL: [16 * sw, 8, .97]} : {})}, 'l']);
  }
  return out;
}
// side steps to her right (dir -1) or left (1) over (t0, t1], one step every P / 2 (the sequence glides the body sideways)
function side(t0, t1, {P = 16, w = .34, dir = -1} = {}) {
  const q = P / 4, out = [];
  const lead = dir < 0 ? 'fR' : 'fL', trail = dir < 0 ? 'fL' : 'fR', sx = dir;
  for (let i = 1, t = t0 + q; t <= t1; i++, t += q) {
    const ph = i % 4;
    const k = [
      {[lead]: [sx * .14, .1, 0], [trail]: [-sx * .14, .1, 0], pos: [0, -.08, 0]},                 // together
      {[lead]: [sx * (.14 + w), .2, 0], [trail]: [-sx * (.14 - w / 2), .1, 0], pos: [0, -.05, 0]},  // the lead foot steps out
      {[lead]: [sx * (.14 + w / 2), .1, 0], [trail]: [-sx * (.14 + w / 2), .1, 0], pos: [0, -.1, 0]}, // wide (both planted)
      {[lead]: [sx * (.14 - w / 2), .1, 0], [trail]: [-sx * (.14 - w), .2, 0], pos: [0, -.05, 0]},  // the trail foot closes
    ][ph];
    out.push([t, k, 'l']);
  }
  return out;
}
// every tick from t0 to t1 (inclusive) a pose from f(u) (u 0..1): big swings keyed every tick
function every(t0, t1, f, ease = 'l') {
  const out = [];
  for (let t = t0; t <= t1; t++) out.push([t, f((t - t0) / Math.max(1, t1 - t0)), ease]);
  return out;
}
const lerp = (a, b, u) => a + (b - a) * u;
const lerp3 = (a, b, u) => a.map((x, i) => +(x + (b[i] - x) * u).toFixed(3));
const sm = u0 => { const u = Math.max(0, Math.min(1, u0)); return u * u * (3 - 2 * u); };      // smoothstep, clamped to 0..1


const clips = [];
const C = (name, keys, extra = {}) => clips.push({name, keys: keys.done(CONTRACT[name].len), base: BASE, ...extra});

// =================================================================================================================================
// The post-slash poses of 홍련일섬 (CS1 S13): SLASHED (the twisted crouch at the slash, the blade swept out low to her left; shared
// pieces) and SLASH_UP, the half-risen pose cs1 ends in at 755 (= lead60 0: she is still coming up from it)
const SLASH_UP = {...SLASHED, pos: [0, -.26, 0], tor: [-14, -26, 0], head: [-4, 18, 0], fL: [.28, .1, -.3], fR: [-.26, .1, .3], gB: -96, gE: -34, gD: .86, cB: -80,
  th: -18, aR: [28, 34, .92], hat: 'worn'};      // (the grip 0.86 out, the blade forward of her left: clear of her body without a guard)

// ---- the leads (12-22f) are flow clips (scarlet_clips.mjs, "flow clips"): every layer of the body has keys on its own ticks -----
{
  const LK = (t, pose, ease = 'c') => [t, pose, ease];
  const leadClip = (name, layers, {from, to, ...rest}) => {
    const by = new Map(), len = CONTRACT[name].len;
    for (const list of [[LK(0, from), LK(len, to)], ...Object.values(layers)]) for (const [t, pose, ease] of list) {
      if (!by.has(t)) by.set(t, [t, {}, 'c', {}]);
      for (const [ch, v] of Object.entries(pose)) { by.get(t)[1][ch] = v; by.get(t)[3][ch] = ease; }
    }
    clips.push({name, keys: [...by.values()].sort((a, b) => a[0] - b[0]), flow: true, denseKeys: layers.blade || [], base: BASE, ...rest});
  };
  // a step: the foot ch leaves its spot a at t0, is lifted h (source units) and comes down on b at t1
  const leadStep = (ch, t0, t1, a, b, h = .11) => [LK(t0, {[ch]: a}), LK((t0 + t1) / 2, {[ch]: [(a[0] + b[0]) / 2, .1 + h, (a[2] + b[2]) / 2]}), LK(t1, {[ch]: b})];
  // the right hand up to the brim from tick t (the event `brim`): the elbow leads out, the fingers close on the brim at t + 6, tug it down
  // with the chin (t + 9) and stay (g_brim's hold)
  const leadBrim = t => ({
    armB: [LK(t - 3, {aR: [8, 15, .95]}), LK(t, {aR: [26, 32, .93], bwR: 0, pR: ST.pR}), LK(t + 2, {aR: [60, 46, .9]}), LK(t + 4, {aR: [102, 42, .88]}), LK(t + 6, {aR: [128, 32, .9], bwR: 1, bzR: 30, pR: BRIM_R.pR}), LK(t + 16, {bwR: 1, bzR: 30, pR: BRIM_R.pR})],
    handB: [LK(t + 4, {hR: 'brim'})],
    headB: [LK(t, {head: [-3, -9, -3]}), LK(t + 5, {head: [-3, -9, -4]}), LK(t + 9, {head: [-14, -5, 1]}), LK(t + 16, {head: BRIM_R.head})],
    bodyB: [LK(t - 1, {pos: [-.025, -.12, .012], rot: [0, -2, -1.5]}), LK(t + 8, {pos: [.012, -.155, -.01], rot: [-1, 1, .8]}), LK(t + 16, {pos: ST2.pos, rot: ST2.rot})],
    chestB: [LK(t - 2, {tor: [-6.5, 8, -1]}), LK(t + 7, {tor: [-12.5, 6, -2]}), LK(t + 16, {tor: ST2.tor})],
    bladeB: [LK(t, {gB: -38, gE: -43, gD: .7, cB: 47, th: -29}), LK(t + 9, {gB: -42, gE: -41, gD: .7, cB: 57, th: -25}), LK(t + 16, {gB: ST2.gB, gE: ST2.gE, gD: ST2.gD, cB: ST2.cB, th: ST2.th})],
  });

  // ===============================================================================================================================
  // lead60 (56 t; §3.3: after CS1, in the open fight, 9 b from the player): from the half-risen post-slash pose (rise 0) the last of the
  // swing sinks out of her 0-6, then she rises 6-20 into the P2 stance (stand 20): the left foot draws in 6-13, the right one settles
  // 13-19, the blade comes round low from her left over the front, the chest and the chin last. The stand-off 20-40: a breath, the
  // weight over to the right leg, the blade's point drifting, the eyes on the player. The right hand rises to the brim 40-46, tugs it
  // down with the chin 49 and stays (g_brim's hold; G1's T0 at 56).
  leadClip('lead60', {
    legs: [...leadStep('fL', 6, 13, SLASH_UP.fL, ST2.fL, .12), ...leadStep('fR', 13, 19, SLASH_UP.fR, ST2.fR, .09)],
    hips: [LK(5, {pos: [.03, -.285, .02], rot: [-2, -2, 1]}), LK(13, {pos: [-.02, -.19, .02], rot: [0, 2, -1]}), LK(21, {pos: [.015, -.095, 0], rot: [1, 3, 1]}), LK(30, {pos: [-.02, -.145, .01], rot: [0, 0, -1]})],
    chest: [LK(5, {tor: [-17, -25, -2]}), LK(14, {tor: [-14, -6, 1]}), LK(22, {tor: [-4, 12, 1]}), LK(30, {tor: [-11.5, 13, 0]})],
    head: [LK(6, {head: [-13, 22, 2]}), LK(15, {head: [-9, 8, 0]}), LK(24, {head: [3, -8, -2]}), LK(32, {head: [-4, -11, -3]})],
    blade: [LK(6, {gB: -99, gE: -36, gD: .85, cB: -87, th: -17}), LK(13, {gB: -78, gE: -41, gD: .77, cB: -40, th: -23}), LK(19, {gB: -48, gE: -44, gD: .71, cB: 28, th: -28}), LK(24, {gB: -37, gE: -42, gD: .7, cB: 60, th: -26}), LK(31, {gB: -41, gE: -42, gD: .7, cB: 54, th: -24})],
    arm: [LK(6, {aR: [36, 30, .93]}), LK(15, {aR: [12, 24, .95]}), LK(22, {aR: [0, 12, .97]}), LK(30, {aR: [11, 16, .94]})],
    cloth: [LK(8, {hairS: -.1, skW: .1}), LK(18, {hairS: 0, skW: 0})],
    ...leadBrim(40),
  }, {from: FULL(SLASH_UP), to: BRIM_R, eyes: [[0, 0], [12, .55], [40, .55], [50, 0], [56, 0]],
    src: 'v 203.0-205.8 (the stand-off before the lilac flash; cr_pretell_hand: the hand to the brim)'});

  // ===============================================================================================================================
  // lead5 (116 t; §3.3: the 5 % floor reached in P2): the blow throws her chest and head back 0-3, the right foot catches her behind 5,
  // she sinks over it and folds forward 8 (stagger 0); then she backs off facing the player 8-59 (back 8: the sequence glides her
  // 0.12 b/t): four cycles of a real backward walk of 13 t from the right foot down at 7, the standing foot at the glide speed, the
  // eyes and the blade on the player. The feet gather 59-70 (refill 60: the gauge returns), she draws a long breath 66-84. She lifts
  // the blade level before her 84-90 and looks along it while it glows, the fingers of her right hand running out under the flat
  // 90-97 (glow 84: the module's blade look), lowers it 98-104; the right hand goes on to the brim 99-106 (brim 100), held to 116
  // (G2's T0).
  {
    const T = 13, T0 = 7, N = 4, v = .12, duty = .5, A = v * duty * T / 2, FL1 = [.16, .1, -A / S_LEG], FR1 = [-.16, .1, A / S_LEG];
    const w = (t, mean, a, at = 0, n = 1) => +(mean + a * Math.cos(2 * Math.PI * n * (t - T0 - at) / T)).toFixed(3);
    // the backward stride (scarlet_clips.mjs stride, dir 180): the right foot comes down at T0, the left one half a cycle later; its first
    // swing starts from where it stands in the guard
    const back = Array.from({length: N * T + 1}, (_, i) => {
      const out = {};
      for (const [ch, s, ph0] of [['fL', 1, .5], ['fR', -1, 0]]) {
        const ph = (i / T + ph0) % 1;
        let a, h = 0;
        if (ph <= duty) a = A * (1 - 2 * ph / duty);
        else {
          const u = (ph - duty) / (1 - duty), m = -.55 * v * (1 - duty) * T, u2 = u * u, u3 = u2 * u;
          a = (2 * u3 - 3 * u2 + 1) * -A + (u3 - 2 * u2 + u) * m + (-2 * u3 + 3 * u2) * A + (u3 - u2) * m;
          h = .1 * Math.sin(Math.PI * u ** .85);
        }
        const c = s > 0 ? 1 - sm(i / (T / 2)) : 0;
        out[ch] = [+(s * .16 + (s > 0 ? .09 * c : -.04 * (1 - sm(i / 6)))).toFixed(3), +(.1 + h / S_LEG).toFixed(3), +(a / S_LEG + c * (A / S_LEG - .2)).toFixed(3)];
      }
      return LK(T0 + i, out, 'l');
    });
    const walkT = (f, step = 1) => Array.from({length: Math.floor((N * T - 2) / step) + 1}, (_, i) => LK(T0 + 1 + i * step, f(T0 + 1 + i * step)));
    const PALM = {gF: 0, gB: -30, gE: 4, gD: .62, cB: 70, cR: 0, th: 4, ed: -1, tw: 80};
    const {armB, handB, headB, bodyB, chestB, bladeB} = leadBrim(100);
    leadClip('lead5', {
      legs: [LK(1, {fR: ST2.fR}), LK(3, {fR: [-.23, .24, .5]}), LK(5, {fR: [-.2, .1, A / S_LEG - .04]}), ...back, ...leadStep('fL', 59, 64.5, FL1, ST2.fL, .14), LK(60, {fR: FR1}), ...leadStep('fR', 64, 69.5, FR1, ST2.fR, .11)],
      hips: [LK(2, {pos: [0, -.07, .08], rot: [4, 2, 1]}), LK(5, {pos: [-.03, -.25, .06], rot: [-1, 6, -2]}), LK(7, {pos: [-.03, -.26, .02], rot: [-4, 7, -2]}),
        ...walkT(t => ({pos: [w(t, 0, -.03, 3.4), w(t, -.17, -.032, .8, 2), 0], rot: [-3, w(t, 1, 7), w(t, 0, -2, 4)]})).slice(2),
        LK(62, {pos: [-.02, -.2, .02], rot: [-1, 4, -1]}), LK(69, {pos: [.02, -.13, 0], rot: [0, 1, 1]}), LK(79, {pos: [.02, -.1, 0], rot: [1, 0, 1]}), LK(85, {pos: [0, -.15, .01], rot: [0, -2, 0]}), LK(91, {pos: [-.02, -.13, .03], rot: [2, -4, -1]}), ...bodyB],
      chest: [LK(2, {tor: [13, 6, 4]}), LK(4, {tor: [9, 12, 5]}), LK(8, {tor: [-16, 11, -1]}),
        ...walkT(t => ({tor: [w(t, -8, -1.5, 1.4, 2), w(t, 8, -9, .9), w(t, 0, 2, 4)]})).slice(3),
        LK(63, {tor: [-13, 8, 0]}), LK(72, {tor: [-10, 11, 0]}), LK(80, {tor: [-4, 9, 1]}), LK(85, {tor: [-10, 4, 0]}), LK(91, {tor: [-4, -11, -2]}), LK(97, {tor: [-6, -9, -1]}), ...chestB.slice(1)],
      head: [LK(3, {head: [20, -8, 6]}), LK(5, {head: [14, -14, 5]}), LK(10, {head: [-9, -10, -2]}), LK(14, {head: [-5, -8, 0]}), LK(35, {head: [-4, -7, 1]}), LK(60, {head: [-6, -8, 0]}), LK(66, {head: [-9, -10, -2]}), LK(76, {head: [2, -9, -4]}), LK(84, {head: [-4, -4, 0]}), LK(91, {head: [-10, 22, 3]}), LK(97, {head: [-9, 27, 2]}), ...headB.slice(1)],
      blade: [LK(2, {gB: -56, gE: -30, gD: .7, cB: 30, th: -8}), LK(6, {gB: -42, gE: -46, gD: .7, cB: 46, th: -27}),
        ...walkT(t => ({gB: w(t, -39, 3, 2), gE: w(t, -42, 1.5, 1.5, 2), gD: .7, cB: w(t, 47, 6, 2.6), th: w(t, -23, 2.5, 2.4, 2)}), 1).slice(3),
        LK(64, {gB: -40, gE: -43, gD: .7, cB: 55, th: -27}), LK(75, {gB: -38, gE: -42, gD: .7, cB: 50, th: -22}), LK(83, {gB: -41, gE: -43, gD: .7, cB: 54, th: -26, tw: 0}),
        LK(86, {gB: -40, gE: -22, gD: .68, cB: 62, th: -8, tw: 34}), LK(90, PALM), LK(97, {...PALM, gE: 6, th: 6, cB: 73}), LK(104, {gB: -40, gE: -40, gD: .7, cB: 55, th: -24, tw: 0}), bladeB[1], bladeB[2]],
      arm: [LK(2, {aR: [30, 52, .95]}), LK(5, {aR: [38, 44, .94]}), ...walkT(t => ({aR: [w(t, 13, 15, 1.2), w(t, 21, 3, 5), .94]})).slice(3), LK(64, {aR: [10, 20, .95]}), LK(76, {aR: [4, 13, .97]}), LK(84, {aR: [12, 12, .95]}),
        LK(90, {aR: [56, -18, .9]}), LK(97, {aR: [60, 2, .92]}), LK(99, {aR: [66, 14, .92], bwR: 0, pR: ST.pR}), LK(102, {aR: [82, 38, .9]}), LK(104, {aR: [106, 40, .88]}), ...armB.slice(4)],
      hand: handB,
      cloth: [LK(2, {hairS: -.4, skW: -.2}), LK(7, {hairS: .2, skW: .1}), LK(12, {hairS: .15, skW: .1}), LK(58, {hairS: .15, skW: .1}), LK(66, {hairS: 0, skW: 0})],
    }, {from: FULL({...ST2, hat: 'worn'}), to: BRIM_R, frame: 'clip', eyes: [[0, .1], [8, .7], [82, .6], [89, 0], [97, 0], [101, .4], [110, 0], [116, 0]],
      src: 'v 272.0-277.8 (backs off at the floor HP, the gauge refills 275.0, the lilac flash 277.8); cr_pretell_v3: the hand to the brim'});
  }

  // ===============================================================================================================================
  // lead_re (60 t; §3.3: a gauntlet restart after a pause / revive, 8 b from the player): the P2 stance; the weight goes over to the left
  // leg and a long breath fills the chest 0-14 (refill 10), the right foot is set again 14-21 as she sinks back into the guard, the
  // blade's point swings out to her left and home 12-32; the right hand to the brim 44-50 (brim 44), held to 60 (T0).
  leadClip('lead_re', {
    legs: leadStep('fR', 14, 21, ST2.fR, [-.25, .1, .24], .1),
    hips: [LK(6, {pos: [.03, -.115, 0], rot: [0, 2, 1.5]}), LK(14, {pos: [.045, -.09, 0], rot: [1, 3, 2]}), LK(23, {pos: [-.02, -.165, .01], rot: [-1, 0, -1]}), LK(33, {pos: [-.03, -.13, .01], rot: [0, -2, -1.5]})],
    chest: [LK(4, {tor: [-10, 10, 0]}), LK(14, {tor: [-3, 12, 2]}), LK(24, {tor: [-13, 14, 0]}), LK(33, {tor: [-9, 9, -1]})],
    head: [LK(5, {head: [-4, -9, -1]}), LK(15, {head: [4, -10, -5]}), LK(26, {head: [-6, -12, -2]}), LK(35, {head: [-3, -8, -3]})],
    blade: [LK(5, {gB: -41, gE: -42, gD: .7, cB: 54, th: -26}), LK(14, {gB: -46, gE: -38, gD: .72, cB: 40, th: -18}), LK(20, {gB: -56, gE: -39, gD: .74, cB: 8, th: -20}), LK(27, {gB: -46, gE: -43, gD: .71, cB: 44, th: -28}), LK(34, {gB: -39, gE: -42, gD: .7, cB: 57, th: -25})],
    arm: [LK(6, {aR: [9, 13, .95]}), LK(15, {aR: [-2, 12, .97]}), LK(25, {aR: [13, 18, .94]}), LK(34, {aR: [6, 14, .96]})],
    ...leadBrim(44),
  }, {from: FULL({...ST2, hat: 'worn'}), to: BRIM_R, eyes: [[0, .55], [44, .55], [54, 0], [60, 0]],
    src: 'hr_design §3.3 (the lead5 beats from standing; cr_pretell_v3)'});
}

// =================================================================================================================================
// intro (1758 t = CS0 #sq 0-1758; §3.1 I1-I17; v 0-94.8: ref/cs_intro.jpg). Her root: ROOTS.intro (seated at f 20.73 with her back to
// the actor, facing the moon; turned to the actor 1138-1178; walks 1478-1598; the leap 1690-1730 to f 6.5).
// I1-I5 0-527 seated on the kit's seat_rock, the cup in her right hand resting on her knee, the sheathed sword at her right hip
//    (the petal at her cup, about 400, is the sequence's); line 1 (460): a slow breath, the head a little up;
// I6 the left hand takes the bottle from the rock (take_bottle 537), lifts it 545-567, pours into the cup 575-607 (its sound from 574),
//    lowers it 607-631; line 2 (553);
//    sets the bottle down 645-655 (bottle_down 645: the kit's rock shows it again at 655), turns the cup in her fingers 662-692;
// I8 raises the cup toward the moon 709-746 (raise 709; line 3 at 690), holds;
// I9 the arm out with the cup 786-866 (line 4 at 786), brings it back 868-881, drinks 881-934 (drink 881: head back), lowers 934-950;
// I10 sets the cup down 1005-1017 (cup_down 1005; line 5 at 995);
// I11 both hands on the sheathed sword at her right hip: the right grips the throat (grip 1066), the left thumb slides the blade a
//    hand's width out and back 1074-1099 (glint 1074);
// I11 stands up on the rock 1108-1136 (stand 1108), the hat brim low; I12 turns to the actor 1138-1178 (turn 1138: the sequence turns the
//    body; the feet step on the stone's top): her outline before the moon; line 6 (1182);
// I13 line 7 (1265), the smile (smile 1271), a small head tilt 1283-1305; I14 line 8 (1365);
// I15 steps down off the rock 1466-1478 (off_rock 1466; line 9 with it), walks 1478-1598 with her right hand on the brim (walk 1478:
//    a 20-t cycle at the sequence's 0.06 b/t; line 10 at 1567), stops (stop 1598), goes once round 1600-1644 with the hand on the
//    brim (her back to the lens 1616-1628), tips the hat back 1640-1652 (tip 1640: her face, the smile);
// I16 pulls the brim down into the crouch (crouch 1679: the crown of the hat before her), the leap 1690-1730 (leap 1690: straight up,
//    a tucked somersault 1710-1720, then down feet first);
// I17 lands crouched under the hat (land 1730), the left hand on the ground, holds, rises a little 1746-1758 (= intro_end 0).
// the pelvis offset that stands her on the stone's top (0.24 b)
const ROCK_T = .24;
const LANDED = {...ST, ...LOW, pos: [0, -.5, 0], tor: [-30, 6, 0], head: [-18, -4, 0], fL: [.26, .1, -.28], fR: [-.26, .1, .3], ...SHEATHED, hL: 'open', hR: 'brim', bwR: 1, bzR: 30,
  aR: [120, 30, .9], pR: [.8, -.2, .3], aL: [20, 20, .9], hat: 'worn', face: 'calm', cup: 'none', bottle: 'none', gN: 0};
const INTRO_END0 = {...LANDED, pos: [0, -.4, 0], tor: [-24, 6, 0], head: [-20, -4, 0]};
{
  // sitting at her knee height (the stone's top ~0.75 b in S2a units): the pelvis 0.96 b, the knees forward over the planted feet
  const SEAT = {...ST, pos: [0, -.40, .10], rot: [0, 0, 0], tor: [-6, 0, 0], head: [-6, 0, 0], fL: [.12, .1, -.30], fR: [-.12, .1, -.26],
    kL: [.08, 0, -1], kR: [-.08, 0, -1], ...SHEATHED, hR: 'grip', aR: [70, 12, .55], aL: [35, 8, .62], pL: [.55, -.35, .75],
    pR: [.55, -.35, .75], cup: 'hand', bottle: 'none', cupT: 0, botT: 0, skG: .6, plwL: 0, plwR: 0, hsR: 0, hiL: 0, hat: 'worn', face: 'calm', gN: 0};
  const k = Keys().k(0, FULL(SEAT));
  // (the seated breath: the chest opens, the cup rises with it, the head stays level)
  for (let t = 36; t <= 396; t += 72) k.k(t, {tor: [-2.8, 0, .8], head: [-7.8, 0, 0]}).k(t + 36, {tor: [-6.4, 0, 0], head: [-5.6, 0, 0]});
  k.k(446, {tor: [-3.4, 0, .6], head: [-7.4, 0, 0]}).k(460, {tor: [-6, 0, 0], head: [-6, 0, 0]}).k(476, {head: [-2, 4, 0], tor: [-5, 2, 0]}, 'io').k(508, {head: [-6, 0, 0], tor: [-6, 0, 0]}, 'io').k(525, {plL: [.5, .84, .04], plwL: 0});
  // I6: the bottle (on the rock at her left): reach 527-537, lift 545-567, pour 575-607, lowered 607-631
  // (12-22g: the hand is at the bottle's neck two ticks before; it used to jump there in the one tick of the grab)
  // (12-23: the bottle in the hand stands upright like the one on the rock at the grab and at the set-down, botT -24: it tipped 13 degrees in one tick)
  k.k(536, {aL: [24, 34, .8], plwL: 1, tor: [-11, -14, -6], head: [-12, -16, 0], botT: -24}, 'io')
    .k(537, {hL: 'grip', bottle: 'hand'}).k(545, {botT: -24})
    .k(553, {plwL: .5, aL: [60, -20, .7], tor: [-9, -14, -3], head: [-13, -10, 0], botT: -8, aR: [78, -26, .68]}, 'i')
    .k(557, {plwL: .15, aL: [66, -34, .78], tor: [-8, -16, -1], head: [-14, -6, 0], botT: -14, aR: [70, -63, .74]}, 'l')
    .k(561, {plwL: .04, aL: [69, -40, .82], tor: [-8, -16, 0], head: [-14, -5, 0], botT: -17, aR: [58, -66, .8]}, 'l')
    .k(567, {plwL: 0, aL: [70, -44, .84], tor: [-8, -15, 0], head: [-14, -4, 0], botT: -20, botH: 137, aR: [44.3, -53.1, .92], pR: [.36, -.17, .92]}, 'o')   // (the elbow up: the forearm over the hilt on her lap, not through it)
    .k(575, {aL: [52.6, -75.1, .96], botW: 1, tor: [-8, -13, 0], pL: [-.02, -.3, -.06]}, 'io').k(602, {botH: 151, head: [-16, -2, 0]})
    .k(607, {}).k(613, {botT: -14, botW: .55, aL: [60, -54, .9], tor: [-8, -13, 0], pL: [.24, -.28, .2], aR: [52, -58, .87], pR: [.4, -.2, .9], head: [-14, -3, 0]}, 'i')
    .k(616, {botT: -10, botW: .3, aL: [62, -38, .8], tor: [-8, -12, 0], pL: [.38, -.3, .4], aR: [60, -66, .8], pR: [.45, -.25, .85], head: [-13, -4, 0]}, 'l')
    .k(619, {botT: -8, botW: .14, aL: [61, -26, .73], tor: [-8, -10, 0], pL: [.47, -.32, .6], aR: [70, -60, .74], pR: [.5, -.3, .8], head: [-12, -5, 0]}, 'l')
    .k(624, {botT: -6, botW: .02, aL: [58, -15, .66], tor: [-8, -7, 0], pL: [.53, -.34, .72], aR: [80, -20, .66], pR: [.55, -.35, .75], head: [-11, -6, 0]}, 'l')
    .k(631, {botW: 0, aL: [56, -10, .62], tor: [-8, -4, 0], pL: [.55, -.35, .75], aR: [70, 12, .55], head: [-10, -6, 0]}, 'o');
  // (the same take) the bottle set down 645-655; the cup turned in her right hand 662-692
  k.k(645, {}).k(654, {plwL: 1, plL: [.5, .84, .04], tor: [-11, -14, -6], head: [-12, -16, 0], botT: -24}, 'i')
    .k(655, {bottle: 'none', hL: 'open', botT: -24}).k(662, {plwL: 0, aL: [35, 8, .62], tor: [-6, 0, 0], head: [-10, 8, 0], botT: 0}, 'io')
    .k(670, {cupT: 14, aR: [74, 8, .55]}).k(680, {cupT: -10, aR: [72, 16, .55]}).k(692, {cupT: 0, aR: [70, 12, .55], head: [-6, 0, 0]});
  // I8: the cup raised to the moon 709-746 (12-22g: the arm out toward the moon, elevation 119, was 150: the cup stood beside her nose), the
  // right shoulder going with it, the elbow low: seen with her eyes the forearm comes up from below, the cup to the lower edge of the disc; held, breathing
  k.k(709, {}).k(728, {aR: [96, 14, .84], head: [12, 4, 0], tor: [-2, -4, 0], cupT: 4}, 'io').k(746, {aR: [121, 18, .94], pR: [.1, -1, .1], head: [16, 6, 0], tor: [3, -14, 0], cupT: 7}, 'io')
    .k(766, {aR: [122.5, 19, .94], head: [17, 5, 0], tor: [4, -14, 1], cupT: 3}).k(786, {aR: [121, 19, .94], head: [17, 4, 0], tor: [3, -13, 0], cupT: 5});
  // I9: the arm out with the cup 786-866; the drink (round W: the cup comes to her lips LEVEL 866-883, then the cup and the head
  // tip back together 884-897, held with a second sip 907, both come level again 920-928, lowered 928-950; the rim at her mouth
  // 883-928: the SIP patch of scarlet_retarget.mjs, test_cine D2)
  k.k(812, {aR: [118, 30, .97], pR: [.55, -.35, .75], head: [10, 8, 0], tor: [2, 8, 0], cupT: 0}, 'io').k(840, {aR: [116.6, 33, .97], head: [9.4, 9, 0], tor: [3.4, 8, .5]}).k(866, {aR: [116, 34, .97], head: [8, 10, 0], tor: [2, 8, 0]})
    .k(881, {aR: [116, -36, .44], cupT: 0, head: [2, 2, 0], tor: [-4, 0, 0]}, 'io').k(884, {})
    .k(897, {aR: [120, -36, .43], cupT: 52, head: [12, 2, 0], tor: [1, 0, 0]}, 'io').k(907, {cupT: 58, head: [13, 2, 0], tor: [2, 0, 0]}, 'io')
    .k(920, {cupT: 54, head: [12, 2, 0], tor: [1, 0, 0]}, 'io').k(928, {cupT: 0, head: [3, 2, 0], tor: [-4, 0, 0]}, 'io')
    .k(950, {aR: [70, 12, .55], cupT: 0, head: [-6, 0, 0], tor: [-6, 0, 0]}, 'io')
    .k(970, {tor: [-3.2, 0, .6], head: [-7.6, 0, 0]}).k(990, {tor: [-6, 0, 0], head: [-6, 0, 0]});
  // I10: the cup set down at her right 1005-1017
  k.k(1005, {}).k(1011, {aR: [40, 30, .8], tor: [-8, 8, 2]}, 'io').k(1016, {plR: [-.5, .84, .06], plwR: 1, tor: [-10, 14, 6], head: [-10, 16, 0]}, 'i')
    .k(1017, {cup: 'none', hR: 'open'}).k(1028, {plwR: 0, aR: [24, 12, .7], tor: [-8, 2, 0], head: [-8, 2, 0]}, 'io');
  // I11: the right hand to the scabbard's throat 1060-1066, the left to the hilt 1066-1074; the blade a hand's width out and back 1074-1099
  k.k(1060, {}).k(1066, {hR: 'grip', hsR: 1, tor: [-10, 10, 0], head: [-16, 14, 0]}, 'io').k(1073, {hL: 'grip', hiL: 1, tor: [-20, 16, 0], head: [-8, 14, 0]}, 'io')
    .k(1074, {sword: 'hand', hold: 1, shW: 1, sh: 1}).k(1083, {sh: .86}, 'io').k(1092, {sh: .86}).k(1099, {sh: 1}, 'io').k(1100, {sword: 'sheathed', hold: 0, shW: 0, sh: 0})
    .k(1104, {hiL: 0, hsR: 0, hL: 'open', hR: 'open', aL: [30, 8, .7], aR: [30, 8, .7]}, 'io');
  // I11: stands up on the rock 1108-1136 (the feet drawn up onto its top), the brim low
  k.k(1108, {}).k(1116, {pos: [0, -.3, .06], tor: [-22, 0, 0], head: [-2, 0, 0], aL: [40, 6, .62], aR: [40, 6, .62], skG: .3}, 'io')
    .k(1124, {pos: [...nP(0, ROCK_T - .3, .02)], tor: [-20, 0, 0], fL: nF('L', .13, ROCK_T, .02), fR: nF('R', -.13, ROCK_T * .5, -.2), kL: [.12, 0, -1], kR: [-.12, 0, -1]}, 'io')
    .k(1130, {pos: [...nP(0, ROCK_T - .14, 0)], tor: [-12, 0, 0], fR: nF('R', -.13, ROCK_T, -.04), aL: [10, 8, .9], aR: [10, 10, .9], skG: 0}, 'io')
    .k(1136, {pos: [...nP(0, ROCK_T - .03, 0)], tor: [-4, 0, 0], head: [-14, 0, 0], aL: [0, 8, .97], aR: [6, 10, .96]}, 'io').k(1137, {head: [-12, 0, 0]});
  // the turn 1138-1178 (the sequence turns the root at an even 4.5 deg/t; the clip's own yaw gives it a soft start and lets it run out
  // at 1184): the head looks round first, the chest follows it, the arms trail and swing past; four small steps on the stone's top,
  // the chest over the standing foot; then a breath
  const hump = (t, a, b, c, d) => sm((t - a) / (b - a)) * (1 - sm((t - c) / (d - c)));
  for (let t = 1138; t <= 1200; t += 2) {
    const yaw = 180 * (sm((t - 1138) / 46) - Math.min(1, (t - 1138) / 40)), i = Math.floor((t - 1140) / 10), v = t - 1140 - i * 10;
    const up = i >= 0 && i < 4 && v < 7 ? Math.sin(Math.PI * v / 7) : 0, L = i % 2 ? 0 : up, Rt = i % 2 ? up : 0;
    const go = hump(t, 1138, 1152, 1164, 1184), past = hump(t, 1176, 1185, 1186, 1200), eye = hump(t, 1136, 1148, 1158, 1178);
    k.k(t, {rot: [0, +yaw.toFixed(2), 0], pos: [...nP(0, ROCK_T - .03 + go * (.018 * up - .008), 0)], fL: nF('L', .13, ROCK_T + .08 * L, .02), fR: nF('R', -.13, ROCK_T + .08 * Rt, -.04),
      tor: [+(-4 - 1.5 * go + 2.6 * past).toFixed(2), +(9 * go + 3 * past).toFixed(2), +(1.8 * (L - Rt)).toFixed(2)],
      head: [+(-12 + 2 * sm((t - 1148) / 30) - 1.4 * past).toFixed(2), +(20 * eye - 3 * past).toFixed(2), +(1.1 * (Rt - L) + 3 * eye).toFixed(2)],
      aL: [+(-11 * go + 6 * past).toFixed(2), +(8 + 4 * go).toFixed(2), .97], aR: [+(6 + 8 * go - 5 * past).toFixed(2), +(10 + 4 * go).toFixed(2), .96]}, 'l');
  }
  // I13: her eyes come up under the brim with line 6, a breath, the smile on line 7, a small head tilt 1283-1305, slow breaths to the end of the shot
  k.k(1214, {head: [-5, -6, 2], tor: [-2.4, 2, 0]}, 'io').k(1236, {head: [-7, -5, 2], tor: [-4.2, 1, 0]}, 'io').k(1256, {head: [-5.6, -5, 2.6], tor: [-2.6, .6, .4]}, 'io')
    .k(1271, {face: 'smile', head: [-6, -4, 4], tor: [-3, 0, 0]}, 'io').k(1283, {}).k(1293, {head: [-4, -8, 10]}, 'io').k(1305, {head: [-6, -4, 4], tor: [-4.4, 0, 0]}, 'io').k(1328, {head: [-7.6, -4, 4], tor: [-1.8, 0, .5]}).k(1352, {head: [-6.4, -3, 3], tor: [-4.4, 0, 0]})
    .k(1376, {head: [-8.5, -2, 2], tor: [-1.4, 0, .7]}).k(1400, {head: [-6.5, -1, 1], tor: [-4.6, 0, 0]})
    .k(1424, {face: 'calm', head: [-8, 0, 0], tor: [-1.6, 0, .5]}).k(1446, {head: [-6.8, 0, 0], tor: [-4.4, 0, 0]});
  // I15: down off the rock 1466-1478 (the left foot down before it, the right after it), the right hand to the brim
  // (the sole targets are relative to the floor point under the pelvis: REL turns a rig-frame foot into that)
  const REL = (side, A, P) => nF(side, A[0] - P[0], A[1], A[2] - P[2]);
  const STEP = (t, P, L, Rf, x = {}, e = 'io') => k.k(t, {pos: [...nP(...P)], fL: REL('L', L, P), fR: REL('R', Rf, P), ...x}, e);
  k.k(1466, {});
  // (the right hand rises to the brim over the whole step down: 1466-1478, no whip)
  STEP(1470, [0, ROCK_T - .06, -.1], [.13, ROCK_T + .1, -.3], [-.13, ROCK_T, -.04], {tor: [-8, 0, 0], aR: [38, 20, .86], pR: [.7, -.25, .5]});
  STEP(1474, [0, -.06, -.36], [.13, 0, -.62], [-.13, ROCK_T, -.04], {tor: [-12, 0, 0], aR: [92, 32, .82], pR: [.8, -.2, .3]}, 'i');
  STEP(1476, [0, -.06, -.46], [.13, 0, -.62], [-.13, ROCK_T * .6, -.3], {aR: [112, 32, .86], bwR: .35, bzR: 30}, 'l');
  STEP(1478, [0, -.04, -.52], [.13, 0, -.62], [-.14, 0, -.44], {tor: [-5, 0, 0], head: [-12, 0, 0], hR: 'brim', bwR: 1, bzR: 30, aR: [120, 30, .9]}, 'i');
  // walks 1478-1598 (20-t cycle; the planted foot travels back at the glide speed), the hand on the brim; the first steps bring the
  // pelvis back over the root
  k.all(walk(1478, 1598, {P: 20, s: .5, lean: -5}));
  k.k(1483, {pos: [...nP(0, -.04, -.39)]}, 'l').k(1488, {pos: [...nP(0, -.06, -.26)]}, 'l').k(1493, {pos: [...nP(0, -.03, -.13)]}, 'l');
  k.k(1600, {...F_ST, pos: [0, -.04, 0], rot: [0, 0, 0], tor: [-4, 0, 0], aL: [2, 8, .97], head: [-12, 0, 0]}, 'io');
  // once round on the spot over her right, 1600-1644 (the clip's own yaw: the lens rides on the body): the chest leads and the head comes
  // after it, her back is to the lens 1616-1628 while the turn runs slow, the free arm swings out; six small steps on the balls of her feet
  const round = t => (t < 1616 ? 160 * sm((t - 1599) / 17.5) : t < 1628 ? 160 + 40 * (t - 1616) / 12 : 200 + 160 * sm((t - 1627.5) / 17.5));
  for (let t = 1600; t <= 1650; t += 2) {
    const y = t >= 1645 ? 360 : t <= 1600 ? 0 : round(t), i = Math.floor((t - 1600) / 7.5), v = (t - 1600) / 7.5 - i, w = (round(Math.min(1645, t + 1)) - round(Math.max(1599, t - 1))) / 24;
    const up = i < 6 ? Math.sin(Math.PI * Math.min(1, v * 1.15)) : 0, L = i % 2 ? up : 0, Rt = i % 2 ? 0 : up;
    k.k(t, {rot: [0, +y.toFixed(1), 0], pos: [0, +(-.05 - .03 * up).toFixed(3), 0], fL: [.13, +(.1 + .1 * L).toFixed(3), -.1], fR: [-.14, +(.1 + .1 * Rt).toFixed(3), .06],
      tor: [+(-4 + 1.5 * w).toFixed(1), +(9 * w).toFixed(1), +(1.6 * (L - Rt)).toFixed(1)], head: [+(-12 - 2 * w).toFixed(1), +(-15 * w).toFixed(1), +(2.5 * w).toFixed(1)],
      aL: [+(2 + 5 * w).toFixed(1), +(8 + 24 * w).toFixed(1), .96]}, 'l');
  }
  // the hat tipped back 1640-1652 (her face, smiling), held a breath long; pulled down again 1674-1680
  k.k(1644, {bzR: 32}, 'l').k(1652, {head: [9, -3, 3], bzR: 46, aR: [128, 26, .9], face: 'smile', tor: [-1, 0, 0]}, 'io').k(1660, {head: [8, -2, 2], tor: [-2, 0, 0]}, 'io').k(1674, {head: [7, -2, 2], tor: [-3.2, 0, .4]}, 'io');
  // I16: the crouch 1679-1688 under the hat, the leap 1690-1730 (10 b high): stretched after the push, the knees drawn in at the top, once
  // over forward 1710-1720 (about her middle), the legs down for the ground; I17 the landing 1730, the left hand on the ground
  k.k(1680, {...F_WIDE, pos: [0, -.2, 0], rot: [0, 360, 0], tor: [-20, 0, 0], head: [-14, 0, 0], bzR: 30, aR: [120, 30, .9], aL: [-6, 16, .92], face: 'calm'}, 'io')
    .k(1686, {pos: [0, -.46, 0], tor: [-46, 0, 0], head: [-20, 0, 0], aL: [-34, 22, .9]}, 'io').k(1689, {pos: [0, -.5, 0], tor: [-50, 0, 0], head: [-20, 0, 0], aL: [-40, 24, .9]}, 'o')
    .k(1690, {pos: [0, -.3, 0], tor: [-36, 0, 0], head: [-14, 0, 0], lf: 0}, 'l')
    .k(1692, {...AIR, pos: [0, .06, 0], rot: [-4, 360, 0], tor: [4, 0, 0], head: [6, 0, 0], fL: [.11, .1, .08], fR: [-.12, .16, .2], lf: 1, aL: [-24, 16, .97], hR: 'brim', bwR: 1, bzR: 30,
      aR: [120, 30, .9], pR: [.8, -.2, .3], skW: .6}, 'l')
    .k(1700, {rot: [4, 360, 0], fL: [.12, .3, -.08], fR: [-.13, .16, .14], aL: [-10, 34, .96], tor: [7, 0, 0], head: [2, 0, 0], skW: .3}, 'io')
    .k(1709, {rot: [6, 360, 0], fL: [.13, .56, -.3], fR: [-.13, .5, -.12], aL: [58, 46, .9], tor: [-10, 0, 0], head: [-12, 0, 0], skW: -.1}, 'io');
  for (let t = 1710; t <= 1720; t++) {
    const u = (t - 1709) / 11, pt = 6 - 366 * (.55 * u + .45 * sm(u)), tuck = Math.sin(Math.PI * Math.min(1, u * 1.05));
    k.k(t, {rot: [+pt.toFixed(1), 360, 0], pos: flipPos(pt, .42, .06), fL: [.13, +(.56 + .12 * tuck).toFixed(3), +(-.3 - .06 * tuck).toFixed(3)], fR: [-.13, +(.5 + .14 * tuck).toFixed(3), +(-.12 - .14 * tuck).toFixed(3)],
      tor: [+(-10 - 26 * tuck).toFixed(1), 0, 0], head: [+(-12 - 16 * tuck).toFixed(1), 0, 0], aL: [+(58 + 30 * tuck).toFixed(1), +(46 - 20 * tuck).toFixed(1), .85], skW: -.4}, 'l');
  }
  k.k(1725, {rot: [-352, 360, 0], pos: [0, .04, 0], fL: [.14, .22, -.2], fR: [-.14, .3, .06], aL: [84, 56, .95], tor: [-8, 0, 0], head: [-16, 0, 0], skW: .5}, 'io')
    .k(1729, {rot: [-354, 360, 0], pos: [0, -.1, 0], fL: [.2, .12, -.28], fR: [-.2, .14, .22], aL: [70, 40, .95], tor: [-26, 4, 0], head: [-18, -2, 0], skW: .7}, 'i')
    .k(1730, {...FULL(LANDED), plL: [.48, .16, -.72], plwL: 1, tor: [-44, 10, 0], pos: [0, -.66, 0], skW: .5}, 'l')
    .k(1732, {tor: [-52, 10, 0], pos: [0, -.86, 0], skW: -.3}, 'o').k(1736, {tor: [-48, 10, 0], pos: [0, -.82, 0], skW: 0}, 'io')   /* the deep landing crouch: the left palm on the ground 1730-1746 */
    .k(1746, {pos: [0, -.82, 0], plwL: 1}).k(1758, {...FULL(INTRO_END0)}, 'io');
  C('intro', k, {cuts: [537, 655, 1017, 1074, 1100], src: 'v 0-94.8 (ref/cs_intro.jpg; hr_design §3.1 I1-I17): seated with the cup, the bottle poured, the cup to the moon, the drink, the thumb on the guard, up on the rock, the walk with a hand on the brim, the hat tipped, the leap and the landing'});
}

// =================================================================================================================================
// intro_end (172 t = CS0 #sq 1758-1930, where a skip lands; §3.1 I18-I20; v 94.8-101.5). From the landing crouch (hat low) she rises
// 0-12 with her right hand still on the brim, speaks under it (l11 6; the smile's mouth, her eyes are behind the brim), lifts the brim
// 44-58 (brim 44: her eyes), the smile (smile 62); the left hand crosses to the hilt at her right hip 60-67, the right steadies the scabbard's throat; the cross-draw at 68
// (draw 68; every tick 68-74), the blade raised before her face 74-90: it stands nearly upright, 20 degrees forward (clear of the
// brim) and a little to her left, her eyes beside it; the brim dips and she goes once round over her left 92-102 (stance 92), the
// blade sweeping down and out with her; low on the wide feet at 103, the scabbard hand let go; settles 113-160 into the fight stance
// (music 132; 172 = idle).
{
  const UP = {...ST, pos: [0, -.06, 0], tor: [-6, 4, 0], head: [-38, -2, 0], ...F_ST, ...SHEATHED, hR: 'brim', bwR: 1, bzR: 30, aR: [120, 30, .9], pR: [.8, -.2, .3], aL: [4, 10, .96], hat: 'worn'};
  const k = Keys().k(0, {...FULL(INTRO_END0), face: 'smile'}).k(12, {...UP, face: 'smile'}, 'io').k(28, {head: [-41, -1, 0], tor: [-2.8, 4, .6], pos: [0, -.04, 0]}).k(44, {head: [-38, 0, 0], tor: [-5.5, 4, 0], pos: [0, -.06, 0], face: 'calm'})
    .k(58, {head: [-2, 0, 0], bzR: 46, aR: [128, 26, .9], tor: [-3, 2, 0]}, 'io').k(60, {})
    .k(62, {face: 'smile', aL: [40, 34, .8], aR: [108, 38, .86], bwR: .6}, 'i').k(67, {hR: 'grip', bwR: 0, hsR: 1, aR: [20, 10, .8], hL: 'grip', hiL: 1, tor: [-10, -18, 0], head: [-8, 12, 0], pos: [0, -.14, 0]}, 'io');
  // the draw 68-74: the blade out of the hip scabbard up to her right, then round to upright before her (every tick)
  k.k(68, {sword: 'hand', hold: 1, hiL: 0, shW: 1, sh: 1, gF: 0, gB: 40, gE: -24, gD: .5, cB: 150, cR: 0, th: -10, ed: -1, rh: 0, hsR: 1}, 'l');
  // (12-22g: held to 69: the sword is cut to the scabbard at 68 and leaves at 69; the fist left a tick before it)
  k.k(69, {}, 'l').all(every(69, 74, u => ({shW: +lerp(.7, 0, Math.min(1, u * 1.5)).toFixed(2), sh: +lerp(.5, 0, Math.min(1, u * 2)).toFixed(2), gB: +lerp(30, -26, u).toFixed(1), gE: +lerp(-20, -22, u).toFixed(1),
    gD: +lerp(.52, .78, u).toFixed(2), cB: +lerp(120, 6, u).toFixed(1), th: +lerp(4, 54, u ** 1.7).toFixed(1), tor: [+lerp(-10, -4, u).toFixed(1), +lerp(-18, 0, u).toFixed(1), 0],
    head: [-6, +lerp(12, 0, u).toFixed(1), 0], pos: [0, +lerp(-.14, -.06, u).toFixed(3), 0]})).slice(1));
  k.k(78, {gB: -28, gE: -24, gD: .8, cB: 0, cR: 0, th: 57, hsR: 1, head: [-3, 2, 3]}, 'io').k(86, {gE: -26, th: 58, head: [-2, -2, 4], tor: [-3, 2, 0]}, 'io').k(90, {gE: -27, th: 57, head: [-3, 0, 2], pos: [0, -.08, 0], tor: [-3, 4, 0]}, 'io');
  // once round over her left 92-102 (every tick), the brim tipped toward the lens, the left foot drawn up; the blade falls from upright to
  // level and out to her left with the turn
  k.all(every(92, 102, u => { const s = sm(u), a = Math.sin(u * Math.PI); return {rot: [0, +(-360 * s).toFixed(1), 0], gB: +lerp(-28, -40, s).toFixed(1), gE: +lerp(-27, -34, s).toFixed(1), gD: +lerp(.8, .72, s).toFixed(2),
    cB: +lerp(0, -20, s).toFixed(1), cR: 0, th: +lerp(57, -26, s).toFixed(1), tor: [+(-3 - 3 * u - 9 * a).toFixed(1), +lerp(4, 8, u).toFixed(1), +(5 * a).toFixed(1)], head: [+(-3 - 5 * u - 16 * a).toFixed(1), +(12 * a).toFixed(1), +(4 * a).toFixed(1)],
    fL: [.13, +(.1 + .22 * a).toFixed(3), +(-.12 + .16 * a).toFixed(3)], fR: [-.1, .1, +(.1 - .06 * a).toFixed(3)], hsR: +(1 - Math.min(1, u * 3)).toFixed(2), hR: u > .3 ? 'open' : 'grip', aR: [+(20 + 14 * a).toFixed(1), +lerp(14, 44, sm(u * 1.6)).toFixed(1), .94],
    pos: [0, +(-.08 - .02 * u + .04 * a).toFixed(3), 0]}; }));
  k.k(103, {rot: [0, 0, 0]}, 'l').k(106, {...F_WIDE, pos: [0, -.3, 0], tor: [-17, 8, 0], head: [-10, -6, 0], gB: -46, gE: -38, cB: 26, th: -34, gD: .72, hR: 'open', hsR: 0, aR: [16, 40, .94], face: 'calm'}, 'o')
    .k(113, {pos: [0, -.27, 0], tor: [-15, 8, 0]}, 'io').k(127, {...ST, ...F_WIDE, pos: [0, -.14, 0], tor: [-9, 7, 0], head: [-4, -4, 0], hat: 'worn', hiL: 0, hsR: 0, shW: 0, sh: 0}, 'io')
    .k(140, {fL: [ST.fL[0], .16, ST.fL[2]], pos: [0, -.06, 0]}, 'io').k(147, {...F_ST, pos: [0, -.03, 0], tor: [-1.5, 6, .7], head: [-6, -4, 0]}).k(172, {...FULL(ST)});
  C('intro_end', k, {cuts: [68], src: 'v 94.8-101.5 (ref/cs_intro.jpg I18-I20; hr_design §3.1): under the brim, the brim lifted, the cross-draw, the blade upright, the stance'});
}

// =================================================================================================================================
// The lock of the ground clashes (§3.0 "Clash contact"): she stands 0.75 b beyond K turned 48 degrees to her right, leaning in, the
// hilt before her chest 0.3-0.45 b below K and 0.2-0.3 b beyond it, the blade up through K. G = the grip in the rig frame. The
// design's X has her hilt 0.3 b to the actor's left of K; the actor (H3's manifest) holds its head 0.3-0.45 b to its right of K
// and its blade runs up to its left past her head, so her hilt sits 0.1 b to the actor's RIGHT of K instead: her blade passes the
// actor's head on its left and the actor's blade passes hers (0.05-0.25 b clear of both head boxes; fit_x in hr2c_progress.md);
// from the side cameras the two blades still cross at K
const XL_YAW = 48;
const xLock = (clip, t, Kn, G, pos, x = {}) => ({...ST, pos: nP(...pos), rot: [0, XL_YAW, 0], tor: [-12, 14, 0], head: [-2, -40, 0], fL: nF('L', .22, 0, -.2), fR: nF('R', -.22, 0, .22),
  ...bladeThru(G, rigOf(clip, t, KP[Kn]), {pos, yaw: XL_YAW}), rh: 0, hR: 'open', aR: [20, 40, .8], hat: 'worn', ...x});

// channel tracks with keys of their own: {channel: [[t, value], ...]} -> keys every `dt` ticks of t0..t1. Every channel runs through its keys on a
// monotone cubic (it rests at its turning points and passes the others with speed), so the head can lead, the chest follow and the arm trail
function layers(k, t0, t1, tracks, dt = 2) {
  const at = (L, t) => {
    const n = L.length, arr = Array.isArray(L[0][1]), dim = arr ? L[0][1].length : 1, get = (i, j) => (arr ? L[i][1][j] : L[i][1]);
    if (t <= L[0][0]) return L[0][1];
    if (t >= L[n - 1][0]) return L[n - 1][1];
    let i = 0; while (L[i + 1][0] <= t) i++;
    const h = L[i + 1][0] - L[i][0], u = (t - L[i][0]) / h, d = (a, j) => (get(a + 1, j) - get(a, j)) / (L[a + 1][0] - L[a][0]);
    const m = (a, j) => { if (a <= 0 || a >= n - 1) return 0; const x = d(a - 1, j), y = d(a, j), p = L[a][0] - L[a - 1][0], r = L[a + 1][0] - L[a][0];
      return x * y <= 0 ? 0 : 3 * (p + r) / ((2 * r + p) / x + (r + 2 * p) / y); };
    const f = j => { const a = get(i, j), b = get(i + 1, j), u2 = u * u, u3 = u2 * u;
      return +((2 * u3 - 3 * u2 + 1) * a + (u3 - 2 * u2 + u) * h * m(i, j) + (3 * u2 - 2 * u3) * b + (u3 - u2) * h * m(i + 1, j)).toFixed(4); };
    return arr ? Array.from({length: dim}, (_, j) => f(j)) : f(0);
  };
  const T = new Set([t0, t1]);
  for (let t = t0; t <= t1; t += dt) T.add(t);
  for (const t of [...T].sort((x, y) => x - y)) k.k(t, Object.fromEntries(Object.entries(tracks).map(([ch, L]) => [ch, at(L, t)])), 'l');
  return k;
}

// =================================================================================================================================
// cs1 (755 t; §3.2 S1-S13; v 160.5-203.0: ref/cs1_60pct.jpg). Her root: ROOTS.cs1 (f 9.0; the lunge 6-10 to 1.5; the leap back 34-50).
// S1 0-6 the low ready stance; S2 the lunge 6-10 (lunge 6: the sequence glides her 7.5 b; the blade swung round from behind her,
//    every tick), stopped on the actor's blade at K1 at 10 (lock 10), the X lock 10-30 (leaning in; pushes 24-30: push 30);
// S3 shoved off 30-34, the leap back 34-50 (leap 34: airborne, legs tucked), lands low (land 50), the blade low to her left;
// S4 (cut 84) on her feet, the right hand at the brim: she sets the hat right 84-104, looks up from under it and lets the hand down 122-150,
//    breathing; line 13 (110). The hat stays on her head through the whole scene;
// S5 180-255 (off screen: the grass from above): sheathes (sheathe 235: the sword to the hip scabbard, a cut tick), the white
//    bottle into her left hand (bottle 251);
// S6 255-311 (from behind her): line 14 (267); 273-291 she turns 110 degrees to her right, bowing: the brim's top sweeps past the lens and stays;
// S7 (cut 311, from the front) the smile (smile 315), the face comes up from under the brim 318-333, the bottle held out to the lens 334-351
//    (raise 335);
// S9 (cut 415) the eyes closed to 428, still holding it out; draws it back 433-445 (offer 439) and turns away to her right, looks down at it
//    459-479, lifts it to her lips by 492 and drinks, head back, to the cut at 535 (drink 493);
// S10 (cut 535) the brim down over her eyes, the bottle gone (props_off 535); the right forearm wiped across her mouth 538-587 (wipe 541),
//    lowered by 619, the head
//    lowered under the brim; line 15 (621), held to 674; (recolour 661; line 16 669);
// S11 675 (off screen, behind the petal): the twisted post-slash crouch, the blade swept out low to her left, held still; 홍련일섬
//    (slash 685: the cut through the picture); (music 741); rises half way 735-755 (= lead60 0).
const K1_G = {10: [.1, .99, -.55], 16: [.1, .99, -.55], 24: [.1, 1.0, -.56], 30: [.1, 1.01, -.57]};
const K1_POS = {10: [0, -.1, .06], 16: [0, -.1, .05], 24: [0, -.1, .03], 30: [0, -.09, .01]};
const cs1Lock = (t, G = K1_G[t]) => xLock('cs1', t, 'K1', G, K1_POS[t], {tor: [t >= 24 ? -9 : -6, 14, 0], head: [-2, -40, 0]});
{
  const READY = {...ST2, pos: [0, -.2, 0], tor: [-12, 10, 0], head: [-2, -8, 0], hat: 'worn', scab: 'hip', sword: 'hand'};
  const DASH = {pos: [0, -.18, 0], rot: [-24, 0, 0], tor: [-14, 4, 0], head: [10, -2, 0], fL: [.14, .16, -.5], fR: [-.14, .3, .4], lf: .3,
    ...B(0, 70, -150, 1, {gL: .6}), gN: 0, aR: [-40, 20, .95], hairS: -.8, skW: 1};
  const LOWR = {...ST, ...LOW, rot: [0, 0, 0], lf: 0, pos: [0, -.38, 0], fL: [.3, .1, -.36], fR: [-.28, .1, .34], tor: [-22, 14, 0], head: [6, -10, 0],
    hold: 1, sword: 'hand', hL: 'grip', hR: 'open', gF: 0, gN: 0, gB: -60, gE: -38, gD: .66, cB: -84, cR: 0, th: -24, ed: -1, rh: 0, aR: [30, 40, .9],
    hairS: 0, skW: 0, hat: 'worn'};
  // the lunge 6-9 (the sequence glides her): leaning into it, the blade trailing low behind her left side, swung forward and up
  // into the lock (native blades, every tick; 10 = the lock on K1)
  const LUNGE = (t, pitch, yaw, posN, lf, G, d, x = {}) => k.k(t, {...DASH, rot: [pitch, yaw, 0], lf, pos: posN.map(v => +(v / kOf(lf)).toFixed(4)), ...blade(G, d, {pos: posN, yaw}), ...x}, 'l');
  const k = Keys().k(0, FULL(READY)).k(4, {pos: [0, -.24, 0], tor: [-14, 10, 0]});
  LUNGE(6, -24, 0, [0, -.12, 0], .3, [.42, .8, .28], [-.25, -.2, .95]);
  LUNGE(7, -28, 8, [0, -.12, 0], .3, [.44, .78, .2], [-.1, -.3, .95], {tor: [-16, 4, 0]});
  LUNGE(8, -18, 22, [0, -.13, 0], .15, [.2, .85, -.25], [.7, -.35, .1], {tor: [-15, 8, 0], aR: [10, 20, .9], hairS: -.5, skW: .6});
  LUNGE(9, -8, 36, [0, -.14, 0], 0, [-.2, 1.0, -.45], [.62, .1, -.78], {tor: [-14, 12, 0], aR: [20, 30, .85], hairS: -.3, skW: .3});
  for (const t of [10, 16, 24, 30]) k.k(t, {...cs1Lock(t), hairS: t === 10 ? -.2 : 0, skW: t === 10 ? .2 : 0, lf: 0}, t === 10 ? 'l' : 'io');
  // shoved off 30-34: rocked back, the blade knocked up and out to her left
  k.k(32, {pos: nP(0, -.06, .06), rot: [0, 30, 0], tor: [2, 4, 0], head: [4, -24, 0], ...blade([.2, 1.3, -.3], [.3, .8, -.5], {pos: [0, -.06, .06], yaw: 30}), aR: [40, 50, .9]}, 'o')
    .k(34, {...CROUCH, rot: [0, 0, 0], pos: [0, -.26, 0], tor: [-12, 0, 0], head: [-2, -4, 0], gF: 0, gN: 0, gB: -50, gE: -20, gD: .6, cB: -40, cR: 0, th: 30, ed: -1, tw: 0, aR: [30, 40, .9]}, 'io');
  // the leap back 34-50 (airborne, legs tucked) and the landing 50; the low stance held
  k.k(38, {...AIR, pos: [0, .06, .04], rot: [10, 0, 0], tor: [-2, 6, 0], fL: [.13, .55, -.25], fR: [-.13, .5, -.1], lf: .8, ...B(-40, 0, 40, -1, {gL: .58}), aR: [60, 50, .9], hairS: .5, skW: -.6}, 'o')
    .k(44, {rot: [6, 0, 0], fL: [.13, .45, -.3], fR: [-.13, .4, -.15]}).k(50, {...LOWR}, 'i').k(54, {pos: [0, -.42, 0], tor: [-25, 14, 0]}, 'o')
    .k(70, {pos: [0, -.35, 0], tor: [-18, 15, .8], head: [3, -10, 0]}).k(90, {pos: [0, -.38, 0], tor: [-22, 14, 0], head: [6, -10, 0]});
  // S4 (a cut at 84, her mark at f 2.8): on her feet, the sword low, her right hand at the brim: she sets the hat right with a pull and a tilt of the
  // head (88-104), S4b (110, line 13): she looks up from under it, the hand comes down over 122-150, the head tips a little, she breathes
  k.k(83, {}).k(84, {...ST2, pos: [0, -.1, 0], tor: [-6, 12, 0], head: [-16, -6, -3], hat: 'worn', hR: 'brim', bwR: 1, bzR: 34, aR: [120, 30, .9], pR: [.8, -.2, .3]}, 'l');
  layers(k, 84, 180, {
    head: [[84, [-14, -4, -2]], [94, [-19, -9, 5]], [104, [-15, -6, 2]], [111, [-14, -6, 1]], [124, [-3, -7, -2]], [140, [-1, -8, 3]], [154, [-6, -9, 5]], [166, [-3, -8, 5]], [180, [-4, -8, 4]]],
    tor: [[84, [-6, 11, 0]], [95, [-9, 13, 1.5]], [106, [-7, 12, .5]], [126, [-4, 10, 0]], [146, [-7, 9, .8]], [164, [-4.5, 10, 0]], [180, [-7, 10, .5]]],
    pos: [[84, [0, -.1, 0]], [95, [.01, -.12, 0]], [126, [0, -.09, 0]], [146, [-.012, -.11, 0]], [164, [-.01, -.09, 0]], [180, [-.01, -.105, 0]]],
    bzR: [[84, 36], [94, 22], [106, 30]], bwR: [[84, .98], [87, 1], [122, 1], [130, 0]],
    aR: [[84, [120, 30, .9]], [122, [120, 30, .9]], [134, [92, 38, .8]], [150, [16, 14, .95]], [160, [6, 10, .96]]],
    pR: [[84, [.8, -.2, .3]], [128, [.8, -.2, .3]], [150, [.55, -.35, .75]]],
  });
  k.k(130, {hR: 'open'});
  // S5 (off screen): the sword to the hip scabbard at 235 (cut), the bottle into the left hand at 251; stands easy
  const EASY = {...ST, pos: [0, -.04, 0], tor: [-4, 4, 0], head: [-6, -2, 0], ...F_ST, ...SHEATHED, aL: [6, 10, .96], aR: [6, 10, .96], hat: 'worn', gN: 0};
  const HAND_B = {bottle: 'hand', hL: 'grip', botT: 0, botS: 1.5};
  k.k(199, {}).k(235, {...EASY}).k(250, {aL: [30, 6, .7]}).k(251, {...HAND_B, aL: [24, 8, .8]}).k(254, {});
  // S6 (from behind her right shoulder; the hat stays on): she looks over the field to her left, line 14 (267); at 273 the head comes round to her
  // right, the chest and the hips after it, 110 degrees, bowing: the brim's top sweeps past the lens and stays before it, swaying a little
  k.k(255, {...EASY, ...HAND_B, aL: [14, 10, .9]}, 'l');
  layers(k, 255, 310, {
    rot: [[255, [0, 0, 0]], [272, [0, -3, 0]], [281, [0, 66, 0]], [289, [0, 113, 0]], [297, [0, 110, 0]], [310, [0, 112, 0]]],
    tor: [[255, [-3, 2, 0]], [271, [-4, -4, 0]], [278, [-6, 14, 2]], [287, [-14, -5, 3]], [295, [-15, 0, 0]], [303, [-12.5, 0, 0]], [310, [-13.5, 0, 0]]],
    head: [[255, [-5, -14, 0]], [265, [-7, -20, 0]], [271, [-9, -12, 0]], [277, [-17, 26, -3]], [285, [-26, 8, 3]], [293, [-24, 0, 1]], [302, [-21, -2, -2]], [310, [-23, -1, -1]]],
    pos: [[255, [0, -.04, 0]], [265, [0, -.035, 0]], [281, [.01, -.09, 0]], [291, [0, -.11, 0]], [301, [0, -.09, 0]], [310, [0, -.095, 0]]],
    aL: [[255, [14, 10, .9]], [273, [12, 12, .92]], [281, [2, 26, .94]], [289, [20, 16, .9]], [297, [13, 12, .92]]],
    aR: [[255, [6, 10, .96]], [273, [4, 12, .96]], [281, [22, 4, .92]], [289, [-4, 20, .95]], [298, [7, 11, .96]]],
    skW: [[255, 0], [275, 0], [283, .5], [291, -.2], [299, 0]], hairS: [[255, 0], [275, 0], [283, .5], [291, -.2], [299, 0]],
  });
  // S7 (311, from the front): from under the brim the head comes up 318-333, she smiles (315); the bottle at arm's length to the lens 334-351,
  // set swinging a little by the stop; S8 is the actor's
  const FACE0 = {...EASY, ...HAND_B, rot: [0, 0, 0], skW: 0, hairS: 0, aL: [14, 10, .9]};
  k.k(311, {...FACE0, pos: [0, -.07, 0], tor: [-14, 5, 0], head: [-26.5, 6, -2], botW: 1}, 'l').k(315, {face: 'smile'});
  layers(k, 311, 415, {
    head: [[311, [-26.5, 6, -2]], [318, [-25.5, 5, -2]], [327, [-10, -3, 3]], [334, [-2, -7, 5]], [345, [-3, 3, 3]], [355, [-1, 6, 2]], [366, [-2.5, 5, 5]], [377, [-1, 5, 5]], [395, [-2.5, 5, 6]], [415, [-1, 3, 7]]],
    tor: [[311, [-14, 5, 0]], [319, [-13, 4, 0]], [333, [-4, -2, 0]], [343, [-6, -13, 0]], [352, [-8, -18, 1]], [363, [-6, -15, 0]], [375, [-7.5, -15, .5]], [393, [-6, -15, 0]], [415, [-7.5, -14, 0]]],
    pos: [[311, [0, -.07, 0]], [321, [0, -.065, 0]], [335, [0, -.03, 0]], [351, [.015, -.05, -.03]], [365, [.01, -.04, -.02]], [385, [.01, -.05, -.02]], [415, [.01, -.04, -.02]]],
    aL: [[311, [14, 10, .9]], [331, [16, 10, .88]], [341, [70, 10, .74]], [351, [121, -2, .97]], [356, [117, -3, .985]], [365, [120, -2, .97]], [380, [118, -2, .98]], [415, [120, -2, .97]]],
    pL: [[311, [.55, -.35, .75]], [333, [.55, -.35, .75]], [343, [.3, -.8, .4]]],
    botH: [[311, 0], [339, 0], [346, -16], [354, 9], [362, -4], [370, 0]],
  });
  // S9 (415): eyes closed, the head tipped, still holding it out; opens them (428) and smiles; draws the bottle back 433-445 and turns away to her
  // right (the head first, then the chest, the hips); looks down at it 459-479, lifts it upright to her lips 479-492 (lipL: the fist with the rim
  // a finger above it comes to her mouth; botW 1: the bottle stands in her head's frame) and from the drink event 493 the bottle and the head tip
  // back together (botH: the base swings forward and up about the rim), two swallows (499, 513), held to the cut. The rim stays within 0.06 b
  // of her mouth point 492-525 (test_cine D1)
  k.k(415, {face: 'closed'}).k(428, {face: 'smile'}).k(449, {face: 'calm'});
  layers(k, 415, 534, {
    rot: [[415, [0, 0, 0]], [437, [0, 0, 0]], [449, [0, 34, 0]], [463, [0, 74, 0]], [475, [0, 78, 0]], [534, [0, 78, 0]]],
    head: [[415, [-3, 4, 9]], [423, [-5, 4, 11]], [431, [0, 2, 6]], [439, [-4, 8, 3]], [448, [-14, 14, 0]], [461, [-20, 2, 0]], [475, [-22, 0, 0]], [483, [-14, 0, 0]], [492, [-1, 0, 0]], [501, [25, 0, 0]], [507, [22.5, 0, 0]],
      [513, [27, 0, 0]], [523, [25.5, 0, 0]], [534, [26.5, 0, 0]]],
    tor: [[415, [-7, -14, 0]], [431, [-6, -13, 0]], [441, [-4, -4, 0]], [451, [-6, 8, 0]], [465, [-8, 0, 0]], [479, [-7, 0, 0]], [492, [-2, 0, 0]], [502, [5, 0, 0]], [534, [5.5, 0, 0]]],
    pos: [[415, [.01, -.04, -.02]], [443, [0, -.03, 0]], [463, [0, -.05, 0]], [492, [0, -.04, 0]], [534, [0, -.04, 0]]],
    aL: [[415, [120, -2, .97]], [432, [117, 0, .97]], [444, [94, 5, .78]], [459, [95, -4, .86]], [479, [97, -9, .76]], [492, [100, -20, .6]]],
    pL: [[415, [.3, -.8, .4]], [435, [.3, -.8, .4]], [449, [.15, -1, .25]], [492, [.25, -1, .1]], [534, [.35, -1, .1]]],
    aR: [[415, [6, 10, .96]], [441, [5, 11, .96]], [453, [15, 6, .93]], [465, [2, 13, .96]], [475, [6, 10, .96]]],
    lipL: [[415, 0], [479, 0], [492, 1]],
    botH: [[415, 0], [433, 0], [442, 10], [451, -4], [461, 14], [479, 12], [492, 0], [493, 0], [501, 98], [507, 92], [513, 102], [523, 98], [534, 99]],
    skW: [[415, 0], [439, 0], [451, .4], [465, -.12], [473, 0]], hairS: [[415, 0], [439, 0], [451, .4], [465, -.12], [473, 0]], hatT: [[415, [0, 0, 0]], [534, [0, 0, 0]]],
  });
  // S10 (535): near her, the hat pulled down over her eyes (hatT: the face under it stays turned to the lens); the back of the right forearm is drawn
  // across the mouth 538-587 (the chest and the head turn against it), the hand goes down 591-619; she holds that pose, breathing, to the end of the
  // shot; line 15 (the face with the mouth: it is all of her that shows under the brim). The brim's edge stands a quarter of a block before the
  // lens: small angles only
  k.k(535, {...EASY, bottle: 'none', hL: 'open', face: 'smile', botT: 0, botW: 0, botH: 0, botS: 1, lipL: 0, aL: [8, 10, .96], pL: [.55, -.35, .75], rot: [0, 0, 0], skW: 0, hairS: 0, hatT: [-20, 10, -.04]}, 'l');
  layers(k, 535, 674, {
    head: [[535, [-15, 10, -6]], [545, [-14, 14, -7]], [557, [-15, 13, -6]], [575, [-15.2, -2, -5]], [587, [-14.4, -5, -4]], [605, [-15, -1, -4.6]], [623, [-14.4, 0, -4]], [641, [-15, 0, -4.4]], [659, [-14.4, 0, -4]], [674, [-15, 0, -4.4]]],
    tor: [[535, [-10, -10, 0]], [547, [-9.5, -15, 0]], [559, [-10, -13, 0]], [577, [-10, -3, 0]], [591, [-9.3, -1, 0]], [611, [-10, 0, 0]], [627, [-9.3, 0, .3]], [643, [-10, 0, 0]], [659, [-9.3, 0, .3]], [674, [-10, 0, 0]]],
    pos: [[535, [0, -.04, 0]], [627, [0, -.037, 0]], [643, [0, -.041, 0]], [659, [0, -.037, 0]], [674, [0, -.041, 0]]],
    aR: [[535, [116, 58, .78]], [547, [120, 61, .79]], [559, [119, 61, .80]], [576, [117, 63, .83]], [588, [96, 54, .77]], [601, [46, 24, .78]], [617, [8, 11, .95]], [625, [6, 10, .96]]],
    pR: [[535, [.7, -.9, -.1]], [581, [.7, -.9, -.1]], [601, [.7, -.6, .3]], [617, [.55, -.35, .75]]],
  });
  // the petal fills the picture from 659 on; behind it, at 675, she is in the crouch after the cut already (S11, the field: the slash 685 is the cut
  // through the picture), held still, small and far; rises half way 735-755 (= lead60 0)
  k.k(674, {}).k(675, {...SLASHED, sword: 'hand', hat: 'worn', face: 'calm', hatT: [0, 0, 0], shW: 0, sh: 0, gN: 0})
    .k(677, {tor: [-23.2, -42.6, 0]}).k(681, {tor: [-24, -44, 0]}).k(735, {}).k(755, FULL(SLASH_UP), 'io');   // (the small turn at 677: the hand sends its place again after the snap)
  C('cs1', k, {cuts: [84, 235, 255, 311, 415, 535, 536, 601, 602, 675], fresh: [311, 535], src: 'v 160.5-203.0 (ref/cs1_60pct.jpg; hr_design §3.2): the lunge and the blade lock, shoved apart, the turn under the hat, the bottle offered and drunk, the mouth wiped, 홍련일섬'});
}

// =================================================================================================================================
// repel (140 t; §3.4 R0-R9, the same for both gauntlets; v 215.6-222.6: ref/hr_repel_5fps.jpg, gauntlet_repel.jpg). Her root: ROOTS.repel.
// R0 0-6 the dive stopped on the actor's raised blade: from g_dive's last pose (head down, the blade down along the dive) she comes
//    upright as the root drops to the floor at f 1.3, the blade sliding down its length on KR (every tick);
// R1 6-22 side-on and tall, the sword hand high before her face, the blade pressed down across the actor's guard at KR (the forte
//    on it, the point past the actor's right side); 22-26 heaved up and back (heave 22), still on KR;
// R2 26-30 her blade beaten wide to her left (wide 26); 30-36 yanked in (the root to 1.1), the sword wrist seized at KW (grab 36):
//    the arm straight up, side-on, the head tipped away from it, held 36-48;
// R3 49 the hilt on her hat's crown at KH (strike 49): the knees give, the head driven down, reels 49-52;
// R4 52-68 staggers under the two cuts (cut1 56: thrown up and back; cut2 62: folded and turned as the actor passes her right side),
//    still facing the stage origin (the root to 1.2, 56-62);
// R5 68-78 the actor's back against hers: tipped backward, the sword forearm drawn back over the actor's right shoulder at KS (hook 70);
// R6 78-101 pulled over the shoulder (throw 78; every tick): tipped onto its back, head first over the top with the legs flying
//    (over 88: the pelvis at KT.over), falling back to slam onto her back at f 3.0 (land 101: the pelvis at KT.land, the head
//    toward +f); the hat slips down behind her head on the way (91-99);
// R7 101-118 bounced off the ground: the hips and legs fly on over her head (the way she was thrown), she sinks belly down with
//    the head toward the actor, the hat settling on it again; 118-128 hangs there, the crown of the hat toward the actor, the arms and
//    legs trailing (the slow moment: at most .01 b a tick);
// R8 129 the kick (kick 129: KK on the crown of the hat): thrown back, 129-137 on over onto her feet (the root to 8.0 by 135), into the
//    P2 stance at 140 (= idle2).
// R0-R1 (the rig frame). Tick 0: the lunge's body (g_dive's last pose): on the floor, turned 40 degrees to her right, the sword in the left
// hand, its blade up across the actor's guard at KR. 0-6 the blow runs out: the knees come up, the lean goes out of the hips, the turn goes on
// to 48 degrees (her chest to the side camera A stands on), the hilt before her chest and still in the stage; 6-22 she rises into it and leans
// her weight on the lock; 22-26 heaved back (heave 22).
// The hilt is BELOW KR (design: above it, the blade down): a hand above KR sits under her own 1.3-b hat brim with the pommel
// through it, and a blade pointing down past the guard ends in the actor (hr2c_progress.md).
const LOCK_YAW = 48, LOCK_HS = [.1, 1.09, 1.5];      // (round W: 1.3 b beyond KR, a swordfighter's distance)           // the hilt in the stage (ST r, u, f)
// [pelvis pitch, yaw, pelvis height above the root, lf, torso, head]
const R0_BODY = {0: [-12, 40, .57, 0, [-14, 12, 0], [6, -36, 0]], 1: [-10, 42, .53, 0, [-13, 12, 0], [5, -37, 0]], 2: [-7, 44, .51, 0, [-10, 13, 0], [4, -38, 0]],
  3: [-4, 46, .52, 0, [-8, 13, 0], [3, -39, 0]], 4: [-2, LOCK_YAW, .54, 0, [-6, 14, 0], [2, -40, 0]], 5: [-1, LOCK_YAW, .58, 0, [-4, 14, 0], [0, -40, 0]],
  6: [0, LOCK_YAW, .62, 0, [-2, 14, 0], [-2, -40, 0]]};
function r0Pose(t) {
  const [pt, yaw, h, lf, tor, head] = R0_BODY[t], w = sm(t / 6), posN = [0, h - HIP_Y, lerp(.02, .06, w)], kk = kOf(lf);
  // (round W: the hilt 0.45 b before her root: the stage height of LOCK_HS)
  const Gt = rigOf('repel', t, [LOCK_HS[0], LOCK_HS[1], rootAt('repel', t).p[2] - .45]);
  return {rot: [pt, yaw, 0], pos: posN.map(x => +(x / kk).toFixed(4)), lf, tor, head, fL: nF('L', .22, 0, -.2), fR: nF('R', -.22, 0, .22), kL: [.12, 0, -1], kR: [-.12, 0, -1],
    ...bladeThru(Gt, rigOf('repel', t, KP.KR), {pos: posN, yaw}), rh: 0, hR: 'open', aR: lerp3([-10, 46, .9], [20, 40, .8], w), hairS: +lerp(-.3, 0, w).toFixed(2), skW: +lerp(.3, 0, w).toFixed(2),
    hat: 'worn'};
}
// R1: the lock (leaning in from her turned stance; the hilt before her chest, the blade up across the guard at KR)
const lockPose = (t, G, pos, x = {}) => ({...ST, pos: nP(...pos), rot: [0, LOCK_YAW, 0], tor: [0, 14, 0], head: [-2, -40, 0], fL: nF('L', .22, 0, -.2), fR: nF('R', -.22, 0, .22),
  ...bladeThru(G, rigOf('repel', t, KP.KR), {pos, yaw: LOCK_YAW}), rh: 0, hR: 'open', aR: [20, 40, .8], hat: 'worn', ...x});
const LOCK_G = [.1, 1.09, -.45];
// R5: tipped backward against the actor's back, the torso rolled to her right (the head past the actor's left shoulder), the sword
// hand drawn back over the actor's right shoulder: the forearm through KS, the blade out past the shoulder
const HOOK = {H68: [.42, 1.5, .45], H: [.33, 1.48, .54], d: [.42, -.3, .86], pole: [.2, .9, -.5]};
const hookBody = {68: [[-.1, -.06, .13], 5, 15, 30], 70: [[-.1, -.06, .13], 5, 15, 30], 74: [[-.1, -.06, .135], 5.5, 16, 30], 78: [[-.1, -.055, .14], 6, 17, 30]};
const hookPose = (t, H = t === 68 ? HOOK.H68 : HOOK.H) => { const [pos, pitch, tp, roll] = hookBody[t];
  return {...ST, pos: nP(...pos), rot: [pitch, 0, 0], tor: [tp, -4, roll], head: [10, 4, 12], fL: nF('L', .16, 0, -.16), fR: nF('R', -.16, 0, -.02),
    ...blade(H, HOOK.d, {pos, yaw: 0}), rh: 0, hR: 'open', aR: [0, 44, .9], pL: HOOK.pole, hat: 'worn'}; };
{
  const k = Keys().k(0, FULL({...ST, ...r0Pose(0)}));
  for (let t = 1; t <= 6; t++) k.k(t, r0Pose(t), 'l');
  const PRESS = (t, dG, pos, x = {}) => k.k(t, lockPose(t, vadd(LOCK_G, dG), pos, x), 'io');
  PRESS(10, [0, 0, 0], [0, -.1, .06]);
  PRESS(16, [0, .02, -.02], [0, -.08, .04], {tor: [-2, 15, 0], head: [-4, -40, 0]});
  PRESS(22, [0, .02, -.02], [0, -.08, .04], {tor: [-2, 15, 0], head: [-4, -40, 0]});
  PRESS(24, [0, .05, .01], [0, -.07, .08], {tor: [2, 12, 0], head: [2, -38, 0]});
  PRESS(26, [0, .08, .04], [0, -.07, .12], {tor: [6, 8, 0], head: [6, -34, 0], aR: [-10, 50, .9]});
  const G6 = vadd(LOCK_G, [0, .08, .04]);
  // R2: the blade beaten wide to her left 26-30 (every tick), the body opened
  const WIDE = {G: [.58, 1.42, -.05], d: [.55, .62, .56], mid: [-.1, .9, -.42]};
  const D26 = vunit(vsub(rigOf('repel', 26, KP.KR), G6));
  // (the edge directions the default edge gives at both ends: turned from one to the other with the swing)
  const edgeOf = d => vunit(vsub([0, -1, 0], vmul(d, -d[1])));
  WIDE.e0 = edgeOf(D26); WIDE.e1 = edgeOf(vunit(WIDE.d));
  k.all(every(27, 30, u => { const s = sm(u), pos = [0, lerp(-.07, -.03, s), lerp(.12, .1, s)], yaw = +lerp(LOCK_YAW, 25, s).toFixed(1);
    const d = u <= .5 ? slerpDir(D26, WIDE.mid, u * 2) : slerpDir(WIDE.mid, WIDE.d, u * 2 - 1), edge = slerpDir(WIDE.e0, WIDE.e1, u);
    return {pos: nP(...pos), rot: [0, yaw, 0], tor: [+lerp(4, 8, s).toFixed(1), +lerp(8, -24, s).toFixed(1), 0], head: [+lerp(6, 0, s).toFixed(1), +lerp(-34, -10, s).toFixed(1), 0],
      ...blade(lerp3(G6, WIDE.G, s), d, {pos, yaw, edge}), aR: [+lerp(-30, 20, s).toFixed(1), 50, .9]}; }));
  // 30-36 yanked in: the wrist dragged up to KW, side-on
  const GRAB = {pos: [0, 0, .02], yaw: 60, d: [.74, -.3, .6]};
  k.all(every(31, 36, u => { const s = sm(u), t = 30 + Math.round(u * 6), pos = lerp3([0, -.03, .1], GRAB.pos, s), yaw = +lerp(25, GRAB.yaw, s).toFixed(1);
    const G = lerp3(WIDE.G, rigOf('repel', 36, KP.KW), s);
    return {pos: nP(...pos), rot: [0, yaw, 0], tor: [+lerp(8, 4, s).toFixed(1), +lerp(-24, 4, s).toFixed(1), +lerp(0, 8, s).toFixed(1)], head: [+lerp(0, -4, s).toFixed(1), +lerp(-10, -50, s).toFixed(1), +lerp(0, 20, s).toFixed(1)],
      ...blade(G, lerp3(WIDE.d, GRAB.d, s), {pos, yaw}), fL: nF('L', .2, 0, lerp(-.14, -.1, s)), fR: nF('R', -.2, 0, lerp(.14, .1, s)), aR: [+lerp(20, -10, s).toFixed(1), +lerp(50, 30, s).toFixed(1), .9], void: t}; }));
  const HELD = (t, pos, x = {}) => k.k(t, {pos: nP(...pos), ...blade(rigOf('repel', t, KP.KW), GRAB.d, {pos, yaw: GRAB.yaw}), ...x}, 'io');
  HELD(40, [.01, 0, .03], {tor: [5, 6, 9], head: [-5, -52, 22], aR: [10, 36, .9]});
  HELD(44, [-.01, 0, .02], {tor: [3, 2, 7], head: [-3, -48, 18], aR: [-14, 28, .9]});
  HELD(48, [0, 0, .02], {tor: [4, 4, 8], head: [-4, -50, 20], aR: [0, 30, .9]});
  // R3: the hilt on the crown at 49 (the crown at KH), reels 49-52
  k.k(49, {pos: nP(0, -.14, -.06), rot: [0, 40, 0], tor: [2, -6, 2], head: [-1, -30, 0], ...blade([.5, 1.5, -.1], [.6, -.5, .55], {pos: [0, -.14, -.06], yaw: 40}), aR: [30, 40, .9],
    fL: nF('L', .2, 0, -.1), fR: nF('R', -.2, 0, .1)}, 'i')
    .k(50, {pos: nP(0, -.22, .1), rot: [0, 30, 0], tor: [-4, -10, 0], head: [-30, -16, 4], ...blade([.52, 1.2, -.05], [.5, -.72, .4], {pos: [0, -.22, .1], yaw: 30})}, 'o')
    .k(52, {pos: nP(0, -.26, .14), rot: [0, 20, 0], tor: [-6, -12, 0], head: [-34, -10, 6], ...blade([.5, 1.05, -.08], [.45, -.8, .35], {pos: [0, -.26, .14], yaw: 20}), aR: [40, 30, .8]}, 'io');
  // R4: cut 1 (56, rising): thrown up and back; cut 2 (62, level, the actor passing her right side): folded and turned; stumbles
  k.k(55, {pos: nP(0, -.16, .12), rot: [0, 12, 0], tor: [-4, -6, 0], head: [-14, -6, 0]}, 'io')
    .k(56, {pos: nP(0, -.04, .1), rot: [4, 6, 0], tor: [16, -14, -4], head: [14, 4, 0], ...blade([.6, 1.5, .1], [.5, .6, .6], {pos: [0, -.04, .1], yaw: 6}), aR: [70, 60, .9], pL: HOOK.pole,
      fL: nF('L', .18, 0, -.1), fR: nF('R', -.2, 0, .24)}, 'o')
    .k(59, {pos: nP(0, -.08, .12), rot: [2, 0, 0], tor: [10, -8, -2], head: [6, 0, 0], ...blade([.58, 1.3, .08], [.6, .1, .78], {pos: [0, -.08, .12], yaw: 0}), aR: [40, 50, .9]}, 'io')
    .k(61, {pos: nP(0, -.1, .1), rot: [0, 0, 0], tor: [2, 0, 0], head: [0, 10, 0]}, 'io')
    .k(62, {pos: nP(.04, -.18, .04), rot: [0, -14, 0], tor: [-22, 26, 6], head: [-10, 30, 0], ...blade([.5, 1.0, -.25], [.7, -.5, -.5], {pos: [.04, -.18, .04], yaw: -14}), aR: [70, -30, .5],
      fL: nF('L', .2, 0, -.06), fR: nF('R', -.22, 0, .18)}, 'i')
    .k(65, {pos: nP(.02, -.14, .08), rot: [0, -6, 0], tor: [-10, 14, 2], head: [-4, 18, 0], ...blade([.56, 1.15, -.05], [.75, -.2, .3], {pos: [.02, -.14, .08], yaw: -6}), aR: [60, -20, .6]}, 'io');
  // R5: back to back 68-78: tipped backward over the actor's right shoulder (her head past its left one), the sword forearm drawn
  // back over the shoulder at KS (hook 70)
  // (12-22g: at the lens cut 68 she is already back against the actor: on the way there her brim stood in the actor's head)
  k.k(68, {...hookPose(68), head: [10, 4, 12], aR: [10, 40, .9]}, 'i');
  k.k(70, hookPose(70), 'io');
  k.k(74, {...hookPose(74), head: [11, 6, 12], aR: [-10, 50, .9]}, 'io');
  k.k(78, {...hookPose(78), head: [12, 8, 12], aR: [-16, 56, .9]}, 'io');
  // R6 (HF-B, HB-01): the throw as a throw (every tick 79-100). The actor (tools/player_motion/cine/clips.mjs) holds her sword
  // forearm - its right fist from the hook to 96, its left hand round her wrist 86-91 - and pulls it forward and down over its
  // right shoulder as it bends: she is levered up onto its back face up and rolled over that shoulder head first, low: her pelvis
  // on THROW.P (stage frame; 0.35 b over the shoulder at the top, 88: KT.over), pitched back on THROW.PT, her sword hand on
  // THROW.G (the actor's hands on the forearm behind it: MUTUAL KT.grip_l / _r); let go at 96 she drops off in front onto her back
  // at f 3.0 (101: KT.land), the blade swung up and down beside her as she falls (97-100). Her root stays on the ground (THROW_H; the rig's
  // floor is the root: nothing hangs below it, not even the brim). The hat slips down behind her head as she comes over (hatT 91-99): worn upright its
  // brim would stand in the ground under her.
  const HAT_BACK = 84;             // deg: the hat hanging behind her head (hatT)
  const THROW = {
    P: {78: [-.10, .71, 1.34], 80: [0, 1.03, 1.45], 82: [.12, 1.17, 1.58], 84: [.2, 1.28, 1.72], 86: [.26, 1.37, 1.86], 88: [.28, 1.4, 2.0],
      90: [.28, 1.38, 2.13], 92: [.28, 1.36, 2.26], 94: [.27, 1.25, 2.38], 96: [.24, .96, 2.5], 98: [.15, .56, 2.76], 100: [.05, .3, 2.96]},
    PT: {78: 6, 80: 35, 82: 62, 84: 82, 86: 95, 88: 102, 90: 106, 92: 108, 94: 108, 96: 106, 98: 100, 100: 94},
    G: {78: [.33, 1.48, 1.74], 80: [.28, 1.4, 1.84], 82: [.24, 1.31, 1.96], 84: [.21, 1.21, 2.08], 86: [.2, 1.12, 2.19], 88: [.2, 1.04, 2.29],
      90: [.2, .97, 2.37], 92: [.22, .9, 2.43], 94: [.24, .83, 2.48], 96: [.26, .77, 2.52]},
    D: [.85, -.2, -.45], E: [-1, 0, 0],
  };
  const keyed = (tab, t) => {
    if (tab[t] !== undefined) return tab[t];
    const ts = Object.keys(tab).map(Number).sort((x, y) => x - y), b = ts.find(x => x > t), a = ts[ts.indexOf(b) - 1], u = (t - a) / (b - a);
    return Array.isArray(tab[a]) ? lerp3(tab[a], tab[b], u) : lerp(tab[a], tab[b], u);
  };
  for (let t = 79; t <= 100; t++) {
    const u = (t - 78) / 23, pt = keyed(THROW.PT, t), lf = t === 79 ? .6 : 1, Rt = rootAt('repel', t), Ps = keyed(THROW.P, t);
    const posN = [Ps[0] - Rt.p[0], Ps[1] - Rt.p[1] - HIP_Y, Ps[2] - Rt.p[2]];      // (her yaw 180: rig x = stage r, rig z = stage f)
    // the legs: up as she goes over (78-86), kept up through the fall and flopping down as she lands (98-101)
    const fly = t <= 86 ? Math.sin(Math.PI / 2 * (t - 78) / 8) : t <= 97 ? 1 : lerp(1, .55, (t - 97) / 3);
    const wb = sm((t - 78) / 4), w = sm((t - 90) / 6), w2 = sm((t - 96) / 4);
    // the sword hand: held on THROW.G to 96; 97-98 let go, the blade swung up; 99-100 down beside her as she lands (LIE's blade
    // at 100 = 101). Held, the blade sticks out to her left past the actor's right side, level and a little back (THROW.D, its
    // edge THROW.E back and down), turned there from the hook's line over 79-82: across her held forearm (which runs back from
    // her elbow to the actor's hands), so the wrist is not bent back past the held-prop limit (test_rig: the tip at least the
    // grip's distance + 0.62 of the blade from the elbow), the hilt keeps out of her own torso (V1 gripClear: pushes <= 0.2 b),
    // and the point clears both bodies and the root's floor
    const Gs = keyed(THROW.G, Math.min(t, 96));
    const bdir = vunit(slerpDir(HOOK.d, THROW.D, wb)), bedge = vunit(vadd(vmul([0, -1, 0], 1 - wb), vmul(THROW.E, wb)));
    // (97-100: let go, the blade swings up over her and down beside her left side, its edge to her right all the way (no roll),
    // to where it lies as she hits the ground at 101: along the ground at her left, the point toward her feet. It passes 17 degrees to her left of
    // straight up: through the vertical itself the rig's sword channels turn it over (146 degrees in a tick))
    const LAND = {G: [.416, .183, 3.035], d: [.1, 0, -.99]}, wl = (t - 96) / 5;
    const swing = () => { const up = vunit([.3, 1, 0]), d0 = vunit(THROW.D), d = wl <= .5 ? slerpDir(d0, up, wl * 2) : slerpDir(up, LAND.d, wl * 2 - 1);
      return blade(lerp3(toRig(Rt, Gs), toRig(Rt, LAND.G), sm(wl)), d, {pos: posN, yaw: 0, edge: [-1, 0, 0]}); };
    const sw = t <= 96 ? blade(toRig(Rt, Gs), bdir, {pos: posN, yaw: 0, edge: bedge}) : swing();
    k.k(t, {rot: [+pt.toFixed(1), 0, 0], pos: posN.map(x => +(x / kOf(lf)).toFixed(4)), lf,
      tor: [+lerp(17, lerp(-4, -18, w2), wb).toFixed(1), +lerp(-4, 0, wb).toFixed(1), +lerp(30, 0, wb).toFixed(1)],
      head: [+lerp(12, lerp(-14, -34, w2), sm((t - 78) / 2)).toFixed(1), +lerp(8, 0, wb).toFixed(1), +lerp(12, 0, wb).toFixed(1)],
      fL: [.15, +lerp(.1, .62, fly).toFixed(3), +lerp(-.06, -.34, fly).toFixed(3)], fR: [-.15, +lerp(.1, .4, fly).toFixed(3), +lerp(-.02, -.12, fly).toFixed(3)],
      ...sw, aR: [+lerp(-16, lerp(110, 30, w2), w).toFixed(1), +lerp(56, 70, w).toFixed(1), .95], hR: 'open', hatT: [+(HAT_BACK * sm((t - 91) / 8)).toFixed(1), 0, 0],
      pL: [.55, -.35, .75], skG: +(u * .5).toFixed(2), skIB: +(u * .08).toFixed(3), scHip: [+lerp(0, -72, Math.min(1, u * 2)).toFixed(1),
        +(-42 * wb - 12 * sm((t - 94) / 5)).toFixed(1)]}, 'l');   // (turned out from her hip all through the fall: it went through the actor's head, and dug into the ground as she drops off)
  }
  // R7-R9 (101-139, every tick): her pelvis on FLY.P (stage frame), pitched back on FLY.TH. She hits the ground at 101 and goes on over: up
  // to 1.75 b with the head down (108: the brim clears the ground; the hat settles on her head again 106-114), and sinks belly down, the
  // head toward the actor, to hang knee-high through the slow moment (118-128), the crown of the hat before the actor's knee. Kicked at 129
  // she flies back and turns up onto her feet (137). The pitch starts anew at the lens cut 102, a full turn less (the clip's cut: the parts
  // snap to their places there), so that she ends upright at 0
  const FLY = {
    P: {101: [0, .3, 3.0], 102: [0, .34, 3.0], 103: [0, .66, 3.02], 104: [0, 1.0, 3.05], 105: [0, 1.32, 3.08], 106: [0, 1.57, 3.1], 107: [0, 1.71, 3.12], 108: [0, 1.76, 3.14], 109: [0, 1.73, 3.15],
      110: [0, 1.64, 3.17], 111: [0, 1.5, 3.18], 112: [0, 1.35, 3.2], 114: [0, 1.07, 3.22], 116: [0, .87, 3.23], 118: [0, .75, 3.24], 120: [0, .7, 3.25], 129: [0, .64, 3.25],
      130: [0, .78, 3.9], 131: [0, .96, 4.7], 132: [0, 1.08, 5.5], 133: [0, 1.12, 6.25], 134: [0, 1.05, 6.95], 135: [0, .9, 7.6], 136: [0, .7, 8.1], 137: [0, .5, 8.4], 138: [0, .56, 8.6], 139: [0, .66, 8.8]},
    TH: {101: 94, 102: 95, 103: 102, 104: 115, 105: 132, 106: 150, 107: 168, 108: 186, 109: 203, 110: 218, 111: 231, 112: 242, 113: 251, 114: 258, 116: 270, 118: 278, 120: 282, 129: 287,
      130: 293, 131: 302, 132: 313, 133: 325, 134: 337, 135: 348, 136: 356, 137: 360, 139: 360},
    FL: {101: [.15, .3, -.2], 103: [.15, .44, -.32], 106: [.15, .5, -.3], 110: [.16, .28, -.12], 114: [.16, .14, .04], 118: [.16, .12, -.08], 129: [.16, .16, -.14], 131: [.16, .3, -.44], 134: [.18, .3, -.34], 137: [.25, .1, -.22], 139: [.25, .06, -.2]},
    FR: {101: [-.15, .2, -.1], 103: [-.15, .34, -.2], 106: [-.15, .3, -.14], 110: [-.16, .4, .06], 114: [-.16, .4, .16], 118: [-.16, .34, .1], 129: [-.16, .38, .04], 131: [-.16, .46, -.3], 134: [-.18, .4, -.1], 137: [-.25, .1, .2], 139: [-.25, .06, .2]},
    TOR: {101: [-18, 0, 0], 102: [-22, 0, 0], 105: [-24, 0, 0], 110: [-10, 0, 0], 114: [4, 0, 0], 118: [2, 4, 0], 129: [-4, 4, 0], 130: [-24, 2, 0], 132: [-30, 0, 0], 137: [-26, -4, 0], 139: [-10, 9, 0]},
    HEAD: {101: [-34, 0, 0], 103: [-34, 0, 0], 106: [-20, 0, 0], 110: [-8, 0, 0], 114: [-8, 0, 0], 118: [16, -8, 0], 129: [22, -10, 0], 130: [40, -6, 0], 133: [4, 0, 0], 137: [6, 4, 0], 139: [0, -4, 0]},
    // the sword hand and the blade seen from the pelvis: [to her left, along the spine, before her]
    G: {101: [.416, .043, -.117], 105: [.44, .1, .06], 111: [.42, .22, .4], 118: [.36, .27, .53], 129: [.37, .3, .5], 131: [.4, .5, .4], 134: [.44, .3, .3]},
    D: {101: [.1, -.99, -.07], 105: [.2, -.96, .1], 111: [.26, -.9, -.2], 118: [.25, -.88, -.4], 129: [.26, -.9, -.36], 132: [.3, -.8, .3], 134: [.4, -.7, .3]},
    AR: {101: [40, 76, .95], 104: [96, 60, .95], 109: [110, 44, .95], 114: [84, 24, .95], 118: [64, 16, .95], 129: [58, 18, .95], 130: [84, 40, .95], 133: [120, 40, .9], 136: [150, 22, .9], 139: [104, 32, .9]},
  };
  const endG = [.243, .884, -.29], endD = vunit([-.7, -.47, -.55]), endE = [.37, -.88, .29];     // the sword of the P2 stance (idle2) at the hand-back, from her root: hilt, blade, edge
  for (let t = 101; t <= 139; t++) {
    const Rt = rootAt('repel', t), P = keyed(FLY.P, t), th = keyed(FLY.TH, t), c = Math.cos(th * DEG), s = Math.sin(th * DEG), lf = t <= 134 ? 1 : {135: .7, 136: .3}[t] || 0;
    const posN = [P[0] - Rt.p[0], P[1] - Rt.p[1] - HIP_Y, P[2] - Rt.p[2]];
    // from the body's axes (left, along the spine, before) to the rig's: the spine (0, c, s), before her (0, s, -c)
    const out = ([x, y, z]) => [x, y * c + z * s, y * s - z * c], g = keyed(FLY.G, Math.min(t, 134)), d = keyed(FLY.D, Math.min(t, 134)), w = sm((t - 133) / 6);
    const G = lerp3(vadd([posN[0], posN[1] + HIP_Y, posN[2]], out(g)), endG, w), D = w > 0 ? slerpDir(vunit(out(d)), endD, w) : vunit(out(d));
    k.k(t, {rot: [+(t < 102 ? th : th - 360).toFixed(1), 0, 0], pos: posN.map(x => +(x / kOf(lf)).toFixed(4)), lf, tor: keyed(FLY.TOR, t), head: keyed(FLY.HEAD, t), fL: keyed(FLY.FL, t), fR: keyed(FLY.FR, t),
      ...blade(G, D, {pos: posN, yaw: 0, edge: w > 0 ? slerpDir([-1, 0, 0], vunit(endE), w) : [-1, 0, 0]}), aR: keyed(FLY.AR, t), hR: t >= 136 && t < 139 ? 'grip' : 'open', hatT: [+(HAT_BACK * (1 - sm((t - 106) / 8))).toFixed(1), 0, 0], hat: 'worn', plwR: 0,
      skG: t < 118 ? .5 : +lerp(.5, 0, sm((t - 129) / 6)).toFixed(2), skIB: t < 135 ? .08 : 0, scHip: [+lerp(lerp(-72, -54, sm((t - 103) / 9)), 0, sm((t - 129) / 7)).toFixed(1), +lerp(-54, 0, sm((t - 102) / 12)).toFixed(1)]}, 'l');
  }
  k.k(140, {...FULL(ST2), hat: 'worn', aR: [72, 31, .92]}, 'o');
  C('repel', k, {cuts: [102], src: 'v 215.6-222.6 (ref/hr_repel_5fps.jpg, gauntlet_repel.jpg; hr_design §3.4): the deflected dive, the lock, the seized wrist, the hilt on the hat, two cuts, back to back, the shoulder throw, the bounce, the slow moment before the kick, the kick, on her feet again'});
}

// =================================================================================================================================
// ending (1418 t = H; §3.5 E1-E17; v 296.5-373.1: ref/cs_ending.jpg, hr_duel_2_5fps.jpg). Her root: ROOTS.ending.
// The hat stays on her head all the time. In the parts where the player's figure is on the stage too, both clips are written on one clock
// (tools/player_motion/cine/clips.mjs `ending`); contacts: KP / CONTACTS (KE2-KL5, KE5, KA1-KA5).
// E1 0-54: crouched, the blade drawn back low; 12-22 in under the player's guard with a low spinning cut (cut_in 12), 24-32 back out of
//    reach, 34-50 the blade rises beside her, very slowly (raise 28);
// E2 the lunge 50-54 (lunge 50), five clashes 56 / 62 / 70 / 74 / 77 (lock 56, burst 70), the last one pressed to 80; shoved back 80-86 (shove 80);
// E3 / E4: out of the picture while the player turns over his hand (wheel 94); the charge 122-174: a low run at him, 0.4 b/t, in the
//    picture 122-144 and from 158 on (run 150), the coil 174-180, the burst 181-187 (1.04 b/t), the hard stop 187;
// E5 the cut into the clash at 190 (clash 190), the X lock at KE5 190-204;
// E6 206-306: in the air, seven close shots against the sky (the cuts 206 / 222 / 240 / 256 / 274 / 292): each is one move into or out of a clash -
//    a1 228 her diagonal, 248 the quick one, a2 262 her overhead, a3 286 cut on cut, a4 298-304 the upright lock, face to face;
// E7 306-338 thrown apart (off 306): one real fall (0.0123 b/t2), lands crouched (land 334), low among the reeds to 377;
// E8 / E9 378-: rises, the scabbard from the hip into the right hand (scab_up 388), raised upright 388-398, swung down to her right while
//    the left hand lifts the blade across to its mouth 398-418 (swing 398; every tick), the blade on its axis 418-426, slid in 426-450
//    (sheathe 426), seated (sheathed 452: the click); line 17 (420); the sheathed sword carried in the right hand from here on;
// E10 the smile 476-571 (line 18 at 494); E12 the head lowered (head_down 655; line 19 at 643), turned away 665-715 (turn 665: the
//    sequence turns the body; the feet step, the hat swaying), her back 715-775 (line 20 at 731), her face over her left shoulder
//    (look_back 775), one open hand chest-high 815-835 (hand 815), the smile 835-872; E14 half turned (line 21 at 936);
// E15 the moon gaze: head up 1016-1106 (gaze 1016); E16 the pivot 1118-1140 (pivot 1118; the feet step), the walk in 1140-1200 (walk
//    1140; line 22 at 1128), stops (stop 1200), the open-palm "let me see" 1206-1242 (gesture 1206);
// E17 the left hand to the brim 1262-1278 (brim 1262; line 23 at 1276), one blink 1330, the body, the head and the hat go down together
//    1336-1356 (pull 1336) until the brim covers her eyes, held; from 1403 on she turns to light and petals.
const KE5_G = {190: [.1, 1.2, -.55], 197: [.1, 1.2, -.55], 204: [.1, 1.21, -.54]};
const KE5_POS = {190: [0, -.1, .06], 197: [0, -.1, .05], 204: [0, -.09, .04]};
// her crouch in the ending's first picture (E1), the blade drawn back low at her left; `last` ends in it
const COIL = {...ST2, pos: [0, -.42, 0], rot: [0, -14, 0], tor: [-24, -10, 0], head: [12, 20, 0], fL: [.26, .1, -.34], fR: [-.26, .1, .34], gF: 0, gN: 0, gB: -104, gE: -34, gD: .62, cB: -146, cR: 0,
  th: -12, ed: -1, tw: 0, aR: [24, 40, .9], hat: 'worn', hR: 'open', face: 'calm'};
const ke5Lock = (t, G = KE5_G[t]) => xLock('ending', t, 'KE5', G, KE5_POS[t], {tor: [0, 14, 0]});
// (the parts of the ending that are seen from far or in slow motion) a run in place: the legs swing about the hip with a step every `n` ticks,
// the body thrown forward; the sequence carries her
{
  const k = Keys();
  // E1 0-54: crouched with the hat on, the blade drawn back low at her left; 12-22 in under the player's guard with a low spinning cut
  // (a full turn to her right, every tick; the player ducks under it), 24-32 back out of reach; 34-50 the blade rises beside her, very slowly
  k.k(0, FULL(COIL)).k(8, {pos: [0, -.44, 0], tor: [-26, -14, 0]}).k(11, {pos: [0, -.47, .02], rot: [0, -34, 0], tor: [-28, -20, 0], head: [14, 44, 0]}, 'i');
  const SPIN = {pos: [0, -.36, 0], ...blade([.56, 1.18, -.36], [.86, .06, -.5], {pos: [0, -.3, 0]})};
  k.all(every(12, 22, u => { const s = sm(u), yaw = -34 + 394 * s, near = Math.max(0, 1 - Math.abs(u - .55) * 2.2);
    return {...SPIN, pos: [0, +lerp(-.44, -.3, Math.sin(u * Math.PI)).toFixed(3), 0], rot: [-8 * Math.sin(u * Math.PI), +yaw.toFixed(1), 0], tor: [+(-20 + 8 * near).toFixed(1), +lerp(-20, 26, s).toFixed(1), 0], head: [6, +lerp(44, -20, sm(u * 1.4)).toFixed(1), 0],
      fL: [.2, +(.1 + .16 * Math.sin(u * Math.PI * 2) ** 2).toFixed(3), -.26], fR: [-.24, +(.1 + .16 * Math.cos(u * Math.PI * 2) ** 2 * Math.sin(u * Math.PI)).toFixed(3), .3], aR: [+lerp(24, -30, s).toFixed(1), 60, .92], hairS: +(-.8 * Math.sin(u * Math.PI)).toFixed(2),
      skW: +(.8 * Math.sin(u * Math.PI)).toFixed(2)}; }));
  k.k(24, {pos: [0, -.3, 0], rot: [0, 366, 0], tor: [-16, 26, 0], head: [2, -26, 0]}, 'o');
  k.k(25, {rot: [0, 6, 0]}, 'l');
  k.k(27, {...AIR, lf: .8, pos: [0, .06, .04], rot: [8, 4, 0], tor: [-4, 10, 0], head: [-2, -14, 0], fL: [.14, .44, -.3], fR: [-.15, .4, .1], hairS: .5, skW: -.6, aR: [40, 56, .9]}, 'o')
    .k(32, {...ST2, lf: 0, pos: [0, -.26, 0], rot: [0, 4, 0], tor: [-16, 8, 0], head: [2, -10, 0], fL: nF('L', .24, 0, -.26), fR: nF('R', -.24, 0, .3), gN: 0, gB: -60, gE: -30, gD: .64, cB: -20, th: -10, hairS: .2, skW: -.2, aR: [30, 44, .9]}, 'i');
  // (from here to 50 a quarter of the speed: the blade comes up beside her, its point toward the player)
  const RISE = {pos: [0, -.1, .02], G: [.42, 1.42, -.5], d: [-.02, .84, -.54]};
  k.k(49, {...ST, ...F_WIDE, pos: nP(...RISE.pos), rot: [0, 10, 0], tor: [-9, 6, 0], head: [-2, -12, 0], aR: [34, 60, .92], ...blade(RISE.G, RISE.d, {pos: RISE.pos, yaw: 10}), hairS: 0, skW: 0}, 'io');
  // E2: 50-54 the lunge (the sequence glides her in): off the ground for three ticks, the body thrown ahead of the root; 56 the first of five
  // clashes. EX: her grip and the blade through the point K at a contact tick; between two contacts both blades leave each other
  k.k(50, {pos: nP(0, -.2, .04), tor: [-14, 10, 0], head: [0, -14, 0], fL: nF('L', .18, 0, -.4), fR: nF('R', -.18, 0, .32)}, 'i')
    .k(52, {...AIR, lf: .9, pos: [0, .08, -.42], rot: [0, 20, 0], tor: [-16, 16, 0], head: [8, -26, 0], fL: [.15, .3, -.34], fR: [-.15, .42, .4], ...blade([.36, 1.5, -.72], [.36, .9, .1], {pos: [0, .08, -.42], yaw: 20}), aR: [30, 40, .85], hairS: -.8, skW: .7}, 'l')
    .k(54, {lf: 0, kL: ST.kL, kR: ST.kR, fL: nF('L', .2, 0, -.2), fR: nF('R', -.2, 0, .2), pos: nP(0, -.08, .02), rot: [0, 32, 0], tor: [-10, 16, 0], head: [0, -34, 0], ...blade([.24, 1.32, -.6], [.1, .98, -.18], {pos: [0, -.08, .02], yaw: 32})}, 'l');
  const EXB = (t, Kn, G, pos, x = {}, ease = 'l') => k.k(t, {...xLock('ending', t, Kn, G, pos), ...x}, ease);
  EXB(56, 'KE2', [.1, 1.04, -.6], [0, -.1, .06]); EXB(58, 'KE2', [.1, 1.04, -.6], [0, -.1, .06]);
  // 60 the blade is taken back to her right, 62 across; 65-67 back over her left, 70 the hard one; 72 / 74 and 76 / 77 two quick ones, 77-80 pressed
  k.k(60, {pos: nP(0, -.12, .14), rot: [0, 50, 0], tor: [-6, 34, 0], head: [-2, -56, 0], ...blade([-.34, 1.26, -.34], [-.72, .66, .1], {pos: [0, -.12, .14], yaw: 50}), aR: [30, 50, .8]}, 'o');
  EXB(62, 'KL2', [-.2, 1.2, -.56], [0, -.08, .02], {tor: [-10, 22, 0]}); EXB(63, 'KL2', [-.2, 1.2, -.56], [0, -.08, .02], {tor: [-10, 22, 0]});
  k.k(66, {pos: nP(0, -.16, .12), rot: [0, 26, 0], tor: [-2, -20, 0], head: [-2, -8, 0], ...blade([.52, 1.4, -.2], [.62, .74, .1], {pos: [0, -.16, .12], yaw: 26}), aR: [10, 40, .85]}, 'io');
  EXB(70, 'KL3', [.32, 1.24, -.62], [0, -.12, -.02], {tor: [-16, 6, 0]}, 'i'); EXB(71, 'KL3', [.32, 1.24, -.62], [0, -.12, -.02], {tor: [-14, 6, 0]});
  k.k(73, {pos: nP(0, -.12, .06), tor: [-8, 20, 0], ...blade([.0, 1.0, -.44], [-.5, .2, -.5], {pos: [0, -.12, .06], yaw: XL_YAW})}, 'o');
  EXB(74, 'KL4', [.02, .94, -.58], [0, -.14, .02], {tor: [-12, 18, 0]});
  k.k(76, {pos: nP(0, -.1, .1), tor: [-4, 2, 0], ...blade([.3, 1.24, -.42], [.3, .86, -.2], {pos: [0, -.1, .1], yaw: XL_YAW})}, 'o');
  EXB(77, 'KL5', [.1, 1.05, -.6], [0, -.1, .04]); EXB(80, 'KL5', [.1, 1.05, -.6], [0, -.1, .03]);
  // knocked apart 80-90 (the sequence carries her back): the blade knocked up, the heels off the ground, down again low
  k.k(83, {...AIR, lf: .8, pos: [0, .1, .1], rot: [14, 30, 0], tor: [10, 0, 0], head: [10, -20, 0], ...blade([.36, 1.7, -.1], [.6, .76, .2], {pos: [0, .1, .1], yaw: 30}), aR: [70, 60, .9], fL: [.15, .4, -.4], fR: [-.15, .3, -.1], hairS: -.7, skW: .7}, 'o')
    .k(90, {...ST2, ...LOW, lf: 0, rot: [0, 20, 0], pos: [0, -.36, 0], tor: [-20, -6, 0], head: [6, -16, 0], ...F_WIDE, gF: 0, gN: 0, gB: -90, gE: -30, gD: .62, cB: -120, cR: 0, th: -10, ed: -1, tw: 0, aR: [30, 50, .9], hairS: 0, skW: 0}, 'io').k(110, {});
  // E3 / E4: the charge at the player 122-174: a low run, a step every four ticks (every tick; RUN_B: the blade trails behind her left hip).
  // STRIDE: a foot's place under her, [forward, up] in blocks: it stands on its spot for two ticks (the ground passes under it at RUN_V,
  // seq.py), then swings through; the left one comes down at t % 8 = 6, so it is the front foot of the coil
  const STRIDE = [[.32, 0], [-.08, 0], [-.48, .02], [-.66, .3], [-.42, .46], [.02, .42], [.4, .34], [.52, .16]];
  const RUN_B = {gF: 0, gN: 0, gB: -112, gE: -36, gD: .62, cB: -150, cR: 0, th: -14, ed: -1, tw: 0};
  const RUN = (t0, t1) => { for (let t = t0; t <= t1; t++) { const L = STRIDE[(t + 2) % 8], R = STRIDE[(t + 6) % 8], s = Math.cos(((t + 2) % 8 + .6) / 4 * Math.PI);      // s = 1: the left leg in front
    k.k(t, {lf: 0, rot: [-34, 0, 0], pos: nP(0, +(-.15 - .04 * s * s).toFixed(3), 0), tor: [-14, +(-6 * s).toFixed(1), 0], head: [34, +(6 * s).toFixed(1), 0], fL: nF('L', .1, L[1], -L[0]), fR: nF('R', -.1, R[1], -R[0]),
      ...RUN_B, aR: [+(-30 + 30 * s).toFixed(1), 20, .9], hairS: -.8, skW: .7, hat: 'worn', hR: 'open', kL: [.12, 0, -1], kR: [-.12, 0, -1]}, 'l'); } };
  RUN(118, 172);
  // the coil 174-180: both feet set, she sinks over the rear leg; the burst E4.dash-E4.stop (1.04 b/t); the hard stop, the cut up into the clash
  k.k(174, {lf: 0, kL: ST.kL, kR: ST.kR, ...ST2, pos: [0, -.3, .06], rot: [0, 22, 0], tor: [-22, -8, 0], head: [12, -20, 0], fL: [.2, .1, -.42], fR: [-.26, .1, .4], ...RUN_B, aR: [-10, 24, .94], hairS: -.3, skW: .3}, 'l')
    .k(E4.dash - 1, {pos: [0, -.46, .12], rot: [0, 30, 0], tor: [-30, -16, 0], head: [18, -26, 0], fL: [.2, .1, -.42], fR: [-.26, .1, .4], gB: -128, gE: -30, cB: -160, th: -8, aR: [-20, 30, .9], hairS: .35, skW: -.3}, 'i')
    .k(E4.dash, {...AIR, lf: .9, pos: [0, -.12, -.45], rot: [0, 8, 0], tor: [-34, 6, 0], head: [26, -6, 0], fL: [.14, .2, -.5], fR: [-.14, .34, .62], ...RUN_B, aR: [-36, 14, .95], hairS: -.8, skW: .8}, 'l')
    .k(E4.stop - 1, {pos: [0, .3, -.5], fL: [.14, .34, -.44], fR: [-.14, .4, .66]}, 'l')
    .k(E4.stop, {lf: 0, kL: ST.kL, kR: ST.kR, pos: nP(0, -.26, .14), rot: [0, 26, 0], tor: [-4, 8, 0], head: [4, -26, 0], fL: nF('L', .22, 0, -.42), fR: nF('R', -.22, 0, .3), gB: -90, gE: -20, cB: -120, th: 10, aR: [10, 40, .85], hairS: -.6, skW: .6}, 'l');
  k.k(189, {rot: [0, 30, 0], pos: nP(0, -.14, 0), tor: [-12, 10, 0], head: [0, -30, 0], fL: nF('L', .22, 0, -.2), fR: nF('R', -.22, 0, .22),
    ...blade([-.1, .95, -.4], [.7, 0, -.7], {pos: [0, -.14, 0], yaw: 30}), aR: [20, 40, .8], hairS: -.3, skW: .3}, 'l');
  for (const t of [190, 192, 197, 205]) k.k(t, {...ke5Lock(t === 192 ? 190 : t === 205 ? 204 : t), hairS: 0, skW: 0, ...(t > 192 ? {tor: [-6, 14, 0]} : {})}, t <= 192 ? 'l' : 'io');
  // E6 206-306: the fight in the air. Every shot is a picture cut and starts from a place and a pose of its own. SKY(t, P, rot, x): her pelvis at
  // the stage point P, pitched / turned / rolled by rot; SKB: the grip and the blade's direction in the stage frame
  const inRig = (t, S) => rigOf('ending', t, S), dirRig = d => [d[0], d[1], d[2]];
  const SKY = (t, P, rot, x = {}, ease = 'l') => { const R0 = rootAt('ending', t).p; k.k(t, {lf: 1, rot, pos: [P[0] - R0[0], P[1] - R0[1] - HIP_Y, P[2] - R0[2]].map(v => +v.toFixed(3)), ...x}, ease); };
  const SKB = (t, P, yaw, G, d, edge) => { const R0 = rootAt('ending', t).p; return blade(inRig(t, G), dirRig(d), {pos: [P[0] - R0[0], P[1] - R0[1] - HIP_Y, P[2] - R0[2]], yaw, ...(edge ? {edge} : {})}); };
  const thruK = (t, P, yaw, G, Kn, edge) => SKB(t, P, yaw, G, vsub(KP[Kn], G), edge);
  const FLOAT = FULL({...ST, ...AIR, lf: 1, hat: 'worn', face: 'calm', hairF: 0, hairS: -.7, skW: .8, hR: 'open'});
  const LEGS = (a, b, c = 0) => ({fL: [.14, .42 + c, a], fR: [-.14, .42 - c, b]});
  // 2 (206-222), from behind the player: she comes diving after him out of the depth
  k.k(205, {});
  SKY(206, [-.5, 8.25, 5.55], [-34, 14, -10], {...FLOAT, tor: [-12, -14, 0], head: [22, -4, 0], ...LEGS(-.1, .4), ...RUN_B, aR: [-30, 40, .95]});
  SKY(213, [-.44, 8.12, 5.05], [-46, 6, 4], {tor: [-14, -18, 0], ...LEGS(.1, .46, .06)}, 'l');
  SKY(221, [-.34, 7.95, 4.35], [-54, -10, 14], {tor: [-10, -26, 0], head: [30, 8, 0], ...LEGS(.3, .5, .1), gB: -96, gE: 10, cB: -110, aR: [-60, 50, .95]}, 'l');
  // 3 (222-240), from the side: a1, her diagonal onto his guard at 228; both are thrown round by it
  { const P = [0, 7.86, 4.55];
    SKY(222, [0, 8.2, 4.95], [-22, 16, -16], {...FLOAT, tor: [-4, 26, 0], head: [8, -30, 0], ...LEGS(.2, .44), ...SKB(222, [0, 8.2, 4.95], 16, [-.3, 8.72, 4.45], [-.6, .74, .3]), aR: [30, 60, .9]});
    SKY(225, [0, 8.06, 4.78], [-22, 22, -10], {...SKB(225, [0, 8.06, 4.78], 22, [-.26, 8.7, 4.3], [-.5, .84, .05]), tor: [-4, 24, 0]});
    SKY(228, P, [-16, 30, -4], {tor: [-10, 6, 0], head: [4, -30, 0], ...thruK(228, P, 30, [.12, 8.12, 4.02], 'KA1'), ...LEGS(-.1, .4)}, 'i');
    SKY(230, [0, 7.88, 4.58], [-12, 30, 0], {...thruK(230, [0, 7.88, 4.58], 30, [.12, 8.12, 4.02], 'KA1')});
    SKY(239, [.1, 8.02, 5.05], [22, 52, 26], {tor: [6, -16, 0], head: [6, -34, 0], ...SKB(239, [.1, 8.02, 5.05], 52, [.52, 8.3, 4.82], [.7, .2, .5]), aR: [70, 60, .92], ...LEGS(-.4, .1, .1)}, 'o'); }
  // 4 (240-256), from above behind her hat: a small one at 248
  { const P = [.05, 7.78, 4.42];
    SKY(240, [.2, 8.05, 4.95], [-8, -20, 24], {...FLOAT, tor: [-6, -30, 0], head: [6, 26, 0], ...LEGS(-.3, .3), ...SKB(240, [.2, 8.05, 4.95], -20, [.72, 8.4, 4.72], [.7, .66, .2]), aR: [20, 60, .9]});
    SKY(248, P, [-18, 8, 6], {tor: [-10, -4, 0], head: [6, -6, 0], ...thruK(248, P, 8, [.3, 8.02, 3.98], 'KA5'), ...LEGS(.1, .4)}, 'i');
    SKY(249, P, [-18, 8, 6], {...thruK(249, P, 8, [.3, 8.02, 3.98], 'KA5')});
    SKY(255, [-.2, 7.6, 4.62], [-6, 34, -18], {tor: [-4, 26, 0], head: [2, -34, 0], ...SKB(255, [-.2, 7.6, 4.62], 34, [-.5, 7.95, 4.25], [-.7, .3, -.4]), ...LEGS(-.2, .3)}, 'o'); }
  // 5 (256-274), from below: a2 at 262, her overhead cut onto the guard over his head
  { const P = [0, 8.3, 4.12];
    SKY(256, [.1, 8.62, 4.55], [-4, 10, -14], {...FLOAT, tor: [2, 10, 0], head: [14, -16, 0], ...LEGS(-.3, .34, .1), ...SKB(256, [.1, 8.62, 4.55], 10, [.4, 9.12, 4.1], [.3, .88, .3]), aR: [40, 70, .9]});
    SKY(259, [.05, 8.48, 4.34], [-14, 4, -8], {...SKB(259, [.05, 8.48, 4.34], 4, [.36, 9.08, 3.92], [.24, .96, .0])});
    SKY(262, P, [-26, 0, -4], {tor: [-12, -4, 0], head: [22, -4, 0], ...thruK(262, P, 0, [.2, 8.74, 3.54], 'KA2', [0, 0, -1]), ...LEGS(.2, .46)}, 'l');
    SKY(264, P, [-28, 0, -2], {...thruK(264, P, 0, [.2, 8.74, 3.54], 'KA2', [0, 0, -1])});
    SKY(273, [.3, 8.62, 4.5], [24, -26, 30], {tor: [10, -14, 0], head: [4, 20, 0], ...SKB(273, [.3, 8.62, 4.5], -26, [.78, 8.98, 4.26], [.6, .7, .2]), aR: [90, 50, .92], ...LEGS(-.44, -.1, .1)}, 'o'); }
  // 6 (274-292), past her: the slow beat 274-284 (the blade drawn back), a3 at 286 cut on cut (the picture goes white)
  { const P = [.1, 7.72, 4.42];
    SKY(274, [.16, 7.76, 4.78], [-6, 44, -12], {...FLOAT, tor: [-4, 30, 0], head: [2, -58, 0], ...LEGS(-.1, .4), ...SKB(274, [.16, 7.76, 4.78], 44, [-.32, 7.98, 4.72], [-.6, .3, .7]), aR: [10, 60, .92]});
    SKY(283, [.13, 7.75, 4.64], [-12, 50, -6], {tor: [-6, 36, 0], head: [2, -64, 0], ...SKB(283, [.13, 7.75, 4.64], 50, [-.34, 7.92, 4.62], [-.7, .16, .66])}, 'io');
    SKY(284, [.12, 7.74, 4.56], [-14, 40, -5], {tor: [-8, 30, 0], ...SKB(284, [.12, 7.74, 4.56], 40, [-.3, 7.86, 4.36], [-.86, .1, .1]), head: [2, -50, 0]});
    SKY(285, [.11, 7.73, 4.48], [-15, 30, -4], {tor: [-10, 20, 0], ...SKB(285, [.11, 7.73, 4.48], 30, [-.14, 7.84, 4.08], [-.6, .1, -.6]), head: [2, -36, 0]});
    SKY(286, P, [-16, 22, -2], {tor: [-12, 8, 0], head: [2, -26, 0], ...thruK(286, P, 22, [.1, 7.8, 3.98], 'KA3'), ...LEGS(.2, .44)});
    SKY(288, P, [-16, 22, -2], {...thruK(288, P, 22, [.1, 7.8, 3.98], 'KA3')});
    SKY(291, [.14, 7.76, 4.6], [-4, 26, 6], {tor: [-2, 0, 0], ...SKB(291, [.14, 7.76, 4.6], 26, [.2, 7.98, 4.12], [.2, .9, -.3])}, 'o'); }
  // 7 (292-306), from the side: the upright lock at KA4, face to face
  { const P0 = [0, 7.42, 4.42], PK = t => [0, 7.42 - (t - 298) * .01, 4.3 - (t > 298 ? .01 * (t - 298) : 0)], up = t => ({...thruK(t, PK(t), 34, [.07, 7.64, 3.72], 'KA4')});
    SKY(292, P0, [-2, 30, 6], {...FLOAT, tor: [-2, 10, 0], head: [2, -34, 0], ...LEGS(-.16, .3), ...SKB(292, P0, 30, [.16, 7.7, 3.9], [.1, .98, .2]), aR: [30, 60, .9]});
    SKY(298, PK(298), [-6, 34, 2], {tor: [-6, 12, 0], head: [2, -38, 0], ...up(298)}, 'i');
    SKY(301, PK(301), [-7, 34, -3], {tor: [-7, 12, 0], ...up(301)}, 'l');
    SKY(305, PK(305), [-8, 34, -9], {tor: [-8, 12, 0], ...up(305)}, 'l'); }
  // E7 306-334: thrown apart, she falls to her mark (the sequence's arc is her fall): the body opened by the blow, laid back, the legs
  // under her for the landing; crouched among the reeds, still, to 378
  const DROP = [[306, 8, [-.3, .1]], [310, 30, [-.36, -.1]], [316, 50, [-.42, -.3]], [321, 40, [-.4, -.34]], [326, 18, [-.26, -.1]], [330, 4, [-.1, .1]]];
  for (const [t, pt, [a, b]] of DROP) k.k(t, {...(t === 306 ? {...FLOAT, tor: [8, 0, 0], aR: [80, 70, .95], gN: 0, gF: 0, gB: -84, gE: 6, gD: .68, cB: -60, cR: 0, th: 10, ed: -1, tw: 0, hR: 'open'} : {}), lf: 1, rot: [pt, 10, 0], pos: [0, .0, 0],
    head: [t < 324 ? -14 : 8, -4, 0], tor: [t < 312 ? 10 : t < 324 ? -26 : -14, 0, 0], ...LEGS(a, b), hairS: t < 326 ? .6 : -.3, skW: t < 326 ? -.7 : .6}, 'l');
  k.k(334, {...FULL(ST2), ...LOW, pos: [0, -.46, 0], rot: [0, 10, 0], tor: [-30, 4, 0], head: [14, -8, 0], fL: [.27, .1, -.32], fR: [-.27, .1, .34], gB: -98, gE: -30, gD: .64, cB: -112, th: -20, aR: [50, 60, .9], hat: 'worn', hairS: -.5, skW: .5}, 'l')
    .k(338, {pos: [0, -.5, 0], tor: [-33, 4, 0], hairS: .2, skW: -.2}, 'o').k(348, {pos: [0, -.46, 0], tor: [-28, 4, 0], hairS: 0, skW: 0}, 'io').k(362, {head: [18, -8, 0], tor: [-29.4, 4, 0]}).k(377, {head: [15, -6, 0], tor: [-28, 4, 0]});
  // E9 378-452 (a picture cut: nearer, toward the moon): she comes up out of the reeds, the hat first
  const RISE0 = {...ST2, ...LOW, pos: [0, -.5, 0], rot: [0, 0, 0], tor: [-34, 0, 0], head: [-6, 0, 0], ...F_WIDE, ...blade([.46, .62, -.24], [.6, -.36, .6], {pos: [0, -.5, 0], yaw: 0, edge: [0, 0, -1]}), rh: 0, aR: [16, 20, .95], hairS: 0, skW: 0, hat: 'worn', hR: 'grip', hsR: 1};
  k.k(378, RISE0, 'l');
  // E9: she straightens 380-398 out of the reeds, the hat first; the sword comes up at her left side and stands upright 398-408; the scabbard
  // from the hip into the right hand 388, held low at her right side; both swing onto one axis 409-422 (SHEATHE); in 426-450
  const L1 = (a, b, u) => +lerp(a, b, u).toFixed(1), L2 = (a, b, u) => +lerp(a, b, u).toFixed(2);
  const SH0 = {gF: 0, gB: -58.4, gE: 21.3, gD: 1.01, cB: 90, cR: 0, th: -25, ed: -1, tw: -60};   // the free blade = the on-axis pose at sh .22
  const UPR = {gB: -56.8, gE: -6.9, gD: .626, cB: 60, th: 83.5, tw: -60};                          // the sword upright (= SHEATHE.from)
  const SCL = {scB: 84, scE: -34, scR: 0, scOff: .14, aR: [30, 30, .92]};                           // the scabbard low at her right side
  k.k(382, RISE0, 'l');      // (still for the first ticks of the shot)
  { const LB = [[.46, .62, -.24], [.6, -.36, .6]], UB = [[.52, 1.2, -.34], [-.098, .9936, -.057]], SCK = [[388, HIP_DIR], [392, {scB: 92, scE: -34, scR: -60, scOff: .2}], [398, SCL]];
    for (let t = 383; t <= 398; t++) {
      const u = sm((t - 382) / 16), g = sm((t - 384) / 14), p = {pos: [0, +lerp(-.5, -.04, u).toFixed(4), 0], tor: [+lerp(-34, -4, u).toFixed(2), 0, 0], head: [+(-6 + 14 * Math.sin(Math.PI * u) * (1 - u)).toFixed(2), 0, 0],
        fL: lerp3(F_WIDE.fL, F_ST.fL, u), fR: lerp3(F_WIDE.fR, F_ST.fR, u), aR: lerp3([16, 20, .95], SCL.aR, u)};
      Object.assign(p, t < 398 ? blade(lerp3(LB[0], UB[0], g), slerpDir(LB[1], UB[1], g), {pos: p.pos, yaw: 0, edge: [0, 0, -1]}) : UPR);
      if (t >= 388) { const i = Math.min(SCK.length - 2, SCK.findLastIndex(([a]) => a <= t)), [ta, A_] = SCK[i], [tb, B_] = SCK[i + 1], v = (t - ta) / (tb - ta);
        for (const n of ['scB', 'scE', 'scR', 'scOff']) p[n] = +lerp(A_[n], B_[n], v).toFixed(3);
        p.hsR = t === 388 ? 1 : 0; if (t === 388) p.scab = 'hand'; if (t >= 391) p.pR = [.6, -.4, .4]; }
      k.k(t, p, 'l');
    } }
  k.k(408, {sh: .22});
  k.all(every(409, 422, u => { const sv = sm(u);
    return {scB: L1(SCL.scB, 90, sv), scE: L1(SCL.scE, -25, sv), aR: [L1(SCL.aR[0], 40, u), L1(SCL.aR[1], 34, u), L2(SCL.aR[2], .95, u)], scOff: L2(SCL.scOff, .12, u), gF: 0, gB: L1(UPR.gB, SH0.gB, sv),
      gE: L1(UPR.gE, SH0.gE, sv), gD: L2(UPR.gD, SH0.gD, sv), cB: L1(UPR.cB, SH0.cB, sv), cR: 0, th: L1(UPR.th, SH0.th, sv), ed: -1, tw: L1(UPR.tw, SH0.tw, sv),
      pL: [L2(.55, .9, u), L2(-.35, .3, u), L2(.75, .2, u)], tor: [-4, 0, 0]}; }));
  // the left hand stays on the seated hilt at the click (452) and lets go at 453
  // (12-22g: she holds the sheathed sword across until the lens cut to E10 at 470, where the carry at her side snaps in: it swung
  // down there in five ticks, in the middle of the close shot)
  k.k(426, {shW: 1, sh: .22}, 'io').k(450, {sh: .97, aR: [40, 5, .9], pL: [.8, 0, .5]}, 'io').k(452, {sword: 'sheathed', sh: 1}).k(453, {hold: 0, hL: 'open', aL: [34, -70, 1]}, 'l')
    .k(467, {aL: [4, 10, .97], pL: [.55, -.35, .75], shW: 0, sh: 0, tor: [-3, 0, 0], head: [-6, 0, 0]}, 'io')
    .k(468, {...F_TOG, pos: [0, -.02, 0]}).k(469, {}).k(470, {aR: [20, 14, .92], scB: 8, scE: -22, scOff: .2});
  // E10 the smile (head a little tilted) 476-575; as she speaks the head turns a little aside at 498, back at 520, aside again at 544
  // (from here to the hat tip every still pose breathes: the chest opens and sinks over about two seconds, the head stays level)
  k.k(476, {face: 'smile', head: [-4, -4, 6]}).k(490, {head: [-5, -4, 6.3], tor: [-1.4, 0, .4]}).k(504, {head: [-5.4, -10, 7], tor: [-.4, 0, .7]}).k(519, {head: [-3, -10, 7.4], tor: [-3.6, 0, 0]})
    .k(527, {head: [-2.6, 0, 5], tor: [-3.8, 0, 0]}).k(542, {head: [-5.2, 0, 5], tor: [-.4, 0, .7]}).k(551, {head: [-5, -7, 7], tor: [-1.2, 0, .5]}).k(571, {head: [-4, -4, 6], tor: [-3, 0, 0]}).k(581, {face: 'calm', head: [-6, 0, 2]})
    .k(603, {head: [-7.4, 0, 2], tor: [-.6, 0, .6]}).k(623, {head: [-5.4, 0, 2], tor: [-3.8, 0, 0]});
  // E12: the head lowered 647-655; the turn away 665-715 (the sequence turns the body; the feet step, the hat swaying); her face
  // over her left shoulder 775-789, one open hand chest-high 815-835, the smile 835-872
  k.k(643, {head: [-7, 0, 1.5], tor: [-1, 0, .5]}).k(655, {head: [-22, 0, 0], tor: [-6, 0, 0]}, 'io').k(665, {});
  // (the root turns at an even 3.6 deg/t: the clip's own yaw gives it a soft start and lets it run out at 721; the head looks round first,
  // the chest follows it, the arms trail and swing past; five steps, the chest over the standing foot)
  const hump = (t, a, b, c, d) => sm((t - a) / (b - a)) * (1 - sm((t - c) / (d - c)));
  for (let t = 665; t <= 735; t += 2) {
    const yaw = 180 * (sm((t - 665) / 56) - Math.min(1, (t - 665) / 50)), i = Math.floor((t - 667) / 10), v = t - 667 - i * 10;
    const up = i >= 0 && i < 5 && v < 7 ? Math.sin(Math.PI * v / 7) : 0, L = i % 2 ? 0 : up, Rt = i % 2 ? up : 0, wL = hump(t, 667, 674, 707, 714), wR = hump(t, 677, 684, 697, 704);
    const go = hump(t, 665, 681, 697, 721), past = hump(t, 713, 722, 723, 735), eye = hump(t, 663, 677, 691, 713), up2 = sm((t - 679) / 38);
    k.k(t, {rot: [0, +yaw.toFixed(2), 0], pos: [0, +(-.02 + go * (.02 * up - .012)).toFixed(4), 0],
      fL: [+(.1 + .03 * wL).toFixed(4), +(.1 + .14 * L).toFixed(4), +(-.03 - .03 * wL - .04 * L).toFixed(4)], fR: [+(-.1 - .03 * wR).toFixed(4), +(.1 + .14 * Rt).toFixed(4), +(.04 + .04 * Rt).toFixed(4)],
      tor: [+(-6 + 2 * up2 - go + 1.5 * past).toFixed(2), +(8 * go + 3 * past).toFixed(2), +(2 * (L - Rt)).toFixed(2)],
      head: [+(-22 + 12 * up2 - past).toFixed(2), +(18 * eye - 3 * past).toFixed(2), +(2 * (Rt - L) + 3 * eye).toFixed(2)],
      aL: [+(4 - 11 * go + 6 * past).toFixed(2), +(10 + 4 * go).toFixed(2), .97], aR: [+(20 + 5 * go - 3 * past).toFixed(2), +(14 + 3 * go).toFixed(2), .92]}, 'l');
  }
  k.k(746, {head: [-9.4, 0, 0], tor: [-1, 0, .7]}).k(757, {head: [-5, 0, 0], tor: [-4.6, 0, 0]}).k(775, {head: [-7, 0, 0], tor: [-1.6, 0, .5]})
    .k(789, {head: [-4, -70, 0], tor: [-3, -20, 0]}, 'io').k(802, {head: [-5.4, -70, 0], tor: [-.8, -20, .6]}).k(815, {head: [-4, -70, 0], tor: [-3, -20, 0]}).k(827, {hL: 'open', aL: [42, -6, .70], frL: 60, pL: [.6, -.4, .5]}, 'io')
    .k(835, {face: 'smile'}).k(848, {head: [-5.4, -69, 0], tor: [-.8, -20, .6]}).k(872, {head: [-4, -70, 0], tor: [-3, -20, 0]})
    .k(884, {face: 'calm', aL: [4, 10, .97], frL: 0, pL: [.55, -.35, .75], head: [-4, -30, 0], tor: [-3, -10, 0]}, 'io').k(907, {head: [0, 0, 0], tor: [-2, 0, 0]}, 'io');
  // E14: she walks on toward the moon 908-936 (the sequence carries her), seen from behind with the actor; E15 (936-1118) the back of her
  // head before the moon: the head comes up to it 966-992
  k.k(908, {}).all(walk(908, 936, {P: 16, s: .5, lean: -3}));
  k.k(938, {...F_TOG, pos: [0, -.02, 0], rot: [0, 0, 0], tor: [-2, 0, 0], aL: [4, 10, .97], head: [-2, 3, 0]}, 'io').k(952, {head: [-3.4, 4, 0], tor: [-.6, 0, .6]}).k(966, {head: [-2, 4, 0], tor: [-2.6, 0, 0]})
    .k(992, {head: [15, 1, 0], tor: [0, 0, 0]}, 'io').k(1014, {head: [13.6, 1.6, 0], tor: [1.4, 0, .7]}).k(1038, {head: [16.4, 2, 0], tor: [-2.4, 0, 0]}).k(1062, {head: [14.4, 1, 0], tor: [1, 0, .6]}).k(1106, {head: [16, 2, 0], tor: [-1.6, 0, .3]}).k(1117, {});
  // E16: the pivot 1118-1140 (the sequence turns the body): the feet step, the sheathed sword stays at her side (12-22g: it swept flat
  // behind her legs, its hilt through her belly, and flipped back at 1200-1204)
  k.k(1118, {head: [4, 2, 0], tor: [-1, 0, 0]}, 'l').k(1122, {fL: [.13, .24, -.08], head: [1, 16, 2], tor: [-1.4, 5, .5]}).k(1126, {fL: [.13, .1, -.04], aR: [10, 20, .94], head: [-1, 25, 3], tor: [-1.8, 8, 0]});
  k.all(every(1127, 1135, u => ({aR: [+lerp(10, -20, u).toFixed(1), +lerp(20, 24, u).toFixed(1), .94],
    head: [+lerp(-1.2, -3.6, u).toFixed(1), +lerp(25, 7, sm(u)).toFixed(1), +lerp(3, 1, u).toFixed(1)], tor: [-2, +lerp(8, 4, sm(u)).toFixed(1), 0]})));
  k.k(1136, {fR: [-.13, .24, .06], head: [-3.8, 5, .8], tor: [-2, 3.4, 0]}).k(1140, {...F_ST, fR: [-.14, .1, .1], head: [-4, 0, 0], tor: [-2, 0, 0], pos: [0, -.04, 0], aR: [14, 16, .95]});
  // the walk in 1140-1200 (16-t cycle at 0.075 b/t), the sheathed sword carried at her side; stops
  k.all(walk(1140, 1200, {P: 16, s: .5, lean: -4}));
  k.k(1204, {...F_TOG, pos: [0, -.02, 0], rot: [0, 0, 0], tor: [-2, 0, 0], aL: [4, 10, .97], scB: 8, scE: -22, aR: [14, 14, .94]}, 'io');
  // the open-palm "let me see" 1206-1242, the closed-lip smile after
  k.k(1206, {}).k(1216, {hL: 'open', aL: [70, 6, .7], frL: 90, pL: [.6, -.4, .5], head: [-2, -4, 3]}, 'io').k(1236, {aL: [74, 4, .72]})
    .k(1246, {aL: [6, 10, .97], frL: 0, head: [-4, 0, 0]}, 'io').k(1252, {face: 'smile'}).k(1262, {});
  // E17: the hat tip: the left hand to the brim 1262-1278, one blink 1330; the body, the head and the hat go down together 1336-1356 until the
  // brim covers her eyes, held 1356-1384, a little up again to the end. The bow is the head's: the hat itself turns only 8 deg and
  // sits .06 higher, so that the hair of her crown stays under the brim (at 19 deg its front corner stands .15 above it)
  k.k(1278, {hL: 'brim', bwL: 1, bzL: 50, aL: [120, 30, .9], pL: [.9, -.5, .2], frL: 0, head: [-4, 0, 0]}, 'o').k(1303, {head: [-5.4, 0, 0], tor: [.6, 0, .6]}).k(1322, {head: [-3.4, 0, 0], tor: [-2.8, 0, 0]}).k(1329, {})
    .k(1330, {face: 'closed'}, 'l').k(1334, {face: 'smile'}, 'l').k(1336, {head: [-4, 0, 0], tor: [-2, 0, 0]})
    .k(1356, {tor: [-11, 0, 0], head: [-27, 2, -4], hatT: [-8, 8, .06], pos: [0, -.06, 0]}, 'io').k(1370, {tor: [-10.4, 0, .3], head: [-27.6, 2, -4]}).k(1384, {tor: [-11, 0, 0], head: [-27, 2, -4]})
    .k(1412, {tor: [-9.6, 0, 0], head: [-25, 2, -4], hatT: [-8, 8, .06]}, 'io').k(1418, {});
  C('ending', k, {cuts: [206, 222, 240, 256, 274, 292, 306, 378, 452, 470, 908, 1118], fresh: [378], src: 'v 296.5-373.1 (ref/cs_ending.jpg, hr_duel_2_5fps.jpg; hr_design §3.5): the low cut in, five clashes, the run and the clash, the fight in the air, the fall, the sheathing, the turn away, the moon, the greeting and the hat tip'});
}

// =================================================================================================================================
// last (140 t; the scene at 5 % right before the ending). Her root: ROOTS.last.
{
  const k = Keys();
  // the head channel for a wanted face direction [pitch, yaw, roll] in the stage (yaw 0 = +f), whatever the body does
  const qm = (a, b) => [a[3] * b[0] + a[0] * b[3] + a[1] * b[2] - a[2] * b[1], a[3] * b[1] - a[0] * b[2] + a[1] * b[3] + a[2] * b[0], a[3] * b[2] + a[0] * b[1] - a[1] * b[0] + a[2] * b[3], a[3] * b[3] - a[0] * b[0] - a[1] * b[1] - a[2] * b[2]];
  const HW = (t, rot, tor, [p, y, r = 0]) => { const C = qm(qm(quat([0, rot[1], 0]), quat([rot[0], 0, rot[2]])), quat(tor)), Q = qm([-C[0], -C[1], -C[2], C[3]], quat([p, y - rootAt('last', t).yaw, r])), [x, yy, z, w] = Q;
    return [Math.atan2(2 * (yy * z + x * w), 1 - 2 * (x * x + yy * yy)), Math.asin(Math.max(-1, Math.min(1, 2 * (yy * w - x * z)))), Math.atan2(2 * (x * yy + z * w), 1 - 2 * (yy * yy + z * z))].map(v => +(v / DEG).toFixed(1)); };
  // stage helpers: a spot [r, f] seen from the pelvis (offset pos in blocks, yaw); a sole (h over the ground) or a hand (at the height h) on it; her body over [r, f]
  const spot = (t, [r, f], pos, yaw) => { const [x, , z] = rigOf('last', t, [r, 0, f]), a = yaw * DEG, dx = x - pos[0], dz = z - pos[2]; return [dx * Math.cos(a) - dz * Math.sin(a), dx * Math.sin(a) + dz * Math.cos(a)]; };
  const FT = (t, side, p, pos, yaw, h = 0) => { const [x, z] = spot(t, p, pos, yaw); return nF(side, x, h, z); };
  const HT = (t, [r, u, f], pos, yaw) => { const [x, z] = spot(t, [r, f], pos, yaw); return nH(x, u, z); };
  const over = (t, [r, f], y) => { const [x, , z] = rigOf('last', t, [r, 0, f]); return [+x.toFixed(3), y, +z.toFixed(3)]; };
  // the blade by the stage: the grip point and the direction (azimuth: 0 = +f, 90 = +r; elevation)
  const az = (a, e) => [Math.cos(e * DEG) * Math.sin(a * DEG), Math.sin(e * DEG), Math.cos(e * DEG) * Math.cos(a * DEG)];
  const dirRig = (t, d) => { const a = rootAt('last', t).yaw * DEG, c = Math.cos(a), s = Math.sin(a); return [-d[0] * c + d[2] * s, d[1], -d[0] * s - d[2] * c]; };
  const BL = (t, G, d, pos, yaw) => blade(rigOf('last', t, G), dirRig(t, d), {pos, yaw});
  // one pose by the stage: body [r, f] and height, pelvis yaw (over the root's), its pitch, chest, face, soles [r, f, h], grip + azimuth + elevation, the free arm(s)
  const PS = (t, {at, y, yaw = 0, tilt = 0, tor, face, L, R: Rf, G, a, e, ...x}, ease = 'l') => {
    const pos = over(t, at, y), rot = [tilt, yaw, 0];
    k.k(t, {lf: 0, pos: nP(...pos), rot, tor, head: HW(t, rot, tor, face), fL: FT(t, 'L', L, pos, yaw, L[2]), fR: FT(t, 'R', Rf, pos, yaw, Rf[2]), ...(G ? BL(t, G, az(a, e), pos, yaw) : {}), ...x}, ease); };

  // 0-49: the cut of `repel` 0 on his guard; away from 5 on
  const CUT = r0Pose(0), NUDGE = nP(-.035, .02, .01);      // (a finger's breadth over, so that her blade meets his at KF1)
  k.k(0, FULL({...ST, ...CUT, pos: CUT.pos.map((v, i) => +(v + NUDGE[i]).toFixed(4))})).k(4, {}).k(5, {vis: 0}, 'l').k(49, {});
  // 50-52: thrown out of the flower (ending 82-84)
  k.k(50, {vis: 1, lf: .8, pos: [0, .07, .09], rot: [12.4, 32, 0], tor: [7.6, 1.6, 0], head: [8.7, -22.2, 0], fL: [.16, .37, -.39], fR: [-.16, .28, -.05], ...blade([.37, 1.64, -.17], [.66, .75, .06], {pos: [0, .07, .09], yaw: 32}), aR: [64, 58, .89]}, 'l')
    .k(51, {pos: [0, .1, .1], rot: [14, 30, 0], tor: [10, 0, 0], head: [10, -20, 0], fL: [.15, .4, -.4], fR: [-.15, .3, -.1], ...blade([.36, 1.7, -.1], [.6, .76, .2], {pos: [0, .1, .1], yaw: 30}), aR: [70, 60, .9]}, 'l')
    .k(52, {pos: [0, .05, .09], rot: [12.6, 29, 0], tor: [6, -.6, 0], head: [9.6, -19.6, 0], fL: [.16, .37, -.38], fR: [-.16, .28, -.06], ...blade([.40, 1.62, -.12], [.68, .69, .21], {pos: [0, .05, .09], yaw: 29}), aR: [66, 59, .9]}, 'l');
  // 53-58 the slide: both heels plough, she sinks deep against it and stops dead in the crouch of ending 334; 59-60 the weight settles
  const RS = -.27;      // (over ROOTS.last's -.2: the scabbard beside his head stands clear of her brim)
  const SL = [ // t, body f, y, yaw, tor, face, grip (from the body: left, up, forward), az, el, soles (from the body: right, forward), aR
    [53, 6.30, -.16, 22, [-20, -2, 4], [-28, 4, 2], [.60, 1.22, .34], -44, 18, [-.26, .40], [.27, -.32], [80, 40, .97]],
    [54, 5.76, -.26, 19, [-34, -2, 5], [-35, 2, 3], [.62, 1.04, .30], -58, 6, [-.27, .46], [.27, -.38], [82, 44, .97]],
    [55, 5.32, -.33, 15, [-45, 0, 5], [-40, 0, 3], [.62, .90, .22], -74, -6, [-.26, .46], [.26, -.40], [76, 48, .97]],
    [56, 5.00, -.36, 12, [-49, 2, 4], [-42, -2, 2], [.60, .82, .14], -89, -14, [-.24, .41], [.24, -.38], [64, 54, .96]],
    [57, 4.80, -.345, 11, [-43, 3, 2], [-41, -2, 1], [.58, .80, .08], -98, -18, [-.21, .32], [.21, -.32], [55, 58, .94]],
  ];
  for (const [t, f, y, yaw, tor, face, [gl, gu, gf], a, e, l, r, aR] of SL) PS(t, {at: [RS, f], y, yaw, tor, face, L: [RS + l[0], f + l[1], 0], R: [RS + r[0], f + r[1], 0], G: [RS - gl, gu, f + gf], a, e, aR});
  const LOW2 = {pos: nP(-.2 - RS, -.298, 0), rot: [0, 10, 0], tor: [-30, 4, 0], head: [-8, -8, 0], fL: [.27, .1, -.32], fR: [-.27, .1, .34], kL: ST.kL, kR: ST.kR, gF: 0, gN: 0, gB: -98, gE: -30, gD: .64, cB: -112, cR: 0, th: -20, ed: -1, tw: 0, aR: [50, 60, .9]};
  k.k(58, {lf: 0, ...LOW2, tor: [-25, 4, 0], head: [-13, -8, 0]}, 'l').k(59, {tor: [-31, 4, 0], head: [-7, -8, 0]}, 'l').k(60, {...LOW2}, 'l').k(61, {});
  // 62-64 the scabbard is torn off her right hip: the hip goes with it, the chest after it; back by 64, then still
  const F58 = {L: [RS - .192, 4.945, 0], R: [RS + .19, 4.442, 0]}, JOLT = (t, f, yaw, roll, tor, head) => { const pos = over(t, [RS, f], -.298); k.k(t, {pos: nP(...pos), rot: [0, yaw, roll], tor, head, fL: FT(t, 'L', F58.L, pos, yaw, 0), fR: FT(t, 'R', F58.R, pos, yaw, 0)}, 'l'); };
  k.k(62, {scab: 'gone'}, 'l'); JOLT(62, 4.66, 17, 2, [-31, 0, 0], [-8, -11, -2]); JOLT(63, 4.68, 13, 1, [-31, 8, 1], [-8, -13, -1]);
  k.k(64, {...LOW2}, 'l').k(71, {});
  // 72-77 (a picture cut) the whirl on the spot into the drawn bow: the head snaps round over her right shoulder first, the body winds up behind it;
  // 76-77 the blade level under her chin, the free hand out along it at him
  const WH = [ // t, body [r, f], y, yaw over the root's, tor, face, grip (stage), az, el, footL, footR, aR
    [72, [-.2, 4.7], -.33, -6, [-34, -16, 2], [-12, 24, 0], [-.70, .86, 4.52], -118, -10, [-.392, 4.945, 0], [-.01, 4.442, 0], [30, 40, .92]],
    [73, [-.2, 4.71], -.31, -27, [-26, -8, 4], [-8, 104, 0], [-.88, 1.00, 4.93], -56, 2, [-.392, 4.945, 0], [-.04, 4.43, 0], [20, 66, .94]],
    [74, [-.2, 4.75], -.26, -24, [-14, -16, 4], [-6, 158, 0], [-.52, 1.10, 5.44], 24, 6, [-.06, 5.18, .16], [-.12, 4.40, .05], [16, 80, .96]],
    [75, [-.23, 4.82], -.28, -18, [-10, -34, 6], [-7, 178, 0], [.12, 1.17, 5.48], 102, 9, [.30, 5.08, .08], [-.32, 4.37, .04], [14, 86, .97]],
    [76, [-.243, 4.86], -.34, -30, [-10, -44, 8], [-7, 174, 3], [.20, 1.13, 5.42], 178, 2, [.36, 5.04, 0], [-.37, 4.36, 0], [13, 88, .97]],
    [77, [-.245, 4.90], -.37, -31, [-12, -47, 9], [-9, 173, 6], [.20, 1.10, 5.48], 183, 0, [.36, 5.04, 0], [-.37, 4.36, 0], [12, 89, .97]],
  ];
  for (const [t, at, y, yaw, tor, face, G, a, e, L, Rf, aR] of WH) PS(t, {at, y, yaw, tor, face, G, a, e, L, R: Rf, aR, ...(t > 74 ? {kL: [.8, 0, -.6], kR: [-.6, 0, -.79], pL: [.5, .5, .7]} : {})});
  // 78-80 the lunge: off the right foot, the hand down past the ribs and out; one line from the rear foot to the point, the blade level on the
  // scabbard's axis (r 0, u 1) from 79 on, its broad side to the lens
  const AX = [0, 1, 1.31];
  PS(78, {at: [-.17, 3.80], y: -.33, yaw: -14, tilt: -14, tor: [-26, -22, 4], face: [-6, 176, 0], G: [.46, .79, 3.54], a: 189, e: 4, L: [.10, 3.42, .22], R: [-.36, 4.08, .11], aR: [30, 60, .97], kL: [.25, 0, -1], kR: [-.4, 0, -.9], pL: ST.pL});
  PS(79, {at: [-.12, 3.14], y: -.31, yaw: 12, tilt: -20, tor: [-28, 10, 0], face: [-7, 180, 0], G: [0, 1, 2.24], a: 180, e: 0, L: [.06, 2.42, .10], R: [-.34, 3.72, .06], aR: [-40, 50, .97], kL: [.2, 0, -1], kR: [-.2, 0, -1]});
  const BODY80 = {at: [-.05, 2.42], y: -.315, yaw: 28, tilt: -18, tor: [-26, 20, -3], face: [-6, 178, 0], G: AX, a: 180, e: 0, L: [.04, 1.93, 0], R: [-.31, 3.10, .10], aR: [-58, 24, .98], pR: [.25, .87, .43], kL: [.3, 0, -.95], kR: [-.14, 0, -.99]};
  PS(80, BODY80); k.k(84, {}, 'l');
  // 84-88 she drives the last half block home with her weight; the front foot steps with it and stamps at 88, the rear one drags
  PS(85, {...BODY80, at: [-.05, 2.375], G: [0, 1, 1.27], L: [.04, 1.88, .03], R: [-.31, 3.07, .11]});
  PS(86, {...BODY80, at: [-.05, 2.27], y: -.32, tilt: -20, tor: [-27, 20, -3], G: [0, 1, 1.17], L: [.04, 1.72, .05], R: [-.31, 2.96, .13]});
  PS(87, {...BODY80, at: [-.05, 2.10], y: -.33, tilt: -22, tor: [-28, 20, -3], G: [0, 1, 1.01], L: [.04, 1.50, .06], R: [-.31, 2.79, .14]});
  const BODY88 = {...BODY80, at: [-.05, 1.89], y: -.34, tilt: -24, tor: [-29, 20, -3], G: [0, 1, .81], L: [.04, 1.36, 0], R: [-.31, 2.59, .10]};
  PS(88, BODY88); k.k(90, {}, 'l');
  // 91 the head comes up: she sees it
  PS(92, {...BODY88, face: [0, 178, 0]}, 'io'); k.k(93, {}, 'l');
  // 94-97 the hilt torn out of her fingers toward him and up past her right side, the arm and the shoulder dragged along; the head thrown back (the hilt
  // goes by under the brim, clear of it and of the face); struck
  const NOB = {G: null, hold: 0, sword: 'gone', plwL: 1};
  PS(94, {...BODY88, ...NOB, face: [0, 178, 0], plL: HT(94, [0, 1, .81], over(94, BODY88.at, 0), 28)});
  PS(95, {...BODY88, ...NOB, at: [-.04, 1.89], tilt: -21, tor: [-22, 21, 0], R: [-.31, 2.55, .10], face: [28, 178, -16], hL: 'open', plL: HT(95, [-.02, 1.0, .73], over(95, [-.04, 1.89], 0), 28)});
  PS(96, {...BODY88, ...NOB, at: [-.02, 2.04], y: -.30, tilt: -14, yaw: 20, tor: [-10, 14, 2], R: [-.31, 2.60, .10], face: [30, 178, -18], plL: HT(96, [-.0, 1.05, .92], over(96, [-.02, 2.04], 0), 20)});
  PS(97, {...BODY88, ...NOB, at: [-.10, 1.98], y: -.27, tilt: -10, yaw: 14, tor: [-8, 12, 0], R: [-.31, 2.56, .10], face: [16, 178, 0], plwL: 0, aL: [96, 0, .95], aR: [-40, 40, .97]});
  // 98-102 (a picture cut) lifted by the cut on to the toes of her front foot and bent back like a bow, still: a black figure from the side
  PS(98, {lf: 1, at: [-.1, 1.96], y: .135, yaw: 6, tilt: 28, tor: [32, 6, 0], face: [84, 180, 26], G: null, hold: 0, sword: 'gone', L: [.06, 2.14, .115], R: [-.24, 2.68, .36], kL: [.12, 0, -1], kR: [-.12, 0, -1],
    plwL: 1, plL: HT(98, [.15, 1.91, 1.81], over(98, [-.1, 1.96], 0), 6), plwR: 1, plR: HT(98, [-.40, .94, 2.86], over(98, [-.1, 1.96], 0), 6)}); k.k(102, {}, 'l');
  // 103-110 (a picture cut) hurled back on her feet, bent forward, both heels ploughing; down on the right knee at 110 (the body of the ending's first pose)
  const L2 = [.272, 4.541, 0], R2 = [-.272, 4.859, 0], YK = -.2725;
  const FREE = {plwL: 0, plwR: 0, pL: ST.pL, pR: ST.pR};
  const FL = [ // t, body [r, f], y, yaw, tilt, tor, face, footL, footR, aL, aR
    [103, [-.09, 3.12], -.26, -4, -8, [-36, 0, 0], [-30, 180, 0], [.12, 2.56, .03], [-.28, 2.66, .02], [138, 10, .98], [130, 14, .98]],
    [104, [-.07, 3.80], -.30, -6, -12, [-42, -2, 0], [-38, 180, 0], [.16, 3.24, .02], [-.28, 3.36, .01], [132, 10, .98], [122, 14, .98]],
    [105, [-.05, 4.24], -.31, -8, -12, [-44, -4, 0], [-42, 180, 0], [.20, 3.71, 0], [-.28, 3.86, 0], [112, 14, .97], [98, 18, .97]],
    [106, [-.03, 4.51], -.305, -10, -9, [-42, -6, 0], [-44, 181, -2], [.23, 4.09, 0], [-.27, 4.29, .04], [84, 18, .96], [70, 26, .95]],
    [107, [-.01, 4.66], -.295, -12, -5, [-38, -8, 0], [-46, 182, -5], [.255, 4.34, 0], [-.27, 4.63, .11], [54, 24, .95], [47, 34, .93]],
    [108, [0, 4.72], -.30, -13, -2, [-35, -10, 0], [-48, 182, -8], [.27, 4.50, 0], [-.272, 4.82, .07], [28, 30, .94], [31, 40, .91]],
    [109, [0, 4.71], -.315, -14, 0, [-33, -11, 0], [-47, 182, -11], L2, R2, [10, 32, .93], [23, 41, .9]],
  ];
  for (const [t, at, y, yaw, tilt, tor, face, L, Rf, aL, aR] of FL) PS(t, {lf: 0, ...FREE, at, y, yaw, tilt, tor, face, L, R: Rf, aL, aR, kL: ST.kL, kR: ST.kR});
  const KNEE = {lf: 0, pos: COIL.pos, rot: COIL.rot, tor: COIL.tor, head: [-22, 20, 0], fL: COIL.fL, fR: COIL.fR, kL: ST.kL, kR: ST.kR, aL: [8, 30, .93], aR: COIL.aR};
  k.k(110, KNEE, 'l').k(112, {}).k(118, {});
  // 118-126 the right arm goes out to her side and up, the hand closes round the sheathed sword at 122 (the prop's line: .14 b behind its mouth) and gives a little
  const P0 = [0, YK, 0];
  const RH = (t, p) => ({plwR: 1, plR: HT(t, p, P0, -14), pR: [.9, -.3, .4]});
  // from 123 on the face by the stage: it comes up through the plane of the brim once, quickly (seen from the lens), and stays clear of it
  const UP = (t, tor, f, rot = COIL.rot) => ({tor, head: HW(t, rot, tor, f)});
  k.k(119, {tor: [-22, -6, 0], head: [-23, 17, 0], aL: [8, 30, .93], ...RH(119, [-.56, .74, 4.10])}, 'l')
    .k(120, {tor: [-20, 0, 0], head: [-24, 12, 0], ...RH(120, [-.74, .98, 4.12])}, 'l')
    .k(121, {tor: [-18.5, 4, 0], head: [-25, 8, 0], ...RH(121, [-.80, 1.22, 4.24])}, 'l')
    .k(122, {hR: 'grip', tor: [-18, 5, 0], head: [-26, 7, 0], ...RH(122, [-.797, 1.371, 4.339])}, 'l')
    .k(123, {...UP(123, [-19, 6, 0], [-38, 180, -3]), ...RH(123, [-.807, 1.321, 4.349])}, 'l')
    .k(124, {face: 'smile', ...UP(124, [-18.7, 6.5, 0], [-23, 180, -3])}, 'l').k(125, {...UP(125, [-18.5, 7, 0], [-7, 180, -2]), ...RH(125, [-.807, 1.321, 4.349])}, 'l')
    .k(126, {...UP(126, [-21, 12, -8], [-3, 180, 0]), aL: [40, -20, .9], ...RH(126, [-.553, 1.008, 4.504])}, 'l')
    .k(127, {scab: 'hip', sword: 'sheathed', hL: 'grip', ...UP(127, [-26, 32, 0], [-3, 181, 2]), hiL: 1, hsR: 1, plwR: 0, aR: [20, 10, .8]}, 'l');
  // 128-134 the left hand draws in one level sweep from her right past the lens to her left, on into the first pose of the ending
  const DR = [ // t, yaw, tor, face, grip (stage), blade azimuth, elevation, aR
    [128, -8, [-22, 22, 0], [-4, 181, 2], [-.30, .98, 4.24], 250, -4, [16, 20, .88]],
    [129, -10, [-19, -4, 0], [-5, 179, -2], [.18, .98, 4.06], 172, 0, [20, 30, .9]],
    [130, -14, [-18, -26, 0], [-6, 176, -6], [.66, .99, 4.37], 90, 1, [26, 40, .9]],
    [131, -15, [-21, -24, 0], [-8, 175, -8], [.74, .91, 4.54], 54, -3, [28, 42, .9]],
    [132, -14.6, [-23, -16, 0], [-10, 175, -8], [.65, .82, 4.71], 31, -8, [26, 41, .9]],
    [133, -14, [-24, -11, 0], [-11, 176, -8], [.49, .765, 4.81], 22, -11, [24, 40, .9]],
  ];
  for (const [t, yaw, tor, face, G, a, e, aR] of DR) k.k(t, {hold: 1, sword: 'hand', scab: 'hip', hiL: 0, hsR: 0, plwL: 0, rot: [0, yaw, 0], ...UP(t, tor, face, [0, yaw, 0]), fL: FT(t, 'L', L2, P0, yaw, 0), fR: FT(t, 'R', R2, P0, yaw, 0), ...BL(t, G, az(a, e), P0, yaw), aR, pR: ST.pR, ...(t >= 130 ? {hR: 'open'} : {})}, 'l');
  k.k(134, FULL({...COIL, face: 'smile'}), 'l').k(139, {}).k(140, {face: 'calm'}, 'l');
  C('last', k, {cuts: [5, 50, 53, 72, 98, 103], fresh: [50, 53, 72, 98, 103, 126, 134], blend: 1, src: 'no footage: the scene is our own (the last one before the ending)'});
}

// (authoring: the native-key helpers for tools/dev/sim/hr/cine scratch scripts)
export const _t = {nP, nF, nH, blade, bladeThru, rigOf, toRig, KP, r0Pose, lockPose, LOCK_G, hookPose, HOOK, cs1Lock, K1_G, xLock, ke5Lock, KE5_G};

// the helpers of this file for the clips of the story scenes (tools/scarlet_op*.mjs)
export const KIT = {K, B, SW, ST, ST2, CROUCH, LOW, AIR, LOCK, DOWN, H_POSE, DEFAULT_POSE, F_ST, F_WIDE, F_LUNGE, F_TOG, BASE, FULL, Keys, nP, nF, nH, kOf, blade, bladeThru, slerpDir, vsub, vadd, vmul, vlen, vunit,
  SHEATHED, CARRY, UPRIGHT, HIP_DIR, BRIM_R, SLASHED, walk, side, every, lerp, lerp3, sm, flipPos, toRig};

// ---- export ------------------------------------------------------------------------------------------------------------------
const ORDER = ['intro', 'intro_end', 'cs1', 'lead60', 'lead5', 'lead_re', 'repel', 'ending', 'last'];
for (const n of ORDER) if (!clips.find(c => c.name === n)) clips.push({name: n, keys: [K(0, FULL(ST)), K(CONTRACT[n].len, {})], base: BASE, note: 'not authored yet'});
export const CLIPS = ORDER.map(n => clips.find(c => c.name === n));
void SW; void F_TOG; void B; void CROUCH; void LOW; void AIR; void LOCK; void DOWN; void H_POSE; void F_ST; void F_WIDE; void F_LUNGE; void E; void flipPos;
void nP; void nF; void nH; void bladeThru; void rigOf; void vadd; void hipDirChannels;
