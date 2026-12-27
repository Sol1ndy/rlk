// p3_fade4: the fourth round, she has only her own two hands: three beats in the middle (29 38 47) stay empty. What all rounds share stands in p3_fade1.mjs
import {round, arms, lean, mid, early, over, alone, up, FIRST} from './p3_fade1.mjs';
// Her own left arm hangs in this round, as the black ones do. It has flown up against the last blow; at `drop` it falls and dangles, and she leans to that side, so that his lens sees it beside her and not before her body
const hang = {hand: 'l', keys: [[60, {l: 'keep', el_l: 'keep', stiff: 0}], [61, {stiff: 1}], [62.5, {l: [.80, .30, .06]}], [64.5, {l: [.82, -.06, .20]}], [66.5, {l: [.66, -.42, .28]}], [68.5, {l: [.46, -.56, .30]}], [70.5, {l: [.44, -.55, .30]}], [74, {l: [.66, -.48, .14]}], [76.5, {l: [.60, -.50, .16]}], [79, {l: [.70, -.32, .24]}], [81.5, {l: [.72, .02, .24]}]]};
// free: the check takes a blow so long after the one before it for a first one and wants the sword to stand still before it. Here it comes out of the empty beat as in the rounds before, where the same blow (h4 of p3_fade2, h3 of p3_fade3) is looked at
export default ({cut}) => ({p3_fade4: round(4, {hang, free: ['h2'], keys: [...arms(4), cut('h1', 'high', {...FIRST, flow: false}),
  ...early, [29, mid(.14)], [33.5, lean(1, .10)], [38, mid(0)], [41.5, {in: [['r', .15], ['l', -.35]]}], [42.5, lean(-1, -.10)], [47, mid(-.12)], [49, {in: [['r', .15]]}], ...over,
  [52, {l: [.55, .02, .36]}], [55, {l: [.74, .16, .16]}], [58, {l: [.80, .44, .02]}], [62, {l: [.80, .42, 0]}], cut('h2', 'top', {...alone, keep: ['l']}), ...up,
  [68, {chest: [-7, 12, 9]}], [73, {chest: [-3, 6, 15], hip: [-2, 5, -3]}], [79, {chest: [0, 2, 9]}], [80, {stiff: 0}], [84, {stiff: 1}]]})});
