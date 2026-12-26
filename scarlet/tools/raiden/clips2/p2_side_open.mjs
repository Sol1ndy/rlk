// The sweep from the side has met his blade (it begins in the tick of that hit). The glaive flies back the way it came, out to her right and past her; its weight tears the arm along and the arm the whole ring, so that she shows him her left side and her back.
// There it falls, the tip almost into the water, and swings: the armour hangs on it, turned away, breathing hard, her head down. She looks for him again at 27; from 33 on she gathers the weapon: the fist goes up, the blade hangs under it and is drawn home low over the water, while the armour turns back.
//   (the tip stays low, under .8 over the water, and well short of him: lifted high and laid down before him the same way home looks like a blow)
//   early 0, lead 0: the blow comes from outside, so neither she nor the weight may go before it; getting up is her own again
export default ({home}) => ({
  p2_side_open: {from: ['p2_blinks', 'h3'], lead: {root: 0, off: 0, g_at: 0}, early: [[0, 0], [4, -1.3], [9, 0], [16, 2.5]], start: {chest: [-1.95, -.38, -.44]}, keys: [
    // the blade first, the fist behind it, then both are spent and sink; what is left is a slow swing
    [.8, {g_dir: [-14, -3], g_at: [-.98, 2.00, 1.38], g_go: 0}], [2, {g_dir: [-46, 8], g_at: [-1.68, 2.16, 1.26]}], [3.4, {g_dir: [-78, 14], g_at: [-2.50, 2.28, .94]}], [5, {g_dir: [-100, 11], g_at: [-2.96, 2.20, .48]}], [7, {g_dir: [-113, 1], g_at: [-3.16, 1.94, .02]}],
    [9.6, {g_dir: [-117, -11], g_at: [-3.24, 1.62, -.14]}], [11.4, {g_dir: [-115, -8], g_at: [-3.22, 1.72, -.12]}], [16.5, {g_dir: [-96, -11.5], g_at: [-3.18, 1.64, .02]}], [23.5, {g_dir: [-106, -9.5], g_at: [-3.22, 1.72, -.08]}], [29, {g_dir: [-90, -12], g_at: [-3.18, 1.66, .04]}],
    [2, {g_s: 4.7}], [9, {g_s: 4.75}], [.8, {g_edge: 'keep'}], [9, {g_edge: 'down'}], [30, {g_edge: 'down'}], [1.2, {g_el: 'auto'}], [2.8, {g_el: [-1, -.6, .3]}], [7, {g_el: 'auto'}],
    // the armour is dragged round, leans away from him, drops on the end of the arm and sways there
    [1.6, {root: [6.6, 7, 2], off: [.04, -.02, .26]}], [6, {root: [-18.5, -7, -8], off: [-.22, .06, -.16]}], [9.4, {root: [-32, -6, -10], off: [-.36, -.04, -.28]}], [12.4, {root: [-28, 3, -6.5], off: [-.33, -.17, -.22]}], [16.5, {root: [-30.5, 1, -8], off: [-.35, -.13, -.24]}],
    [23, {root: [-27.5, 3.5, -6], off: [-.32, -.17, -.22]}], [30, {root: [-29, 0, -7], off: [-.33, -.10, -.24]}], [36, {root: [-17, -3, -4], off: [-.18, .02, -.14]}], [39.5, {root: [-7, -2, -1.6], off: [-.08, .04, -.05]}], [43, {root: [.6, .8, .4], off: [.01, .02, .02]}],
    [1.4, {ring: 0}], [3, {ring: -5}], [5, {ring: 3.4}], [7.4, {ring: -1.4}], [10, {ring: 0}],
    // her own body: the arm is pulled out of her shoulder, the head whips after it and drops
    [3.8, {chest: [9, 0, 2]}], [10, {chest: [0, 0, 0]}], [5.2, {her_r: [-.42, -.10, .42], nod: [4, 2, -3]}], [8.8, {her_r: [-.67, -.09, .10], nod: [4, -5, -8]}], [12, {her_r: [-.62, -.34, .02], nod: [-4, 24, -6], look: .15}], [18, {nod: [-6, 18, -5]}], [23.5, {nod: [-3, 24, -6], look: .15}], [28, {look: 1, nod: [0, 0, 0]}], [31, {her_r: [-.60, -.32, .06]}],
    [7, {her_l: [.36, -.24, .40]}], [11, {her_l: [.42, -.44, .20]}], [16, {her_l: [.42, -.50, .10]}], [24, {her_l: [.42, -.48, .20]}], [36, {her_l: 'auto'}],
    // the great hands are flung out by the turn and sink
    [3.6, {gh_l: {at: [2.75, 1.45, .10], dir: [52, 16], roll: 40}, gh_r: {at: [-2.15, 1.06, 1.10], dir: [-22, 8], roll: 30}}], [9, {gh_l: {at: [2.85, .80, .30], dir: [56, 0], roll: 8}}], [10, {gh_r: {at: [-2.10, .84, 1.15], dir: [-14, 0], roll: 6}}],
    [12, {gh_l: {at: [2.80, .84, .30], dir: [55, 2], roll: 12}}], [13, {gh_r: {at: [-2.12, .84, 1.12], dir: [-15, 2], roll: 10}}], [30, {gh_l: {at: [2.75, .82, .35], dir: [52, 1], roll: 10}}], [31, {gh_r: {at: [-2.14, .74, 1.05], dir: [-17, -1], roll: 10}}],
    // the thin arms stay behind, are whipped wide and wilt from the forearm on
    [4, {ra1: {at: [1.70, 5.45, .50], el: [.42, .40, -.81]}, ra2: {at: [2.62, 4.45, .66], el: [.56, .20, -.80]}, ra3: {at: [2.58, 3.00, .80], el: [.72, -.08, -.69]}}],
    [7, {ra1: {at: [2.58, 4.98, -.52], el: [-.40, .60, -.69]}, ra2: {at: [3.26, 3.36, -.18], el: [.34, .74, -.36]}, ra3: {at: [2.90, 2.00, .20], el: [.55, .40, -.50]}}],
    [12, {ra1: {at: [2.52, 4.22, .34], el: [-.30, .88, -.36]}}], [12.6, {ra2: {at: [2.80, 2.46, .66], el: [.34, .84, -.42]}}], [13.2, {ra3: {at: [2.24, 1.36, .62], el: [.68, .58, -.45]}}],
    [20, {ra1: {at: [2.60, 4.66, .16], el: [-.42, .82, -.38]}, ra2: {at: [3.02, 2.90, .56], el: [.24, .82, -.52]}, ra3: {at: [2.48, 1.62, .60], el: [.61, .55, -.57]}}],
    [29, {ra1: {at: [2.56, 4.36, .28], el: [-.33, .86, -.36]}, ra2: {at: [2.90, 2.62, .60], el: [.31, .84, -.45]}, ra3: {at: [2.36, 1.46, .60], el: [.65, .59, -.48]}}], [42, {ra1: 'fan'}], [43, {ra2: 'fan'}], [44, {ra3: 'fan'}],
    [33, {g_dir: [-74, -19], g_at: [-3.24, 2.14, .36], g_s: 4.25}], [35.5, {g_dir: [-52, -33], g_at: [-3.30, 2.64, .70], g_s: 3.7}], [38, {g_dir: [-18, -43], g_at: [-3.28, 2.95, .92], g_s: 3.45}], [40.5, {g_dir: [19, -40], g_at: [-3.20, 2.80, 1.02], g_s: 3.5}], [43, {g_dir: [47, -27], g_at: [-3.11, 2.29, 1.06], g_s: 3.8}],
    ...home(33, 13),
  ]},
});
