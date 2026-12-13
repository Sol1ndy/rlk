// Round V, lane VP (tools/dev/plan/combat/v_brief.md 3 "VP", 5): the avatar side of the perfect parry / perfect dodge beat.
// Invoked by build_player_rig.mjs (not run on its own). From tools/player_motion/beat/clips.json (one body track for all seven
// characters, sparse keys) it makes
//   rig characters (arle, skirk, navia)   dense clips pparry / pdodge (+ _i for the second loco weapon: scythe, cryo sword),
//                                         compiled by build_player_rig.mjs like any other clip (drawn, yaw locked, no fx)
//   mannequin characters (lumine, clorinde, ronova, nefer)   the same motion on a stand-in rig, char/motion/lite/**: the
//                                         cutscene actor's part models of that character (build_player_cine.mjs) + the weapon
//                                         the mannequin holds; the mannequin is hidden while it plays
//   char/motion/beat/**   the entry points player/def/beat/* calls: parry, dodge0, dodge, face, wglow_on / _off (the weapon
//                         glows yellow-white), tint_on / _off (the red-pink body glow of the perfect dodge), off
//   RP   the glow variants: <weapon>_glow for the five rig weapon models a beat clip shows (its own elements + an emissive
//        shell of the same elements on yellow-white "hot" copies of its own sprites), wg/<vanilla sword> for the swords a mannequin holds (the vanilla model + a glow card along
//        the blade), wg/orb for a catalyst character's hand, and their three small sprites
// Round D, lane DM (tools/dev/plan/combat/d_brief.md 3): the death motion, clip `death` of the same clips.json - the knees
// buckle, both knees land (marks.knee), the torso sways forward and is caught, the head drops (marks.head), the end pose is
// held. Rig characters: clips death / death_i (drawn, compiled like the beat clips); mannequin characters: frames lite/k/<t> on
// the stand-in rig. char/motion/death/**: on / off (what the two contract functions player/death/pose_on | pose_off call),
// and a driver of its own (death/run, re-scheduled every tick while a pose is on) - the clip runtime (char/motion/tick,
// lite/tick) is switched off by `dead` and by the beat's end, so the pose does not live in it: pmActive / plActive stay 0 and
// every entry that could take the rig back (char/motion/tick, char/motion/start, beat/parry | dodge, dash*) returns while
// dmOn is 1. The driver rebuilds a rig that a lifecycle cleanup removed (reload, a new avatar, another character) at the
// current frame.
//   clip options added for it: `contact` (tick ranges: the lowest corner of the leg boxes stands on the floor and the ankles
//   stay where they are - shift Y / Z solved, a kneel never floats or slides), a key's `blade` as {rest: [x, z], lift, max}
//   (the weapon's tip is let down to the floor along that heading: the pitch is solved per weapon from its length and the
//   hand's height, at most `max` degrees: a short weapon hangs), `roll` (degrees about the blade), `marks` (named ticks,
//   published as constants in load.mcfunction: #dmKnee / #dmHead / #dmLen tmp - checked here against the clip).
// Checks (throw): no body part below the floor on any tick, the weapon solve is finite; the death clip: no leg box corner and
// no weapon end below the floor, the constants in load.mcfunction equal the clip's marks.
// --beat-allow: report floor failures instead of stopping (authoring only).
// --beat-debug-dp <dir>: beat_dbg/spawn_<char>, beat_dbg/<char>/<clip>/<t> and <dir>/rp (a stand-in sword model) for the
// drawing tool tools/dev/sim/cb/beat_sheet.py.
import fs from 'node:fs';
import path from 'node:path';
import {png, paint, WEAPON_SPRITES} from './weapon_paint.mjs';
import {naviaWeaponSprites} from './navia_weapon_paint.mjs';

const rad = d => d * Math.PI / 180;
const mul = (a, b) => { const [x, y, z, w] = a, [X, Y, Z, W] = b; return [w * X + x * W + y * Z - z * Y, w * Y - x * Z + y * W + z * X, w * Z + x * Y - y * X + z * W, w * W - x * X - y * Y - z * Z]; };
const quat = (e = [0, 0, 0]) => { const [x, y, z] = e.map(a => rad(a) / 2); return mul(mul([0, 0, Math.sin(z), Math.cos(z)], [0, Math.sin(y), 0, Math.cos(y)]), [Math.sin(x), 0, 0, Math.cos(x)]); };
const conj = q => [-q[0], -q[1], -q[2], q[3]];
const rot = (q, v) => mul(mul(q, [...v, 0]), conj(q)).slice(0, 3);
const norm = v => { const l = Math.hypot(...v); return v.map(x => x / l); };
const cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
const dot = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
const add3 = (a, b) => [a[0] + b[0], a[1] + b[1], a[2] + b[2]];
// rotation by `deg` about the unit axis d
const about = (d, deg) => { const h = rad(deg) / 2, sn = Math.sin(h); return [d[0] * sn, d[1] * sn, d[2] * sn, Math.cos(h)]; };
// shortest rotation taking unit u to unit d
function fromTo(u, d) {
  const c = dot(u, d);
  if (c < -0.999999) { const a = norm(Math.abs(u[0]) < 0.9 ? cross(u, [1, 0, 0]) : cross(u, [0, 0, 1])); return [...a, 0]; }
  const x = cross(u, d), q = [...x, 1 + c], l = Math.hypot(...q);
  return q.map(v => v / l);
}
// euler [x, y, z] degrees with quat(e) = qz * qy * qx (the rig's order)
function eulerOf(q) {
  const [x, y, z, w] = q;
  const r20 = 2 * (x * z - w * y), r21 = 2 * (y * z + w * x), r22 = 1 - 2 * (x * x + y * y), r10 = 2 * (x * y + w * z), r00 = 1 - 2 * (y * y + z * z);
  const sy = Math.max(-1, Math.min(1, -r20));
  let ex, ey = Math.asin(sy), ez;
  if (Math.abs(sy) > 0.99999) { ex = Math.atan2(-2 * (y * z - w * x), 1 - 2 * (x * x + z * z)); ez = 0; }
  else { ex = Math.atan2(r21, r22); ez = Math.atan2(r10, r00); }
  return [ex, ey, ez].map(a => Math.round(a * 180 / Math.PI * 1000) / 1000);
}
const BODY = ['shift', 'root', 'torso', 'head', 'right_arm', 'right_elbow', 'left_arm', 'left_elbow', 'right_leg', 'right_knee', 'left_leg', 'left_knee'];
const lerp = (a, b, t) => a.map((x, i) => x + (b[i] - x) * t);
const r3 = v => v.map(x => Math.round(x * 1000) / 1000);

