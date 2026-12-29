// Clips that run in the game in other ticks than the ones their sources are written in.
//
// How far apart two blows lie is a rule of the fight (api.GAP_MIN of tools/mboss_raiden: the F is free again before the next blow comes). The keys of a clip stand on the ticks it was drawn for.
// So a clip keeps the ticks of its source, `WRITTEN` in the contracts (length and events), and is played by a clock of its own: every event lies on its tick of the game,
// the strokes are as quick as they were drawn, and only the time between two blows is longer.
//
//   written(API)            the contract with the ticks of the sources: the clips are made, and checked, with it
//   clocks(API)             {clip: {back(t): tick of the game -> tick of the source, out(t): the other way round}}
//   played(clip, clk, now)  the finished clip in the ticks of the game
//   rows(list, clk)         spans [a, b] in ticks of the game -> the same in ticks of the source
//   seenAt(API, name, clk)  the events of the source, but the stars stand where the game has them (they go by the blow, not by a key)

const BLOW = /^[hdt]\d+$/, STAR = /^[sv]\d+$/;                // h1 h2 … a blow, d1 d2 … a stick on the drum, t1 t2 … a spear is thrown; s1 v1 … a star: it only looks at the clip, no key lies on it

export const written = API => { const clips = Object.create(API.clips), moves = Object.create(API.moves || {}); for (const [n, {moves: m, ...c}] of Object.entries(API.written || {})) { clips[n] = {...API.clips[n], ...c}; if (m) moves[n] = m; } return {...API, clips, moves}; };

// Where the weapon all but stands between two blows, in ticks of the source: the longer wait is spent there, a held wind-up. Measured on the way of the blade's tip; where nothing stands here (in the drums several arms move at a time) it is spread over the whole gap
export const STILL = {
  tri: [16.4, 24.2], duo: [17.4, 36.4], stab: [17, 22, 27, 33.5], flash: [16.5, 21.5], turn: [22.3], cast: [21.9, 28.8, 34.3],
  p2_cuts: [20.2, 27.2, 34.5], p2_spears: [28.5, 34.5, 40.5, 46.5],
  p3_pass: [22.2, 31.8, 40.7, 49], p3_pass7: [21.6, 30.2, 38.4, 44.2, 50.8, 57.6],
  p3_hide_a: [16.8], p3_hide_b: [16.8], p3_hide_c: [16.8], p3_hide2_a: [16.8, 44.2], p3_hide2_b: [16.8, 53.2], p3_hide2_c: [16.8, 61.7],
};
const AFTER = .5, BEFORE = .75;                // right behind a blow, and right before the next, the source runs at its own speed

export function clock(was, now, still = []) {
  const names = Object.keys(was.events).sort(); if (names.join() !== Object.keys(now.events).sort().join()) throw new Error(`a clip has other events than its source: ${names} / ${Object.keys(now.events)}`);
  // the places that are tied to a tick of the game: the start, every event that is not a star, the end. [game, source]
  const K = [...new Map([[0, 0], ...names.filter(n => !STAR.test(n)).map(n => [now.events[n], was.events[n]]), [now.len, was.len]])].sort((a, b) => a[0] - b[0]);
  // each span that lasts longer in the game gets one swell: its height grows and falls like a cosine squared, so the speed has no jump, and at the places above it is that of the source
  const S = K.slice(1).map(([x1, y1], i) => { const [x0, y0] = K[i], more = x1 - x0 - (y1 - y0); if (more < 0 || y1 <= y0) throw new Error(`the source is shortened between ${y0} and ${y1}: that needs another clock`);
    const lo = y0 + (BLOW_AT(was, y0) ? AFTER : 0), hi = y1 - (BLOW_AT(was, y1) ? BEFORE : 0), c = still.find(t => t > lo && t < hi) ?? (lo + hi) / 2, l = c - lo, r = hi - c; return {x0, y0, y1, more, c, l, r, top: more * 2 / (l + r)}; });
  const lobe = u => (u + Math.sin(Math.PI * u) / Math.PI) / 2;                                                    // the area below cos² from its top to u, 0..1; the whole lobe: 1/2
  const out = y => { if (y <= 0) return y; const s = S.find(s => y < s.y1); if (!s) return now.len + y - was.len; const {c, l, r, top} = s; return s.x0 + y - s.y0 + (y < c ? top * l * (.5 - lobe(Math.min(1, (c - y) / l))) : top * (l / 2 + r * lobe(Math.min(1, (y - c) / r)))); };
  const back = t => { if (t <= 0) return t; if (t >= now.len) return was.len + t - now.len; const k = K.find(([x]) => x === t); if (k) return k[1]; let a = 0, b = was.len; for (let i = 0; i < 50; i++) { const m = (a + b) / 2; if (out(m) < t) a = m; else b = m; } const m = (a + b) / 2, r = Math.round(m * 16) / 16; return Math.abs(r - m) < 1e-7 ? r : m; };
  return {back, out, slowest: Math.min(...S.map(s => 1 / (1 + s.top)))};
}
const BLOW_AT = (was, y) => Object.entries(was.events).some(([n, t]) => t === y && BLOW.test(n));
// the clocks of a contract: only the clips that stand in `written` have one
export const clocks = API => { const src = written(API); return Object.fromEntries(Object.keys(API.written || {}).map(n => [n, clock(src.clips[n], API.clips[n], STILL[n])])); };

export const rows = (list, clk) => clk ? list.map(([a, b, ...x]) => [clk.back(a) - .05, clk.back(b) + .05, ...x]) : list;          // (a hair wider: a step of the source ends beside a whole tick of the game)
export const seenAt = (API, name, clk) => { const c = API.clips[name].events, w = API.written?.[name]?.events; return clk ? Object.fromEntries(Object.entries(w).map(([k, t]) => [k, STAR.test(k) ? Math.round(clk.back(c[k]) * 2) / 2 : t])) : c; };

const ASKED = ['sample', 'solved', 'state', 'pose', 'items', 'rope', 'sword', 'disc', 'foot', 'away', 'edge', 'dir'];          // what is asked of a clip at a tick
export function played(c, clk, now) {
  if (!clk) return c; const whole = t => { const x = clk.out(t), r = Math.round(x); if (Math.abs(x - r) > .01) throw new Error(`a cut at ${t} of the source falls between two ticks (${x})`); return r; }, o = {...c, source: c, clock: clk, len: now.len, events: now.events};
  for (const k of ASKED) if (typeof c[k] === 'function') o[k] = t => c[k](clk.back(t));
  if (c.holding) o.holding = (h, t) => c.holding(h, clk.back(t));
  if (c.hits) o.hits = c.hits.map(h => Array.isArray(h) ? h : {...h, t: now.events[h.e]});
  if (c.cuts) o.cuts = c.cuts.map(whole);
  for (const k of ['buried', 'digs']) if (c[k]) o[k] = c[k].map(([a, b, ...x]) => [clk.out(a), clk.out(b), ...x]);
  if (c.steps) o.steps = c.steps.map(s => Array.isArray(s) ? [clk.out(s[0]), ...s.slice(1)] : {...s, t0: clk.out(s.t0), t1: clk.out(s.t1)});
  for (const k of ['ropeState', 'limb', 'side', 'slack', 'pin', 'round', 'eased', 'hang', 'at_once', 'miss']) if (c[k]) delete o[k];        // (only the makers ask for these, and they ask the source)
  return o;
}
