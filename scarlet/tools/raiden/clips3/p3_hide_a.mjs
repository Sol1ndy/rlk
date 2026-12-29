// p3_hide_a: the sword slides in behind the disc as into a sheath, and which hand will come out with it nobody can see. Here it is a2 again, at once, on the side where the sword went in.
// WHAT ALL SIX HIDING CLIPS SHARE stands here too (p3_hide_b, p3_hide_c and the three p3_hide2_* with one blow more take it from here): until 33 they are one picture, _b and _c until 42; whoever sees a difference before `show` knows the answer.
// So all that lies before `show` is written once and leads to the same places, and in all of them the two empty hands come up to the rim as if they were to go behind it too: in _a they only turn round there
export const hiding = ({cut, give, step, rest, unit, lerp3}) => {
  const st = {stop: true, lead: 0}, by = {lead: 0}, road = at => ['road', {at}], el = (k, L) => L.map(([t, v]) => [t, {['el_' + k]: v}]);
  // the sword behind the disc, its hand still at the rim: x, y, the way it points. z is given with it, for she stands nearer to him at every `show` and the disc comes with her
  const RIMS = {a2: [-1.72, 2.62, 170, -4], a3: [1.72, 2.48, -170, -4], a1: [-.50, 4.02, 177, -14]}, sheath = (h, z) => ({at: [RIMS[h][0], RIMS[h][1], z], dir: RIMS[h].slice(2)}), DEEP = {at: [1.62, 2.10, -1.74], dir: [179, -4]};
  // the wrist of an empty hand beside the rim, and behind the disc. HELD: the turn of the fist of a3 at 33, told for that one tick, or what comes later would turn it in every clip in another way
  const RIM = {a1: road([.02, 4.35, -.45]), a2: road([-1.74, 2.74, -.45]), a3: road([1.74, 2.70, -.35])}, HELD = ['palm', {at: [1.76, 2.85, -.30], look: [0, .04, 1], fingers: [.11, .99, -.04], fist: 1}];
  const IN = {a1: road([0, 3.74, -1.30]), a2: road([-1.30, 2.30, -1.38]), a3: road([1.45, 2.55, -1.20])}, BEHIND = {r: 'behind', l: 'behind', hip: [0, 2, 0], chest: [-6, 0, 0], low: .06, w: .5, off: [0, 0], nod: [6, 3, 0]};
  // An elbow that is only pushed still looks for the best way through the whole clip, so what comes at 50 shows at 30. Here it is led: a key on every tick, written fifty times as long as a push (`over` shoots out from nothing at the half ticks)
  const firm = (k, L) => { const e = 'el_' + k, K = []; let i = 0; for (let t = Math.ceil(L[0][0]); t <= L[L.length - 1][0]; t++) { while (i + 2 < L.length && L[i + 1][0] < t) i++; const [a, p] = L[i], [b, q] = L[i + 1]; K.push([t - .5, {[e]: 'auto'}, st], [t, {[e]: unit(lerp3(p, q, (t - a) / (b - a)))}, {over: [50, .3], lead: 0}]); } return [...K, [L[L.length - 1][0] + .5, {[e]: 'auto'}, st]]; };
  // from `hide` on, until `hand` stands at its part of the rim with the sword at `show`
  const hide = hand => ctx => { const a = ctx.at('hide'), r = a + 6, b = ctx.at('show'), long = b > r, K = [
    // a3 slides down the handle behind its blow and a2 takes it close to the guard, so that the two arms do not cross; behind the disc a2 slides to the end
    [a - 3.5, {in: [['a3', -.15, undefined, {slide: [a - 4.5, a - 2.5]}]]}], [a - 3, {in: [['a2', .6, 75, {lead: 5}]]}, {off: 1}], [a, {in: [['a2', -.4, undefined, {slide: [a - 2.5, a + .5]}]]}],
    [a, sheath('a2', -1.10), by], [a + 1.5, sheath('a2', -1.28), by], [r, sheath('a2', -.85), st], [a - .5, {edge: [0, -1, 0]}], [r, {edge: 'keep'}], [r, {in: []}, {off: 0}], [r, {in: [['a2', -.4, 125]]}],
    // the two others come up to the rim and stand there for a moment: a1 swings its forearm up round the elbow, a3 comes over from the blow
    [a - 5.5, {a1: 'keep'}], [a - .5, {a1: road([1.84, 2.62, -.42])}], [a + 2.5, {a1: road([1.40, 3.95, -.45])}], [a + 4.5, {a1: road([.70, 4.36, -.45])}], [r, {a1: road([.22, 4.40, -.45])}], [r + 1.5, {a1: RIM.a1}, st],
    [a + .5, {a3: road([.35, 3.35, .55])}], [a + 3, {a3: road([1.45, 3.05, .20])}], [r - .5, {a3: RIM.a3}], [r, {a3: HELD}, st], [r + 1.5, {a3: RIM.a3}, st],
    ...firm('a1', [[a - 4, [.70, .70, .13]], [a - 2, [.42, .82, .40]], [a, [.06, .78, .63]], [a + 1.5, [-.04, .5, .87]], [a + 3, [.1, 0, 1]], [a + 4.5, [.5, -.2, .84]], [r, [.8, -.14, .58]], [r + 2, [.84, 0, .55]], ...(long ? [[r + 5, [.82, .36, .44]], [r + 7, [.81, .46, .36]], [r + 10, [.79, .48, .38]]] : [])]),
    ...firm('a2', [[a - 3, [-.10, .97, -.23]], [a - 1, [.46, .86, .23]], [a + 1, [.26, .49, .83]], [a + 3, [-.04, -.18, .98]], [a + 5, [-.11, -.75, .66]], [r, [-.08, -.88, .47]], [r + 2, [-.04, -.96, .28]], ...(long ? [[r + 5, [-.25, -.93, .28]], [r + 7, [-.33, -.91, .26]], [r + 10, [-.41, -.88, .23]]] : [])]),
    ...firm('a3', [[a - 3, [.24, .97, .08]], [a - 1, [.44, .90, .05]], [a + 1, [.89, .45, -.06]], [a + 3, [.85, -.48, -.22]], [a + 5, [.43, -.90, -.02]], [r, [.35, -.93, .09]], [r + 2, [.35, -.83, .43]], ...(long ? [[r + 4, [.56, -.09, .82]], [r + 6, [.47, .58, .67]], [r + 8, [.5, .66, .56]], [r + 9, [-.1, .8, .58]]] : [])]),
  ];
  // a2 comes out with it at once: they turn round
  if (!long) return [...K, [r + 10, {a1: 'lie'}], [r + 4.5, {a3: road([1.66, 2.35, -.50])}], [r + 8, {a3: road([1.52, 1.60, -.40])}], [r + 10.5, {a3: road([1.35, 1.30, -.30])}], [r + 13, {a3: road([1.35, 1.30, -.30])}]];
  // or all three go in. There a3 takes the sword; its elbow swings out and up, for a sword that comes from behind her is drawn with the elbow high
  K.push([r + 4, {...sheath('a2', -1.95), at: [-1.45, 2.36, -1.95]}, st], [r + 5, {...sheath('a2', -1.95), at: [-1.45, 2.36, -1.95]}, st], [r + 4.5, {in: []}, {off: 0}], [r + 5, {a2: IN.a2}, st], [r + 9, {a2: IN.a2}, st], [r + 6, {a1: IN.a1}, st], [r + 5.5, {a3: IN.a3}, st],
    [r + 7, DEEP, st], [r + 8, DEEP, st], [r + 7, {in: [['a3', -.5, -30, {lead: 3}]]}], [r + 8, {edge: 'keep'}], [b, BEHIND, st], [b + 4, {a2: RIM.a2}]);
  if (hand === 'a3') return [...K, [b, sheath('a3', -1.0), by], [b + 1.5, {a1: IN.a1}, st], [b + 6, {a1: RIM.a1}], [b + 13, {a1: 'lie'}]];
  // or passes it on to a1 and goes home under the disc
  return [...K, [r + 10, DEEP, st], [r + 10, {in: []}, {off: 0}], [r + 12, {a1: IN.a1}, st], [b - 1, {...sheath('a1', -1.80), at: [-.45, 3.70, -1.80]}, st], [b - 1, {in: [['a1', -.5, 45, {lead: 4}]]}], [b, sheath('a1', -1.05), by],
    [r + 11.5, {a3: IN.a3}, st], ...el('a3', [[r + 11, [1, .2, .2]], [r + 13.5, [.9, -.5, .1]], [r + 16, 'auto']]), [r + 14, {a3: road([1.15, 1.10, -1.00])}], [r + 17, {a3: road([.30, .80, -.72])}], [r + 22, {a3: 'lie'}]]; };

  // THE FIRST TWO BLOWS and the way behind the disc: high from r, a3 through from her left, and the blade runs on over her right side until it points away from him
  const FEET = [['r', 0, 5.5, [-.30, -.20, -16]], step('h1', 'l', [.22, .24, 4]), step('h2', 'r', [-.28, .10, -4]), ['l', 25.5, 31.5, [.21, .36, 6], {lift: .07}]];
  const FLOW = [{at: [.30, 1.72, .80], dir: [-74, 0]}, {at: [-.90, 2.12, .60], dir: [-112, 8]}, {at: [-1.80, 2.58, -.35], dir: [-152, 4]}];
  const start = [give(4), cut('h1', 'high'), cut('h2', 'side', {past: FLOW, even: 1, wind: {at: [1.45, 1.95, .15]}, via: {at: [1.60, 1.98, .40], dir: [64, 9]}, on: {...sheath('a2', -1.10), by: 'hide'}, out: 6}), ['hide+.5', BEHIND, by], [33, BEHIND, st]];

  // HOW EACH HAND COMES OUT WITH IT, and the wind-up it goes on to: with every beat she waits longer behind the disc she has come a step nearer
  const OUT = {
    a2: {feet: [step('h3', 'r', [-.24, .44, -6], {lift: .14})], keys: [hide('a2'), [34, {at: [-1.80, 2.50, -.45], dir: [-172, 0]}, by], [36, {in: [['a2', .1, undefined, {slide: [33, 36]}]]}]]},
    a3: {feet: [['r', 34, 40, [-.21, .30, -6], {lift: .07}], step('h3', 'l', [.24, .54, 6], {lift: .14})], keys: [hide('a3'), [43, {at: [1.72, 2.38, -.35], dir: [152, 5]}, by], [45, {in: [['a3', .1, undefined, {slide: [42, 45]}]]}]]},
    a1: {feet: [['r', 34, 40, [-.21, .30, -6], {lift: .07}], ['l', 42, 48.5, [.21, .46, 6], {lift: .07}], step('h3', 'r', [-.24, .54, -6], {lift: .14})], keys: [hide('a1'), [51, {at: [-.68, 3.72, -.30], dir: [-154, 22]}, by], [53, {in: [['a1', .1, undefined, {slide: [50, 53]}]]}], ['show+10', {a2: 'lie'}]]},
  };
  const WIND = {a2: {at: [-1.45, 2.15, .15], dir: [-126, 14]}, a3: {at: [1.45, 2.15, .15], dir: [126, 14]}, a1: {at: [-.80, 3.30, .10], dir: [-128, 44]}};

  // HOW IT ENDS. STAND: her own hands behind the last blow. carry(h): a3 has struck at h, keeps the sword and carries it over before her to her right side, the elbow high until it sinks behind her back
  const STAND = {l: [.62, -.34, .12], r: [-.60, -.36, .20]}, CALM = {hip: [-6, 2, 0], chest: [-6, 2, -1], low: .03, w: .5, off: [0, 0], nod: [0, 0, 0], r: [-.44, -.46, .16], l: [.48, -.50, .10]};
  const carry = h => [...el('a3', [[h - 6, [.45, 1, .3]], [h, [.2, 1, .1]], [h + 5, [.1, 1, 0]], [h + 7, [-.29, .95, .12]], [h + 9, [-.42, .76, -.36]], [h + 11, [-.41, .12, -.87]], [h + 13, [-.19, -.51, -.90]], [h + 14.5, [0, -.81, -.69]], [h + 16, 'auto']]),
    [h + 7.5, {at: [-.62, 1.66, .74], dir: [-98, 26]}, by], [h + 8, {l: [.72, -.30, -.05]}], [h + 9.5, {at: [-1.10, 1.60, .60], dir: [-92, 48]}, by], [h + 12, {at: [-1.40, 1.58, .58], dir: [-82, 62], ...CALM}, by], [h + 14, {at: [-1.44, 1.54, .36], dir: [-70, 71]}, by], [h + 16, {in: [['a3', 0]]}], rest('len-1')];
  // change(h): a3 takes it at h + 7 (`take`) from the hand that has struck at h; it rises before her, by so much later (`late`), and sinks over to her right side
  const change = (h, {take = 7, late = 0} = {}) => [...el('a3', [[h - 2, 'auto'], [h - 1, [.6, -1, -.25]], [h + 15, [.6, -1, -.25]], [h + 16, 'auto']]), [h + 5, {r: [-.72, -.10, .10]}], [h + take, {in: [['a3', -.34, undefined, {lead: 6}]]}, {off: 1}], [h + 11, {in: [['a3', 0]]}],
    [h + 7.5 + late, {at: [-.52, 1.60, 1.10], dir: [62, 38]}, by], [h + 10.2 + late, {at: [-.95, 1.52, .56], dir: [0, 78]}, by], [h + 13 + late, {at: [-1.44, 1.53, .27], dir: [-60, 72], ...CALM}, by], rest('len-1')];
  // the whole clip: last = its last blow, out = one of OUT, keys = what comes behind it
  // `on`: the steps for the blows behind the one she came out with
  const clip = (last, out, keys, on = []) => ({feet: [...FEET, ...out.feet, ...on, ['l', last + '+6', last + '+12', 'rest'], ['r', last + '+10', last + '+16', 'rest']], keys: [...start, ...out.keys, ...keys]});
  return {clip, OUT, WIND, STAND, carry, change, el, firm, road};
};
export default KIT => { const {clip, OUT, WIND, STAND} = hiding(KIT), {cut, home} = KIT; return {
  p3_hide_a: clip('h3', OUT.a2, [cut('h3', 'side', {up: 5.5, back: 5.5, drift: .1, wind: WIND.a2, end: STAND}), home('end-1', 13)]),
}; };
