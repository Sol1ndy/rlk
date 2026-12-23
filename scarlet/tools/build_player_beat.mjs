// The avatar's side of the perfect parry / perfect dodge beat, and its death motion (round V lane VP, round D lane DM; one rig since
// 12-22d). Invoked by build_player_rig.mjs. From tools/player_motion/beat/clips.json (sparse keys of one body track, a blade
// direction per key) it makes
//   beatClips()   dense clips of the avatar rig with the sword: pparry and pdodge (played by the runtime like any other clip:
//                 build_player_runtime.mjs) and death (played by char/motion/death/run)
//   buildBeat()   char/motion/beat/**: what player/def/beat/* calls - parry, dodge, wglow_on / _off (the sword glows yellow-white),
//                 tint_on / _off (the red-pink body glow of the perfect dodge), off
//                 char/motion/death/**: on / off (called by player/death/pose_on | pose_off) and a driver of its own, death/run,
//                 scheduled every tick while the pose is on: the runtime (char/motion/tick) is off while the player is dead, and the
//                 pose must also survive a rebuilt avatar and a /reload. dmOn 1 = the death has the rig: every entry of the runtime
//                 returns while it is on. Who dies lying on the floor (a knockdown) stays lying until the black screen: `lie`, the
//                 first pose of the clip kd_lie.
//   RP            the light of the glowing sword: the enchantment glint's texture, repainted warm (glint()). The glow variants of the
//                 other weapon models (<weapon>_glow: its own elements + an emissive shell of the same elements on yellow-white "hot"
//                 copies of its sprites) and the wg/* cards stay in the resource pack for other packs.
//   clip options: `ground` / `contact` (tick ranges: the lower foot / the lowest corner of the leg boxes stands on the floor and the
//   ankles stay where they are, so a kneel never floats or slides), a key's `blade` as a direction, "arm", or {rest: [x, z], lift,
//   max} (the sword's tip is let down to the floor along that heading, at most `max` degrees), `roll` (degrees about the blade),
//   `marks` (named ticks, constants of load.mcfunction: #dmKnee / #dmHead / #dmLen tmp - checked here against the clip).
// Checks (throw): no body part below the floor on any tick, the weapon solve is finite; death: no leg box corner and no end of the
// sword below the floor, the constants in load.mcfunction equal the clip's marks.
// --beat-allow: report floor failures instead of stopping (authoring only).
// --beat-debug-dp <dir>: beat_dbg/spawn, beat_dbg/<clip>/<t> for the drawing tool tools/dev/sim/cb/beat_sheet.py.
import fs from 'node:fs';
import path from 'node:path';
import {png, paint, WEAPON_SPRITES} from './weapon_paint.mjs';
import {naviaWeaponSprites} from './navia_weapon_paint.mjs';
import {playerSwordSprites} from './player_sword.mjs';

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
export const HELD_SWORDS = ['iron_sword', 'diamond_sword', 'netherite_sword'];

// {pparry, pdodge, death: {length, marks, keys: the dense body frames, frames: [{tick, pose}] with the sword solved into the hand}}
export function beatClips(here, swordElements) {
  const src = loadBeat(here), geo = rigGeo(swordElements, 1);
  return Object.fromEntries(['pparry', 'pdodge', 'death'].map(name => {
    const keys = dense(src[name]);
    return [name, {length: src[name].length, marks: src[name].marks || {}, geo, keys,
      frames: keys.map((f, tick) => ({tick, pose: solve(f, [0, 1, 0], [0, 0, 0], 1, name === 'death' ? geo : undefined)}))}];
  }));
}

