// p3_fade1: the first round of the fading beats, with all five hands. WHAT ALL ROUNDS SHARE stands here too (p3_fade_in and p3_fade2 to p3_fade5 take it from here).
// The sword goes the same way in every round, from side to side in nine ticks, and is before him at 20 29 38 47 56. A beat whose hand is gone stays empty: the sword passes its place upright and strikes nothing. So he can count the beats with his eyes
import {add, sub, mul, dot, len, unit, clamp, smooth, qr, lerp3} from '../raiden_kit.mjs';
import {qslerp} from '../raiden2_pose.mjs';
import {openQ, PALM} from '../raiden3_pose.mjs';

const palm = (at, fingers, el) => ['palm', {at, look: [0, .05, 1], fingers, el}], road = (at, el) => ['road', {at, el}];
// in this order she loses her hands; n: the round, 1 to 5
const LOST = ['a1', 'a2', 'a3', 'l'], lost = n => LOST.slice(0, n - 1), left = (n, o) => Object.fromEntries(Object.entries(o).filter(([h]) => !lost(n).includes(h.replace('el_', ''))));

// THE STANCE in which p3_fade_in ends and every round begins and ends: the sword upright before her in her right hand, every other hand that is left stands open at its own side like a fan: so many beats will come. While the blows go on the empty hands are fists
export const S = {at: [-.12, 1.45, .56], dir: [0, 88], edge: 'right', hip: [0, 1, 0], chest: [0, 0, 0], low: .02, w: .5, off: [0, 0]};
export const FAN = {a1: palm([-1.0, 4.85, -.25], [-.25, 1, 0], [-1, -.2, .1]), a2: palm([-2.25, 3.70, -.25], [-.75, .66, 0], [-.4, -1, .1]), a3: palm([1.45, 4.5, -.25], [.5, .86, 0], [1, -.4, .1]), l: [.62, .26, .16], el_a1: [-1, -.2, .1], el_a2: [-.4, -1, .1], el_a3: [1, -.4, .1]};
export const AUTO = {el_a1: 'auto', el_a2: 'auto', el_a3: 'auto'};
// an arm that is gone still pushes the elbows of the others away from the place where it lies on the disc: far off nobody has to give way to it (it is not drawn)
const far = (n, v = palm([-1, 5.6, -.6], [0, 1, 0])) => Object.fromEntries(lost(Math.min(n, 4)).map(h => [h, v])), stance = n => ({...S, ...left(n, FAN), ...far(n), ...(n > 4 ? {l: 'down'} : {})});
const FEET = [['r', 0, 8, [-.24, -.14, -8]], ['l', 13, 18, [.26, .20, 8]], ['r', 22, 27, [-.26, -.04, -8]], ['l', 31, 36, [.26, .22, 6]], ['r', 40, 45, [-.28, -.16, -12]], ['l', 49, 54, [.20, .34, 4], {lift: .14}], ['r', 70, 77, 'rest'], ['l', 76, 84, 'rest']];
export const round = (n, {keys, ...more}) => ({in: [['r', 0]], start: stance(n), to: stance(n), feet: FEET, ...more, keys: [[0, far(n, 'off')], [.5, far(n)], ...keys]});

