// p3_round: back to back. She sets the great sword into the water before her and stands behind it, both hands on the handle; the black arms do the work, one thrust every nine ticks, each into its own vortex. After the last one she takes the sword up again
import {thrusting} from './p3_ring.mjs';
export default KIT => {
  const {give, add, mul, way, OVER} = KIT, held = (hand, dir, s) => ({at: add(hand, mul(way(...dir), s)), dir}), S = thrusting(KIT), {L0} = S, bare = L => L.map(([t, c, o]) => [t, Object.fromEntries(Object.entries(c).filter(([k]) => !/^foot/.test(k))), o]);
  return {p3_round: {feet: [], dig: [[8, 86, 4]], keys: [
    give(4), [8, {in: [['r', .06, undefined, {slide: [4, 8]}]]}], [12, {in: S.GRIP}],
    [6, {at: [-.84, 1.86, .42], dir: [-52, 58]}, L0], [8.5, {at: [-.50, 2.02, .56], dir: [30, 40], chest: [4, -8, 0]}, L0], [10.8, {at: [-.24, 1.96, .54], dir: [84, -30], chest: [2, -4, 0]}, L0], [12.6, {...S.SWORD}, L0], [79.5, {...S.SWORD}, L0],
    [6.8, {a3: OVER}], [6, {a2: 'keep'}], [9, {a1: 'keep'}], ...bare(S.all('p3_round', {from: 13, to: 79, since: {a3: 15, a2: 15, a1: 19}, until: {a2: 62, a1: 71, a3: 79}, base: () => S.STAND})),
    [72, {a2: 'lie'}], [81, {a1: 'lie'}], [80, {in: [['r', .06]]}, {off: .6}], [85.5, {in: [['r', -.74, undefined, {slide: [80, 85.5]}]]}], [81.6, {a3: ['road', {at: [.85, 3.20, .75]}]}], [84.2, {a3: ['road', {at: [-.55, 3.10, .95]}]}], [87.6, {in: [['a3', 0, undefined, {lead: 3.4}]]}, {off: .6}], [76, {el_a3: 'auto'}], [78, {el_a3: [.6, -1, -.25]}], [90, {el_a3: [.6, -1, -.25]}], [91, {el_a3: 'auto'}],
    [81.6, {at: [-.22, 1.92, .55], dir: [84, -30], hip: [4, -1, 0], chest: [6, -6, 0]}, L0], [83.1, {at: [-.32, 1.94, .60], dir: [68, 8]}, L0], [84.7, {...held([-.60, 1.42, .60], [24, 48], .62), hip: [6, 2, 0], chest: [6, 2, 0], low: .06}, L0], [86.2, {...held([-.88, 1.12, .42], [-66, 66], .75), hip: [-6, 2, -1], chest: [-8, 2, -2], low: .05}, L0], [88.4, {at: [-1.48, 1.60, .26], dir: [-64, 76], hip: [-3, 1, 0], chest: [-4, 1, 0], low: .01, l: [.48, -.46, .12]}, L0], [90, {r: [-.45, -.44, .14]}, L0]]}};
};