export function loadBeat(here) {
  return JSON.parse(fs.readFileSync(path.join(here, 'player_motion/beat/clips.json'), 'utf8')).clips;
}
// Keys are sticky like the rig's frames; every tick 0..length gets a body pose and a blade direction.
function dense(clip) {
  let prev = Object.fromEntries(BODY.map(k => [k, [0, 0, 0]]));
  const keys = clip.keys.map(k => { prev = {...prev, ...k.pose}; return {tick: k.tick, pose: structuredClone(prev), blade: k.blade, roll: k.roll}; });
  if (keys[0].tick !== 0 || keys.at(-1).tick !== clip.length) throw new Error('beat clip keys must start at tick 0 and end at the clip length');
  const out = [];
  for (let t = 0; t <= clip.length; t++) {
    let a = keys[0], b = keys[0];
    for (const k of keys) { if (k.tick <= t) a = k; if (k.tick >= t) { b = k; break; } }
    const u = b.tick === a.tick ? 0 : (t - a.tick) / (b.tick - a.tick), pose = {};
    for (const f of BODY) pose[f] = lerp(a.pose[f], b.pose[f], u);
    // grounded ticks: the lower foot (the end of the shin's centre line) stands exactly on the floor
    if ((clip.ground || []).some(([t0, t1]) => t >= t0 && t <= t1)) pose.shift = [pose.shift[0], pose.shift[1] - footY(pose), pose.shift[2]];
    // contact ticks (round D): the lowest corner of the four leg boxes stands on the floor and the ankles stay where they
    // are - the authored shift Y / Z are ignored
    if ((clip.contact || []).some(([t0, t1]) => t >= t0 && t <= t1)) { const [dy, dz] = contact(pose); pose.shift = [pose.shift[0], pose.shift[1] + dy, pose.shift[2] + dz]; }
    out.push({pose, a, b, u});
  }
  return out;
}
// height of the lower foot above the floor (hips at 0.75 + shift Y; thigh and shin 0.375 each; the root turns about the hips)
function footY(p) {
  const root = quat(p.root), ys = ['right', 'left'].map(side => {
    const leg = quat(p[side + '_leg']), shin = mul(leg, quat(p[side + '_knee']));
    return 0.75 + p.shift[1] + rot(root, [0, -0.375, 0].map((v, i) => rot(leg, [0, -0.375, 0])[i] + rot(shin, [0, -0.375, 0])[i]))[1];
  });
  return Math.min(...ys);
}
// Round D: the leg chain in the authoring frame (as build_player_rig.mjs transform(), before its Z flip): thigh and shin of
// both legs as {t, q}, and the ankle (the end of the shin's centre line).
const LEG_BOX = [[-.14, -.39, -.14], [.14, .01, .14]];      // a leg part's model box about its joint (the overlay layer included)
const CONTACT_Y = -0.015;                                    // where the standing rig's sole is: the overlay layer dips 0.015 b
function legChain(p) {
  const root = quat(p.root), hip = add3([0, .75, 0], p.shift), w = v => add3(hip, rot(root, v));
  return [['right', -1], ['left', 1]].map(([side, sign]) => {
    const leg = quat(p[side + '_leg']), shin = mul(leg, quat(p[side + '_knee']));
    const knee = add3([sign * .125, 0, 0], rot(leg, [0, -.375, 0]));
    return {thigh: {t: w([sign * .125, 0, 0]), q: mul(root, leg)}, shin: {t: w(knee), q: mul(root, shin)}, ankle: w(add3(knee, rot(shin, [0, -.375, 0])))};
  });
}
// the lowest corner of the leg boxes
function legLow(p) {
  let lo = Infinity;
  for (const l of legChain(p)) for (const part of [l.thigh, l.shin]) for (const x of [LEG_BOX[0][0], LEG_BOX[1][0]]) for (const y of [LEG_BOX[0][1], LEG_BOX[1][1]]) for (const z of [LEG_BOX[0][2], LEG_BOX[1][2]])
    lo = Math.min(lo, part.t[1] + rot(part.q, [x, y, z])[1]);
  return lo;
}
// -> [dy, dz] for shift: the lowest leg corner at CONTACT_Y, the ankles (their mean) at z 0
function contact(p) {
  const legs = legChain(p);
  return [CONTACT_Y - legLow(p), -(legs[0].ankle[2] + legs[1].ankle[2]) / 2];
}
// the right hand (where a weapon's grip is) in the authoring frame
function handOf(p) {
  const root = quat(p.root), body = quat(p.torso), arm = mul(body, quat(p.right_arm)), fore = mul(arm, quat(p.right_elbow));
  return add3(add3([0, .75, 0], p.shift), rot(root, add3(add3(rot(body, [-.34375, .625, 0]), rot(arm, [0, -.25, 0])), rot(fore, [0, -.34375, 0]))));
}
const foreQ = p => mul(quat(p.root), mul(mul(quat(p.torso), quat(p.right_arm)), quat(p.right_elbow)));
// The blade direction of a frame. A key's `blade`: "arm" (along the key's forearm), [x, y, z], or (round D) {rest: [x, z],
// lift, max}: the heading [x, z] pitched down until the weapon's lowest corner (geo.pts: the model's own boxes about the grip)
// is `lift` over the floor at the frame's own hand height - at most `max` degrees (the hand is too high for the weapon: it
// hangs). geo = {axis, pts}: the model's blade axis and its corner points about the grip, in the rig's authoring frame.
const weaponQ = (geo, d, roll) => mul(about(d, roll), fromTo(norm(geo.axis), d));
const lowOf = (geo, hand, d, roll) => { const q = weaponQ(geo, d, roll); let lo = Infinity; for (const p of geo.pts) lo = Math.min(lo, hand[1] + rot(q, p)[1]); return lo; };
function bladeDir(frame, geo) {
  const {pose, a, b, u} = frame, roll = (a.roll ?? 0) + ((b.roll ?? 0) - (a.roll ?? 0)) * u;
  const dir = k => {
    if (k.blade === 'arm') return rot(foreQ(k.pose), [0, -1, 0]);
    if (Array.isArray(k.blade)) return norm(k.blade);
    if (!geo) throw new Error('beat: a {rest} blade needs the weapon geometry');
    const [hx, hz] = norm([k.blade.rest[0], k.blade.rest[1]]), lift = k.blade.lift ?? 0.03, max = rad(k.blade.max ?? 75), hand = handOf(pose);
    const at = pitch => [hx * Math.cos(pitch), -Math.sin(pitch), hz * Math.cos(pitch)], clear = pitch => lowOf(geo, hand, at(pitch), roll) - lift;
    if (clear(max) >= 0) return at(max);
    let hi = max, lo = max;                                  // the steepest pitch that clears the floor: a bracket, then bisection
    while (lo > rad(-45) && clear(lo) < 0) { hi = lo; lo -= rad(1); }
    for (let i = 0; i < 30 && clear(lo) >= 0; i++) { const mid = (lo + hi) / 2; if (clear(mid) >= 0) lo = mid; else hi = mid; }
    return at(lo);
  };
  return {d: norm(lerp(dir(a), dir(b), u)), roll};
}
// the weapon's lowest corner over the floor
export function bladeLow(frame, geo) {
  const {d, roll} = bladeDir(frame, geo);
  return lowOf(geo, handOf(frame.pose), d, roll);
}
// The weapon fields that put the model's blade axis along the wanted direction: axis / grip are the model's blade axis and
// grip point in the rig's authoring frame (a rig weapon: +Y, the origin; the vanilla sword sprite: its diagonal, its handle).
function solve(frame, axis, grip, scale, geo) {
  const {pose} = frame, qf = foreQ(pose);
  const {d, roll} = bladeDir(frame, geo);
  const qw = mul(conj(qf), geo ? weaponQ(geo, d, roll) : mul(about(d, roll), fromTo(norm(axis), d)));
  const weapon = eulerOf(qw), shift = rot(quat(weapon), grip.map(x => -x * scale));
  if (![...weapon, ...shift].every(Number.isFinite)) throw new Error('beat: weapon solve is not finite');
  return {...Object.fromEntries(BODY.map(f => [f, r3(pose[f])])), weapon, weapon_shift: r3(shift), weapon_scale: [scale, scale, scale]};
}
const SWORD_AXIS = [-Math.SQRT1_2, Math.SQRT1_2, 0], SWORD_GRIP = [0.28, -0.28, 0], SWORD_SCALE = 0.85;
export const BEAT_CLIPS = ['pparry', 'pdodge'];
// Round W (lane WP): the dodge itself (the reference game's dodge; the old dash is gone). dash = the plain dodge with no
// direction held (a twist on the spot), dash_l = with a direction held (a low lunge-step), dash_b = the move turned into a
// back-step away from the attacker when the dodge avoided an attack. Rig characters: compiled clips, weapon on the back
// ("sheathed", as the old dash clip was); the mannequin characters: the mannequin's own crouch pose (player/dodge/crouch).
// Round Y (the user, 11-30): the double dodge is removed - its aerial cartwheel (clip dash2, the stand-in rig's lite/f,
// char/motion/dash2, lite/start_f) is no longer generated; the stand-in rig plays the two beat clips only.
export const DODGE_CLIPS = ['dash', 'dash_l', 'dash_b'];
const DODGE_ACTIVE = DODGE_CLIPS.map(c => `unless data storage rlk:player_motion active{clip:"${c}"}`).join(' ');
const LITE_CLIPS = [['pparry', 'p'], ['pdodge', 'd']];        // clip, its lite/<short>/ folder; plClip = index + 1
// Round D (lane DM): the death motion. DEATH_GUARD = the first line of every entry that would take the rig from a held pose.
export const DEATH_CLIP = 'death';
export const DEATH_GUARD = 'execute if score @s dmOn matches 1 run return 0';
// A weapon model's corner points in the rig's authoring frame (b about the model's centre [8, 8, 8]; a model point (x, y, z) px
// sits at (8 - x, y - 8, z - 8) / 16: the item display's model is turned 180 degrees about Y and transform() flips Z).
const elPoints = elements => elements.flatMap(el => [el.from[0], el.to[0]].flatMap(x => [el.from[1], el.to[1]].flatMap(y => [el.from[2], el.to[2]].map(z => {
  let P = [x, y, z];
  if (el.rotation) {
    const {origin: O, axis, angle} = el.rotation, c = Math.cos(rad(angle)), n = Math.sin(rad(angle)), v = P.map((q, i) => q - O[i]);
    const r = axis === 'x' ? [v[0], v[1] * c - v[2] * n, v[1] * n + v[2] * c] : axis === 'y' ? [v[0] * c + v[2] * n, v[1], -v[0] * n + v[2] * c] : [v[0] * c - v[1] * n, v[0] * n + v[1] * c, v[2]];
    P = r.map((q, i) => q + O[i]);
  }
  return [(8 - P[0]) / 16, (P[1] - 8) / 16, (P[2] - 8) / 16];
}))));
// a rig weapon: the grip at the model's centre, the blade along +Y
const rigGeo = (elements, scale) => ({axis: [0, 1, 0], pts: elPoints(elements).map(p => p.map(x => x * scale))});
// The vanilla sword sprite the mannequin characters hold (a flat 16 x 16 px sprite, 1 px thick, the blade on its diagonal):
// a band along the diagonal and the guard, a little wider than any vanilla sword. Also the debug datapack's stand-in sword.
const SWORD_BAR = [...Array.from({length: 15}, (_, i) => ({from: [i, i, 7.5], to: [i + 2, i + 2, 8.5]})), {from: [2, 5, 7.4], to: [5.5, 7.5, 8.6]}, {from: [5, 2, 7.4], to: [7.5, 5.5, 8.6]}];
const SWORD_GEO = {axis: SWORD_AXIS, pts: elPoints(SWORD_BAR).map(p => p.map((x, i) => (x - SWORD_GRIP[i]) * SWORD_SCALE))};
const bodyOnly = f => Object.fromEntries(BODY.map(k => [k, r3(f.pose[k])]));
export const LITE = [                          // #charN, the cutscene actor's part models, what the mannequin holds
  {n: 1, key: 'lumine', hold: 'sword'}, {n: 4, key: 'clorinde', hold: 'sword'},
  {n: 7, key: 'ronova', hold: 'catalyst', cat: 'rlk_rncat'}, {n: 8, key: 'nefer', hold: 'catalyst', cat: 'rlk_nfcat'}];
