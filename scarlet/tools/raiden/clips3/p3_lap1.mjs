// p3_lap1
import {thrusting} from './p3_ring.mjs';
export default KIT => { const S = thrusting(KIT); return {p3_lap1: {start: S.PLANT, in: S.GRIP, to: S.PLANT, blend: 1, feet: [], dig: [[0, 132, 4]], keys: S.all('p3_lap1', {back: .34, far: .85, more: [[-1, 'a1']]})}}; };
