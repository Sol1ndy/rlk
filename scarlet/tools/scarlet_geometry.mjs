// Item models of the 홍련 (Scarlet) rig (S:hr/PLAN.md §2.1-2.3; S2c: the body wears the user's Minecraft skin; S2d: the body is
// the player avatar's). Body models are the avatar's own boxes in model units (pivot [8, 8, 8]); every other model is authored
// in BLOCKS in the A-frame of its part (+X = her LEFT, +Y up, -Z forward; the joint at the origin; the rest orientation of the
// part = torso upright, limbs hanging along -Y, the sword / scabbard along +Y with the edge toward -Z) and converted once by
// toUnits(els, MODEL_SCALE) (mboss_shape_lib.mjs). Elements stay inside -16..32 with one rotation axis of -45 / -22.5 / 0 /
// 22.5 / 45 (RP README §4).
//
// The body (S2d, 11-05; the user's request "팔다리가 너무 기괴하게 긴데 그냥 플레이어 크기랑 똑같게해"): exactly the player
// avatar's body (tools/build_player_rig.mjs bodyModels / skinFaces / skinBox, with its slim 3-px arms: the user's skin is a slim
// skin; tools/arlecchino_geometry.mjs P1_SPECS = the avatar's own specs) wearing the user's 64 x 64 skin (tools/scarlet_skin.mjs, texture
// rlk:mboss/scarlet/skin) at display scale 1: one skin pixel = 1/16 b; head 8 x 8 x 8 px, body 8 x 12 x 4 (split at body row 9
// into the torso, rows 0..9, and the pelvis, rows 9..12: torso + pelvis = the avatar's body box), arms 3 x 12 x 4 (slim) and legs
// 4 x 12 x 4 (upper arm / forearm and thigh / shin split at row 6, as the avatar's elbows and knees); the outer layers inflated as the
// avatar's (head 0.5 px, the rest 0.25 px). Nothing is stretched (but for the hair's breadth of JOINT below). The hair, the side locks and the skirt panels are in the
// skin already (hidden: model `empty`). What the rig makes itself keeps S2a's shapes in S2c's colours, resized to the new body:
// the hat (a white 백립-style gat), its bead strings, the sash tails, the sword, the scabbard, the hilt, the cup and the bottle.
//
// Proportions (the avatar's skeleton; scarlet_pose.mjs SK): overlay soles 0, knees 0.39, hip line 0.77, seam 0.95, shoulder
// pivots 1.39, neck 1.52, head top 2.02 (outer layer 2.05) with every angle 0; hat brim Ø 1.32 (crown Ø 0.50 x 0.30 on the
// head); arms 0.25 + 0.34 (shoulder -> grip, the avatar's weapon point; shoulder pivots +-0.34375); thighs 0.375, shins 0.39 (to the overlay sole);
// sword 1.94 (grip 0.45, guard Ø 0.20, blade 1.435), scabbard 1.52.
import {abox, cardZ, cardX, cardY, faceEl, checkBounds, lathe, annulus, disc, r4} from './mboss_model_lib.mjs';
import {loft, toUnits, rockBox, registerTile, registerWrap} from './mboss_shape_lib.mjs';
import {bodyElements, P1_SPECS} from './arlecchino_geometry.mjs';

// ---- parts (api.PARTS order) -----------------------------------------------------------------------------------------------
// [name, default model, block brightness, display scale]; `empty` = hidden (in the skin already: the hair, the side locks, the
// skirt panels)
export const PARTS = [
  ['pelvis', 'pelvis', 13, 1], ['torso', 'torso', 13, 1], ['head', 'head', 13, 1], ['face', 'face_calm', 13, 1],
  ['hair_tail_1', 'empty', 13, 1], ['hair_tail_2', 'empty', 13, 1], ['lock_r', 'empty', 13, 1], ['lock_l', 'empty', 13, 1],
  ['arm_r', 'arm_r', 13, 1], ['forearm_r', 'forearm_r_open', 13, 1], ['arm_l', 'arm_l', 13, 1], ['forearm_l', 'forearm_l_grip', 13, 1],
  ['thigh_r', 'thigh_r', 13, 1], ['shin_r', 'shin_r', 13, 1], ['thigh_l', 'thigh_l', 13, 1], ['shin_l', 'shin_l', 13, 1],
  ['skirt_fl', 'empty', 13, 1], ['skirt_fr', 'empty', 13, 1], ['skirt_bl', 'empty', 13, 1], ['skirt_br', 'empty', 13, 1],
  ['sash_tails', 'sash_p1', 13, 1], ['hat', 'hat_p1', 13, 1], ['hat_strings', 'hat_strings', 13, 1],
  ['sword', 'sword', 13, 1.5], ['sword_glow', 'empty', 15, 1.5], ['scabbard', 'scabbard', 13, 1.5], ['hilt_sheathed', 'hilt', 13, 1.5],
  ['cup', 'cup', 13, 1], ['bottle', 'bottle', 13, 1],
];
export const PART_NAMES = PARTS.map(p => p[0]);
export const PART_SCALE = Object.fromEntries(PARTS.map(p => [p[0], p[3]]));
export const PART_BRIGHT = Object.fromEntries(PARTS.map(p => [p[0], p[2]]));
export const DEFAULT_MODEL = Object.fromEntries(PARTS.map(p => [p[0], p[1]]));
// parts the skin already shows (S2c; S2d adds the hair: the skin's own back hair on the body box reads as the player model's,
// a slab behind it would double it and swing like a cape): always the empty model, held at scale 0 by the solver (no keys
// after a clip's tick 0)
export const HIDDEN = ['hair_tail_1', 'hair_tail_2', 'lock_r', 'lock_l', 'skirt_fl', 'skirt_fr', 'skirt_bl', 'skirt_br'];

