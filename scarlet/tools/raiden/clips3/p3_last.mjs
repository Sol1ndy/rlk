// p3_last: the last blow of the fading beats is stopped as well. The sword leaves her one hand, turns once over in the air and comes down with the point first into the crack of the disc behind her (10). The disc parts there (14): the upper half slides off at her right and falls on its
// face, the lower one drops, touches the water and goes over backwards; the sword falls out between them and stands in the water at her left. From 24 on she stands empty-handed and looks at him
import {add, mul, qa, qr, lerp, unit} from '../raiden_kit.mjs';
const L0 = {lead: 0}, STOP = {stop: true, lead: 0};
// IN THE CRACK: the crack rises 35 degrees to her left. .6 of the sword's way goes through the disc, .8 along the crack, its flat lies in it. MID: its middle, 1.4 up from the grip, about which it turns. SPIN, TURN: the one turn that leads there from the blow, the point up first and then over
const DISC = [0, 2.50, -1.03], IN = {dir: [-.655, -.459, -.600], edge: [.491, .344, -.800]}, SPIN = [-.829, .466, .308], TURN = 231.7, MID = [1.03, 3.22, -.20], about = (m, dir, s = 1.4) => ({at: add(m, mul(unit(dir), -s)), dir});
// thrown: its middle falls like a stone, the turn is even
const fly = t => { const u = t / 10, q = qa(SPIN, -TURN * (1 - u)); return {...about([lerp(-.27, MID[0], u * u), 1.51 + .971 * t - .08 * t * t, lerp(1.25, MID[2], u)], qr(q, IN.dir)), edge: qr(q, IN.edge)}; };
// it quivers in the crack: d degrees up and down, z with the disc
const stuck = (d, z) => about(add(MID, [0, 0, z]), qr(qa([.574, -.819, 0], d), IN.dir));
// its point stands fast in the ground under the water, the handle sways about it
const stands = dir => about([1.33, -.75, -.80], dir, 4);
// HOW IT ALL LIES AT THE END (p3_bare goes on with it), and how she stands: upright, her eyes on him, neither a guard nor a step away
const FLOOR = {...stands([.06, -.98, -.17]), edge: [.985, .06, 0]}, A = [[-1.12, -2.34, 1.11], [-50, 58, -69]], B = [[-.14, -2.53, -1.84], [-35, -74, 52]];
export const AFTER = {...FLOOR, disc_pin: 1, disc_at: DISC, disc: [0, -2, 0], gap: .16, 'size.yoke': 0, 'move.disc_a': A[0], 'turn.disc_a': A[1], 'move.disc_b': B[0], 'turn.disc_b': B[1]};
export const STAND = {hip: [0, 1, 0], chest: [0, 3, 0], nod: [0, -3, 0], low: 0, w: .5, off: [0, 0], r: [-.465, -.50, .14], eyes: [0, 1.62, 2.4]};
const half = (n, L) => L.map(([t, m, r, o]) => [t, {['move.' + n]: m, ['turn.' + n]: r}, {lead: 0, ...o}]), NONE = [[0, 0, 0], [0, 0, 0], {stop: true}];
export default () => ({p3_last: {
  from: ['p3_fade5', 'h1'], alone: true, raw: true, last: true, dig: [[17, 40, 1.2]], to: {...AFTER, ...STAND},
  // the sword is meant to stick in the disc
  ok: [['stick-1', 'split+4', 'sword in disc']],
  feet: [['r', 1, 5.5, [-.34, -.34, -14], {lift: .1}], ['l', 15.5, 21, 'rest'], ['r', 18.5, 24, 'rest']],
  keys: [
    [.5, {in: []}, {off: 0}], ...[1, 2, 3, 4, 5, 6, 7, 8, 9].map(t => [t, fly(t), L0]), [10, fly(10), STOP], [11, stuck(4, -.10), L0], [12, stuck(-3, -.03), L0], [13, stuck(1.5, -.06), L0], [14, stuck(0, -.05), L0],
    // out of the crack it falls with the point first; it stands in the water from 20 on
    [16, about([1.16, 3.06, -.10], [-.53, -.68, -.50]), L0], [17.2, about([1.27, 2.81, -.06], [-.30, -.87, -.39]), L0], [18.5, about([1.36, 2.44, -.12], [-.02, -.965, -.26]), L0], [18.5, {edge: FLOOR.edge}], [20, stands([.08, -.985, -.145]), L0], [21.5, stands([.04, -.98, -.19]), L0], [23, stands([.075, -.98, -.155]), L0], [25, stands([.05, -.98, -.178]), L0], [28, FLOOR, STOP],
    // the disc is led by hand all the time: it stays back, away from her head, while she is thrown back; the sword knocks it back once more, the crack springs open and shuts half again
    [.5, {disc_pin: 1, disc_at: [.06, 2.35, -1.12], disc: [-3, 4.5, -.5]}, L0], [2, {disc_at: [.03, 2.36, -1.26], disc: [-4, 0, 1]}, L0], [4.5, {disc_at: [0, 2.39, -1.36], disc: [-5, -5, 3]}, L0], [9, {disc_at: DISC, disc: [0, -2, 0]}, STOP], [11, {disc_at: add(DISC, [0, -.05, -.14]), disc: [0, -8, 0]}, L0], [12.5, {disc_at: add(DISC, [0, 0, -.03]), disc: [0, -1, 0]}, L0], [14, {disc_at: DISC, disc: [0, -2, 0]}, STOP],
    [9.5, {gap: .02}, STOP], [10.5, {gap: .12}, L0], [12, {gap: .07}, L0], [14, {gap: .16, 'size.yoke': 1}, STOP], [14.5, {'size.yoke': 0}, STOP],
    ...half('disc_a', [[14, ...NONE], [16, [-.22, -.16, .02], [0, 1, -2]], [18, [-.66, -.50, .08], [-4, 5, -10]], [20, [-1.00, -1.10, .25], [-14, 16, -26]], [22, [-1.15, -1.85, .60], [-32, 38, -48]], [23.5, [-1.14, -2.25, .98], [-46, 54, -64]], [24.5, ...A], [26, [-1.12, -2.29, 1.11], [-49, 54, -66]], [28, ...A, STOP]]),
    ...half('disc_b', [[14, ...NONE], [15.5, [.05, -.05, -.05], [0, -3, 0]], [17.5, [.06, -.42, -.15], [-4, -8, 2]], [19.5, [.06, -1.02, -.30], [-8, -18, 5]], [21.5, [0, -1.42, -.92], [-18, -39, 21]], [23.5, [-.09, -1.98, -1.43], [-28, -60, 40]], [25.5, ...B], [26.5, [-.14, -2.46, -1.82], [-34, -70, 49]], [28.5, ...B, STOP]]),
    // her body: the block throws the arm up and the chest back, she looks after the sword
    [1.5, {r: [-.50, .55, .34], hip: [-6, 0, -2], chest: [-12, -4, -6], low: .20, w: .5, off: [0, -.34], eyes: [.2, 3.2, 1.6]}, L0], [4, {r: [-.56, .66, .06], hip: [-10, -4, -2], chest: [-14, -9, -5], low: .13, w: .62, off: [0, -.26], eyes: [.3, 4.4, .9]}, L0],
    // it strikes the disc and drags her back by the shoulders
    [8, {r: [-.66, .20, .10], hip: [-4, -2, 0], chest: [-4, -4, 0], low: .10, off: [0, -.18], eyes: [1.0, 3.9, .3]}, L0], [11, {r: [-.70, .02, .16], hip: [2, -5, 0], chest: [4, -7, 2], low: .20, off: [0, -.13]}, L0], [13.5, {hip: [0, -3, 0], chest: [2, -5, 1], low: .13, eyes: [.5, 2.6, 1]}, L0],
    // the weight is gone: she falls forward, rises, breathes out once
    [16.5, {r: [-.52, -.42, .34], hip: [0, 9, 0], chest: [0, 15, 0], low: .22, w: .5, off: [0, -.12], nod: [0, 6, 0], eyes: [0, 1.0, 2.0]}, L0], [20, {hip: [0, 6, 0], chest: [0, 11, 0], low: .13, nod: [0, 8, 0], eyes: [0, 1.0, 2.0]}, L0], [24, STAND, L0],
    [31, {chest: [0, 5.5, 0], low: .018, nod: [0, -1.5, 0], r: [-.460, -.507, .132]}, L0],
  ]}});
