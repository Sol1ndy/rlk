"""test_p2.py: 라이덴 2페이즈의 패턴 열 가지와 북의 셈. 기대하는 값은 손으로 적은 설계의 표(lib2.D2)의 것이다.

    python3 -B test_p2.py <팩> [부분[:패턴,…] …]

still   가만히 서서 다 맞는다: 북소리 · 타격의 틱 · 판정의 모양 · 세기 · 밀어냄 · 별 · 번개 · 멈춤의 스위치 · 미끄러짐과 도는 것 · 체력과 균형은 그대로
parry   다 퍼펙트로 막는다: 마디 하나에 북 하나, 번개가 북으로 간다 · 사이의 패턴은 빈틈 34틱과 퍼펙트마다 50
held    F 를 누르고만 있다: 피해는 반, 북은 그대로 · 막을 수 없는 타는 그대로 맞는다
tiers   누르는 때마다: 2단계부터만 북을 찢는다, 난이도 넷
dodge   난이도의 빠르기로 타마다 한 번 닷지한다: 퍼펙트 닷지 · 느린 화면 · 그동안 맞지 않음, 그리고 닷지만 하는 사람은 맞지 않는다
miss    한 타씩 놓친다: 놓친 만큼 남고, 다시 온 마디에서는 남은 것이 다 찢어진 타에서 터진다
chips   때려서 깎는 양: 평타 · 스킬(진짜 키로 하나씩) · 한도 500 · 한도에 걸리지 않는 둘 · 넘치지 않음 · 고리가 도는 동안 맞은 것은 올라오는 북의 몫
torn    마디나 다른 패턴의 한가운데에서 북이 터진다: 그 패턴은 끝나고 판정도 날아가던 것도 없다
burst   터진 뒤의 40틱: 클립 · 갑주가 가라앉음 · 고리의 모델 · 체력 막대의 다섯 칸 · 스킬에 끊기지 않음
stars   같은 북이 세 번째 올 때는 별이 타마다
blinks  갑주째의 순간이동: 감춰짐 · 자리 · 화면 안 · 감춰진 동안 맞지 않음
spears  번개 창 다섯: 닿는 틱 · 막기 · 닷지 · 걸음         rings   번개 고리: 거리마다 닿는 틱 · 때맞춘 닷지 · 막을 수 없음         clap    두 손의 덮치기: 두께와 너비, 막을 수 없음
walk    걷는 플레이어: 닿는가, 2칸보다 가까워지지 않는가, 물러나지 않는 때          turn    뒤로 돌아간 플레이어를 따라 도는 빠르기, 잠근 뒤에는 돌지 않음          dist    1.5 ~ 14칸에서 시작하기
whole   갑주의 부품이 늘 한 덩어리로 몸을 따라간다: 걷는 동안 · 느린 화면 · 순간이동 · 터질 때
order   풀어 놓은 싸움의 차례: 다 막을 때와 하나도 못 막을 때
reel    스킬에 맞음: 북 사이의 패턴에서만 휘청한다          cost    한 틱의 명령
ends    60 % 에서 장면을 지나 2페이즈로(다 보고 · 건너뛰고), 다섯째 북에서 싸움의 끝으로, 갑주가 떠난 뒤 맨몸이 서는 자리"""
from collections import Counter
from lib2 import *  # noqa: F401,F403

NAMES = ('still', 'parry', 'held', 'tiers', 'dodge', 'miss', 'chips', 'torn', 'burst', 'stars', 'blinks', 'spears', 'rings', 'clap', 'walk', 'turn', 'dist', 'whole', 'order', 'reel', 'cost', 'ends')
PARTS, ONLY = parts(NAMES)
EPS = .012
TR = json.loads((DP / API2.TRACK2).read_text(encoding='utf-8'))['clips']          # 클립의 틱마다 날 · 손 · 북의 자리(몸의 좌표)
def keys(all_=K2): return [k for k in all_ if ONLY is None or k in ONLY]
def length(key): return API2.CLIPS2[API2.PAT2[key].clip][0]
def left_of(key): return 1000 * (5 - nth(key))
RIG = 34          # 둘째 리그의 부품(번개와 북의 모델까지, 그림자는 빼고)
SLOW, SAFE_T = 8, 19          # 퍼펙트 닷지: 세계가 멎는 틱의 수, 그 뒤로 맞지 않는 진짜 틱
def freezes(r): return [b['t'] for a, b in zip(r.rows, r.rows[1:]) if b['hold'] and not a['hold']]


# ===================================================================================================== 어느 패턴에나 맞아야 하는 것
def common(w, r, key, name=''):
    """체력은 60 % 에 멎어 있고 균형 · 그로기 · 넘어짐이 없다, 2칸보다 가까워지지 않는다, 막대의 다섯 칸이 셈과 같다"""
    rs = [x for x in r.rows if x['ph'] == PH['p2']]; t = f'{key}{": " + name if name else ""}'; ck(f'{t}: 체력은 {FLOOR} 그대로, 균형 · 그로기 · 넘어짐이 없다', rs and all((x['mhp'], x['bal'], x['grg'], x['down']) == (FLOOR, 0, 0, 0) for x in rs), next(({k: x[k] for k in ('t', 'pt', 'mhp', 'bal', 'grg', 'down')} for x in rs if (x['mhp'], x['bal'], x['grg'], x['down']) != (FLOOR, 0, 0, 0)), len(rs)))
    near = [(x['pt'], round(x['d'], 2)) for x in rs if not x['gone'] and x['d'] < API2.BODY_RULE - .03]; ck(f'{t}: {API2.BODY_RULE}칸보다 가까워지지 않는다', not near, near[:6])
    if not w.light: b = [(x['t'], x['sub'], 1000 * (5 - x['dk']) - x['dp']) for a, x in zip(rs, rs[1:]) if x['sub'] not in (1000 * (5 - x['dk']) - x['dp'], 1000 * (5 - a['dk']) - a['dp']) or (x['subc'], x['subm']) != (2, FIVE['len'])]; ck(f'{t}: 막대의 다섯 칸 = 남은 북', not b, b[:4])
    up = [(x['pt'], x['dp'], x['dch']) for x in rs if not (0 <= x['dp'] < 1000 or x['dk'] == 5) or not 0 <= x['dch'] <= HALF]; ck(f'{t}: 깎인 양은 0 ~ 999, 때려서 깎은 것은 {HALF}까지', not up, up[:4])


def shape_ok(e, h, at, was):
    """판정이 약속표의 타와 같은가(모양 · 치수 · 자리 · 밀어냄 · 막을 수 있는가 · 넘어뜨리는가). at = 놓은 틱의 줄, was = 그 앞 틱의 줄(벼락은 플레이어가 서 있던 자리에 떨어진다)"""
    here = e['pos'][::2]; flag = (e['kb'], e['np'] > 0, e['st']) == (h.kb, h.mode == 'S', h.strong)
    if h.shape == 'band':          # 덮치는 두 손: 앞 CLAP_AT 칸을 가운데로 (너비, 앞뒤 두께). 줄의 판정을 세로로 놓든 가로로 놓든 같은 네모다
        f, q = way(e['yaw']), way(at['yaw']); c = here[0] + f[0] * e['r'] / 20 - at['pos'][0], here[1] + f[1] * e['r'] / 20 - at['pos'][1]; side = 60 < abs(wrap(e['yaw'] - at['yaw'])) % 180 < 120; size = (e['r'] / 10, e['hw'] / 10) if side else (e['hw'] / 10, e['r'] / 10)
        return flag and all(abs(a - b) < .02 for a, b in zip(size, h.dims)) and abs(c[0] * q[0] + c[1] * q[1] - API2.CLAP_AT) < .15 and abs(c[1] * q[0] - c[0] * q[1]) < .15, (size, fmt(c))
    dims = {'sector': lambda: (e['r'] / 10, e['ang']), 'disc': lambda: (e['r'] / 10,), 'line': lambda: (e['r'] / 10, e['hw'] / 10)}[h.shape](); far = min(math.dist(here, x['at']) for x in (at, was)) if h.by == 'b' else math.dist(here, at['pos'])
    return flag and all(abs(a - b) < .02 for a, b in zip(dims, h.dims)) and far < .3, (dims, round(far, 2))


def volts(r, key):
    """언월도와 두 큰 손의 번개가 표(VOLT2)대로 바뀌는가 -> 어긋난 것 {(부품, 틱): (본 것, 약속)}"""
    rows = API2.VOLT2[API2.PAT2[key].clip]; bad = {}; gone = {x['pt'] for x in r.pat if x['gone']}
    for part in API2.VOLT_PARTS:
        cur, ev = 'off', {e['pt']: e['n'].split('/')[1] for e in r.of('volt') if e['pat'] == r.tid and e['n'].startswith(part + '/')}
        for t in range(r.pat[-1]['pt'] + 1):
            cur = ev.get(t, cur); want = next((v for p, a, b, v in reversed(rows) if p == part and a <= t <= b), 'off')
            if cur != want and t not in gone: bad[part, t] = (cur, want)
    return bad


def glide(r, key, d):
    """미끄러지는 빠르기 · 그 바뀜 · 도는 빠르기 · 잠근 뒤에는 돌지 않고 더 빨라지지 않는다 · 서 있어야 하는 틱"""
    st = r.steps(); f = {t: a for t, (a, _) in st.items()}; hs = API2.HITS2[key]
    fast = {t: a for t, a in f.items() if not -API2.GLIDE_B - EPS <= a <= API2.GLIDE_F + EPS}; ck(f'{key}: 한 틱에 앞으로 {API2.GLIDE_F}, 뒤로 {API2.GLIDE_B}칸까지', not fast, fast)
    jerk = {t: (f[t - 1], f[t]) for t in f if t - 1 in f and abs(f[t] - f[t - 1]) > API2.GLIDE_A + 2 * EPS}; ck(f'{key}: 빠르기는 한 틱에 {API2.GLIDE_A} 까지 바뀐다', not jerk, jerk)
    gone = {x['pt'] for x in r.pat if x['gone']}; tn = {t: a for t, a in r.turned().items() if t not in gone and t - 1 not in gone}; ck(f'{key}: 한 틱에 {API2.TURN2}도까지 돈다', all(a <= API2.TURN2 + .5 for a in tn.values()), {t: a for t, a in tn.items() if a > API2.TURN2 + .5})
    lock = {t for h, x in zip(d['hits'], hs) for t in range(h - x.lock + 1, h + 1)}; ck(f'{key}: 겨눔을 잠근 뒤 타격까지 돌지 않는다', not [t for t in tn if t in lock], {t: a for t, a in tn.items() if t in lock}); q = {t: (f[t - 1], f[t]) for t in f if t in lock and t - 1 in f and abs(f[t]) > abs(f[t - 1]) + EPS}; ck(f'{key}: 자리를 잠근 뒤에는 더 빨라지지 않는다', not q, q)
    still = {t for a, b in API2.STILL2.get(API2.PAT2[key].clip, ()) for t in range(a + 1, b + 1)}; mv = {t: m for t, m in r.moved().items() if t in still}; ck(f'{key}: 서 있어야 하는 틱에 움직이지 않는다', not mv, mv)
    if key in DRUM or key == 'spears': come = [(a, b) for a, b, m in API2.MOVE2[key] if m == 'come']; back = {t: a for t, a in f.items() if a < -.02 and any(x <= t <= y for x, y in come)}; ck(f'{key}: 북을 듣는 동안에는 물러나지 않는다', not back, back)
    if d['tempo']: on = {x['pt']: x['on'] for x in r.pat if not x['hold']}; bad = {t: v for t, v in on.items() if v != int(t >= d['hits'][-1])}; ck(f'{key}: 멈춤의 스위치는 마지막 타의 틱까지 0', set(bad) <= {0, d['hits'][-1], d['hits'][-1] - 1}, bad)
    else: ck(f'{key}: 멈춤의 스위치는 늘 1', all(x['on'] == 1 for x in r.pat), [x['pt'] for x in r.pat if x['on'] != 1])


