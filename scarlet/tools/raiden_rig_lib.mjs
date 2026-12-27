// What the three rigs of 라이덴 have in common (build_raiden_rig.mjs: the first phase, build_raiden_rig2.mjs: the armour, build_raiden_rig3.mjs: the five hands): how the way of a part becomes keys, what the screen shows with them, how functions get into the pack.
// The rules (1) to (6) are told at the head of build_raiden_rig.mjs. No clip and no part is named here.
import fs from 'node:fs';
import path from 'node:path';
import {interp, written, nbt, shown} from './mboss_rig_compile.mjs';
import {qAngle, rot, add, sub, len, dot} from './mboss_rig_math.mjs';

// a UUID as the four numbers of an int array
export const intsOf = u => { const h = u.replace(/-/g, ''); return [0, 8, 16, 24].map(i => parseInt(h.slice(i, i + 8), 16) | 0); };
// the outermost points of a model in the part's frame (blocks): enough to know how low and how far it reaches
const DIRS = (() => { const o = []; for (let i = 0; i < 160; i++) { const y = 1 - 2 * (i + .5) / 160, r = Math.sqrt(1 - y * y), a = i * 2.399963; o.push([Math.cos(a) * r, y, Math.sin(a) * r]); } return o; })();
export const hullOf = mesh => { const P = mesh.f.flatMap(f => f.P), S = new Map(); for (const d of DIRS) { let b = P[0], m = -1e9; for (const p of P) { const v = dot(p, d); if (v > m) { m = v; b = p; } } S.set(b.join(), b); } return [...S.values()]; };
// where the point p of a model stands when its display has the transformation v; k = the scale of the display at the model's own size
export const place = (v, k, p) => add(v.t, rot(v.q, p.map((x, i) => x * v.s[i] / k)));

// ---- keys ------------------------------------------------------------------------------------------------------------------------------------------------------------------
// The keys of one part. seq: its pose at every tick. segs: its way in pieces of one key each, [from tick, to tick] or, while nobody sees her, [first tick, tick at which she is seen again, true]. cuts: the ticks at which it is put in place at once.
// seams: tick -> pose; at such a tick it arrives in that pose and is put at once into the one of seq (another model, or a turn nobody can see: the same picture).
// -> [{at, dur, from, to, pose?}]: at the tick `at` a move of `dur` ticks to the pose of the tick `to`, or to `pose`
export function keysOf(seq, segs, cuts, seams = new Map()) {
  const text = v => JSON.stringify(written(v)), W = seq.map(written), sent = W.map(v => JSON.stringify(v)), end = b => (seams.has(b) ? text(seams.get(b)) : sent[b]), goal = b => (seams.has(b) ? {pose: seams.get(b)} : {}), keys = [], quiet = []; let snapped = -1;
  const snap = (a, b) => { keys.push({at: b, dur: 0, from: a, to: b}); snapped = b; }, stands = b => { const k = keys.at(-1); return k && (k.pose ? text(k.pose) : sent[k.to]) === end(b); };
  segs.forEach(([a, b, away], i) => {
    if (away) { keys.push({at: b - 2, dur: 0, from: a, to: b}); return; }                                                                                     // (6)
    const p = segs[i - 1], fast = p && !p[2] && p[1] - p[0] <= 2 && (qAngle(W[p[0]].q, W[p[1]].q) > 10 || len(sub(W[p[0]].t, W[p[1]].t)) > .05);
    if (a > 0 && sent[a] === end(b) && stands(b));                                                                                                            // (2)
    else if (b - a === 1 && cuts.includes(b)) { if (sent[a] !== sent[b]) snap(a, b); return; }
    else if (a === snapped) { const w = b - a >= 4 ? 2 : 1; if (b - a > w) keys.push({at: a + w, dur: b - a - w, from: a, to: b, ...goal(b)}); }              // (4)
    else if (fast && b - a >= 6) keys.push({at: a, dur: 2, from: a, to: a + 2}, {at: a + 2, dur: 2, from: a + 2, to: a + 4}, {at: a + 4, dur: b - a - 4, from: a + 4, to: b, ...goal(b)});      // (3)
    else keys.push({at: a, dur: b - a, from: a, to: b, ...goal(b)});
    if (seams.has(b)) snap(b, b);
  });
  for (const k of keys) { const hid = !shown(W[k.from]), was = quiet.at(-1); if (hid && !shown(W[k.to]) && k.at > 0) continue; if (hid && was && shown(W[k.to])) { const at = Math.max(was.at + Math.max(1, was.dur), k.at - 2); if (at < k.at) quiet.push({at, dur: 0, from: was.to, to: k.from, pose: {...seq[k.dur ? k.from : k.to], s: [0, 0, 0]}}); } quiet.push(k); }      // (5)
  return quiet;
}
// what the client shows with them (the first key starts from the clip's own first pose; a loop from its end, which is the same): V = the pose at every tick, play = the moves one by one
export function screenOf(seq, keys) {
  const W = seq.map(written), V = [], play = [], by = new Map(keys.map(k => [k.at, k])); let from = W[0], tgt = W[0], k0 = 0, d = 0; const now = t => (d > 0 && t < k0 + d ? interp(from, tgt, (t - k0) / d) : tgt);
  for (let t = 0; t < seq.length; t++) { const cur = now(t), k = by.get(t); if (k) { from = t ? cur : W[0]; tgt = k.pose ? written(k.pose) : W[k.to]; k0 = t; d = k.dur; play.push({at: t, dur: d, from, tgt}); } V.push(now(t)); }
  return {V, play};
}
// the screen between two ticks (t real)
export const between = (play, t) => { const k = play.findLast(x => x.at <= t + 1e-9); return k.dur ? interp(k.from, k.tgt, Math.min(1, (t - k.at) / k.dur)) : k.tgt; };
// one key as a command. end: the tick at which the move is over, always told where the model may change under it (stamp) and for every move of two ticks and more (1); more: what the same write changes besides
export const mergeLine = (uuid, dur, v, end, stamp = false, more = '') => `data merge entity ${uuid} {start_interpolation:0,interpolation_duration:${dur},transformation:${nbt(v)}${dur >= 2 || stamp ? `,PortalCooldown:${end}` : ''}${more}}`;