// ---- looks -> item models (api.LOOKS, HANDS) -----------------------------------------------------------------------------
// the hands are the lower end of the avatar's forearm box (one box for open / grip / brim: the swaps stay, the look is the arm's)
export const HAND_MODELS = {
  forearm_r: {open: 'forearm_r_open', grip: 'forearm_r_grip', brim: 'forearm_r_brim'},
  forearm_l: {open: 'forearm_l_open', grip: 'forearm_l_grip', brim: 'forearm_l_brim'},
};
// calm = the skin's own face (no overlay); smile / closed = small overlays in the skin's colours (sprite face_fx)
export const FACE_MODELS = {calm: 'face_calm', smile: 'face_smile', closed: 'face_closed'};
// while she speaks (the rig's m/mouth/<k>, called by view/talk): the face with its mouth shut / half open / open; none with the eyes closed
export const MOUTH_MODELS = {calm: ['face_calm_m0', 'face_calm_m1', 'face_calm_m2'], smile: ['face_smile', 'face_smile_m1', 'face_smile_m2']};
export const PHASE_MODELS = {hat: {p1: 'hat_p1', p2: 'hat_p2'}, sash_tails: {p1: 'sash_p1', p2: 'sash_p2'}};
// round V (lane VB, v_brief.md §3 VB 1): `edge` = the fight's own look, a bright sheath crossed about the blade's axis (the
// core sets it while she is fought; the cutscenes keep `off`)
export const BLADE_MODELS = {off: 'empty', lilac: 'glow_lilac', pink: 'glow_pink', violet: 'glow_violet', gold: 'glow_gold', edge: 'glow_edge'};
// the ghost twin of a model (same geometry, every face the texture rlk:mboss/scarlet/ghost); glows / empty have none
export const ghostOf = m => (m === 'empty' || m.startsWith('glow_') ? m : m + '_g');
export const GHOST_TEX = 'ghost';
// the brim's underside carries tintindex 0: the item definitions of the hat models shade it (one shared sprite) a dark violet grey,
// so that her face stands out light under it; in phase 2 a dark wine red
export const TINTS = {hat_p1: 0x4E4862, hat_p2: 0x523646};

// ---- tiles (texel density per block for the boxed props) -------------------------------------------------------------------
// [w, h, px per block]; WRAP sprites map u round a loft and v along its whole length (bands at fixed places)
export const TILE_SIZES = {crimson: [16, 16, 48], brass: [16, 16, 64], iron: [16, 16, 64], lacquer: [16, 16, 48], lacquer_w: [16, 16, 48],
  steel: [16, 16, 64], porcelain: [16, 16, 96]};
export const WRAP_SPRITES = {crown: [64, 32], grip: [16, 32]};
for (const [n, [w, h, ppb]] of Object.entries(TILE_SIZES)) registerTile(n, w, h, ppb);
for (const n of Object.keys(WRAP_SPRITES)) registerWrap(n);

// ---- helpers (blocks) -----------------------------------------------------------------------------------------------------
const box = (a, b, tex, opt) => rockBox(a, b, tex, opt);
// a lofted segment along Y: stations [y, r | [left, front, right, back], c?]
const limb = (sts, tex, opt = {}) => loft('y', sts.map(([a, r, c]) => ({a, r, c: c || [0, 0]})), {n: opt.n || 16, tex, caps: opt.caps ?? '-+', seed: opt.seed || 0, stagger: opt.stagger ?? .004});
// one-sided card (a single face) in the plane z: 'front' (seen from -Z) or 'back' (seen from +Z)
function card1(sprite, z, {X0, X1, Y0, Y1}, side = 'front', {flipU = false, rot, uvr = [0, 0, 1, 1]} = {}) {
  const fn = P => { let s = (P[0] - X0) / (X1 - X0); if (side === 'back') s = 1 - s; if (flipU) s = 1 - s;
    return [16 * (uvr[0] + (uvr[2] - uvr[0]) * s), 16 * (uvr[1] + (uvr[3] - uvr[1]) * (Y1 - P[1]) / (Y1 - Y0))]; };
  return faceEl([[X0, Y0, z], [X1, Y1, z]], {[side]: {tex: sprite, fn}}, {shade: false, rot});
}
// a two-faced card: outer face (seen from -Z) sprite `out`, inner face `inn`
function card2(out, inn, z, rect, opt = {}) {
  const el = cardZ(out, z, rect, opt);
  el.faces.south = {...el.faces.south, texture: '#' + inn};
  return el;
}

