// Scene a, the player's figure (op_a, 740 ticks; tools/story/scene_a.py): kneeling at A_AV with the back to the Shogun.
//   0-147    seen out of its own eyes: head, trunk and sword are not drawn, only the two arms on the water. So the trunk lies flat here: that is where the arms come into the picture as one's own do
//   148      the pose of the next shot, unseen: the hands have left the picture long ago. (The client draws a new pose up to a tick later than a new camera: both in one tick, and the old pose flashes up.
//            Two ticks before, because the first movement after a cut begins two ticks later: the scene lets the hidden parts be seen again at 150, which would repeat a movement that runs already)
//   150      cut: seen from the front, sitting up on the heels and looking round
//   165-300  the voice behind: the head stops dead; listens; then the look over the right shoulder
//   560      out of the picture he has got up and turned round over the left shoulder. From here on he stands where tools/story/a.json says (`player`; the scene puts him there at 540)
//   616-635  the wave comes: the left arm goes up before the face, the light pushes him back
//   636      (unseen: 홍련 stands between him and the lens, and the picture changes at 637) down on the right knee, the arm still before the face
//   656-684  it is over: the arm sinks, he sees her
//   684-717  her right hand takes the left one (688) and does not stop: he is dragged up off the knee and round behind her, low on both feet (700), one step, off the left foot (706) and stretched out after
//            her into the crack. His body goes along the table `him` in a.json (x, y, z, yaw, lean), the joined hands along `hold`
import {A as T} from '../../scarlet_op_a.mjs';
export default (KIT, LEN) => {
  const {REST, groundHip, q, mul, euler} = KIT;
  const LEGS = {lfR: 1, lfL: 1, lR: [72, 0, -5, 157], lL: [72, 0, 5, 157]};                       // on the heels, the toes under him
  const knees = p => { const c = {...REST, ...LEGS, ...p}; return {...LEGS, ...p, hip: [c.hip[0], groundHip(c), c.hip[2]]}; };
  // the trunk and the head on it: the head by where it looks in the room (turned to its right, up, tipped), however the trunk leans
  const face = (tor, turn, up = 0, tip = 0) => { const [x, y, z, w] = q(tor); return {tor, head: euler(mul([-x, -y, -z, w], mul(q([0, turn, 0]), mul(q([up, 0, 0]), q([0, 0, tip])))), [up, turn, tip])}; };
  // ---- the wave and the rescue: feet, hands and eyes are spots of the world
  const at = ([x, y, z]) => [T.player[0] - x, y - T.player[1], z - T.player[2]], spot = (yaw, left, ahead, up = 0) => { const s = Math.sin(yaw * Math.PI / 180), c = Math.cos(yaw * Math.PI / 180); return [ahead * s - left * c, up, ahead * c + left * s]; };
  const after = tr => {
    const WAVE = at([280.5, 202.9, 470]), HER = at([280.6, 202.75, 491.5]), hold = t => { const k = T.hold; let i = 0; while (i < k.length - 2 && k[i + 1][0] <= t) i++; const u = Math.max(0, Math.min(1, (t - k[i][0]) / (k[i + 1][0] - k[i][0]))); return at([1, 2, 3].map(j => k[i][j] + (k[i + 1][j] - k[i][j]) * u)); };
    tr.hold(559, 'tor', 'head', 'hip', 'rot', 'hR', 'hL', 'wR', 'wL', 'pR', 'pL', 'lfR', 'lfL', 'fR', 'fL', 'br', 'look', 'wl', 'aR', 'aL', 'kR', 'kL', 'root', 'lR', 'lL');
    const Y = -118;
    tr.at(560, {root: [0, 0, 0], rot: [2, Y, 0], tor: [-3, -26, 0], head: [0, 0, 0], look: WAVE, wl: 1, hip: [0, -.05, -.02], lfR: 0, lfL: 0, fL: spot(Y, .20, .12), fR: spot(Y, -.22, -.14), kR: [.3, 0, 1], kL: [-.2, 0, 1], wR: 0, wL: 0, aR: [-6, 0, -16, 22], aL: [16, 0, 12, 30], br: 1}, 'l');
    tr.hold(616, 'aL', 'aR', 'tor', 'rot', 'hip', 'wL', 'root', 'fR', 'fL'); tr.at(616, {hL: at([280.98, 202.10, 492.80]), pL: [-.9, -.5, .2]}, 'l');
    tr.at(624, {wL: 1, hL: at([281.12, 202.62, 492.74]), pL: [-.9, -.3, .1], aR: [-24, 0, -34, 26], tor: [2, -28, 0], rot: [5, Y, 0], hip: [0, -.09, -.03]}, 'o');
    tr.at(628, {fR: spot(Y, -.22, -.14), fL: spot(Y, .20, .12), root: [0, 0, 0]}, 'l'); tr.at(635, {fR: spot(Y, -.24, -.14).map((x, i) => x + [0, 0, .20][i]), fL: spot(Y, .20, .12).map((x, i) => x + [0, 0, .15][i]), root: [0, 0, .16], tor: [6, -26, 0], rot: [9, Y, 0], hip: [0, -.17, -.05], aR: [-40, 0, -50, 20], hL: at([281.12, 202.44, 492.90])}, 'i');
    // down on the right knee
    const K = -150, one = {...REST, rot: [0, K, 0], lfR: 1, lR: [-4, 0, -4, 94], lfL: 0};
    const low = groundHip({...one, fL: [0, 3, 0], lfL: 1, lL: [90, 0, 0, 0]});
    tr.at(636, {root: [0, 0, -.12], rot: [4, K, 0], hip: [0, low, 0], tor: [4, -16, 0], lfR: 1, lR: [-4, 0, -4, 94], lfL: 0, fL: spot(K, .13, .40).map((x, i) => x + [0, 0, -.12][i]), fR: spot(K, -.13, -.34, .06), kL: [-.12, .2, 1], look: WAVE, head: [0, 0, 0], wl: 1, wL: 1, hL: at([281.04, 202.36, 492.62]), pL: [-.9, -.4, .1], wR: 0, aR: [-34, 0, -40, 16], br: 0}, 'l');
    tr.at(648, {root: [0, 0, 0], fL: spot(K, .13, .40), tor: [-6, -16, 0], rot: [2, K, 0], hL: at([281.04, 202.32, 492.76])}, 'o');
    tr.at(654, {tor: [-14, -12, 0], rot: [0, K, 0], hL: at([281.04, 202.26, 492.74]), aR: [-10, 0, -34, 24]});
    tr.hold(658, 'hL', 'tor', 'look', 'pL', 'aR'); tr.at(666, {look: HER}); tr.at(672, {tor: [-3, -14, 0], hL: spot(K, .12, .46, .88), pL: [-.7, -.7, -.2], aR: [-4, 0, -16, 24]});
    // his hand in hers
    tr.hold(682, 'hL', 'look', 'pL', 'tor'); tr.at(688, {hL: hold(688), look: at([280.95, 202.6, 492.0]), tor: [-9, -18, 0]});
    for (let t = 689; t <= 717; t++) tr.at(t, {hL: hold(t)}, 'l');
    // up off the knee, dragged round and after her: his way in the table; the arm goes first, the chest after it, then the hips. Low on both feet (700), one step, off the left foot (706)
    tr.hold(689, 'root', 'rot', 'hip', 'tor', 'look', 'aR', 'lfR', 'lR', 'fL', 'fR', 'pL');
    for (const [t, x, y, z, yaw, lean] of T.him) if (t <= 717) tr.at(t, {root: at([x, y, z]), rot: [lean, yaw - 360, 0]}, 'l');
    const foot = (side, t0, t1, [x, z], lift) => { tr.hold(t0, 'f' + side); tr.at(t1, {['f' + side]: at([x, 201, z])}, 'io', {['f' + side]: [0, lift, 0]}); };
    tr.at(692, {tor: [-13, -6, 0]}); tr.at(696, {tor: [-20, 24, 0]}); tr.at(694.5, {hip: [0, -.2, 0]}); tr.at(700, {tor: [-24, 38, 0], hip: [0, -.31, 0]}); tr.at(704, {tor: [-18, 42, 0], hip: [0, -.14, 0]}); tr.at(706, {tor: [-12, 44, 0], hip: [0, -.05, 0]}); tr.at(712, {tor: [-12, 42, 0]});
    tr.hold(693, 'look'); tr.at(696, {look: at([283.2, 202.5, 492.0])}); tr.at(701, {look: at([298, 202.8, 487.3])});
    tr.hold(693, 'lfR'); tr.at(695, {lfR: 0}); foot('R', 694, 697.5, [281.92, 492.86], .16); foot('L', 700.6, 704.8, [283.05, 491.98], .16);
    tr.at(700, {aR: [-40, 0, -16, 26]}); tr.at(703, {aR: [-14, 0, -18, 40]}); tr.at(705.6, {aR: [-44, 0, -18, 22]}); tr.at(708.4, {aR: [-10, 0, -2, 12]}); tr.at(711, {aR: [-4, 0, 2, 10]}); tr.at(716, {aR: [-4, 0, 0, 10]});
    // the right leg folds past the left one, its knee goes up as the left foot kicks; then both trail behind him
    tr.hold(703, 'lfR', 'lL'); tr.at(704.2, {lfR: 1}, 'l'); tr.hold(702, 'lR'); tr.at(703.4, {lR: [-8, 0, -4, 30]}); tr.at(704.8, {lR: [24, 0, -4, 88]}); tr.at(706.4, {lR: [74, 0, -4, 82]}); tr.at(710.2, {lR: [4, 0, -5, 34]}); tr.at(714, {lR: [-8, 0, -5, 22]});
    tr.hold(706, 'lfL'); tr.at(707, {lfL: 1}, 'l'); tr.at(706.2, {lL: [2, 0, 3, 4]}); tr.at(708.5, {lL: [-12, 0, 4, 10]}); tr.at(714, {lL: [-6, 0, 4, 20]});
    tr.at(706, {kL: [-.06, 0, 1], kR: [.06, 0, 1]});
  };
  const op_a = {
    back: 0, cuts: [148, 560, 636], slides: [[628, 635], [636, 648]], far: true, slow: null,
    build: tr => {
      // ---- the hands on the water ----
      tr.at(0, knees({tor: [-86, 0, 0], hR: [.26, .15, 1.10], hL: [-.30, .15, 1.03], wR: 1, wL: 1, pR: [.8, .5, -.3], pL: [-.8, .5, -.3], br: 1}), 'l');
      tr.mv(39, 45, {tor: [-91, 0, 0]}, 'o'); tr.at(62, {tor: [-85.5, 0, 0]}); tr.at(112, {tor: [-83, 0, 0]});       // the pain: the arms give way a little; then they press the body up
      tr.hold(147, 'tor', 'hR', 'hL', 'pR', 'pL', 'head', 'hip', 'br');
      // ---- from the front ----
      const up = [-10, -3, 1];
      tr.at(148, {...knees({tor: up}), ...face([-25, -7, 3], -24, -12, -3), hR: [.2, .43, .36], hL: [-.22, .43, .35], pR: [.8, -.1, -.6], pL: [-.8, -.1, -.6], br: 1}, 'l'); tr.hold(150, 'tor', 'head');
      tr.at(158, {head: face([-17, -5, 2], -13, -7, -2).head}, 'i'); tr.at(170, {tor: up}, 'io'); tr.at(171, {head: face(up, 0, -3).head}, 'l');
      tr.at(172, {br: 1}); tr.at(175, {br: .15});                                                  // the voice: the head stands still, and so does the breath
      tr.mv(195, 200, face([-7, -2, 0], 0, 2), 'o');                                                // 「어떻게 들어온 거지?」: it is behind
      tr.mv(232, 276, {head: face([-7, -2, 0], 11, 1).head});                                       // listening: the head creeps round
      tr.mv(283, 299, {head: face([-5, 26, 0], 86, 0, 0).head}); tr.mv(286, 301, {tor: [-5, 26, 0]}); tr.mv(286, 300, {hR: [.43, .39, -.10], pR: [.5, 0, -.9]}, 'io', {hR: [.03, .05, 0]});
      tr.at(330, face([-6, 28, 1], 89, -1, 1), 'o'); tr.mv(300, 330, {br: .5});
      after(tr);
    },
  };
  return {op_a};
};