export const HELD_SWORDS = ['iron_sword', 'diamond_sword', 'netherite_sword'];
const variantsOf = info => info.locoWeapons.map((w, i) => ({suffix: i ? '_i' : '', weapon: w.weapon, cond: w.if}));

// Clips for one rig character, merged into its clip set by build_player_rig.mjs before compiling.
export function beatFragments(here, char, info, models) {
  const src = loadBeat(here), clips = {};
  // round D: the death motion, weapon in the hand (drawn; a weapon on the back is drawn without the sparkle), heading free
  // (char/motion/death/* turns the rig as the avatar faces)
  for (const v of variantsOf(info)) clips[DEATH_CLIP + v.suffix] = {
    length: src[DEATH_CLIP].length, weapon: v.weapon, weapon_state: 'drawn', draw_fx: false, locked_yaw: false, audio: false,
    note: `GENERATED by build_player_beat.mjs from player_motion/beat/clips.json (${DEATH_CLIP}); edit that file.`,
    frames: dense(src[DEATH_CLIP]).map((f, t) => ({tick: t, pose: solve(f, [0, 1, 0], [0, 0, 0], 1, rigGeo(models[v.weapon], info.weaponScale))}))};
  for (const name of BEAT_CLIPS) for (const v of variantsOf(info)) {
    clips[name + v.suffix] = {
      length: src[name].length, weapon: v.weapon, weapon_state: 'drawn', draw_fx: false, locked_yaw: true, basis: 'body', audio: false,
      note: `GENERATED by build_player_beat.mjs from player_motion/beat/clips.json (${name}); edit that file.`,
      frames: dense(src[name]).map((f, t) => ({tick: t, pose: solve(f, [0, 1, 0], [0, 0, 0], 1)}))};
  }
  for (const name of DODGE_CLIPS) clips[name] = {
    length: src[name].length, weapon: info.weapon, weapon_state: 'sheathed', draw_fx: false, locked_yaw: true, basis: 'body', audio: false,
    note: `GENERATED by build_player_beat.mjs from player_motion/beat/clips.json (${name}); edit that file.`,
    frames: dense(src[name]).map((f, t) => ({tick: t, pose: bodyOnly(f)}))};
  return clips;
}

// ---- glow geometry ---------------------------------------------------------------------------------------------------------
// The emissive shell of a rig weapon: every element once more, 0.3 px larger on each side, with the same faces and UVs on the
// "hot" copy of each sprite (the weapon's own painting pushed to yellow-white, a little transparent), light emission 15, no
// shading: the model itself turns yellow-white and follows every cut-out of its sprites (a flat-colour shell would turn the
// scythe's crescent quad into a rectangle).
export const GLOW_MODELS = ['spear', 'scythe', 'sword', 'cryo_sword', 'navia_halberd'];     // what a beat clip can show
export function glowShell(elements, inflate = 0.3) {
  return elements.map(el => ({
    from: el.from.map(x => Math.max(-16, x - inflate)), to: el.to.map(x => Math.min(32, x + inflate)),
    ...(el.rotation ? {rotation: el.rotation} : {}), shade: false, light_emission: 15,
    faces: Object.fromEntries(Object.entries(el.faces).map(([k, f]) => [k, {...f, texture: f.texture + '_hot'}]))}));
}
export const hotTextures = textures => Object.fromEntries(Object.entries(textures).filter(([k]) => k !== 'particle').map(([k, v]) => [k + '_hot', v + '_hot']));
const SPR = n => 'rlk:player_motion/weapons/' + n;
const HOT = [255, 246, 196];
function sprites(rpRoot, hot) {
  const dir = path.join(rpRoot, 'assets/rlk/textures/player_motion/weapons');
  fs.mkdirSync(dir, {recursive: true});
  const px = (w, h, f) => { const a = Buffer.alloc(w * h * 4); for (let y = 0; y < h; y++) for (let x = 0; x < w; x++) a.set(f(x, y).map(v => Math.max(0, Math.min(255, Math.round(v)))), (y * w + x) * 4); return png(w, h, a); };
  // <sprite>_hot: the sprite at half resolution (the UVs are relative), 90 % toward yellow-white (ref_pd.md: #FDF7D4 /
  // #F5C058), alpha 235 where the sprite is opaque (round W, review T3-07: at 72 % / 205 the dark red scythe read orange-brown)
  const all = {...WEAPON_SPRITES, ...naviaWeaponSprites()}, names = [];
  for (const name of hot) {
    const [w, h, fn] = all[name], hw = Math.max(8, w >> 1), hh = Math.max(8, h >> 1), buf = paint(hw, hh, fn);
    for (let i = 0; i < hw * hh; i++) {
      if (!buf[i * 4 + 3]) continue;
      for (let k = 0; k < 3; k++) buf[i * 4 + k] = Math.round(buf[i * 4 + k] + (HOT[k] - buf[i * 4 + k]) * 0.9);
      buf[i * 4 + 3] = 235;
    }
    fs.writeFileSync(path.join(dir, name + '_hot.png'), png(hw, hh, buf));
    names.push(name + '_hot');
  }
  // wglow_blade: for the vanilla sword sprite (blade on the texture diagonal): a hot line along the blade in a soft halo
  fs.writeFileSync(path.join(dir, 'wglow_blade.png'), px(64, 64, (x, y) => {
    const u = (x + 0.5) / 64, v = 1 - (y + 0.5) / 64, along = (u + v) / 2, off = Math.abs(u - v) / Math.SQRT2;
    const span = Math.max(0, Math.min(1, (along - 0.2) / 0.12)) * Math.max(0, Math.min(1, (1.0 - along) / 0.06));
    const core = Math.exp(-((off / 0.035) ** 2)), halo = Math.exp(-((off / 0.13) ** 2)) * 0.55;
    const al = Math.max(core, halo) * span;
    return [255, 247 - 30 * (1 - core), 205 - 90 * (1 - core), 235 * al];
  }));
  // wglow_orb: a round yellow-white light (a catalyst character's hand)
  fs.writeFileSync(path.join(dir, 'wglow_orb.png'), px(32, 32, (x, y) => {
    const r = Math.hypot(x - 15.5, y - 15.5) / 15.5, core = Math.exp(-((r / 0.28) ** 2)), halo = Math.exp(-((r / 0.62) ** 2)) * 0.6;
    return [255, 248 - 26 * (1 - core), 210 - 95 * (1 - core), r > 1 ? 0 : 240 * Math.max(core, halo)];
  }));
  return [...names, 'wglow_blade', 'wglow_orb'];
}
// Atlas entries, appended once after the weapon sprites (weapon_paint.mjs) and before the rig's block aliases are re-appended.
// hot = the sprite names the glow models use (build_player_rig.mjs collects them from the models' faces).
export function beatAtlas(rpRoot, hot) {
  const names = sprites(rpRoot, hot), p = path.join(rpRoot, 'assets/minecraft/atlases/items.json');
  const atlas = JSON.parse(fs.readFileSync(p, 'utf8')), known = new Set(atlas.sources.map(s => s.sprite || s.resource));
  for (const n of names) if (!known.has(SPR(n))) atlas.sources.push({type: 'minecraft:single', resource: SPR(n)});
  fs.writeFileSync(p, JSON.stringify(atlas, null, 2) + '\n');
}

