// p3_seal: the end of the great cut of the opening. The wave has left the sword long ago, and she still presses it on: all five hands on the handle, her whole weight behind it, the blade held along the crest that stands far off before the two.
// At h1 the wave breaks (or passes): nothing holds against her any more, she goes half a step of her shoulders after it, and straightens. Scene j ends in the first pose (p3_j.mjs takes SEAL0 and SEAL_IN from here)
export const SEAL_IN = [['r', -.26], ['l', -.54], ['a3', .08, undefined, {out: 3}], ['a2', .4], ['a1', .7]];
export const SEAL0 = {at: [.50, 1.24, .94], dir: [69, 9], edge: [-.24, -.80, .55], hip: [24, 11, 3], chest: [14, 9, 5], low: .24, w: .58, off: [0, .01], nod: [0, -6, 0], foot_r: [-.20, .40, 8], foot_l: [.20, -.30, 30]};
export default ({UNDER, add}) => {
  const L0 = {lead: 0}, [r, l] = SEAL_IN;
  // the force in it trembles through the sword: small, uneven, a little stronger towards the end
  const press = [[0, 0, 0], [2, .010, -.4], [3.5, -.008, .5], [5, .012, -.3], [7, -.012, .5], [8.5, .010, -.5], [10.5, -.012, .4], [12, .014, -.6], [14, -.010, .5], [15.5, .016, -.5], [17.5, -.014, .6], [19, .016, -.6], [20.5, -.016, .7], [22, .018, -.6], [23.5, -.016, .7], [25, .018, -.6], [26.5, -.010, .4]];
  return {p3_seal: {
    raw: true, start: SEAL0, in: SEAL_IN,
    feet: [['l', 39, 45.5, 'rest', {lift: .10}], ['r', 43.5, 50, 'rest', {lift: .10}]],
    keys: [
      ...press.map(([t, y, p]) => [t, {at: add(SEAL0.at, [0, y, t / 27 * .10 + y]), dir: [69 + t * .06, 9 + p]}, L0]),
      [12, {hip: [24, 13, 3], chest: [14, 10, 5], low: .25}, L0], [24, {hip: [23, 15, 3], chest: [13, 11, 5], low: .265, w: .64, off: [0, .04]}, L0],
      // it gives way: the blade goes on over to her left and down, and she after it
      [28, {at: [.50, 1.23, 1.02], dir: [70, 7]}, L0], ['h1', {at: [.60, 1.17, 1.00], dir: [75, 0], hip: [25, 14, 3], chest: [15, 10, 5], low: .27, w: .66, off: [0, .05]}, L0], ['h1+2', {at: [.72, 1.08, .92], dir: [85, -14], hip: [28, 14, 4], chest: [18, 11, 6], low: .28, w: .66, off: [0, .065]}, L0], ['h1+5', {at: [.74, 1.06, .88], dir: [87, -17], hip: [28, 12, 4], chest: [18, 10, 6], low: .27, w: .6, off: [0, .05], nod: [0, 2, 0]}, L0],
      ['h1+1', {gap: .10}], ['h1+6', {gap: .02}],
      // back: the black hands let go; her own two raise the sword before her and her right one carries it over to her right. a3 goes home round her left, low under the disc and behind her legs, and takes it there
      ['end-1', {in: [r, l]}], ['end+1', {in: [r]}], ['end+10', {in: [['a3', 0, undefined, {lead: 5}]]}, {off: 0}], ['end+12', {r: [-.62, -.34, .34]}, L0], ['end+3', {l: [.50, -.34, .30]}, L0],
      ['end+2.5', {a3: ['road', {at: [1.15, 1.00, .10], el: [.8, -.6, -.2]}]}], ['end+4.5', {a3: ['road', {at: [.80, .86, -.42], el: [.8, -.6, -.2]}]}], ['end+6.5', {a3: UNDER}],
      ['end+2.5', {at: [.45, 1.34, .88], dir: [70, 20], hip: [19, 9, 3], chest: [11, 8, 4], low: .22, w: .5, off: [.01, .03]}, L0], ['end+4.5', {at: [.02, 1.50, .82], dir: [50, 52], hip: [14, 5, 2], chest: [8, 5, 2], low: .13, w: .46}, L0],
      ['end+6.5', {at: [-.38, 1.55, .66], dir: [10, 74], hip: [7, 3, 1], chest: [3, 4, 0], low: .06, w: .46, off: [.01, .01]}, L0], ['end+10', {at: [-.96, 1.57, .38], dir: [-42, 80], hip: [-3, 1, 0], chest: [-4, 2, -1], low: 0, w: .5, off: [0, 0]}, L0],
    ]}};
};
