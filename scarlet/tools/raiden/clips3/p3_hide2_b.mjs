// p3_hide2_b: p3_hide_b with one blow more: a3 strikes through to her right, there a2 takes the sword and brings it back. All until 42, and how it comes out, stands in p3_hide_a.mjs
import {hiding} from './p3_hide_a.mjs';
export default KIT => { const {clip, OUT, WIND, STAND, change, el} = hiding(KIT), {cut, step} = KIT; return {
  p3_hide2_b: clip('h4', OUT.a3, [...el('a3', [[44, [.45, 1, .3]], [50, [.2, 1, .1]], [53, 'auto']]),
    cut('h3', 'side', {up: 6, back: 5, drift: .1, fast: 3.3, wind: WIND.a3}), cut('h4', 'side', {end: STAND}), ...change(57)], [step('h4', 'r', [-.24, .48, -6])]),
}; };
