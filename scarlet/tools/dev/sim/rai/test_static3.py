"""test_static3.py: 라이덴 3페이즈의 표와 만든 파일을 읽기만 하는 검사(몇 초).

    python3 -B test_static3.py <팩> [<리소스팩>] [design table track rig res code text old=<목록> …]

design  손으로 적은 표(lib3.D3) = 설계(design.md 4.5)의 표와 글            table  약속표(api3) = 손으로 적은 표: 틱 · 손 · 세기 · 빈틈 · 자리 · 시계 · 홍련 · 번개 · 넘어오는 장면
track   셋째 리그의 자리 표: 타격의 틱에 칼이나 손바닥이 플레이어를 지난다, 별의 틱에 칠 것이 화면 안에 있고 아바타에 가리지 않는다
rig     약속한 부름이 모두 함수로 있다, 클립이 손마다 약속한 모습을 다 입힌다, 목록의 부품과 UUID            res    쓰는 아이템과 그 모델과 그림이 리소스팩에 있다, 약속한 모습이 다 있다
code    부르는 함수 · 점수가 모두 있다, 아무도 부르지 않는 함수가 없다, 훅과 끊는 길, 앞의 두 페이즈의 폴더가 3페이즈의 것을 부르지 않는다            text   화면에 글이 없다, 소리는 바닐라의 것
old=<목록>  1 · 2페이즈의 리그 · 효과 · 허물 · 동작이 그 목록(sums.py 의 꼴: md5 두 칸 길) 때와 한 글자도 다르지 않다
명령의 문법은 보지 않는다(gram.sh 가 진짜 게임의 문법으로 본다)."""
import hashlib
from lib3 import *  # noqa: F401,F403
from mboss_raiden import lib as L

OLD = [a[4:] for a in ARGS if a.startswith('old=')]; ARGS[:] = [a for a in ARGS if not a.startswith('old=')]
NAMES = ('design', 'table', 'track', 'rig', 'res', 'code', 'text'); PARTS, _ = parts(NAMES)
def read(p): return p.read_text(encoding='utf-8')
def rel(p): return str(p.relative_to(FN).with_suffix(''))
def code_of(p): return [l.strip() for l in read(p).split('\n') if l.strip() and not l.lstrip().startswith('#')]
ALL = {rel(p): code_of(p) for p in FN.rglob('*.mcfunction')}; MINE = {f: ls for f, ls in ALL.items() if f.startswith('boss/raiden/')}
R3 = 'boss/raiden/rig3/'; PIC3 = (R3, 'boss/raiden/ghost3/', 'boss/raiden/fx/p3/', 'boss/raiden/fx/out/', 'boss/raiden/fx/snd/p3/', 'boss/raiden/fx/snd/out/')          # 3페이즈의 그림과 소리
FIRST = ('boss/raiden/rig/', 'boss/raiden/rig2/', 'boss/raiden/ghost/', 'boss/raiden/ghost2/', 'boss/raiden/fx/p/', 'boss/raiden/fx/p2/', 'boss/raiden/fx/snd/note/', 'boss/raiden/fx/snd/p2/')          # 앞의 두 페이즈의 그림과 소리: test_static, test_static2 가 본다
NEW = {f: ls for f, ls in MINE.items() if not f.startswith(FIRST)}
CALL = re.compile(r'(?:^|\s|run )(?:schedule )?function (?:schedule )?(rlk:[^\s{]+)'); CALLS = {f: [c[4:] for l in ls for c in CALL.findall(l)] for f, ls in ALL.items()}
def show(b): b = list(b); return f'{len(b)}: {b[:6]}'
def grep(rx, files, skip=()): return [f'{f}: {l[:110]}' for f, ls in files.items() if not f.startswith(tuple(skip)) for l in ls if re.search(rx, l)]
def ints(t): return tuple(int(x) for x in re.findall(r'\d+', t))


def closure(h):
    got, q = set(), [h]
    while q:
        f = q.pop()
        if f in got or f not in ALL: continue
        got.add(f); q += [c for x in CALLS.get(f, ()) for c in ([g for g in ALL if g.startswith(x.split('$(')[0])] if '$(' in x else [x])]
    return got


