// p3_lap3: the fastest lap, nine ticks from thrust to thrust. She leans into it over the sword and stands straight again when the lap closes
import {thrusting} from './p3_ring.mjs';
export default KIT => {
  const S = thrusting(KIT), {smooth, contract} = KIT, N = contract('p3_lap3').len, lean = t => smooth(2, 16, t) * (1 - smooth(N - 12, N - 1.5, t)), base = t => { const k = lean(t); return {...S.STAND, hip: [0, -1 + 4 * k, 0], chest: [0, -3 + 10 * k, 0], nod: [0, 3 - 7 * k, 0], low: -.03 + .09 * k}; };
  return {p3_lap3: {start: S.PLANT, in: S.GRIP, to: S.PLANT, blend: 1, feet: [], dig: [[0, 132, 4]], keys: S.all('p3_lap3', {back: .20, far: 1.2, base, more: [[-1, 'a1']]})}};
};
