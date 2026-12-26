// The first drum: three beats (8 · 20 · 32), then the same three as blows of the glaive: from her right, back from her left, from above (what the five drums have in common stands in p2_drum2.mjs)
import {G, but, listen, settle, weapon, wider} from './p2_drum2.mjs';
export default K => {
  const hands = (t, l, r) => [t, Object.fromEntries([['gh_l', l], ['gh_r', r]].map(([k, [at, dir, roll]]) => [k, {at, dir, roll}]))];
  // (the second stick goes back up behind its beat, or it stands for twelve ticks where it has sprung to)
  return {p2_drum1: {keys: [...listen(K, [8, 20, 32]), [28, wider({ra2: 'raised'}), {stop: true}],
    ...but(['g_edge', 'gh_l', 'gh_r'], 0, 999)(but(G, 68.3, 79.9)(but(G, 90, 999)(K.flow([
      ['h1', 'right', {end: {g_at: [.55, 2.20, 1.55], g_dir: [62, -4], g_s: 4.8, root: [9, 4, 6.5], off: [.10, -.05, .08]}}],
      ['h2', 'left', {wind: {g_at: [1.10, 3.98, 1.18], g_dir: [90, 16], g_s: 4.7, root: [9, -4, 6]}, hit: {root: [-3, 6, -2]}, end: {g_at: [-2.38, 2.20, 1.72], g_dir: [-76, 3], g_s: 4.5, root: [-9, 4, -6.5], off: [-.10, -.05, .08]}}],
      ['h3', 'top']], {first: {loose: {g_at: 5.6, g_dir: 5.2, g_s: 5, root: 6, off: 6}}})))),
    // from her left blow the blade runs out straight up on her right, before the pauldron, slower and slower, and hangs over the head for two ticks. Then the chop, tick by tick
    ...weapon([[68.5, [-1.52, 1.97, 1.67], [-13, -7], 4.5], [69, [-1.90, 2.0, 1.79], [-38, -5], 4.76], [70, [-2.36, 2.21, 1.78], [-69, 3.5], 4.56], [71, [-2.59, 2.80, 1.61], [-91.5, 20.5], 4.29], [72, [-2.39, 3.57, 1.40], [-110, 38], 4.03], [73, [-1.95, 4.17, 1.12], [-128, 49], 3.82], [74, [-1.57, 4.49, .82], [-141.5, 52.5], 3.69], [75, [-1.35, 4.57, .57], [-149, 51], 3.62],
      [76, [-1.30, 4.53, .46], [-149, 49], 3.6], [77, [-1.30, 4.14, .84], [-.40, .84, -.30], 3.5], [78, [-1.24, 3.50, 1.28], [-.32, .89, .33], 3.6], [79, [-1.05, 2.79, 1.59], [-.12, .455, .88], 3.84]]),
    ['h1-6', {g_edge: [-.4, -.5, .45]}], ['h1-2.5', {g_edge: ['cut', -25, 'once']}], ['h1', {g_edge: ['cut', -18, 'once']}], ['h1+3.4', {g_edge: 'down'}], ['h2-4.4', {g_edge: [0, -.7, .7]}], ['h2-2.5', {g_edge: ['cut', 25, 'once']}], ['h2', {g_edge: ['cut', 12, 'once']}], ['h2+3.4', {g_edge: ['as', 'h3', 50]}], ['h3', {g_edge: ['cut', 28, 'once']}], ['h3+3.3', {g_edge: [-.4, -.85, .15]}],
    // the great hands beat along: they sink behind every beat and float up again, the right one a tick later and less, for the giant arm lies over it. In the blows they keep the balance against the armour
    ...[[10, [1.80, 1.02, .13], [35, 9], 19], [15.5, [1.86, 1.27, .02], [37, 20], 5], [22, [1.93, 1.11, .06], [39, 10], 15], [27.5, [2.02, 1.39, -.05], [42, 21], 0], [34, [2.07, 1.18, .0], [44, 11], 10], [40, [2.13, 1.46, -.10], [47, 20], -5]].map(([t, at, dir, roll]) => [t, {gh_l: {at, dir, roll}}]),
    ...[[11, [-1.68, .92, .73], [-21, 5], 17], [16.5, [-1.80, 1.04, .50], [-27, 12], 10], [23, [-1.95, .90, .37], [-31, 3], 23], [28.5, [-2.13, 1.03, .10], [-37, 8], 19], [35, [-2.28, .90, -.03], [-41, 0], 31], [41, [-2.41, 1.07, -.25], [-43, 5], 27]].map(([t, at, dir, roll]) => [t, {gh_r: {at, dir, roll}}]),
    hands('h1-9', [[2.15, 1.36, -.10], [48, 16], 0], [[-2.45, 1.05, -.30], [-44, 2], 32]), hands('h1-5', [[2.15, 1.36, -.10], [48, 16], 0], [[-2.45, 1.05, -.30], [-44, 2], 32]), hands('h1+2.5', [[1.95, 1.02, .30], [34, 4], 30], [[-2.75, 1.42, -.45], [-54, 16], 2]), hands('h2+2.5', [[2.45, 1.44, -.20], [58, 16], 0], [[-2.40, 1.04, -.10], [-38, 4], 30]),
    hands('h3-4.5', [[2.35, 1.50, -.25], [54, 18], -4], [[-2.65, 1.48, -.50], [-52, 18], -2]), hands('h3', [[2.38, 1.55, -.36], [60, 14], 8], [[-3.0, 1.24, -.58], [-55, 11], 13]), hands('h3+4.5', [[2.0, .94, .22], [40, 3], 25], [[-2.5, .94, -.08], [-42, 3], 27]), hands('h3+9', [[1.95, 1.0, .20], [38, 6], 22], [[-2.45, .98, 0], [-40, 6], 24]),
    ...settle(K, 90),
    // (on the way home the armour goes on a little past its rest and comes back with the weapon, not before it)
    ['end+9', {root: [-2.4, -2.2, -1.8], off: [-.03, .07, -.05], nod: [0, -2, 0]}], ['end+17', {root: [0, 0, 0], off: [0, 0, 0], nod: [0, 0, 0]}]]}};
};
