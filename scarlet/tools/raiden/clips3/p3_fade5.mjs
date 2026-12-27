// p3_fade5: the last round, only her right hand is left. Four beats go by in which she stands and breathes and the heavy sword sways a little in the one hand; at 44 she lifts it over her right shoulder, at 56 it falls. What all rounds share stands in p3_fade1.mjs
import {round, last, up, S} from './p3_fade1.mjs';
const breath = [[10, 1], [20, -1], [31, 1], [40, -.6]].map(([t, s]) => [t, {at: [S.at[0], S.at[1] + .012 * s, S.at[2]], dir: [90 - 90 * s, 88.4 - .4 * s], chest: [0, -.9 * s, 0], low: .03 - .014 * s}]);
// He has to see from the front that she lifts it: the blade does not only lean back over her head, it tips over her right shoulder, stands there out beside the disc, its flat side to him, and comes down over the top
const wind = {at: [-.50, 1.82, .02], dir: [-128, 46], edge: [-.8, .1, .6], hip: [-16, -5, 3], chest: [-22, -9, 7], off: [-.02, -.12]}, via = {dir: [-20, 84], at: [-.42, 1.92, -.02]};
export default ({cut}) => ({p3_fade5: round(5, {feet: [['r', 43, 49, [-.28, -.16, -12]], ['l', 49, 54, [.20, .34, 4], {lift: .14}], ['r', 70, 77, 'rest'], ['l', 76, 84, 'rest']],
  keys: [...breath, [43.5, {...S, low: .05, chest: [0, 2, 0]}], [51, {edge: wind.edge}], [52, {edge: wind.edge}], [53.9, {edge: 'fwd'}], cut('h1', 'top', {...last, wind, via, up: 7.5, fast: 3.3, keep: ['l']}), ...up]})});