# ===================================================================================================== 설계 = 손으로 적은 표
def design():
    text_ = read(DP / 'tools/dev/plan/raiden/design.md'); sec = text_[text_.index('### 4.5'):text_.index('### 4.6')]; rows = [[c.strip() for c in l.strip().strip('|').split('|')] for l in sec.split('\n') if l.startswith('| ')]; seen = set()
    for r in rows:
        m = re.search(r'`(\w+)` \((\d+)', r[0])
        if not m: continue
        k = m[1]; d = D3[{'hide': 'hide_a', 'gate': 'gate_a'}.get(k, k)]; seen.add(k); bold = tuple(x for b in re.findall(r'\*\*([^*]+)\*\*', r[1]) for x in ints(b)); side = ints(' '.join(re.findall(r'S \*\*([^*]+)\*\*', r[1])))
        want = d['hits'] if k != 'hide' else (14, 24, *(D3[f'hide_{x}']['hits'][2] for x in 'abc')); ck(f'{k} ({m[2]}): 타격의 틱 {bold}, 닷지로만 {side}', int(m[2]) == d['tid'] and bold == want and side == tuple(t for t, q in zip(d['hits'], d['kind']) if q == 'S'), (d['tid'], want, d['kind']))
        op = re.search(r'(\d+)틱', r[3]); ck(f'{k}: 빈틈 {op and op[1]}', op and int(op[1]) == d['op'], d['op']); pct = tuple(x for p in re.findall(r'((?:\d+ · )*\d+) %', r[3]) for x in ints(p)); mine = {'pass': (4, 7), 'empty': (6, 7), 'throw': (5, 8, 7), 'rift': (5, 8), 'hide': (4, 4, 10), 'catch': (10,), 'gate': (5, 7), 'round': (5, 7)}[k]; ck(f'{k}: 세기 {pct} %', pct == mine and set(pct) == set(d['pct']), d['pct'])
    ck('표의 패턴 여덟이 다 있다', seen == {'pass', 'gate', 'empty', 'throw', 'rift', 'hide', 'catch', 'round'}, seen); q = {r[0]: r[1] for r in rows if '`' in r[0]}; g = lambda a: next((v for k, v in q.items() if f'`{a}`' in k), '')          # noqa: E731
    ck('던지고 따라가기: 던짐 13 · 45', ints(' '.join(re.findall(r'던짐 \d+', g('throw')))) == THROW['out'], g('throw')); ck('소용돌이의 손: 열림 8 · 18 · 28, 타격의 12틱 앞', ints(g('rift').split(',')[0]) == OPENS and tuple(h - 12 for h in D3['rift']['hits'][:3]) == OPENS, g('rift')); ck('칼 잡는 손: 손바닥 11 ~ 26, 잡히면 16틱 뒤', ints(g('catch').split(',')[0]) == PALM and '잡히면 16틱' in g('catch') and D3['caught']['hits'] == (16,), g('catch'))
    names = {'다섯 손': 'pass', '소용돌이로 던진 칼': 'gate', '등을 맞대고': 'round', '다섯 줄의 별': 'star', '칼과 빈손': 'empty', '던지고 따라가기': 'throw', '소용돌이의 손': 'rift', '엇박': 'hide'}; m = re.search(r'처음의 차례: ([^.]+)\.', sec); ck('처음의 차례', m and tuple(names.get(x.strip()) for x in m[1].split('→')) == FIRST3, m and m[1]); m = re.search(r'풀린 뒤의 처음 둘: ([^.]+)\.', sec); ck('봉인이 풀린 뒤의 처음 둘', m and tuple(names.get(x.strip()) for x in m[1].split('→')) == AFTER3, m and m[1])
    say = {'번개는 타격 8틱 앞에 튄다': '(타격 8틱 앞)', '2.8칸보다 멀면 순간이동': '2.8칸보다 멀거나', '소용돌이의 반지름 0.8': '반지름 0.8칸', '쉬는 틈 6 ~ 10': '쉬는 틈은 6 ~ 10틱', '균형치 20': '균형치는 20칸', '빈틈에서 1.5배': '빈틈에서는 1.5배다', '엇박의 처음은 52': '처음은 언제나 52', '일곱 번 18 · 29 · 39 · 48 · 57 · 66 · 75': '일곱 번**이 된다: ' + ' · '.join(map(str, D3['pass7']['hits'])),
           '셋째 뒤 9틱에 한 번 더': '셋째 뒤 9틱에 한 번 더', '별: 가로지르는 다섯': '**' + ' · '.join(map(str, D3['star']['hits'][:5])) + '**', '별이 S 80에 터진다': 'S **80**에 한꺼번에 터진다', '별의 자리: 앞 7.5칸, 42도까지': '앞 7.5칸, 왼쪽 42도 ~ 오른쪽 42도', '별의 세기 5 · 8 %, 빈틈 34': '가로지르기 5 %, 별 8 %. 별을 퍼펙트 닷지하면 34틱',
           '그 한 번: 30에 닿는다': '**30**에 닿는다', '그 한 번: 균형 세 칸, 60틱': '균형 세 칸과 함께 60틱', '그 한 번: 20 %': '맞으면 20 %와 넉다운', '홍련이 받치는 검기는 스킬로 끊지 못한다': '스킬로 끊을 수 없다', '홍련의 집': '오른쪽 2.2칸, 뒤 1칸', '홍련의 칼은 1 %': '최대 체력의 1 %', '카메라의 거리': '3.5칸에서 4.5칸으로', '시계의 카메라': '6칸',
           '소용돌이 열둘': '소용돌이 열두 개', '여섯은 홍련이, 여섯은 플레이어가': '뒤의 여섯은 홍련이, 앞의 여섯은 플레이어가', '여섯 가운데 다섯': '여섯 가운데 다섯', '바퀴마다 11 · 10 · 9틱': '11 · 10 · 9틱', '빈틈의 피해 세 배': '세 배', '바퀴마다의 바닥': '6.6 · 3.3 · 1 %', '머무는 0.5칸': '0.5칸 안'}
    miss = {k: v for k, v in say.items() if v not in sec}; ck(f'설계의 글 {len(say)}마디가 손으로 적은 값과 같다', not miss, miss)
    lap = {int(r[0]): ints(r[2]) for r in rows if r[0].isdigit()}; ck('시계의 세 바퀴와 그 타격의 틱', lap == {n: D3[f'lap{n}']['hits'] for n in (1, 2, 3)}, lap)


