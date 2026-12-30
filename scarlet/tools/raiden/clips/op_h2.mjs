// 라이덴 at the end of the last fight (tools/story/scene_h2.py): op_h2, 324 .. 1790 of scene h, and op_h3, 1790 .. 1985. The keys are written in the scene's own ticks. She has nothing in her hands any more: for the first time they are free.
//   op_h2  324 the hands come up before her, open; she looks at them (201); 366 they sink, the eyes go to the two      412 (202) the weight goes to the other foot, at the thought the eyes go away over the water and come back
//          592 (203) the eyes sink into the water and stay there      727-1085 she listens: to 홍련 at 205, to the sword he lowers at 206      1086-1200 (207) the hands find each other before her, she bows, not deep, and comes up again
//          1205 (208) one hand comes away and lies on her breast      1315 (209) it sinks; the left foot goes back, half aside, and the left hand opens: she gives the way free      1421-1600 a nod to him, then 홍련
//          1611 (212) the right arm goes up, the hand open to the two; from 1662 on the wind goes to the tear; the hand stays until it has shut
//   op_h3  the hand sinks; she turns round to the great vortex and goes four steps; stands (1851); from 1853 she looks back over her left shoulder
const T0 = 324, T1 = 1790;
export default ({smooth}) => {
  const FREE = {size: 0, hold_r: 0, hold_l: 0};
  const HANG_R = [-.40, -.56, .05], HANG_L = [.40, -.56, .05];
  const FAR = [0, 1.62, 7], HR = [1.75, 1.62, 6.9], HAND = [-.02, 1.02, .62];
  const START = {...FREE, low: .012, w: .5, off: [0, 0], hip: [0, 0, 0], chest: [0, 5, 0], nod: [0, 12, 0], look: 1, eyes: HAND, free_r: [-.27, -.44, .30], free_l: [.27, -.46, .28], el_r: [0, 0, 0], el_l: [0, 0, 0], foot_l: [.13, .03, 6], foot_r: [-.13, -.05, -9]};
  const K = [];
  const at = (t, ch, o = {lead: 0}) => K.push([t, ch, o]);
  // she breathes, and never stands quite still: a slow wave on the chest and the hips over [a, b], round what stands there
  const breathe = (a, b, {hip = [0, 0, 0], chest = [0, 2, 0], low = .012, w = .5, sway = 1} = {}) => { let i = 0; for (let t = a; t <= b; t += 19, i++) { const s = i % 2 ? 1 : -1, c = [1, .5, -1, -.5][i % 4] * sway; at(t, {chest: [chest[0] + .5 * c, chest[1] - 1.1 * s, chest[2] + .3 * c], hip: [hip[0] + .4 * c, hip[1], hip[2] + .3 * c], low: low + .003 * s, w: w + .02 * c}); } };

  // ---- 324-404 her hands ----
  at(340, {free_r: [-.21, -.31, .39], free_l: [.21, -.33, .37], el_r: [-.5, -.4, 0], el_l: [.5, -.4, 0], chest: [0, 6, 0], nod: [0, 15, 0], eyes: HAND});
  at(356, {free_r: [-.19, -.29, .41], free_l: [.20, -.32, .38], chest: [1, 5, 0], nod: [1, 16, 0], eyes: HAND});
  at(364, {free_r: [-.20, -.31, .40], free_l: [.20, -.33, .37], look: 1, eyes: HAND});
  at(374, {eyes: FAR, nod: [0, 4, 0]}); at(378, {chest: [0, 2, 0]}); at(386, {free_r: [-.36, -.53, .14], free_l: [.36, -.53, .13], nod: [0, 1, 0]}); at(394, {free_r: HANG_R, free_l: HANG_L, el_r: [0, 0, 0], el_l: [0, 0, 0]});
  // ---- 412-574 (202) ----
  at(396, {hip: [0, 0, 0], low: .012, w: .5}); at(412, {hip: [2, 0, 1.4], chest: [-2, 2, -1.6], w: .40, low: .02}); at(436, {nod: [0, 0, 1.5], eyes: FAR});
  at(452, {nod: [6, 4, 3], chest: [2, 3, -1.6], eyes: FAR}); at(470, {eyes: [2.4, .9, 6], nod: [8, 5, 3]}); at(498, {eyes: [2.6, .8, 6], nod: [8, 6, 3], hip: [2, 0, 1.4], w: .41}); at(512, {eyes: FAR, nod: [0, 2, -1], chest: [-1, 2, -1.4]});
  at(516, {free_l: HANG_L}); at(534, {free_l: [.27, -.30, .36], el_l: [.5, -.4, 0], chest: [1, 3, -1]}); at(546, {nod: [1, 8, 1]}); at(558, {free_l: [.31, -.36, .32], el_l: [.4, -.4, 0]}); at(566, {nod: [-1, 2, -2]}); at(576, {free_l: HANG_L, el_l: [0, 0, 0], chest: [-1, 1, -1], nod: [-2, 3, -2], w: .42, low: .018});
  // ---- 592-711 (203) into the water ----
  at(588, {eyes: FAR, nod: [0, 2, 0]}); at(614, {eyes: [.9, .75, 3.6], nod: [0, 0, 0], chest: [1, 4, 0]}); at(642, {eyes: [1.0, .55, 3.4], nod: [1, 1, 1], w: .46}); at(662, {eyes: [1.05, .5, 3.3], nod: [2, 6, 1], chest: [2, 6, 0], low: .024}); at(686, {eyes: FAR, nod: [0, -1, -1], chest: [0, 2, 0], low: .014, w: .5}); at(712, {eyes: FAR, nod: [0, 2, 0], chest: [1, 2, 0], w: .53});
  // ---- 720-1085 she listens ----
  at(736, {eyes: FAR, nod: [0, 3, 0]}); breathe(740, 1064, {hip: [-1, 0, -.8], chest: [1, 2, .8], w: .56}); at(858, {eyes: FAR, nod: [0, 2, 0]}); at(874, {eyes: HR, nod: [0, 2, 0]}); at(940, {eyes: HR}); at(958, {eyes: FAR, nod: [0, 2, 0]}); at(1010, {eyes: FAR}); at(1028, {eyes: [-.3, .85, 6.2], nod: [0, 3, 0]}); at(1064, {eyes: [-.3, .85, 6.2]});
  // ---- 1086-1200 (207) the bow ----
  at(1070, {free_r: HANG_R, free_l: HANG_L}); at(1090, {eyes: FAR, nod: [0, 1, 0]}); at(1098, {free_r: [-.05, -.45, .27], free_l: [.07, -.47, .25], el_r: [-.4, -.2, 0], el_l: [.4, -.2, 0]});
  at(1116, {eyes: FAR, look: 1, hip: [0, 0, 0], chest: [0, 2, 0], low: .012, w: .5, nod: [0, 3, 0]});
  at(1140, {hip: [0, 8, 0], low: .03}); at(1142, {chest: [0, 10, 0], look: .15, nod: [0, 16, 0]}); at(1160, {hip: [0, 9, 0], chest: [0, 11, 0], look: .1, nod: [0, 18, 0], low: .032});
  at(1184, {hip: [0, 1, 0], low: .014}); at(1188, {chest: [0, 2, 0]}); at(1194, {look: 1, nod: [0, 2, 0], eyes: FAR});
  // ---- 1205-1300 (208) the right hand on her breast ----
  at(1202, {free_r: [-.05, -.45, .27], free_l: [.07, -.47, .25], el_r: [-.4, -.2, 0], el_l: [.4, -.2, 0]}); at(1222, {free_r: [.03, -.19, .23], el_r: [-.6, -.5, .1], free_l: [.30, -.54, .12]}); at(1232, {free_l: HANG_L, el_l: [0, 0, 0], chest: [2, 1, 1], nod: [-2, 1, -2]});
  at(1262, {free_r: [.03, -.18, .23], chest: [2, 0, 1.4], nod: [-2, 0, -3], w: .44, low: .014}); at(1290, {free_r: [.03, -.20, .235], chest: [2, 2, 1], nod: [-1, 2, -2], hip: [1, 0, 0], el_r: [-.6, -.5, .1]});
  // ---- 1315-1412 (209) the way is free: she steps back with the left foot, half aside, and the left hand opens ----
  at(1308, {free_l: HANG_L, el_l: [0, 0, 0]}); at(1318, {free_r: [-.18, -.46, .20], el_r: [-.4, -.3, 0]}); at(1332, {w: .72, hip: [4, 1, 0], free_r: HANG_R, el_r: [0, 0, 0]}); at(1336, {free_l: [.30, -.34, .36], el_l: [.4, -.4, 0]});
  at(1350, {hip: [17, 0, 0], chest: [4, 1, 0], w: .50, nod: [-3, 2, 0]}); at(1356, {free_l: [.55, -.31, .27]}); at(1382, {free_l: [.57, -.34, .24], hip: [18, 0, 0], chest: [4, 0, -1], w: .44}); at(1404, {free_l: HANG_L, el_l: [0, 0, 0]});
  // ---- 1412-1600 a nod to him; 홍련 comes forward ----
  at(1420, {nod: [-2, 2, 0], hip: [17, 0, 0], chest: [2, 1, 0]}); at(1432, {nod: [-2, 8, 0], chest: [2, 3, 0]}); at(1446, {nod: [-1, 1, 0], chest: [2, 1, 0]}); at(1474, {eyes: FAR}); at(1490, {eyes: [1.6, 1.6, 6.4], nod: [0, 1, 0]}); breathe(1462, 1592, {hip: [15, 0, 0], chest: [1, 2, 0], w: .52}); at(1590, {eyes: [1.6, 1.6, 6.4], nod: [0, 2, 0]});
  // ---- 1611-1700 (212) the hand ----
  at(1604, {eyes: [.9, 1.6, 6.6], nod: [0, 4, 0]}); at(1612, {free_r: HANG_R, el_r: [0, 0, 0], nod: [0, 5, 0]}); at(1622, {hip: [8, 0, 0], chest: [3, 1, 0], nod: [0, 1, 0]}); at(1626, {free_r: [-.33, -.38, .34], el_r: [-.5, -.4, 0]});
  at(1644, {free_r: [-.33, -.03, .56], el_r: [-.4, -.7, 0], hip: [-6, 1, 0], chest: [8, 1, 1], w: .40}); at(1656, {free_r: [-.32, .0, .57], hip: [-5, 1, 0], chest: [9, 0, 1]});
  at(1666, {eyes: [.9, 1.7, 8]}); at(1684, {free_r: [-.33, -.02, .565], chest: [8, 0, 1]}); at(1700, {eyes: [.2, 1.7, 8], w: .42, low: .016}); at(1730, {free_r: [-.32, .01, .565], chest: [9, -1, 1], nod: [0, 1, 1]}); at(1760, {free_r: [-.33, -.01, .565], chest: [8, 0, 1], eyes: [0, 1.7, 8], nod: [0, 2, 0], low: .014});
  at(1789, {free_r: [-.33, -.02, .565], hip: [-5, 1, 0], el_r: [-.4, -.7, 0], w: .42, free_l: HANG_L, el_l: [0, 0, 0], look: 1});
  const HELD = {...FREE, low: .014, w: .42, off: [0, 0], hip: [-5, 1, 0], chest: [8, 0, 1], nod: [0, 2, 0], look: 1, eyes: [0, 1.7, 8], free_r: [-.33, -.02, .565], el_r: [-.4, -.7, 0], free_l: HANG_L, el_l: [0, 0, 0]};
  // the first wind (324-400, it dies away) blows to her right; the wind to the tear (1662-1790) blows from her to the two
  const wave = (t, a, b) => Math.sin(t * a + b);
  const draft = t => { const s = t + T0, k = 1 - smooth(340, 410, s), p = smooth(1660, 1676, s), v = .010 + .008 * wave(s, .11, 0);
    return {braid: [-(.030 + .012 * wave(s, .21, 0)) * k + v * .3, .012 * k, (.050 + .020 * wave(s, .27, 1)) * p + .004 * wave(s, .07, 1)], tl_l: [-(.034 + .012 * wave(s, .23, 1)) * k + .008 * p, .010 * k + .012 * p, (.050 + .018 * wave(s, .25, 0)) * p], tl_r: [-(.034 + .012 * wave(s, .2, 2)) * k - .008 * p, .010 * k + .012 * p, (.050 + .018 * wave(s, .24, 3)) * p]}; };

  // ==== op_h3 ====
  // the hand sinks, she turns round to the north over her left side, then four slow steps; the last foot comes beside the other and turns out: the hips go back a little, the chest further, the head as far as it goes
  const h3 = () => {
    const R = [], h = (t, ch, o = {lead: 0}) => R.push([t - T1, ch, o]);
    h(1790, HELD); h(1797, {free_r: [-.33, -.03, .565], eyes: [0, 1.7, 8], look: 1, nod: [0, 3, 0]}); h(1808, {free_r: [-.31, -.32, .40], look: 1, nod: [0, 7, 0], chest: [4, 3, 0]}); h(1818, {free_r: HANG_R, el_r: [0, 0, 0], look: 0, nod: [10, 6, 0]});
    h(1805, {hip: [-5, 1, 0]}); h(1813, {hip: [62, 1, 0], chest: [8, 3, 0], low: .03}); h(1821, {hip: [142, 1, 0], chest: [10, 2, 0]}); h(1829, {hip: [183, 0, 0], chest: [0, 2, 0], nod: [0, 4, 0], low: .02});
    for (const [t, s] of [[1826, 1], [1834, -1], [1842, 1], [1850, -1]]) { h(t, {low: .05, chest: [-4 * s, 3, 0]}); h(t + 4, {low: .018, hip: [181 + 3 * s, 0, 0], free_r: [-.40, -.55, .05 + .07 * s], free_l: [.40, -.55, .05 - .07 * s]}); }
    h(1848, {nod: [0, 5, 0], look: 0, eyes: [-.6, 1.62, 6]}); h(1856, {hip: [190, 0, 0], chest: [6, 1, 0], low: .02, w: .5});
    h(1868, {hip: [203, 0, 1], chest: [30, 1, -2], look: 1, eyes: [-.6, 1.62, 6], nod: [0, 3, 0], low: .014, w: .56, free_r: [-.38, -.55, .10], free_l: [.41, -.54, .0]});
    h(1890, {chest: [32, 0, -2], nod: [0, 4, 1]}); h(1912, {chest: [31, 2, -2], nod: [0, 5, 1], low: .018}); h(1936, {chest: [32, 0, -2], nod: [0, 5, 0], low: .014}); h(1960, {chest: [31, 2, -2], nod: [0, 7, 0], low: .018}); h(1984, {hip: [203, 0, 1], chest: [31, 1, -2], nod: [0, 8, 0], w: .56});
    return R;
  };
  const GONE = {...FREE, low: .018, w: .56, off: [0, 0], hip: [203, 0, 1], chest: [31, 1, -2], nod: [0, 8, 0], look: 1, eyes: [-.6, 1.62, 6], free_r: [-.38, -.55, .10], free_l: [.41, -.54, 0], el_r: [0, 0, 0], el_l: [0, 0, 0]};
  const step = (s, a, b, to, lift = .06) => [s, a - T1, b - T1, to, {lift}];
  const h3feet = [step('l', 1806, 1813, [.12, -.08, 96], .05), step('r', 1812, 1820, [.12, -.42, 172], .06), step('l', 1819, 1827, [-.09, -.88, 184]), step('r', 1827, 1835, [.10, -1.42, 176]), step('l', 1835, 1843, [-.09, -1.94, 184]), step('r', 1843, 1851, [.11, -2.36, 178]), step('l', 1851, 1858, [-.13, -2.30, 214], .04)];
  // light air from the vortex: it blows the plait back over the shoulder, to the lens; while she walks away it lies on her back
  const air = t => { const g = 1 - smooth(0, 14, t); return {braid: [.004 * wave(t, .09, 0), 0, .004 * wave(t, .10, 2) - .014 * smooth(14, 28, t) + .03 * g], tl_l: [-.008, .004, .016 + .010 * wave(t, .14, 0) + .03 * g], tl_r: [-.004, .004, .016 + .010 * wave(t, .12, 2) + .03 * g]}; };
  return {
    op_h2: {blend: 1, far: true, from: START, to: HELD, draft, feet: [['l', 1334 - T0, 1349 - T0, [.17, -.22, 28], {lift: .05}], ['l', 1620 - T0, 1634 - T0, [.13, .03, 6], {lift: .04}]], keys: K.map(([t, ...k]) => [t - T0, ...k]).sort((a, b) => a[0] - b[0])},
    op_h3: {blend: 1, far: true, from: {...HELD, foot_l: [.13, .03, 6], foot_r: [-.13, -.05, -9]}, to: GONE, draft: air, feet: h3feet, keys: h3().sort((a, b) => a[0] - b[0])},
  };
};
