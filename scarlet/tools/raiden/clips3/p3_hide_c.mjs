// p3_hide_c: the longest wait. The sword comes out over the top of the disc, in a1, and falls steeply from her right. All until 50, and how it comes out, stands in p3_hide_a.mjs
import {hiding} from './p3_hide_a.mjs';
export default KIT => { const {clip, OUT, WIND, STAND, change, el, firm, road} = hiding(KIT), {cut} = KIT; return {
  p3_hide_c: clip('h3', OUT.a1, [
    ...el('a1', [[50, [1, .35, 0]], [52, [.5, .8, .3]], [55, [.5, .8, .3]], [58, [.2, 1, .1]], [62, [.3, 1, .4]], [64, [.3, 1, .4]], [65, 'auto']]),
    cut('h3', 'high', {up: 6, back: 5.5, drift: .07, wind: WIND.a1, hit: {at: [-.74, 2.00, .57]}, end: {at: [0, 1.32, 1.30], ...STAND}}), ...change(58, {take: 6, late: 1}),
    // The blade comes back across before her, right through where the elbow of a1 stood: a1 has let go by then and folds up to her left out of its way. It is off the handle at once (`out`: only the first key of a hold may say so, this one)
    [48.9, {in: [['a1', -.5, 45, {lead: 4, out: 3}]]}], [66, {a1: road([-.55, 2.10, .95])}], [67, {a1: road([-.10, 2.18, .85])}], [68, {a1: road([.35, 2.24, .62])}], [69.5, {a1: road([.68, 2.28, .38])}],
    ...firm('a1', [[65, [-.15, .64, .84]], [66, [.18, .72, .83]], [67, [.47, .68, .69]], [68, [.62, .73, .51]], [69, [.65, .85, .31]]])]),
}; };