// ---- glow geometry ---------------------------------------------------------------------------------------------------------
// The emissive shell of a rig weapon: every element once more, 0.3 px larger on each side, with the same faces and UVs on the
// "hot" copy of each sprite (the weapon's own painting pushed to yellow-white, a little transparent), light emission 15, no
// shading: the model itself turns yellow-white and follows every cut-out of its sprites (a flat-colour shell would turn the
// scythe's crescent quad into a rectangle).
export const GLOW_MODELS = ['spear', 'scythe', 'cryo_sword', 'navia_halberd'];     // other packs' (the avatar's sword: glint())
export function glowShell(elements, inflate = 0.3) {
  return elements.map(el => ({
    from: el.from.map(x => Math.max(-16, x - inflate)), to: el.to.map(x => Math.min(32, x + inflate)),
    ...(el.rotation ? {rotation: el.rotation} : {}), shade: false, light_emission: 15,
    faces: Object.fromEntries(Object.entries(el.faces).map(([k, f]) => [k, {...f, texture: f.texture + '_hot'}]))}));
}
export const hotTextures = textures => Object.fromEntries(Object.entries(textures).filter(([k]) => k !== 'particle').map(([k, v]) => [k + '_hot', v + '_hot']));
const SPR = n => 'rlk:player_motion/weapons/' + n;
const HOT = [255, 246, 196], GLINT = [255, 226, 140];
function sprites(rpRoot, hot) {
  const dir = path.join(rpRoot, 'assets/rlk/textures/player_motion/weapons');
  fs.mkdirSync(dir, {recursive: true});
  const px = (w, h, f) => { const a = Buffer.alloc(w * h * 4); for (let y = 0; y < h; y++) for (let x = 0; x < w; x++) a.set(f(x, y).map(v => Math.max(0, Math.min(255, Math.round(v)))), (y * w + x) * 4); return png(w, h, a); };
  // <sprite>_hot: the sprite at half resolution (the UVs are relative), 90 % toward yellow-white (ref_pd.md: #FDF7D4 /
  // #F5C058), alpha 235 where the sprite is opaque (round W, review T3-07: at 72 % / 205 the dark red scythe read orange-brown)
  const all = {...WEAPON_SPRITES, ...naviaWeaponSprites(), ...playerSwordSprites()}, names = [];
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
// The avatar's sword glows with the enchantment glint (an item display with enchantment_glint_override). The client darkens a model's
// faces by their direction, light emission or not, so a shell painted yellow-white looked olive in most poses. The glint is added on
// top of the faces and is bright whichever way they look. Its texture is the client's one for every enchanted item (this pack has none).
function glint(rpRoot) {
  const dir = path.join(rpRoot, 'assets/minecraft/textures/misc'), n = 64, a = Buffer.alloc(n * n * 4);
  for (let y = 0; y < n; y++) for (let x = 0; x < n; x++) { const s = .85 + .15 * Math.sin(2 * Math.PI * (x + y) / n); a.set([...GLINT.map(v => Math.round(v * s)), 255], (y * n + x) * 4); }
  fs.mkdirSync(dir, {recursive: true});
  fs.writeFileSync(path.join(dir, 'enchanted_glint_item.png'), png(n, n, a));
  fs.writeFileSync(path.join(dir, 'enchanted_glint_item.png.mcmeta'), '{"texture": {"blur": true}}\n');
}
// Atlas entries, appended once after the weapon sprites (weapon_paint.mjs) and before the rig's block aliases are re-appended.
// hot = the sprite names the glow models use (build_player_rig.mjs collects them from the models' faces).
export function beatAtlas(rpRoot, hot) {
  glint(rpRoot);
  const names = sprites(rpRoot, hot), p = path.join(rpRoot, 'assets/minecraft/atlases/items.json');
  const atlas = JSON.parse(fs.readFileSync(p, 'utf8')), known = new Set(atlas.sources.map(s => s.sprite || s.resource));
  for (const n of names) if (!known.has(SPR(n))) atlas.sources.push({type: 'minecraft:single', resource: SPR(n)});
  fs.writeFileSync(p, JSON.stringify(atlas, null, 2) + '\n');
}

// ---- everything else -------------------------------------------------------------------------------------------------------
export function buildBeat({fn, json, assets, dpRoot, parts, uid, poseLine, nbtFeet, transform, weaponSpan, arg, beat, lie}) {
  const M = 'rlk:char/motion', D = `${M}/death`, AV = '@e[type=minecraft:mannequin,tag=rlk_av,limit=1]', RIG = '@e[type=minecraft:item_display,tag=rlk_pm]';
  const SKIN = '@e[type=minecraft:item_display,tag=rlk_pm,tag=!rlk_pm_weapon]', sword = uid('weapon');
  const GEN = '# Generated by tools/build_player_beat.mjs';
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

  // ---- the frames: checked, and the debug functions ----
  const vals = Object.fromEntries(Object.entries(beat).map(([name, c]) => [name, c.frames.map(f => transform({...f.pose, weapon_attach: 'hand'}))]));
  for (const [name, list] of Object.entries(vals)) list.forEach((v, t) => { check(`${name} t${t}`, v, weaponSpan.sword); dbg(`beat_dbg/${name}/${t}`, dbgPose(v)); });
  dbg('beat_dbg/spawn', parts.map(n => dbgSummon(n, `rlk:player_motion/${n === 'weapon' ? 'weapons/sword' : 'lumine/' + n}`, vals.pparry[0][n])));

  // ---- char/motion/beat: the entry points ----
  const LOOK = `execute if entity @e[tag=rlk_bt_atk,limit=1] as ${AV} at @s facing entity @e[tag=rlk_bt_atk,limit=1] feet run rotate @s ~ 0`;
  // The aim lets go of the body: vAimT for the next ticks, #lk view for this one (view/move has already asked view/aim to turn it back).
  const AIM_OFF = ['scoreboard players set @s vAimT 0', 'scoreboard players set #lk view 0'];
  const NOT_DEAD = 'execute if score @s dmOn matches 1 run return 0';
  fn('beat/parry', [`${GEN}. @s = player, on the contact tick of a perfect parry (player/def/beat/start_p): the deflect -> lunge freeze -> ready`,
    '# guard motion (clip pparry) toward the attacker (rlk_bt_atk) and the sword\'s yellow-white glow. An attack that has already started since',
    '# the key keeps the rig (clips 1..4); the sword glows either way.',
    NOT_DEAD, `execute if score @s pmClip matches 1..4 run return run function ${M}/beat/wglow_on`,
    ...AIM_OFF, LOOK, `function ${M}/go/pparry`, `function ${M}/beat/wglow_on`].join('\n'));
  fn('beat/dodge', [`${GEN}. @s = player, on the trigger tick of a perfect dodge (player/def/beat/start_d): the back handspring - launch, 360`,
    '# degrees backward in 6 ticks, landed facing the attacker on tick 7 (clip pdodge) - and the red-pink body glow. Only over the dodge\'s own',
    '# clips (8..10) or none: it is presentation and never cuts another action. The glow starts either way.',
    NOT_DEAD, 'scoreboard players set #pmK tmp 0', 'execute if score @s pmMoveLock matches 1 run scoreboard players set #pmK tmp 1',
    'execute if score @s pmClip matches 1.. unless score @s pmClip matches 8..10 run scoreboard players set #pmK tmp 1',
    `execute if score #pmK tmp matches 1 run return run function ${M}/beat/tint_on`,
    ...AIM_OFF, LOOK, `function ${M}/go/pdodge`, `function ${M}/beat/tint_on`].join('\n'));
  // Every write to a display that is not a pose carries a changed shadow_strength: a bare NBT write would replay its last interpolation
  // (Display.readAdditionalSaveData always re-sends start_interpolation; with a changed render property the client blends from what it shows).
  fn('beat/wglow_on', [`${GEN}. @s = player. The sword itself glows yellow-white (until beat/wglow_off).`, NOT_DEAD, 'scoreboard players set @s pbGlow 1',
    `data merge entity ${sword} {${GLOW},item:{components:{"minecraft:enchantment_glint_override":true}}}`].join('\n'));
  fn('beat/wglow_off', [`${GEN}. @s = player. The sword goes back to its own light.`,
    'execute unless score @s pbGlow matches 1 run return 0', 'scoreboard players set @s pbGlow 0',
    `data merge entity ${sword} {shadow_strength:1f,item:{components:{"minecraft:enchantment_glint_override":false}}}`,
    '# (it still glows red: char/motion/tint/red)', `execute unless score @s pmRed matches 2 run data remove entity ${sword} brightness`].join('\n'));
  const TINT = 'Glowing:1b,glow_color_override:16747660,brightness:{sky:15,block:15},shadow_strength:0.99f,item:{components:{"minecraft:custom_model_data":{colors:[16755376]}}}';
  const UNTINT = 'Glowing:0b,shadow_strength:1f,item:{components:{"minecraft:custom_model_data":{colors:[16777215]}}}';
  fn('beat/tint_on', [`${GEN}. @s = player. The perfect dodge\'s red-pink glow: every body part tinted, at full brightness and outlined in pink.`,
    NOT_DEAD, 'scoreboard players set @s pbTint 1', `execute as ${SKIN} run data merge entity @s {${TINT}}`].join('\n'));
  fn('beat/tint_off', [`${GEN}. @s = player. The red-pink glow goes (the landing, or the beat ended early).`,
    'execute unless score @s pbTint matches 1 run return 0', 'scoreboard players set @s pbTint 0', `execute as ${SKIN} run function ${M}/beat/untint`,
    '# (the red of a burst skill that is still on)', `execute if score @s pmRed matches 1.. run function ${M}/tint/show`].join('\n'));
  fn('beat/untint', [`data merge entity @s {${UNTINT}}`, 'data remove entity @s brightness'].join('\n'));
  fn('beat/off', [`${GEN}. @s = player (player/def/beat/end): the sword's glow and the body's glow go.`, `function ${M}/beat/wglow_off`, `function ${M}/beat/tint_off`].join('\n'));

  // ---- the death motion (char/motion/death/**) ----
  const death = beat.death, DL = death.length, marks = death.marks;
  if (![marks.knee, marks.head].every(Number.isInteger) || !(marks.knee > 0 && marks.knee < marks.head && marks.head <= DL))
    throw new Error('beat death: clips.json death.marks needs integer ticks 0 < knee < head <= length');
  // the published constants (load.mcfunction is hand-kept: single lines) must be the clip's
  const have = fs.readFileSync(path.join(dpRoot, 'data/rlk/function/load.mcfunction'), 'utf8').split('\n');
  for (const line of [`scoreboard players set #dmKnee tmp ${marks.knee}`, `scoreboard players set #dmHead tmp ${marks.head}`, `scoreboard players set #dmLen tmp ${DL}`])
    if (!have.includes(line)) bad(`beat death: load.mcfunction needs the line "${line}" (the death clip's marks / length in clips.json)`);
  death.keys.forEach((f, t) => {
    const lo = legLow(f.pose), w = bladeLow(f, death.geo);
    if (lo < CONTACT_Y - 0.005) bad(`beat death t${t}: a leg box is ${(-lo).toFixed(3)} b below the floor`);
    if (w < -0.005) bad(`beat death t${t}: the sword is ${(-w).toFixed(3)} b below the floor`);
  });
  // frame DL + 1: the pose of the knockdown's kd_lie, for a death on the floor (#dmLie tmp, set by player/death/start). No tick steps from it;
  // death/kneel puts the end pose there under the black screen
  const LIE = DL + 1, frames = [...vals.death, lie];
  frames.forEach((v, t) => fn(`death/f/${t}`, parts.map(n => poseLine(n, v[n])).join('\n')));
  fn('death/f', [`${GEN}: the frame dmT (@s = player).`, ...frames.map((_, t) => `execute if score @s dmT matches ${t || '..0'} run return run function ${D}/f/${t}`)].join('\n'));
  fn('death/f_in', [`${GEN}: a two-tick blend from the shown pose into frame 0.`, ...parts.map(n => poseLine(n, vals.death[0][n], 2))].join('\n'));
  fn('death/lie_in', [`${GEN}: a two-tick blend from the shown pose into the lying pose (frame ${LIE}).`, ...parts.map(n => poseLine(n, lie[n], 2))].join('\n'));
  fn('death/kneel', [`${GEN}. @s = player, from player/death/enter, under the black screen: who died lying on the floor kneels in the room like everybody else.`,
    'execute unless score @s dmOn matches 1 run return 0', `execute unless score @s dmT matches ${LIE} run return 0`, `scoreboard players set @s dmT ${DL}`,
    `execute if entity ${uid('body')} run function ${D}/f`].join('\n'));
  const dFace = `execute rotated as ${AV} rotated ~ 0 as ${RIG} run rotate @s ~ 0`;
  fn('death/on', [`${GEN}. @s = player, from player/death/pose_on: the avatar kneels and drops its head; the end pose is held until death/off.`,
    '#   dmOn 1 (the player; #on dmOn = somebody holds a pose), dmT the frame shown (-1 until the end of the first tick)',
    '# Its driver death/run is scheduled every tick: it runs at the end of the server tick, after every tick function, so a tp or a turn of the',
    `# avatar in this tick is followed in this tick. Ticks after this call: knees on the floor ${marks.knee} (#dmKnee tmp), head dropped ${marks.head}`,
    `# (#dmHead tmp), end pose from ${DL} (#dmLen tmp). A second call while the pose is on only keeps the driver alive.`,
    `# #dmLie tmp 1 (player/death/start): it was lying on the floor and stays there (frame ${LIE}) until death/kneel.`,
    `execute if score @s dmOn matches 1 run return run function ${D}/keep`,
    '# whatever the avatar does ends here: the clip, the trail, a glow (a beat or a burst skill may be running), a red flash',
    `function ${M}/release`, `function ${M}/arc/end`, `function ${M}/tint/off`, `function ${M}/beat/wglow_off`, `function ${M}/beat/tint_off`,
    `execute if score @s pmHurtT matches 1.. run scoreboard players set @s pmHurtT 1`, `execute if score @s pmHurtT matches 1 run function ${M}/hurt/tick`,
    'scoreboard players set @s dmOn 1', 'scoreboard players set #on dmOn 1', 'scoreboard players set @s dmT -1',
    `execute if score #dmLie tmp matches 1 run scoreboard players set @s dmT ${LIE}`, `schedule function ${D}/run 1t`,
    '# no avatar (developer mode: the body is the player): nothing to pose; the driver builds the pose when an avatar appears',
    `execute unless entity ${AV} run return 0`,
    `execute unless entity ${uid('body')} run return run function ${D}/build`,
    `execute if score @s dmT matches ${LIE} run function ${D}/lie_in`, `execute unless score @s dmT matches ${LIE} run function ${D}/f_in`,
    '# a sword on the back is in the hand at once', 'execute unless score @s pmWAt matches 0 run data merge entity ' + sword + ' {interpolation_duration:0}',
    'scoreboard players set @s pmSheath 0', 'scoreboard players set @s pmWAt 0',
    '# it was still turning to the way it went: the avatar takes the look of the visible body, so that nothing jumps',
    `execute if score @s pmYV matches 1 store result entity ${AV} Rotation[0] float 0.01 run scoreboard players get @s pmYaw`, `function ${M}/turn/off`, dFace].join('\n'));
  fn('death/keep', [`${GEN}. @s = player (death/on while a pose is on): the driver lives.`, 'scoreboard players set #on dmOn 1', `schedule function ${D}/run 1t`].join('\n'));
  fn('death/build', [`${GEN}. @s = player (death/on, death/tick): the rig is missing (a reload, a new avatar): built again at the current frame.`,
    `function ${M}/spawn`, 'scoreboard players set @s pmSheath 0', 'scoreboard players set @s pmWAt 0', `function ${D}/f`, `data merge entity ${sword} {interpolation_duration:0}`, dFace].join('\n'));
  fn('death/step', [`${GEN}. @s = player (death/tick, until the end pose): the next frame. The first run comes at the end of the tick of death/on, which`,
    '# has posed frame 0 (dmT -1 -> 0: nothing to do).', 'scoreboard players add @s dmT 1', 'execute if score @s dmT matches ..0 run return 0',
    `execute if score @s dmT matches ${marks.knee} at ${AV} run function ${D}/thud`, `function ${D}/f`].join('\n'));
  fn('death/thud', [`${GEN}. At the avatar: the knees land - a soft, low thump (vanilla sounds).`,
    'playsound minecraft:block.wool.fall player @a[tag=player] ~ ~ ~ 0.7 0.6',
    'playsound minecraft:entity.player.small_fall player @a[tag=player] ~ ~ ~ 0.18 0.6'].join('\n'));
  fn('death/tick', [`${GEN}. @s = player, once per game tick while the pose is on (death/run: the end of the server tick).`,
    '# no avatar (the view torn down): the clip\'s clock runs on, so the published ticks stay those of the call',
    `execute unless entity ${AV} if score @s dmT matches ..${DL - 1} run scoreboard players add @s dmT 1`,
    `execute unless entity ${AV} run return 0`,
    `execute unless entity ${uid('body')} run function ${D}/build`,
    `execute if score @s dmT matches ..${DL - 1} run function ${D}/step`,
    '# held: the rig faces as the avatar does and rides it (ride/late: off it while the avatar is shrunk, on it again after)',
    dFace, `function ${M}/ride/late`].join('\n'));
  fn('death/run', [`${GEN}. No executor: scheduled by death/on and by itself, once a tick while a pose is on (#on dmOn). The player may be offline (a`,
    '# relog in the middle): the pose is held again from the tick the player is back.',
    `execute as @a[tag=player,limit=1] if score @s dmOn matches 1 run function ${D}/tick`,
    'execute as @a[tag=player,limit=1] unless score @s dmOn matches 1 run scoreboard players set #on dmOn 0',
    `execute if score #on dmOn matches 1 run schedule function ${D}/run 1t`].join('\n'));
  fn('death/off', [`${GEN}. @s = player, from player/death/pose_off: the pose ends; char/motion/tick stands the rig up again (the sword on the back).`,
    '# Nothing when no pose is on.', 'execute unless score @s dmOn matches 1 run return 0',
    'scoreboard players set @s dmOn 0', 'scoreboard players set #on dmOn 0', 'scoreboard players set @s dmT 0',
    `schedule clear ${D}/run`, `function ${M}/stop`].join('\n'));
  return report;
}