// ---- everything else -------------------------------------------------------------------------------------------------------
export function buildBeat({fn, json, assets, rpRoot, dpRoot, here, transform, nbt, nbtFeet, characters, modelIds, glowing, weaponSpan, weaponEls, arg, rigFace, RIDE_Y, RIDER}) {
  const src = loadBeat(here), M = 'rlk:char/motion';
  const parts = ['head', 'body', 'right_arm', 'right_forearm', 'left_arm', 'left_forearm', 'right_leg', 'right_shin', 'left_leg', 'left_shin', 'weapon'];
  const rig = Object.entries(characters);
  const GLOW = 'shadow_strength:0.99f,brightness:{sky:15,block:15}';
  // ---- RP: the mannequin swords' glow variants and the orb ----
  const card = (tex, a, b, z) => ({from: [a, a, z], to: [b, b, z], shade: false, light_emission: 15,
    faces: {north: {texture: '#glow', uv: [16, 0, 0, 16]}, south: {texture: '#glow', uv: [0, 0, 16, 16]}}});
  json(path.join(assets, 'models/item/player_motion/wg/blade.json'), {ambientocclusion: false, textures: {glow: SPR('wglow_blade'), particle: SPR('wglow_blade')},
    elements: [card('glow', -2, 18, 6.9), card('glow', -2, 18, 9.1)]});
  const orbEl = (ax) => ({from: ax === 'x' ? [8, 3, 3] : ax === 'y' ? [3, 8, 3] : [3, 3, 8], to: ax === 'x' ? [8, 13, 13] : ax === 'y' ? [13, 8, 13] : [13, 13, 8], shade: false, light_emission: 15,
    faces: Object.fromEntries((ax === 'x' ? ['east', 'west'] : ax === 'y' ? ['up', 'down'] : ['north', 'south']).map(k => [k, {texture: '#glow', uv: [0, 0, 16, 16]}]))});
  json(path.join(assets, 'models/item/player_motion/wg/orb.json'), {ambientocclusion: false, textures: {glow: SPR('wglow_orb'), particle: SPR('wglow_orb')}, elements: ['x', 'y', 'z'].map(orbEl)});
  json(path.join(assets, 'items/player_motion/wg/orb.json'), {model: {type: 'minecraft:model', model: 'rlk:item/player_motion/wg/orb'}});
  for (const s of HELD_SWORDS) json(path.join(assets, 'items/player_motion/wg', s + '.json'), {model: {type: 'minecraft:composite', models: [
    {type: 'minecraft:model', model: 'minecraft:item/' + s}, {type: 'minecraft:model', model: 'rlk:item/player_motion/wg/blade'}]}});

  // ---- floor check (display space: y is up; a part box corner c of the model sits at t + R(q)(-cx, cy, -cz) * s) ----
  const BOX = {head: [[-.28, 0, -.28], [.28, .53, .28]], body: [[-.27, -.77, -.14], [.27, .02, .14]],
    right_arm: [[-.11, -.26, -.14], [.11, .13, .14]], right_forearm: [[-.11, -.39, -.14], [.11, .01, .14]],
    left_arm: [[-.11, -.26, -.14], [.11, .13, .14]], left_forearm: [[-.11, -.39, -.14], [.11, .01, .14]],
    right_leg: [[-.14, -.39, -.14], [.14, .01, .14]], right_shin: [[-.14, -.39, -.14], [.14, .01, .14]],
    left_leg: [[-.14, -.39, -.14], [.14, .01, .14]], left_shin: [[-.14, -.39, -.14], [.14, .01, .14]]};
  const lowest = (vals, span) => {
    let lo = Infinity, who = '';
    const see = (name, v, c) => { const y = v.t[1] + rot(v.q, [-c[0], c[1], -c[2]].map((x, i) => x * (v.s ? v.s[i] : 1)))[1]; if (y < lo) { lo = y; who = name; } };
    // legs: the limb's centre line (a tilted foot's toe or heel corner dips a few centimetres in every clip of this rig);
    // head, torso and arms: the box corners
    for (const [name, [a, b]] of Object.entries(BOX)) {
      if (name.includes('leg') || name.includes('shin')) { see(name, vals[name], [0, a[1] + 0.015, 0]); continue; }
      for (const x of [a[0], b[0]]) for (const y of [a[1], b[1]]) for (const z of [a[2], b[2]]) see(name, vals[name], [x, y, z]);
    }
    if (span) for (const y of span) see('weapon', vals.weapon, [0, (y - 8) / 16, 0]);
    return [lo, who];
  };
  const report = [];
  // --beat-allow (authoring only): report the floor failures and go on
  const bad = msg => { if (arg('--beat-allow') !== undefined || process.argv.includes('--beat-allow')) console.log('ALLOWED: ' + msg); else throw new Error(msg); };
  const check = (label, vals, span) => {
    const [lo, who] = lowest(vals, null);
    if (lo < -0.02) bad(`beat ${label}: ${who} is ${(-lo).toFixed(3)} b below the floor`);
    const [wlo] = span ? lowest(vals, span) : [lo];
    report.push(`${label} body ${lo.toFixed(3)} weapon ${wlo.toFixed(3)}`);
    if (wlo < -0.12) bad(`beat ${label}: the weapon is ${(-wlo).toFixed(3)} b below the floor`);
  };
  const debugDp = arg('--beat-debug-dp') && path.resolve(arg('--beat-debug-dp'));
  const dbg = (n, lines) => { if (!debugDp) return; const p = path.join(debugDp, 'data/rlk/function', n + '.mcfunction'); fs.mkdirSync(path.dirname(p), {recursive: true}); fs.writeFileSync(p, lines.join('\n') + '\n'); };
  if (debugDp) fs.rmSync(path.join(debugDp, 'data/rlk/function/beat_dbg'), {recursive: true, force: true});
  const dbgSummon = (name, item, v) => `summon minecraft:item_display ~ ~ ~ {Tags:["rlk_pm","rlk_pm_${name}"],billboard:"fixed",item_display:"none",transformation:${nbtFeet(v)},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"${item}"}}}`;
  const dbgPose = vals => parts.map(n => `data merge entity @e[tag=rlk_pm_${n},limit=1] {start_interpolation:0,interpolation_duration:0,transformation:${nbtFeet(vals[n])}}`);

  // ---- rig characters: the per-tick floor check and the debug frames of the compiled clips ----
  for (const [char, info] of rig) for (const name of BEAT_CLIPS) for (const v of variantsOf(info)) {
    const frames = dense(src[name]).map(f => solve(f, [0, 1, 0], [0, 0, 0], 1));
    frames.forEach((pose, t) => {
      const vals = transform({...pose, weapon_attach: 'hand', weapon_scale: pose.weapon_scale.map(x => x * info.weaponScale)});
      check(`${char}/${name + v.suffix} t${t}`, vals, weaponSpan[v.weapon]);
      dbg(`beat_dbg/${char}/${name + v.suffix}/${t}`, dbgPose(vals));
      if (t === 0) dbg(`beat_dbg/spawn_${char}${v.suffix}`, parts.map(n => dbgSummon(n, n === 'weapon' ? `rlk:player_motion/weapons/${v.weapon}` : `rlk:player_motion/${char}/${n}`, vals[n])));
      if (t === 0) dbg(`beat_dbg/spawn_${char}${v.suffix}_glow`, parts.map(n => dbgSummon(n, n === 'weapon' ? `rlk:player_motion/weapons/${v.weapon}_glow` : `rlk:player_motion/${char}/${n}`, vals[n])));
    });
    for (const c of [name + v.suffix]) {
      fn(`${char}_fx/${c}`, `# Beat clip ${c} (build_player_beat.mjs): no particles of its own - the effects are player/def/fx/* on the beat's clock.`);
      fn(`events/${char}/${c}`, `# Beat clip ${c} (build_player_beat.mjs): no hit, step or lock events - presentation only, cut short by the player's next action.`);
    }
  }
  // the dodge clips of the rig characters (weapon on the back: checked and drawn without it)
  for (const [char] of rig) for (const name of DODGE_CLIPS) {
    dense(src[name]).forEach((f, t) => {
      const vals = transform({...bodyOnly(f), weapon_attach: 'hand', weapon_scale: [0, 0, 0]});
      check(`${char}/${name} t${t}`, vals, null);
      dbg(`beat_dbg/${char}/${name}/${t}`, dbgPose(vals));
    });
    fn(`${char}_fx/${name}`, `# Dodge clip ${name} (build_player_beat.mjs): no particles of its own - the puff and the sounds are player/dash_go's.`);
    fn(`events/${char}/${name}`, `# Dodge clip ${name} (build_player_beat.mjs): no hit, step or lock events - gameplay moves the body (player/dash_move_tick).`);
  }
  // ---- the stand-in rig of the mannequin characters (char/motion/lite) ----
  const liteFrames = Object.fromEntries(LITE_CLIPS.map(([name]) => [name, dense(src[name]).map(f => transform({...solve(f, SWORD_AXIS, SWORD_GRIP, SWORD_SCALE), weapon_attach: 'hand'}))]));
  const LP = n => `@e[tag=rlk_pl_${n},limit=1]`;
  LITE_CLIPS.forEach(([name, short], ci) => {
    liteFrames[name].forEach((vals, t) => {
      check(`lite/${name} t${t}`, vals, null);
      fn(`lite/${short}/${t}`, parts.map(n => `data merge entity ${LP(n)} {interpolation_duration:1,start_interpolation:0,transformation:${nbt(vals[n])}}`).join('\n'));
      for (const c of LITE) dbg(`beat_dbg/${c.key}/${name}/${t}`, dbgPose(vals));
    });
    fn(`lite/${short}/pose`, liteFrames[name].map((_, t) => `execute if score @s plTick matches ${t} run return run function ${M}/lite/${short}/${t}`).join('\n'));
  });
  for (const c of LITE) {
    const v0 = liteFrames.pparry[0];
    fn(`lite/spawn_${c.key}`, [`# ${c.key}'s stand-in rig at the avatar: the cutscene actor's part models + the weapon the mannequin holds (copied before it is hidden).`,
      ...parts.map(n => `summon minecraft:item_display ~ ~${RIDE_Y} ~ {Tags:["rlk_pet","rlk_pl","${RIDER}","rlk_pl_${n}"],NoGravity:1b,Invulnerable:1b,billboard:"fixed",item_display:"none",interpolation_duration:1,teleport_duration:1,view_range:1.5f,width:0f,height:0f,shadow_radius:0f,transformation:${nbt(v0[n])}${n === 'weapon' ? '' : `,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:player_motion/${c.key}/${n}"}}`}}`),
      ...(c.hold === 'sword' ? [`item replace entity ${LP('weapon')} contents from entity @e[tag=rlk_av,limit=1] weapon.mainhand`] : [])].join('\n'));
    for (const g of ['', '_glow']) dbg(`beat_dbg/spawn_${c.key}${g}`, parts.map(n => dbgSummon(n, n === 'weapon' ? (c.hold === 'sword' ? 'rlk:beat_dbg/sword' + g : g ? 'rlk:player_motion/wg/orb' : 'rlk:empty') : `rlk:player_motion/${c.key}/${n}`, v0[n])));
  }
  if (debugDp) {       // the stand-in for the vanilla sword sprite (same plane, blade on the same diagonal) and its glow composite
    const a = path.join(debugDp, 'rp/assets/rlk');
    const faces = Object.fromEntries(['north', 'south', 'east', 'west', 'up', 'down'].map(k => [k, {texture: '#t', uv: [0, 0, 16, 16]}])), bar = SWORD_BAR.map(el => ({...el, faces}));
    json(path.join(a, 'models/item/beat_dbg/sword.json'), {textures: {t: 'rlk:player_motion/light_gray_concrete'}, elements: bar});
    json(path.join(a, 'items/beat_dbg/sword.json'), {model: {type: 'minecraft:model', model: 'rlk:item/beat_dbg/sword'}});
    json(path.join(a, 'items/beat_dbg/sword_glow.json'), {model: {type: 'minecraft:composite', models: [{type: 'minecraft:model', model: 'rlk:item/beat_dbg/sword'}, {type: 'minecraft:model', model: 'rlk:item/player_motion/wg/blade'}]}});
    fs.writeFileSync(path.join(debugDp, 'floor.txt'), report.join('\n') + '\n');
  }
  const liteIf = c => `execute if score #charN tmp matches ${c.n}`;
  // round Z (lane ZV): the stand-in rig's yaw (its position is the avatar's: it rides it, build_player_rig.mjs RIDE_Y)
  const liteFace = 'rotated as @e[tag=rlk_pl_basis,limit=1] rotated ~ 0 as @e[type=minecraft:item_display,tag=rlk_pl] run rotate @s ~ 0';
  const HIDE = ['effect give @e[tag=rlk_av,limit=1] minecraft:invisibility infinite 0 true', 'item replace entity @e[tag=rlk_av,limit=1] weapon.mainhand with minecraft:air', 'item replace entity @e[tag=rlk_av,limit=1] weapon.offhand with minecraft:air'];
  fn('lite/hide', ['# The mannequin is hidden while its stand-in rig plays (as char/motion/hide_avatar does for the rig characters).', ...HIDE].join('\n'));
  LITE_CLIPS.forEach(([name, short], ci) => fn(`lite/start_${short}`, [
    `# @s = player (a mannequin character; from ${M}/${name === 'pparry' ? 'beat/parry' : 'beat/dodge'}): play ${name} on the stand-in rig. Nothing in developer mode (no avatar).`,
    'execute unless entity @e[tag=rlk_av,limit=1] run return 0',
    '# parts left by another character or an unfinished run are not reused',
    'execute unless score @s plActive matches 1 run kill @e[tag=rlk_pl]',
    ...LITE.map(c => `${liteIf(c)} unless entity @e[tag=rlk_pl,limit=1] at @e[tag=rlk_av,limit=1] run function ${M}/lite/spawn_${c.key}`),
    'execute unless entity @e[tag=rlk_pl,limit=1] run return 0',
    'scoreboard players set @s plActive 1', 'scoreboard players set @s plTick -1', `scoreboard players set @s plClip ${ci + 1}`, `scoreboard players set @s plLen ${src[name].length}`,
    '# heading: toward the attacker (the beat\'s tag), else as the avatar faces; fixed for the clip',
    'kill @e[tag=rlk_pl_basis]', 'execute at @e[tag=rlk_av,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_pet","rlk_pl_basis"]}',
    'execute at @e[tag=rlk_av,limit=1] rotated as @e[tag=rlk_av,limit=1] rotated ~ 0 run tp @e[tag=rlk_pl_basis,limit=1] ~ ~ ~ ~ ~',
    'execute if entity @e[tag=rlk_bt_atk,limit=1] as @e[tag=rlk_pl_basis,limit=1] at @s facing entity @e[tag=rlk_bt_atk,limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ ~',
    '# round Z (lane ZV): the stand-in rig rides the avatar as the rig characters\' displays do (char/motion/ride/on); only its yaw is set',
    `execute ${liteFace}`, `function ${M}/ride/on`, `schedule function ${M}/ride/late 1t`,
    `function ${M}/lite/hide`].join('\n')));
  fn('lite/tick', ['# @s = player, once per game tick while the stand-in rig plays (player/def/beat/post, after the avatar moved).',
    `execute unless entity @e[tag=rlk_av,limit=1] run return run function ${M}/lite/stop`,
    `execute unless entity @e[tag=rlk_pl,limit=1] run return run function ${M}/lite/stop`,
    `execute if score @s dead matches 1 run return run function ${M}/lite/stop`,
    `execute if score @s pkMode matches 1.. run return run function ${M}/lite/stop`,
    'scoreboard players add @s plTick 1',
    `execute if score @s plTick > @s plLen run return run function ${M}/lite/stop`,
    `function ${M}/lite/hide`,
    `execute ${liteFace}`, `schedule function ${M}/ride/late 1t`,
    `execute if score @s plClip matches 1 run return run function ${M}/lite/p/pose`,
    `function ${M}/lite/d/pose`].join('\n'));
  fn('lite/stop', ['# @s = player. The stand-in rig goes, the mannequin shows again with its weapon (as char/motion/stop).',
    'scoreboard players set @s plActive 0', 'kill @e[tag=rlk_pl]', 'kill @e[tag=rlk_pl_basis]',
    'execute if entity @e[tag=rlk_av,limit=1] run effect clear @e[tag=rlk_av,limit=1] minecraft:invisibility',
    'execute if entity @e[tag=rlk_av,limit=1] run item replace entity @e[tag=rlk_av,limit=1] weapon.mainhand from entity @s hotbar.0',
    'execute if entity @e[tag=rlk_av,limit=1] run function rlk:view/av_unwrap',
    'execute if score #charN tmp matches 7..8 run item replace entity @e[tag=rlk_av,limit=1] weapon.mainhand with minecraft:air'].join('\n'));

  // ---- char/motion/beat: the entry points ----
  const startRig = clip => rig.flatMap(([char, info]) => variantsOf(info).map((v, i, all) =>
    `execute if score #charN tmp matches ${info.id} ${all.length === 1 ? '' : i ? 'if ' + v.cond + ' ' : 'unless ' + all[1].cond + ' '}run function ${M}/start {char:"${char}",clip:"${clip + v.suffix}"}`));
  fn('beat/face', ['# The beat clip\'s heading: toward the attacker (tag rlk_bt_atk) when there is one (the lunge goes at it, the handspring lands',
    '# facing it); the clip\'s yaw is locked on its basis marker.',
    'execute unless entity @e[tag=rlk_bt_atk,limit=1] run return 0',
    'execute as @e[tag=rlk_pm_basis,limit=1] at @s facing entity @e[tag=rlk_bt_atk,limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ ~',
    `execute ${rigFace('@e[tag=rlk_pm_basis,limit=1]')}`].join('\n'));
  fn('beat/parry', ['# @s = player, on the contact tick of a perfect parry (player/def/beat/start_p): the deflect -> lunge freeze -> ready guard motion',
    '# (clip pparry; ref_pd.md 4) and the weapon\'s yellow-white glow. Rig characters play their clip, mannequin characters the stand-in rig.',
    '# A rig character that has already started another action since the F (an attack clip, a skill) keeps it: only the guard clip',
    '# or no clip gives way to the lunge. The weapon glows either way.',
    '# Round D: not while the death pose is held (char/motion/death).', DEATH_GUARD,
    `execute if score @s pmActive matches 1 unless data storage rlk:player_motion active{clip:"guard"} unless data storage rlk:player_motion active{clip:"pparry"} unless data storage rlk:player_motion active{clip:"pparry_i"} unless data storage rlk:player_motion active{clip:"pdodge"} unless data storage rlk:player_motion active{clip:"pdodge_i"} ${DODGE_ACTIVE} run return run function ${M}/beat/wglow_on`,
    ...startRig('pparry'),
    `execute if data storage rlk:player_motion active{clip:"pparry"} run function ${M}/beat/face`,
    `execute if data storage rlk:player_motion active{clip:"pparry_i"} run function ${M}/beat/face`,
    ...LITE.map(c => `${liteIf(c)} run function ${M}/lite/start_p`),
    `function ${M}/beat/wglow_on`].join('\n'));
  fn('beat/dodge', ['# @s = player, on the trigger tick of a perfect dodge (player/def/beat/start_d; round W: at once, no wind-up): the back',
    '# handspring - launch, 360 degrees backward in 6 ticks, landed facing the attacker on tick 7, the ready stance on tick 10 (clip',
    '# pdodge) - and the red-pink body glow. Rig characters play their clip, mannequin characters the stand-in rig.',
    '# Not while a move-locked action plays, nor over a rig clip other than the dodge\'s own (dash / dash_l / dash_b): the flip is presentation',
    '# and never cuts the player\'s own action. The glow starts either way.',
    '# Round D: not while the death pose is held (char/motion/death).', DEATH_GUARD,
    `execute if score @s pmMoveLock matches 1 run return run function ${M}/beat/tint_on`,
    `execute if score @s pmActive matches 1 ${DODGE_ACTIVE} run return run function ${M}/beat/tint_on`,
    ...startRig('pdodge'),
    `execute if data storage rlk:player_motion active{clip:"pdodge"} run function ${M}/beat/face`,
    `execute if data storage rlk:player_motion active{clip:"pdodge_i"} run function ${M}/beat/face`,
    ...LITE.map(c => `${liteIf(c)} run function ${M}/lite/start_d`),
    `function ${M}/beat/tint_on`].join('\n'));
  // char/motion/dash: the dodge's avatar motion (player/dash_go). #dgMv cb 1 = the twist, 3 = the lunge-step.
  const faceArgs = ['execute store result storage rlk:player_motion face.dx double 0.01 run scoreboard players get @s dashUX',
    'execute store result storage rlk:player_motion face.dz double 0.01 run scoreboard players get @s dashUZ'];
  const stepClip = (clip, sign) => [
    ...rig.map(([char, info]) => `execute if score #charN tmp matches ${info.id} run function ${M}/start {char:"${char}",clip:"${clip}"}`),
    ...LITE.map(c => `${liteIf(c)} if entity @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run function rlk:player/dodge/crouch`),
    `execute unless data storage rlk:player_motion active{clip:"${clip}"} run return 0`,
    ...faceArgs.map(l => sign < 0 ? l.replace('double 0.01', 'double -0.01') : l), `function ${M}/dash_face with storage rlk:player_motion face`];
  fn('dash', ['# @s = player, from player/dash_go: the avatar\'s dodge motion (round W: the reference game\'s dodge set; build_player_beat.mjs).',
    '# #dgMv cb 1 = the plain dodge with no direction held: a twist on the spot (clip dash, 6 ticks), 3 = with a direction held: a',
    '# low lunge-step (clip dash_l, 10 ticks). Mannequin characters: the mannequin\'s own crouch pose while the body moves',
    '# (player/dodge/crouch -> stand). The clip\'s yaw is locked and its basis turned to the dodge direction (player/dash_dir:',
    '# dashUX / dashUZ, unit x 100). Round Y: the double dodge (#dgMv 2, char/motion/dash2) is removed.',
    '# Round D: nothing while the death pose is held (char/motion/death).', DEATH_GUARD,
    `execute if score #dgMv cb matches 3 run return run function ${M}/dash_l`,
    ...stepClip('dash', 1)].join('\n'));
  fn('dash_l', ['# @s = player (char/motion/dash): the lunge-step clip toward the dodge direction.', DEATH_GUARD, ...stepClip('dash_l', 1)].join('\n'));
  fn('dash_b', ['# @s = player (player/dodge/away: the dodge avoided an attack; not over the perfect dodge\'s handspring):',
    '# the upright back-step (clip dash_b, 8 ticks) facing the attacker - the basis is turned against the move (dashUX / dashUZ x -1).',
    DEATH_GUARD, ...stepClip('dash_b', -1)].join('\n'));
  // The weapon glows yellow-white: the rig weapon's model -> its _glow variant (shell + full brightness); a mannequin's sword ->
  // the vanilla model + glow card; a catalyst character: a light in the hand of the stand-in rig and the floating catalyst lit.
  // Every write to a display carries a changed shadow_strength: a bare NBT write would replay its last interpolation
  // (Display.readAdditionalSaveData always re-sends start_interpolation; with a changed render property the client blends from
  // what it shows).
  const wsel = '@e[tag=rlk_pm_weapon,limit=1]', lsel = LP('weapon');
  fn('beat/wglow_on', ['# @s = player. The weapon model itself glows yellow-white (until beat/wglow_off).',
    '# Round D: not while the death pose is held (a beat\'s clock may still call this).', DEATH_GUARD,
    'scoreboard players set @s pbGlow 1',
    ...Object.entries(modelIds).filter(([name]) => GLOW_MODELS.includes(name)).map(([name, id]) => `execute if score @s pmWModel matches ${id} if score @s pmRigChar = #charN tmp run data merge entity ${wsel} {${GLOW},item:{components:{"minecraft:item_model":"rlk:player_motion/weapons/${name}_glow"}}}`),
    ...HELD_SWORDS.map(s => `execute if data entity ${lsel} {item:{components:{"minecraft:item_model":"minecraft:${s}"}}} run data merge entity ${lsel} {${GLOW},item:{components:{"minecraft:item_model":"rlk:player_motion/wg/${s}"}}}`),
    ...LITE.filter(c => c.hold === 'catalyst').flatMap(c => [
      `${liteIf(c)} if entity ${lsel} run data merge entity ${lsel} {${GLOW},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:player_motion/wg/orb"}}}`,
      `${liteIf(c)} as @e[tag=${c.cat}] run data merge entity @s {Glowing:1b,glow_color_override:16774020}`])].join('\n'));
  fn('beat/wglow_off', ['# @s = player. The weapon goes back to its own model and light.',
    'execute unless score @s pbGlow matches 1 run return 0', 'scoreboard players set @s pbGlow 0',
    ...Object.entries(modelIds).filter(([name]) => GLOW_MODELS.includes(name)).flatMap(([name, id]) => [
      `execute if score @s pmWModel matches ${id} if score @s pmRigChar = #charN tmp run data merge entity ${wsel} {shadow_strength:1f,item:{components:{"minecraft:item_model":"rlk:player_motion/weapons/${name}"}}}`,
      ...(glowing.has(name) ? [] : [`execute if score @s pmWModel matches ${id} if score @s pmRigChar = #charN tmp run data remove entity ${wsel} brightness`])]),
    ...HELD_SWORDS.flatMap(s => [`execute if data entity ${lsel} {item:{components:{"minecraft:item_model":"rlk:player_motion/wg/${s}"}}} run data merge entity ${lsel} {shadow_strength:1f,item:{components:{"minecraft:item_model":"minecraft:${s}"}}}`]),
    `execute if entity ${lsel} run data remove entity ${lsel} brightness`,
    ...LITE.filter(c => c.hold === 'catalyst').flatMap(c => [
      `${liteIf(c)} if entity ${lsel} run data remove entity ${lsel} item`,
      `${liteIf(c)} as @e[tag=${c.cat}] run data merge entity @s {Glowing:0b}`])].join('\n'));
  const TINT = 'Glowing:1b,glow_color_override:16747660,brightness:{sky:15,block:15},shadow_strength:0.99f,item:{components:{"minecraft:custom_model_data":{colors:[16755376]}}}';
  const UNTINT = 'Glowing:0b,shadow_strength:1f,item:{components:{"minecraft:custom_model_data":{colors:[16777215]}}}';
  fn('beat/tint_on', ['# @s = player. The perfect dodge\'s red-pink glow on the whole body: every body part of the showing rig (the rig character\'s,',
    '# or the stand-in rig) is tinted red-pink (the part models\' tint), drawn at full brightness and outlined in pink.',
    '# Round D: not while the death pose is held.', DEATH_GUARD,
    'scoreboard players set @s pbTint 1',
    `execute as @e[tag=rlk_pm,tag=!rlk_pm_weapon] run data merge entity @s {${TINT}}`,
    `execute as @e[tag=rlk_pl,tag=!rlk_pl_weapon] run data merge entity @s {${TINT}}`].join('\n'));
  fn('beat/tint_off', ['# @s = player. The red-pink glow goes (the landing, or the beat ended early).',
    'execute unless score @s pbTint matches 1 run return 0', 'scoreboard players set @s pbTint 0',
    `execute as @e[tag=rlk_pm,tag=!rlk_pm_weapon] run function ${M}/beat/untint`,
    `execute as @e[tag=rlk_pl,tag=!rlk_pl_weapon] run function ${M}/beat/untint`].join('\n'));
  fn('beat/untint', [`data merge entity @s {${UNTINT}}`, 'data remove entity @s brightness'].join('\n'));
  fn('beat/off', ['# @s = player (player/def/beat/end): the weapon glow and the body glow go, and the stand-in rig of a mannequin character',
    '# (its clips end before the beat does; a beat that is cut - death, the selection space, a cutscene, the next beat - removes it).',
    `function ${M}/beat/wglow_off`, `function ${M}/beat/tint_off`,
    `execute if score @s plActive matches 1 run function ${M}/lite/stop`].join('\n'));
  // ---- round D (lane DM): the death motion (char/motion/death/**, lite/k/**) ---------------------------------------------
  const death = src[DEATH_CLIP], DL = death.length, marks = death.marks || {};
  if (![marks.knee, marks.head].every(Number.isInteger) || !(marks.knee > 0 && marks.knee < marks.head && marks.head <= DL))
    throw new Error('beat death: clips.json death.marks needs integer ticks 0 < knee < head <= length');
  // the published constants (load.mcfunction is hand-kept: single lines) must be the clip's
  const loadFile = path.join(dpRoot, 'data/rlk/function/load.mcfunction');
  if (fs.existsSync(loadFile)) {
    const have = fs.readFileSync(loadFile, 'utf8').split('\n');
    for (const line of [`scoreboard players set #dmKnee tmp ${marks.knee}`, `scoreboard players set #dmHead tmp ${marks.head}`, `scoreboard players set #dmLen tmp ${DL}`])
      if (!have.includes(line)) bad(`beat death: load.mcfunction needs the line "${line}" (the death clip's marks / length in clips.json)`);
  }
  const dFrames = dense(death);
  dFrames.forEach((f, t) => { const lo = legLow(f.pose); if (lo < CONTACT_Y - 0.005) bad(`beat death t${t}: a leg box is ${(-lo).toFixed(3)} b below the floor`); });
  const wcheck = (label, f, geo) => { const lo = bladeLow(f, geo); report.push(`${label} weapon low ${lo.toFixed(3)}`); if (lo < -0.005) bad(`beat ${label}: the weapon is ${(-lo).toFixed(3)} b below the floor`); };
  // kinds (dmKind): the rig characters' clip variants, then the stand-in rig
  const kinds = [];
  for (const [char, info] of rig) variantsOf(info).forEach((v, i, all) => kinds.push({id: kinds.length + 1, char, info, weapon: v.weapon, clip: DEATH_CLIP + v.suffix,
    cond: `if score #charN tmp matches ${info.id}` + (all.length === 1 ? '' : i ? ` if ${v.cond}` : ` unless ${all[1].cond}`)}));
  const LITE_KIND = 9, RIG_KINDS = `1..${kinds.length}`, D = `${M}/death`;
  if (kinds.length >= LITE_KIND) throw new Error('beat death: more rig clip variants than kind ids');
  const dispatch = to => dFrames.map((_, t) => `execute if score @s dmT matches ${t ? t : '..0'} run return run function ${to(t)}`).join('\n');
  for (const k of kinds) {
    const geo = rigGeo(weaponEls[k.weapon], k.info.weaponScale);
    dFrames.forEach((f, t) => {
      const pose = solve(f, [0, 1, 0], [0, 0, 0], 1, geo);
      const vals = transform({...pose, weapon_attach: 'hand', weapon_scale: pose.weapon_scale.map(x => x * k.info.weaponScale)});
      check(`${k.char}/${k.clip} t${t}`, vals, weaponSpan[k.weapon]);
      wcheck(`${k.char}/${k.clip} t${t}`, f, geo);
      dbg(`beat_dbg/${k.char}/${k.clip}/${t}`, dbgPose(vals));
    });
    fn(`${k.char}_fx/${k.clip}`, `# Death clip ${k.clip} (build_player_beat.mjs, round D): no particles, no cards.`);
    fn(`events/${k.char}/${k.clip}`, `# Death clip ${k.clip} (build_player_beat.mjs, round D): no hit, step or lock events - char/motion/death/* plays and holds it.`);
    fn(`death/f/${k.id}`, [`# Generated (build_player_beat.mjs, round D): ${k.char}'s death clip ${k.clip} by dmT (@s = player).`, dispatch(t => `${M}/clips/${k.char}/${k.clip}/pose/${t} {step:1}`)].join('\n'));
  }
  const liteDeath = dFrames.map(f => transform({...solve(f, SWORD_AXIS, SWORD_GRIP, SWORD_SCALE, SWORD_GEO), weapon_attach: 'hand'}));
  const liteLine = (vals, n, dur) => `data merge entity ${LP(n)} {interpolation_duration:${dur},start_interpolation:0,transformation:${nbt(vals[n])}}`;
  liteDeath.forEach((vals, t) => {
    check(`lite/${DEATH_CLIP} t${t}`, vals, null);
    wcheck(`lite/${DEATH_CLIP} t${t}`, dFrames[t], SWORD_GEO);
    fn(`lite/k/${t}`, parts.map(n => liteLine(vals, n, 1)).join('\n'));
    for (const c of LITE) dbg(`beat_dbg/${c.key}/${DEATH_CLIP}/${t}`, dbgPose(vals));
  });
  fn('lite/k/in', ['# The stand-in rig was playing a beat clip: a two-tick blend from the shown pose into the death motion\'s frame 0.', ...parts.map(n => liteLine(liteDeath[0], n, 2))].join('\n'));
  fn(`death/f/${LITE_KIND}`, ['# Generated (build_player_beat.mjs, round D): the stand-in rig\'s death frames by dmT (@s = player).', dispatch(t => `${M}/lite/k/${t}`)].join('\n'));
  const AV = '@e[type=minecraft:mannequin,tag=rlk_av,limit=1]', RIDERS = `@e[type=minecraft:item_display,tag=${RIDER}]`;
  const one = tag => `@e[type=minecraft:item_display,tag=${tag},limit=1]`;
  const dFace = `execute rotated as ${AV} rotated ~ 0 as ${RIDERS} run rotate @s ~ 0`;
  fn('death/on', ['# Generated (build_player_beat.mjs; round D, lane DM). @s = player, from player/death/pose_on: the death motion starts on',
    '# whatever the avatar is and its end pose is held until death/off. The clip runtime is switched off while the player is dead',
    '# (char/motion/tick, player/tick: `dead` -> stop; the beat\'s end removes the stand-in rig), so the pose has a state of its own:',
    '#   dmOn 1 (the player; #on dmOn = somebody holds a pose), dmT the frame shown (-1 until the end of the first tick), dmKind',
    `#   which rig plays (${kinds.map(k => `${k.id} ${k.char}/${k.clip}`).join(', ')}, ${LITE_KIND} the stand-in rig), dmChar its #charN`,
    '# and a driver of its own, death/run, re-scheduled every tick (it runs at the end of the server tick, after every tick function:',
    '# a tp or a turn of the avatar in this tick is followed in this tick). pmActive / plActive stay 0, so the `dead` guards find',
    '# nothing to stop; char/motion/tick, char/motion/start, beat/parry, beat/dodge and dash* return while dmOn is 1.',
    `# Timeline (ticks after this call on the tick path): knees on the floor ${marks.knee} (#dmKnee tmp), head dropped ${marks.head} (#dmHead tmp),`,
    `# end pose from ${DL} (#dmLen tmp). A second call while the pose is on only keeps the driver alive.`,
    `execute if score @s dmOn matches 1 run return run function ${D}/keep`,
    'scoreboard players set @s dmOn 1', 'scoreboard players set #on dmOn 1', 'scoreboard players set @s dmT -1', 'scoreboard players set @s dmChar -1', 'scoreboard players set @s dmKind 0',
    `schedule function ${D}/run 1t`,
    '# no weapon glow, no body tint (a beat may be running)',
    `function ${M}/beat/wglow_off`, `function ${M}/beat/tint_off`,
    '# no avatar (developer mode: the body is the player): nothing to pose - the clip state ends as on any lifecycle change; the',
    '# driver builds the pose when an avatar appears',
    `execute unless entity ${AV} run return run function ${M}/cleanup`,
    `function ${D}/kind`,
    '# The heading the body shows now is kept: the avatar is turned to its rig (a clip may face the camera or a locked basis), and',
    '# from here the rig faces as the avatar does.',
    `execute as ${AV} rotated as ${one('rlk_pm_body')} run rotate @s ~ 0`,
    `execute as ${AV} rotated as ${one('rlk_pl_body')} run rotate @s ~ 0`,
    '# Rig characters: the clip\'s own start - the running clip is released (its skill state ends as on any cancel), a two-tick blend',
    '# from the shown pose into frame 0, the weapon in the hand - then the clip is taken out of the clip runtime (death/take).',
    ...kinds.map(k => `execute if score @s dmKind matches ${k.id} run function ${M}/clips/${k.char}/${k.clip}/start`),
    `execute if score @s dmKind matches ${RIG_KINDS} run function ${D}/take`,
    '# Mannequin characters: the stand-in rig, the mannequin hidden.',
    `execute if score @s dmKind matches ${LITE_KIND} run function ${D}/lite_on`,
    dFace, `function ${M}/ride/on`,
    `execute if score @s dmKind matches 1.. run function ${M}/hide_avatar`].join('\n'));
  fn('death/keep', ['# @s = player (death/on while a pose is on): the driver lives.', 'scoreboard players set #on dmOn 1', `schedule function ${D}/run 1t`].join('\n'));
  fn('death/kind', ['# @s = player: which rig plays the death motion for the character (and its weapon) of this moment.',
    'scoreboard players set @s dmKind 0',
    ...kinds.map(k => `execute ${k.cond} run scoreboard players set @s dmKind ${k.id}`),
    ...LITE.map(c => `${liteIf(c)} run scoreboard players set @s dmKind ${LITE_KIND}`),
    'scoreboard players operation @s dmChar = #charN tmp'].join('\n'));
  fn('death/take', ['# @s = player, right after the death clip\'s start: the clip belongs to death/run, not to the clip runtime (which stops',
    '# every clip of a dead player) - no active clip, no "rig shown" flag for char/motion/cleanup to act on.',
    'scoreboard players set @s pmActive 0', 'scoreboard players set @s pmVisible 0', 'scoreboard players set #pmSnapW tmp 0',
    'data remove storage rlk:player_motion active'].join('\n'));
  fn('death/lite_on', ['# @s = player (a mannequin character). A stand-in rig that is playing a beat clip is kept (it is this character\'s: plActive)',
    '# and blended into frame 0; else a new one stands at frame 0.',
    'execute unless score @s plActive matches 1 run kill @e[tag=rlk_pl]',
    'scoreboard players set @s plActive 0', 'kill @e[tag=rlk_pl_basis]',
    `execute if entity ${one('rlk_pl')} run return run function ${M}/lite/k/in`,
    `function ${D}/lite_new`, `function ${M}/lite/k/0`].join('\n'));
  fn('death/lite_new', ['# @s = player: a new stand-in rig at the avatar. The mannequin gets its weapon back first (the stand-in copies it; a hidden',
    '# mannequin holds nothing), as lite/stop does.',
    `item replace entity ${AV} weapon.mainhand from entity @s hotbar.0`, 'function rlk:view/av_unwrap',
    `execute if score #charN tmp matches 7..8 run item replace entity ${AV} weapon.mainhand with minecraft:air`,
    ...LITE.map(c => `${liteIf(c)} at ${AV} run function ${M}/lite/spawn_${c.key}`)].join('\n'));
  fn('death/build', ['# @s = player (death/tick): the rig of the pose is missing (a lifecycle cleanup - char/motion/stop, a reload, a new avatar)',
    '# or belongs to another character: built again at the current frame.',
    'kill @e[tag=rlk_pm]', 'kill @e[tag=rlk_pm_basis]', 'kill @e[tag=rlk_pl]', 'kill @e[tag=rlk_pl_basis]',
    `function ${D}/kind`,
    ...kinds.map(k => `execute if score @s dmKind matches ${k.id} at ${AV} rotated as ${AV} rotated ~ 0 run function ${M}/clips/${k.char}/${k.clip}/spawn`),
    `execute if score @s dmKind matches ${LITE_KIND} run function ${D}/lite_new`,
    `function ${D}/frame`].join('\n'));
  fn('death/frame', ['# @s = player: the frame dmT on the rig that plays.',
    ...kinds.map(k => `execute if score @s dmKind matches ${k.id} run return run function ${D}/f/${k.id}`),
    `execute if score @s dmKind matches ${LITE_KIND} run function ${D}/f/${LITE_KIND}`].join('\n'));
  fn('death/step', ['# @s = player (death/tick, until the end pose): the next frame. The first run comes at the end of the tick of death/on,',
    '# which has posed frame 0 (dmT -1 -> 0: nothing to do).',
    'scoreboard players add @s dmT 1',
    'execute if score @s dmT matches ..0 run return 0',
    `execute if score @s dmT matches ${marks.knee} at ${AV} run function ${D}/thud`,
    `function ${D}/frame`].join('\n'));
  fn('death/thud', ['# at the avatar: the knees land - a soft, low thump (vanilla sounds).',
    'playsound minecraft:block.wool.fall player @a[tag=player] ~ ~ ~ 0.7 0.6',
    'playsound minecraft:entity.player.small_fall player @a[tag=player] ~ ~ ~ 0.18 0.6'].join('\n'));
  fn('death/gone', ['# @s = player (death/tick): no avatar (developer mode, the view torn down). A stand-in rig left behind goes (it is not',
    '# tagged rlk_view); the pose comes back with the avatar, at the frame of that tick: the clip\'s clock runs on (the published',
    '# ticks stay those of the call).',
    `execute if score @s dmT matches ..${DL - 1} run scoreboard players add @s dmT 1`,
    `execute if entity ${one(RIDER)} run kill ${RIDERS}`].join('\n'));
  fn('death/tick', ['# @s = player, once per game tick while the pose is on (death/run: the end of the server tick).',
    `execute unless entity ${AV} run return run function ${D}/gone`,
    'scoreboard players set #dmB tmp 0',
    'execute unless score @s dmChar = #charN tmp run scoreboard players set #dmB tmp 1',
    `execute if score @s dmKind matches ${RIG_KINDS} unless entity ${one('rlk_pm')} run scoreboard players set #dmB tmp 1`,
    `execute if score @s dmKind matches ${LITE_KIND} unless entity ${one('rlk_pl')} run scoreboard players set #dmB tmp 1`,
    `execute if score #dmB tmp matches 1 run function ${D}/build`,
    `execute if score @s dmT matches ..${DL - 1} run function ${D}/step`,
    '# held: the mannequin stays hidden, the rig faces as the avatar does and rides it (ride/late: off it while the avatar is shrunk',
    '# or crouched, on it again after)',
    `execute if score @s dmKind matches 1.. run function ${M}/hide_avatar`,
    dFace, `function ${M}/ride/late`].join('\n'));
  fn('death/run', ['# No executor: scheduled by death/on and by itself, once a tick while a pose is on (#on dmOn). The player may be offline',
    '# (a relog in the middle): the pose is held again from the tick the player is back.',
    `execute as @a[tag=player,limit=1] if score @s dmOn matches 1 run function ${D}/tick`,
    'execute as @a[tag=player,limit=1] unless score @s dmOn matches 1 run scoreboard players set #on dmOn 0',
    `execute if score #on dmOn matches 1 run schedule function ${D}/run 1t`].join('\n'));
  fn('death/off', ['# Generated (build_player_beat.mjs; round D, lane DM). @s = player, from player/death/pose_off: the pose ends and the avatar',
    '# is as after any lifecycle reset (char/motion/stop: rig gone, clip and gait state cleared, weapon sheathed, the mannequin',
    '# shown with its weapon; lite/stop: the stand-in rig gone) - the gait rig of a rig character stands again from the next',
    '# char/motion/tick. Nothing when no pose is on.',
    'execute unless score @s dmOn matches 1 run return 0',
    'scoreboard players set @s dmOn 0', 'scoreboard players set #on dmOn 0', 'scoreboard players set @s dmT 0', 'scoreboard players set @s dmKind 0', 'scoreboard players set @s dmChar 0',
    `schedule clear ${D}/run`,
    `function ${M}/stop`, `function ${M}/lite/stop`].join('\n'));
  return report;
}