// ---- the black arms ----
// WAIT: where a fist waits for its beat and comes back to: a1 high, a2 beside the disc at her right (before its first blow it stands upright there: hooked over the disc like a1 it would be its twin), a3 low at her left. DROP: the hand that falls in this round, at `drop`: its wrist, the way of the fingers, where the palm looks, the elbow (as the tool lays it there by itself, so
// that the clip and the limp arm begin alike). BACK: the same hand at `back`, nearly in the fan again
const WAIT = {a1: road([-.95, 4.15, -.45], [-1, -.2, .1]), a2: road([-1.75, 3.30, -.42], [-.4, -1, .1]), a3: road([1.55, 1.75, -.50], [.7, -.7, -.2])};
const DROP = {a1: [[-1.50, 3.35, -.36], [-.83, -.52, -.21], [-.09, -.25, .96], [.35, .85, .4]], a2: [[-1.75, 3.30, -.44], [-.08, 1, .02], [-.19, 0, -.98], [-.6, -.75, .1]], a3: [[1.62, 2.45, -.35], [.21, .93, -.31], [.29, .24, .93], [.4, -1, .3]]};
const BACK = {a1: palm([-.50, 5.0, 0], [-.1, 1, 0], [-1, -.3, .2]), a2: palm([-1.65, 3.45, -.10], [-.5, 1, 0], [-.6, -.8, .1]), a3: palm([1.62, 4.05, -.08], [.45, 1, 0], [.9, -.5, .1])};
const held = (wrist, q, o) => ['palm', {at: add(wrist, qr(q, PALM)), fingers: qr(q, [0, -1, 0]), look: qr(q, [0, 0, -1]), fist: 1, ...o}], turned = ([, f, look]) => openQ(f, mul(look, -1));
export const arms = n => {
  const FREE = road([-1.30, 2.30, .50], [-.8, .4, .2]), UP = [.45, .86, -.25];
  const K = [[6, {el_a1: 'auto', el_a3: 'auto'}], [7, {...WAIT, a2: road([-2.0, 2.85, -.30])}], [12, {el_a2: FAN.el_a2}], [18, {el_a2: 'auto'}], [10, {el_a3: UP}], [25, {el_a3: UP}], [28, {el_a3: 'auto'}], [23, {a2: WAIT.a2}], [30, {a3: WAIT.a3}], [39, {a1: WAIT.a1}],
    // a3 goes home from her right side: behind her and under the disc; in the third round, with no other arm in the way, over her head
    ...(n < 3 ? [[44.5, {a3: road([-1.12, 2.55, .42])}], [48, {a3: road([-1.45, 1.80, -.20])}], [52, {a3: road([-.35, .74, -.86], [0, -1, -.2])}], [55, {a3: road([.60, .82, -.70], [.9, .2, .1])}]]
      : [[44.5, {a3: road([-1.05, 2.75, .35])}], [47.5, {a3: road([-.62, 3.45, .05])}], [50.5, {a3: road([.62, 3.60, -.12])}], [54, {a3: road([1.50, 3.0, -.30])}]]), [60, {a3: WAIT.a3}],
    // a2 gives way to the sword; in the first round it lies on the disc until a1, which falls there, is past it
    [34, {a2: FREE}], ...(n > 1 ? [[37, {a2: road([-1.50, 2.60, .25], [-.8, .4, .2])}], [43, {a2: WAIT.a2}], [60, {a2: WAIT.a2}], [74.5, {a2: WAIT.a2}]] : [[37, {a2: FREE}], [42, {a2: 'lie'}], [68, {a2: 'lie'}], [74.5, {a2: road([-1.35, 3.55, -.32], [-.5, -.9, .1])}]]),
    [53, {a1: road([-1.25, 2.75, .10])}], [60, {a1: WAIT.a1}],
    // and the fan again
    [73, {a3: WAIT.a3}], [76, {a1: WAIT.a1}], [74, {l: [.60, -.24, .06]}], [78.5, {a3: road([2.05, 2.95, -.36], [1, -.4, .1])}], [79, AUTO], [81.5, {a2: FAN.a2, el_a2: FAN.el_a2}], [83, {a1: FAN.a1, el_a1: FAN.el_a1}], [84, FAN]];
  const mine = K.map(([t, c]) => [t, left(n, c)]).filter(([, c]) => Object.keys(c).length); if (n > 3) return mine;
  // the hand that falls in this round waits at DROP from 60 on and is the last to be back in the fan
  const f = LOST[n - 1], e = 'el_' + f, d = DROP[f], h = held(d[0], turned(d)), B = {[f]: BACK[f], [e]: BACK[f][1].el};
  return [...mine.map(([t, c]) => [t, t < 60 ? c : Object.fromEntries(Object.entries(c).filter(([k]) => k !== f && k !== e))]), [60, {[f]: h, [e]: d[3]}], [66, {[e]: 'auto'}], [79, {[f]: h, [e]: 'auto'}], [84, B], [88, {[f]: FAN[f], [e]: FAN[e]}]];
};
// THE HAND THAT HAS LOST ITS STRENGTH (`hang`): at `drop` it falls out of its place, over `via` to `at` before him, and hangs there until 75. Then she pulls it in, over `home`, before the sword comes up through that place, and has it back in time for the fan. `at` lies beside the player's head as his lens sees it, not behind it.
// The tool's limp arm hangs on a spring so soft (.10, friction .13) that it would come down late and swing for seconds. So only .52 of it is left to that spring and its goal runs ahead: the wrist moves as on a spring of .2 with .45.
// Before the drop it has stood still at DROP, or the tool's spring would still be on its way
const ROOT = {a1: [-.02, 2.95, -.48], a2: [-.33, 2.0, -.66], a3: [.67, 2.2, -.55]};       // the shoulders of the arms while she is down
// from a to b and beyond it, as far as a hand that is loose by w stays behind; round the shoulder S, for so the tool mixes the two, and never the long way round
const ahead = (S, a, b, w) => { const x = sub(a, S), y = sub(b, S), p = unit(x), q = unit(y), g = Math.acos(clamp(dot(p, q), -1, 1)), k = Math.min(1 / (1 - w), 2.1 / g);
  return add(S, mul(g < .01 ? q : add(mul(p, Math.sin((1 - k) * g) / Math.sin(g)), mul(q, Math.sin(k * g) / Math.sin(g))), len(x) + (len(y) - len(x)) * k)); };
