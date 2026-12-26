// The phrase of the second drum, four blows: the glaive from her right, her left hand, her right hand, the glaive from above. What the drums have in common stands here too: how she listens, how a great hand strikes and goes home, the last blow, how the weapon is laid down behind it
export const still = {lead: 0}, G = ['g_at', 'g_dir', 'g_s', 'g_go', 'g_ride', 'g_edge'], B = ['root', 'off'];
// the keys of a helper without some channels between two ticks: there they are written by hand
export const but = (keys, a, b) => L => L.map(f => cx => (typeof f === 'function' ? f(cx) : [f]).map(([t, c, o]) => { const x = cx.at(t); return x < a || x >= b ? [t, c, o] : [t, Object.fromEntries(Object.entries(c).filter(([k]) => !keys.includes(k))), o]; }));
export const weapon = L => L.map(([t, g_at, g_dir, g_s]) => [t, {g_at, g_dir, g_s, g_go: 0}, still]), sway = L => L.map(([t, root, off]) => [t, {root, off}, still]);

// ---- she listens ----
// Both sticks go wider than the helper has them: the first arm keeps its elbow back and out, the second goes its whole way more to her left, or they pass through each other's forearms
const WIDE = {ra1: {raised: {el: [.9, -.3, .1]}, cocked: {el: [.6, -.32, .6]}, bounce: {tip: [.06, 5.60, -.55], el: [.75, -.5, .2]}}, ra2: {raised: {tip: [1.36, 5.12, .60]}, cocked: {tip: [1.40, 5.40, .75], el: [.5, .06, .9]}, bounce: {tip: [1.10, 4.75, .25], el: [.62, -.27, .73]}}};
export const wider = c => Object.fromEntries(Object.entries(c).map(([k, v]) => [k, WIDE[k]?.[v] ? [v, WIDE[k][v]] : v]));
// The weapon laid aside, fist and tip: the fist rises, the blade hangs from it and is drawn under it to her right. It never points at him on the way: a mere laying down must not look like a blow
const DOWN = [[0, [-3.05, 1.78, 1.08], [.49, .45, 2.70]], [1.2, [-3.12, 1.98, 1.08], [0, .47, 2.80]], [2.4, [-3.20, 2.35, 1.02], [-1.1, .52, 3.05]], [3.5, [-3.28, 2.62, .92], [-2.7, .62, 3.35]], [4.6, [-3.32, 2.70, .84], [-4.5, .82, 3.4]], [5.7, [-3.28, 2.58, .84], [-6.0, 1.08, 3.0]], [6.8, [-3.19, 2.38, .89], [-6.95, 1.36, 2.4]], [8, [-3.12, 2.24, .92], [-7.2, 1.5, 1.9]], [9.5, [-3.10, 2.16, .91], [-7.22, 1.45, 1.72]]];
// the whole armour beats along: it gathers before a beat, drops with it and swings back, to one side and to the other in turn; a beat close to the next one is small
const pulse = T => T.flatMap((t, i) => { const a = Math.min(1, Math.min((T[i + 1] ?? 99) - t, t - (T[i - 1] ?? 0)) / 10 + .15), m = i % 2 ? -1 : 1, R = (l, y, k) => ({root: [-3.4 + 1.5 * m * k, l, -2.4 + 1.3 * m * k], off: [-.04, y, l * .008]});
  return [[t - 2.2 * a, R(-1.5 * a, .03 * a, -.4), still], [t + 1.4, R(2.6 * a, -.075 * a, 1), still], [t + 1.4 + 3.4 * a, R(-.3, .008, .5), still]]; });