# ===================================================================================================== 약속표 = 손으로 적은 표
def table():
    A = API3; inv = {v: k for k, v in A.PCT3.items()}; ck('패턴 스물하나의 번호', {p.key: p.tid for p in A.PATTERNS3} == {k: d['tid'] for k, d in D3.items()}, {p.key: p.tid for p in A.PATTERNS3})
    for k, d in D3.items():
        p, hs = A.PAT3[k], A.HITS3[k]; ln, _, evs = A.CLIPS3[p.clip]
        with group(f'약속표 {k}'):
            g = tuple(sorted(t for n, t in evs.items() if re.fullmatch(r'g\d', n))); ck(f'{k}: 홍련이 막는 틱 {d["hers"]}', g == d['hers'], g)
            ck(f'{k}: 타격 {d["hits"]} {d["by"]}', A.hit_ticks(k) == d['hits'] and tuple(h.by for h in hs) == d['by'], (A.hit_ticks(k), [h.by for h in hs])); ck(f'{k}: 세기 {d["pct"]} %', tuple(inv[h.dmg] for h in hs) == d['pct'], [inv[h.dmg] for h in hs]); ck(f'{k}: 클립의 길이 {d["ln"]}', ln == d['ln'], ln)
            ck(f'{k}: 막을 수 있는가 {d["kind"]}, 넘어뜨리는가', ''.join(h.mode for h in hs) == d['kind'] and tuple(t for t, h in zip(d['hits'], hs) if h.strong) == d['strong'], [(h.mode, h.strong) for h in hs]); ck(f'{k}: 밀어내는 것은 마지막 타뿐(시계에서는 없다)', all((h.kb > 0) == (i == len(hs) - 1 and k not in LAP3) for i, h in enumerate(hs)), [h.kb for h in hs])
            s = tuple(evs[f's{i}'] for i in range(1, 9) if f's{i}' in evs); ck(f'{k}: 별의 틱 {d["stars"]}', s == d['stars'], s); v = tuple(evs[f'v{i}'] for i in range(1, 9) if f'v{i}' in evs); ck(f'{k}: 보라 별의 틱 {d["signs"]}', v == d['signs'], v)
            g = tuple((evs[f'b{i}'], evs[f'a{i}']) for i in range(1, 6) if f'b{i}' in evs); ck(f'{k}: 순간이동 {d["gone"]}', g == d['gone'] and len(A.BLINKS3.get(p.clip, {})) == len(g), g); ck(f'{k}: 빈틈 {d["op"]}, 조건 {d["win"]}', (A.OPEN_LEN3.get(k, 0), p.win) == (d['op'], d['win']), (A.OPEN_LEN3.get(k), p.win))
            ck(f'{k}: 시작하는 거리 {d["at"]} 가 범위 안이다', p.rng[0] <= d['at'] <= p.rng[1], p.rng); vh = [(who, a, b) for part, who, a, b, lv in A.VOLT3.get(p.clip, ()) if part == 'v_h' and lv == 'high']; bad = []
            for i, (t, h) in enumerate(zip(d['hits'], hs)):          # 읽는 법은 이것 하나다: 벨 손에 8틱 앞부터. 앞 타와 겹치면 앞 타부터, 던지거나 소용돌이에 넣는 손은 그 앞에
                if h.kind in ('wave', 'burst', 'clap'): continue
                t0 = {'throw': {0: 13, 2: 45}, 'rift': {0: 12, 1: 22, 2: 32}, 'gate_a': {0: 13, 1: 13, 2: 13}, 'gate_b': {0: 13, 1: 13, 2: 13}}.get(k, {}).get(i, t); lo = max(t0 - 8, d['hits'][i - 1] if i and t0 == t else 0, 2); q = [(a, b) for who, a, b in vh if who == h.by and a <= t0 - 2 and b >= t0 - 3]; away = {x for b, a in d['gone'] for x in range(b, a)}
                if not any(a <= lo + sum(x in away for x in range(lo, t0)) for a, _ in q): bad.append((t, h.by, lo, q))
            ck(f'{k}: 벨 손의 번개가 타격 8틱 앞(그 안이면 앞 타)부터 있다', not bad, bad)
    e = lambda c: A.CLIPS3[c][2]          # noqa: E731
    ck('던짐 · 떨어지기 · 열림 · 손바닥', (e('p3_throw')['th1'], e('p3_throw')['th2']) == THROW['out'] and e('p3_throw')['fall'] == 28 and tuple(e('p3_rift')[f'o{i}'] for i in (1, 2, 3)) == OPENS and (e('p3_catch')['palm'], e('p3_catch')['palme']) == PALM == A.CATCH3['palm'], (e('p3_throw'), e('p3_rift')))
    ck('던진 칼: 5틱 만에 닿는다', A.FLY3['throw']['ticks'] == 5 and tuple(h - t for h, t in zip(THROW['hit'], THROW['out'])) == (5, 5), A.FLY3); r = A.RIFT3; ck('소용돌이: 반지름 .8, 12틱 앞에 열리고 5틱 앞에 잠근다, 팔은 타격의 틱에', (r['r'], r['open'], r['lock'], A.ARM3['hit'], r['pull']) == (.8, 12, 5, 12, 'h3'), r); far = {h: a for h, xs in r['at'].items() for a in xs if abs(a[0]) > 80 or a[1] > 3.1}; ck('플레이어 둘레의 소용돌이는 화면 안(80도까지), 3.1칸 안', not far, far)
    ck('소용돌이의 손: 오른쪽 · 왼쪽 · 앞 위, 두 손바닥은 양옆', r['at']['h1'][0][0] > 40 and r['at']['h2'][0][0] < -40 and r['at']['h3'][0][0] == 0 and r['at']['h3'][0][2] > 2.5 and sorted(a[0] > 0 for a in r['at']['h4']) == [False, True], r['at'])
    gt = A.GATE3; ck('소용돌이로 던진 칼: 던짐 · 열림 · 자리 · 높이 · 맞은편 · 나는 틱 · 잠금', e('p3_gate')['th'] == GATE['out'] and tuple(e('p3_gate')[f'o{i}'] for i in (1, 2, 3)) == GATE['open'] and {k: tuple(tuple(map(float, gt['at'][k][f'h{i}'])) for i in (1, 2, 3)) for k in GATE['places']} == {k: tuple(tuple(map(float, q)) for q in v) for k, v in GATE['places'].items()} and (gt['y'], gt['exit'], gt['fly'], gt['lock']) == (GATE['y'], GATE['exit'], GATE['fly'], GATE['lock']), gt); ck('등을 맞대고: 창 일곱의 자리, 12틱 앞에 열리고 5틱 앞에 잠근다', A.ROUND3 == dict(at=ROUND, open=12, lock=5), A.ROUND3)
    ck('찌르는 창: 8틱 뒤에 닿고 창끝은 3.4칸, 홍련의 칼에서는 1.9칸', (A.THRUST3['hit'], A.THRUST3['reach'], A.THRUST3['short']) == (8, 3.4, 1.9), A.THRUST3); ck('봉인이 풀린 뒤의 한 번: 균형 세 칸, 3.6칸 안에 올 때까지 60틱까지 기다린다', A.SEAL3 == dict(pips=SEALED['pips']) and {k: (v['near'], v['most'], v['loop']) for k, v in A.WAIT_OPEN.items()} == {'seal': (SEALED['near'], SEALED['most'], (14, 34))}, (A.SEAL3, A.WAIT_OPEN))
    c = A.CLOCK3; ck('시계: 열둘 · 자리 · 반지름 · 높이 · 머무는 거리 · 다섯 · 세 배 · 바닥 · 라이덴의 자리', (c['n'], c['first'], c['step'], c['back'], c['r'], c['y'], c['stay'], c['need'], c['more'], tuple(x / 10 for x in c['floor']), c['stand']) == tuple(CLOCK[k] for k in ('n', 'first', 'step', 'back', 'r', 'y', 'stay', 'need', 'more', 'floor', 'stand')), c); ck('시계: 빛이 한 자리를 가는 틱 11 · 10 · 9, 빛에서 창까지 8', (A.LAPS, A.LEAD) == (CLOCK['pace'], CLOCK['lead']) and all(D3[f'lap{n}']['hers'] + D3[f'lap{n}']['hits'] == tuple(8 + d * j for j in range(12)) and D3[f'lap{n}']['ln'] == 12 * d for n, d in enumerate(CLOCK['pace'], 1)), (A.LAPS, A.LEAD))
    al = A.ALLY3; mine = {k: tuple(D3[k]['hits'][i - 1] for i in sorted(v)) for k, v in al['guard'].items()}; ck('홍련: 집 · 함께 막는 타 · 대신 막는 타 · 사라지는 패턴 · 1 %', al['home'] == (2.2, 1.0) and mine == HERS and {k: tuple(D3[k]['hits'][i - 1] for i in v) for k, v in al['take'].items()} == TAKES and tuple(al['away']) == PARTED and al['cut']['hp'] == 10, (mine, al)); ck('카메라 3.5 · 4.5 · 6칸, 한 틱에 .1', {k: round(v * 100) for k, v in A.CAM3.items()} == CAMS, A.CAM3); long = {k: v for k, v in A.AL3.items() if re.fullmatch(r'al_b\d', k)}; ck('홍련의 막는 클립 셋이 있다', set(long) == {'al_b1', 'al_b2', 'al_b3'}, sorted(A.AL3))
    ck('별: 다섯 자리 7.5칸, 42도까지, 꽂는 틱 78', A.STAR3['d'] == 7.5 and sorted(A.STAR3['at']) == [-42, -21, 0, 21, 42] and e('p3_star')['plant'] == STAR3['plant'] and A.STAR3['fall'] == 2, A.STAR3); ck('엇박: 29틱에 숨고 번개는 타격 8틱 앞에', all(e(f'p3_{k}')['hide'] == 29 and e(f'p3_{k}')['show'] == D3[k]['hits'][2] - 8 for k in D3 if k.startswith('hide')))
    ck('바닥 35 % · 10 %, 균형 20칸, 시작 40틱에 130 %, 빈틈에 150 %, 쉼 6 ~ 10', (A.MARK, A.PIPS3, A.READY, A.OPEN_MORE, A.REST3) == ({'seal': 350, 'clock': 100}, PIPS3, {'len': 40, 'more': 130}, 150, (6, 10)), (A.MARK, A.PIPS3, A.READY, A.OPEN_MORE, A.REST3)); ck('차례와 무게', A.FIRST3 == FIRST3 and A.AFTER3 == AFTER3 and set(A.RANGED3) == set(FAR3) and {k for k, (a, b) in A.WEIGHTS3.items() if a} == {*FIRST3, 'throw'} and all(A.WEIGHTS3[k][0] == 0 for k in AFTER3) and all(b > 0 for _, b in A.WEIGHTS3.values()), (A.FIRST3, A.AFTER3, A.WEIGHTS3))
    ck('욕심: 60 %, 20초', A.GREED3 == dict(chance=60, cool=400), A.GREED3); ck('페이즈의 번호 6 · 7 · 8 · 9, 시험 번호 80 81 83 84 85 86', A.PH3 == {'p3': 6, 'clock': 7, 'seal': 8, 'over': 9} and set(A.TESTS3) == {80, 81, 83, 84, 85, 86}, (A.PH3, sorted(A.TESTS3)))
    o, ln, evs = A.OUT3; ck('넘어오는 장면: p2_out 126틱, 부러짐 16 · 날 26 · 밧줄 36 44 · 발 52 · 감쌈 58 ~ 78 · 리그 90 · 금 108 · 미끄러짐 114 · 드러남 126, 가라앉음 24', (o, ln, evs, A.OUT_SINK) == ('p2_out', 126, dict(pop=0, snap=16, blade=26, rope1=36, rope2=44, feet=52, reach=58, shut=78, strip=90, cut=108, slip=114, bare=126), 24), (o, ln, evs, A.OUT_SINK))
    ck('점수의 이름이 앞의 두 페이즈와 겹치지 않는다', not set(A.FP3) & (set(API.FP) | set(API2.FP2))); used = {p for d in D3.values() for p in d['pct']}; note(f'보통에서 진짜로 잃는 HP (약속한 % → 셈 / 몫): {({p: (hp_of(A.PCT3[p]), round(HPMAX * p / 100, 1)) for p in sorted(used)})}'); raised(ck, {p: A.PCT3[p] for p in used})


