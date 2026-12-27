// p3_down: she lies on her back, her head away from him, the left knee stands. The disc has sunk halfway into the water behind her head, the three black arms lie thrown out on both sides, and her right hand is still closed round the handle of the sword. She breathes
const lies = (at, el, fingers, loose) => ['palm', {at, look: [0, -1, 0], fingers, el, fist: 1, loose}];
// the black arms on the water: closed when they strike it (loose 0), limp and open when she has come to rest (1)
export const thrown = loose => ({a1: lies([1.60, .15, -1.25], [.2, 1, .2], [.7, 0, .7], loose), a2: lies([-1.80, .15, -2.20], [-.2, 1, 0], [-1, 0, .3], loose), a3: lies([-1.62, .18, -1.55], [-.2, 1, -.3], [-.8, 0, .6], loose)});
export const LIE = {
  low: .54, w: .5, off: [0, -.56], hip: [0, -84, 0], chest: [0, 7, 0], look: 0, nod: [6, 6, 0], l: [.80, .06, -.20], foot_l: [.21, .24, 8], foot_r: [-.20, .56, -22], at: [-1.17, .25, -.43], dir: [-30, -2], edge: 'left', disc_off: [0, -.12, 0],
};
export default () => ({p3_down: {from: ['p3_kd_fly', 26], last: true, far: true, keys: [
  [0, (({foot_l, foot_r, ...lie}) => ({...lie, ...thrown(1)}))(LIE), {lead: 0}], [15, {low: .528, chest: [0, 11, 0], nod: [4, 1, 0], l: [.80, .065, -.19], at: [-1.17, .257, -.42]}, {lead: 0}], [21, {low: .532, chest: [0, 10, 0], nod: [4.5, 2, 0]}, {lead: 0}],
]}});