export const limp = (n, via, at, el, home) => {
  const f = LOST[n - 1], e = 'el_' + f, d = DROP[f], q0 = turned(d), q1 = openQ([0, -.85, .55], [0, .5, .85]), w = .52, dt = .125, end = 75;
  const K = arms(n).filter(([t, c]) => t > 20 && t < 60 && c[f]).map(([t]) => [t, {[f]: held(d[0], q0)}]), step = (p, v, goal, k, r) => { v = add(v, mul(sub(mul(sub(goal, p), k), mul(v, r)), dt)); return [add(p, mul(v, dt)), v]; };
  let X = d[0], V = [0, 0, 0], x = X, v = V;                    // the way that is wanted, and that of the tool's spring
  for (let t = 60; t <= end; t += dt) {
    const goal = ahead(ROOT[f], x, X, w); if (t > 60 && t % 1 === 0) K.push([t, {[f]: held(goal, qslerp(q0, q1, smooth(60, 69, t)), {loose: w})}]);
    [X, V] = step(X, V, lerp3(via, at, smooth(59.5, 62.5, t)), .2 * smooth(58.5, 61, t), .45); [x, v] = step(x, v, goal, .10, .13);
  }
  const b = BACK[f][1], q = openQ(b.fingers, mul(b.look, -1)), to = sub(b.at, qr(q, PALM));
  for (let t = end + 1; t < 84; t++) { const s = smooth(end, 83, t); K.push([t, {[f]: held(lerp3(lerp3(X, home, s), lerp3(home, to, s), s), qslerp(q1, q, s), {fist: 0})}]); }
  return {hand: f, keys: [...K, [63, {[e]: d[3]}], [66, {[e]: el}], [end - 2, {[e]: el}], [end + 2, {[e]: b.el}]]};
};

// ---- the sword ----
// AN EMPTY BEAT: she carries the sword past him, lifted. It leans to the side it is going to (s: 1 = to her left), is upright on the beat (mid) and leans to the other side. x: where the hand is that carries it
export const lean = (s, x = -.2) => ({at: [x + s * .10, 1.52, .62], dir: [s * .70, .71, .06], edge: 'right', hip: [s * 16, 1, s * 2], chest: [s * 14, 1, s * 5], low: .08, w: .5 - s * .16, ...(x < 0 ? {l: [.56, -.30, .26]} : {})}), mid = (x = -.2) => ({at: [x, 1.60, .62], dir: [0, .99, .10], edge: 'right'});
// out of a blow into the empty beat after it, in one rising way: `early` out of the first blow (her left hand keeps the sword), `late` out of a3's (her right hand takes it over) and on to the last blow
export const early = [[22.2, {at: [.12, 1.50, .66], dir: [-88, 7]}], [25.5, lean(-1, .16)]];
// THE LAST BLOW of every round, from over her head. `end`: he has stopped it, the point sinks into the water beside him. `last` for the row, `alone` when the beat before it was empty: over leads her from there to it
const EDGE = [-.8, .1, .6];
export const last = {wind: {edge: EDGE}, hit: {low: .24, chest: [-2, 10, 0], off: [0, -.32]}, end: {at: [-.34, 1.22, .28], dir: [4, -26], hip: [-6, 11, 0], chest: [-9, 17, 0], low: .34, off: [0, -.36], l: [.54, -.36, .14]}}, alone = {...last, up: 4, back: 4.5, fast: 3.3}, over = [[50, {...lean(.8), edge: EDGE}], [51, {edge: EDGE}], [52, {edge: EDGE}]];
export const late = [[40.5, {at: [.40, 1.66, .52], dir: [-72, -4], edge: 'back', l: [.64, -.36, -.16]}], [42.5, {in: [['r', -.2]], at: [-.16, 1.57, .66], dir: [-86, 18], edge: [-.3, -.6, -.7], l: [.62, -.40, -.14]}], [44.5, lean(-1)], [47, mid()], ...over];
// from its end back to the stance: she stays down until 64, then the sword goes round her right side and up, her hand slides from the end of the handle to its middle
export const up = [[64, {hip: 'keep', chest: 'keep', low: 'keep', w: 'keep', off: 'keep', r: 'keep'}], [64, {at: [-.36, 1.21, .27], dir: [3, -23.5]}], [64.5, {in: [['r', -.6, undefined, {slide: [63, 71]}]]}], [70, {at: [-1.22, 1.08, .74], dir: [-38, -12]}], [74, {at: [-1.22, 1.30, .72], dir: [-72, 8]}],
  [79, {at: [-.84, 1.58, .62], dir: [-88, 42]}], [80, {in: [['r', 0, undefined, {slide: [78, 86]}]]}], [83.5, {at: [-.34, 1.52, .60], dir: [-85, 74]}], [87, S]];
// the first blow, by her left hand: it takes the sword out of the stance
export const FIRST = {up: 9, take: 4.5};

export default ({cut}) => ({p3_fade1: round(1, {hang: limp(1, [-.50, 3.3, 1.2], [.50, 2.15, 1.45], [-.2, 1, .3], [.60, 3.7, 1.25]), keys: [...arms(1), cut('h1', 'high', FIRST), cut('h2', 'side'), cut('h3', 'side', {take: 31}), cut('h4', 'high'), cut('h5', 'top', {...last, wind: {}}), ...up]})});
