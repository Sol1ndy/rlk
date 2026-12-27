// p3_grog: groggy. She kneels on one knee where she has stood and hangs on the sword, whose blade stands in the water at her right; the disc leans over her, and all three black arms hang before her, two of them down to the water. Two breaths in the loop:
// shoulders, head and disc rise and sink, the second time further than the first, and the arms are drawn along; the sword stands still
export const by = {lead: 0}, hang = (at, el) => ['hang', {at, el}], road = (at, el) => ['road', {at, el}];
const lies = (at, el, fingers) => ['palm', {at, look: [0, -1, 0], fingers, el, fist: 1, loose: 1}];
export const kneel = ({way}) => {
  // the sword as her right hand has it at the place `hand`: s is where on the handle, as in `in`
  const held = (hand, dir, s) => ({at: hand.map((x, i) => x - way(...dir)[i] * s), dir});
  return {held, KNEE: {
    low: .315, w: .5, off: [0, .02], hip: [-20, 12, -5], chest: [-14, 23, -12], look: .2, nod: [4, 28, -2], l: [.33, -.42, .20], disc: [5, 0, 7], disc_off: [0, -.22, 0], foot_l: [.19, .34, 2], foot_r: [-.19, -.46, -14], ...held([-.92, 1.45, .43], [-94, -65], .5),
    a1: hang([.52, .62, 1], [.8, .2, .6]), a2: lies([-.95, .16, .85], [-.8, .2, -.6], [-.2, -.1, 1]), a3: lies([1.2, .16, .75], [.8, .1, -.6], [.2, -.1, 1]), el_a1: [4, 1, 1.5], el_a2: [-4, 1, -3], el_a3: [4, .5, -3],
  }};
};
export default kit => {
  const {foot_l, foot_r, ...knee} = kneel(kit).KNEE;
  return {p3_grog: {from: ['p3_grog_in', 12], last: true, dig: [[0, 40, 2.6]], keys: [
    [0, knee, by], [8, {low: .295, chest: [-13, 17, -10], nod: [3, 23, -3], disc: [4, -2, 6]}, by], [18, {low: .318, chest: [-14.5, 24, -12.5], nod: [5, 30, 0], disc: [5, 1, 8]}, by],
    [26, {low: .303, chest: [-13, 19, -11], nod: [3, 26, -3], disc: [4, -1, 6]}, by], [34, {low: .32, chest: [-14.5, 25, -12.5], nod: [5, 32, -1], disc: [5, 1, 7.5]}, by],
  ]}};
};
