"""room.py: 사망 공간에서 정말 움직이지 못하는지 본다. 먼저 `drv.py join`. 죽은 뒤 키마다 1초씩 누르며 서버의 자리(칸)와 화면이 바뀐 화소 수를 찍고,
「돌아가기」를 누른다. 통과: 웅크리기 말고는 0칸 · 0화소, 웅크리기는 0.04칸 아래, 끝에 dthP 0 · dead 0."""
import tempfile
import numpy as np
from PIL import Image
from drv import *


def pos(): m = re.search(r'\[(-?[\d.]+)d, (-?[\d.]+)d, (-?[\d.]+)d\]', ask('data get entity Bot Pos')); return [float(v) for v in m.groups()]
def pic(f): shot(f); return np.asarray(Image.open(f).convert('L')).astype(int)[60:660]


if __name__ == '__main__':
    f = tempfile.mkdtemp() + '/r.png'; con('tick rate 20', 'execute as Bot run function rlk:player/die'); t = time.monotonic()
    while score('Bot', 'dthP') != 2 or score('Bot', 'dthT') < 140:
        if time.monotonic() - t > 30: raise SystemExit('사망 공간에 가지 못함')
        time.sleep(.2)
    p0, a0 = pos(), pic(f); bad = 0
    for n, ks in (('앞', 'w'), ('왼쪽', 'a'), ('뒤', 's'), ('오른쪽', 'd'), ('점프', ['space']), ('닷지', ['Shift_L', 'd']), ('웅크리기 + 앞', ['Control_L', 'w'])):
        for k in ks: down(k)
        time.sleep(.5); far = max(abs(a - b) for a, b in zip(pos(), p0)); px = int((abs(pic(f) - a0) > 60).sum()); time.sleep(.3)
        for k in ks: up(k)
        time.sleep(.4); print(f'{n:<10} 자리 {far:.3f}칸 · 화면 {px}화소'); bad += far > (.04 if len(ks) == 2 and ks[0] == 'Control_L' else 0) or (px > 0 and ks[0] != 'Control_L')
    con('execute as Bot at @s anchored eyes facing 120.5 194.5 9.92 run rotate @s ~ ~'); time.sleep(.6); click(1); time.sleep(3.5)
    d = score('Bot', 'dthP'), score('Bot', 'dead'); print('「돌아가기」 뒤 dthP · dead', d); sys.exit(bool(bad) or d != (0, 0))