# ===================================================================================================== 가만히
def still():
    w = World2(); w.count_lines()
    for key in keys():
        with group(f'{key}: 가만히 서서 다 맞는다'): said = still_one(w, key)
        note(said)
    w.errors()


def still_one(w, key):
    d, p, hs = D2[key], API2.PAT2[key], API2.HITS2[key]; r = w.play(key, after=30); n = length(key)
    if not ck(f'{key}: 시작해서 클립의 끝 {n}틱에 놓는다', r.started and r.end is not None and r.pat[-1]['pt'] == n - 1, (r.started, r.end, r.pat[-1:] and r.pat[-1]['pt'], n)) and not r.started: return '시작하지 않는다'
    ck(f'{key}: 북소리 {d["don"]}, 북채끼리 {d["clack"]}', tuple(r.snds('don')) == d['don'] and tuple(r.snds('clack')) == d['clack'] and {e['n'] for e in r.of('don')} == ({nth(key) + 1} if d['don'] else set()), (r.snds('don'), r.snds('clack'), [e['n'] for e in r.of('don')]))
    if d['don']: ck(f'{key}: 북을 칠 때마다 가죽 위에 번개가 튄다(카메라에서 북은 작아서 이것이 박을 보여 준다)', tuple(r.ticks('fx2', 'beat')) == d['don'], r.ticks('fx2', 'beat'))
    ck(f'{key}: 타격의 틱 {d["hits"]}, 그 밖에는 없다', r.hits == list(d['hits']) and len(r.of('judge')) == len(d['hits']) + len(d['throw']) + len(d['rings']), (r.hits, [(e['pt'], e['src']) for e in r.of('judge')]))
    made = r.of('hz', src='body'); by = {x['t']: x for x in r.rows}; ok = [shape_ok(e, h, by[e['t']], by.get(e['t'] - 1, by[e['t']])) for e, h in zip(made, hs)]; ck(f'{key}: 판정이 타격의 틱에 치도록 놓이고, 모양과 값이 약속표대로', [e['pt'] + e['tell'] for e in made] == list(d['hits']) and all(a for a, _ in ok), [(e['pt'], h.event, q, {k: e[k] for k in ('r', 'hw', 'ang', 'kb', 'np', 'st', 'tell')}) for e, h, (a, q) in zip(made, hs, ok) if not a] or [e['pt'] for e in made])
    want = lose2(key); lost = [e['v'] for e in r.of('lose', src='body')]; ck(f'{key}: 세기 {d["pct"]} % = {want}', lost == want, lost); s_ = [e['v'] for e in r.of('lose', src='proj')]; q_ = [e['v'] for e in r.of('lose')] if d['rings'] else []
    ck(f'{key}: 날아오는 것의 세기', s_ == [hp_of(API2.PCT2[SPEAR])] * len(d['throw']) and q_ == [hp_of(API2.PCT2[WAVE])] * len(d['rings']), (s_, q_)); push = [e['v'] for e in r.of('push') if e['v']]; ck(f'{key}: 밀어내는 것은 마지막 타뿐, 넘어뜨리는 타 {d["strong"]}', len(push) == (len(d['rings']) or int(not d['strong'])) and len(r.of('struck')) == len(d['strong']), (push, len(r.of('struck'))))
    ck(f'{key}: 금빛 별은 {d["stars"]} 틱에만, 도우미 소리도 같은 틱', set(r.ticks('star')) - set(d['throw']) == set(d['stars']) and r.ticks('star') == r.ticks('starsnd'), (r.ticks('star'), r.ticks('starsnd'))); out = sorted(e['pt'] for e in r.of('outline') if e['pat'] == r.tid); ck(f'{key}: 보라 별과 윤곽선은 {d["signs"]} 틱에만', tuple(r.ticks('fx', 'star_v')) == d['signs'] and tuple(out) == d['signs'], (r.ticks('fx', 'star_v'), out))
    sky = tuple(h for h, b in zip(d['hits'], d['by']) if b == 'b'); th = [e['pt'] for e in r.of('fx2', 'thread')]; ck(f'{key}: 벼락의 7틱 앞에 실 한 가닥', tuple(t + 7 for t in th) == sky, th); far = [(e['pt'], round(math.dist(e['pos'][::2], r.at(e['pt'])['at']), 2)) for e in r.of('fx2', 'thread') if r.at(e['pt'])]; ck(f'{key}: 실은 플레이어의 자리에 내려온다', all(x < .4 for _, x in far), far)
    fell = [(e['pt'], e['n'], round(math.dist(e['pos'][::2], r.at(e['pt'])['at']), 2)) for e in r.of('fx', 'bolt') + r.of('snd', 'zap_big') if e['pt'] in sky and r.at(e['pt'])]; ck(f'{key}: 벼락의 그림과 소리도 플레이어의 자리에 떨어진다(앞 타의 판정이 아니라)', sorted(x[:2] for x in fell) == sorted((t, n) for t in sky for n in ('bolt', 'zap_big')) and all(x[2] <= .5 for x in fell), fell)
    ck(f'{key}: 클립은 {p.clip} 하나', [n for n in r.plays if not n.startswith(('p2_idle', 'p2_fwd', 'p2_back'))] == [p.clip], r.plays); v = volts(r, key); ck(f'{key}: 언월도와 큰 손의 번개가 표(VOLT2)대로 바뀐다', not v, dict(list(v.items())[:6]))
    glide(r, key, d); common(w, r, key); reach = [x for x, b in zip(r.reach, d['by']) if b != 'b']; ck(f'{key}: 타격할 때의 거리가 {API2.NEAR} ~ {API2.FAR} 이고 플레이어를 본다', all(API2.NEAR - .1 <= x <= API2.FAR + .1 for x in reach) and all(abs(wrap(yaw_to(r.at(h)['pos'], r.at(h)['at']) - r.at(h)['yaw'])) < 20 for h in d['hits']), reach)
    z = r.last; ck(f'{key}: 북은 그대로, 빈틈도 터짐도 없다', (z['dk'], z['dp']) == (nth(key), 0) and r.opening() is None and not r.bursts, (z['dk'], z['dp'], r.opening(), len(r.bursts))); ck(f'{key}: 끝난 뒤에 남은 것이 없다', not quiet(w) and not z['inv'] and not w.left(fx=False), (quiet(w), z['inv'], w.left(fx=False)))
    mean = sum(x for x, y in zip(r.cmds, r.rows) if y['pat'] == r.tid) / max(1, len(r.pat)); ck(f'{key}: 한 틱의 명령(온 게임)이 평균 900, 한 번에 1,400까지', mean <= 900 and max(r.cmds) <= 1400, (round(mean), max(r.cmds))); return f'{key}: 타격 {r.hits}, 잃은 체력 {[e["v"] for e in r.of("lose")]}; 거리 {r.reach}, 옮긴 길 {sum(r.moved().values()):.2f}칸; 한 틱의 명령 평균 {mean:.0f}, 가장 많이 {max(r.cmds)}'


def ray(e):
    """이펙트가 뻗는 줄의 끝(길이는 l / 10칸)"""
    a, b = math.radians(e['yaw']), math.radians(e['pitch']); n = int(e['a'].get('l', 0)) / 10; return e['pos'][0] - math.sin(a) * math.cos(b) * n, e['pos'][1] - math.sin(b) * n, e['pos'][2] + math.cos(a) * math.cos(b) * n
def drum_at(x, c, k):
    """북이 k 번 터진 갑주에서 맨 위의 북 한가운데의 자리(c = 몸에서 본 자리)"""
    f = way(x['yaw']); return x['pos'][0] + c[0] * f[1] + c[2] * f[0], 201 + c[1] - API2.SINK * k, x['pos'][1] - c[0] * f[0] + c[2] * f[1]
def lens_of(x):
    """카메라: 플레이어의 눈(모의기에서는 앉은 자리에서 1.62칸 위)에서 시선의 뒤로 3.5칸"""
    f = way(x['cam']); return x['at'][0] - 3.5 * f[0], 201 + RIDE + 1.62, x['at'][1] - 3.5 * f[1]
def angle_at(c, a, b):
    """c 에서 본 두 자리 사이의 각도"""
    u, v = [[q - p for p, q in zip(c, z)] for z in (a, b)]; return math.degrees(math.acos(min(1, sum(p * q for p, q in zip(u, v)) / (math.hypot(*u) * math.hypot(*v)))))


# ===================================================================================================== 다 막는다
def open_ok(r, key):
    """-> 빈틈이 약속대로인가, 그 값(클립, 클립에서 끝까지, 타에서 클립까지)"""
    p, o = API2.PAT2[key], r.opening(); return (o is None, None) if not D2[key]['op'] else (False, None) if o is None else (o[0] == p.open and abs(o[1] - (API2.CLIPS2[p.open][2]['open'] + D2[key]['op'])) <= 1, o)


