"""fight.py <out.mp4> <초> [시험 번호]: 홍련전을 진짜 키로 싸우며 찍는다. 생성된 패턴 파일에서 타격 틱을 읽어 막을 수 있는 타격은 E(퍼펙트 패링),
막을 수 없는 타격은 Shift(닷지)로 받는다. 먼저 `drv.py join`. 시험 번호: `/function rlk:boss/scarlet/test/help`"""
import glob
from drv import *
R = PACK + '/data/rlk/function/boss/scarlet/'


def table():
    """패턴 번호 → [(맞는 패턴 틱, 패링 되는지)]"""
    out = {}
    for m in re.finditer(r'#pat hr matches (\d+) run function rlk:boss/scarlet/(\S+)/tick', open(R + 'core/pat_tick.mcfunction').read()):
        L = set()
        for f in glob.glob(R + m.group(2) + '/k/*.mcfunction'):
            k = os.path.basename(f)[:-11]; np = 0
            for l in open(f) if k.isdigit() else ():
                q = re.match(r'scoreboard players set #hzNoParry mb (\d)', l); np = int(q.group(1)) if q else np; q = re.search(r'rlk:mboss/hz/\w+ \{(.*?)\}', l)
                if q and re.search(r'dmg:[1-9]', q.group(1)): L.add((int(k) + int((re.search(r'tell:(\d+)', q.group(1)) or [0, 0])[1]), np == 0))
        out[int(m.group(1))] = sorted(L)
    return out


if __name__ == '__main__':
    f, sec, T = sys.argv[1], float(sys.argv[2]), table(); arena(); con('tick freeze')
    if len(sys.argv) > 3: con('function rlk:boss/test/pattern {id:%s}' % sys.argv[3])
    aim = 'execute if entity @a[tag=player,tag=!rlk_mb_camh] at @e[tag=rlk_av,limit=1] facing entity @e[tag=rlk_mb_body,limit=1] feet run rotate Bot ~ 9'
    con(aim, 'tick unfreeze'); r = film(f, sec); t = time.monotonic(); done, last, side, k, n = set(), 0, 'a', 0, 0
    while time.monotonic() - t < sec * S - .4:
        b = ask('scoreboard players get #pat hr', 'scoreboard players get #pt hr', 'execute at @e[tag=rlk_av,limit=1] if entity @e[tag=rlk_mb_body,distance=..3.3]')
        p, pt = (int((re.search(r'#%s has (-?\d+) \[' % o, b) or [0, 0])[1]) for o in ('pat', 'pt'))
        if p != last: done, last = set(), p
        nx = next((h for h in T.get(p, []) if h[0] > pt and h not in done), None)
        if nx and nx[0] - pt <= 3:
            done.add(nx); n += 1
            if nx[1]: key('e', .21)
            else: down(side); time.sleep(.02); key('Shift_L', .22); up(side); side = 'd' if side == 'a' else 'a'
            time.sleep(.1); continue
        if nx and nx[0] - pt <= 6: continue
        k += 1; con(aim)
        if k % 8 == 0: con('scoreboard players set Bot curHealth 268')
        if 'Test passed' in b: click(1); time.sleep(.12)
        else: key('w', .3)
    r.wait(); cut(f); print('받은 타격', n)
