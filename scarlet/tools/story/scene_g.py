"""Scene g, into the vortex (after the talk before the gate, when the player presses SPACE): the two walk side by side into the violet light, then black: under it 라이덴's fight is made ready, and scene e
begins in it. Both are under way already in the first picture and walk on until nothing is seen any more; their steps are in the clips (tools/scarlet_op_de.mjs, player_motion/cine/op_de.mjs).
"""
from .scene_d import HUM, way

GO = 0.15                                                     # blocks a tick
AV, HR = (889.9, 201.0, 109.5), (891.6, 201.0, 110.1)


def build(sc):
    x, y, z = HR
    sc.av.show(0, (AV, 180), 'op_g')
    sc.hr.show(0, (HR, 180), 'op_g')
    sc.hr.move(0, sc.len - 1, lambda t: (x, y, z - GO * t), 180)
    # low behind them, slower than they are: they go away into the light
    sc.shot(0, way(0, sc.len, (891.15, 201.75, 113.1), (890.75, 202.9, 102.5), (890.6, 201.8, 107.3), (890.5, 204.3, 102.5)), 'into the vortex')
    sc.lens((0, 'wide'))
    # a footfall every 6 ticks, his from 0, hers from 2; some come down in the water between the stones
    for (x0, _, z0), first, wet in ((AV, 0, (6, 24, 30)), (HR, 2, (14, 26))):
        for t in range(first, 40, 6):
            at = (x0, y, z0 - GO * t - .34)
            sc.snd(t, 'minecraft:block.stone.step', .3, .84 if first else .95, at=at)
            if t in wet:
                sc.snd(t, 'minecraft:block.pointed_dripstone.drip_water', .5, .8, at=at)
    sc.snd(0, 'minecraft:block.portal.ambient', 1.1, .55, at=HUM)
    sc.snd(12, 'minecraft:block.portal.trigger', .3, .7, at=HUM)
    sc.cover(36, 'black', 10, 200, 0)
