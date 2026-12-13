"""approach.py <roguelike> [seq t0 t1]: the gap between the two figures (her pelvis, the actor's waist; horizontal) per tick, her
root's and the actor's root's speed; with no range: every closing run (the gap falling by >= 0.5 b in consecutive ticks)."""
import json, math, sys
W = sys.argv[1]
H = json.load(open(f'{W}/tools/dev/sim/hr/cine/her_tracks.json'))['clips']
M = json.load(open(f'{W}/tools/player_motion/cine/manifest.json'))['clips']
PAIR = {'cs1': ('cs1', 'cs1', 0), 'repel': ('repel', 'repel', 0), 'ending': ('ending', 'ending', 0), 'intro': ('intro', 'cs0', 0), 'intro_end': ('intro_end', 'cs0', 1320)}
def series(seq):
    hk, ak, off = PAIR[seq]
    h, a = H[hk], M[ak]['tick']
    n = min(len(h['pelvis']), len(a['waist']) - off)
    out = []
    for t in range(n):
        p, w = h['pelvis'][t], a['waist'][t + off]
        out.append((math.hypot(p[0] - w[0], p[2] - w[2]), h['root'][t], a['shift'][t + off], p, w))
    return out
def sp(a, b):
    return math.dist(a[:3], b[:3]) if len(a) == 3 else math.hypot(a[0] - b[0], a[2] - b[2], a[1] - b[1])
if len(sys.argv) > 2:
    s = series(sys.argv[2]); t0, t1 = int(sys.argv[3]), int(sys.argv[4])
    for t in range(t0, t1 + 1):
        g, r, sh, p, w = s[t]
        hv = math.dist(s[t][3], s[t - 1][3]) if t else 0
        av = math.dist(s[t][4], s[t - 1][4]) if t else 0
        print(f'{t:5d} gap {g:5.2f} d {g - s[t-1][0] if t else 0:+.2f}  her f {r[2]:5.2f} u {r[1]:4.2f} v {hv:.2f}   actor f {sh[2]:5.2f} v {av:.2f}')
else:
    for seq in ('intro', 'intro_end', 'cs1', 'repel', 'ending'):
        s = series(seq)
        t = 1
        while t < len(s):
            if s[t][0] < s[t - 1][0] - 0.02:
                t0 = t - 1
                while t < len(s) and s[t][0] < s[t - 1][0] - 0.005:
                    t += 1
                t1 = t - 1
                closed = s[t0][0] - s[t1][0]
                if closed >= 0.5:
                    pk = max(s[k - 1][0] - s[k][0] for k in range(t0 + 1, t1 + 1))
                    hv = max(math.dist(s[k][3], s[k - 1][3]) for k in range(t0 + 1, t1 + 1))
                    av = max(math.dist(s[k][4], s[k - 1][4]) for k in range(t0 + 1, t1 + 1))
                    print(f'{seq:9s} {t0:4d}-{t1:<4d} {t1 - t0:3d} t  gap {s[t0][0]:5.2f} -> {s[t1][0]:5.2f} (closed {closed:4.2f} b)  peak closing {pk:.2f} b/t  her peak {hv:.2f}  actor peak {av:.2f}')
            else:
                t += 1