def parry():
    w = World2()
    for key in keys():
        d = D2[key]; r = w.play(key, perfect2(key), shots='F', rings='S', after=100 if key == 'drum5' else 70 if key in DRUM else 20); js = r.of('judge'); n = len(d['hits']) + len(d['throw']) + len(d['rings']); guard = sum(k == 'F' for k in d['kind']) + len(d['throw'])
        with group(f'{key}: 다 막는다'):
            ck(f'{key}: 막을 것 {guard}번은 다 퍼펙트, 피할 것 {n - guard}번은 닷지, 피해 0', len(js) == n and sum(e['parT'] == 3 for e in js) == guard and not any(e['v'] for e in r.of('lose')), ([(e['pt'], e['parT'], e['dodged'], e['src']) for e in js], [e['v'] for e in r.of('lose')])); common(w, r, key)
            last = [e['t'] for e in js][-1] if js else 0; fz = freezes(r)
            stop = [t for t in fz if not any(0 <= t - e['t'] <= SAFE_T and e['pdg'] for e in js)]          # 퍼펙트 닷지의 느린 화면은 멈춤과 다른 것이다
            if d['tempo']: ck(f'{key}: 막은 멈춤은 마지막 타에서 한 번만', len(stop) == 1 and stop[0] >= last, (stop, fz, last))
            z = [x for x in r.rows if x['ph'] in (PH['p2'], PH['out'])][-1]          # 다섯째 북이면 그 뒤로 싸움이 끝난다
            if key in DRUM:
                k, s = nth(key), d['share']; got = [x for x in r.torn()]; want = [min(1000, s * i) for i in range(1, len(d['hits']) + 1)]; seen = [dp for pt, dk, dp, _ in got if dk == k]
                ck(f'{key}: 막을 때마다 {s} 씩, 마지막 타에 북이 터진다', seen == want[:-1] and z['dk'] == k + 1, (got, z['dk'])); b = r.burst(); ck(f'{key}: 마지막 타의 틱에 터진다(p2_burst 하나, 두 틱 안에)', len(r.bursts) == 1 and b and b[0] <= 2, b); ck(f'{key}: 남은 셈이 없다', (z['dp'], z['dch'], z['dtr']) == (0, 0, 0), (z['dp'], z['dch'], z['dtr']))
                hm = r.of('fx2', 'home'); ck(f'{key}: 막아 낸 번개가 타마다 북으로 간다', len(hm) == len(d['hits']) == len(r.of('snd', 'p2/home')), (len(hm), len(r.of('snd', 'p2/home')))); by = {x['t']: x for x in r.rows}
                mk = {e['t']: e['pos'] for e in r.of('fx2', 'zap')}; bad, off = [], {}          # 표식(번개가 닿는 자리)은 카메라에서 북을 보는 줄 위에 있다: 거인의 팔이 북을 가려도 보인다
                for e in hm:          # 번개는 부딪친 데서 나와 표식에서 끝난다(길이는 .6칸마다 하나이고, 모의기의 눈은 게임보다 높다)
                    x, m = by[e['t']], mk[e['t']]; end = math.dist(ray(e), m)
                    if math.dist(e['pos'][::2], x['at']) > 2.6 or end > .7: bad.append((e['pt'], fmt(e['pos']), fmt(m), e['a'], round(end, 2)))
                ck(f'{key}: 그 번개는 부딪친 데서 맨 위의 북 쪽으로 뻗어 표식에서 끝난다', not bad and len(mk) == len(hm), bad[:3])
                for e in [*r.of('fx2', 'zap'), *r.of('fx2', 'tear'), *r.of('fx2', 'burst')]:
                    x, nm = by[e['t']], e['n']; q = drum_at(x, TR['p2_burst' if nm == 'burst' else API2.PAT2[key].clip]['top'][0 if nm == 'burst' else x['pt']], k); c = lens_of(x); far, near = math.dist(c, q), math.dist(c, e['pos']); o = angle_at(c, q, e['pos'])
                    if nm == 'burst' and math.dist(q, e['pos']) > .5 or nm != 'burst' and (o > 5 or not 1.5 < near < far): off[(nm, x['pt'])] = (fmt(e['pos']), fmt(q), round(o, 1), round(near, 2), round(far, 2))
                ck(f'{key}: 북은 그 자리에서 터지고, 번개와 뜯긴 가죽은 카메라에서 그 북에 겹쳐 보이는 앞에 선다', not off, off)
                sk = [e['n'].split('/')[1] for e in r.of('model') if e['n'].startswith('drum/')]; seq = [x for i, x in enumerate(sk) if i == 0 or sk[i - 1] != x]; ts = [API2.tear(x) for x in want]; ts = [x for i, x in enumerate(ts) if i == 0 or ts[i - 1] != x]; ck(f'{key}: 가죽이 {ts} 로 찢어진다', seq[:len(ts)] == ts, seq)
            else:
                want = TEAR['perfect'] * guard; ck(f'{key}: 퍼펙트 패링마다 {TEAR["perfect"]}: {want}', (z['dk'], z['dp'], z['dch']) == (0, min(HALF, want), min(HALF, want)), (z['dk'], z['dp'], z['dch'])); ok, got = open_ok(r, key); ck(f'{key}: 빈틈 {API2.PAT2[key].open} {d["op"]}틱', ok, got)
            ck(f'{key}: 끝난 뒤에 남은 것이 없다', not quiet(w), quiet(w))
    w.errors()


