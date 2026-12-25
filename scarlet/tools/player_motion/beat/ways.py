#!/usr/bin/env python3
"""The perfect dodge's three other ways, made from the clip pdodge (the way back) in clips.json: pdodge_l and pdodge_r (an aerial cartwheel to the figure's left / right) and
pdodge_f (a front aerial, no hands). player/dodge/way picks one (#dgVr cb); they play under pdodge's own id, so the clock must be the same: the wheel's angle in every tick (pdodge's
root x, 0 .. 360), the height, the tick of the landing (the last range of `ground`), what follows it and the length are pdodge's. Only the poses on the way stand here, by the
wheel's ANGLE. It writes the three clips into clips.json; run it again whenever pdodge changes, then build_player_rig.mjs.

  python3 tools/player_motion/beat/ways.py [clips.json]"""
import json
import sys
from pathlib import Path

J = lambda n, v: v if isinstance(v, list) else [v, 0, 0]
PART = ('torso', 'head', 'right_arm', 'right_elbow', 'left_arm', 'left_elbow', 'right_leg', 'right_knee', 'left_leg', 'left_knee', 'blade')
def P(a, y, *v): return a, y, {n: J(n, x) for n, x in zip(PART, v)}
#            angle, least height, torso, head, right arm, elbow, left arm, elbow, right leg, knee, left leg, knee, blade (in the avatar's frame, -Z forward, right = -X)
WAYS = {
 'l': [      # aerial cartwheel to the figure's left: the right leg leads over, the sword arm goes over the head
  P(  0, 0.00, [-8, 0, -12], [6, 0, 16], [150, 0, -58], 10, [30, 0, 62], 10, [4, 0, -28], -6, [30, 0, 26], -56, [-0.80, 0.60, 0.05]),
  P( 24, 0.00, [-10, 0, -12], [6, 0, 16], [150, 0, -58], 10, [30, 0, 62], 10, [4, 0, -30], -6, [26, 0, 26], -52, [-0.80, 0.60, 0.05]),
  P( 68, 0.10, [-2, 0, -8], [8, 0, 10], [142, 0, -62], 10, [60, 0, 80], 12, [-2, 0, -52], -6, [4, 0, 14], -16, [-0.86, 0.50, -0.10]),
  P(124, 0.50, [14, 0, 0], [14, 0, 0], [128, 0, -68], 12, [96, 0, 74], 14, [-14, 0, -58], -8, [16, 0, 36], -14, [-1.00, 0.12, -0.10]),
  P(182, 0.62, [22, 0, 0], [18, 0, 0], [108, 0, -76], 12, [112, 0, 72], 14, [-18, 0, -62], -8, [18, 0, 52], -14, [-1.00, 0.08, -0.12]),
  P(240, 0.46, [10, 0, 0], [8, 0, 4], [84, 0, -74], 12, [84, 0, 72], 14, [-10, 0, -60], -8, [8, 0, 60], -10, [-1.00, 0.10, -0.10]),
  P(294, 0.20, [-6, 0, -4], [2, 0, 10], [54, 0, -72], 14, [50, 0, 72], 14, [0, 0, -54], -8, [0, 0, 56], -8, [-0.98, 0.12, -0.10]),
  P(334, 0.03, [-12, 0, -4], [2, 0, 10], [30, 0, -74], 12, [28, 0, 74], 12, [6, 0, -30], -14, [2, 0, 44], -10, [-0.95, -0.20, -0.10]),
  P(360, 0.00, [-8, 0, -2], [4, 0, 4], [12, 0, -76], 6, [12, 0, 76], 6, [10, 0, -16], -26, [-4, 0, 26], -20, [-0.86, -0.42, -0.15])],
 'r': [      # to the right: the left leg leads over; the sword arm is on the leading side, so the blade keeps to the trailing side and points back
  P(  0, 0.00, [-8, 0, 12], [6, 0, -16], [40, 0, -50], 20, [168, 0, 34], 14, [30, 0, -26], -56, [4, 0, 28], -6, [-0.55, 0.35, -0.75]),
  P( 24, 0.00, [-10, 0, 12], [6, 0, -16], [40, 0, -50], 20, [168, 0, 34], 14, [26, 0, -26], -52, [4, 0, 30], -6, [-0.55, 0.35, -0.75]),
  P( 68, 0.10, [-2, 0, 8], [8, 0, -10], [62, 0, -60], 18, [150, 0, 56], 10, [4, 0, -14], -16, [-2, 0, 52], -6, [-0.20, 0.35, -0.90]),
  P(124, 0.50, [14, 0, 0], [14, 0, 0], [92, 0, -68], 16, [128, 0, 68], 12, [16, 0, -36], -14, [-14, 0, 58], -8, [0.30, 0.20, -0.93]),
  P(182, 0.62, [22, 0, 0], [18, 0, 0], [108, 0, -70], 14, [112, 0, 74], 12, [18, 0, -52], -14, [-18, 0, 62], -8, [0.60, 0.10, -0.80]),
  P(240, 0.46, [10, 0, 0], [8, 0, -4], [84, 0, -66], 16, [84, 0, 74], 12, [8, 0, -60], -10, [-10, 0, 60], -8, [0.50, 0.10, -0.86]),
  P(294, 0.20, [-6, 0, 4], [2, 0, -10], [56, 0, -66], 16, [54, 0, 72], 14, [0, 0, -56], -8, [0, 0, 54], -8, [-0.20, 0.10, -0.97]),
  P(334, 0.03, [-12, 0, 4], [2, 0, -10], [32, 0, -70], 12, [30, 0, 74], 12, [2, 0, -44], -10, [6, 0, 30], -14, [-0.75, -0.12, -0.65]),
  P(360, 0.00, [-8, 0, 2], [4, 0, -4], [12, 0, -76], 6, [12, 0, 76], 6, [-4, 0, -26], -20, [10, 0, 16], -26, [-0.86, -0.42, -0.25])],
 'f': [      # forward: a front aerial, no hands; the left leg goes up behind and leads over
  P(  0, 0.00, [-18, 0, 0], [22, 0, 0], [-34, 0, -34], 14, [-34, 0, 34], 14, [44, 0, -4], -48, [-24, 0, 4], -10, [-0.62, -0.10, 0.78]),
  P( 26, 0.00, [-22, 0, 0], [26, 0, 0], [-40, 0, -34], 14, [-40, 0, 34], 14, [44, 0, -4], -48, [-28, 0, 4], -10, [-0.62, -0.10, 0.78]),
  P( 74, 0.18, [-24, 0, 0], [14, 0, 0], [-30, 0, -60], 10, [-30, 0, 60], 10, [6, 0, -4], -14, [-52, 0, 4], -6, [-0.90, 0.10, 0.42]),
  P(130, 0.58, [-22, 0, 0], [0, 0, 0], [0, 0, -78], 10, [0, 0, 78], 10, [-8, 0, -4], -10, [-66, 0, 4], -6, [-1.00, 0.08, 0.10]),
  P(186, 0.62, [-18, 0, 0], [-6, 0, 0], [10, 0, -84], 10, [10, 0, 84], 10, [40, 0, -4], -10, [-62, 0, 4], -6, [-1.00, 0.05, 0.00]),
  P(242, 0.46, [-10, 0, 0], [-10, 0, 0], [10, 0, -86], 8, [10, 0, 86], 8, [52, 0, -4], -10, [-52, 0, 4], -8, [-1.00, 0.05, 0.00]),
  P(296, 0.22, [0, 0, 0], [-10, 0, 0], [6, 0, -86], 6, [6, 0, 86], 6, [36, 0, -4], -18, [-52, 0, 4], -12, [-0.98, -0.05, -0.05]),
  P(336, 0.04, [2, 0, 0], [-4, 0, 0], [4, 0, -84], 4, [4, 0, 84], 4, [8, 0, -4], -40, [-22, 0, 4], -14, [-0.90, -0.35, -0.10]),
  P(360, 0.00, [-4, 0, 0], [2, 0, 0], [4, 0, -80], 4, [4, 0, 80], 4, [22, 0, -5], -34, [-8, 0, 5], -12, [-0.84, -0.46, -0.15])]}
