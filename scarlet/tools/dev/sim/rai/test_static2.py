"""test_static2.py: 라이덴 2페이즈의 표와 만든 파일을 읽기만 하는 검사(몇 초).

    python3 -B test_static2.py <팩> [<리소스팩>] [design table track rig res code text old=<목록> …]

design  손으로 적은 표(lib2.D2) = 설계(design.md 4.4)의 표            table  약속표(api2) = 손으로 적은 표
track   둘째 리그의 자리 표: 타격의 틱에 날 · 손이 플레이어를 지난다, 별의 틱에 칠 것이 화면 안에 있고 아바타에 가리지 않는다, 북채가 북소리의 틱에 북에 닿는다
rig     약속한 부름이 모두 함수로 있다, 북과 손의 모습마다 제 모델을 단다            res    쓰는 아이템과 그 모델과 그림이 리소스팩에 있다
code    부르는 함수 · 점수가 모두 있다, 아무도 부르지 않는 함수가 없다, 훅과 끊는 길, 1페이즈의 폴더가 2페이즈의 것을 부르지 않는다            text   화면에 글이 없다, 소리는 바닐라의 것
old=<목록>  1페이즈의 리그 · 효과 · 허물 · 동작이 그 목록(ph/s/sums.py 의 꼴: md5 두 칸 길) 때와 한 글자도 다르지 않다
명령의 문법은 보지 않는다(gram.sh 가 진짜 게임의 문법으로 본다)."""
import hashlib
from lib2 import *  # noqa: F401,F403
from mboss_raiden import lib as L

