// p3_hide2_c: p3_hide_c with one blow more: a1 strikes down to her left, her own right hand waits there and brings the sword back, low and rising. All until 50, and how it comes out, stands in p3_hide_a.mjs
import {hiding} from './p3_hide_a.mjs';
export default KIT => { const {clip, OUT, WIND, change, el, road} = hiding(KIT), {cut, home, step} = KIT; return {
  p3_hide2_c: clip('h4', OUT.a1, [
    ...el('a1', [[50, [1, .35, 0]], [52, [.5, .8, .3]], [55, [.5, .8, .3]], [58, [.2, 1, .1]], [61, [-.2, 1, .2]], [63, [-.5, .8, .2]], [66, [-.3, .9, 0]], [69, 'auto']]),
    cut('h3', 'high', {up: 6, back: 5.3, drift: .07, keep: ['r'], wind: WIND.a1, hit: {at: [-.74, 2.12, .57], dir: [19, -24]}, past: [{at: [0, 1.32, 1.30], dir: [74, -6]}]}),
    // her right hand comes out from behind her in time, waits before her breast and takes the sword at the end of the handle; it slides up to the guard as it strikes
    [51.5, {r: 'behind'}], [55, {r: [-.48, -.18, .22]}], [59, {r: [-.46, -.14, .34]}], [64.5, {in: [['r', .2, undefined, {slide: [61.5, 64.5]}]]}],
    [64.5, {a1: road([-.80, 2.60, 1.05])}], [67.5, {a1: road([.10, 3.60, .45])}], [73, {a1: 'lie'}],
    // a backhand from her left: level it would drive the end of the handle through the disc, so it stays under the rim
    cut('h4', 'side', {from: 'left', s: -.5, even: 1, wind: {at: [-.05, 1.30, 1.10], dir: [98, -2]}, via: {at: [-.40, 1.02, .82], dir: [66, 0]}, hit: {at: [-.80, .99, .18], dir: [24, 6], chest: [-4, 5, -2]}, past: [{at: [-.90, .92, .02], dir: [-30, 9]}], end: {at: [-.90, .92, -.15], dir: [-82, 8]}}), home('end-1', 13)], [step('h4', 'l', [.24, .56, 6])]),
}; };