// ---- the body: the player avatar's boxes wearing the user's skin (S2d) ------------------------------------------------------
// Regions of the 64 x 64 skin [u, v, w, h, d] (px): [base layer, outer layer] (the vanilla layout; SLIM arms: the user's skin
// paints its arm columns 4 + 3 + 4 + 3 wide on the sides and 3 + 3 on the top / bottom, the last two columns of each arm region
// transparent, as a vanilla slim skin)
export const SKIN_REGIONS = {
  head: [[0, 0, 8, 8, 8], [32, 0, 8, 8, 8]], body: [[16, 16, 8, 12, 4], [16, 32, 8, 12, 4]],
  arm_r: [[40, 16, 3, 12, 4], [40, 32, 3, 12, 4]], arm_l: [[32, 48, 3, 12, 4], [48, 48, 3, 12, 4]],
  leg_r: [[0, 16, 4, 12, 4], [0, 32, 4, 12, 4]], leg_l: [[16, 48, 4, 12, 4], [0, 48, 4, 12, 4]],
};
// px: one skin pixel (blocks) everywhere (the avatar's 1/16 b); head0: the head box's floor at the neck pivot; torsoRows: the
// body row the torso / pelvis split runs along; the outer layer inflated by inflHead (head) / infl (the rest) px on all six
// sides (the avatar's skinBox)
export const SKIN = {px: 1 / 16, headPx: 1 / 16, bodyPx: 1 / 16, head0: 0, torsoRows: 9, inflHead: .5, infl: .25};
// The avatar's body specs (tools/build_player_rig.mjs bodyModels = tools/arlecchino_geometry.mjs P1_SPECS, slim 3-px arms); the
// body box split at row 9: the torso (pivot = the seam, body row 9, 3 px above the hip line) runs rows 0..9 up to the neck, the
// pelvis (pivot = the hip line) rows 9..12 up to the seam. In the avatar's own frame (neck pivot) the torso is
// [4, -1, 6] -> [12, 8, 10] and the pelvis [4, -4, 6] -> [12, -1, 10]: together exactly the avatar's body box.
// Her elbows and knees turn about their own width, so the side planes of an upper and a lower box stay one and the same plane, and where a bent
// joint lays the boxes into each other the client showed now the one and now the other (the sleeve in the intro's close-up kept changing). The lower
// box stands JOINT px (0.00125 b) proud of the avatar's box on both sides, the thigh as much inside it (its sides are the pelvis's too).
export const JOINT = .02;
const wider = (s, d) => ({...s, from: [r4(s.from[0] - d), s.from[1], s.from[2]], to: [r4(s.to[0] + d), s.to[1], s.to[2]]});
export const BODY_SPECS = {
  head: P1_SPECS.head,
  torso: {...P1_SPECS.body, from: [4, 8, 6], to: [12, 17, 10], start: 0, end: 9},
  pelvis: {...P1_SPECS.body, from: [4, 8, 6], to: [12, 11, 10], start: 9, end: 12},
  arm_r: P1_SPECS.right_arm, arm_l: P1_SPECS.left_arm, forearm_r: wider(P1_SPECS.right_forearm, JOINT), forearm_l: wider(P1_SPECS.left_forearm, JOINT),
  thigh_r: wider(P1_SPECS.right_leg, -JOINT), thigh_l: wider(P1_SPECS.left_leg, -JOINT), shin_r: wider(P1_SPECS.right_shin, JOINT), shin_l: wider(P1_SPECS.left_shin, JOINT),
};
// the 15 body models (model units, display scale 1): [base box, outer-layer box] each
export function bodyModels() {
  const M = {};
  for (const n of ['head', 'torso', 'pelvis', 'arm_l', 'arm_r', 'thigh_l', 'thigh_r', 'shin_l', 'shin_r']) M[n] = bodyElements(BODY_SPECS[n]);
  for (const k of ['open', 'grip', 'brim']) { M['forearm_l_' + k] = bodyElements(BODY_SPECS.forearm_l); M['forearm_r_' + k] = bodyElements(BODY_SPECS.forearm_r); }
  return M;
}
// the skin map (manifest skin.map; test_rig.py checks every face of these models against it): model -> [skin region, rows]
// (rows = the base / outer box's rows of the region's height)
export const SKIN_MAP = {
  head: ['head', 0, 8], torso: ['body', 0, SKIN.torsoRows], pelvis: ['body', SKIN.torsoRows, 12],
  arm_l: ['arm_l', 0, 6], arm_r: ['arm_r', 0, 6],
  ...Object.fromEntries(['open', 'grip', 'brim'].flatMap(k => [[`forearm_l_${k}`, ['arm_l', 6, 12]], [`forearm_r_${k}`, ['arm_r', 6, 12]]])),
  thigh_l: ['leg_l', 0, 6], thigh_r: ['leg_r', 0, 6], shin_l: ['leg_l', 6, 12], shin_r: ['leg_r', 6, 12],
};
const IN_UNITS = new Set([...Object.keys(SKIN_MAP), 'item_sword_icon']);   // F-I: the slot icon is drawn in GUI px (HR-03)
// face overlays (part face, the head's frame): calm = none (the skin's own face); smile = the eyes narrowed (the upper lash
// row lowered onto the iris row, the amber row kept) and a small closed-lip mouth; closed = eyelids over both eyes and a lash
// line on their lower row. One sprite face_fx (32 x 16: the 8 x 8 face at 2 x 2 px per skin pixel, closed | smile), cards
// 0.003 b in front of the face, on the skin's face pixels (1/16 b cells; inside the head's outer layer at -0.281). The mouths of
// her speech lie in the free part of the closed half; the open one reaches half a skin pixel higher
export const FACE_FX = {smile: [[1, 4, 2, 2], [5, 4, 2, 2], [3, 7, 2, 1]], closed: [[1, 4, 2, 3], [5, 4, 2, 3]]};   // [col, row, cols, rows] of the 8 x 8 face
export const MOUTH_FX = [[3, 7, 2, 1, 11, 7], [3, 7, 2, 1, 1, 1], [3, 6.5, 2, 1.5, 5, 1]];   // shut, half open, open: the card on the face as above, then its [col, row] in the 16 x 8 sprite
function faceCard([c, r, w, h], [sc, sr]) {
  const H = SKIN.headPx, z = -4 * H - .003, top = SKIN.head0 + 8 * H;
  return cardZ('face_fx', z, {X0: -4 * H + c * H, X1: -4 * H + (c + w) * H, Y0: top - (r + h) * H, Y1: top - r * H},
    {uvr: [sc / 16, sr / 8, (sc + w) / 16, (sr + h) / 8]});
}
const faceOverlay = kind => (FACE_FX[kind] || []).map(b => faceCard(b, [b[0] + (kind === 'smile' ? 8 : 0), b[1]]));
// the face `kind` with the mouth k: its cards without those on the mouth's row, and the mouth
const faceSpeaking = (kind, k) => [...(FACE_FX[kind] || []).filter(b => b[1] < 7).map(b => faceCard(b, [b[0] + (kind === 'smile' ? 8 : 0), b[1]])),
  faceCard(MOUTH_FX[k], MOUTH_FX[k].slice(4))];
