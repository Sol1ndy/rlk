#!/usr/bin/env python3
"""test_step.py: her steps between the attacks (mboss_scarlet/ai.py ai/step, ai/strafe): she never walks on the spot. At the edge of the
arena, whichever way the player stands, and close in front of the player, a walk or a strafe clip goes with a step of the body, a blocked strafe
goes slantwise or the other way round the player, the walk in becomes a strafe at 3 b, and no step leaves the arena's disc. A glide that
follows a glide goes on in the running clip.
    python3 test_step.py <pack>      (from a copy of tools/dev/sim outside the datapack)
"""
import math
import sys

import pat_lib as P
from pat_lib import ck, H
from mcsim import Ctx

DP = sys.argv[1]
api, S = P.load_api(DP)
R = 22.5                                                 # mboss/ar/hr_field/ok: the disc her steps stay in
WALKS = {1: 'walk in', 2: 'strafe left', 3: 'strafe right'}


def world(mv, r, bearing, dist, seed=4):
    """Her r b from the axis, the player dist b away at `bearing` degrees off the way outward; the move mv just chosen, no attack to come."""
    s, pl = H.setup_h1(DP, seed=seed)
    assert H.fight_sc(s)
    H.run_h1(s, 1)
    a = math.radians(bearing)
    x, z = H.CX + 0.5 + r, H.CZ + 0.5
    H.place_body(s, x, z)
    H.place_player(s, x + dist * math.cos(a), z + dist * math.sin(a))
    s.setsc('#ai_mv', 'hr', mv)
    s.setsc('#rec', 'hr', 400)
    return s


def walk(s, n=60):
    """n ticks: [(her move, how far she went, her distance from the axis)]"""
    out, b = [], H.body_of(s)
    for _ in range(n):
        x, z = b.pos[0], b.pos[2]
        s.setsc('#rec', 'hr', 400)
        H.run_h1(s, 1, each=lambda s: H.heal(s))
        out.append((H.hr(s, '#ai_mv'), math.hypot(b.pos[0] - x, b.pos[2] - z), math.hypot(b.pos[0] - H.CX - 0.5, b.pos[2] - H.CZ - 0.5)))
    return out


for r, where in ((22.45, 'at the edge'), (8.0, 'in the open')):
    for bearing in range(0, 360, 45):
        for mv in (2, 3):
            w = walk(world(mv, r, bearing, 4.0))
            still = [t for t, (m, d, _) in enumerate(w) if m in WALKS and d < 0.09]
            ck(f'{WALKS[mv]} {where}, the player at {bearing} deg: every tick of the clip is a step', not still, (still[:8], w[:3]))
            ck(f'{WALKS[mv]} {where}, the player at {bearing} deg: she stays in the disc', max(x for _, _, x in w) <= R + 0.02, max(x for _, _, x in w))
            turns = sum(1 for a, b in zip(w, w[1:]) if a[0] != b[0])
            ck(f'{WALKS[mv]} {where}, the player at {bearing} deg: at most one change of side', turns <= 1, turns)
w = walk(world(1, 0.0, 0, 5.0), 80)
near = [t for t, (m, d, _) in enumerate(w) if m == 1 and d < 0.09]
ck('the walk in: a strafe from 3 b on, never a walk on the spot', not near and w[-1][0] in (2, 3), (near[:8], w[-1]))
# a glide that follows a glide goes on: the clip's clock tells the next attack how far back her blade trails (rig/play, `#gl`)
GLIDE = S.clip_id('glide')
for f in ('ult_close', 'approach'):
    for was, want in ((GLIDE, []), (S.clip_id('idle'), ['play/glide'])):
        s = world(1, 0.0, 0, 5.0)
        b = H.body_of(s)
        s.setsc(('e', b.id), 'hrRigC', was)
        n = len(s.rigl)
        s.call(f'rlk:boss/scarlet/ai/{f}', Ctx(b, tuple(b.pos), tuple(b.rot)))
        got = [c for _, c in s.rigl[n:]]
        ck(f'ai/{f} while clip {was} runs: the glide is started only when it does not run yet', got == want, got)
sys.exit(P.summary('test_step'))
