"""test_quick3.py: 난이도의 빠르기(mboss/quick, `#qk opt` %)로 도는 라이덴 3페이즈의 패턴과 사라지는 박자.

    python3 -B test_quick3.py <팩> [normal] [extreme] [beats] [free]          normal:pass,star 처럼 패턴을 고를 수 있다

normal · extreme  패턴마다 표의 틱으로 한 번, 그 난이도의 빠르기로 한 번 막고 피한다: 같은 패턴의 틱에 같은 타, 걸린 틱의 비, 한 틱에 두 걸음까지, 감춰진 동안에는 한 걸음이고 그동안 모이는 것도 한 걸음까지, 같은 빈틈, 다치지 않음
beats             사라지는 박자의 다섯 판: 박 하나는 언제나 같은 틱 수로 흐른다. 비어 있는 박도 셈에 들어, 하나를 건너뛰면 꼭 두 배, 셋을 건너뛰면 꼭 네 배다(다 막을 때와 하나도 안 막을 때, 난이도마다). 막은 타 뒤에는 세계가, 놓친 타와 빈 박 뒤에는 그녀가 다섯 틱 멎는다
free              풀어 놓은 싸움(극한): 쉬는 틱에는 한 걸음, 감춰진 채로는 두 걸음을 딛지 않는다"""
from collections import Counter
from lib3 import *  # noqa: F401,F403
PARTS, ONLY = parts(('normal', 'extreme', 'beats', 'free'))
QK = {0: 10, 1: 10, 2: 10, 3: 21, 4: 10}
PULSE = {10: 13, 21: 12}          # 표의 아홉 틱 = 박 하나의 세계 틱: 9 / 1.1 = 8.2, 9 / 1.21 = 7.4 에 멎는 다섯 틱을 더한 것
TWO_S = 12          # 닷지로만 피하는 것 둘의 사이가 표의 틱으로 이만큼이면 난이도의 빠르기로 돌아도 닷지가 다시 된다: 3페이즈에는 더 가까운 것이 없다
KEYS = [k for k in RUN3 if k != 'caught']
def keys(all_=KEYS): return [k for k in all_ if ONLY is None or k in ONLY]


def hand(w, key, guard=True):
    """다음 타의 두 걸음 앞(그 안이면 바로)에 막거나 피한다"""
    d = D3[key]; left = list(zip(d['hits'], d['kind'])) if guard else []
    def act(pt):
        now = w.sc('#pt') if w.sc('#pat') == d['tid'] else -9
        if left and now >= left[0][0] - 2 and w.sc('#btHold', 'cb') != 1: h, k = left.pop(0); return dict(f=k == 'F', q=k != 'F')
        return {}
    return act


def toward(w): w.walk(-.28, keep=2.4) if w.sc('#opn') and w.rows[-1]['d'] > 2.6 else w.face()


def once(w, key, guard=True, **k):
    r = w.play(key, act=hand(w, key, guard), move=toward, after=2, wait=2, **k); p = r.pat; run = [x for x in p if not x['hold']]
    return dict(n=len(run), hits=r.hits, tiers=r.tiers, lost=r.lost, open=r.opening() and (r.opening()[0], r.opening()[1]), steps=[(b['pt'], b['pt'] - a['pt'], a, b) for a, b in zip(p, p[1:])], run=r)


def spent(r):
    """감춰졌다가 다시 보일 때마다 (그 패턴의 틱, 그로부터 네 틱 안의 두 걸음들): 난이도의 빠르기로는 네 틱에 한 번보다 자주 오지 않으니, 둘이면 모아 둔 것이 둘이었다"""
    p = r.pat; return [(b['pt'], [y['pt'] for x, y in zip(p[i:], p[i + 1:i + 5]) if y['pt'] - x['pt'] > 1]) for i, (a, b) in enumerate(zip(p, p[1:])) if a['gone'] and not b['gone']]