// sash tails (pivot = the knot at the left hip): two crimson tails 0.32 / 0.29 with brass end caps (they end 62 % / 52 % down
// the thigh, as S2c's did on its longer leg); p2: a glowing crimson edge
export const SASH = {tails: [[-.03, .32], [.035, .29]]};
function sashTails(p2) {
  const e = [];
  for (const [x, L] of SASH.tails) {
    e.push(card2(p2 ? 'sash_tail_p2' : 'sash_tail', p2 ? 'sash_tail_p2' : 'sash_tail', -.01 - (x > 0 ? .006 : 0), {X0: x - .028, X1: x + .028, Y0: -L, Y1: .0}));
    e.push(box([x - .03, -L - .04, -.022], [x + .03, -L, .006], 'brass'));
  }
  return e;
}

// ---- hat (pivot = the brim centre; the brim in the XZ plane, the crown up +Y, the front -Z) --------------------------------
// The brim: four flat squares (side 1.32) turned 0 / 22.5 / 45 / -22.5 deg about Y, stacked 0.001 b apart (12-22g: it was 0.003,
// and in the close shots along the brim the hillside showed between them); each shows the
// one brim sprite, which paints only its corner wedges (22.5 deg each round the 45 deg diagonals) and the radial ribs on
// their boundaries, so the four tile the disc with no coplanar faces and no stacked translucency (PLAN §2.3, FE-16). The
// centre (r < 0.20) is clear on all four: the crown's bottom closes it. Top face = the weave; the underside the same sprite,
// tinted dark by the item definition (tintindex 0). The crown: a 16-facet lacquered drum (D 0.50 x 0.30, the 8-px head's
// width; S2d) with the silk
// band and the red-lotus knot at the back; P2 knot = brighter (hat_p2). S2c colours (matched to the skin's white cap and
// black band): a white 백립-style weave and crown, a black band, the knot in the skin's crimson.
// S2d: brim Ø 1.32 (in proportion to her height: 1.60 x 2.00 / 2.42), the crown on the 8-px head
export const HAT = {R: .66, crownR: .25, crownH: .30, gap: .001, rots: [0, 22.5, 45, -22.5], band: .06, lidR: .17};
function hat(p2) {
  const e = [], R = HAT.R;
  HAT.rots.forEach((a, i) => {
    const y = i * HAT.gap, fnU = ([X, , Z]) => [16 * (X + R) / (2 * R), 16 * (Z + R) / (2 * R)];
    const el = faceEl([[-R, y, -R], [R, y + .0005, R]], {up: {tex: 'brim', fn: fnU}, down: {tex: 'brim', fn: fnU}}, {shade: false, rot: a ? ['y', a, [0, y, 0]] : undefined});
    el.faces.down.tintindex = 0;
    e.push(el);
  });
  // the crown: 16 facets (u round the drum, v top -> bottom), its round top and the closing bottom disc. The top (S2d round 2)
  // is the drum's own 16-gon: an annulus of 16 quads (r .17 -> crownR, matching the facets, odd quads 0.001 up) over a centre
  // square (half-side .175, 0.001 down: it runs 0.005 under the annulus' inner edge, so no slit shows between them at its four
  // edges, S2d round 3; its corners at r .2475 stay inside the drum), so no lid corner overhangs the drum. The bottom disc
  // (seen only from below) stays one square: its corners lie over the opaque brim ring (r > 0.20), which hides them.
  const y0 = HAT.gap * 3 + .002, y1 = y0 + HAT.crownH;
  e.push(...lathe('y', [0, 0, 0], [{a: [y0, y1], r: HAT.crownR, tex: 'crown'}], {vFrom: y1, vTo: y0, n: 16}));
  e.push(...annulus('y', [0, 0, 0], y1, HAT.lidR, HAT.crownR, '+', 'lacquer_w', {n: 16, stagger: .001}));
  e.push(disc('y', [0, 0, 0], y1 - .001, HAT.lidR + .005, '+', 'lacquer_w'));
  e.push(disc('y', [0, 0, 0], y0 + .001, HAT.crownR * .995, '-', 'lacquer_w'));
  // the red-lotus knot at the back of the band (faces +Z, her back), centred behind the crown
  e.push(card1(p2 ? 'knot_p2' : 'knot_p1', HAT.crownR + .012, {X0: -.085, X1: .085, Y0: y0 - .028, Y1: y0 + .114}, 'back'));
  e.push(box([-.034, y0 + .011, HAT.crownR - .011], [.034, y0 + .063, HAT.crownR + .011], 'crimson'));
  return e;
}
// hat strings (pivot = the brim centre, the part follows the hat with a lag): two bead strings from the brim's underside
// hanging straight down in front of the box head's side columns (x +-0.30: 0.019 outside the head layer's sides), meeting in a
// small loop under the chin (0.535 below the brim, 0.033 under the head), then a short strand turned toward the chest. S2d
// refit for the avatar's 8-px head: Z 0.044 ahead of the face layer (the hat sits level on the head: scarlet_pose.mjs SK.brim);
// the solver eases the gravity pull where it would swing a string into the head; the strand shapes and beads stay.
export const STRINGS = {Z: -.325, X: .30, LOOP: .535, L: .615};
// the painted strings (S2d round 2; blocks, the strings part's frame at display scale 1): points along both strands (their centre
// and both bead edges, every ~0.05 b from the brim down to the loop, following the sprite's convergence under the chin: scarlet_paint
// strings), the loop centre and the short strand below it (its card turned -22.5 deg toward the chest). The solver's head guard and
// test_rig test these, not the cards' transparent corners.
export function stringPoints() {
  const {X, Z, LOOP, L} = STRINGS, out = [], sm = x => { const u = Math.max(0, Math.min(1, x)); return u * u * (3 - 2 * u); };
  const n = Math.ceil(LOOP / .05), half = 2 * X * .045 * .9;
  for (let i = 0; i <= n; i++) {
    const t = i / n, y = -.01 - LOOP * t, xc = X * .91 * (1 - sm((t - .86) / .14));
    for (const sg of [1, -1]) for (const d of [-half, 0, half]) out.push([sg * xc + d, y, Z]);
  }
  const a = 22.5 * Math.PI / 180;
  for (let i = 0; i <= 4; i++) {
    const dy = .005 - (L - LOOP + .005) * i / 4;
    for (const d of [-.016, 0, .016]) out.push([d, -LOOP + dy * Math.cos(a), Z - dy * Math.sin(a)]);
  }
  return out.map(P => P.map(x => Math.round(x * 1e4) / 1e4));
}
function hatStrings() {
  const z = STRINGS.Z;
  const up = cardZ('strings', z, {X0: -STRINGS.X, X1: STRINGS.X, Y0: -STRINGS.LOOP - .01, Y1: -.01}, {uvr: [0, 0, 1, .75]});
  const lo = cardZ('strings', z, {X0: -.025, X1: .025, Y0: -STRINGS.L, Y1: -STRINGS.LOOP + .005}, {uvr: [.42, .75, .58, 1], rot: ['x', -22.5, [0, -STRINGS.LOOP, z]]});
  return [up, lo];
}

