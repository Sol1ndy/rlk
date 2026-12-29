// p3_hide2_a: p3_hide_a with one blow more: a2 strikes through to her left, there a3 takes the sword and brings it back. All until 33, and how it comes out, stands in p3_hide_a.mjs
import {hiding} from './p3_hide_a.mjs';
export default KIT => { const {clip, OUT, WIND, STAND, carry} = hiding(KIT), {cut, step} = KIT; return {
  p3_hide2_a: clip('h4', OUT.a2, [
    // her right hand stays behind her while the arm of a2 passes, and a2 slides to the end of the handle, or it would be bent round her left arm
    cut('h3', 'side', {up: 5.5, back: 5.5, drift: .1, keep: ['r'], wind: WIND.a2}), [41, {r: [-.84, -.22, -.06]}], [44.5, {r: [-.66, -.30, -.30]}], [43, {in: [['a2', -.45, undefined, {slide: [41.5, 44]}]]}],
    cut('h4', 'side', {off: .5, wind: {at: [1.05, 1.92, .5]}, via: {at: [1.30, 1.95, 1.0], dir: [64, 9]}, end: STAND}), ...carry(48)], [step('h4', 'l', [.22, .52, 6])]),
}; };
