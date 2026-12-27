// p3_fade3: the third round, a1 and a2 are gone: the second beat (29) and the fourth (47) stay empty. What all rounds share stands in p3_fade1.mjs
import {round, arms, limp, lean, mid, early, late, alone, up, FIRST} from './p3_fade1.mjs';
export default ({cut}) => ({p3_fade3: round(3, {hang: limp(3, [1.5, 2.3, 1.0], [.95, 1.85, 1.45], [1, .3, .1], [1.65, 2.5, .95]), keys: [...arms(3), cut('h1', 'high', {...FIRST, flow: false}),
  // her left hand carries the sword past the empty beat and gives it to a3 at her left
  ...early, [29, mid(.16)], [32.5, lean(1.25, .16)], cut('h2', 'side', {up: 4, back: 4, take: 33.5, lead: 8, flow: false, wind: {edge: 'right'}}),
  ...late, cut('h3', 'top', alone), ...up]})});