// ---- sword, glow, scabbard, sheathed hilt, item_sword (scale 1.5; pivot = the left fist's grip point / the scabbard's mouth) --
// sword: +Y toward the tip, the edge toward -Z, the spine +Z, flats +-X. S2d: the length of the avatar's own sword (1.94 b; a long
// katana): grip -0.31..0.14 (two box fists, 0.22 apart), guard 0.155 (the left fist, half-width 0.14 with its outer layer, ends
// 0.014 under it), blade 0.165..1.60 (1.435), pommel to -0.34.
export const SWORD = {gripLo: -.31, gripHi: .14, guard: .155, bladeLo: .165, tip: 1.60, pommel: -.34};
// the plate on the pommel's end: the steps of the round pommel would draw a stroke there that reads like a letter close up
const pommelEnd = off => box([-.017, off + SWORD.pommel - .004, -.017], [.017, off + SWORD.pommel + .002, .017], 'brass');
function sword() {
  const e = limb([[SWORD.gripLo, .021], [SWORD.gripHi, .019]], 'grip', {n: 8, caps: ''});
  e.push(...limb([[SWORD.pommel, .02], [SWORD.gripLo, .025]], 'brass', {n: 8}), pommelEnd(0));
  // the lotus guard (eight petals; dark iron with a pale-gold rim), a disc across the blade, both faces
  e.push(cardY('guard', SWORD.guard, {X0: -.10, X1: .10, Z0: -.10, Z1: .10}));
  e.push(box([-.012, SWORD.guard - .012, -.04], [.012, SWORD.guard + .006, .04], 'iron'));
  e.push(box([-.014, SWORD.gripHi - .01, -.032], [.014, SWORD.gripHi + .006, .032], 'brass'));
  // the blade: a thin core (0.022, tapering) and the painted flats (blade: steel, the violet temper line, the bright edge)
  const Y = [SWORD.bladeLo, .671, 1.164, 1.493, SWORD.tip];
  const Wd = [[-.034, .034], [-.032, .032], [-.029, .029], [-.024, .02], [-.01, .006]];
  for (let k = 0; k < Y.length - 1; k++) e.push(box([-.008, Y[k], Wd[k][0] + .006], [.008, Y[k + 1], Wd[k][1] - .006], 'steel'));
  for (const s of [1, -1]) e.push(cardX('blade', s * .0105, {Z0: -.04, Z1: .04, Y0: SWORD.bladeLo, Y1: SWORD.tip + .01}, {flipU: s < 0}));
  return e;
}
// the glow overlay on the blade flats, 0.004 off both faces (translucent emissive-looking sprite per look)
// Round V (lane VB): the glow is a sheath CROSSED about the blade's axis, so the blade reads from every side (the flats alone
// were a 2-3 px line edge-on from the fight camera, review v C1): the flats' overlay widened to GLOW_W, and a second pair of
// half-cards across the flats (their bright side on the axis, fading outward, both faces). From any direction the sheath
// shows >= GLOW_W x cos 45 = 0.092 b: 7.6 px at 1080p from 9.3 b (she 6 b from the avatar), 11.8 px from 6 b.
export const GLOW_W = .13;
function glow(sprite) {
  const Y = {Y0: SWORD.bladeLo, Y1: SWORD.tip + .02}, h = GLOW_W / 2, e = [];
  for (const s of [1, -1]) e.push(cardX(sprite, s * .0155, {Z0: -h - .003, Z1: h - .003, ...Y}, {flipU: s < 0}));
  for (const s of [1, -1]) {
    e.push(cardZ(sprite, s * .004, {X0: -h, X1: 0, ...Y}, {flipU: true}));
    e.push(cardZ(sprite, s * .004, {X0: 0, X1: h, ...Y}));
  }
  return e;
}
// scabbard: pivot = its mouth; the body runs +Y 1.52 (the blade 1.445 from the guard + 0.075; edge side -Z, as the sword in it);
// black lacquer, the spine line, pale-gold ('brass' sprite) lotus-leaf fittings at the mouth, the middle and the tip, two
// crimson cord hangers
export const SCAB = {L: 1.52, w: .045, d: .045, fittings: [[0, .06], [.50, .54], [1.52 - .085, 1.52 + .005]], hangers: [.15, .42]};
function scabbard() {
  const L = SCAB.L, e = [];
  e.push(box([-.02, -.002, -.045], [.02, L - .06, .045], 'lacquer'));   // (0.002 past the mouth collar's end: the two faces were in one plane and flickered)
  e.push(box([-.016, L - .06, -.04], [.016, L, .03], 'lacquer'));
  for (const s of [1, -1]) e.push(cardX('scab', s * .0215, {Z0: -.047, Z1: .047, Y0: 0, Y1: L}, {flipU: s < 0}));
  // fittings (brass): the mouth collar, the middle band, the chape at the tip
  for (const [a, b] of SCAB.fittings) e.push(box([-.024, a, -.049], [.024, b, .049], 'brass'));
  // the two cord hangers (crimson loops on the spine side)
  for (const y of SCAB.hangers) e.push(box([-.012, y, .045], [.012, y + .04, .075], 'crimson'));
  return e;
}
// the hilt seated at the scabbard's mouth (shown only while sheathed): guard, grip, pommel below the mouth (-Y); HILT_OFF = the
// seated sword's grip point below the mouth (scarlet_pose.mjs SK.hilt)
export const HILT_OFF = -(SWORD.guard + .01);
function hiltSheathed() {
  const off = HILT_OFF, e = [];
  e.push(...limb([[off + SWORD.gripLo, .021], [off + SWORD.gripHi, .019]], 'grip', {n: 8, caps: ''}));
  e.push(...limb([[off + SWORD.pommel, .02], [off + SWORD.gripLo, .025]], 'brass', {n: 8}), pommelEnd(off));
  e.push(cardY('guard', off + SWORD.guard, {X0: -.10, X1: .10, Z0: -.10, Z1: .10}));
  e.push(box([-.012, off + SWORD.guard - .012, -.04], [.012, off + SWORD.guard + .006, .04], 'iron'));
  return e;
}
// item_sword (PLAN §7.3.2, api.ITEM_MODEL): the rig's own scabbard with the hilt seated, ONE piece, the rig's texture only (0
// extra px). Boxes only (no lathe facets), every element turned -45 deg about Z round the model's centre, so the item lies on
// the diagonal like a vanilla sword (hilt lower-left, chape upper-right) and the vanilla handheld display transforms read
// right. Its length (S2d): the pommel 1.015 b below the centre .. the chape 1.015 b above (2.03 = the scabbard 1.525 + the hilt
// 0.505) at display scale 1.375 (MODEL_SCALE.item_sword): 23.62 model units (S2c's 23.57), so ITEM_DISPLAY and the reward
// item's look stay.
export const ITEM_SWORD = {shift: -.51, len: 2.03};
function itemSword() {
  const s = ITEM_SWORD.shift, L = SCAB.L, e = [], rot = ['z', 45, [0, 0, 0]];
  const bx = (a, b, tex) => box([a[0], a[1] + s, a[2]], [b[0], b[1] + s, b[2]], tex, {rot});
  e.push(bx([-.02, 0, -.045], [.02, L - .06, .045], 'lacquer'), bx([-.016, L - .06, -.04], [.016, L, .03], 'lacquer'));
  for (const sg of [1, -1]) e.push(cardX('scab', sg * .0215, {Z0: -.047, Z1: .047, Y0: s, Y1: L + s}, {flipU: sg < 0, rot}));
  for (const [a, b] of SCAB.fittings) e.push(bx([-.024, a, -.049], [.024, b, .049], 'brass'));
  for (const y of SCAB.hangers) e.push(bx([-.012, y, .045], [.012, y + .04, .075], 'crimson'));
  // the seated hilt: guard plate, the corded grip, the brass pommel (below the mouth)
  const off = HILT_OFF;
  e.push(bx([-.022, off + SWORD.gripLo, -.022], [.022, off + SWORD.gripHi, .022], 'grip'));
  e.push(bx([-.026, off + SWORD.pommel, -.026], [.026, off + SWORD.gripLo, .026], 'brass'));
  e.push(bx([-.06, off + SWORD.guard - .008, -.06], [.06, off + SWORD.guard + .008, .06], 'iron'));
  // F-I (HR-03, the D7 verifier's note): the guard's lotus card on the guard plate's top face (the item's shift s like every
  // box here; without it the card stood 0.51 b up the scabbard, a stray square plate beside its middle band)
  e.push(cardY('guard', off + SWORD.guard + .0085 + s, {X0: -.10, X1: .10, Z0: -.10, Z1: .10}));
  e[e.length - 1].rotation = {origin: [8, 8, 8], axis: 'z', angle: -45};
  return e;
}
// F-I (HR-03, lead decision 11-05): the item's slot icon (RP items/item_sword.json selects it on display_context gui / fixed /
// ground; the hands and the thrown prop keep item_sword above). The same sheathed sword drawn for slot resolution, in model px
// = GUI px (its display gui scale 1): along the 16 x 16 slot's diagonal like a vanilla sword (the pommel lower left, the chape
// upper right; ICON.len px along the diagonal, about 14.1 px across each way), every long part >= 2 GUI px wide (the
// scabbard ICON.scab, the grip ICON.grip: a readable bar at GUI x 2, not the 0.4-px hairline of the rig model), the guard a
// dark bar ICON.guard px across, brass fittings a little wider than the scabbard, a crimson cord; the scabbard's front face
// shows the rig's scab sprite. Rig sprites only (0 new atlas px); its own item definition too (unused by the game).
export const ICON = {len: 20, scab: 2.4, grip: 2.0, pommel: 2.4, guard: 5.2, fit: 2.8, depth: 1.6};
function itemSwordIcon() {
  const rot = {origin: [8, 8, 8], axis: 'z', angle: -45}, y0 = 8 - ICON.len / 2, e = [];
  // a box w x (y0 + a .. y0 + b) x d about the slot's centre line; `front` = the face toward the GUI camera (south)
  const bar = (w, a, b, side, front = side, d = ICON.depth) => {
    const faces = {};
    for (const k of ['north', 'east', 'west', 'up', 'down', 'south']) faces[k] = {texture: '#' + (k === 'south' ? front : side), uv: [0, 0, 16, 16]};
    return {from: [8 - w / 2, y0 + a, 8 - d / 2].map(r4), to: [8 + w / 2, y0 + b, 8 + d / 2].map(r4), rotation: rot, faces};
  };
  // the two ends no wider than 2.6 px, so their corners stay inside the 16 x 16 slot on the diagonal
  e.push(bar(ICON.pommel, 0, 1.0, 'brass'));                       // the pommel
  e.push(bar(ICON.grip, 1.0, 5.2, 'grip'));                        // the corded grip
  e.push(bar(ICON.guard, 5.2, 6.3, 'iron', 'iron', 2.4));          // the guard plate, edge-on to the slot
  e.push(bar(ICON.fit, 6.3, 7.4, 'brass'));                        // the mouth collar
  e.push(bar(ICON.scab, 7.4, 18.9, 'lacquer', 'scab'));            // the lacquered scabbard (its decorated face toward the camera)
  e.push(bar(ICON.fit, 9.6, 10.3, 'crimson', 'crimson', 1.8));     // the cord at the upper hanger
  e.push(bar(ICON.fit, 12.8, 13.5, 'brass', 'brass', 1.8));        // the middle band
  e.push(bar(ICON.scab + .2, 18.9, ICON.len, 'brass'));            // the chape
  return e;
}
// ---- intro props (white porcelain with violet) -----------------------------------------------------------------------------
// cup (pivot = the base centre): D 0.15 x 0.072 (S2d: it shows beside a 0.28-b box fist; S2c's sat inside its fist); its centre
// CUP.hand 0.10 out along the forearm from the grip (S2d round 2: 0.01 further out, its rim <= 0.03 into the fist's box at every hold);
// bottle (pivot = the base centre): 0.14 x 0.30 (S2c's profile x 1.15), a lotus-scroll belly, held by the neck
export const CUP = {r: .074, h: .072, centre: .036, hand: .10};
export const BOTTLE = {h: .299, neck: .30};                       // 12-22g: neck .27 -> .30, the fist's end no longer covers the rim she drinks from
function cup() {
  const e = lathe('y', [0, 0, 0], [{a: [0, .06], r: .0675, tex: 'porcelain'}], {vFrom: .06, vTo: 0, n: 8});
  // (12-23: the foot, the inside and the step under the rim follow the eight facets; a square disc showed its corners outside the round wall)
  e.push(...annulus('y', [0, 0, 0], .002, 0, .0675, '-', 'porcelain', {n: 8, stagger: .0005}), ...annulus('y', [0, 0, 0], .05, 0, .0675, '+', 'cup_in', {n: 8, stagger: .0005}),
    ...annulus('y', [0, 0, 0], .06, .0675, .074, '-', 'porcelain', {n: 8, stagger: .0005}));
  e.push(...lathe('y', [0, 0, 0], [{a: [.06, .072], r: .074, tex: 'cup_rim'}], {vFrom: .072, vTo: .06, n: 8}));
  return e;
}
function bottle() {
  const prof = [[0, .052], [.0345, .0667], [.1035, .0713], [.1725, .0575], [.2185, .0322], [.2703, .023], [.299, .0299]];
  const e = [];
  for (let i = 0; i < prof.length - 1; i++) e.push(...lathe('y', [0, 0, 0], [{a: [prof[i][0], prof[i + 1][0]], r: (prof[i][1] + prof[i + 1][1]) / 2, tex: 'bottle'}],
    {vFrom: .299, vTo: 0, n: 8}));
  // (12-23: every step between two rings is closed: the ground showed through the slits when the pour is seen from the front)
  const rs = prof.slice(1).map(([, r], i) => (prof[i][1] + r) / 2);
  for (let i = 0; i < rs.length - 1; i++) e.push(...annulus('y', [0, 0, 0], prof[i + 1][0], Math.min(rs[i], rs[i + 1]), Math.max(rs[i], rs[i + 1]), rs[i] < rs[i + 1] ? '-' : '+', 'porcelain',
    {n: 8, stagger: .0005}));
  e.push(...annulus('y', [0, 0, 0], .002, 0, rs[0], '-', 'porcelain', {n: 8, stagger: .0005}), ...annulus('y', [0, 0, 0], .2985, 0, rs[5], '+', 'porcelain', {n: 8, stagger: .0005}));
  return e;
}

