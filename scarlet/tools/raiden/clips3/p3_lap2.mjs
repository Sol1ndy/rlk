// p3_lap2
import {thrusting} from './p3_ring.mjs';
export default KIT => { const S = thrusting(KIT); return {p3_lap2: {start: S.PLANT, in: S.GRIP, to: S.PLANT, blend: 1, feet: [], dig: [[0, 132, 4]], keys: S.all('p3_lap2', {back: .27, far: 1.1, more: [[-1, 'a1']]})}}; };