# ===================================================================================================== 자리 표
def track():
    f = DP / API3.TRACK3
    if not ck('자리 표가 있다', f.exists(), str(f)): return
    C_ = json.loads(read(f))['clips']; pts = ('tip', 'base', 'butt', 'grip', 'palm_a1', 'palm_a2', 'palm_a3', 'palm_l', 'palm_r', 'head', 'chest'); bad = [k for k in API3.CLIPS3 if k not in C_ or any(len(C_[k].get(x, ())) != API3.CLIPS3[k][0] + 1 for x in pts)]; ck(f'클립 {len(API3.CLIPS3)}개마다 자리 {len(pts)}가지가 길이 + 1 개', not bad, bad)
    def far(p, q, foot=2.4): return min(math.hypot(max(0, abs(x) - .3), max(0, .1 - y, y - 1.8), max(0, abs(z - foot) - .3)) for i in range(41) for x, y, z in [[a + (b - a) * i / 40 for a, b in zip(p, q)]])          # 줄 p-q 가 앞 foot 칸에 선 몸(높이 .1 ~ 1.8, 반지름 .3)에서 가장 가까운 거리
    def mid(c, e, t): i = int(t); return [a + (b - a) * (t - i) for a, b in zip(c[e][i], c[e][min(i + 1, len(c[e]) - 1)])]
    for k, d in D3.items():
        clip = API3.PAT3[k].clip
        if clip in bad: continue
        c = C_[clip]; miss, hid = {}, {}
        for h, x in zip(d['hits'], API3.HITS3[k]):
            if x.kind in ('fly', 'wave', 'burst', 'clap', 'spear') or k == 'rift': continue
            a, b = (f'palm_{x.by}',) * 2 if x.kind == 'palm' else ('base', 'tip'); o = min(far(mid(c, a, h + s / 4), mid(c, b, h + s / 4)) for s in range(-4, 5))
            if o > (.6 if x.kind == 'palm' else .3): miss[h] = (x.by, x.kind, round(o, 2))
        ck(f'{k}: 타격의 틱(± 1)에 칼이나 손바닥이 앞 2.4칸의 플레이어를 지난다', not miss, miss)
        for t in {*d['stars'], *d['signs']}:
            x, h = next(((x, h) for x, h in zip(API3.HITS3[k], d['hits']) if h - t in (API.CUE, API.CUE_V)), (None, 0))
            if x is None or x.kind in ('fly', 'wave', 'burst', 'clap', 'spear') or k == 'rift': continue
            foot = 2.4 if (k, x.event) in (('throw', 'h2'), ('throw', 'h4'), ('gate_a', 'h4'), ('gate_b', 'h4')) or clip not in API3.FAR3 else API3.FAR3[clip]; p = c[f'palm_{x.by}'][t] if x.kind == 'palm' else [u * .65 + v * .35 for u, v in zip(c['tip'][t], c['base'][t])]; q = min((seen_at((280 + p[0], 201 + p[1], 440 + p[2]), (280 + foot * math.sin(math.radians(s)), 440 + foot * math.cos(math.radians(s))), 180 - s + a) for s in (0,) for a in (-25, 25)), key=len)          # 25도 비켜선 채로 어느 한쪽에서는 보인다
            if q: hid[t] = (x.by, x.kind, fmt(p), q)
        ck(f'{k}: 별의 틱에 칠 것이 화면 안에 있고 아바타에 가리지 않는다(25도 비켜서서)', not hid, hid)


