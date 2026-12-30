// Where the joints of the figures are in the clips of the story scenes, tick by tick: tools/story/poses.json (read by tools/story/engine.py: sc.hr.joint(t, 'hand_l'), sc.av.dir(t, 'look')).
//   node tools/story/poses.mjs [av] [hr] [rd] [clip …]      those figures, those clips (nothing named: all of them, 1 .. 2 min; one clip 1 .. 10 s). What is not named stays in the file as it is, and
//                                                        so does a clip whose file does not load just now. Run it again whenever a clip has changed.
//     --out <file>       writes there and leaves poses.json as it is (a trial)
//     --clips <folder>   the lists of the clips from there and not from tools/story/clips (라이덴's p2_* and p3_*; one of hers that is named is made even if no list has it: `rd p3_ready --out /tmp/x.json`)
// The joints come out of the same code the rigs are built with. Every point is [r, u, f] in blocks from the figure's place: to its right, up, ahead of where the place looks (홍련's place is her body, which the scene moves).
//   head (its middle)  eye (between the eyes)  look (the way the face looks: a unit vector)  neck  chest  pelvis  hand_l hand_r (where a hand grips)  foot_l foot_r (the sole)
//   홍련: guard, tip of her sword, wherever it is (in the hand; in the scabbard; where the hand is when it has left her)      라이덴: tip (of the blade), butt of the spear; in the armour (the clips p2_*) of the glaive (both in the
//   fist as long as it is not there), and fist elbow shoulder sode of the giant arm (sode: the middle of its pauldron), palm_l palm_r of the great hands, stick1 stick2 palm3 of the thin arms (head of the stick, hand), halo crest top of the
//   ring (its middle, its highest place, the middle of the uppermost drum); with five hands (the clips p3_*): tip base butt of the great sword on the line of its handle,
//   point (where the steel ends: it is bent back .5 from that line), blade (the middle of the steel), grip (of the handle), palm_a1 palm_a2 palm_a3 of the black hands (what they grip or strike with), palm_l palm_r of her own, disc (its middle),
//   top (the highest place of its edge). A thrown sword: its way through the air; one that goes into a vortex: as much of it as is still to be seen; none at all: the place of the handle.
//   p2_out, in which the armour comes off, has the joints of the armour (tip: from the tick on which the glaive breaks, that of the blade that falls) and those of the third rig beside them: from `strip` (90) on her body is that one,
//   from `cut` (108) on base point grip blade palm_a1 palm_a2 palm_a3 disc are there (before it: where they come; disc: the small one of the armour), and sword_tip sword_butt, for tip and butt are the glaive's
//   the player: pin (the hairpin's middle), guard and tip of the sword (as if it were in the hand)
// {figure: {clip: {len, todo (nobody has written it: it stands still), <joint>: [[r, u, f] of tick 0, 1, … len]}}}. The tool stays out of the pack's zip, as all of tools/.
import fs from 'node:fs';
import path from 'node:path';
import {fileURLToPath} from 'node:url';
const argv = process.argv.slice(2), opt = n => { const i = argv.indexOf(n); return i < 0 ? null : path.resolve(argv.splice(i, 2)[1]); }, OUT = opt('--out') || fileURLToPath(new URL('./poses.json', import.meta.url)), LISTS = opt('--clips') || fileURLToPath(new URL('./clips', import.meta.url));
const FACE = .14, FRONT = .25, CHEST = .28;                 // the eyes of all five skins are painted so high over the chin, on the front of the head; the chest is taken so far below the neck
const CREST = [0, 1.10, 0], SODE = [0, -.45, .1];           // places on her armour, each in the frame of its part: the ring between its horns, the middle of the pauldron
const PIN = [0, .34, .32];                                  // the hairpin at the back of the head (over the neck, behind it): the middle between the three skins, which are .06 apart from it

// one tick of a figure whose parts are {t, q} in a frame with y up: `st` turns a vector of that frame into [r, u, f], `ahead` = +1 / -1: which way of its z is ahead, `size`: how large her body is (the third rig of 라이덴: 1.12)
const body = ({head, chestQ, pelvis, hand, foot, size = 1}, {add, rot, st, ahead}) => {
  const at = v => st(add(head.t, rot(head.q, v.map(x => x * size))));
  return {head: at([0, .25, 0]), eye: at([0, FACE, FRONT * ahead]), look: st(rot(head.q, [0, 0, ahead])), neck: st(head.t), chest: st(add(head.t, rot(chestQ, [0, -CHEST * size, 0]))), pelvis: st(pelvis),
    hand_l: st(hand.l), hand_r: st(hand.r), foot_l: st(foot.l), foot_r: st(foot.r)};
};

