"""test_quick2.py: 난이도의 빠르기(mboss/quick, `#qk opt` %)로 도는 라이덴 2페이즈의 패턴 열.

    python3 -B test_quick2.py <팩> [normal] [extreme] [beats] [free]          normal:cuts,drum1 처럼 패턴을 고를 수 있다

normal · extreme  패턴마다 표의 틱으로 한 번, 그 난이도의 빠르기로 한 번 막고 피한다: 같은 패턴의 틱에 같은 타, 걸린 틱의 비, 한 틱에 두 걸음까지, 감춰진 동안에는 한 걸음이고 그동안 모이는 것도 한 걸음까지, 같은 빈틈과 같은 북의 셈, 다치지 않음
beats             들려준 마디 = 치는 마디: 북소리와 북소리 사이의 세계 틱이 타와 타 사이의 세계 틱과 똑같다(다 막든, 하나도 안 막든, 하나 걸러 막든, 난이도마다). 퍼펙트로 막은 타 뒤에는 세계가, 나머지 타 뒤에는 갑주가 다섯 틱 멎는다.
                  고른 박은 고르고(EVEN), 마지막 북과 첫 타 사이에 두 박과 한 틱을 쉰다(REST)
free              풀어 놓은 싸움(극한): 쉬는 틱에는 한 걸음, 북을 다 찢는다"""
from lib2 import *  # noqa: F401,F403
PARTS, ONLY = parts(('normal', 'extreme', 'beats', 'free'))
QK = {0: 10, 1: 10, 2: 10, 3: 21, 4: 10}
def keys(all_=K2): return [k for k in all_ if ONLY is None or k in ONLY]


def hand(w, key, fly=(), miss=()):
    """다음 타의 두 걸음 앞(그 안이면 바로)에 막거나 피한다. 고리도 두 걸음 앞에. fly = 창이 닿는 패턴의 틱(표의 빠르기로 재어 둔 것), miss = 막지 않을 타의 차례(0부터)"""
    d = D2[key]; left = sorted([*(x for i, x in enumerate(zip(d['hits'], d['kind'])) if i not in miss), *((t, 'F') for t in fly)])
    def act(pt):
        now = w.sc('#pt') if w.sc('#pat') == d['tid'] else -9
        if left and now >= left[0][0] - 2: h, k = left.pop(0); return dict(f=k == 'F', q=k != 'F')
        return dict(q=True) if d['rings'] and w.coming('ring', lead=2) else {}
    return act


def once(w, key, guard=True, fly=(), miss=(), **k):
    r = w.play(key, act=hand(w, key, fly, miss) if guard else None, after=70 if key in DRUM and guard else 2, wait=2, **k); p = r.pat; run = [x for x in p if not x['hold']]
    return dict(n=len(run), hits=r.hits, fly=[e['pt'] for e in r.flown], tiers=r.tiers + [e['parT'] for e in r.flown], lost=[e['v'] for e in r.of('lose')], open=r.opening() and (r.opening()[0], r.opening()[1]), steps=[(b['pt'], b['pt'] - a['pt'], a, b) for a, b in zip(p, p[1:])], sum=(r.last['dk'], r.last['dp']), run=r)


def spent(r):
    """감춰졌다가 다시 보일 때마다 (그 패턴의 틱, 그로부터 네 틱 안의 두 걸음들): 난이도의 빠르기로는 네 틱에 한 번보다 자주 오지 않으니, 둘이면 모아 둔 것이 둘이었다"""
    p = r.pat; return [(b['pt'], [y['pt'] for x, y in zip(p[i:], p[i + 1:i + 5]) if y['pt'] - x['pt'] > 1]) for i, (a, b) in enumerate(zip(p, p[1:])) if a['gone'] and not b['gone']]


