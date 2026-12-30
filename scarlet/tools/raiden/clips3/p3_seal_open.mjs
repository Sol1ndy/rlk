// p3_seal_open: his guard has split the wave, and the shock comes back into the sword that sent it: it is torn up out of five hands, the one next to the guard first, whirls over her and drives into the water behind her. Nothing is left to hold her: she goes down on one knee,
// both hands on the water, the disc sinks over her and its three arms lie where they fell. So she waits until he is there (14 to 34, one breath, may be repeated); at 62 the hand of a3 has the sword and draws it out, and she gets up with it
export default ({}) => {
  const L0 = {lead: 0}, st = {stop: true}, D = Math.PI / 180;
  // bent over to where she is turned: her back leans by a degrees that way
  const bow = (yaw, a) => [yaw, a * Math.cos(yaw * D), a * Math.sin(yaw * D)], body = (t, yaw, turn, a, b, o = {}) => [t, {hip: bow(yaw - turn, a), chest: [turn, ...bow(yaw, b).slice(1)], ...o}, L0];
  // a limp hand of the disc: closed, the back up
  const limp = (at, fingers, el, look = [0, -1, 0]) => ['palm', {at, look, fingers, el, fist: 1}];
  // the whirling sword: th turns on in the picture he sees, from her left (0) over the top (90) and her right (180) down into the water; the edge comes behind, the shock drives the blade back the way it has cut
  const whirl = (...L) => L.map(([t, th, z, at]) => [t, {at, dir: [Math.cos(th * D), Math.sin(th * D), z], edge: [Math.sin(th * D), -Math.cos(th * D), 0]}, L0]);
  const STUCK = {at: [-1.82, 2.42, -.64], dir: [-.26, -.955, -.14]};
  return {p3_seal_open: {
    // `in` only for the sake of `out`: torn off, the black hands are away in five ticks. The third numbers are the rolls of their fists at the tick p3_seal hands over (when that clip changes, the check says that the first pose is off)
    from: ['p3_seal', 'h1'], in: [['r', -.26], ['l', -.54], ['a3', .08, 330, {out: 5}], ['a2', .4, 116.25, {out: 5}], ['a1', .7, 30, {out: 5}]], alone: true, raw: true, far: true, push: 0, dig: [[10, 66, 1.7]],
    feet: [['r', 1.5, 6.5, [-.441, -.236, 43], {lift: .10}], ['l', 5.5, 9.5, [.41, -.056, 59], {lift: .08}], ['l', 60, 66, 'rest', {lift: .10}], ['r', 63, 69, 'rest', {lift: .10}]],
    keys: [
      // the hands come off one after the other, from the guard down
      [.3, {in: ['r', 'l', 'a3', 'a2']}, {off: 0}], [.6, {in: ['r', 'l', 'a3']}, {off: 0}], [.8, {in: ['r']}, {off: 0}], [1.2, {in: []}, {off: 0}],
      [1, {at: [.66, 1.30, .86], dir: [.976, .20, .08], edge: [.11, -.78, .61]}, L0], ...whirl( [2, 27, .06, [.60, 1.80, .90]], [3, 53, .04, [.47, 2.80, .92]], [4, 79, .02, [.29, 3.80, .82]], [5, 104, 0, [.05, 4.58, .58]], [6, 128, -.02, [-.22, 4.98, .32]], [7, 152, -.04, [-.50, 5.02, .06]], [8, 175, -.06, [-.78, 4.95, -.12]], [9, 198, -.08, [-1.06, 4.66, -.28]], [10, 219, -.10, [-1.34, 4.15, -.42]], [11, 238, -.12, [-1.60, 3.35, -.55]]),
      [12, {...STUCK, edge: [-.96, .27, 0]}, {lead: 0, stop: true}], ['back-.5', {...STUCK, edge: 'keep'}, {lead: 0, stop: true}],
      // she is thrown back, reels a step and goes down, turned as the cut has left her
      body(1, 41, 15, 11, 7, {low: .25, w: .6, off: [.006, .03], nod: [0, -4, 0]}), body(3, 43, 10, -6, -14, {low: .12, w: .42, off: [-.03, -.05], nod: [0, -20, 0]}), body(5, 46, 6, 0, -8, {low: .13, w: .4, off: [.005, -.082], nod: [0, -10, 0]}), body(7, 50, 2, 16, 10, {low: .23, w: .6, off: [.285, .044], nod: [0, 12, 0]}),
      body(9, 54, 0, 30, 28, {low: .32, w: .5, off: [.14, .07], nod: [0, 14, 0]}), body(10.5, 55, 0, 33, 36, {low: .33, w: .45, off: [.115, .08], nod: [0, 20, 0]}), body(11.5, 55, 0, 31, 39, {low: .325, nod: [0, 26, 0]}),
      [3.5, {r: [-.62, .30, .30], l: [.60, .33, .31]}, L0], [6.3, {r: {clip: [-.06, 1.46, .74]}, l: {clip: [.80, 1.56, -.20]}}, L0], [8, {r: {clip: [.20, .84, .86]}, l: {clip: [1.03, 1.04, -.06]}}, L0], [9.5, {r: {clip: [.42, .32, .74]}, l: {clip: [1.06, .42, .07]}}, L0], [11, {r: {clip: [.525, .04, .585]}, l: {clip: [.908, .04, .116]}}, L0], ['back-5', {r: 'keep', l: 'keep'}, L0], [4, {stiff: 0}, st], [7, {stiff: 1}, st], ['back-6', {stiff: 1}, st], ['back-2', {stiff: 0}, st],
      [0, {look: 1}], [6, {look: .1}], ['back-6', {look: .1}], ['back+2', {look: 1}],
      // the disc
      [.5, {disc_pin: 0}, st], [4, {disc_pin: 1}, st], [0, {disc_at: [-.13, 2.32, -.42], disc: [30, 4, 0]}, L0], [3, {disc_at: [-.20, 2.46, -.80], disc: [27, -8, 0]}, L0], [8, {disc_at: [-.30, 2.10, -.84], disc: [24, 8, -4]}, L0], [11, {disc_at: [-.36, 1.70, -.84], disc: [22, 25, -7]}, L0],
      // its arms are flung up and out, and drop
      [2.2, {a1: limp([1.62, 2.30, .35], [.5, -.8, .3], [.2, -.6, .6], [-.5, 0, .85])}], [4, {a1: limp([1.80, 3.40, .20], [.7, -.5, .5], [.2, -.6, .4], [-.7, -.5, .5])}], [6.5, {a1: limp([.95, 3.10, 1.05], [.5, -.2, .85], [.3, -.5, .8], [-.5, -.85, .1])}], [8.5, {a1: limp([-.15, 2.10, 1.50], [.2, 0, 1], [.2, .8, .4])}], [10, {a1: limp([-.72, .95, 1.36], [-.2, -.4, .9], [-.4, .7, .5])}], [11, {a1: limp([-.85, .18, 1.16], [-.1, -.1, 1], [-.5, .7, .5])}], [12.1, {a1: limp([-.85, .30, 1.13], [-.1, -.3, 1], [-.5, .7, .5])}], [13, {a1: limp([-.85, .16, 1.12], [-.1, -.1, 1], [-.5, .7, .5])}],
      [2, {a2: limp([.68, 2.10, .80], [-.3, -.4, .87], [-.2, .6, .8], [.5, .75, .45])}], [5.2, {a2: limp([-.40, 3.05, 1.10], [-.4, -.1, .9], [-.6, .4, .7], [.95, .2, .2])}], [7.2, {a2: limp([-1.72, 2.65, 1.20], [-.6, 0, .8], [-.9, -.1, .1], [.7, -.7, .2])}], [9.1, {a2: limp([-2.00, 1.25, 1.12], [-.4, 0, .9], [-.4, -.9, -.2])}], [10.4, {a2: limp([-1.74, .18, .82], [-.35, 0, .95], [0, -1, -.2])}], [11.6, {a2: limp([-1.74, .26, .80], [-.35, -.1, .95], [0, -1, -.2])}], [12.6, {a2: limp([-1.74, .16, .80], [-.35, 0, .95], [0, -1, -.2])}],
      [3.7, {el_a2: [.3, .9, .3]}, L0], [5.2, {el_a2: [-.3, .85, .5]}, L0], [6.4, {el_a2: [-.75, .4, .5]}, L0], [7.6, {el_a2: [-.95, -.2, .45]}, L0], [9, {el_a2: [-.8, -.7, 0]}, L0], [10.5, {el_a2: [-.8, -.7, -.3]}, L0], ['back-6', {el_a2: [-.8, -.7, -.3]}, L0],
      [2.5, {a3: limp([1.62, 2.10, .60], [.8, .4, .3], [.3, 1, -.2])}], [5, {a3: limp([2.40, 2.30, .15], [.9, .3, 0], [.3, -.5, .8])}], [7.5, {a3: limp([2.35, 1.45, -.05], [.9, -.4, .1], [.4, .8, .2])}], [9.5, {a3: limp([1.90, .62, -.25], [.7, -.6, .3], [.6, .7, -.1])}], [11, {a3: limp([1.55, .18, -.35], [.7, -.1, .7], [.8, .5, -.2])}], [12.1, {a3: limp([1.56, .28, -.35], [.7, -.3, .7], [.8, .5, -.2])}], [13, {a3: limp([1.55, .16, -.35], [.7, -.1, .7], [.8, .5, -.2])}],
      // one breath: shoulders, head and disc
      ...['down-1', 'down', 'loop', 'loop+20'].map(t => body(t, 55, 0, 30, 36, {low: .31, nod: [0, 20, 0], disc_at: [-.36, 1.76, -.84], disc: [22, 21, -6]})).map(([t, c]) => [t, c, {lead: 0, stop: true}]), ...['down+10', 'loop+10'].map(t => body(t, 55, 0, 29, 31, {low: .295, nod: [0, 11, 0], disc_at: [-.355, 1.80, -.84], disc: [22, 18, -5]})).map(([t, c]) => [t, c, {lead: 0, stop: true}]),
      // the plait still swings from the fall when the loop begins: laid where it hangs at its end
      [9, {'turn.braid': [0, 0, 0]}], ['down', {'turn.braid': [-20.1, 5.7, -7.2]}], ['down+4', {'turn.braid': [-8.3, 3.1, -2.6]}], ['down+8', {'turn.braid': [0, 0, 0]}, st],
      // up again
      ['back-6', {a1: 'keep', a2: 'keep'}, st], ['back-8', {a3: 'keep'}, st], ['back-6', {a3: ['road', {at: [.85, .32, -.78], el: [.9, .2, .2]}]}], ['back-4', {a3: ['road', {at: [-.35, .48, -.82], el: [.6, -.6, .2]}]}], ['back-2', {a3: ['road', {at: [-1.20, 1.25, -.72], el: [.2, -1, .2]}]}], ['back', {in: [['a3', 0, undefined, {lead: 2.5}]]}], ['back', {a1: ['road', {at: [.60, 2.60, .75], el: [.6, .7, .1]}]}], ['back+8', {a1: 'lie'}], ['back', {a2: ['palm', {at: [-1.12, 2.30, .72], look: [-.2, -.4, -.9], fingers: [-.2, .95, -.2], el: [-1, .1, 0], fist: 1}]}], ['back+8', {a2: 'lie'}],
      body('back-4', 52, 0, 28, 26, {low: .29, w: .45, off: [.112, .082], nod: [0, 4, 0]}), body('back', 34, 0, 16, 14, {low: .20, w: .5, off: [.221, .138], nod: [0, 0, 0]}), body('back+4', 12, 0, 5, 4, {low: .06, w: .4, off: [0, .015]}), body('back+8', 0, 0, 0, 1, {low: -.02, w: .5, off: [0, 0]}),
      ['back-4', {disc_at: [-.32, 1.90, -.84], disc: [18, 14, -4]}, L0], ['back', {disc_at: [-.16, 2.28, -.84], disc: [9, 4, -1]}, L0], ['back+5', {disc_at: [-.02, 2.56, -.83], disc: [2, 0, 0]}, L0], ['back', {disc_pin: 1}, st], ['back+7', {disc_pin: 0}, st],
      ['back-1.5', {r: [-.40, -.44, .30], l: [.42, -.42, .30]}, L0], ['back+4', {r: [-.42, -.50, .10], l: [.42, -.50, .10]}, L0],
      ['back+1.5', {at: [-1.80, 2.85, -.55], dir: [-.12, -.78, -.60]}, L0], ['back+3.5', {at: [-1.72, 2.86, -.32], dir: [-.14, -.12, -.98]}, L0], ['back+5.5', {at: [-1.66, 2.45, -.08], dir: [-.11, .55, -.80]}, L0], ['back+7.5', {at: [-1.66, 1.96, .10], dir: [-.08, .93, -.33]}, L0],
    ]}};
};
