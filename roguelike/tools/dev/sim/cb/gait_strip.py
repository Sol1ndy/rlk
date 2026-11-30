#!/usr/bin/env python3
"""gait_strip.py — round Y, lane YP: the avatar's run against its own speed, side view, one figure per game tick at its
true place (the ground ruler: 1 b). Scratch drawing tool (Pillow), read only.

    node gait_stats.mjs <roguelike> --json arle > arle.json && python3 -I gait_strip.py arle.json out.png

Rows: a rig character (its run cycle advanced as char/motion/loco/observe does: frames a tick = centiblocks a tick / 30,
cut at 2.0) and the vanilla mannequin (26.3 client, LivingEntity.updateWalkAnimation: phase += min(4 v, 1); HumanoidModel:
legs = cos(phase x 0.6662) x 1.4 x speed rad) at the fight's sprint, the out-of-combat sprint of load.mcfunction and x 3
(the 11-16 build). The dots under the ground line are the planted foot's place in the world on each tick (red = right,
blue = left): a foot that kept pace would leave one dot per stance; a sliding foot leaves a row of them."""
import json
import math
import sys
from PIL import Image, ImageDraw

D = json.load(open(sys.argv[1]))
SC, ROWH, TICKS, X0 = 72, 190, 20, 30
WALK = D['walk']
MULTS = [D['sprint'], D['ooc']] + ([3.0] if abs(D['ooc'] - 3.0) > 1e-9 else [])
rows = [('rig', m) for m in MULTS] + [('mannequin', m) for m in MULTS]
W = int(X0 + TICKS * WALK * max(MULTS) * SC + 80)
img = Image.new('RGB', (W, ROWH * len(rows) + 10), (250, 250, 248))
dr = ImageDraw.Draw(img)
RED, BLUE = (200, 70, 60), (70, 110, 200)


def pt(p, x0, y0):
    return (x0 + p[0] * SC, y0 - p[1] * SC)


for r, (kind, m) in enumerate(rows):
    v = WALK * m
    y0 = ROWH * (r + 1) - 22
    dr.line([(0, y0), (W, y0)], fill=(170, 170, 170))
    for b in range(0, int(W / SC) + 1):
        dr.line([(X0 + b * SC, y0), (X0 + b * SC, y0 + 5)], fill=(120, 120, 120))
    acc, fr, phase, sp = 0.0, 0, 0.0, min(4 * v, 1.0)
    plant = []
    for t in range(TICKS):
        x0 = X0 + t * v * SC
        col = (40, 40, 40) if t % 2 == 0 else (165, 165, 165)
        if kind == 'rig':
            rate = min(v * 100 / 30, 2.0)
            f = D['run_s'][fr % len(D['run_s'])]
            for a, b in (('hip', 'top'), ('top', 'head'), ('right_sh', 'right_el'), ('right_el', 'right_hand'), ('left_sh', 'left_el'),
                         ('left_el', 'left_hand')):
                dr.line([pt(f[a], x0, y0), pt(f[b], x0, y0)], fill=col, width=2)
            for side, c in (('left', BLUE), ('right', RED)):
                dr.line([pt(f['hip'], x0, y0), pt(f[side + '_knee'], x0, y0), pt(f[side + '_foot'], x0, y0)], fill=c, width=2)
            lo = min(('right', 'left'), key=lambda s: f[s + '_foot'][1])
            plant.append((lo, x0 + f[lo + '_foot'][0] * SC))
            acc += rate
            fr += int(acc)
            acc -= int(acc)
            cyc = len(D['run_s']) / rate
            info = (f'rig character, run cycle {len(D["run_s"])} frames: x {m:g} = {v:.3f} b/t, cycle rate {min(v * 100 / 30, 2.0) * 100:.0f} %'
                    f'{" (cut from %.0f %%)" % (v * 100 / 30 * 100) if v * 100 / 30 > 2 else ""} -> {cyc:.1f} ticks a cycle = {2400 / cyc:.0f} steps a minute')
        else:
            ang = math.cos(phase * 0.6662) * 1.4 * sp
            dr.line([pt((0, 0.75), x0, y0), pt((0, 1.5), x0, y0), pt((0, 2.0), x0, y0)], fill=col, width=2)
            feet = {}
            for side, sg, c in (('left', -1, BLUE), ('right', 1, RED)):
                a = sg * ang
                feet[side] = (0.75 * math.sin(a), 0.75 - 0.75 * math.cos(a))
                dr.line([pt((0, 0.75), x0, y0), pt(feet[side], x0, y0)], fill=c, width=2)
                dr.line([pt((0, 1.4), x0, y0), pt((-0.45 * math.sin(a), 1.4 - 0.6 * math.cos(a * 0.6)), x0, y0)], fill=col, width=1)
            back = 'right' if math.sin(phase * 0.6662) > 0 else 'left'     # the leg swinging backward carries the body
            plant.append((back, x0 + feet[back][0] * SC))
            phase += sp
            cyc = 2 * math.pi / 0.6662 / sp
            info = (f'mannequin character (vanilla limb swing, saturates at 0.25 b/t): x {m:g} = {v:.3f} b/t, {cyc:.1f} ticks a cycle, '
                    f'the body covers {cyc * v:.2f} b a cycle (2.36 at the cap)')
    for s, x in plant:
        dr.ellipse([x - 3, y0 + 8, x + 3, y0 + 14], fill=RED if s == 'right' else BLUE)
    dr.text((8, ROWH * r + 6), info, fill=(20, 20, 20))
img.save(sys.argv[2])
print(f'{sys.argv[2]}: {img.size[0]} x {img.size[1]}')
