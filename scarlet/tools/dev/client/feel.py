"""feel.py [팩 폴더] [월드 폴더]: 조작 지연과 부드러움을 클라이언트 화면에서 잰다. probe.jar(run.sh probe)가 프레임마다 카메라 자리를 적고, 여기서
키를 누른 때와 견준다. 서버를 초당 5틱으로 돌려 프레임을 네 배로 촘촘하게 얻고, 시간은 20틱으로 고쳐 적는다."""
import math
from drv import *
X = '882.5 201 513.5'


def act(pf):
    ev = []
    def mark(n): ev.append((time.time_ns(), n))
    def z(s): time.sleep(s * S)
    def home(): mark('-'); con(f'execute at @e[tag=rlk_av,limit=1] run tp @e[tag=rlk_av,limit=1] {X}', 'rotate Bot 0 5'); z(.45)
    con('scoreboard players set #flSt fl 0', 'kill @e[tag=rlk_fl_dm]', 'tick rate 5'); time.sleep(1)
    for i in range(5): home(); mark('walk'); down('w'); z(.5); mark('stop'); up('w'); z(.4 + .017 * i)
    for i in range(4): home(); down('a'); time.sleep(.03); mark('dodge'); down('Shift_L'); z(.09); up('Shift_L'); up('a'); z(.6 + .017 * i)
    mark('-'); con('tick rate 20'); time.sleep(.6); return ev


def report(pf, ev):
    F = [l.split() for l in open(pf)]; t0 = ev[0][0]; sc = lambda t: (t - t0) / S / 1e6  # 20틱의 밀리초
    F = [(sc(int(f[0])), float(f[2]), float(f[4])) for f in F if len(f) >= 11 and f[6] != '-']; res = {}
    def add(k, v): res.setdefault(k, []).append(v)
    for (t, n), (u, _) in zip(ev, ev[1:]):
        w = [f for f in F if sc(t) - 20 <= f[0] <= sc(u)]
        if n == '-' or len(w) < 5: continue
        st = [(b[0] - sc(t), math.hypot(b[1] - a[1], b[2] - a[2]), b[0] - a[0]) for a, b in zip(w, w[1:])]; mv = [s for s in st if s[1] > .004]; a = next(f for f in w if f[0] >= sc(t)); far = [math.hypot(f[1] - a[1], f[2] - a[2]) for f in w]
        if n in ('walk', 'dodge'): add(n + ': 누른 때 → 화면이 움직인 첫 프레임 (ms)', next((s[0] - s[2] for s in mv if s[0] > 0), -1))
        if n == 'walk': m = [s for s in st if 150 < s[0] < 480]; add('walk: 빠르기 (칸/초)', 1000 * sum(s[1] for s in m) / sum(s[2] for s in m))
        if n == 'stop': add('stop: 뗀 때 → 멈춘 프레임 (ms)', mv[-1][0] if mv else 0); add('stop: 미끄러진 거리 (칸)', far[-1])
        if n == 'dodge':
            end = next((f[0] - sc(t) for f, d in zip(w, far) if d >= .9 * max(far)), 0); g = best = 0
            for s in [s for s in st if 0 < s[0] <= end][2:]: g = g + s[2] if s[1] / s[2] < .001 else 0; best = max(best, g)
            add('dodge: 거리 (칸)', max(far)); add('dodge: 90 % 까지 (ms)', end); add('dodge: 도중에 멈칫한 시간 (ms)', best)
    for k, v in res.items(): print(f'{k:<46}', f'평균 {sum(v) / len(v):.2f} |', ' '.join(f'{x:.2f}' for x in v))


if __name__ == '__main__':
    pf = C + '/run/probe.txt'; o = C + '/game/options.txt'; keep = open(o).read(); open(o, 'w').write(re.sub(r'renderDistance:\d+', 'renderDistance:3', keep))
    try: join(sys.argv[1] if len(sys.argv) > 1 else PACK, sys.argv[2] if len(sys.argv) > 2 else None, (426, 240), f'-javaagent:{C}/probe/probe.jar={pf}'); ev = act(pf); leave(); report(pf, ev)
    finally: leave(); open(o, 'w').write(keep)