# ===================================================================================================== 누르고만 있는 막기
def held():
    w = World2()
    for key in keys():
        d = D2[key]; first = min([*d['hits'], *(t + 5 for t in d['throw']), *d['rings']]); r = w.play(key, {max(1, first - 14): 'H'}, after=6); half = lambda v: {v // 2, (v + 1) // 2}          # noqa: E731
        lost = [(e['pt'], e['v']) for e in r.of('lose', src='body')]; want = [half(v) if k == 'F' else {v} for v, k in zip(lose2(key), d['kind'])]
        ck(f'{key}: 누르고만 있으면 막을 수 있는 타는 피해가 반, 막을 수 없는 타는 그대로', len(lost) == len(want) and all(v in q for (_, v), q in zip(lost, want)), (lost, want)); z = r.last
        ck(f'{key}: 북은 조금도 찢어지지 않는다, 빈틈도 없다', (z['dk'], z['dp'], z['dch']) == (nth(key), 0, 0) and r.opening() is None and not r.bursts and not r.of('fx2', 'home'), (z['dk'], z['dp'], z['dch'], r.opening()))
        ck(f'{key}: 막은 타의 단계는 1', all(e['parT'] == 1 for e in r.of('judge') if not e['np']), [(e['pt'], e['parT'], e['np']) for e in r.of('judge')]); common(w, r, key)
    w.errors()


# ===================================================================================================== 누르는 때
def tiers():
    for lv in LV:
        w = World2(lv=lv)
        for key, i in (('drum1', 0), ('drum3', 2)):
            if ONLY and key not in ONLY: continue
            d = D2[key]; h = d['hits'][i]; w.ready(n=nth(key), wait=2); w.begin(key)
            for _ in range(200):
                if w.sc('#pat') == d['tid'] and w.sc('#pt') == h - 14: break
                w.face(); w.tick()
            sn = w.snap(); got, dp, lost = [], [], []
            for lead in range(13):
                w.back(sn); n = len(w.ev); was = 0          # was: 앞의 타를 막아 이미 찢은 몫
                for _ in range(16):
                    w.face(); pt = w.sc('#pt') + 1; was = w.sc('#dp') if pt <= h else was; w.tick(f=pt == h - lead)
                j = [e for e in w.ev[n:] if e['k'] == 'judge' and e['pt'] == h]; l = [e['v'] for e in w.ev[n:] if e['k'] == 'lose' and e['pt'] == h]; got.append(j[0]['parT'] if j else None); dp.append(w.sc('#dp') - was); lost.append(l[0] if l else None)
            ck(f'{key} · {LV[lv]}: 0 ~ 12틱 앞에 누르면 단계 {"".join(map(str, got))}: 2단계부터만 {d["share"]} 찢는다', None not in got and 3 in got and 2 in got and (1 in got or i and h - d['hits'][i - 1] <= sum(t >= 2 for t in got)) and dp == [d['share'] * (t >= 2) for t in got], (got, dp)); full_ = lose2(key, lv)[i]; cut = {3: 0, 2: full_ // 5, 1: full_ // 2, 0: full_}; ck(f'{key} · {LV[lv]}: 단계마다의 피해', all(b is not None and abs(b - cut[a]) <= 1 for a, b in zip(got, lost) if a is not None), (lost, cut))
        w.errors(f'{LV[lv]}: 모의기가 모르는 명령 · 없는 함수')


# ===================================================================================================== 닷지
def dodge():
    """난이도의 빠르기로, 타마다 한 번 닿기 두 틱 앞에 닷지한다(물러선 만큼 고리가 닿는 틱은 달라진다). 그리고 막지 않고 닷지만 하는 사람"""
    for lv in (1, 3):
        w = World2(lv=lv, pace=True, light=True)
        for key in keys():
            r = w.play(key, after=1, wait=2); js = [i for i, x in enumerate(r.rows) for e in r.of('judge') if e['t'] == x['t']]; bad = {}
            for n, j in enumerate(js):
                i = iter(range(999)); r = w.play(key, act=lambda pt: dict(q=next(i) == j - 2), after=1, wait=2); t = r.rows[j]['t']; e = [x for x in r.of('judge') if abs(x['t'] - t) <= 2]; t = e[0]['t'] if e else t; held = sum(x['hold'] for x in r.rows if t < x['t'] <= t + 24); more = [x['t'] - t for x in r.of('judge') if t < x['t'] <= t + SAFE_T and not x['dodged']]
                if not e or not e[0]['pdg'] or held != SLOW or more: bad[n + 1] = ('퍼펙트' if e and e[0]['pdg'] else '퍼펙트가 아니다', '느린 틱', held, '그 뒤에 맞은 틱', more)
            ck(f'{LV[lv]} {key}: 타마다({len(js)}) 닷지하면 퍼펙트 닷지이고, 세계가 {SLOW}틱 멎고, {SAFE_T}틱 안에는 다시 맞지 않는다', len(js) == len(D2[key]['hits']) + len(D2[key]['throw']) + len(D2[key]['rings']) and not bad, dict(list(bad.items())[:5]))
            w.ready(wait=2); e0, _ = w.begin(key); q = 0
            for _ in range(320):          # 두 틱 뒤에 맞을 것이면 지금 닷지한다(앞을 내다보고 되돌린다)
                w.P('curHealth', HPMAX); w.face(); sn, n0 = w.snap(), len(w.ev); hit = None
                for a in range(1, 4):
                    w.face(); w.tick()
                    if any(e['k'] == 'judge' and not e['dodged'] for e in w.ev[n0:]): hit = a; break
                w.back(sn); q += hit == 3; r = w.tick(q=hit == 3)
                if r['pat'] != D2[key]['tid'] and not r['pj']: break
            lost = [(e['pt'], e['src']) for e in w.ev[e0:] if e['k'] == 'judge' and not e['dodged']]; ck(f'{LV[lv]} {key}: 닷지만 하는 사람은 한 번도 맞지 않는다({q}번 누른다)', not lost, lost[:6])
        w.errors(f'{LV[lv]}: 모의기가 모르는 명령 · 없는 함수')


# ===================================================================================================== 놓친다
def miss():
    w = World2()
    for key in keys(DRUM):
        d = D2[key]; n, s, k = len(d['hits']), d['share'], nth(key); bad, over = [], []
        for i in range(1, n + 1):
            r = w.play(key, perfect2(key, skip=(i,)), after=3, wait=2); z = r.last; want = s * (n - 1); lost = [e['v'] for e in r.of('lose') if e['v']]
            if (z['dk'], z['dp'], z['dch'], z['dtr']) != (k, want, 0, 1) or r.bursts or r.hits != list(d['hits']) or r.pat[-1]['pt'] != length(key) - 1: bad.append((i, '남은 셈', (z['dk'], z['dp'], z['dch'], z['dtr']), r.hits, r.pat[-1]['pt']))
            if lost != [lose2(key)[i - 1]]: bad.append((i, '잃은 체력', lost))
        ck(f'{key}: 한 타를 놓치면 {s * (n - 1)} 이 깎인 채 남고 북은 터지지 않는다, 마디는 끝까지 친다', not bad, bad[:3])
        for i in range(1, n + 1):          # 다시 온 마디: 남은 것이 i 타 몫이면 i 번째 타에 터지고 그 뒤의 타는 오지 않는다. 다섯째 북만은 끝까지 치고 마지막 타에 터진다
            r = w.play(key, perfect2(key), have=dict(dp=1000 - s * i + (s * i - 1 if i == 1 else s - 1) // 2, dtr=1), after=60, wait=2); z = r.last
            if z['dk'] != k + 1 or z['dp'] or r.hits != list(d['hits'][:n if key == 'drum5' else i]) or len(r.bursts) != 1: over.append((i, z['dk'], z['dp'], r.hits, len(r.bursts)))
        ck(f'{key}: ' + ('남은 것이 앞의 타에서 다 깎여도 마디를 끝까지 치고 마지막 타에서 터진다' if key == 'drum5' else '남은 것이 다 찢어진 타에서 터지고 나머지 타는 오지 않는다'), not over, over[:3])
    for key in keys(FILL):
        d = D2[key]; n = len(d['hits']); bad = []
        for i in range(1, n + 1):
            r = w.play(key, perfect2(key, skip=(i,)), shots='F', rings='S', after=3, wait=2); z = r.last; o = r.opening(); guard = sum(k == 'F' for j, k in enumerate(d['kind'], 1) if j != i) + len(d['throw'])
            if (o is not None) != (i != n and d['op'] > 0): bad.append((i, '빈틈', o))
            if z['dp'] != min(HALF, TEAR['perfect'] * guard): bad.append((i, '퍼펙트의 몫', z['dp'], guard))
        if n: ck(f'{key}: 마지막만 놓치지 않으면 빈틈이 그대로 온다', not bad, bad)
    w.errors()


# ===================================================================================================== 때려서 깎는다
def chips():
    w = World2()
    def fresh(**have): w.ready(2.6, wait=2, cam=0.0); w.set(**have); w.tick(); return len(w.ev)
    def now(): return w.sc('#dk'), w.sc('#dp'), w.sc('#dch')
    e0 = fresh(); [(strike(w, 40), w.run(3)) for _ in range(4)]; ck(f'평타 한 번에 {TEAR["basic"]}', now() == (0, 4 * TEAR['basic'], 4 * TEAR['basic']), now()); ck('갑주를 때리면 쇳소리와 불티가 난다', sum(e['k'] == 'snd' and e['n'] == 'p2/metal' for e in w.ev[e0:]) == 4 == sum(e['k'] == 'fx2' and e['n'] == 'metal' for e in w.ev[e0:]), Counter((e['k'], e['n']) for e in w.ev[e0:] if e['k'] in ('snd', 'fx2')))
    fresh(); [w.tick(lc=k % 4 == 0) for k in range(50)]; n = sum(e['k'] == 'dealt' for e in w.ev[e0:]) - 4; ck('진짜 왼쪽 클릭의 평타도 맞은 수만큼', n >= 3 and now() == (0, n * TEAR['basic'], n * TEAR['basic']), (n, now()))
    for x in DRUM[:1] + ['cuts']:          # 마디와 다른 패턴의 도는 동안에도 깎인다
        r = w.play(x, at={12: lambda w: strike(w, 40), 15: lambda w: strike(w, 40)}, after=2, wait=2); ck(f'{x}: 도는 동안 맞아도 끊기지 않고 깎인다', (r.last['dp'], r.hits) == (2 * TEAR['basic'], list(D2[x]['hits'])), (r.last['dp'], r.hits))
    # 진짜 키로 스킬 하나씩: 여러 번 맞히는 스킬도 한 번 쓸 때 한 번
    B1, B2, SHIELD, DUAL = TEAR['beta'], TEAR['burst'], TEAR['shield'], TEAR['dual']
    for name, want, k in (('베타 1', B1, dict(n=1)), ('베타 1과 추가타', 2 * B1, dict(n=1, follow=True)), ('베타 2', B1, dict(n=2)), ('베타 2와 추가타', 2 * B1, dict(n=2, follow=True)), ('실드 브레이커', SHIELD, dict(n=3)), ('듀얼 브레이커', DUAL, dict(n=3, hold=24)), ('베타 4', B1, dict(n=4)), ('베타 4와 추가타', 2 * B1, dict(n=4, follow=True)),
                          *((f'버스트 {i}', B2, dict(n=i, burst=True)) for i in (1, 2, 3, 4))):
        fresh(); ev = w.cast(**k); land = sum(e['k'] == 'dealt' and e['skill'] for e in ev); got = now(); free = name in ('실드 브레이커', '듀얼 브레이커'); ck(f'{name}: {want}', land and got == (0, want, 0 if free else want), (got, f'맞은 수 {land}', f'#cs sk {w.sc("#cs", "sk")}')); note(f'{name}: 맞은 수 {land}, 깎인 양 {got[1]}, 한도에 든 양 {got[2]}, 틀어진 클립 {[e["n"] for e in ev if e["k"] == "play" and not e["n"].startswith(("p2_idle", "p2_fwd", "p2_back"))]}')
    # 한도 500
    fresh(dp=480, dch=480); strike(w, 40); w.run(3); ck(f'한도: 480 에서 평타를 맞으면 {HALF} 에 멎는다', now() == (0, HALF, HALF), now()); strike(w, 40); w.run(3); skill_hit(w, 1, down=0); w.run(30); ck('한도에 이르면 평타도 베타 스킬도 더 깎지 못한다', now() == (0, HALF, HALF), now()); skill_hit(w, 3); w.run(30); ck(f'한도에 이르러도 실드 브레이커는 {SHIELD} 를 깎는다', now() == (0, HALF + SHIELD, HALF), now())
    e0 = len(w.ev); skill_hit(w, 3); w.run(50); ck('때려서 다 깎아도 북이 터진다', now() == (1, 0, 0) and any(e['k'] == 'play' and e['n'] == 'p2_burst' for e in w.ev[e0:]), now())
    fresh(dp=400, dch=400); r = w.play('cuts', perfect2('cuts'), have=dict(dp=400, dch=400), after=2, wait=2); z = r.last; ck('퍼펙트 패링의 50 도 한도에 든다', (z['dp'], z['dch']) == (HALF, HALF), (z['dp'], z['dch'])); r = w.play('drum1', perfect2('drum1', skip=(3,)), have=dict(dp=HALF, dch=HALF), after=60, wait=2); ck('마디의 몫은 한도에 들지 않는다', r.last['dk'] == 1 and r.hits == list(D2['drum1']['hits'][:2]), (r.last['dk'], r.hits))
    # 다섯째 북은 때려 둔 몫이 있어도 마지막 타에서 터진다
    h5 = list(D2['drum5']['hits']); half = dict(dp=HALF, dch=HALF)
    for name, skip, at_, hits, want in (('다 막으면', (), None, h5, (5, 0)), ('마지막 타를 놓쳐도', (8,), None, h5, (5, 0)), ('넷째부터 놓치면 터지지 않고 남는다', (4, 5, 6, 7, 8), None, h5, (4, HALF + 3 * D2['drum5']['share'])), ('기다리는 동안 실드 브레이커를 맞으면 바로', (), {h5[4] + 2: lambda w: skill_hit(w, 3)}, h5[:5], (5, 0))):
        r = w.play('drum5', perfect2('drum5', skip=skip), have=half, at=at_, after=60, wait=2); ck(f'다섯째 북, {HALF} 에서: {name}', (r.last['dk'], r.last['dp']) == want and r.hits == hits, (r.last['dk'], r.last['dp'], r.hits)); wait = [x['dp'] for x in r.rows if x['dk'] == 4 and h5[3] + 1 < x['pt'] < h5[4] and x['pat']]; ck(f'다섯째 북, {name}: 가운데서 다 깎이면 999 에서 기다린다', 4 in skip or set(wait) == {999}, set(wait))
    # 넘치지 않는다
    fresh(dp=990); skill_hit(w, 3, st=1); w.run(60); ck('다음 북으로 넘치지 않는다(990 에서 250)', now() == (1, 0, 0), now()); r = w.play('drum1', perfect2('drum1'), have=dict(dp=600), after=60, wait=2); ck('다음 북으로 넘치지 않는다(600 에서 340 두 번)', (r.last['dk'], r.last['dp']) == (1, 0), (r.last['dk'], r.last['dp']))
    turning(w, now)
    w.errors()


def turning(w, now):
    """고리가 도는 동안(터진 뒤 0 ~ 27틱) 맞은 것은 올라오는 북의 몫이다: 막대는 맞은 틱에 바로 줄고, 가죽은 고리가 걸리는 틱에 한꺼번에 찢어진다. 걸리기 전에는 터지지 않는다"""
    click = API2.ev('p2_burst', 'click'); beta, burst_ = (lambda w: skill_hit(w, 1)), (lambda w: skill_hit(w, 5)); hit, shield = (lambda w: strike(w, 40)), (lambda w: skill_hit(w, 3))          # noqa: E731
    def dual(w): skill_hit(w, 3, st=1); skill_hit(w, 3, st=1, new=False)
    def spin(do, n=0, more=6):
        """북 n + 1 을 때려서 터뜨리고 틱마다 do {터진 뒤의 틱: 할 일} -> ({틱: (찢어진 북, 깎인 양, 때려서 깎은 양, 막대)}, [(틱, 종류, 이름)])"""
        w.ready(2.6, wait=2, cam=0.0, n=n); w.set(dp=990); w.tick(); strike(w, 40); out, ev = {}, []
        for t in range(click + more):
            do.get(t, lambda w: None)(w); k = len(w.ev); r = w.tick(); out[t] = (*now(), r['sub']); ev += [(t, e['k'], e['n']) for e in w.ev[k:]]
        return out, ev
    def skin(ev): return [(t, n[5:]) for t, k, n in ev if k == 'model' and n.startswith('drum/')]
    def rips(ev): return [(t, n) for t, k, n in ev if (k, n) in (('fx2', 'tear'), ('snd', 'p2/tear'), ('snd', 'p2/notch'))]
    whole = [(0, 'rim'), (click, 's0')]; one = [(click, 'p2/notch'), (click, 'tear'), (click, 'p2/tear')]
    q, ev = spin({}); ck('도는 동안 맞지 않으면 온전한 북이 올라온다', {x[:3] for x in q.values()} == {(1, 0, 0)} and skin(ev) == whole and rips(ev) == one[:1], (skin(ev), rips(ev)))
    q, ev = spin({5: hit}); ck(f'5틱의 평타: 막대가 그 틱에 {TEAR["basic"]} 줄고 다시 차지 않는다', q[4] == (1, 0, 0, 4000) and {q[t] for t in range(5, click + 6)} == {(1, 30, 30, 3970)}, [q[t] for t in (4, 5, 6, click)]); ck('5틱의 평타: 가죽은 고리가 걸리는 틱에 한 줄 찢어진다(걸리는 소리, 그다음에 찢어지는 것)', skin(ev) == [*whole, (click, 's1')] and rips(ev) == one, (skin(ev), rips(ev)))
    q, ev = spin({10: shield}); ck('10틱의 실드 브레이커: 400, 두 줄', q[10] == q[click + 5] == (1, 400, 0, 3600) and skin(ev) == [*whole, (click, 's2')] and rips(ev) == one, (q[10], q[click + 5], skin(ev)))
    q, ev = spin({6: burst_, 14: beta, click + 1: hit, click + 2: hit, click + 3: hit}, more=8); ck(f'때려서 깎는 한도 {HALF} 은 고리가 걸려도 이어진다', [q[t][:3] for t in (6, 14, click, click + 1, click + 2, click + 7)] == [(1, 300, 300), (1, 450, 450), (1, 450, 450), (1, 480, 480), (1, HALF, HALF), (1, HALF, HALF)], [q[t][:3] for t in (6, 14, click, click + 1, click + 2, click + 7)])
    q, ev = spin({4: dual, 9: shield, 12: shield, click + 2: hit}, more=8); ck('걸리기 전에는 아무리 맞아도 터지지 않는다: 999 에서 멎고, 걸린 뒤의 다음 타에 터진다', [q[t][:2] for t in (4, 9, 12, click, click + 1, click + 2)] == [(1, 500), (1, 900), (1, 999), (1, 999), (1, 999), (2, 0)] and skin(ev) == [*whole, (click, 's4'), (click + 2, 'rim')], ([q[t][:2] for t in (4, 9, 12, click, click + 1, click + 2)], skin(ev)))
    q, ev = spin({3: hit, 9: shield, 20: hit}, n=4, more=0); ck('다섯째 북 뒤에는 셀 북이 없다: 막대는 0 아래로 가지 않는다', {(x[0], x[1], x[3]) for x in q.values()} == {(5, 0, 0)}, sorted(set(q.values())))
    w.ready(2.6, wait=2, cam=0.0); w.set(dp=990); w.tick(); strike(w, 40); [w.tick() for _ in range(6)]; shield(w); w.tick(); w.fn('boss/test/pattern', None, {'id': 79}); w.tick(); ck('시험 번호 79 는 고리가 도는 동안에는 아무것도 하지 않는다', now() == (1, 400, 0), now())
    for name, do in (('나갔다 돌아온다', cut_leave), ('/reload', cut_reload)):
        w.ready(2.6, wait=2, cam=0.0); w.set(dp=990); w.tick(); strike(w, 40); [w.tick() for _ in range(6)]; shield(w); w.tick(); hit(w); w.tick(); do(w); w.lock(True); w.run(3); w.pl.tags.add('player'); w.run(30); r = w.rows[-1]
        ck(f'도는 가운데 {name}: 맞은 몫이 남고 북은 그만큼 찢어진 채 걸려 있다', now() == (1, 430, 30) and (r['dst'], r['sub']) == (2, 3570) and w.idle(), (now(), r['dst'], r['sub'], w.idle()))


# ===================================================================================================== 한가운데에서 터진다
def torn():
    w = World2()
    for key in keys():
        d = D2[key]; bad = []; hs = d['hits']; ts = sorted({d['don'][1] if d['don'] else 6, *(h - 1 for h in hs[:2]), *(h for h in hs[1:3]), *(t + 3 for t in d['throw'][1:3]), *(t + 2 for t in d['rings'])}); gone = {t for b, a in d['gone'] for t in range(b, a)}
        for t in ts:
            if t in gone: continue
            r = w.play(key, at={t: lambda w: strike(w, 40)}, have=dict(dp=990), after=60, wait=2); z = r.last; hit = [e for e in r.bursts]
            if len(hit) != 1 or z['dk'] != nth(key) + 1 or z['dp']: bad.append((t, '터지지 않는다', len(hit), z['dk'], z['dp'])); continue
            t1 = hit[0]['t']; j = [(e['t'] - t1, e['src']) for e in r.of('judge') if e['t'] > t1 + 1]; s = [(e['t'] - t1, e['n']) for e in r.of('snd') if e['n'] in ('p2/don', 'p2/clack') and e['t'] > t1]; more = [n for e, n in ((e, e['n']) for e in r.of('play')) if e['t'] > t1 and n == API2.PAT2[key].clip]; b = r.burst()
            if j or s or more: bad.append((t, '터진 뒤에 이어진다', j[:3], s[:3], more))
            if t1 - next((x['t'] for x in r.rows if x['pat'] == r.tid and x['pt'] >= t), t1) > 2: bad.append((t, '늦게 터진다'))
            if not b or abs(b[1] - BURST) > 1: bad.append((t, '휘청하는 동안', b))
            if quiet(w): bad.append((t, quiet(w)))
        ck(f'{key}: {ts} 틱에 터지면 패턴이 바로 끝나고 {BURST}틱 휘청한다', not bad, bad[:4])
    w.errors()


# ===================================================================================================== 터진 뒤
def burst():
    w = World2()
    for n, key in enumerate(DRUM[:4]):
        if ONLY and key not in ONLY: continue
        with group(f'{key}: 터진 뒤'):
            r = w.play(key, perfect2(key), after=100); t0 = r.bursts[0]['t'] if r.bursts else None
            if not ck(f'{key}: 터진다', t0 is not None): continue
            hold = [x['t'] for x in r.rows if x['hold']]; at = lambda e: e['t'] - t0 - sum(t0 < h <= e['t'] for h in hold)          # noqa: E731   멈춘 틱은 빼고 센다
            b = r.burst(); ck(f'{key}: {BURST}틱 휘청한다', abs(b[1] - BURST) <= 1, b); mv = max((math.dist(a['pos'], x['pos']) for a, x in zip(r.rows, r.rows[1:]) if t0 < x['t'] <= t0 + BURST - 1 and not x['hold']), default=0); ck(f'{key}: 그동안 자리를 옮기지 않는다', mv < .03, mv)
            sk = [(at(e), int(e['n'])) for e in r.of('sink')]; ck(f'{key}: 갑주가 한 단 가라앉는다(sink/{n + 1})', [k for _, k in sk] == [n + 1] and 0 <= sk[0][0] <= BURST, sk); m = [(at(e), e['n']) for e in r.of('model') if e['t'] >= t0]; click = API2.ev('p2_burst', 'click'); after = {x.split('/')[0]: (t, x) for t, x in m}
            ck(f'{key}: 고리가 걸리는 {click}틱에 다음 북이 멀쩡하게 맨 위에 온다', abs(after.get('drum', (-9,))[0] - click) <= 1 and after['drum'][1] == 'drum/s0' and after.get('drums', (0, ''))[1] == f'drums/n{n + 1}' and abs(after['drums'][0] - click) <= 1, m)
            ck(f'{key}: 터지는 소리와 그림과 번개가 하나씩, 고리가 걸리는 소리', len(r.of('fx2', 'burst')) == len(r.of('fx2', 'crack')) == len(r.of('snd', 'p2/burst')) == 1 and len(r.of('snd', 'p2/notch')) == 1, Counter(e['n'] for e in r.of('snd') if e['t'] >= t0)); z = r.last; ck(f'{key}: 막대에서 한 칸이 준다', z['sub'] == 1000 * (4 - n), z['sub']); common(w, r, key)
            r = w.play(key, perfect2(key), after=0, limit=D2[key]['hits'][-1] + 30); q = w.sc('#dk'); skill_hit(w, 1, down=1); w.run(2); ck(f'{key}: 휘청하는 동안 스킬을 맞아도 그대로 휘청한다', q == n + 1 and w.sc('#opn') > 0 and not [e for e in w.ev[-40:] if e['k'] == 'play' and e['n'] == 'p2_reel'], (q, w.sc('#opn')))
    if not ONLY or 'drum4' in ONLY:          # 넷째 북이 터진 뒤에는 음악이 멎고 바람 소리만 남는다
        r = w.play('drum4', perfect2('drum4'), after=60); mus = [e['n'] for e in r.of('music')]; ck('넷째 북이 터지면 음악이 멎고 바람 소리가 난다', any(x in ('stop', 'halt') for x in mus) and not w.sc('#mbMusPh', 'mb') and r.of('snd', 'p2/wind'), (mus, w.sc('#mbMusPh', 'mb'), len(r.of('snd', 'p2/wind')))); r = w.play('drum3', perfect2('drum3'), after=60); ck('셋째 북까지는 음악이 이어지고 바람은 없다', not r.of('music') and w.sc('#mbMusPh', 'mb') > 0 and not w.gale, ([e['n'] for e in r.of('music')], w.sc('#mbMusPh', 'mb'), w.gale))
        w.to2(4); w.lock(True); e0, t0 = len(w.ev), w.s.t; w.run(620); at = [e['t'] - t0 for e in w.ev[e0:] if e['k'] == 'gale']; ck(f'바람 소리는 {GALE[1]}틱마다 하나씩: 겹치지도 끊기지도 않는다', len(at) >= 2 and all(GALE[1] - 4 <= b - a <= GALE[2] for a, b in zip(at, at[1:])), at)
        r = w.play('drum5', perfect2('drum5'), after=20); ck('다섯째 북이 터지면 바람도 멎는다', bool(r.bursts) and not w.gale, (len(r.bursts), w.gale))
    w.errors()


# ===================================================================================================== 별
def stars():
    w = World2(); C_ = API2.CLIPS2
    for key in keys(DRUM):
        d = D2[key]
        for tr in (1, 2, 3):
            want = d['again'] if tr == 2 or tr == 3 else d['stars']; r = w.play(key, have=dict(dtr=tr), after=1, wait=2); ck(f'{key}: 같은 북이 {tr + 1}번째 올 때의 별 {want}', tuple(r.ticks('star')) == want and r.last['dtr'] == tr + 1, (r.ticks('star'), r.last['dtr']))
    for key in keys():          # 별은 칠 것 위에 뜬다(HANG: 날이 뒤따라와 머무는 자리에)
        d = D2[key]; c = TR[API2.PAT2[key].clip]; hang = {C_[API2.PAT2[key].clip][2][f's{i}']: t for (k, i), t in API2.HANG.items() if k == key}; r = w.play(key, have=dict(dtr=2) if key in DRUM else None, shots='F', after=1, wait=2); bad = {}
        for e in [*r.of('star'), *r.of('fx', 'star_v')]:
            x = r.at(e['pt'])
            if x is None or e['pt'] in d['throw']: continue
            f = way(x['yaw']); at = hang.get(e['pt'], e['pt']); dx, dy, dz = e['pos'][0] - x['pos'][0], e['pos'][1] - 201, e['pos'][2] - x['pos'][1]; q = (dx * f[1] - dz * f[0], dy + API2.SINK * x['dk'], dx * f[0] + dz * f[1]); ps = [c[n][at] for n in ('tip', 'base', 'blade', 'edge', 'palm_l', 'palm_r', 'knife_l', 'knife_r')] + [[a + (b - a) * i / 8 for a, b in zip(c['base'][at], c['tip'][at])] for i in range(9)]; o = min(math.dist(q, p) for p in ps)
            if o > .6: bad[e['pt']] = (fmt(q), round(o, 2))
        ck(f'{key}: 별이 칠 날이나 손에 뜬다', not bad, bad)
    w.errors()


# ===================================================================================================== 순간이동
def gone_ok(r, key):
    """감춰진 틱 · 맞지 않는 틱 · 옮기는 틱 · 도착한 자리 -> [까닭]"""
    bad = []; clip = API2.PAT2[key].clip; at = {x['pt']: x for x in r.pat if not x['hold']}; row = {x['t']: x['pt'] for x in r.pat}          # 순간이동은 그 틱의 #pt 를 세기 전에 돈다
    for (b, a), spot in zip(D2[key]['gone'], API2.BLINKS2[clip].values()):
        hid = [t for t in range(b - 1, a + 2) if at.get(t, {}).get('gone')]; vis = [t for t in range(b - 1, a + 2) if t in at and not at[t]['vis']]; inv = [t for t in range(b - 1, a + 2) if t in at and at[t]['inv']]; want = list(range(b + API.BLINK['hide'], a))
        if hid != want or vis != want or inv != want: bad.append((spot, '감춰진 틱', hid, '보이지 않는 틱', vis, '맞지 않는 틱', inv, '약속', want))
        q, z = at.get(b), at.get(a)
        if not q or not z: bad.append((spot, '틱이 없다')); continue
        why = spots2(spot, q['at'], q['cam'], at.get(b - 1, q)['pos'], at.get(b + API.BLINK['move'], z)['pos']); bad += [(spot, why)] if why else []
        if abs(z['ang']) > 96: bad.append((spot, f'화면 밖에 나타난다 {z["ang"]:.0f}도'))
        if abs(wrap(yaw_to(z['pos'], z['at']) - z['yaw'])) > API2.TURN2 + 2: bad.append((spot, '나타날 때 플레이어를 보지 않는다'))
        for k in ('out', 'in'):
            n = [t for e in r.of('ghost2', k) if b <= (t := row.get(e['t'], -9)) <= a]; w_ = b if k == 'out' else b + API.BLINK['move']
            if n != [w_]: bad.append((spot, f'갑주의 허물 {k}', n, '약속', w_))
        n = [t for e in r.of('fx', 'bolt') if b <= (t := row.get(e['t'], -9)) <= a]
        if n != [b + API.BLINK['bolt']]: bad.append((spot, '번개가 꽂히는 틱', n))
    return bad


def blinks():
    w = World2(); hr = random.Random(5); places = [dict(x=MID[0] + math.cos(a) * d, z=MID[1] + math.sin(a) * d, yaw=y) for d, a, y in [(0, 0, 0), *((SAFE - 1.5, i * .9, hr.uniform(0, 360)) for i in range(7)), *((SAFE * .6, i * 1.3, hr.uniform(0, 360)) for i in range(4))]]
    for key in keys([k for k in K2 if D2[k]['gone']]):
        bad = {}
        for i, p in enumerate(places):
            for cam in ((0.0, 70.0, -130.0) if i == 0 else (hr.uniform(-90, 90),)):
                def look(w, c=p['yaw'] + 180 + cam): w.face(False); w.pl.rot = [c % 360, 0.0]          # 카메라는 라이덴이 아니라 정한 쪽만 본다
                r = w.play(key, perfect2(key), move=look, shots='F', after=2, wait=1, **p); q = gone_ok(r, key) if r.started else ['시작하지 않는다']
                if q: bad[i, round(cam)] = q
                if r.hits != list(D2[key]['hits']): bad[i, round(cam), '타격'] = r.hits
        ck(f'{key}: 자리 {len(places)}곳에서 갑주째 사라졌다가 화면 안의 약속한 자리에 나타나고, 타격은 같은 틱', not bad, (len(bad), dict(list(bad.items())[:3])))
        b, a = D2[key]['gone'][-1]; r = w.play(key, at={t: lambda w: (strike(w, 40), skill_hit(w, 1, down=1)) for t in range(b + 2, a)}, after=2, wait=2); ck(f'{key}: 감춰진 동안에는 때려도 스킬을 써도 닿지 않는다', r.last['dp'] == 0 and r.hits == list(D2[key]['hits']) and 'p2_reel' not in r.plays, (r.last['dp'], r.hits, r.plays))
    w.errors()


# ===================================================================================================== 번개 창
def spears():
    w = World2(); d = D2['spears']; n = len(d['throw']); v = hp_of(API2.PCT2[SPEAR])
    r = w.play('spears', after=2); fl = [e['pt'] for e in r.flown]; ck(f'창 다섯이 던진 지 5 ~ 6틱에 닿는다(던짐 {d["throw"]})', len(fl) == n and all(5 <= a - b <= 6 for a, b in zip(fl, d['throw'])), fl); ck(f'창 하나에 {SPEAR} % = {v}, 밀지 않는다', [e['v'] for e in r.of('lose', src='proj')] == [v] * n, [e['v'] for e in r.of('lose', src='proj')])
    q = r.at(d['throw'][0]); ck('11칸쯤 물러나 던진다', q and 9.5 <= q['d'] <= 11.6, q and round(q['d'], 2)); ck('창을 띄운 동안 서 있는다', not {t: m for t, m in r.moved().items() if d['gone'][0][1] < t < d['gone'][1][0]}, r.moved())
    r = w.play('spears', shots='F', after=2); ck('창을 다 퍼펙트로 막는다', [e['parT'] for e in r.flown] == [3] * n and not any(e['v'] for e in r.of('lose', src='proj')), [(e['pt'], e['parT']) for e in r.flown]); r = w.play('spears', {t + 4: 'S' for t in d['throw'][::3]}, after=2); hit = [e['v'] for e in r.of('lose', src='proj') if e['v']]; ck('닷지한 창은 맞지 않고, 퍼펙트 닷지가 지켜 주는 동안이 지나면 다시 맞는다', len(r.flown) == n and all(e['dodged'] for e in r.flown[::3]) and hit and set(hit) == {v}, ([(e['pt'], e['dodged']) for e in r.flown], hit))
    for name, f in {'오른쪽': lambda w: w.strafe(WALK), '왼쪽': lambda w: w.strafe(-WALK), '뒤로': lambda w: w.walk(WALK), '앞으로': lambda w: w.walk(-WALK)}.items(): r = w.play('spears', move=f, after=2, wait=2); note(f'창: {name} 걸으면 {len([e for e in r.flown if not e["dodged"]])}자루가 맞고 내려찍기는 {r.hits}'); ck(f'spears: {name} 걸어도 내려찍기는 닿는다', r.hits == list(d['hits']), r.hits)
    r = w.play('spears', perfect2('spears'), shots='F', after=2); ck('다 던지고 곧장 앞으로 파고든다', API2.NEAR - .3 <= r.at(d['gone'][1][1])['d'] <= API2.FAR + .3, r.at(d['gone'][1][1])['d']); w.errors()


# ===================================================================================================== 번개 고리
def rings():
    w = World2(); d = D2['rings']; v = hp_of(API2.PCT2[WAVE]); bad, near = {}, {}
    for x in (2.2, 3.0, 4.2, 5.5, 8.0, 11.0, 14.0, 17.0):
        spread = lambda w, x=x: (w.place(x, cam=0.0) if w.sc('#pt') >= 10 else w.face())          # noqa: E731   시작한 뒤에 그 거리에 세운다: 6.5칸보다 멀면 순간이동으로 다가온다
        r = w.play('rings', move=spread, after=30, wait=2); want = [t + meets(x - API2.RINGS2['rings']['at'][2]) for t in d['rings']]; got = [e['t'] - r.t0 for e in r.rung]; lost = [e['v'] for e in r.of('lose')]
        if len(got) != 2 or any(abs(a - b) > 1 for a, b in zip(got, want)): bad[x] = (got, want)
        if lost != [v, v]: bad[x, '세기'] = lost
        r = w.play('rings', move=spread, rings='S', after=30, wait=2); q = [e['v'] for e in r.of('lose') if e['v']]
        if q or len(r.rung) != 2: near[x] = (q, len(r.rung))
    ck('고리 둘이 거리마다 제 틱에 한 번씩 지난다(한 틱에 0.8칸, 멀수록 늦게)', not bad, bad); ck('지나는 순간 닷지하면 맞지 않는다', not near, near)
    r = w.play('rings', move=lambda w: (w.place(19.0) if w.sc('#pt') >= 10 else w.face()), after=40, wait=2); ck('고리는 17칸까지만 간다', not r.rung, [(e['pt']) for e in r.rung]); r = w.play('rings', {t: 'F' for t in range(18, 40, 2)}, after=20, wait=2); ck('고리는 막을 수 없다', [e['v'] for e in r.of('lose')] == [v, v] and all(e['np'] for e in r.rung), ([e['v'] for e in r.of('lose')], [e['np'] for e in r.rung]))
    r = w.play('rings', {21: 'S'}, after=20, wait=2); note(f'고리: 4.2칸에서 21틱에 닷지하면 {[(e["pt"], e["dodged"], e["pdg"]) for e in r.rung]}'); r = w.play('rings', at={24: lambda w: w.fn('boss/test/stop')}, after=3, wait=2); note(f'고리의 카드와 몸이 남은 것: {w.left(fx=False)}')
    r = w.play('rings', after=30); ck('고리마다 소리와 그림이 하나', [e['pt'] for e in r.of('fx2', 'ring')] == list(d['rings']) and len(r.of('snd', 'p2/ring')) == 2, ([e['pt'] for e in r.of('fx2', 'ring')], [e['pt'] for e in r.of('snd', 'p2/ring')])); w.errors()


# ===================================================================================================== 두 손의 덮치기
def clap():
    w = World2(); d = D2['clap']; h = d['hits'][0]; full_ = lose2('clap')[0]; wide, thick = API2.HITS2['clap'][0].dims
    r = w.play('clap', {h - 1: 'F'}, after=2, wait=2); ck('덮치기는 막을 수 없다', [e['v'] for e in r.of('lose')][:1] == [full_], [e['v'] for e in r.of('lose')]); r = w.play('clap', {h - 1: 'S', d['hits'][1] - 1: 'F'}, after=20, wait=2); ck('덮치기를 닷지하고 내려찍기를 막으면 빈틈', not any(e['v'] for e in r.of('lose')) and open_ok(r, 'clap')[0], ([e['v'] for e in r.of('lose')], r.opening()))
    def at_(ahead, side):
        """덮치기가 치는 틱에 라이덴의 앞 ahead 칸, 옆 side 칸에 서 있으면 맞는가"""
        def step(w): b = w.body; f = way(b.rot[0]); w.put(b.pos[0] + f[0] * ahead - f[1] * side, b.pos[2] + f[1] * ahead + f[0] * side)
        r = w.play('clap', at={h - 1: step, h: step}, after=0, wait=2, limit=h + 2); return any(e['pt'] == h and e['v'] for e in r.of('lose'))
    C_ = API2.CLAP_AT; inside = [(C_, 0), (C_ + thick / 2 - .2, 0), (C_ - thick / 2 + .2, 0), (C_, wide / 2 - .3), (C_, -wide / 2 + .3)]; outside = [(C_ + thick / 2 + .45, 0), (C_ - thick / 2 - .45, 0), (C_, wide / 2 + .45), (C_, -wide / 2 - .45)]          # 틀은 몸의 두께로 0.3칸을 더 본다
    got = [at_(*x) for x in inside], [at_(*x) for x in outside]; ck(f'덮치기는 앞 {C_}칸의 너비 {wide} · 두께 {thick}칸에만 닿는다', all(got[0]) and not any(got[1]), got)
    r = w.play('clap', move=lambda w: w.walk(WALK) if w.sc('#pt') >= h - 10 else w.face(), after=2, wait=2); note(f'덮치기: 잠근 뒤(10틱 앞)부터 뒤로 걸으면 {"맞는다" if r.hits[:1] == [h] else "벗어난다"}'); w.errors()
    for lv in (1, 2, 3):          # 퍼펙트의 창과 걸음으로 벗어나는 때 사이에 맞는 틱이 없어야 한다
        v = World2(lv=lv, pace=True, light=True); r = v.play('clap', own=True, wait=2, after=0, limit=60); t = next(e['t'] for e in r.of('judge') if e['pt'] == h) - r.rows[0]['t']; bad = []
        for key, lead in [(k, n) for k in 'fb' for n in range(8)]:
            def act(pt, n=[0]): n[0] += 1; k = n[0] - 1 - t + lead; return dict(q=k == 0, keys=key if -1 <= k <= 3 else '')
            r = v.play('clap', own=True, wait=2, after=0, limit=t + 2, act=act); bad += [(key, lead) for e in r.of('judge') if e['pt'] == h and not e['dodged']]
        ck(f'난이도 {lv}: 덮치기가 치기 0 ~ 7틱 앞에 앞이나 뒤로 닷지하면 언제나 맞지 않는다', not bad, bad)


# ===================================================================================================== 걷는 플레이어 · 거리
def walk():
    w = World2(); ways = {'뒤로': lambda w: w.walk(WALK), '오른쪽': lambda w: w.strafe(WALK), '왼쪽': lambda w: w.strafe(-WALK), '앞으로': lambda w: w.walk(-WALK)}
    for key in keys():
        d = D2[key]; miss_, near, jerk, said = {}, {}, {}, []; lk = {t for h, x in zip(d['hits'], API2.HITS2[key]) for t in range(h - x.lock + 1, h + 1)}
        for name, f in ways.items():
            r = w.play(key, move=f, after=2, wait=2, **(dict(z=MID[1] - 19) if name == '뒤로' else {})); got = [e['pt'] for e in r.judged]; want = [h for h, k in zip(d['hits'], d['kind']) if k == 'F']          # 뒤로 걸을 길이 경기장 안에 다 들어가게 북쪽 끝에서 시작한다
            if [h for h in got if h in want] != want: miss_[name] = got
            low = min(x['d'] for x in r.pat if not x['gone']); near.update({name: round(low, 2)} if low < API2.BODY_RULE - .03 else {}); st = r.steps(); q = [t for t, (a, _) in st.items() if a > API2.GLIDE_F + .3 or a < -API2.GLIDE_B - .3]; near.update({name + ' 빠르기': q[:4]} if q else {}); q = [t for t, (a, _) in st.items() if t - 1 in st and abs(a - st[t - 1][0]) > API2.GLIDE_A + .06]; jerk.update({name: [(t, st[t - 1][0], st[t][0]) for t in q[:4]]} if q else {}); q = [t for t, (a, _) in st.items() if t in lk and t - 1 in st and abs(a) > abs(st[t - 1][0]) + .06]; jerk.update({name + ' 잠근 뒤': [(t, st[t - 1][0], st[t][0]) for t in q[:4]]} if q else {}); said.append(f'{name} {fmt([(r.at(h) or r.last)["d"] for h in d["hits"]])}')
        ck(f'{key}: 걸어서는 막을 타에서 벗어나지 못한다', not miss_, miss_); ck(f'{key}: 다가가도 {API2.BODY_RULE}칸보다 가까워지지 않는다', not near, near); ck(f'{key}: 따라가면서도 빠르기는 한 틱에 {API2.GLIDE_A} 까지 바뀌고 자리를 잠근 뒤에는 더 빨라지지 않는다', not jerk, jerk); note(f'{key}: 타격할 때의 거리 ' + ' · '.join(said))
    r = w.play('drum3', move=lambda w: w.walk(-WALK), after=2, wait=2); lo = [x for x in r.pat if x['pt'] <= D2['drum3']['don'][-1]]; ck('북을 듣는 동안 붙어서 때릴 수 있다(3칸 안에 머문다)', min(x['d'] for x in lo) < 3.0 and lo[-1]['d'] < 3.0, fmt([x['d'] for x in lo[::8]])); w.errors()


def turn():
    w = World2()
    def aside(deg):
        """아바타를 그 거리 그대로 라이덴의 둘레를 deg 도 돌린 자리에"""
        def f(w): b, p = w.body, w.av; d = math.dist(p.pos[::2], b.pos[::2]); u = way(yaw_to((b.pos[0], b.pos[2]), (p.pos[0], p.pos[2])) + deg); w.put(b.pos[0] + u[0] * d, b.pos[2] + u[1] * d)
        return f
    for key in keys([k for k in K2 if D2[k]['hits'] and k not in ('blinks', 'spears')]):
        h, lk = D2[key]['hits'][0], API2.HITS2[key][0].lock; r = w.play(key, at={3: aside(170)}, after=1, wait=2); tn = r.turned(); n = min(h - lk, 3 + 14); q = [tn.get(t, 0) for t in range(4, n + 1)]
        ck(f'{key}: 뒤로 돌아간 플레이어를 한 틱에 {API2.TURN2}도씩 따라 돈다', max(tn.values(), default=0) <= API2.TURN2 + .5 and sum(q[:8]) > 6 * API2.TURN2, fmt(q)); r = w.play(key, at={h - lk + 1: aside(50)}, after=1, wait=2); tn = {t: a for t, a in r.turned().items() if h - lk < t <= h}; ck(f'{key}: 겨눔을 잠근 {lk}틱 앞부터는 옆으로 비켜도 돌지 않는다', not tn, tn)
    w.errors()


def dist():
    w = World2()
    for key in keys():
        d, p = D2[key], API2.PAT2[key]; bad, how = [], []
        for x in (1.5, 3.0, 6.0, 7.0, 9.0, 14.0):
            r = w.play(key, dist=x, after=2, wait=2); far = x > p.rng[1]
            if not r.started: bad.append((x, '시작하지 않는다')); continue
            pre = [q for q in r.rows if q['pat'] != r.tid and q['bk'] >= 1 and q['t'] < r.pat[0]['t']]
            if bool(pre) != far: bad.append((x, '순간이동으로 시작한다' if pre else '순간이동 없이 시작한다'))
            elif far and r.pat[0]['t'] - pre[0]['t'] != API.BLINK_LEAD: bad.append((x, '순간이동 뒤 시작하는 틱', r.pat[0]['t'] - pre[0]['t']))
            q = next((q for q in r.pat if q['vis']), None)          # 다시 보이는 틱
            if far and (q is None or abs(q['d'] - API2.SPOTS2[p.pre][0]) > .3): bad.append((x, '나타난 거리', q and round(q['d'], 2)))
            if r.hits != list(d['hits']): bad.append((x, r.hits))
            how.append(f'{x}칸 {"순간이동" if pre else "그대로"} {r.reach}')
        ck(f'{key}: 1.5 ~ 14칸에서 같은 틱에 닿고, {p.rng[1]}칸보다 멀면 순간이동으로 시작한다', not bad, bad[:4]); note(f'{key}: ' + ' · '.join(how))
    w.errors()


def whole():
    w = World2(); seen, tick = [], w.tick; aside = lambda w: w.strafe(WALK)
    def look(**k):
        r = tick(**k); b, ps = w.body, [e for e in w.s.ents if 'rlk_rd_part' in e.tags and 'rlk_rd_shadow' not in e.tags]
        if b and ps: a = ps[0]; seen.append(((r['pat'], r['pt'], r['hold']), len(ps), round(max(math.dist(e.pos[::2], a.pos[::2]) + abs(wrap(e.rot[0] - a.rot[0])) for e in ps), 3), round(math.dist(a.pos[::2], b.pos[::2]), 2)))
        return r
    w.tick = look; dodge_ = lambda key: {t - 2: 'S' for t in D2[key]['hits'][::2]}          # noqa: E731   느린 화면의 첫 틱에는 리그를 걸음의 1/4 자리로 옮긴다(rig2/lead)
    for name, key, plan, kw in (('뒤로 걸으며 닷지한다', 'drum3', dodge_, dict(move=lambda w: w.walk(WALK), z=MID[1] - 19)), ('옆으로 걸으며 닷지한다', 'drum4', dodge_, dict(move=aside)), ('순간이동', 'blinks', perfect2, {}), ('북이 터진다', 'drum2', perfect2, dict(after=60))):
        seen.clear(); w.play(key, plan(key), **{'after': 2, 'wait': 2, **kw}); apart = [(x[0], x[2]) for x in seen if x[1] != RIG or x[2] > .001]; far = [(x[0], x[3]) for x in seen if x[3] > API2.GLIDE_F + .02]
        ck(f'{key}: {name}: 부품 {RIG}개가 틱마다 한 자리 · 한 방향에 있고 몸에서 한 걸음 안이다', len(seen) > 90 and not apart and not far, (len(seen), apart[:3], far[:3]))
    w.errors()


# ===================================================================================================== 차례
def seq_of(rows):
    """[(패턴의 이름, 그때 찢어진 북의 수)]"""
    out, last = [], (0, 99)
    for r in rows:
        if r['pat'] and (r['pat'] != last[0] or r['pt'] < last[1]): out.append((KEY2.get(r['pat'], r['pat']), r['dk']))
        last = (r['pat'], r['pt'])
    return out


def guard(w, skip=()):
    """표대로 막는 손: 이번 틱의 키. skip = 막지 않는 패턴들"""
    key = KEY2.get(w.sc('#pat')); pt = w.sc('#pt') + 1; k = dict(zip((h - 1 for h in D2[key]['hits']), D2[key]['kind'])).get(pt) if key and key not in skip else None
    if key in skip: return {}
    return dict(f=k == 'F' or w.coming('proj'), q=k == 'S' or k is None and w.coming('ring'))


def free_fight(w, skip=(), limit=2600, until=5):
    r0 = len(w.rows)
    for _ in range(limit):
        if w.body is None or w.sc('#ph') != PH['p2'] or w.sc('#dk') >= until: break
        w.face(); w.tick(**guard(w, skip)); w.P('curHealth', max(150, w.P('curHealth')))
    return w.rows[r0:]


def order():
    w = World2(light=True); w.to2(0); w.lock(False); rows = free_fight(w); sq = seq_of(rows); ck(f'다 막으면 {" ".join(ORDER)}', [k for k, _ in sq] == list(ORDER), sq); T = len(rows) / 20; note(f'다 막는 데 {T:.1f}초(표의 빠르기로)'); ck('북의 마디는 늘 지금 칠 북의 것', all(nth(k) == n for k, n in sq if k in DRUM), sq)
    idle, worst = 0, 0
    for x in rows[next((i for i, x in enumerate(rows) if x['pat']), 0):]: idle = 0 if x['pat'] or x['opn'] or x['bk'] else idle + 1; worst = max(worst, idle)
    ck('패턴 사이의 쉬는 동안은 24틱까지', worst <= 24, worst); w.errors('다 막은 싸움')
    seen, bad, first = Counter(), [], []
    for seed in (1, 2, 3):          # 하나도 못 막는다: 다른 패턴 하나 뒤에 같은 북이 다시 온다
        w = World2(seed=seed, light=True); w.to2(0); w.lock(False); rows = free_fight(w, skip=K2, limit=2400); sq = [k for k, _ in seq_of(rows)]; first.append(sq[:4]); f = sq[::2]; seen.update(f[1:])
        if set(sq[1::2]) != {'drum1'} or set(f) - set(FILL): bad.append((seed, sq[:9]))
        if [a for a, b in zip(f, f[1:]) if a == b]: bad.append((seed, '같은 것이 잇달아', f[:9]))
    ck('못 찢으면 다른 패턴 하나 뒤에 같은 북이 다시 온다, 같은 것이 잇달아 나오지 않는다', not bad, bad); ck('다시 오는 북의 앞에는 다섯이 다 나온다', set(seen) == set(FILL), seen); note(f'처음 넷 {first}, 고른 수 {dict(seen)}'); w.errors('하나도 못 막은 싸움')
    w = World2(light=True); w.to2(0); w.lock(False); w.set(dp=990); [w.tick() for _ in range(3)]; strike(w, 40); rows = free_fight(w, until=2); sq = seq_of(rows); ck('첫 북이 일찍 터져도 그 북의 마디는 오지 않고 다음 북으로 이어진다', 'drum1' not in [k for k, _ in sq] and 'drum2' in [k for k, _ in sq] and not [1 for (a, _), (b, _) in zip(sq, sq[1:]) if a in DRUM and b in DRUM], sq); w.errors('일찍 터진 북')


# ===================================================================================================== 스킬에 맞음
def reel():
    w = World2()
    for key in keys():
        d = D2[key]; gone = {t for b, a in d['gone'] for t in range(b, a)}; ts = [t for t in (4, 12, (d['hits'] or d['rings'])[0] - 3, (d['hits'] or d['rings'])[-1] - 2) if t not in gone]; bad = []
        for t in ts:
            for name, sid, down in (('베타', 1, 0), ('버스트', 6, 0), ('넉다운 스킬', 2, 1)):
                r = w.play(key, at={t: lambda w: skill_hit(w, sid, down=down)}, after=60, wait=2, limit=length(key) + 70); reels = r.of('play', 'p2_reel'); want = TEAR['burst'] if sid > 4 else TEAR['beta']; z = r.last
                if z['dp'] != want or z['down'] or z['dk'] != nth(key): bad.append((t, name, '셈', z['dp'], z['down']))
                if key in DRUM:
                    if reels or r.hits != list(d['hits']): bad.append((t, name, '마디가 끊겼다', len(reels), r.hits))
                else:
                    late = [e for e in r.of('judge') if reels and e['t'] > reels[0]['t'] + 1]
                    if len(reels) != 1 or late or r.pat[-1]['pt'] > t + 2: bad.append((t, name, '끊기지 않는다', len(reels), len(late), r.pat[-1]['pt']))
                    elif max(math.dist(a['pos'], b['pos']) for a, b in zip(r.rows, r.rows[1:]) if reels[0]['t'] + 8 < b['t'] <= reels[0]['t'] + 23) > .03: bad.append((t, name, '휘청하는 동안 움직인다'))
                    if quiet(w): bad.append((t, name, quiet(w)))
        ck(f'{key}: 스킬에 맞으면 {"북을 치고 이어 치는 동안에는 끊기지 않는다, 깎이기만 한다" if key in DRUM else "휘청하고 패턴이 끊긴다"} ({ts} 틱)', not bad, bad[:4])
    w.ready(wait=2); e0 = len(w.ev); w.test(69); w.run(3); ck('시험 69: 스킬에 맞은 것처럼 휘청한다', any(e['k'] == 'play' and e['n'] == 'p2_reel' for e in w.ev[e0:]), [e['n'] for e in w.ev[e0:] if e['k'] == 'play'])
    w.ready(wait=2); w.lock(False); e0 = len(w.ev); skill_hit(w, 2, down=1); n = 0
    for n in range(1, 90):
        w.face(); w.tick()
        if w.sc('#pat') and n > 3: break
    ck(f'넉다운 스킬에 넘어지지 않고 {REEL}틱 휘청한 뒤 {API2.REST_OPEN2}틱을 쉬고 다시 싸운다', abs(n - REEL - API2.REST_OPEN2) <= 2 and not any(r['down'] for r in w.rows[-n:]), n); w.errors()


# ===================================================================================================== 한 틱의 명령
def cost():
    w = World2(); w.ready(); w.count_lines(); w.run(60); idle = w.cmds[-60:], w.mine[-60:]; note(f'쉬는 틱: 온 게임 {sum(idle[0]) / 60:.0f}, 가장 많이 {max(idle[0])}; 모듈의 줄 {sum(idle[1]) / 60:.0f}, 가장 많이 {max(idle[1])}')
    for key in keys():
        r = w.play(key, perfect2(key), shots='F', rings='S', after=50 if key in DRUM else 2); pd = {e['t'] + i for e in r.of('judge') if e['pdg'] for i in (0, 1)}          # 퍼펙트 닷지의 순간은 전투의 틀이 하는 일이 많다: 따로 센다
        q = [(x['pt'] if x['pat'] == r.tid else -1, n, m, x['t'] in pd) for x, n, m in zip(r.rows, r.cmds, r.mine) if x['pat'] == r.tid and x['pt'] > 1 or x['opn'] > 0 and x['pat'] != r.tid]; mean, ml = (sum(x[i] for x in q) / len(q) for i in (1, 2)); top, mt, dodge = max((x for x in q if not x[3]), key=lambda x: x[1]), max(q, key=lambda x: x[2]), max((x for x in q if x[3]), key=lambda x: x[1], default=(0, 0))
        ck(f'{key}: 다 막아 내는 동안 한 틱의 명령(온 게임)이 평균 1,000까지, 한 번에 1,900까지', mean <= 1000 and max(top[1], dodge[1]) <= 1900, (round(mean), top[:2], dodge[:2])); ck(f'{key}: 모듈 자신의 줄이 한 틱에 평균 70, 한 번에 240까지', ml <= 70 and mt[2] <= 240, (round(ml), (mt[0], mt[2])))
        note(f'{key}: 온 게임 평균 {mean:.0f}, 가장 많이 {top[1]}({top[0]}틱){f", 퍼펙트 닷지 {dodge[1]}({dodge[0]}틱)" if dodge[1] else ""}; 모듈의 줄 평균 {ml:.0f}, 가장 많이 {mt[2]}({mt[0]}틱)')
    w.errors()


# ===================================================================================================== 들어가는 길 · 나가는 길
def kneel(w):
    """갑주가 떠나는 틱에 맨몸이 서는 자리: 가까이 있으면 화면에서 플레이어의 왼쪽 옆, 멀거나 설 곳이 없으면 그 자리. 언제나 그를 본다"""
    d0, angs = API2.SPOTS2['kneel']; s = w.snap(); edge = (MID[0], MID[1] + 24.5)
    def near(cam): return lambda: w.place(3.2, x=MID[0], z=MID[1], cam=cam)
    def rim(): w.stand(edge[0], edge[1] - 3.2); w.put(*edge); w.face(); w.pl.rot = [0.0, 0.0]          # 경기장의 끝에서 바깥을 본다
    for name, do, moved in (('바로 앞', near(0.0), True), ('화면의 오른쪽 끝', near(-60.0), True), ('등 뒤', near(170.0), True), ('경기장의 끝에서 바깥을 볼 때', rim, False), ('12칸 밖', lambda: w.place(12.0, x=MID[0], z=MID[1]), False)):
        t = w.s.t; w.back(s, keep=True); w.shift(t + 200 - w.s.t); do(); old = w.body.pos[::2]; e0 = len(w.ev)
        for _ in range(20):
            w.tick()
            if any(e['k'] == 'ghost2' and e['n'] == 'out' for e in w.ev[e0:]): break
        r = w.rows[-1]; look = abs(wrap(yaw_to(r['pos'], r['at']) - r['yaw'])) < 2; away = math.dist(old, r['pos'])
        ck(f'갑주가 떠난 자리: {name}: ' + (f'화면의 {angs[0]}도 {d0}칸에 서서' if moved else '그 자리에서') + ' 플레이어를 본다', look and abs(r['y'] - 201) < .01 and (abs(r['d'] - d0) < .1 and abs(r['ang'] - angs[0]) < 2 if moved else away < .1), (round(r['d'], 2), round(r['ang']), round(away, 2), look, r['y']))
    t = w.s.t; w.back(s, keep=True); w.shift(t + 200 - w.s.t)


def ends():
    PLANE, AV = (280.5, 440.5), (280.5, 449.5)
    for name, skip in (('다 본다', None), ('건너뛴다', 40)):
        w = World2(); World.ready(w); e0 = len(w.ev); spec = []; t = w.scene(skip=skip, look=lambda w: spec.append((w.sc('#stT', 'st'), w.sc('#ph')))); ev = w.ev[e0:]; r = w.rows[-1]; st = [e['n'] for e in ev if e['k'] == 'story']
        with group(f'60 % 에서 2페이즈로: {name}'):
            ck(f'{name}: 장면 c 를 한 번 부르고, 끝나면 done_c 가 한 번 불린다', st.count('story/go') == 1 and st.count('flow/op/done_c') == 1 and 'flow/door/won' not in st, st); ck(f'{name}: 장면은 670틱(건너뛰면 그 끝의 80틱)', 660 <= t <= 700 if skip is None else 110 <= t <= 170, t)
            ck(f'{name}: 라이덴은 {PLANE}, 플레이어는 {AV} 에 서고 거리는 9칸', math.dist(r['pos'], PLANE) < .2 and math.dist(r['at'], AV) < .6, (fmt(r['pos']), fmt(r['at']))); ck(f'{name}: 체력 {FLOOR}, 균형 0, 북 0, 보이고 맞을 수 있다', (r['mhp'], r['bal'], r['dk'], r['dp'], r['vis']) == (FLOOR, 0, 0, 0, True), {k: r[k] for k in ('mhp', 'bal', 'dk', 'dp', 'vis', 'inv')}); ck(f'{name}: 균형의 줄이 화면에서 없어졌다', not w.B('balMax') and not w.s.storage.get('rlk:bal', {}).get('brow'), (w.B('balMax'), w.s.storage.get('rlk:bal', {}).get('brow')))
            ck(f'{name}: 2페이즈의 음악이 튼 채다', w.sc('#mbMusPh', 'mb') > 0 and any(e['k'] == 'music' and e['n'] == 'set' for e in ev), [e['n'] for e in ev if e['k'] == 'music']); ck(f'{name}: 카메라가 풀렸다', not r['spec'] and w.sc('#mbCam', 'mb') != 1, r['spec']); n = sum('rlk_rd_part' in e.tags and e.alive for e in w.s.ents); ck(f'{name}: 부품은 둘째 리그 한 벌', len(API2.PARTS2) <= n <= len(API2.PARTS2) + 5, n)
            w.lock(False)
            for i in range(60):
                w.face(); w.tick()
                if w.sc('#pat'): break
            ck(f'{name}: 곧 처음의 차례 cuts 로 이어진다', KEY2.get(w.sc('#pat')) == ORDER[0], (i, w.sc('#pat'))); w.run(60); ck(f'{name}: 그 패턴이 제대로 친다', [e['pt'] for e in w.ev if e['k'] == 'judge' and e['pat'] == D2['cuts']['tid']][:1] == [D2['cuts']['hits'][0]], w.rows[-1]['pt'])
        w.errors(f'{name}: 모의기가 모르는 명령 · 없는 함수')
    for name, bs in (('시험의 싸움', 0), ('스토리의 싸움', 1)):
        w = World2(); [w.s.cache.__setitem__(f'rlk:flow/door/{x}', []) for x in ('fade', 'won')]; r = w.play('drum5', perfect2('drum5'), after=0, limit=D2['drum5']['hits'][-1] + 4); w.sc('#flBs', 'fl', bs); e0 = len(w.ev); t = 0; ph = []
        if bs: w.sc('#mbTest', 'mb', 0)
        for t in range(260):
            if w.body is None or any(e['n'] == 'flow/door/won' for e in w.ev[e0:]): break
            w.tick(); ph.append(w.sc('#ph'))
            if not bs and w.sc('#at') == 50: kneel(w)
        st = [e['n'] for e in w.ev[e0:] if e['k'] == 'story']; ck(f'{name}: 다섯째 북이 터지면 #ph 5 를 지나 {t}틱에 끝난다', PH['out'] in ph and t < 259 and t >= BURST - 4, (t, sorted(set(ph)))); ck(f'{name}: 끝나는 길', ('flow/door/won' in st and st.count('flow/door/won') == 1 and w.body is not None) if bs else (w.body is None and 'flow/door/won' not in st), st); j = [e['pt'] for e in w.ev[e0:] if e['k'] == 'judge']; ck(f'{name}: 터진 뒤에는 치지 않는다', not j, j)
        if bs: w.fn('mboss/cleanup'); w.sc('#flBs', 'fl', 0)
        w.run(3); ck(f'{name}: 남는 것이 없다', w.body is None and not w.left() and not w.scheds() and not [e for e in w.s.ents if e.alive and any(x.startswith('rlk_rd_') for x in e.tags)] and w.state()['on'] == 1 and not w.gale, (w.left(), w.scheds(), w.state()['on'], w.gale)); w.errors(f'{name}: 모의기가 모르는 명령 · 없는 함수')


for part in PARTS: globals()[part]()
done()