// (her head is bowed and a little turned to the drum and nods from there; behind the last beat it comes up to him. A stick that has just beaten springs from the hide straight into the clack)
export const listen = ({beats, led}, T, clack = []) => { const D = T.map((_, i) => 'd' + (i + 1)), end = T[T.length - 1], own = f => cx => f(cx).filter(([t, c]) => !c.root && !c.off && !(c.her_l && t < 5) && !((c.ra1 || c.ra2) && clack.some(e => t > cx.at(e) - 2.6 && t < cx.at(e)))).map(([t, c, o]) => [t, {...wider(c), ...(c.nod && t < end + 2 ? {nod: c.nod.map((x, i) => x + [6, 8, 5][i])} : {})}, o]);
  return [...led(DOWN, .5, 9.5), [7, {g_edge: 'down'}], [10.5, {g_go: 1}], [2.3, {gh_r: {at: [-1.75, .98, .55], dir: [-20, 6], roll: 12}}], [6.5, {gh_l: {at: [1.75, 1.12, .1], dir: [34, 14], roll: 14}, gh_r: {at: [-1.6, 1.02, .75], dir: [-18, 10], roll: 10}}],
    [5.5, wider({ra2: 'raised'}), {stop: true}], [6, {her_l: [.50, .20, .36]}], [8, {ra3: 'fold'}], ...beats(D, {clack}).map(own), ...pulse(T), [end + 8.5, {her_l: [.46, -.16, .34]}], [end + 14, {her_l: 'auto'}]]; };

// The great hands float along (the first drum has rows of its own for that): a tick or two behind a beat they sink and swing up again, the right one later. The last beat already lifts them for the blows
const float = T => T.slice(0, -1).flatMap((t, i) => { const a = Math.min(1, Math.min(T[i + 1] - t, t - (T[i - 1] ?? 0)) / 10 + .15), L = k => ({gh_l: {at: [1.75, 1.12 - .13 * k, .1 + .03 * k], dir: [34, 14 - 7 * k], roll: 14}}), R = k => ({gh_r: {at: [-1.6, 1.02 - .13 * k, .75 + .03 * k], dir: [-18, 10 - 7 * k], roll: 10}});
  return [[t + 2, L(a)], [t + 2 + 3.4 * a, L(-.15 * a)], [t + 2.8, R(a)], [t + 2.8 + 3.4 * a, R(-.15 * a)]]; });
export const hear = (K, T, clack) => [...listen(K, T, clack), ...float(T)];

// ---- a great hand strikes ----
// It is raised further out and higher than the helper has it, so that blade and pauldron pass. When it has struck it does not stay in the way of the next blow: it runs out past him, sinks and is drawn home under her feet in twelve ticks (the right one beside the giant arm that comes down there)
const KNIFE = {hit: {at: [.12, 1.36, 3.62]}, end: {at: [-1.75, 1.12, 2.95], dir: [-40, 0]}}, WAIT = {l: {up: {at: [3.65, 2.75, -.35], dir: [30, 48]}, wind: {at: [3.0, 3.45, 1.15], dir: [-14, 44], roll: 82}, ...KNIFE}, r: {up: {at: [4.25, 2.9, -.2], dir: [30, 48]}, wind: {at: [3.35, 3.35, 1.75], dir: [-14, 42], roll: 82}, ...KNIFE}};
const DRAWN = [[1.2, [-.85, 1.18, 3.3], [-12, -4], 44], [2.3, [-.95, 1.03, 2.65], [-6, -2], 22], [3.4, [-.35, .97, 1.90], [4, 1], 10], [4.5, [.50, .97, 1.42], [16, 3], 7]], BACK = {l: [[5.7, [1.26, 1.0, .98], [28, 5], 6], [7, [1.82, 1.10, .45], [40, 8], 8], [8.5, [2.15, 1.28, -.05], [50, 11], 11], [10, [2.25, 1.38, -.3], [56, 13], 14], [12, [2.2, 1.4, -.35], [58, 14], 16]], r: [[5.7, [1.32, .98, 1.0], [28, 5], 6], [7, [2.12, 1.04, .42], [40, 8], 8], [8.5, [2.85, 1.10, -.25], [50, 11], 11], [10, [3.0, 1.2, -.5], [55, 12], 13], [12, [3.05, 1.26, -.62], [56, 12], 14]]};
export const chop = (hand, H, s, ch = {}) => { const m = s === 'l' ? 1 : -1, k = 'gh_' + s; return [...but(B, 0, 999)(hand(H, s, {...WAIT[s], ...ch})).map(f => cx => f(cx).filter(([t]) => cx.at(t) <= cx.at(H) + 1)), cx => [[1.8, {[k + '_is']: 'mid'}], [4, {[k + '_is']: 'open'}], ...[...DRAWN, ...BACK[s]].map(([t, a, d, r]) => [t, {[k]: {at: [a[0] * m, a[1], a[2]], dir: [d[0] * m, d[1]], roll: r}}])].map(([t, ...x]) => [cx.at(H) + t, ...x])]; };

