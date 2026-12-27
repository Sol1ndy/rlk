// p3_fade2: the second round, a1 is gone: the fourth beat (47) stays empty. What all rounds share stands in p3_fade1.mjs
import {round, arms, limp, late, alone, up, FIRST} from './p3_fade1.mjs';
export default ({cut}) => ({p3_fade2: round(2, {hang: limp(2, [-1.5, 2.95, .8], [-1.1, 2.62, 1.32], [-.5, .9, .1], [-1.60, 3.0, .10]), keys: [...arms(2), cut('h1', 'high', FIRST), cut('h2', 'side'), cut('h3', 'side', {take: 31, flow: false}), ...late, cut('h4', 'top', alone), ...up]})});