// ---- assembly ---------------------------------------------------------------------------------------------------------------
// block models keyed by item model name (before toUnits); the body models (bodyModels) are already in model units
function blockModels() {
  const M = {empty: []};
  for (const [k, m] of Object.entries(FACE_MODELS)) M[m] = faceOverlay(k);
  for (const [k, ms] of Object.entries(MOUTH_MODELS)) ms.forEach((m, i) => { M[m] = M[m] || faceSpeaking(k, i); });
  M.sash_p1 = sashTails(false); M.sash_p2 = sashTails(true);
  M.hat_p1 = hat(false); M.hat_p2 = hat(true); M.hat_strings = hatStrings();
  M.sword = sword(); M.scabbard = scabbard(); M.hilt = hiltSheathed(); M.item_sword = itemSword(); M.item_sword_icon = itemSwordIcon();
  for (const g of ['lilac', 'pink', 'violet', 'gold', 'edge']) M['glow_' + g] = glow('glow_' + g);
  M.cup = cup(); M.bottle = bottle();
  return M;
}
// the display scale a model is shown at (the part that uses it); item_sword: the event's thrown display and the reward item
export const MODEL_SCALE = {sword: 1.5, scabbard: 1.5, hilt: 1.5, item_sword: 1.375, glow_lilac: 1.5, glow_pink: 1.5, glow_violet: 1.5, glow_gold: 1.5, glow_edge: 1.5};
// models with no ghost twin (glows, the item, empty, the mouths: a glowing form does not speak)
const NO_GHOST = new Set(['empty', 'item_sword', 'item_sword_icon', 'glow_lilac', 'glow_pink', 'glow_violet', 'glow_gold', 'glow_edge',
  ...Object.values(MOUTH_MODELS).flat().filter(m => !Object.values(FACE_MODELS).includes(m))]);