// ---- the first blow ----
// from her right it lets go late and all at once, in all five drums alike
export const SHARP = {g_at: 7, g_dir: 5.6, g_s: 5.2, root: 7, off: 7};

// ---- the edge ----
// It leads at every hit. A blade that waits turns its flat to him instead, or he sees no more of it than a line (always 'once': a bare 'cut' holds for a tick and a half longer and the blade would be torn round)
export const edges = (right, left, top) => [[right, {g_edge: ['cut', 0, 'once']}], [right + '+4.6', {g_edge: 'down'}], ...(left ? [[left + '-4.4', {g_edge: [0, -.7, .7]}], [left + '-2.5', {g_edge: ['cut', 25, 'once']}], [left, {g_edge: ['cut', 12, 'once']}], [left + '+3.4', {g_edge: ['as', top, 50]}]] : [])];

// ---- wound up on her left ----
// The giant forearm lies over her head, not before it (the helper's pose is a block lower)
export const LEFT = {wind: {g_at: [1.10, 3.98, 1.18], g_dir: [90, 16], g_s: 4.7}};

// ---- the last blow ----
// The chop from above goes down beside her head, in line with the giant shoulder, tick by tick (the helper's draws the shaft over her face), and spent the blade lies with its flat up. It ends where the quick blow from above ends, on the player: the place of the heavy one lies half a block beside him
export const onHim = ({QUICK: {top: {hit: {g_at, g_dir, g_s}}}}) => ({g_at, g_dir, g_s});
export const fall = (blow, H, up = 0) => [...but(['g_edge'], H - .5, 999)(but(G, H - 5.2, H - .1)(blow)), ...weapon([[H - 5, [-.54, 4.74 + up, .12], [-137, 40], 3.85], [H - 4, [-.92, 4.56 + up * .8, .46], [-138, 46], 3.6], [H - 3, [-1.25, 4.14 + up * .5, .89], [-125, 58], 3.5], [H - 2, [-1.23, 3.50 + up * .2, 1.30], [-38, 60], 3.6], [H - 1, [-1.10, 2.79, 1.55], [-4, 24], 3.76]]), [H, {g_edge: ['cut', 28, 'once']}], [H + 3.8, {g_edge: [-.4, -.85, .15]}],
  // (behind a parry `p2_burst` goes on from here, whichever drum it was: the arms on her left have to stand as they do in the first drum)
  [H, {ra1: 'fold', ra2: 'fold', ra3: 'fold'}], [H - 4, {her_l: [.04, -.26, .16]}], [H, {her_l: [.23, -.43, .20]}], [H + 3, {her_l: [.45, -.50, .13]}], [H + 7, {her_l: 'auto'}]];

