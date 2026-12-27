// p3_catch: she draws the sword back with one hand and holds out an empty one: whoever goes on striking gives it his blade. Nothing else moves from 11 to 26, only the hand leans to him and back a little.
// He keeps still: it closes on nothing and goes, she sinks back over her right foot, and the sword comes straight at him
// a black hand from its wrist, the way its fingers point and the way its palm looks (the tool wants the middle of the palm)
export const handAt = ({add, mul, unit}) => (W, fingers, look, el, more = {}) => ['palm', {at: add(W, add(mul(unit(fingers), .151), mul(unit(look), .056))), look, fingers, el, ...more}];
// where the wrist waits: beside the golden disc and not before it, or nobody sees white fingers
export const WAITS = [1.40, 1.98, 1.14];
export default ({cut, give, step, UNDER, add, mul, unit}) => {
  const by = {lead: 0}, st = {stop: true}, hand = handAt({add, mul, unit}), fist = (...a) => hand(...a, {fist: 1}), open = (lean, d = [0, 0, 0]) => hand(add(WAITS, d), [.10, .95, .22 + lean], [-.24, .06 - lean, .97], [.9, -.6, .1]);
  const BACK = {at: [-.31, .90, -.72], dir: [-76, -8]}, LOW = [.6, -1, -.25];
  return {p3_catch: {
    feet: [['r', 0, 6.5, [-.30, -.34, -20]], step('h1', 'l', [.20, .40, 2]), ['r', 44, 50, 'rest'], ['l', 47, 53, 'rest']],
    keys: [
      // a3 has no time to lose: it is off the handle at once (`out`), under the disc at 8, and turns its palm to him all the way, not in the last tick
      [0, {in: [['a3', 0, -26.867, {out: 3}]]}], give(4), [6, {a3: fist([-.24, .76, -.76], [-.31, .53, .80], [.80, -.31, .53], [.6, -.6, .1])}], [8, {a3: fist([.56, .90, -.36], [-.29, .84, .45], [.45, -.29, .84], [.9, .2, .1])}],
      [11, {a3: open(.04, [.03, .05, .02])}], [13, {a3: open(.12)}], [16, {a3: open(.02, [0, .01, 0])}], [20, {a3: open(.16)}], [25.5, {a3: open(.04)}, st],
      [28.5, {a3: fist([1.24, 1.62, .50], [0, .62, .78], [-.35, -.62, .70], [.9, -.8, -.2])}], [31, {a3: fist([.92, 1.06, -.12], [-.30, .10, .95], [-.60, -.78, 0], [.9, -.6, -.3])}], [33.5, {a3: UNDER}], [40, {a3: 'lie'}],
      // the sword goes back upright beside her leg and sinks only when it is behind it; the handle slides through her hand until it is close to the guard: only so its end passes behind her back
      [11, {in: [['r', .5, undefined, {slide: [5, 11]}]]}], [5.5, {at: [-.92, 1.36, -.10], dir: [-93, 80]}, by], [7, {at: [-.88, 1.24, -.42], dir: [-90, 76]}, by], [8.5, {at: [-.70, 1.10, -.62], dir: [-84, 42]}, by], [10, {at: [-.50, .97, -.68], dir: [-79, 12]}, by], [12, BACK, by], [25, {at: add(BACK.at, [0, .02, -.02]), dir: [-77, -7]}, by],
      [10, {hip: [-12, 0, -1], chest: [-14, -2, -2], low: .10, w: .64, off: [0, -.03], nod: [2, 4, -4], l: [.50, -.48, .04]}], [18, {low: .115, chest: [-15, -1, -2], nod: [3, 5, -5]}], [25, {hip: [-13, 0, -1], chest: [-15, -2, -2], low: .11, w: .66, off: [0, -.04], nod: [3, 5, -5], l: [.50, -.48, .04]}],
      cut('h1', 'thrust', {up: 7, wind: {at: [-.42, .94, -.90], dir: [-66, -2], hip: [-34, 2, -2], chest: [-22, 0, -4], low: .19, w: .80, off: [0, -.10]}, via: {at: [-.62, .98, -.32], dir: [-40, 2]},
        run: 4, end: {at: [-.41, 1.39, .04], dir: [10, -8], hip: [-10, 8, 0], chest: [-5, 9, 1], off: [0, -.10], low: .22, w: .34}}),      // her weight goes on behind the thrust and the point sinks: by itself it would stand dead for five ticks
      // a cut turns its sharp side into its way, and this one he would see from its edge while it comes: it keeps its flat to him, and turns over by a quarter only as it runs in
      ['h1-2.1', {edge: [0, -1, 0]}], ['h1-1.1', {edge: [.47, -.88, 0]}], ['h1-.3', {edge: [.87, -.50, 0]}], ['h1+1.2', {edge: [.96, -.193, -.207]}],
      // her arm is folded behind the thrust, so she does not carry the sword home: a3 takes it from her beside her hip
      [43, {in: [['r', .3, undefined, {slide: [42, 46]}]]}], [46, {at: [-.80, 1.24, .05], dir: [-34, 20]}, by], [47.5, {in: [['a3', -.2, undefined, {lead: 7}]]}, {off: 1}], [53, {in: [['a3', 0]]}],
      [39, {el_a3: 'auto'}, st], [40, {el_a3: LOW}, st], [54, {el_a3: LOW}, st], [55, {el_a3: 'auto'}, st],
      [51.5, {at: [-1.44, 1.53, .27], dir: [-60, 72], hip: [-6, 2, 0], chest: [-6, 2, -1], low: .03, w: .5, off: [0, 0], nod: [0, 0, 0], r: [-.44, -.46, .16], l: [.48, -.50, .10]}, by],
    ],
  }};
};