const MAKE = {
  async av() {
    const {OP} = await import('../player_motion/cine/op.mjs'), {IDLE_CHANNELS} = await import('../player_motion/cine/clips.mjs'), L = await import('../player_motion/cine/lib.mjs');
    const kit = {add: L.add, rot: L.rot, st: L.A, ahead: -1};
    return OP.map(c => ({name: c.id, len: c.len, todo: c.placeholder, ticks() {
      const tr = new L.Tracks(c.len, c.start || IDLE_CHANNELS), out = []; let hist = null;
      c.build(tr);
      for (let t = 0; t <= c.len; t++) {
        const s = L.solve(tr.sample(t), t, (c.cuts || []).includes(t) ? null : hist), f = L.frames(s.pose), p = L.points(s.pose);
        hist = s.hist;
        out.push({...body({head: f.head, chestQ: f.body.q, pelvis: L.A(p.hip), hand: {l: L.A(p.hand_l), r: L.A(p.hand_r)}, foot: {l: L.A(p.foot_l), r: L.A(p.foot_r)}}, kit), pin: L.A(L.add(f.head.t, L.rot(f.head.q, PIN))), guard: p.guard, tip: p.tip});
      }
      return out;
    }}));
  },
  async hr() {
    const {CLIPS, CONTRACT} = await import('../scarlet_op.mjs'), {solve, setModels, GUARD_SLOPE, CLEAR_GUARDS, SK} = await import('../scarlet_pose.mjs'), {retarget, overlay, refCore, hatSwitches} = await import('../scarlet_retarget.mjs');
    const {accumulate, sampleClip, DEFAULT_POSE} = await import('../scarlet_clips.mjs'), {allModels, SWORD} = await import('../scarlet_geometry.mjs'), {add, rot, sub} = await import('../mboss_rig_math.mjs');
    setModels(allModels());
    const kit = {add, rot, st: v => [-v[0], v[1], -v[2]], ahead: -1}, num = v => (v == null ? 0 : typeof v === 'number' ? v : v.v);
    // what the builder's correction guards need, spread over the ticks beside it so that nothing jumps (build_scarlet_rig.mjs planOf; without the hands' ways round her head)
    const plan = fr => { const N = fr.length, out = Array.from({length: N}, () => ({}));
      for (const n of new Set(fr.flatMap(o => Object.keys(o._guard)))) {
        if (CLEAR_GUARDS.includes(n)) continue;
        const slope = GUARD_SLOPE[n.replace(/[+-]$/, '')] ?? 22, m = fr.map(o => ({v: num(o._guard[n]), dir: o._guard[n]?.dir})), near = (a, b) => { if (m[b].v - slope > m[a].v) m[a] = {v: m[b].v - slope, dir: m[b].dir}; };
        for (let t = 1; t < N; t++) near(t, t - 1);
        for (let t = N - 2; t >= 0; t--) near(t, t + 1);
        m.forEach((x, t) => { if (x.v > 1e-6) out[t][n] = x.dir ? x : x.v; });
      }
      return out; };
    return CLIPS.map(c0 => ({name: c0.name, len: CONTRACT[c0.name][0], todo: c0.placeholder, ticks() {
      const [len, loop] = CONTRACT[c0.name], c = {...c0, len, loop, keys: c0.placeholder ? [[0, c0.keys[0][1], 'io'], [len, c0.keys[0][1], 'io']] : c0.keys}, base = c.base || DEFAULT_POSE, ks = accumulate(c, base), warm = loop && loop[1] === len ? len : 0;
      const run = (pl, pass) => { const out = []; let ref = {}, born = 0, settled = null; const hist = k => (settled && out.length - k < born ? settled : out[out.length - k] || null);
        for (let i = 0; i <= warm + len; i++) {
          const t = i < warm ? i : i - warm, fresh = (c.fresh || []).includes(t); if (fresh) ref = {};
          const p = sampleClip(c, t, ks, base), core = refCore(p, ref), q = overlay(retarget(p, c.name, t), c.name, t, {hatSwitches: hatSwitches(ks), cuts: c.cuts || []}), how = {pass, clip: c.name, t, ref: core}; ref = core.prev;
          let o = solve(q, hist, pl ? pl[t] : {}, how); if (fresh) { for (let n = 0; n < 12; n++) { settled = o; o = solve(q, () => settled, pl ? pl[t] : {}, how); } settled = o; born = out.length; }
          o.held = o.sword.s[0] > 1e-4; o.gone = (q.sword || 'hand') === 'gone'; out.push(o);
        }
        return out.slice(warm); };
      let fr = run(null, 1); if (fr.some(o => Object.values(o._guard).some(v => num(v) > .5))) fr = run(plan(fr), 2);
      return fr.map(o => { const A = o._anchors, sole = n => add(o[n].t, rot(o[n].q, [0, -SK.shin, 0])), on = (n, y) => kit.st(add(o[n].t, rot(o[n].q, [0, y, 0])));
        const sword = o.held ? {guard: on('sword', SWORD.guard), tip: on('sword', SWORD.tip)} : o.gone ? {guard: kit.st(A.hand_l), tip: kit.st(A.hand_l)} : {guard: on('scabbard', 0), tip: on('scabbard', SWORD.tip - SWORD.guard)};
        return {...body({head: o.head, chestQ: o.torso.q, pelvis: o.pelvis.t, hand: {l: A.hand_l, r: A.hand_r}, foot: {l: sole('shin_l'), r: sole('shin_r')}}, kit), ...sword}; });
    }}));
  },
  async rd(only) {                                             // (each of her three rigs is loaded only if a clip of it is asked for: 7 s, 3 s and 5 s)
    const {SK} = await import('../raiden/raiden_rig.mjs'), {add, qr} = await import('../raiden/raiden_kit.mjs'), kit = {add, rot: qr, st: v => [-v[0], v[1], v[2]], ahead: 1}, st = kit.st;
    const asked = first => !only.length || only.some(n => n.startsWith(first)), known = first => Object.keys(read().rd || {}).filter(n => n.startsWith(first)).map(name => ({name}));
    const listed = first => [...new Set([...fs.readdirSync(LISTS).filter(f => f.endsWith('.json')).flatMap(f => Object.keys(JSON.parse(fs.readFileSync(path.join(LISTS, f), 'utf8')).rd || {})), ...only])].filter(n => n.startsWith(first));
    const on = (o, n, v) => add(o[n].t, qr(o[n].q, v.map((x, i) => x * o[n].s[i]))), all = o => Object.fromEntries(Object.entries(o).map(([k, v]) => [k, st(v)]));
    const flesh = o => body({head: o.head, chestQ: o.torso.q, pelvis: o.pelvis.t, hand: {l: on(o, 'fore_l', [0, -.33, 0]), r: on(o, 'fore_r', [0, -.33, 0])}, foot: {l: on(o, 'shin_l', [0, -SK.shin, 0]), r: on(o, 'shin_r', [0, -SK.shin, 0])}, size: o.head.s[1]}, kit);
    // one clip: joints(its parts, tick, the clip) -> what it has beside the joints of the body. A clip that does not solve now has no ticks
    const list = (CLIPS, names, joints) => names.map(name => { let c; try { c = CLIPS[name]; } catch (e) { console.log(`rd ${name}: ${e.message}`); } return !c ? {name} : {name, len: c.len, todo: c.todo, ticks: () => Array.from({length: c.len + 1}, (_, t) => { const o = c.sample(t); return {...flesh(o), ...joints(o, t, c)}; })}; });
    const armour = (points2, o) => { const p = points2(o); return all({...Object.fromEntries(['tip', 'butt', 'fist', 'palm_l', 'palm_r', 'stick1', 'stick2', 'palm3', 'top'].map(k => [k, p[k]])), halo: o.halo.t, crest: on(o, 'halo', CREST), sode: on(o, 'g_sode', SODE), shoulder: o.g_upper.t, elbow: o.g_fore.t}); };
    const hands = (F3, o, items) => { const p = F3.points3(o, items), {K} = F3, steel = (y, z = 0) => on(o, 'blade', [0, y / K, z / K]);
      return all({tip: steel(F3.TIP), base: steel(F3.BASE), butt: steel(F3.BUTT), point: steel(4.02, -.48), blade: steel(F3.MID), ...Object.fromEntries(['grip', 'palm_a1', 'palm_a2', 'palm_a3', 'palm_l', 'palm_r', 'top'].map(k => [k, p[k]])), disc: o.yoke.s[1] > .05 ? o.yoke.t : o.disc_a.t.map((x, i) => (x + o.disc_b.t[i]) / 2)}); };
    const RIG = {
      async op_() { const {CLIPS, points} = await import('../raiden/raiden_clips.mjs'); return list(CLIPS, Object.keys(CLIPS).filter(n => n.startsWith('op_')), o => { const p = points(o); return all({tip: p.tip, butt: p.butt}); }); },
      async p2_() {
        const {CLIPS2, points2, OUT: WAY} = await import('../raiden/raiden2_clips.mjs'), names = listed('p2_'), over = names.includes(WAY.clip) && (!only.length || only.includes(WAY.clip));
        return [...list(CLIPS2, names.filter(n => n !== WAY.clip), o => armour(points2, o)), ...(over ? [await comesOff(CLIPS2, points2, WAY)] : known(WAY.clip))];
      },
      async p3_() { const {CLIPS3} = await import('../raiden/raiden3_clips.mjs'), F3 = await import('../raiden/raiden3_pose.mjs'); return list(CLIPS3, listed('p3_'), (o, t, c) => hands(F3, o, c.items(t))); },
    };
    // p2_out, as the rig has it (build_raiden_rig2.mjs, `the way out`): her body stands in the first pose of p3_ready from `strip` on, raiden_out3.mjs moves what she carries at her back from `cut` on
    async function comesOff(CLIPS2, points2, WAY) {
      const {CLIPS3} = await import('../raiden/raiden3_clips.mjs'), {carried, TAKES} = await import('../raiden/raiden_out3.mjs'), {TIP} = await import('../raiden/raiden2_pose.mjs'), F3 = await import('../raiden/raiden3_pose.mjs');
      const {snap, strip, cut} = WAY.events, ready = CLIPS3.p3_ready.sample(0), [c] = list(CLIPS2, [WAY.clip], (o, t) => {
        const {tip, butt, palm_l, palm_r, top, disc, ...h} = hands(F3, {...ready, ...next(Math.max(t, cut))}, Object.fromEntries(Object.entries(TAKES).map(([k, n]) => [`p${k}_ha`, t < n ? 'rest' : 'grip'])));          // (the blade shoots up out of her hands: until then it is short)
        return {...(t >= strip ? flesh(ready) : {}), ...armour(points2, o), ...(t >= snap ? {tip: st(add(o.g_blade.t, qr(o.g_blade.q, [0, TIP, 0])))} : {}), ...h, disc: t < cut ? st(o.disc.t) : disc, sword_tip: tip, sword_butt: butt};
      }), next = carried(ready, CLIPS2[WAY.clip].sample(cut - .002).disc, WAY.events);
      return c;
    }
    const out = []; for (const [first, make] of Object.entries(RIG)) out.push(...(asked(first) ? await make() : known(first))); return out;
  },
};