OLD = [a[4:] for a in ARGS if a.startswith('old=')]; ARGS[:] = [a for a in ARGS if not a.startswith('old=')]
NAMES = ('design', 'table', 'track', 'rig', 'res', 'code', 'text'); PARTS, _ = parts(NAMES)
def read(p): return p.read_text(encoding='utf-8')
def rel(p): return str(p.relative_to(FN).with_suffix(''))
def code_of(p): return [l.strip() for l in read(p).split('\n') if l.strip() and not l.lstrip().startswith('#')]
ALL = {rel(p): code_of(p) for p in FN.rglob('*.mcfunction')}; MINE = {f: ls for f, ls in ALL.items() if f.startswith('boss/raiden/')}
FIRST = ('boss/raiden/rig/', 'boss/raiden/ghost/', 'boss/raiden/fx/p/', 'boss/raiden/fx/snd/note/')          # 1페이즈의 그림과 소리: 여기서는 보지 않는다(test_static)
NEW = {f: ls for f, ls in MINE.items() if not f.startswith(FIRST)}
CALL = re.compile(r'(?:^|\s|run )(?:schedule )?function (?:schedule )?(rlk:[^\s{]+)'); CALLS = {f: [c[4:] for l in ls for c in CALL.findall(l)] for f, ls in ALL.items()}
def show(b): return f'{len(b)}: {b[:6]}'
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
    text_ = read(DP / 'tools/dev/plan/raiden/design.md'); sec = text_[text_.index('### 4.4'):text_.index('### 4.5')]; rows = [[c.strip() for c in l.strip().strip('|').split('|')] for l in sec.split('\n') if l.startswith('| ')]
    drums = {int(r[0]): r for r in rows if r[0].isdigit()}; ck('design.md 4.4: 북의 줄 다섯', set(drums) == {1, 2, 3, 4, 5}, sorted(drums)); KIND = {'언': 'g', '손': 'h', '벼': 'b'}
    for i, r in drums.items():
        d = D2[f'drum{i}']; beats = ints(r[2]); clack = tuple(x for b in re.findall(r'\*\*([^*]+)\*\*', r[2]) for x in ints(b)); ck(f'북 {i}: 북소리의 틱 {beats}, 북채끼리 부딪치는 박 {clack}', tuple(sorted(d['don'] + d['clack'])) == beats and d['clack'] == clack, (d['don'], d['clack']))
        blows = [(KIND[a], int(t)) for a, t in re.findall(r'([언손벼])(\d+)', r[3])]; ck(f'북 {i}: 타격 {r[3].replace("*", "")}', [t for _, t in blows] == list(d['hits']) and ''.join(a for a, _ in blows) == d['by'], (d['hits'], d['by'])); ck(f'북 {i}: 한 타의 몫 {r[4]}', int(r[4]) == d['share'], d['share'])
        ck(f'북 {i}: 북소리의 사이는 치는 사이에 멎는 다섯 틱을 더한 것이다', [b - a for a, b in zip(beats, beats[1:])] == [HEARD[b - a] for a, b in zip(d['hits'], d['hits'][1:])] and len(beats) == len(d['hits']), [b - a for a, b in zip(beats, beats[1:])])
    m = re.search(r'한 타 언월도 (\d+) %, 손날 (\d+) %, 벼락 (\d+) %, 마디의 마지막 내려찍기 (\d+) %', sec); pc = dict(zip('ghb', ints(' '.join(m.groups()[:3])))) if m else {}
    ck(f'마디의 세기: 언월도 · 손날 · 벼락 {pc}, 마지막 {m and m[4]}', m and all(D2[k]['pct'] == (*[pc[b] for b in D2[k]['by'][:-1]], int(m[4])) for k in DRUM), {k: D2[k]['pct'] for k in DRUM})
    seen = set()
    for r in rows:
        m = re.search(r'`(\w+)` \((\d+)\)', r[0])
        if not m or m[1] not in D2: continue
        k, d = m[1], D2[m[1]]; seen.add(k); bold = tuple(x for b in re.findall(r'\*\*([^*]+)\*\*', r[1]) for x in ints(b)); ck(f'{k} ({m[2]}): 타격의 틱 {bold}', int(m[2]) == d['tid'] and bold == d['hits'], (d['tid'], d['hits']))
        for w_, got in (('던짐', d['throw']), ('떠남', d['rings']), ('사라짐', tuple(a for a, _ in d['gone'])), ('보임', tuple(b for _, b in d['gone']))):
            q = re.search(rf'{w_} (\d+(?: · \d+)*)', r[1]); want = ints(q[1]) if q else (); ck(f'{k}: {w_} {want}', want == (got[-len(want):] if want else ()), got)
        op = re.search(r'(\d+)틱', r[3]); ck(f'{k}: 빈틈 {op and op[1]}', (int(op[1]) if op else 0) == d['op'], d['op']); pct = [ints(x) for x in re.findall(r'((?:\d+ · )*\d+) %', r[3])]; flat = tuple(x for p in pct for x in p); mine = (SPEAR, *d['pct']) if d['throw'] else (WAVE,) if d['rings'] else d['pct']; ck(f'{k}: 세기 {flat} %', flat == mine, mine)
        ck(f'{k}: 막을 수 없는 타', ('막을 수 없다' in r[1] or '막을 수 없다' in r[2]) == ('S' in d['kind'] or bool(d['rings'])), d['kind']); ck(f'{k}: 넉다운', ('넉다운' in r[3]) == bool(d['strong']), d['strong'])
    ck('사이의 패턴 다섯이 다 있다', seen == set(FILL), sorted(seen ^ set(FILL)))
    names = {'베기': 'cuts', '고리': 'rings', '옆에서 세 번': 'blinks', '덮치기': 'clap', '창': 'spears', **{f'북 {i}': f'drum{i}' for i in range(1, 6)}}; m = re.search(r'처음의 차례: ([^.]+)\.', sec); ck('처음의 차례', m and tuple(names.get(x.strip()) for x in m[1].split('→')) == ORDER, m and m[1])
    t = {r[0]: r[1] for r in rows if len(r) == 2}; g = lambda a: next((v for k, v in t.items() if a in k), '')          # noqa: E731
    ck('깎는 양: 막은 타 1000 ÷ 타의 수', ints(g('맞춰').split('(')[1]) == tuple(D2[k]['share'] for k in DRUM), g('맞춰')); ck('깎는 양: 너무 일찍 누른 막기 · 닷지 · 걸음은 0', g('너무 일찍 누른').startswith('0'), g('너무 일찍 누른'))
    ck('깎는 양: 평타 · 퍼펙트, 베타 · 버스트, 실드 · 듀얼 브레이커', (ints(g('평타')), ints(g('버스트')), ints(g('실드 브레이커'))) == ((TEAR['basic'], TEAR['perfect']), (TEAR['beta'], TEAR['burst']), (TEAR['shield'], TEAR['dual'])), (g('평타'), g('버스트'), g('실드 브레이커')))
    ck('때려서는 북 하나에 500까지, 터진 뒤 40틱, 스킬에 24틱', f'북 하나에 {HALF}까지' in sec and f'{BURST}틱 휘청' in sec and f'{REEL}틱 휘청' in sec); ck('별은 셋째 북부터 첫 타에만', '셋째부터는 마디의 첫 타에만' in sec and all(D2[k]['stars'] == D2[k]['stars'][:1] for k in DRUM[2:]) and all(len(D2[k]['stars']) == 3 for k in DRUM[:2]))