def speed(part):
    lv = {v: k for k, v in LV.items()}[part]; w0, w = World2(lv=lv), World2(lv=lv, pace=True); f = 1 + QK[lv] / 100; ck(f'{part}: #qk opt {QK[lv]}', w.sc('#qk', 'opt') == QK[lv] and w0.sc('#qk', 'opt') == 0, (w.sc('#qk', 'opt'), w0.sc('#qk', 'opt')))
    for key in keys():
        with group(f'{part} {key}: 난이도의 빠르기로'):
            a, b = once(w0, key, False), once(w, key, False); two = [x for x in b['steps'] if x[1] == 2]; slow = sum(y - x for k, x, y, q in API2.close_dodges2() if k == key and QK[lv] >= q); want = (a['n'] - slow) / f + slow          # 닷지로만 피하는 것이 잇달아 오는 사이는 표의 틱 그대로
            if key in DRUM: span = D2[key]['hits'][-1] - D2[key]['don'][0] + STOP * (len(D2[key]['hits']) - 1); want = (a['n'] - span) / f + 2 * sum(EVEN[QK[lv]][key]) + REST[QK[lv]][key]          # 두 마디는 박마다 정해진 틱 수로 흐른다. 맞은 타 뒤에는 어느 빠르기로나 다섯 틱 서 있는다
            ck(f'{part} {key}: 표의 틱으로는 한 틱에 한 걸음', all(x[1] == 1 or x[2]['hold'] or x[3]['hold'] or x[1] == 0 and 1 <= x[3]['wt'] <= STOP for x in a['steps']), [x[:2] for x in a['steps'] if x[1] != 1][:5]); ck(f'{part} {key}: {a["n"]}틱이 {b["n"]}틱에(× {f:.2f}{", " + str(slow) + "틱은 그대로" if slow else ""}), 한 틱에 두 걸음까지', abs(b['n'] - want) <= 2.6 and two and all(x[1] in (0, 1, 2) for x in b['steps']), (a['n'], b['n'], round(want, 1), len(two)))
            ck(f'{part} {key}: 타격은(날아오는 것도) 같은 패턴의 틱에 같은 세기로', b['hits'] == a['hits'] == list(D2[key]['hits']) and b['fly'] == a['fly'] and b['lost'] == a['lost'], (a['hits'], b['hits'], a['fly'], b['fly'], a['lost'], b['lost'])); hid = [x[0] for x in two if x[3]['gone']]; ck(f'{part} {key}: 감춰진 채로는 두 걸음을 딛지 않는다', not hid, hid)
            for back, late in spent(b['run']): ck(f'{part} {key}: {back}틱에 다시 보인 뒤 모아 둔 걸음은 하나뿐이다', len(late) < 2, late)
            fly = a['fly']; a, b = once(w0, key, fly=fly), once(w, key, fly=fly); ck(f'{part} {key}: 다 막고 피한다(다치지 않는다)', b['hits'] == a['hits'] == list(D2[key]['hits']) and set(b['tiers']) <= {0, 3} and b['tiers'] == a['tiers'] and not any(b['lost']) and not any(a['lost']), (a['hits'], b['hits'], a['tiers'], b['tiers'], a['lost'], b['lost']))
            ck(f'{part} {key}: 같은 빈틈, 같은 북의 셈', (a['open'] or (0,))[0] == (b['open'] or (0,))[0] and abs((a['open'] or (0, 0))[1] - (b['open'] or (0, 0))[1]) <= 1 and a['sum'] == b['sum'], (a['open'], b['open'], a['sum'], b['sum']))
        note(f'{part} {key}: 끝까지 {once(w0, key, False)["n"]} → {once(w, key, False)["n"]}틱')
    for x in (w0, w): x.errors(f'{part}: 모의기가 모르는 명령 · 없는 함수')