const args = argv, figures = args.filter(a => a in MAKE), only = args.filter(a => !(a in MAKE)), r3 = x => (Math.abs(x) < 5e-4 ? 0 : +x.toFixed(3));
const read = () => (fs.existsSync(OUT) ? JSON.parse(fs.readFileSync(OUT, 'utf8')) : {});
const made = {}, old = read();
for (const who of figures.length ? figures : Object.keys(MAKE)) {
  const all = await MAKE[who](only), done = made[who] = {_all: all.map(c => c.name)};
  for (const c of all) {
    if (only.length && !only.includes(c.name)) continue;
    if (!c.ticks) { console.log(`${who} ${c.name}: it does not solve, what the file had of it stays`); continue; }
    if (c.todo && old[who]?.[c.name] && !old[who][c.name].todo && old[who][c.name].len === c.len) { console.log(`${who} ${c.name}: its file does not load, the old poses stay`); continue; }
    const rows = await c.ticks();
    done[c.name] = {len: c.len, ...(c.todo ? {todo: 1} : {}), ...Object.fromEntries(Object.keys(rows[0]).map(k => [k, rows.map(o => o[k].map(r3))]))};
  }
}
// (the file is read once more just before it is written, and written aside: several people may be at it)
const now = read(), out = {};
for (const who of Object.keys(MAKE)) {
  const {_all, ...n} = made[who] || {}, m = {...now[who], ...n};
  out[who] = Object.fromEntries(Object.entries(m).filter(([k]) => !_all || _all.includes(k)));
}
const text = '{\n' + Object.entries(out).map(([w, d]) => ` "${w}": {\n` + Object.entries(d).map(([n, c]) => `  "${n}": ${JSON.stringify(c)}`).join(',\n') + '\n }').join(',\n') + '\n}\n';
fs.writeFileSync(`${OUT}.${process.pid}`, text);
fs.renameSync(`${OUT}.${process.pid}`, OUT);
console.log(`${path.basename(OUT)}: ${Object.entries(made).map(([w, d]) => `${w} ${Object.entries(d).filter(([n]) => n !== '_all').map(([n, c]) => n + (c.todo ? '*' : '')).join(' ')}`).join(' | ')} (* = not written yet), ${(text.length / 1e6).toFixed(2)} MB`);