// ---- functions ---------------------------------------------------------------------------------------------------------------------------------------------------------------
// from the tick of a clip (score) to the function of that tick: up to eight lines to look through, else groups of at most eight, <dir>b/<first>_<last>
export function ticksTree(ticks, {score, ns, dir, fn}) {
  const leaf = list => list.map(t => `execute if score ${score} matches ${t} run return run function ${ns}/${dir}k/${t}`); if (ticks.length <= 8) return leaf(ticks);
  const g = Math.ceil(ticks.length / Math.ceil(ticks.length / 8)), out = []; for (let i = 0; i < ticks.length; i += g) { const p = ticks.slice(i, i + g), f = `${dir}b/${p[0]}_${p.at(-1)}`; fn(f, leaf(p)); out.push(`execute if score ${score} matches ..${p.at(-1)} run return run function ${ns}/${f}`); } return out;
}
// writes a file if it is not there yet or says something else -> 1, else 0
export const put = (f, text) => { fs.mkdirSync(path.dirname(f), {recursive: true}); if (!fs.existsSync(f) || fs.readFileSync(f, 'utf8') !== text) { fs.writeFileSync(f, text); return 1; } return 0; };
// the functions of a rig below the folder `root`: fn(name, lines) collects them; out(mine) writes what has changed and removes every function that is no longer made and that `mine` says yes to -> [how many written, how many removed]
export function writer(root, head) {
  const files = new Map(), fn = (name, lines) => files.set(name, head + (Array.isArray(lines) ? lines.join('\n') : lines).trim() + '\n');
  const old = (d, base = '') => (fs.existsSync(d) ? fs.readdirSync(d, {withFileTypes: true}).flatMap(e => (e.isDirectory() ? old(path.join(d, e.name), base + e.name + '/') : [base + e.name])) : []);
  const prune = d => { if (!fs.existsSync(d)) return; for (const e of fs.readdirSync(d, {withFileTypes: true})) if (e.isDirectory()) { const p = path.join(d, e.name); prune(p); if (!fs.readdirSync(p).length) fs.rmdirSync(p); } };
  const write = () => { let n = 0; for (const [f, t] of files) n += put(path.join(root, f + '.mcfunction'), t); return n; };
  return {files, fn, write, out: (mine = () => true) => { const wrote = write(); let gone = 0; for (const f of old(root)) { const n = f.replace(/\.mcfunction$/, ''); if (!files.has(n) && mine(n)) { fs.rmSync(path.join(root, f)); gone++; } } prune(root); return [wrote, gone]; }};
}
export const readJson = f => (fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')) : null);
// the track of a rig (where things stand on the screen, tick by tick): one line a clip
export const trackText = clips => '{"schema": 1, "clips": {\n' + Object.entries(clips).map(([n, t]) => JSON.stringify(n) + ': ' + JSON.stringify(t)).join(',\n') + '\n}}\n';