def speed(part):
    lv = {v: k for k, v in LV.items()}[part]; w0, w = World3(lv=lv), World3(lv=lv, pace=True); f = 1 + QK[lv] / 100; ck(f'{part}: #qk opt {QK[lv]}', w.sc('#qk', 'opt') == QK[lv] and w0.sc('#qk', 'opt') == 0, (w.sc('#qk', 'opt'), w0.sc('#qk', 'opt')))
    for key in keys():
        d = D3[key]; ss = [h for h, k in zip(d['hits'], d['kind']) if k == 'S']; assert all(b - a >= TWO_S for a, b in zip(ss, ss[1:]))
        with group(f'{part} {key}: 난이도의 빠르기로'):
            a, b = once(w0, key, False), once(w, key, False); two = [x for x in b['steps'] if x[1] == 2]; want = a['n'] / f; slack = 2.6 + len(d['gone']) * .4          # 감춰진 동안 모인 것 가운데 하나 넘는 것은 버린다
            ck(f'{part} {key}: 표의 틱으로는 한 틱에 한 걸음', all(x[1] == 1 or x[2]['hold'] or x[3]['hold'] for x in a['steps']), [x[:2] for x in a['steps'] if x[1] != 1][:5]); ck(f'{part} {key}: {a["n"]}틱이 {b["n"]}틱에(× {f:.2f}), 한 틱에 두 걸음까지', abs(b['n'] - want) <= slack and two and all(x[1] in (0, 1, 2) for x in b['steps']), (a['n'], b['n'], round(want, 1), len(two)))
            ck(f'{part} {key}: 타격은 같은 패턴의 틱에 같은 세기로', b['hits'] == a['hits'] == list(d['hits']) and b['lost'] == a['lost'] == lose3(key, lv), (a['hits'], b['hits'], a['lost'], b['lost'])); hid = [x[0] for x in two if x[3]['gone']]; ck(f'{part} {key}: 감춰진 채로는 두 걸음을 딛지 않는다', not hid, hid)
            for back, late in spent(b['run']): ck(f'{part} {key}: {back}틱에 다시 보인 뒤 모아 둔 걸음은 하나뿐이다', len(late) < 2, late)
            n = 3 if key == 'rift' else len(d['hits']); a, b = once(w0, key), once(w, key); ck(f'{part} {key}: 다 막고 피한다(다치지 않는다)', b['hits'] == a['hits'] == list(d['hits'][:n]) and b['tiers'] == a['tiers'] and not any(b['lost']) and not any(a['lost']), (a['hits'], b['hits'], a['tiers'], b['tiers'], a['lost'], b['lost']))
            ck(f'{part} {key}: 같은 빈틈', (a['open'] or (0,))[0] == (b['open'] or (0,))[0] and abs((a['open'] or (0, 0))[1] - (b['open'] or (0, 0))[1]) <= (4 if key == 'five' else 1), (a['open'], b['open']))
        note(f'{part} {key}: 끝까지 {once(w0, key, False)["n"]} → {once(w, key, False)["n"]}틱; 별에서 타까지 {stars(b["run"], d)}')
    for x in (w0, w): x.errors(f'{part}: 모의기가 모르는 명령 · 없는 함수')


def stars(r, d):
    """금빛 별이 뜬 틱에서 그 타까지의 세계 틱"""
    at = {e['pt']: e['t'] for e in r.of('judge')}; return [next((at[h] - e['t'] for h in d['hits'] if h > e['pt'] and h in at), None) for e in r.of('star')]


