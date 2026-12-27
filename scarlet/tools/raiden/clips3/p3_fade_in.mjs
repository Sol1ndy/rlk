// p3_fade_in: she takes the sword before her and all her hands open like a fan, a1 over the top of the disc to her right, a3 under it to her left. From 14 on nothing moves: here he learns how many beats will come. The stance is that of p3_fade1
import {S, FAN, AUTO} from './p3_fade1.mjs';
const road = (at, el) => ['road', {at, el}];
export default ({give}) => ({p3_fade_in: {to: {...S, ...FAN}, feet: [], keys: [give(4), [10, {in: [['r', 0, undefined, {slide: [7, 13]}]]}], [11, S],
  [2, {a1: 'lie'}], [6.5, {a1: road([1.60, 3.95, -.42], [.6, .8, 0])}], [10, {a1: road([.35, 5.15, -.36], [-.2, 1, 0])}], [5, {a2: 'lie'}], [6, {a3: road([.45, .95, -.42], [.9, .2, .1])}], [9.4, {a3: road([1.95, 2.10, -.34], [1, -.2, .1])}],
  [6, {l: [.56, -.22, .12]}], [10, AUTO], [14, FAN]]}});
