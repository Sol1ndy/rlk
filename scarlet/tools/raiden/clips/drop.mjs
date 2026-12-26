export default () => {
  const L0 = {lead: 0}, IN = [-.65, -.4, 1.0], stuck = {pin: 1, pin_s: 1.6, pin_at: IN};                    // the point .4 under the floor, the shaft leans over her right shoulder
  return {
    drop: {
      parts: [
        // crouched to leap, the spear upright along her, her eyes already on the place in the sky
        {feet: [['r', .3, 3.3, [-.70, -.26, -50], {lift: .07}]],
          keys: [
            [3.5, {low: .34, hip: [-34, 20, -3], chest: [-16, 10, -4], w: .62, at: [-.20, .06, .42], dir: [-100, 84], r: -.34, l: -.82, eyes: [.2, 4.6, 2.0]}, L0],
            [5, {low: .35, eyes: [.2, 5.4, 2.0]}, L0],
          ]},
        // in the air before him: the spear turned over, the blade under her, the left hand over her brow, one knee in front; she draws it up and bends back like a bow; then down with the whole body behind the point
        {dig: [['h1-1', 41.5, .48]], from: {air: 3.64, look: .7, low: .26, hip: [0, 5, 0], chest: [2, -2, -3], w: .5, at: [-.10, -.18, .45], dir: [-80, -46], edge: [-.8, .4, .5], r: -.24, l: -.60, foot_l: [.16, .28, -6], foot_r: [-.16, -.28, -34]},
          feet: [['l', 24, 27, [-.28, .34, 6], {}], ['r', 24, 27, [-.70, -.34, -30], {}], ['r', 44, 49, 'guard', {lift: .07}], ['l', 48, 53, 'guard', {lift: .07}]],
          keys: [
            ['a1', {air: 3.70, low: .28, hip: [2, 3, 0], chest: [4, -6, -4], at: [-.11, -.16, .455], dir: [-76, -51]}, L0], [19, {air: 3.85}], [24, {air: 3.80}], [25, {air: 3.60}], [26, {air: 2.90}], [27, {air: 1.60}], ['h1', {air: 0}, {stop: 'air'}],
            [17.5, {low: .33, hip: [5, -1, 0], chest: [9, -12, -6], at: [-.09, -.10, .445], dir: [-68, -58], look: .7}, L0],
            [23, {low: .36, hip: [8, -4, 0], chest: [12, -17, -7], at: [-.10, .0, .40], dir: [-65, -61], r: -.24, l: -.60}, L0],
            [24, {low: .35, w: .5, hip: [6, -3, 0], chest: [9, -14, -7], at: [-.10, -.02, .42], dir: [-67, -63], r: -.22, l: -.58, nod: [0, 0, 0]}, L0],
            [25, {low: .32, hip: [-6, 2, -1], chest: [-3, -5, -4], at: [-.11, -.12, .53], dir: [-76, -72], r: -.14, l: -.50}, L0],
            [26, {low: .27, hip: [-21, 6, -1], chest: [-14, -3, 3], at: [-.14, -.19, .53], dir: [-52, -84], r: .03, l: -.32, look: .5, nod: [0, -9, 4]}, L0],
            [27, {low: .28, hip: [-29, 12, -2], chest: [-15, 10, 3], at: [-.02, -.16, .47], dir: [-3, -71], r: .22, l: -.12}, L0],
            ['h1', {low: .34, w: .45, off: [0, 0], hip: [-30, 16, -2], chest: [-16, 16, 4], at: [.025, -.043, .42], dir: [12, -67], r: .40, l: .08, look: .8, nod: [0, 0, 0], pin: 0}, L0],
            [28.5, {...stuck}, L0],
            [29.5, {low: .36, off: [.02, -.01], hip: [-30, 18, -1], chest: [-16, 18, 5]}, L0],
            [32, {low: .345, off: [.01, 0], hip: [-30, 16, -1], chest: [-16, 15, 5]}, L0],
            [36, {low: .35, off: [.01, 0], hip: [-30, 17, -1], chest: [-16, 16, 5], look: .8, pin_at: IN, dir: [12, -67], r: .40, l: .08}, L0],
            [39.5, {pin: 1}], ['free', {low: .18, look: .9, hip: [-30, 3, -1], chest: [-20, 0, 3], w: .62, pin: 1, pin_at: [-.692, .08, .80], dir: [12, -67], r: .34, l: .03}, L0],
            [41, {pin: 0}, L0],
            [41.5, {off: [0, 0], look: 1, hip: [-24, 3, 0], chest: [-12, -2, 3], at: [.07, .04, .46], dir: [-20, -80], r: .34, l: -.01}, L0],
            [43, {low: .15, hip: [-16, 4, 1], chest: [-5, -1, 3], at: [.05, .08, .455], dir: [-62, -68], r: .25, l: -.14}, L0],
            [44.5, {hip: [-13, 5, 0], chest: [-1, 2, 1], at: [-.01, .045, .49], dir: [-82, -42], r: .08, l: -.36}, L0],
            [46, {low: .13, hip: [-15, 6, 0], chest: [0, 4, 0], at: [-.05, .02, .50], dir: [-90, -12], r: -.10, l: -.55}, L0],
            [49, {low: .10, hip: [-22, 4, 0], chest: [-6, 3, -1], at: [-.108, -.017, .455], dir: [-102, 24], r: -.24, l: -.71}, L0],
          ]},
      ],
    },
    // The fall is turned away: she is thrown back off the shaft, one hand flies open, a step behind her; the spear stays where it is and shakes itself still. She comes back, takes it with both hands and pulls:
    // it does not come, her shoulders sink; a deeper seat, and at 41 it is out, all at once, and she goes over backwards with it.
    drop_open: {
      from: ['drop', 'h1'], dig: [[0, 41.5, .48]],
      feet: [['r', 1.5, 5, [-.72, -.56, -30], {lift: .08}], ['l', 3, 7, [-.30, .16, 8], {lift: .06}], ['l', 8.5, 12, [-.28, .30, 6], {lift: .06}], ['r', 11, 14.5, [-.72, -.40, -30], {lift: .06}], ['r', 41, 44.5, [-.50, -.62, -40], {lift: .08}], ['l', 43.5, 47.5, 'guard', {lift: .08}], ['r', 46.5, 50.5, 'guard', {lift: .07}]],
      keys: [
        [.3, {...stuck, hold_l: 1, free_l: [-.14, .20, .30]}], [1, {hold_l: 0}], [1.3, {free_l: [-.03, .22, .38]}], [2.3, {free_l: [.26, .30, .42]}],
        ...[[1.7, 29, -61], [3.4, 5, -65], [5.2, 24, -61], [7, 7, -65], [8.7, 17, -63], [10.5, 12, -65.5]].map(([t, y, p]) => [t, {dir: [y, p]}]),
        [2.3, {low: .19, off: [-.03, -.09], hip: [-18, -3, 2], chest: [-4, -16, 7], r: -.12, l: -.36, nod: [0, -12, 0]}, L0], [3.8, {hold_l: 0, free_l: [.62, .38, .14]}, L0],
        [5.5, {low: .19, off: [-.02, .02], hip: [-22, 3, 0], chest: [-9, -3, 6], r: -.22, l: -.52, free_l: [.60, .06, .20], nod: [0, 0, 0]}, L0],
        [9.5, {low: .16, off: [.02, .05], hip: [-24, 6, -3], chest: [-12, 3, 5], r: -.20, l: -.52, free_l: [.30, .06, .40]}, L0],
        [11, {hold_l: 0}],
        [14, {low: .24, w: .5, off: [0, 0], hip: [-28, 11, -2], chest: [-16, 8, 5], r: .16, l: -.18, hold_l: 1, dir: [12, -66]}, L0],
        // the first pull
        [16.2, {low: .33, off: [0, .01], hip: [-28, 14, -2], chest: [-16, 11, 5], r: .22, l: -.12}, L0],
        [19.3, {low: .21, off: [0, -.04], hip: [-26, -3, -2], chest: [-12, -8, 3], r: -.05, l: -.39, dir: [12, -60.5], nod: [0, -8, 0]}, L0],
        [20.4, {low: .225, dir: [14, -61.5], r: .02, l: -.32}, L0], [21.4, {low: .205, dir: [10, -60]}, L0], [22.6, {low: .21, hip: [-26, -3, -2], chest: [-12, -8, 3], r: .0, l: -.34, dir: [12, -60.5], nod: [0, -8, 0]}, L0],
        [25.6, {low: .30, off: [0, .02], hip: [-28, 14, -1], chest: [-15, 14, 6], r: .30, l: -.05, dir: [12, -67], nod: [8, 12, 4], look: .5}, L0],
        [28.4, {low: .285, hip: [-28, 12, -1], chest: [-15, 11, 6], nod: [6, 9, 3]}, L0],
        [31, {low: .305, hip: [-28, 14, -1], chest: [-15, 14, 6], r: .30, l: -.05, nod: [6, 11, 3], look: .5}, L0],
        // the second one
        [35.2, {low: .36, off: [0, 0], hip: [-30, 14, -2], chest: [-16, 12, 5], r: .28, l: -.07, nod: [0, 0, 0], look: .8, dir: [12, -67]}, L0],
        [39, {low: .36, off: [0, -.01], hip: [-30, 6, -2], chest: [-15, 4, 5], r: .16, l: -.18, pin_at: IN, dir: [12, -65.5]}, L0],
        [40.5, {low: .28, off: [0, -.03], hip: [-29, 0, -2], chest: [-14, -2, 4], pin: 1, pin_at: [-.66, -.20, .80], dir: [11, -69], r: .26, l: -.07}, L0],
        [41.5, {pin: 1, pin_at: [-.62, .06, .52], dir: [6, -76], low: .18, off: [0, 0], hip: [-29, -5, -1], chest: [-16, -7, 2], r: .30, l: -.02, look: .6, nod: [0, -6, 0]}, L0],
        ['back', {pin: 0, at: [.045, -.05, .455], dir: [0, -77], r: .28, l: -.05}, L0],
        [43.5, {low: .13, off: [0, 0], hip: [-18, -7, 0], chest: [-6, -13, 2], at: [.05, -.03, .45], dir: [-55, -68], r: .20, l: -.18, look: 1}, L0],
        [45, {hip: [-14, 0, 0], chest: [-2, -2, 1], nod: [0, 0, 0], at: [.015, .01, .48], dir: [-82, -42], r: .06, l: -.38}, L0],
        [46.5, {low: .13, hip: [-15, 5, 0], chest: [0, 4, 0], at: [-.035, .0, .495], dir: [-90, -12], r: -.10, l: -.55}, L0],
        [49, {low: .10, hip: [-23, 4, 0], chest: [-7, 3, -1], at: [-.108, -.017, .44], dir: [-104, 32], r: -.25, l: -.73}, L0],
      ],
    },
  };
};
