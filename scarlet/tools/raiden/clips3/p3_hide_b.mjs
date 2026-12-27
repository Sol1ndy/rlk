// p3_hide_b: the sword goes in at her right and comes out at her left, in a3. All until 42, and how it comes out, stands in p3_hide_a.mjs
import {hiding} from './p3_hide_a.mjs';
export default KIT => { const {clip, OUT, WIND, STAND, carry} = hiding(KIT), {cut} = KIT; return {
  p3_hide_b: clip('h3', OUT.a3, [['show+10', {a2: 'lie'}], cut('h3', 'side', {up: 6, back: 5.5, drift: .1, wind: WIND.a3, end: STAND}), ...carry(50)]),
}; };