# ===================================================================================================== 셋째 리그
def rig():
    A = API3; want = [*A.RIG3_CALLS, *A.RIG3_MACRO, *('play/' + c for c in A.CLIPS3), *(f'volt/v_b/{v}' for v in ('off', 'low', 'high')), *(f'volt/v_h/{v}' for v in ('off', 'high')), *(f'arm/{h}' for h in ARMS3)]
    miss = [x for x in want if R3 + x not in ALL]; ck(f'약속한 부름 {len(want)}개가 모두 함수로 있다', not miss, show(miss))
    miss = [x for x in [*(f'fx/p3/{n}' for n in A.FX3), *(f'fx/snd/p3/{n}' for n in A.SOUNDS3), *(f'fx/out/{n}' for n in A.FX_OUT), *(f'fx/snd/out/{n}' for n in A.SOUNDS_OUT), *(f'ghost3/{n}' for n in A.GHOST3), 'rig2/shed', 'rig2/play/p2_out'] if f'boss/raiden/{x}' not in ALL]; ck('약속한 효과 · 소리 · 허물과 2페이즈 리그의 shed · p2_out 이 모두 함수로 있다', not miss, show(miss))
    worn = {x for f, ls in ALL.items() if f.startswith(R3 + 'c/') for l in ls for x in re.findall(r'"rlk:raiden/p3/(pa\d_ha_\w+)"', l)}; put_ = {f'{p}_{s}' for p, ss in A.MODELS3.items() for s in ss}; ck(f'클립이 검은 손에 약속한 모습 {len(put_)}가지를 다 입힌다', worn == put_, sorted(worn ^ put_))
    for f, n in (('spawn', len(A.PARTS3) + 5), ('strip', len(A.BACK_PARTS) + 5)): got = sum(len(re.findall(r'summon (?:minecraft:)?item_display', l)) for g in closure(R3 + f) for l in ALL[g]); ck(f'{f}: 디스플레이를 {n}개쯤 세운다(번개 둘과 쉬는 손의 창 셋과 함께, 그림자는 빼고)', n <= got <= 2 * n + 4, got)
    man = DP / 'tools/raiden3_rig_manifest.json'
    if ck('셋째 리그의 목록이 있다', man.exists(), str(man)):
        m = json.loads(read(man)); nn = {**{p: i for i, p in enumerate(A.BODY_PARTS)}, **A.BACK_NN, **A.VOLT_NN3}; got = {p['name']: p['uuid'] for p in m['parts']}; bad = {p: got.get(p) for p in A.PARTS3 if p in got and p in A.BACK_NN and got[p] != f'524c4b4d-5242-4100-8000-0000000000{nn[p]:02x}'}; ck(f'목록: 부품 {len(A.PARTS3)}개와 약속한 UUID', set(A.PARTS3) <= set(got) and not bad, (sorted(set(A.PARTS3) - set(got)), bad))
        ck('목록: 쉬는 손의 창 셋', [got.get(f's_a{i}', '')[-2:] for i in (1, 2, 3)] == ['50', '51', '52'], {k: v for k, v in got.items() if k.startswith('s_')}); old_ = {p['name']: p['uuid'] for p in json.loads(read(DP / 'tools/raiden2_rig_manifest.json'))['parts']}; bad = {p: (got.get(p), old_.get(p)) for p in A.BODY_PARTS if got.get(p) != old_.get(p)}; ck('목록: 몸의 부품 14는 앞의 리그와 같은 UUID', not bad, bad); clips = m.get('clips', {}); bad = [k for k, v in A.CLIPS3.items() if k not in clips or (clips[k].get('len') if isinstance(clips[k], dict) else v[0]) != v[0]]; ck(f'목록: 클립 {len(A.CLIPS3)}개와 길이', not bad, bad)
    b = grep(r'(playsound|particle|tellraw|title) ', {f: ls for f, ls in ALL.items() if f.startswith(R3)}); ck('리그는 소리도 낱알도 내지 않는다', not b, show(b))