AXIS = {'l': (2, -1), 'r': (2, 1), 'f': (0, -1)}
def lerp(a, b, u): return [x + (y - x) * u for x, y in zip(a, b)]
def read(c):
    """pdodge's own timing, height, landing keys"""
    prev = {}; ks = []
    for k in c['keys']: prev = {**prev, **k['pose']}; ks.append((k['tick'], dict(prev), k['blade']))
    def at(t, f):
        a = max((k for k in ks if k[0] <= t), key=lambda k: k[0]); b = min((k for k in ks if k[0] >= t), key=lambda k: k[0])
        return lerp(a[1][f], b[1][f], 0 if a[0] == b[0] else (t - a[0]) / (b[0] - a[0]))
    land = c['ground'][-1][0]          # the first tick on the ground again
    body = lambda p: {n: p[n] for n in PART[:-1]}
    return {'ang': [at(t, 'root')[0] for t in range(land)] + [360], 'y': [at(t, 'shift')[1] for t in range(land + 1)], 'land': land, 'length': c['length'],
            'tail': [(t, p['shift'], p['root'], body(p), bl) for t, p, bl in ks if t > land]}
def pose(way, a):
    w = WAYS[way]; i = max(k for k in range(len(w)) if w[k][0] <= a); j = min(i + 1, len(w) - 1); u = 0 if i == j else (a - w[i][0]) / (w[j][0] - w[i][0])
    return w[i][1] + (w[j][1] - w[i][1]) * u, {n: [round(v, 2) for v in lerp(w[i][2][n], w[j][2][n], u)] for n in PART}
def make(way, d):
    ax, sg = AXIS[way]; keys = []
    for t in range(d['land'] + 1):
        y, p = pose(way, d['ang'][t]); root = [0, 0, 0]; root[ax] = round(sg * d['ang'][t], 1)
        air = 0 < t < d['land']; keys.append({'tick': t, 'pose': {'shift': [0, round(max(d['y'][t], y) if air else 0, 3), 0], 'root': root, **{n: v for n, v in p.items() if n != 'blade'}}, 'blade': p['blade']})
    for t, sh, r, p, bl in d['tail']:
        r = list(r); r[0] -= 360; r[ax] += sg * 360; keys.append({'tick': t, 'pose': {'shift': sh, 'root': r, **p}, 'blade': bl})
    return {'length': d['length'], 'ground': [[0, 0], [d['land'], d['length']]], 'keys': keys}
if __name__ == '__main__':
    path = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parent / 'clips.json'
    data = json.loads(path.read_text(encoding='utf-8'))
    back, clips = read(data['clips']['pdodge']), {}
    for name, clip in data['clips'].items():
        if name in ('pdodge_f', 'pdodge_l', 'pdodge_r'):
            continue
        clips[name] = clip
        if name == 'pdodge':
            clips.update({'pdodge_' + way: make(way, back) for way in 'flr'})
    data['clips'] = clips
    path.write_text(json.dumps(data, ensure_ascii=False, indent=1) + '\n', encoding='utf-8')
    print(f'the three ways of the perfect dodge: {back["length"]} ticks, landed on tick {back["land"]}, angles', [round(v) for v in back['ang']])