// the ghost texture's three regions (scarlet_paint ghost): u 0..16/3 the body gradient, 16/3..32/3 the brim mask, 32/3..16 the
// bead strings' mask. A tile / card face maps its own UV into the region; a skin face (a few pixels of the skin) shows the
// whole gradient, so every box face of the ghost body glows the same (core in the middle, rim at the edges)
function ghostUV(f) {
  if (f.texture === '#skin') {
    const [u0, v0, u1, v1] = f.uv;
    return [u0 <= u1 ? 0 : 16 / 3, v0 <= v1 ? 0 : 16, u0 <= u1 ? 16 / 3 : 0, v0 <= v1 ? 16 : 0].map(x => Math.round(x * 1e4) / 1e4);
  }
  const off = f.texture === '#brim' ? 16 / 3 : f.texture === '#strings' ? 32 / 3 : 0;
  return [off + f.uv[0] / 3, f.uv[1], off + f.uv[2] / 3, f.uv[3]].map(x => Math.round(x * 1e4) / 1e4);
}
export function allModels() {
  const B = {...bodyModels(), ...blockModels()}, M = {};
  for (const [n, els] of Object.entries(B)) {
    M[n] = IN_UNITS.has(n) ? els : toUnits(els, MODEL_SCALE[n] || 1); checkBounds(n, M[n]);
    if (!NO_GHOST.has(n)) {
      // the ghost twin: every face the ghost texture and tint index 0 (the form's colour: api.FORM_TINT), the faces unshaded
      M[ghostOf(n)] = M[n].map(e => ({...e, shade: false, faces: Object.fromEntries(Object.entries(e.faces).map(([k, f]) => {
        const o = {...f, texture: '#' + GHOST_TEX, uv: ghostUV(f), tintindex: 0};
        return [k, o];
      }))}));
    }
  }
  return M;
}
// A-frame model points (blocks at display scale 1; the caller multiplies by the part's PART_SCALE) of every element corner
export function modelPoints(els) {
  const out = [];
  for (const e of els) {
    const [x0, y0, z0] = e.from, [x1, y1, z1] = e.to;
    for (const x of [x0, x1]) for (const y of [y0, y1]) for (const z of [z0, z1]) {
      let P = [x, y, z];
      if (e.rotation) {
        const {origin: O, axis, angle} = e.rotation, a = angle * Math.PI / 180, c = Math.cos(a), s = Math.sin(a);
        const d = [P[0] - O[0], P[1] - O[1], P[2] - O[2]];
        const r = axis === 'x' ? [d[0], d[1] * c - d[2] * s, d[1] * s + d[2] * c] : axis === 'y' ? [d[0] * c + d[2] * s, d[1], -d[0] * s + d[2] * c] : [d[0] * c - d[1] * s, d[0] * s + d[1] * c, d[2]];
        P = [r[0] + O[0], r[1] + O[1], r[2] + O[2]];
      }
      out.push([8 - P[0], P[1] - 8, P[2] - 8]);
    }
  }
  return out;
}
void cardX; void card2;