def res():
    if not RP: return note('리소스팩을 주지 않아 보지 않는다')
    A = RP / 'assets'; files = {f: ls for f, ls in MINE.items() if f.startswith(PIC3) or f.startswith(('boss/raiden/rig2/', 'boss/raiden/fx/e/'))}; use = {x for ls in files.values() for l in ls for x in re.findall(r'(?:item_model|id)"?[:=]"?(rlk:[\w/]+)"|"(rlk:raiden/[\w/]+)"', l) for x in x if x}; ck('3페이즈가 쓰는 아이템 모델이 있다', len([x for x in use if '/p3/' in x]) >= len(API3.PARTS3), len([x for x in use if '/p3/' in x]))
    def models(o): return [o['model']] if isinstance(o.get('model'), str) else [m for v in o.values() for w_ in (v if isinstance(v, list) else [v]) if isinstance(w_, dict) for m in models(w_)]
    miss, tex, n = [], [], 0
    for x in sorted(use):
        p = A / 'rlk/items' / (x[4:] + '.json')
        if not p.exists(): miss.append(x); continue
        for m in models(json.loads(read(p))):
            ns, _, q = m.rpartition(':'); q = A / (ns or 'minecraft') / 'models' / (q + '.json')
            if ns != 'rlk': continue
            if not q.exists(): miss.append(m); continue
            n += 1
            for t in (json.loads(read(q)).get('textures') or {}).values():
                if t.startswith('rlk:') and not (A / 'rlk/textures' / (t[4:] + '.png')).exists(): tex.append(t)
    ck(f'쓰는 아이템 {len(use)}개와 그 모델 {n}개가 리소스팩에 있다', not miss, show(miss)); ck('모델의 그림이 리소스팩에 있다', not tex, show(sorted(set(tex))))
    want = {'raiden/p3/' + p for p in API3.PARTS3 if p not in API3.MODELS3} | {f'raiden/p3/{p}_{s}' for p, ss in API3.MODELS3.items() for s in ss} | {f'raiden/p2/{p}' + f'_{s}' * (s != 'whole') for p, ss in API3.OUT_MODELS.items() for s in ss} | {f'raiden/p2/{p}' for p in API3.OUT_NN}; miss = sorted(x for x in want if not (A / 'rlk/items' / (x + '.json')).exists()); ck(f'부품의 모습 {len(want)}가지의 아이템이 리소스팩에 있다', not miss, show(miss))
    for d in ('p3', 'p2'): have = {str(p.relative_to(A / 'rlk/items').with_suffix('')) for p in (A / 'rlk/items/raiden' / d).rglob('*.json')}; idle = sorted(x for x in have if 'rlk:' + x not in use); note(f'리소스팩의 raiden/{d} 아이템 {len(have)}, 아무도 쓰지 않는 것 {len(idle)}: {idle[:14]}')


