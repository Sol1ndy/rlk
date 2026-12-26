"""test_quick.py: 난이도의 빠르기(mboss/quick, `#qk opt` %)로 도는 라이덴의 패턴 열하나.

    python3 -B test_quick.py <팩> [normal] [extreme] [free]

normal · extreme  패턴마다 표의 틱으로 한 번, 그 난이도의 빠르기로 한 번 끝까지 막고 피한다: 같은 틱에 같은 타, 걸린 틱의 비, 한 틱에 두 걸음을 넘지 않음, 순간이동하는 동안에는 한 걸음, 같은 빈틈, 다치지 않음(잇달아 닷지하는 타도)
free              풀어 놓은 싸움 1500틱(극한): 쉬는 틱에는 한 걸음, 탈 없음"""
from lib import *  # noqa: F401,F403
PARTS, _ = parts(('normal', 'extreme', 'free'))
QK = {1: 10, 3: 21}


def hand(w, key):
    """다음 타의 두 걸음 앞(그 안이면 바로)에 막거나 피한다"""
    left = list(zip(D[key]['hits'], D[key]['kind']))
    def act(pt):
        now = w.sc('#pt') if w.sc('#pat') == D[key]['tid'] else -9
        if left and now >= left[0][0] - 2: h, k = left.pop(0); return dict(f=k == 'F', q=k != 'F')
        return {}
    return act


def once(w, key):
    r = w.play(key, act=hand(w, key), shots='F' if D[key]['shots'] else 'S' if D[key]['lines'] else None, after=2, wait=2); p = r.pat; steps = [(b['pt'], b['pt'] - a['pt'], a, b) for a, b in zip(p, p[1:])]
    return dict(n=sum(not x['hold'] for x in p), hits=r.hits, tiers=r.tiers, lost=r.lost, open=(r.opening() or (None,))[0], steps=steps)


for part in PARTS:
    if part == 'free': continue
    lv = {v: k for k, v in LV.items()}[part]; w0, w = World(lv=lv), World(lv=lv, pace=True); f = 1 + QK[lv] / 100; ck(f'{part}: #qk opt {QK[lv]}', w.sc('#qk', 'opt') == QK[lv] and w0.sc('#qk', 'opt') == 0, (w.sc('#qk', 'opt'), w0.sc('#qk', 'opt')))
    for key in KEYS:
        a, b = once(w0, key), once(w, key); two = [x for x in b['steps'] if x[1] == 2]
        ck(f'{part} {key}: 표의 틱으로는 한 틱에 한 걸음', all(x[1] == 1 or x[2]['hold'] or x[3]['hold'] for x in a['steps']), [x[:2] for x in a['steps'] if x[1] != 1][:5])
        slow = sum(y - x for p, x, y, q in API.close_dodges() if p.key == key and QK[lv] >= q); want = (a['n'] - slow) / f + slow          # 잇달아 닷지하는 사이는 표의 틱 그대로
        ck(f'{part} {key}: {a["n"]}틱이 {b["n"]}틱에(× {f:.2f}{", " + str(slow) + "틱은 그대로" if slow else ""}), 한 틱에 두 걸음까지', abs(b['n'] - want) <= 2.6 and two and all(x[1] in (0, 1, 2) for x in b['steps']), (a['n'], b['n'], len(two)))
        ck(f'{part} {key}: 타격은 같은 틱에, 모두 막거나 피한다', b['hits'] == a['hits'] == list(D[key]['hits']) and b['tiers'] == a['tiers'] and not any(b['lost']), (a['hits'], b['hits'], a['tiers'], b['tiers'], b['lost']))
        ck(f'{part} {key}: 같은 빈틈', b['open'] == a['open'], (a['open'], b['open']))
        ck(f'{part} {key}: 감춰진 채로는 두 걸음을 딛지 않는다', not [x[0] for x in two if x[3].get('gone')], [x[0] for x in two if x[3].get('gone')])
    for x in (w0, w): x.errors(f'{part}: 모의기가 모르는 명령 · 없는 함수')
if 'free' in PARTS:
    w = World(lv=3, lock=False, light=True, pace=True); w.ready(2.6); w.lock(False); bad = []; last = None; n0 = len(w.rows)
    for i in range(1500):
        pt = w.sc('#pt') + 1; key = KEY_OF.get(w.sc('#pat')); near = key and any(pt <= h <= pt + 1 for h in D[key]['hits']); r = w.tick(f=bool(near and i % 3)); w.face()
        if w.P('curHealth') < 150: w.P('curHealth', HPMAX)
        w.B('mhpC', BOSS_HP); c = w.sc('#mbQkN', 'mb')
        if last is not None and not r['pat'] and not last['pat'] and c and not r['hold']: bad.append((r['t'], c))
        last = r
    ck('풀어 놓은 싸움: 쉬는 동안에는 남는 걸음을 모으지 않는다', not bad, bad[:5]); ck('풀어 놓은 싸움: 패턴이 이어진다', len({x['pat'] for x in w.rows[n0:]}) >= 6, len({x['pat'] for x in w.rows[n0:]})); w.errors('풀어 놓은 싸움')
done()
