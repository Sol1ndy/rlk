// gait_stats.mjs — round Y, lane YP (tools/dev/plan/combat/yp_progress.md "The sprint"): the rig characters' locomotion
// cycles (tools/player_motion/locomotion.json) measured against the body speed, with the same forward kinematics as
// build_player_rig.mjs transform() (hips at 0.75 + shift, thigh and shin 0.375 each; the legs do not take the root turn).
//     node gait_stats.mjs <roguelike> [-v]                 the table: per character and cycle the right foot's fore-aft swing,
//                                                          the stance (it is the lower foot and moves backward): frames and
//                                                          distance = the body travel at which that foot would not slide;
//                                                          then per speed (walk, the fight's sprint, out of combat x 2 / x 3)
//                                                          the cycle rate of char/motion/loco/observe (centiblocks a tick x 100
//                                                          / stride 20 walk, 30 run; cut at 200 %), ticks per cycle, steps a
//                                                          minute and the slide per stance
//     node gait_stats.mjs <roguelike> --json <char>        the stick points of every frame (side view: forward, up) for
//                                                          gait_strip.py
// Read only. The mannequin characters' legs are vanilla's (client side): gait_strip.py draws them from the formula.
import fs from 'node:fs';
const root = process.argv[2];
const src = JSON.parse(fs.readFileSync(root + '/tools/player_motion/locomotion.json', 'utf8')).characters;
const load = fs.readFileSync(root + '/data/rlk/function/load.mcfunction', 'utf8');
const num = k => +load.match(new RegExp(`scoreboard players set #${k} tmp (\\d+)`))[1];
const WALK = num('viewWalk') / 10000, SPR = num('viewSprint') / 100, OOC = num('viewSprintOoc') / 100;
const rad = d => d * Math.PI / 180;
const mul = (a, b) => { const [x, y, z, w] = a, [X, Y, Z, W] = b; return [w * X + x * W + y * Z - z * Y, w * Y - x * Z + y * W + z * X, w * Z + x * Y - y * X + z * W, w * W - x * X - y * Y - z * Z]; };
const quat = (e = [0, 0, 0]) => { const [x, y, z] = e.map(a => rad(a) / 2); return mul(mul([0, 0, Math.sin(z), Math.cos(z)], [0, Math.sin(y), 0, Math.cos(y)]), [Math.sin(x), 0, 0, Math.cos(x)]); };
const rot = (q, v) => mul(mul(q, [...v, 0]), [-q[0], -q[1], -q[2], q[3]]).slice(0, 3);
const add = (a, b) => a.map((x, i) => x + b[i]);
const lerp = (a, b, t) => a.map((x, i) => x + (b[i] - x) * t);
const F = ['shift', 'root', 'torso', 'head', 'right_arm', 'right_elbow', 'left_arm', 'left_elbow', 'right_leg', 'right_knee', 'left_leg', 'left_knee'];
function sampler(clip) {       // sticky keys, linear between them (build_player_locomotion.mjs)
  let prev = Object.fromEntries(F.map(k => [k, [0, 0, 0]]));
  const keys = clip.frames.map(f => { prev = {...prev, ...f.pose}; return {tick: f.tick, pose: structuredClone(prev)}; });
  return t => { let a = keys[0], b = a; for (const k of keys) { if (k.tick <= t) a = k; if (k.tick > t) { b = k; break; } b = a; } const u = b.tick === a.tick ? 0 : (t - a.tick) / (b.tick - a.tick); return Object.fromEntries(F.map(k => [k, lerp(a.pose[k], b.pose[k], u)])); };
}
function points(p) {
  const hip = add([0, .75, 0], p.shift), body = quat(p.torso), top = add(hip, rot(body, [0, .75, 0])), head = add(top, rot(mul(body, quat(p.head)), [0, .5, 0]));
  const pts = {hip, top, head};
  for (const [side, sign] of [['right', -1], ['left', 1]]) {
    const leg = quat(p[side + '_leg']), pelvis = add(hip, [sign * .125, 0, 0]), knee = add(pelvis, rot(leg, [0, -.375, 0]));
    pts[side + '_knee'] = knee; pts[side + '_foot'] = add(knee, rot(mul(leg, quat(p[side + '_knee'])), [0, -.375, 0]));
    const sh = add(hip, rot(body, [sign * .34375, .625, 0])), arm = mul(body, quat(p[side + '_arm'])), el = add(sh, rot(arm, [0, -.25, 0]));
    pts[side + '_sh'] = sh; pts[side + '_el'] = el; pts[side + '_hand'] = add(el, rot(mul(arm, quat(p[side + '_elbow'])), [0, -.375, 0]));
  }
  return Object.fromEntries(Object.entries(pts).map(([k, v]) => [k, [-v[2], v[1]]]));      // forward = -Z
}
const frames = clip => { const s = sampler(clip); return Array.from({length: clip.length}, (_, t) => points(s(t))); };
const ji = process.argv.indexOf('--json');
if (ji > 0) {
  const m = src[process.argv[ji + 1]];
  console.log(JSON.stringify({walk: WALK, sprint: SPR, ooc: OOC, walk_s: frames(m.walk_s ?? m.walk), run_s: frames(m.run_s ?? m.run)}));
} else {
  console.log(`walk ${WALK} b/t, the fight's sprint x ${SPR}, out of combat x ${OOC} (load.mcfunction)`);
  for (const [char, m] of Object.entries(src)) for (const [mode, stride] of [['walk', 20], ['run', 30]]) {
    const fr = frames(m[mode + '_s'] ?? m[mode]), N = fr.length;
    let travel = 0, n = 0, lo = Infinity, hi = -Infinity;
    for (let t = 0; t < N; t++) {
      const a = fr[t], b = fr[(t + 1) % N];
      lo = Math.min(lo, a.right_foot[0]); hi = Math.max(hi, a.right_foot[0]);
      if (a.right_foot[1] <= a.left_foot[1] + 1e-9 && b.right_foot[0] < a.right_foot[0]) { travel += a.right_foot[0] - b.right_foot[0]; n++; }
    }
    console.log(`${char} ${mode} (sheathed set): ${N} frames, the foot swings ${(hi - lo).toFixed(2)} b fore-aft; stance ${n} frames, ${travel.toFixed(2)} b backward (${(travel / n).toFixed(3)} b a frame); the cycle's law: ${stride / 100} b a frame`);
    for (const [name, mult] of mode === 'walk' ? [['walk', 1]] : [['fight sprint', SPR], ['out of combat', OOC], ['x 3 (11-16)', 3]]) {
      const v = WALK * mult, raw = v * 100 / stride, rate = Math.min(raw, 2), cyc = N / rate;
      console.log(`    ${name.padEnd(14)} ${v.toFixed(3)} b/t: rate ${(raw * 100).toFixed(0)} %${raw > 2 ? ' -> cut at 200 %' : ''}, ${cyc.toFixed(1)} t a cycle, ${(2400 / cyc).toFixed(0)} steps/min, ${rate > 1 ? (rate === 2 ? '2 frames a tick' : '1 or 2 frames a tick') : '<= 1 frame a tick'}; the body moves ${(n / rate * v).toFixed(2)} b during a stance: the planted foot slides ${(n / rate * v - travel).toFixed(2)} b`);
    }
    if (process.argv.includes('-v')) fr.forEach((f, t) => console.log('      ', t, 'R', f.right_foot.map(x => x.toFixed(2)).join(' '), 'L', f.left_foot.map(x => x.toFixed(2)).join(' ')));
  }
}