# ===================================================================================================== 부르는 것이 모두 있다
HOOKS = ['spawn', 'intro_tick', 'tick', 'on_hit', 'incoming', 'pause', 'resume', 'death_start', 'death_tick', 'cleanup', 'reload', 'bars', 'test', 'uninstall', 'test/help', 'bal_ok', 'bal_on', 'bal_tick', 'bal_off']
UNUSED = {'fx/p3/charge', 'fx/p3/pillar', 'fx/snd/p3/grip', 'fx/snd/p3/pillar', 'fx/snd/p3/wave'}          # 약속표와 효과의 빌더에 아직 있다: 거기서 지우면 여기서도 지운다
def code():
    A = API3; bad = sorted({(f, c) for f, cs in CALLS.items() for c in cs if ('raiden' in f or 'raiden' in c) and (not any(g.startswith(c.split('$(')[0]) for g in ALL) if '$(' in c else c not in ALL)}); ck('라이덴이 부르는 함수와 라이덴을 부르는 함수가 모두 있다', not bad, show(bad))
    three = re.compile(r'rlk:boss/raiden/(rig3|ghost3|fx/p3|fx/snd/p3)\b'); pats = '|'.join([*KEYS, *K2]); b = grep(three, {f: ls for f, ls in ALL.items() if f.startswith(FIRST) or re.match(rf'boss/raiden/p/({pats})/', f)}); ck('앞의 두 페이즈의 리그 · 효과 · 허물 · 패턴은 3페이즈의 것을 부르지 않는다', not b, show(b))
    b = [f'{f}: {c}' for f, cs in CALLS.items() if not f.startswith(('boss/raiden/', 'story/', 'player/def/beat/')) for c in cs if three.search('rlk:' + c)]; ck('3페이즈의 리그 · 효과를 부르는 것은 모듈 · 이야기 · 느린 화면뿐이다', not b, show(b))
    reach, todo = set(), ['boss/raiden/' + h for h in HOOKS] + [c for f, cs in CALLS.items() if not f.startswith('boss/raiden/') for c in cs if c.startswith('boss/raiden/')]
    while todo:
        f = todo.pop()
        if f in reach or f not in ALL: continue
        reach.add(f); todo += [g for c in CALLS.get(f, ()) if c.startswith('boss/raiden/') or '$(' in c for g in ([g for g in MINE if g.startswith(c.split('$(')[0])] if '$(' in c else [c])]
    dead = sorted(f[12:] for f in NEW if f not in reach and not f.startswith((*PIC3, 'boss/raiden/fx/'))); ck('아무도 부르지 않는 함수가 없다(리그 · 허물 · 효과는 뺀다)', not dead, show(dead)); walks = {'p3_walk', 'p3_walk_b', 'p3_side_l', 'p3_side_r'}
    idle = [x for x in [*(f'fx/p3/{n}' for n in A.FX3), *(f'fx/snd/p3/{n}' for n in A.SOUNDS3), *(f'fx/out/{n}' for n in A.FX_OUT), *(f'fx/snd/out/{n}' for n in A.SOUNDS_OUT), *(f'ghost3/{n}' for n in A.GHOST3), *(f'rig3/play/{c}' for c in A.CLIPS3 if c not in walks), 'rig2/play/p2_out', 'rig2/shed', 'rig3/strip', 'rig3/spawn', 'rig3/kill', 'rig3/hide', 'rig3/unhide', 'rig3/outline', 'rig3/follow_now', *(f'rig3/arm/{h}' for h in ARMS3)] if f'boss/raiden/{x}' not in reach]; ck('약속한 효과 · 소리 · 허물 · 클립 · 팔 · 창이 모두 쓰인다', not set(idle) - UNUSED, show(set(idle) - UNUSED)); note(f'전 판의 검기의 것, 이제 아무도 부르지 않는다: {sorted(set(idle) & UNUSED)}'); note(f'쓰이지 않는 걸음: {sorted(c for c in walks if f"boss/raiden/rig3/play/{c}" not in reach)}')
    r_, w_ = set(), set()
    for ls in MINE.values():
        for l in ls: w_ |= set(re.findall(r'players (?:set|add|remove|operation) (#\w+) rdm', l)) | set(re.findall(r'store (?:result|success) score (#\w+) rdm', l)); r_ |= set(re.findall(r'(?:if|unless) score (#\w+) rdm', l)) | set(re.findall(r'(?:%=|\+=|-=|\*=|/=|=|<|>|<=|>=) (#\w+) rdm', l))
    ck('읽는 가짜 이름은 모두 어딘가에서 적는다', not r_ - w_, sorted(r_ - w_)); note(f'약속한 점수 가운데 쓰이지 않는 것: {sorted(set(A.FP3) - r_ - w_)}; 약속표에 없는 이름: {sorted(x for x in w_ if x not in {**API.FP, **API2.FP2, **A.FP3})[:40]}')
    b = grep(r'players (add|remove) \S+ \S+ -\d', NEW); ck('players add / remove 에 음수가 없다', not b, show(b)); b = [f'{f}: {l[:100]}' for f, ls in NEW.items() for l in ls if ('$(' in l) != l.startswith('$')]; ck('매크로 줄에만 $( 가 있다', not b, show(b))
    b = [f for f, ls in NEW.items() if any(l.startswith('$') for l in ls) and any(re.search(rf'function rlk:{f}(\s*$)', l) for g in ALL.values() for l in g)]; ck('매크로 함수는 값을 주어 부른다', not b, show(b))
    b = grep(r'(positioned|tp @\S+|summon \S+) -?\d+ ', NEW) + grep(r'(positioned|tp @\S+|summon \S+) [-\d.~^]+ [-\d.~^]+ -?\d+( |$)', NEW); ck('절대 자리에 소수점이 있다', not b, show(b)); b = grep(r'@e(?!\[)|@e\[(?![^]]*(tag=|type=))', NEW); ck('@e 는 태그나 종류로만 찾는다', not b, show(b))
    un = '\n'.join(l for f in closure('boss/raiden/uninstall') for l in ALL[f]); st = {x for ls in MINE.values() for l in ls for x in re.findall(r'(?:data modify|store \w+) storage (\S+)', l) if x.startswith('rlk:rd')}; ck('uninstall 이 저장소를 모두 지운다', all(f'data remove storage {x}' in un for x in st), sorted(x for x in st if f'data remove storage {x}' not in un))
    sch = {x[4:] for f, ls in MINE.items() for l in ls for x in re.findall(r'schedule function (rlk:boss/raiden/\S+)', l)}; gone = {x[4:] for x in re.findall(r'schedule clear (rlk:boss/raiden/\S+)', un)}; ck('uninstall 이 예약을 모두 거둔다(효과의 시계는 제 카드가 없으면 스스로 멎는다)', not [x for x in sch - gone if not x.startswith('boss/raiden/fx/')], sorted(sch - gone))
    need = {'셋째 리그를 치운다': lambda c: R3 + 'kill' in c or R3 + 'uninstall' in c, '허물을 치운다': lambda c: 'boss/raiden/ghost3/clear' in c, '소용돌이의 팔을 치운다': lambda c: R3 + 'arm/clear' in c, '홍련을 치운다': lambda c: 'boss/raiden/ally/off' in c or 'boss/raiden/ally/clear' in c, '시계를 거둔다': lambda c: 'boss/raiden/clock/wipe' in c, '카메라를 돌려놓는다': lambda c: any('rlk:view ride.d' in l for f in c for l in ALL[f]), '멎은 박자를 푼다': lambda c: any(re.search(r'players set #wt rdm 0$|players reset \* rdm$|objectives remove rdm$', l) for f in c for l in ALL[f])}
    for h in ('cleanup', 'uninstall'): c = closure('boss/raiden/' + h); miss = [n for n, f in need.items() if not f(c)]; ck(f'{h}: 셋째 리그 · 허물 · 팔 · 홍련 · 시계 · 카메라 · 멎은 박자를 거둔다', not miss, miss)
    c = closure('boss/raiden/core/pat/cut') | closure('boss/raiden/core/pat/off'); ck('패턴을 끊는 길(core/pat/cut)이 소용돌이의 팔도 거둔다', R3 + 'arm/clear' in c, len(c)); runs = '\n'.join(l for f in closure('boss/raiden/test/run') for l in ALL[f]); miss = [n for n in [*A.TESTS3, *KEY3] if not re.search(rf'#tst rdm matches (?:{n}\b|(\d*)\.\.(\d*))', runs)]; ck('시험 번호가 모두 걸려 있다', not miss, miss)
    q = '\n'.join(MINE.get('boss/raiden/tick', ())); ck('모듈의 tick 이 페이즈 6 · 7 을 돈다', re.search(r'#ph rdm matches (6(\.\.\d*)?|\d\.\.[78]|3\.\.\d+|3\.\.)', q), q[:600])