# ===================================================================================================== 고른 박
def beats():
    for lv in LV:
        w = World3(lv=lv, pace=True); q = PULSE[QK[lv]]; said = []
        for n in range(1, 6):
            if ONLY and f'fade{n}' not in ONLY: continue
            key = f'fade{n}'; d = D3[key]; want = [(b - a) // 9 * q for a, b in zip(d['hits'], d['hits'][1:])]
            for name, guard in (('다 막는다', True), ('하나도 안 막는다', False)):
                w.fade(n); t0 = w.s.t - w.sc('#pt'); r = w.round(n, act=hand(w, key, guard), cut=66 if guard else None, fresh=False)
                blow = [e['t'] for e in r.judged]; gap = [b - a for a, b in zip(blow, blow[1:])]; ck(f'{LV[lv]} {key}, {name}: 타와 타 사이 {want}틱(박 하나에 {q}틱)', r.hits == list(d['hits']) and gap == want, (r.hits, gap)); stand = Counter(x['pt'] for x in r.pat if 1 <= x['wt'] <= 5); held = Counter(x['pt'] for x in r.pat if x['hold']); ck(f'{LV[lv]} {key}, {name}: 마지막 박 앞의 박마다 다섯 틱 멎는다', stand == {h + 1: 5 for h in API3.BEATS[:-1] if not guard or h not in d['hits']} and held == ({h: 5 for h in d['hits']} if guard else {}), (stand, held)); two = [b['pt'] for a, b in zip(r.pat, r.pat[1:]) if b['pt'] - a['pt'] > 2]; ck(f'{LV[lv]} {key}, {name}: 한 틱에 두 걸음까지', not two, two)
                if guard: ck(f'{LV[lv]} {key}: 다 막으면 {"다음 판" if n < 5 else "p3_last"}으로 간다', r.next == (PH['fade'], f'fade{n + 1}') if n < 5 else 'p3_last' in r.plays, (r.next, r.tiers, r.plays))
            said.append(f'{key} 첫 타까지 {blow[0] - t0 if blow else "-"}, 사이 {gap}')
        note(f'{LV[lv]}: ' + ' · '.join(said)); w.errors(f'{LV[lv]}: 모의기가 모르는 명령 · 없는 함수')


# ===================================================================================================== 풀어 놓은 싸움
def free():
    w = World3(lv=3, light=True, pace=True); w.to3(); w.heal(); w.lock(False); bad, last, acts, pat, r0, hurt = [], None, None, 0, len(w.rows), 0
    for i in range(3000):
        if w.sc('#ph') != PH['p3'] or w.body is None: break
        t = w.sc('#pat'); key = KEY3.get(t)
        if t != pat or key and last and last['pt'] > w.sc('#pt') + 1: pat = t; acts = hand(w, key) if key else None
        if i % 10 == 0 and w.rows[-1]['opn'] > 0: strike(w, 60)
        n0 = len(w.ev); toward(w); r = w.tick(**(acts(0) if acts else {})); hurt += sum(e['v'] > 0 for e in w.ev[n0:] if e['k'] == 'lose'); w.P('curHealth', HPMAX)
        if last is not None and not r['pat'] and not last['pat'] and r['qn'] and not r['hold']: bad.append((r['t'], r['qn']))
        last = r
    rs = w.rows[r0:]; ck('풀어 놓은 싸움(극한): 표대로 막는 손은 하나도 맞지 않는다', not hurt, (hurt, [(KEY3.get(e['pat']), e['pt'], e['v']) for e in w.ev if e['k'] == 'lose' and e['v']][:6])); ck('풀어 놓은 싸움: 쉬는 동안에는 남는 걸음을 모으지 않는다', not bad, bad[:5]); two = [(b['pt'], KEY3.get(b['pat'])) for a, b in zip(rs, rs[1:]) if b['pat'] == a['pat'] != 0 and b['pt'] - a['pt'] > 1 and b['gone']]; ck('풀어 놓은 싸움: 감춰진 채로 두 걸음을 딛지 않는다', not two, two[:5]); sq = [k for k, _, _ in seq3(rs)]; note(f'극한의 빠르기로 {len(rs) / 20:.1f}초에 패턴 {len(sq)}개: {" ".join(map(str, sq))}'); w.errors('풀어 놓은 싸움')


for part in PARTS: speed(part) if part in LV.values() else globals()[part]()
done()
