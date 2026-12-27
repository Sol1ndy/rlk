// p3_rift_open: his guard has caught the arm that came out over him, and it draws her after it: up into her own vortex, the disc first, and out of another one before him, the head first. She falls on her hands and knees across his way, the disc and the sword into the water behind her
export default ({VORTEX, add}) => {
  const L0 = {lead: 0}, st = {stop: true}, D = Math.PI / 180;
  // bent over to where she is turned: her back leans by a degrees that way
  const bow = (yaw, a) => [yaw, a * Math.cos(yaw * D), a * Math.sin(yaw * D)];
  // what is in a vortex has no size: a group of parts, one tick after the other
  const GROUP = {top: ['head', 'arm_r', 'fore_r', 'arm_l', 'fore_l', 'so_l', 'so_r'], chest: ['torso', 'braid'], hips: ['pelvis', 'tl_l', 'tl_r'], thighs: ['thigh_r', 'thigh_l'], shins: ['shin_r', 'shin_l'], disc: ['yoke', 'disc_a', 'disc_b'], arms: ['pa2_up', 'pa2_fo', 'pa2_ha', 'pa3_up', 'pa3_fo', 'pa3_ha'], a1: ['pa1_up', 'pa1_fo', 'pa1_ha']};
  const size = (g, t, ...L) => L.map((v, i) => [t + i, Object.fromEntries(GROUP[g].map(k => [`size.${k}`, v])), st]);
  // the fall: [tick, height, hips beside the feet, turned, bent (hips, chest)]
  const fall = (...L) => L.map(([t, air, off, yaw, a, b]) => [t, {air, off, hip: bow(yaw, a), chest: bow(yaw, b).map((x, i) => i ? x : 0)}, L0]), hand = at => ({a1: ['palm', {at, look: [-.9, -.3, .1], fingers: [.3, -.9, .3], el: [.7, .7, 0], fist: 1}]});
  return {p3_rift_open: {
    from: ['p3_rift', 'h3'], cuts: [4], alone: true, raw: true, far: true, push: 0, dig: [[10, 53, .2]], ok: [[47, 52, 'a3 in floor']],
    feet: [['l', 0, 2.8, [.14, -.22, 6], {lift: .02}], ['r', 0, 2.8, [-.16, -.30, -6], {lift: .02}], ['l', 3, 4, [.15, -1.02, 6], {lift: 0}], ['r', 3, 4, [-.15, -1.10, -6], {lift: 0}],
      ['l', 4, 10.2, [-.563, -.147, 86], {lift: .66, late: 1.05, via: [-.10, .04]}], ['r', 4, 11, [-.665, .201, 74], {lift: .78, late: 1.15, via: [-.14, .06]}], ['r', 49, 55, 'rest', {lift: .08}], ['l', 52.5, 58.5, 'rest', {lift: .08}]],
    keys: [
      // up: the arm draws the disc into the vortex, the disc draws her
      [1, {air: .45}, L0], [2, {air: 1.5}, L0], [3, {air: 2.7}, L0], [2, {hip: [0, -8, 0], chest: [0, -14, 0], low: -.03, nod: [0, -20, 0], r: [-.34, -.50, -.06], l: [.34, -.50, -.06]}, L0],
      [.5, {disc_pin: 1}, st], [0, {disc_at: [0, 2.5, -.94], disc: [0, 0, 0]}], [1, {disc_at: [0, 3.2, -.72], disc: [0, 12, 0]}, L0], [2, {disc_at: [-.04, 4.05, -.5], disc: [0, 20, 0]}, L0], [3, {disc_at: [-.05, 4.4, -.1], disc: [0, 40, 0]}, L0],
      [1, {a1: ['palm', {at: add(VORTEX.a1, [0, .9, .9]), look: [1, 0, 0], fingers: [0, .7, .7], fist: 1}]}], [3, {a1: ['palm', {at: add(VORTEX.a1, [0, -.6, 1.3]), look: [1, 0, 0], fingers: [0, -.5, .8], fist: 1}]}], [1, {'size.pa1_up': [1, .53, 1]}, st], ...size('a1', 2, 0),
      ...size('disc', 1, .85, .35, 0), ...size('arms', 1, 1, 0), ...size('top', 1, 1, .8, 0), ...size('chest', 1, 1, .8, 0), ...size('hips', 1, 1, .9, 0), ...size('thighs', 2, 1, 0), ...size('shins', 2, 1, 0),
      // out: the head first
      [4, {low: .36}, L0], ...fall([4, 1.77, [0, .35], 0, 86, 2], [5, 1.75, [.08, .57], 4, 92, 2], [6, 1.63, [.23, .64], 14, 98, 4], [7, 1.37, [.37, .51], 30, 104, 6], [8, .98, [.45, .29], 48, 104, 8], [9, .52, [.45, .13], 65, 92, 8], [10, .11, [.40, .08], 76, 76, 4], [11, 0, [.39, .07], 80, 65, 6], [12.5, 0, [.39, .07], 82, 64, 14], [15, 0, [.39, .07], 80, 60, 8]), [12.5, {low: .38}, L0], [15, {low: .355}, L0],
      ...size('top', 4, 0, 1), ...size('chest', 4, 0, .5, 1), ...size('hips', 5, 0, .7, 1), ...size('thighs', 5, 0, .3, 1), ...size('shins', 6, 0, .5, 1), ...size('disc', 5, 0, .15, .5, .9, 1), ...size('arms', 7, 0, 1), ...size('a1', 7, 0, 1),
      [4, {r: [-.22, .44, .22], l: [.22, .44, .22], nod: [0, -30, 0], look: 0}, L0], [7, {r: [-.24, .40, .34], l: [.26, .36, .38], nod: [0, -26, 0]}, L0], [9, {r: {clip: [.40, .20, .50]}, l: {clip: [.48, .16, -.02]}, nod: [0, -10, 0]}, L0], [10, {r: {clip: [.457, .04, .505]}, l: {clip: [.51, .04, -.054]}}, L0], [12.5, {nod: [0, 34, 0]}, L0], [16, {nod: [0, 24, 0]}, L0],
      // the disc comes after her, falls behind her and sinks in up to its middle
      [4, {disc_at: [0, 2.4, -.10], disc: [0, 30, 0]}, L0], [6, {disc_at: [0, 2.45, -.20], disc: [4, 20, 0]}, L0], [7, {disc_at: [.04, 2.36, -.40], disc: [0, 8, 2]}, L0], [8, {disc_at: [.08, 2.02, -.58], disc: [-2, -2, 4]}, L0], [9, {disc_at: [.12, 1.56, -.70], disc: [2, -8, 4]}, L0], [10, {disc_at: [.14, 1.18, -.78], disc: [6, -10, 0]}, L0], [11.5, {disc_at: [.15, .96, -.88], disc: [9, -16, -8]}, L0], [14, {disc_at: [.15, 1.12, -.90], disc: [7, -20, -5]}, L0], [17.5, {disc_at: [.15, 1.05, -.89], disc: [8, -16, -6]}, L0],
      // the sword flies out of her hand and falls flat beside her, and the hand that had it after it
      [4, {at: [-.10, .60, -.2], dir: [-70, 12]}, L0], [5, {at: [-.40, .70, .05], dir: [-76, 14]}, L0], [6, {at: [-1.02, 1.02, .10], dir: [-84, 12]}, L0], [7, {at: [-1.52, 1.08, 0], dir: [-93, 7]}, L0], [8, {at: [-1.88, .98, -.16], dir: [-100, 2]}, L0], [9, {at: [-1.99, .77, -.28], dir: [-105, -3]}, L0], [10, {at: [-2.00, .42, -.36], dir: [-107, -4]}, L0], [11, {at: [-1.96, .20, -.38], dir: [-108, 1]}, L0], [12.5, {at: [-1.95, .26, -.40], dir: [-108, -1]}, L0], [14, {at: [-1.95, .16, -.40], dir: [-108, 0]}, L0],
      [5, {'size.blade': 0}, st], [6, {'size.blade': [1, .5, 1]}, st], [7, {'size.blade': 1}, st],
      [4, hand([.9, 2.2, 1.3])], [6, hand([1.3, 2.6, .8])], [8, hand([1.5, 2.3, 0])], [10, hand([1.64, 1.45, -.56])], [12, hand([1.60, .19, -.24])], [13.5, hand([1.60, .34, -.09])], [15.5, hand([1.62, .17, -.05])], [47, hand([1.62, .17, -.05])], [4, {a2: 'lie'}],
      // she breathes
      [20, {hip: bow(80, 58), chest: [0, 1, 4], low: .345, nod: [0, 20, 0]}], [28, {hip: bow(80, 61), chest: [0, 2, 10], low: .36, nod: [0, 27, 0]}], [37, {hip: bow(80, 58), chest: [0, 1, 5], low: .345, nod: [0, 21, 0]}], [45, {hip: bow(80, 61), chest: [0, 2, 10], low: .36, nod: [0, 26, 0]}],
      // the disc rises out of the water first, a3 with it to the handle (its elbow lay under the water: `ok`), and she gets up under them
      [47, {disc_at: 'keep', disc: 'keep'}, L0], [50, {disc_at: [.13, 1.28, -1.04], disc: [7, -14, -3]}, L0], [52, {disc_at: [.10, 1.66, -1.0], disc: [6, -8, 0]}, L0], [55, {disc_at: [.04, 2.24, -.84], disc: [4, -3, 0]}, L0], [58, {disc_at: [0, 2.57, -.83], disc: [0, 1, 0]}, L0], [52, {disc_pin: 1}, st], [58.5, {disc_pin: 0}, st],
      [48, {el_a3: 'auto'}, st], [51, {el_a3: [.5, -1, -.3]}, st], [59, {el_a3: [.5, -1, -.3]}, st], [52, {in: [['a3', -.6]]}], [58, {in: [['a3', 0, undefined, {slide: [53, 58]}]]}], [51.5, {at: 'keep', dir: 'keep'}, L0], [54, {at: [-1.80, .52, -.20], dir: [-104, 14]}, L0], [57, {at: [-1.66, 1.24, .06], dir: [-80, 58]}, L0],
      [52.5, {a1: ['road', {at: [1.62, 1.35, -.32], el: [.5, 1, 0]}]}], [58, {a1: 'lie'}],
      [49, {l: 'keep', r: 'keep', hip: bow(80, 60)}, L0], [52, {hip: bow(56, 47), chest: [0, 4, 4], low: .32, off: [.30, .06], nod: [0, 0, 0], look: .4}, L0], [55, {hip: bow(30, 25), chest: [0, 6, 2], low: .20, off: [.10, .04], look: 1}, L0], [52, {r: [-.30, -.40, .34], l: [.34, -.38, .30]}, L0],
    ]}};
};