# ===================================================================================================== 화면의 글 · 소리
def text():
    b = grep(r'(?:^|run |\$)(tellraw|title|say|me|tell|msg|bossbar) ', NEW, ('boss/raiden/test/',)); ck('test/ 밖에 tellraw · title · bossbar 가 없다', not b, show(b))
    b = [f'{f}: {t[:60]}' for f, ls in NEW.items() if not f.startswith('boss/raiden/test/') for l in ls for t in re.findall(r'text:"((?:[^"\\]|\\.)*)"', l) if re.search(r'[A-Za-z0-9가-힣ぁ-んァ-ヶ一-龥]', re.sub(r'\\u[0-9a-fA-F]{4}|\$\([\w]+\)', '', t))]; ck('화면에 뜨는 글자가 없다(그림 글리프만)', not b, show(b))
    b = [f'{f}: {n}' for f, ls in NEW.items() if not f.startswith('boss/raiden/test/') for l in ls for n in [p.name for p in API3.PATTERNS3] if n in l]; ck('패턴의 이름이 명령에 없다', not b, show(b))
    b = [f'{f}: {x}' for f, ls in NEW.items() for l in ls for x in re.findall(r'playsound (\S+)', l) if ':' in x and not x.startswith('minecraft:') and '$(' not in x]; ck('소리는 바닐라의 것뿐이다', not b, show(b))
    b = grep(r'particle (?:minecraft:)?(end_rod|firework|soul_fire_flame|flash|explosion\w*|dragon_breath|totem_of_undying|enchant\w*|cherry_leaves|sonic_boom)\b', NEW, ('boss/raiden/ally/petals',)); ck('빛나는 낱알 · 폭발 · 마법진의 낱알이 없다(홍련의 꽃잎은 그녀의 것이다)', not b, show(b))
    for d, names in (('p3', API3.SOUNDS3), ('out', API3.SOUNDS_OUT)): b = {n: k for n in names for k in [len(grep(r'playsound', {f: ALL[f] for f in closure(f'boss/raiden/fx/snd/{d}/{n}')}))] if not 1 <= k <= (25 if n == 'grip' else 8)}; ck(f'소리 {d}: 이름마다 1 ~ 8겹(grip 은 다섯 높이)', not b, b)
    b = [f'{f}: {len(ls)}줄' for f, ls in NEW.items() if f.startswith(('boss/raiden/fx/p3/', 'boss/raiden/fx/out/')) and len(ls) > 40]; ck('효과 하나는 40줄까지', not b, show(b))


def old(path):
    """앞의 두 페이즈의 그림 · 소리 · 동작 · 약속표가 목록의 때와 같은가. 둘째 리그에는 p2_out 과 떨어지는 부품이 들어오므로 그 클립들의 파일만 견주고, 모듈의 함수는 달라진 이름만 적는다"""
    was = {p: m for m, _, p in (l.rstrip('\n').partition('  ') for l in open(path, encoding='utf-8'))}; root = DP.parent; fn_ = 'scarlet/data/rlk/function/boss/raiden/'; same = tuple(fn_ + x for x in ('rig/', 'ghost/', 'ghost2/', 'fx/p/', 'fx/p2/', 'fx/snd/', 'rig2/play/', 'rig2/c/', 'rig2/model/', 'rig2/volt/', 'rig2/sink/')) + ('scarlet/tools/raiden/clips/', 'scarlet/tools/raiden/clips2/', 'scarlet/tools/mboss_raiden/api.py', 'scarlet/tools/mboss_raiden/api2.py')
    now = lambda p: hashlib.md5((root / p).read_bytes()).hexdigest() if (root / p).exists() else 'gone'; ours = [p for p in was if p.startswith(same) and 'p2_out' not in p]; b = [p for p in ours if now(p) != was[p]]; ck(f'앞의 두 페이즈의 리그 · 효과 · 허물 · 동작 · 약속표 {len(ours)}개가 그대로다', ours and not b, show([p.split('/', 2)[-1] for p in b]))          # noqa: E731
    mod = sorted(p for p, m in was.items() if p.startswith(fn_) and not p.startswith(same) and now(p) != m); note(f'달라진 모듈의 함수 {len(mod)}: {" ".join(p[len(fn_):-11] for p in mod)}')


for part in PARTS: globals()[part]()
for a in OLD: old(a)
done()