// ---- behind the last blow ----
// The weapon is taken home over her right side in one slow bow (the helper lets it lie four ticks longer and snatches it back in two). The armour goes with it a little past its rest and comes back, or it would stand there for ten ticks while the giant arm is still on its way
const AWAY = [[0, [-.71, 1.97, 1.73], [44, -14], 4.3], [2, [-.82, 1.99, 1.75], [47, -14], 4.3], [4, [-1.12, 2.06, 1.76], [51, -13], 4.3], [6, [-1.58, 2.17, 1.71], [55, -12], 4.3], [8, [-2.06, 2.24, 1.60], [58, -11.5], 4.25], [10, [-2.47, 2.22, 1.45], [60.5, -12], 4.2], [12, [-2.78, 2.10, 1.28], [62.5, -13.5], 4.15], [14, [-2.96, 1.95, 1.16], [64, -16], 4.13], [16, [-3.03, 1.83, 1.10], [65, -18], 4.12]];
export const settle = ({home, rest}, E) => [...but(G, 0, 999)(home('end', 18)), ...weapon(AWAY.map(([t, ...x]) => [E + t, ...x])), [E + 9, {root: [-2.2, -2.4, -1.6], off: [-.02, .08, -.05], nod: [0, -2, 0]}], [E + 17, {root: [0, 0, 0], off: [0, 0, 0], nod: [0, 0, 0]}], [E + 18, Object.fromEntries(['g_at', 'g_dir', 'g_s', 'g_go'].map(k => [k, rest(0)[1][k]]))]];

export default K => ({p2_drum2: {keys: [...hear(K, [8, 18, 23, 33]),
  ...but(['g_edge'], 52.5, 200)(but(G, 53.1, 200)(but(B, 50, 200)(K.strike('h1', 'right', {}, {loose: SHARP})))),
  // (the right hand is not held up until its own blow: it sinks with this one, for the giant arm comes down there)
  [54.3, {gh_r: {at: [-2.8, 1.25, -.68], dir: [-42, 14], roll: 16}}],
  ...chop(K.hand, 'h2', 'l'), ...chop(K.hand, 'h3', 'r'),
  ...but(B, 0, 77)(but(G, 0, 69.4)(but(G, 88.1, 200)(fall(K.strike('h4', 'top', {hit: onHim(K)}, {from: 57, up: 70}), 78)))),
  // the weapon meanwhile: spent it lies low before her knees until the left hand has fallen past it, then it goes up on her left and over her head behind both hands
  ...weapon([[55.5, [.45, 1.66, 1.34], [62, -7], 4.7], [57, [.58, 1.50, 1.42], [82, -5], 4.6], [59.9, [.54, 1.48, 1.50], [90, -2], 4.5], [61.5, [.44, 1.56, 1.56], [92, 0], 4.45], [62.8, [.02, 2.15, 1.66], [93, 13], 4.35], [64.1, [-.42, 3.0, 1.58], [91, 36], 4.25], [65.5, [-.70, 3.85, 1.2], [100, 63], 4.1], [67, [-.55, 4.35, .95], [-168, 72], 4], [68.6, [-.50, 4.66, .45], [-141, 52], 4]]),
  ...edges('h1'), [61.5, {g_edge: 'down'}], [69, {g_edge: ['as', 'h4', 50]}],
  [63.5, {g_el: 'auto'}], [67, {g_el: [-1, -.35, .35]}], [73.5, {g_el: [-1, -.35, .35]}], [77, {g_el: 'auto'}],
  ...sway([[52, [7, 6, 3], [.06, -.05, .14]], [54.5, [10, 3, 5], [.11, -.05, .04]], [57.5, [9.5, -3.5, 5], [.11, .05, -.11]], [62.2, [-5, 6, -3.5], [-.05, -.05, .15]], [65, [-6.5, 0, -4], [-.07, .02, -.02]], [67.2, [.5, 2, .5], [.01, .01, .05]], [69.5, [-1, -4, -1], [-.01, .06, -.12]], [72, [-5, -9, -4], [-.06, .13, -.24]]]),
  ...[[60, [.04, -.20, .50]], [62.5, [-.12, .05, .50]], [65, [-.32, .38, .34]], [67.5, [-.42, .58, .14]], [70, 'auto'], [72.5, 'auto'], [74.5, [-.38, .50, .24]], [76, [-.30, .22, .46]], [78, [-.20, -.12, .54]], [80, 'auto']].map(([t, her_r]) => [t, {her_r}]),
  ...settle(K, 88)]}});