# ===================================================================================================== 약속표 = 손으로 적은 표
def table():
    A = API2; by = {'l': 'h', 'r': 'h', 'lr': 'c'}; inv = {v: k for k, v in A.PCT2.items()}
    ck('패턴 열의 번호', {p.key: p.tid for p in A.PATTERNS2} == {k: d['tid'] for k, d in D2.items()}, {p.key: p.tid for p in A.PATTERNS2})
    for k, d in D2.items():
        p, hs, evs = A.PAT2[k], A.HITS2[k], A.CLIPS2[A.PAT2[k].clip][2]
        with group(f'약속표 {k}'):
            ck(f'{k}: 타격 {d["hits"]} {d["by"]}', A.hit_ticks(k) == d['hits'] and ''.join(by.get(h.by, h.by) for h in hs) == d['by'], (A.hit_ticks(k), [h.by for h in hs])); ck(f'{k}: 세기 {d["pct"]} %', tuple(inv[h.dmg] for h in hs) == d['pct'], [inv[h.dmg] for h in hs])
            ck(f'{k}: 막을 수 있는가 {d["kind"]}, 넘어뜨리는가', ''.join(h.mode for h in hs) == d['kind'] and tuple(t for t, h in zip(d['hits'], hs) if h.strong) == d['strong'], [(h.mode, h.strong) for h in hs]); ck(f'{k}: 밀어내는 것은 마지막 타뿐', all((h.kb > 0) == (i == len(hs) - 1) for i, h in enumerate(hs)), [h.kb for h in hs])
            s = tuple(evs[f's{i}'] for i in range(1, 9) if f's{i}' in evs); ck(f'{k}: 별의 틱 {d["again"]}', s == d['again'], s); v = tuple(evs[f'v{i}'] for i in (1, 2) if f'v{i}' in evs); ck(f'{k}: 보라 별의 틱 {d["signs"]}', v == d['signs'], v)
            b = tuple(evs[f'd{i}'] for i in range(1, 9) if f'd{i}' in evs); ck(f'{k}: 북소리의 틱', b == tuple(sorted(d['don'] + d['clack'])), b); sky = tuple(x for x, h in zip(b, hs) if h.by == 'b'); ck(f'{k}: 부딪치는 박 = 벼락의 박', sky == d['clack'], sky)
            g = tuple((evs[f'b{i}'], evs[f'a{i}']) for i in (1, 2, 3) if f'b{i}' in evs); ck(f'{k}: 순간이동 {d["gone"]}', g == d['gone'] and len(A.BLINKS2.get(p.clip, {})) == len(g), g); ck(f'{k}: 던짐 · 고리', tuple(evs[f't{i}'] for i in range(1, 6) if f't{i}' in evs) == d['throw'] and tuple(evs[f'w{i}'] for i in (1, 2) if f'w{i}' in evs) == d['rings'])
            ck(f'{k}: 빈틈 {d["op"]}', A.OPEN_LEN2.get(k, 0) == d['op'] and p.win == ('tear' if k in DRUM else 'last' if d['op'] else None), (A.OPEN_LEN2.get(k), p.win))
            if k in DRUM: ck(f'{k}: 몫 {d["share"]}, 별 {A.STARS[k]}', A.SHARE[k] == d['share'] and A.STARS[k] == ('all' if k in ('drum1', 'drum2') else 'first'), (A.SHARE[k], A.STARS[k])); x = sorted(d['don'] + d['clack']); y = (*x, (x[-1] + d['hits'][0]) // 2, *d['hits'][:-1]); ck(f'{k}: 빠르기의 셈을 되돌리는 틱 = 북소리마다, 쉬는 두 박의 가운데, 마지막 타의 앞까지 타마다', tuple(t for t, _ in A.pulses(k)) == y, A.pulses(k)); ck(f'{k}: 박과 박 사이 {EVEN[10][k]}, 극한 {EVEN[21][k]}: F 의 쿨타임(10틱)보다 짧지 않다', A.api.HOLD == STOP and all(tuple(A.beat(b - a, q) for a, b in zip(d['hits'], d['hits'][1:])) == EVEN[q][k] and min(EVEN[q][k]) >= 10 and REST[q][k] == 2 * EVEN[q][k][0] + 1 for q in EVEN))
    ck('깎는 양', (A.CHIP, A.HALF, A.DRUM, A.SHARE_FROM, set(A.FREE)) == (TEAR, HALF, 1000, 2, {'shield', 'dual'}), (A.CHIP, A.HALF, A.SHARE_FROM, A.FREE)); ck('차례', A.ORDER2 == ORDER, A.ORDER2); ck('다시 오는 북의 앞에서 고르는 것 다섯', set(A.WEIGHTS2) == set(FILL) and all(v > 0 for v in A.WEIGHTS2.values()), A.WEIGHTS2)
    ck('터진 북 40틱, 휘청 24틱, 쉼 8 ~ 14', (A.BURST_LEN, A.CLIPS2['p2_burst'][2]['back'], A.CLIPS2['p2_reel'][2]['back'], A.REST2) == (BURST, BURST, REEL, (8, 14)))
    ck('가죽: 250 마다 한 줄, 1000 에서 빈 테', [A.tear(x) for x in (0, 1, 250, 251, 500, 501, 750, 751, 999, 1000, 1200)] == ['s0', 's1', 's1', 's2', 's2', 's3', 's3', 's4', 's4', 'rim', 'rim'])
    ck('창 다섯(4 %), 고리(6 %, 막을 수 없다)', (A.SHOTS2['spears']['n'], inv[A.SHOTS2['spears']['dmg']], A.SHOTS2['spears']['mode'], inv[A.RINGS2['rings']['dmg']], A.RINGS2['rings']['mode'], A.RINGS2['rings']['speed']) == (5, SPEAR, 'F', WAVE, 'S', .8)); ck('미끄러짐 0.6칸까지, 6.5칸보다 멀면 순간이동', (A.GLIDE_F, A.START_MAX) == (.6, 6.5))
    ck('덮치기의 두께 2칸, 벼락의 반지름 1.4칸', A.HITS2['clap'][0].dims[1] == 2.0 and A.BOLT == ('disc', (1.4,)), (A.HITS2['clap'][0].dims, A.BOLT)); ck('순간이동은 오른쪽 · 왼쪽 · 오른쪽', tuple(A.BLINKS2['p2_blinks'].values()) == ('side_r', 'side_l', 'side_r') and A.SPOTS2['side_r'][1][0] > 0 > A.SPOTS2['side_l'][1][0])
    ck('점수의 이름이 1페이즈와 겹치지 않는다', not set(A.FP2) & set(API.FP)); real = {p: round(hp_of(c) / HPMAX * 100, 1) for p, c in A.PCT2.items()}; note(f'보통에서 진짜로 잃는 % (약속 → 셈): {real}'); used = {p for d in D2.values() for p in d['pct']} | {SPEAR, WAVE}; ck('세기의 계수가 약속한 %의 1.2배(POWER)에서 1.2 안에 있다(보통)', all(abs(real[p] - p * API.POWER / 100) <= 1.2 for p in used), {p: real[p] for p in used})
    raised(ck, {p: A.PCT2[p] for p in used})


# ===================================================================================================== 자리 표
def track():
    f = DP / API2.TRACK2
    if not ck('자리 표가 있다', f.exists(), str(f)): return
    C_ = json.loads(read(f))['clips']; pts = ('tip', 'base', 'palm_l', 'palm_r', 'knife_l', 'knife_r', 'stick1', 'stick2', 'head', 'chest', 'top'); bad = [k for k in API2.CLIPS2 if k not in C_ or any(len(C_[k].get(x, ())) != API2.CLIPS2[k][0] + 1 for x in pts)]; ck('클립마다 자리가 길이 + 1 개', not bad, bad)
    def far(p, q, foot=DIST):
        """줄 p-q 가 앞 foot 칸에 선 몸(높이 .1 ~ 1.8, 반지름 .3)에서 가장 가까운 거리"""
        return min(math.hypot(max(0, abs(x) - .3), max(0, .1 - y, y - 1.8), max(0, abs(z - foot) - .3)) for i in range(41) for x, y, z in [[a + (b - a) * i / 40 for a, b in zip(p, q)]])
    def mid(c, e, t): i = int(t); return [a + (b - a) * (t - i) for a, b in zip(c[e][i], c[e][min(i + 1, len(c[e]) - 1)])]
    for k, d in D2.items():
        clip = API2.PAT2[k].clip
        if clip in bad: continue
        c = C_[clip]; miss, hid = {}, {}
        for h, x in zip(d['hits'], API2.HITS2[k]):
            if x.by == 'b': continue
            a, b = {'g': ('base', 'tip'), 'l': ('palm_l', 'knife_l'), 'r': ('palm_r', 'knife_r'), 'lr': ('palm_l', 'palm_r')}[x.by]; o = min(far(mid(c, a, h + s / 4), mid(c, b, h + s / 4)) for s in range(-4, 5))
            if o > .3: miss[h] = round(o, 2)
        ck(f'{k}: 타격의 틱(± 1)에 날이나 손이 앞 {DIST}칸의 플레이어를 지난다', not miss, miss)
        for t in {*d['again'], *d['signs']}:
            h = next((h for h in d['hits'] if h - t == API2.CUE), None); by = next((x.by for x, y in zip(API2.HITS2[k], d['hits']) if y == h), 'g')
            p = [u * .65 + v * .35 for u, v in zip(c['tip'][t], c['base'][t])] if by == 'g' else c[f'knife_{by}'][t] if by in 'lr' else None
            if p is None: continue
            x, y, z = p; cam = (0.45, 2.7, DIST + 3.4); dz = cam[2] - z; u, v = (cam[0] - x) / max(dz, .1), (y - cam[1]) / max(dz, .1); q = 3.4 / max(3.4, dz) if z < DIST else 1; ay, ax = 2.7 + (y - 2.7) * q, abs(cam[0] + (x - cam[0]) * q)
            if dz < .5 or abs(u) > 1.6 or abs(v) > .95 or (z < DIST and ay < 1.85 and ax < .3): hid[t] = (by, fmt(p), round(u, 2), round(v, 2))
        ck(f'{k}: 별의 틱에 칠 것이 화면 안에 있고 아바타에 가리지 않는다(카메라 3.4칸 뒤)', not hid, hid)
        if d['don']:
            off_ = {}
            for t in sorted(d['don'] + d['clack']):
                a, b, q = c['stick1'][t], c['stick2'][t], c['top'][t]; g = math.dist(a, b) if t in d['clack'] else min(math.dist(a, q), math.dist(b, q))
                if g > (.6 if t in d['clack'] else .75): off_[t] = round(g, 2)
            ck(f'{k}: 북채가 북소리의 틱에 맨 위의 북에(부딪치는 박에는 서로) 닿아 있다', not off_, off_)
        low = {e: round(min(p[1] for p in c[e]), 2) for e in ('tip', 'base')}; ck(f'{k}: 언월도가 땅 밑으로 들어가지 않는다(0.2칸까지, 바닥에 박히는 내려찍기는 0.7칸까지)', min(low.values()) > (-.7 if d['strong'] else -.2), low)


# ===================================================================================================== 둘째 리그
R2 = 'boss/raiden/rig2/'
def rig():
    A = API2; want = [*A.RIG2_CALLS, *A.RIG2_MACRO, *('play/' + c for c in A.CLIPS2), *(f'sink/{i}' for i in range(5)), *(f'model/{p}/{s}' for p in ('drum', 'drums') for s in A.MODELS2[p]), *(f'volt/{p}/{v}' for p in A.VOLT_PARTS for v in ('off', 'low', 'high'))]; miss = [x for x in want if R2 + x not in ALL]; ck(f'약속한 부름 {len(want)}개가 모두 함수로 있다', not miss, show(miss))
    miss = [x for x in [*(f'fx/p2/{n}' for n in A.FX2), *(f'fx/snd/p2/{n}' for n in A.SOUNDS2), *(f'ghost2/{n}' for n in A.GHOST2)] if f'boss/raiden/{x}' not in ALL]; ck('약속한 효과 · 소리 · 허물이 모두 함수로 있다', not miss, show(miss))
    ids = lambda f: sorted({x for g in closure(R2 + f) for l in ALL[g] for x in re.findall(r'"(rlk:raiden/[\w/]+)"', l)})          # noqa: E731
    for p in ('drum', 'drums'): m = {s: ids(f'model/{p}/{s}') for s in A.MODELS2[p]}; ck(f'{p}: 모습 {len(m)}가지가 저마다 다른 모델이다', all(len(v) == 1 for v in m.values()) and len({v[0] for v in m.values()}) == len(m), m)
    for f, n in (('spawn', len(A.PARTS2)), ('armor', len(A.ARMOR_PARTS))): got = sum(len(re.findall(r'summon (?:minecraft:)?item_display', l)) for g in closure(R2 + f) for l in ALL[g]); ck(f'{f}: 디스플레이를 {n}개 넘게 세운다(번개 셋과 함께)', n <= got <= 2 * (n + 4), got)
    man = [p for p in (DP / 'tools').glob('raiden2*manifest*.json')]; note(f'목록: {[p.name for p in man]}')
    b = grep(r'(playsound|particle|tellraw|title) ', {f: ls for f, ls in ALL.items() if f.startswith(R2)}); ck('리그는 소리도 낱알도 내지 않는다', not b, show(b))


def res():
    if not RP: return note('리소스팩을 주지 않아 보지 않는다')
    A = RP / 'assets'; files = {f: ls for f, ls in MINE.items() if '/rig2/' in f or '/ghost2/' in f or '/p2/' in f}; use = {x for ls in files.values() for l in ls for x in re.findall(r'(?:item_model|id)"?[:=]"?(rlk:[\w/]+)"|"(rlk:raiden/[\w/]+)"', l) for x in x if x}; ck('2페이즈가 쓰는 아이템 모델이 있다', len(use) >= len(API2.PARTS2), len(use))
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
    have = {str(p.relative_to(A / 'rlk/items').with_suffix('')) for p in (A / 'rlk/items/raiden/p2').rglob('*.json')}; idle = sorted(x for x in have if 'rlk:' + x not in use); note(f'리소스팩의 raiden/p2 아이템 {len(have)}, 아무도 쓰지 않는 것 {len(idle)}: {idle[:8]}')


# ===================================================================================================== 부르는 것이 모두 있다
GUARD = ('boss/raiden/ghost/out/guard', 'boss/raiden/ghost/in/guard')          # 몸의 허물 guard 는 갑주의 클립이면 둘째 리그의 자세로 넘긴다
HOOKS = ['spawn', 'intro_tick', 'tick', 'on_hit', 'incoming', 'pause', 'resume', 'death_start', 'death_tick', 'cleanup', 'reload', 'bars', 'test', 'uninstall', 'test/help', 'bal_ok', 'bal_on', 'bal_tick', 'bal_off']
def code():
    bad = sorted({(f, c) for f, cs in CALLS.items() for c in cs if ('raiden' in f or 'raiden' in c) and (not any(g.startswith(c.split('$(')[0]) for g in ALL) if '$(' in c else c not in ALL)}); ck('라이덴이 부르는 함수와 라이덴을 부르는 함수가 모두 있다', not bad, show(bad))
    two = re.compile(r'rlk:boss/raiden/(rig2|ghost2|fx/p2|fx/snd/p2)\b'); b = grep(two, {f: ls for f, ls in ALL.items() if f.startswith(FIRST) or re.match(r'boss/raiden/(p/(' + '|'.join(KEYS) + ')/|proj/(lance|line)/)', f)}, GUARD); ck('1페이즈의 리그 · 효과 · 허물 · 패턴은 2페이즈의 것을 부르지 않는다(갑주를 입은 몸의 허물을 고르는 줄은 뺀다)', not b, show(b))
    b = [f'{f}: {c}' for f, cs in CALLS.items() if not f.startswith(('boss/raiden/', 'story/', 'player/def/beat/')) for c in cs if two.search('rlk:' + c)]; ck('2페이즈의 리그 · 효과를 부르는 것은 모듈 · 이야기 · 느린 화면뿐이다', not b, show(b))
    reach, todo = set(), ['boss/raiden/' + h for h in HOOKS] + [c for f, cs in CALLS.items() if not f.startswith('boss/raiden/') for c in cs if c.startswith('boss/raiden/')]
    while todo:
        f = todo.pop()
        if f in reach or f not in ALL: continue
        reach.add(f); todo += [g for c in CALLS.get(f, ()) if c.startswith('boss/raiden/') or '$(' in c for g in ([g for g in MINE if g.startswith(c.split('$(')[0])] if '$(' in c else [c])]
    dead = sorted(f[12:] for f in NEW if f not in reach and not f.startswith((R2, 'boss/raiden/ghost2/', 'boss/raiden/rig3/', 'boss/raiden/ghost3/', 'boss/raiden/fx/'))); ck('아무도 부르지 않는 함수가 없다(리그 · 허물 · 효과는 뺀다)', not dead, show(dead))
    idle = [x for x in [*(f'fx/p2/{n}' for n in API2.FX2), *(f'fx/snd/p2/{n}' for n in API2.SOUNDS2), *(f'ghost2/{n}' for n in API2.GHOST2), *(f'rig2/play/{c}' for c in API2.CLIPS2), 'rig2/outline', 'rig2/outline_g', 'rig2/follow_now', 'rig2/kill', *(f'rig2/sink/{i}' for i in range(1, 5)), *(f'rig2/model/drum/{s}' for s in API2.MODELS2['drum']), *(f'rig2/model/drums/{s}' for s in API2.MODELS2['drums'])] if f'boss/raiden/{x}' not in reach]; ck('약속한 효과 · 소리 · 허물 · 클립 · 모습이 모두 쓰인다', not idle, show(idle))
    r_, w_ = set(), set()
    for ls in MINE.values():
        for l in ls: w_ |= set(re.findall(r'players (?:set|add|remove|operation) (#\w+) rdm', l)) | set(re.findall(r'store (?:result|success) score (#\w+) rdm', l)); r_ |= set(re.findall(r'(?:if|unless) score (#\w+) rdm', l)) | set(re.findall(r'(?:%=|\+=|-=|\*=|/=|=|<|>|<=|>=) (#\w+) rdm', l))
    ck('읽는 가짜 이름은 모두 어딘가에서 적는다', not r_ - w_, sorted(r_ - w_)); note(f'약속한 점수 가운데 쓰이지 않는 것: {sorted(set(API2.FP2) - r_ - w_)}')
    ck('스킬을 쓸 때마다 #cs sk 가 1씩 는다(player/sk/begin)', any(re.search(r'players add #cs sk 1$', l) for l in ALL.get('player/sk/begin', ())))
    b = grep(r'players (add|remove) \S+ \S+ -\d', NEW); ck('players add / remove 에 음수가 없다', not b, show(b)); b = [f'{f}: {l[:100]}' for f, ls in NEW.items() for l in ls if ('$(' in l) != l.startswith('$')]; ck('매크로 줄에만 $( 가 있다', not b, show(b))
    b = [f for f, ls in NEW.items() if any(l.startswith('$') for l in ls) and any(re.search(rf'function rlk:{f}(\s*$)', l) for g in ALL.values() for l in g)]; ck('매크로 함수는 값을 주어 부른다', not b, show(b))
    b = grep(r'(positioned|tp @\S+|summon \S+) -?\d+ ', NEW) + grep(r'(positioned|tp @\S+|summon \S+) [-\d.~^]+ [-\d.~^]+ -?\d+( |$)', NEW); ck('절대 자리에 소수점이 있다', not b, show(b)); b = grep(r'@e(?!\[)|@e\[(?![^]]*(tag=|type=))', NEW); ck('@e 는 태그나 종류로만 찾는다', not b, show(b))
    un = '\n'.join(l for f in closure('boss/raiden/uninstall') for l in ALL[f]); st = {x for ls in MINE.values() for l in ls for x in re.findall(r'(?:data modify|store \w+) storage (\S+)', l) if x.startswith('rlk:rd')}; ck('uninstall 이 저장소를 모두 지운다', all(f'data remove storage {x}' in un for x in st), st)
    need = {'둘째 리그를 치운다': lambda c: R2 + 'kill' in c or R2 + 'uninstall' in c, '허물을 치운다': lambda c: 'boss/raiden/ghost2/clear' in c, '멎은 박자를 푼다': lambda c: any(re.search(r'players set #wt rdm 0$|players reset \* rdm$|objectives remove rdm$', l) for f in c for l in ALL[f]), '바람 소리를 끈다': lambda c: any(l.startswith('stopsound') and l.endswith((GALE[0], 'hostile')) for f in c for l in ALL[f])}
    for h in ('cleanup', 'uninstall'): c = closure('boss/raiden/' + h); miss = [n for n, f in need.items() if not f(c)]; ck(f'{h}: 둘째 리그 · 허물 · 멎은 박자를 거둔다', not miss, miss)
    hook = ALL['boss/raiden/p2/hook']; at = lambda x: next((i for i, l in enumerate(hook) if x in l), -1); v = [at(x) for x in ('players remove #wt rdm 1', 'boss/raiden/p2/tick', 'players set #mbQk mb 3', 'boss/raiden/rig2/tick')]; ck('북의 박자가 멎은 틱: 남은 틱을 줄이고, 패턴이 서고, 리그가 돌기 전에 끝난다', v[0] >= 0 and v == sorted(v), (v, hook))          # noqa: E731
    q = sorted(f for f, ls in ALL.items() if f.startswith('boss/raiden/p/drum') and any(f'players set #wt rdm {STOP + 1}' in l for l in ls)); ck('마지막 타를 뺀 북의 타마다 결과를 읽는 데서 선다', q == sorted(f'boss/raiden/p/{k}/r/{i}' for k in DRUM for i in range(1, len(D2[k]['hits']))), q[:4])
    bars = '\n'.join(l for f in closure('boss/raiden/bars') for l in ALL[f]); ck('체력 막대 아래의 다섯 칸(#buSubCol 2, #buSubMax 5000)', 'players set #buSubCol bu 2' in bars and 'players set #buSubMax bu 5000' in bars and re.search(r'#ph rdm matches 3\.\.5', bars), bars[:300])


# ===================================================================================================== 화면의 글 · 소리
def text():
    b = grep(r'(?:^|run |\$)(tellraw|title|say|me|tell|msg|bossbar) ', NEW, ('boss/raiden/test/',)); ck('test/ 밖에 tellraw · title · bossbar 가 없다', not b, show(b))
    b = [f'{f}: {t[:60]}' for f, ls in NEW.items() if not f.startswith('boss/raiden/test/') for l in ls for t in re.findall(r'text:"((?:[^"\\]|\\.)*)"', l) if re.search(r'[A-Za-z0-9가-힣ぁ-んァ-ヶ一-龥]', re.sub(r'\\u[0-9a-fA-F]{4}|\$\([\w]+\)', '', t))]; ck('화면에 뜨는 글자가 없다(그림 글리프만)', not b, show(b))
    b = [f'{f}: {n}' for f, ls in NEW.items() if not f.startswith('boss/raiden/test/') for l in ls for n in [p.name for p in API2.PATTERNS2] if n in l]; ck('패턴의 이름이 명령에 없다', not b, show(b))
    b = [f'{f}: {x}' for f, ls in NEW.items() for l in ls for x in re.findall(r'playsound (\S+)', l) if ':' in x and not x.startswith('minecraft:') and '$(' not in x]; ck('소리는 바닐라의 것뿐이다', not b, show(b))
    b = grep(r'particle (?:minecraft:)?(end_rod|firework|soul_fire_flame|flash|explosion\w*|dragon_breath|totem_of_undying|enchant\w*|cherry_leaves|sonic_boom)\b', {f: ls for f, ls in NEW.items() if f != 'boss/raiden/ally/petals'}); ck('빛나는 낱알 · 폭발 · 마법진의 낱알이 없다', not b, show(b))
    b = {n: k for n in API2.SOUNDS2 for k in [len(grep(r'playsound', {f: ALL[f] for f in closure(f'boss/raiden/fx/snd/p2/{n}')})) // (5 if n == 'don' else 1)] if not 1 <= k <= 8}; ck('이름마다 소리가 1 ~ 8겹(don 은 다섯 높이 가운데 하나)', not b, b)
    b = [f'{f}: {l[:90]}' for f, ls in NEW.items() if f.startswith(('boss/raiden/fx/p2/',)) and len(ls) > 40 for l in ls[:1]]; ck('효과 하나는 40줄까지', not b, show(b))


def old(path):
    """1페이즈의 것이 목록의 때와 같은가. 모듈의 것(리그 · 효과 · 허물이 아닌 함수)은 2페이즈가 걸리는 줄이 있으므로 달라진 이름만 적는다"""
    was = {p: m for m, _, p in (l.rstrip('\n').partition('  ') for l in open(path, encoding='utf-8'))}; root = DP.parent; same = ('scarlet/data/rlk/function/boss/raiden/rig/', 'scarlet/data/rlk/function/boss/raiden/ghost/', 'scarlet/data/rlk/function/boss/raiden/fx/', 'scarlet/tools/raiden/clips/', 'scarlet/tools/mboss_raiden/api.py', 'rp/assets/rlk/items/mboss_rd/', 'rp/assets/rlk/models/mboss_rd/')
    now = lambda p: hashlib.md5(b''.join(l for l in (root / p).read_bytes().splitlines(True) if b'boss/raiden/ghost2/body/' not in l)).hexdigest() if (root / p).exists() else 'gone'; b = [p for p, m in was.items() if p.startswith(same) and now(p) != m]; ck(f'1페이즈의 리그 · 효과 · 허물 · 동작 · 약속표 {sum(p.startswith(same) for p in was)}개가 그대로다', not b, show([p.split('/', 4)[-1] for p in b]))          # noqa: E731
    mod = sorted(p for p, m in was.items() if p.startswith('scarlet/data/rlk/function/boss/raiden/') and not p.startswith(same) and now(p) != m); note(f'달라진 모듈의 함수 {len(mod)}: {" ".join(p.split("raiden/", 1)[1][:-11] for p in mod)}')


for part in PARTS: globals()[part]()
for a in OLD: old(a)
done()
