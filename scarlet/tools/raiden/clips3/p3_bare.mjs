// p3_bare: empty-handed before him. She only breathes, one breath in 56 ticks as in p3_idle, a little deeper; her left arm is lost and does not move by itself. The sword stands in the water, the halves of the disc lie where p3_last has left them. The next blow ends it
import {AFTER, STAND} from './p3_last.mjs';
const row = (k, a, up, b, down) => [[a, {[k]: up}, {lead: 0}], [b, {[k]: down}, {lead: 0}]];
export default () => ({p3_bare: {alone: true, raw: true, from: {a1: 'off', a2: 'off', a3: 'off'}, dig: [[0, 56, 1.2]], keys: [[0, {...AFTER, ...STAND, l: 'down'}],
  ...row('chest', 13, [.4, 1.2, .15], 40, [-.4, 4.4, -.15]), ...row('hip', 17, [.4, 1, .25], 45, [-.4, 1, -.25]), ...row('w', 16, .52, 44, .48), ...row('low', 13, -.012, 41, .022), ...row('nod', 19, [-.6, -3.6, .2], 47, [.6, -2.2, -.2]), ...row('r', 18, [-.475, -.492, .148], 46, [-.459, -.506, .134])]}});