def beats():
    for lv in LV:
        w = World2(lv=lv, pace=True); said = []
        for key in keys(DRUM):
            n = len(D2[key]['hits']); told, rest = list(EVEN[QK[lv]][key]), REST[QK[lv]][key]
            for name, plan, miss, d in (('다 막는다', True, (), DIST), ('하나도 안 막는다', False, range(n), DIST), ('순간이동으로 시작한다', False, range(n), 9.0), ('첫 타부터 하나 걸러 놓친다', True, range(0, n, 2), DIST), ('둘째 타부터 하나 걸러 놓친다', True, range(1, n, 2), DIST)):          # 싸움에서처럼 틱 안에서 시작한다
                r = once(w, key, plan, miss=miss, own=True, dist=d)['run']; heard, blow = [e['t'] for e in r.of('snd') if e['n'] in ('p2/don', 'p2/clack')], [e['t'] for e in r.judged]; a, b = [q - p for p, q in zip(heard, heard[1:])], [q - p for p, q in zip(blow, blow[1:])]
                ck(f'{LV[lv]} {key}, {name}: 들려준 마디 {told} = 치는 마디, 그 사이에 {rest}틱(두 박 + 1)을 쉰다', a == b == told and blow[0] - heard[-1] == rest, (a, b, blow and heard and blow[0] - heard[-1])); ck(f'{LV[lv]} {key}, {name}: 막은 타는 다 퍼펙트다', [t == 3 for t in r.tiers] == [i not in miss for i in range(n)], r.tiers)
                stop = [(sum(x['hold'] for x in r.rows if p < x['t'] <= q), sum(1 <= x['wt'] <= STOP for x in r.rows if p < x['t'] <= q)) for p, q in zip(blow, blow[1:])]; ck(f'{LV[lv]} {key}, {name}: 막은 타 뒤에는 세계가, 놓친 타 뒤에는 갑주가 {STOP}틱 멎는다', stop == [(0, STOP) if i in miss else (STOP, 0) for i in range(n - 1)], stop)
            said.append(f'{key} {a}')
        note(f'{LV[lv]}: 들리는 사이 ' + ' · '.join(said)); w.errors(f'{LV[lv]}: 모의기가 모르는 명령 · 없는 함수')


def free():
    fly = [e['pt'] for e in World2(lv=3).play('spears', after=1).flown]; w = World2(lv=3, light=True, pace=True); w.to2(0); w.lock(False); bad, last, acts, pat, r0 = [], None, None, 0, len(w.rows)
    for _ in range(2400):
        if w.sc('#ph') != PH['p2'] or w.body is None: break
        t = w.sc('#pat'); key = KEY2.get(t)
        if t != pat or key and last and last['pt'] > w.sc('#pt') + 1: pat = t; acts = hand(w, key, fly if key == 'spears' else ()) if key else None
        w.face(); r = w.tick(**(acts(0) if acts else {})); w.P('curHealth', max(150, w.P('curHealth')))
        if last is not None and not r['pat'] and not last['pat'] and r['qn'] and not r['hold']: bad.append((r['t'], r['qn']))
        last = r
    n = len(w.rows) - r0; ck('풀어 놓은 싸움(극한): 다섯 북을 다 찢는다', w.sc('#dk') == 5 or w.sc('#ph') == PH['out'], (w.sc('#dk'), w.sc('#ph'), n)); ck('풀어 놓은 싸움: 쉬는 동안에는 남는 걸음을 모으지 않는다', not bad, bad[:5]); two = [(b['pt'], KEY2.get(b['pat'])) for a, b in zip(w.rows[r0:], w.rows[r0 + 1:]) if b['pat'] == a['pat'] != 0 and b['pt'] - a['pt'] > 1 and b['gone']]; ck('풀어 놓은 싸움: 감춰진 채로 두 걸음을 딛지 않는다', not two, two[:5]); note(f'극한의 빠르기로 다 막는 데 {n / 20:.1f}초'); w.errors('풀어 놓은 싸움')


for part in PARTS: speed(part) if part in LV.values() else globals()[part]()
done()
