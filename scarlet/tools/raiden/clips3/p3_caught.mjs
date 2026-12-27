// p3_caught: the open hand has his blade. It closes on it, draws him in and lets go only when the sword has struck; she leans back against his weight, and the hand above her head takes the sword out of her own
// (the grip: wrist at [.80, 1.74, 1.46] from 1.2, at [.84, 1.84, 1.12] from 7.5 to 18: there his blade has to be)
import {handAt} from './p3_catch.mjs';
export default ({cut, home, UNDER, add, mul, unit, way, lerp3, smooth}) => {
  const by = {lead: 0}, hand = handAt({add, mul, unit}), GRIP = [[.80, 1.74, 1.46], [.84, 1.84, 1.12]];
  const hold = W => hand(W, [.045, .73, .68], [.61, -.56, .56], [.9, -.5, .1], {fist: 1}), held = (h, dir, s) => ({at: add(h, mul(way(...dir), -s)), dir});      // held: the sword where her hand has it, s from the middle of the handle
  return {p3_caught: {
    from: ['p3_catch', 17], feet: [['r', 1, 6, [-.32, -.46, -22], {lift: .06}], ['l', 9.5, 15, [.20, .32, 4], {lift: .12}], ['r', 23, 29, 'rest'], ['l', 28, 34, 'rest']],
    keys: [
      // a key at every tick: a place told once goes along with the disc, and this hand has to stand where his blade is
      [1.2, {a3: hold(GRIP[0])}], ...[...Array(17).keys()].map(i => [2 + i, {a3: hold(lerp3(...GRIP, smooth(2.5, 7.5, 2 + i)))}, by]), [21.5, {a3: UNDER}],
      // the handle slides out through her hand first, or its end goes through her hips on the way up
      [3.2, {in: [['r', -.35, undefined, {slide: [.3, 3.2]}]]}], [3, held([-.92, 1.12, -.55], [-88, 35], -.30), by], [4.7, held([-.95, 1.45, -.38], [-100, 58], -.35), by], [6.5, held([-.75, 1.75, -.42], [-130, 76], -.35), by],
      [3, {a1: ['road', {at: [.45, 2.78, -.05], el: [.9, .5, .3]}]}], [5, {a1: ['road', {at: [-.25, 2.88, 0], el: [.5, .8, .3]}]}],
      [1.5, {hip: [-10, 4, -1], chest: [-8, 4, -1], low: .10, w: .60, off: [0, .02], nod: [2, 2, -2]}], [6.5, {hip: [-16, -6, 0], chest: [-12, -9, 1], low: .16, w: .82, off: [0, -.10], nod: [2, 8, -4]}],
      [5, {l: [.46, -.44, .10]}], [16, {l: [.52, -.42, -.10]}], [22, {l: [.50, -.44, .02]}],
      cut('h1', 'top', {up: 7, take: 6.5, s: .3, keep: ['l']}), home('end', 13)],
  }};
};
