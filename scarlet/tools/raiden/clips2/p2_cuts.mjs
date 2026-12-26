// Four quick cuts: from her right, back from her left, from her right again, then from above. Seven ticks lie between two of them and nothing is wound up: the end of the one is the wind-up of the next
// the ways the helpers do not know: [ticks from an event, place of the fist, where the blade points, how far the shaft is pushed out of the hand]
const by = (e, L) => L.map(([t, at, dir, s]) => [`${e}${t < 0 ? '' : '+'}${t}`, {g_at: at, g_dir: dir, g_s: s, g_go: 0}, {lead: 0}]), way = k => /^g_(at|dir|s)$/.test(k), G = (s, at, dir, roll) => ({['gh_' + s]: {at, dir, roll}});
// how the armour is thrown about: [ticks from an event, root, off]. Without a lead: a key that came earlier would lie in the blow before it
const sway = (e, L) => L.map(([t, root, off]) => [`${e}+${t}`, {root, off}, {lead: 0}]);
// a helper without what is written here by hand
const but = (h, f) => [cx => h[0](cx).flatMap(([t, c, o]) => { const T = cx.at(t), d = Object.fromEntries(Object.entries(c).filter(([k]) => !f(k, T, cx))); return Object.keys(d).length ? [[t, d, o]] : []; })];
// home behind a chop: the fist draws the blade after it, low before the player and off to her right, in one slow bow. The armour goes on a little past its rest and comes back with the weapon, not before it (p2_clap goes home the same way)
export const homeward = home => [...by('end', [[1, [-.80, 2.01, 1.73], [45, -13.4], 4.26], [2, [-.98, 2.06, 1.72], [46, -13], 4.25], [4, [-1.45, 2.17, 1.66], [50, -11.5], 4.2], [6, [-2.0, 2.24, 1.56], [55, -11.5], 4.15], [8, [-2.48, 2.20, 1.42], [59, -13], 4.12], [10, [-2.81, 2.06, 1.26], [62, -15], 4.12], [12, [-2.98, 1.90, 1.14], [64, -17.5], 4.12], [14, [-3.05, 1.79, 1.08], [65, -19], 4.12]]), ['end+7.5', {root: [-2.4, -2.2, -1.8], off: [-.03, .07, -.05], nod: [0, -2, 0]}], ['end+15.5', {root: [0, 0, 0], off: [0, 0, 0], nod: [0, 0, 0]}], ...but(home('end', 15), way)];
export default ({strike, home, QUICK: {top: {hit}}}) => {
  return {p2_cuts: {keys: [
    // out of the rest: her right shoulder first, then the fist rises and the blade hangs from it, drawn under it to her right and up behind
    ...by('h1', [[-14.8, [-3.12, 2.12, 1.10], [58, -23], 3.85], [-13.6, [-3.22, 2.64, 1.12], [40, -34], 3.55], [-12.4, [-3.32, 3.16, 1.06], [2, -50], 3.4], [-11.2, [-3.40, 3.62, .92], [-52, -40], 3.5], [-10, [-3.40, 3.95, .74], [-84, -8], 3.9], [-8.8, [-3.36, 4.16, .60], [-108, 24], 4.4]]),
    [2.5, {chest: [-12, 0, 0]}], [8, {chest: [-3, 0, 0]}], ['h1+.5', {chest: [7, 0, 0]}],
    ...but(strike('h1', 'right', {}, {up: 'h1-7.5', loose: {g_at: 5.6, g_dir: 5.2, g_s: 5, root: 6, off: 6}}), (k, t, cx) => t > cx.at('h1') + .01 || k === 'g_edge' || k.startsWith('gh_') || way(k) && t < 8.4),
    // from here on the blade runs through, turns over in a small loop at the side and comes back: slow in the loop, fastest at the hit. At her left the wrist does most of it: the fist stays before her chest, for the forearm would cover her face.
    // At her right it rises with the blade and the shaft slides back through it: the blade stands up beside the pauldron there, so that he sees it even when she is on the left of the picture. For the cut the shaft slides out again, its other end sweeps past her
    ...by('h1', [[1, [-.27, 1.85, 1.46], [37, -8], 4.6], [2, [.05, 1.83, 1.60], [62, -1], 4.45], [3, [.17, 1.86, 1.62], [79, 13], 4.35], [4, [.12, 1.91, 1.58], [85, 25], 4.3], [5, [-.11, 1.95, 1.54], [76, 27], 4.35], [6, [-.57, 1.95, 1.54], [52, 12], 4.45]]),
    ...by('h2', [[0, [-1.18, 1.92, 1.58], [12, -9], 4.5], [1, [-1.90, 1.95, 1.71], [-39, -5], 4.7], [2, [-2.16, 2.12, 1.66], [-67, 10], 4.4], [3, [-2.22, 2.38, 1.54], [-83, 27], 4.15], [4, [-2.18, 2.58, 1.45], [-89, 38], 4.0], [5, [-2.04, 2.54, 1.45], [-80, 37], 4.05], [6, [-1.84, 2.23, 1.60], [-47, 14], 4.5]]),
    // the third one is not caught: the blade goes on, up on her left and over her head. It is drawn in on the way, so that it is up there soon (its star), and hangs above her right shoulder for a breath.
    // Then the fist sinks first and the blade comes over after it, faster with every tick
    ...by('h3', [[0, [-.98, 1.95, 1.42], [2, -9], 4.55], [1, [-.56, 2.20, 1.54], [46, 16], 4.25], [2, [-.62, 3.02, 1.50], [70, 56], 3.75], [3, [-.89, 3.71, 1.14], [.08, .94, -.33], 3.46], [4, [-1.04, 3.91, .90], [-.05, .88, -.47], 3.42], [5, [-1.12, 3.92, .83], [-.13, .87, -.475], 3.42], [6, [-1.17, 3.70, 1.07], [-.20, .965, -.17], 3.5]]),
    ...by('h4', [[-2, [-1.16, 3.32, 1.36], [-.18, .90, .395], 3.62], [-1, [-1.08, 2.80, 1.55], [-.06, .48, .875], 3.85]]),
    ...but(strike('h4', 'top', {hit}), (k, t, cx) => t < cx.at('h4') - .01 || t < cx.at('h4') + .3 && /^(root|off)$/.test(k) || t > cx.at('end') + .2 && way(k) || k === 'g_edge' || /^(gh_|ra)/.test(k)), ['h4', {root: hit.root, off: hit.off}, {lead: 1}], ['h4+5', {ra1: 'fold', ra2: 'fold', ra3: 'fold'}],
    // up there the pauldron leans out of the way of the shaft, and the elbow is drawn in for the chop. At the hit it is free again: p2_top_open goes on from there
    ['h3+1.4', {g_sode: [0, 0]}], ['h3+3', {g_sode: [10, 0]}], ['h4-4', {g_sode: [10, 0]}], ['h4-1', {g_sode: [0, 0]}], ['h4-5', {g_el: 'auto'}], ['h4-2', {g_el: [-.79, -.58, -.29]}], ['h4-1', {g_el: [-.76, -.52, -.46]}], ['h4', {g_el: 'auto'}],
    // the armour goes after the blade by two ticks and leans into every blow
    ...sway('h1', [[1.6, [9.5, 3, 5], [.10, -.05, .06]], [3.4, [7.5, -2, 4], [.08, .04, -.08]], [5.6, [-3, 6, -2], [-.04, -.04, .12]]]),
    ...sway('h2', [[1.6, [-9.5, 3, -5], [-.10, -.05, .06]], [3.4, [-7.5, -2, -4], [-.08, .04, -.08]], [5.6, [3, 6, 2], [.04, -.04, .12]]]),
    ...sway('h3', [[1.4, [9, 3, 5], [.10, -.03, .06]], [4, [-3, -7, -2], [-.03, .10, -.18]]]),
    // she goes before it: her hips give way to the side, then her shoulders turn. The fist stays near to her, so her chest would turn too little by itself: here it is turned further and held a tick beyond every cut, bent over two ticks before the hit and upright again behind it
    ['h1', {hip: [0, 0, 0]}], ['h1+3', {hip: [0, -4, 0]}], ['h2-2', {hip: [0, 0, -5]}], ['h2+.5', {hip: [0, 1, 0]}], ['h2+3', {hip: [0, -4, 0]}], ['h3-2', {hip: [0, 0, 5]}], ['h3+1.5', {hip: [0, 2, 0]}], ['h4-3.5', {hip: [0, -4, 0]}], ['h4', {hip: [0, 0, 0]}],
    ['h1+3', {chest: [2, -6, 0]}], ['h2-1.5', {chest: [-4, 5, 0]}], ['h2+.5', {chest: [-6, 1, 0]}], ['h2+3', {chest: [1, -6, 0]}], ['h3-1.5', {chest: [12, 5, 0]}], ['h3-.5', {chest: [14, 2, 0]}], ['h3+1', {chest: [20, 0, 0]}], ['h3+4', {chest: [-6, 0, 0]}], ['h4-1.5', {chest: [0, 0, 0]}],
    ['h1+3.5', {nod: [0, -2, 0]}], ['h2-.5', {nod: [0, 5, 0]}], ['h2+3.5', {nod: [0, -2, 0]}], ['h3-.5', {nod: [0, 5, 0]}], ['h4-5', {nod: [0, -3, 0]}], ['h4-.5', {nod: [0, 6, 0]}],
    // behind the third cut her arm goes up beside her head, not across her face
    ['h3-2', {her_r: 'auto'}], ['h3+.2', {her_r: [.02, -.18, .47]}], ['h3+3', {her_r: [-.52, .36, .30]}], ['h4-3.6', {her_r: [-.54, .42, .14]}], ['h4-1', {her_r: 'auto'}],
    // in the loops the wrist turns the edge over below the shaft: he sees the flat of the blade nearly all the time
    ['h1-6', {g_edge: [-.4, -.5, .45]}], ['h1-2.5', {g_edge: ['cut', -25, 'once']}], ['h1', {g_edge: ['cut', -18, 'once']}], ['h1+2.7', {g_edge: 'down'}], ['h2', {g_edge: ['cut', 12, 'once']}],
    ['h2+2.7', {g_edge: 'down'}], ['h3', {g_edge: ['cut', -18, 'once']}], ['h3+4.5', {g_edge: ['as', 'h4', 50]}], ['h4', {g_edge: ['cut', 30, 'once']}], ['h4+3.3', {g_edge: [-.4, -.85, .15]}],
    // the great hands hang low at her sides and keep the balance: when the armour swings to one side they are left behind on the other
    [5, {...G('l', [2.05, 1.18, .05], [44, 14], 4), ...G('r', [-2.35, .98, -.15], [-40, 2], 30)}], ['h1-5', {...G('l', [2.15, 1.36, -.10], [48, 16], 0), ...G('r', [-2.45, 1.05, -.30], [-44, 2], 32)}],
    ['h1+2.5', {...G('l', [1.95, 1.02, .30], [34, 4], 30), ...G('r', [-2.75, 1.42, -.45], [-54, 16], 2)}], ['h2+2.5', {...G('l', [2.45, 1.44, -.20], [58, 16], 0), ...G('r', [-2.40, 1.04, -.10], [-38, 4], 30)}],
    ['h3+1.5', {...G('l', [2.0, 1.04, .30], [36, 4], 28), ...G('r', [-2.75, 1.40, -.45], [-54, 16], 4)}], ['h4-4.5', {...G('l', [2.35, 1.50, -.25], [54, 18], -4), ...G('r', [-2.65, 1.48, -.50], [-52, 18], -2)}],
    ['h4+2.5', {...G('l', [2.0, .92, .25], [38, 2], 26), ...G('r', [-2.45, .92, -.05], [-40, 2], 28)}], ['h4+8', {...G('l', [1.95, 1.0, .20], [38, 6], 22), ...G('r', [-2.45, .98, 0], [-40, 6], 24)}],
    ...homeward(home)]},
  };
};
