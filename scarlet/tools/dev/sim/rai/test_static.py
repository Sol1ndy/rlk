"""test_static.py <팩> [<리소스팩>] [table rig code text names]: 라이덴 1페이즈의 표와 글을 읽기만 하는 검사(몇 초).
table 약속표 = design.md 4.3 = 손으로 적은 표(lib.D) · rig 리그의 목록과 창의 자리 · code 부르는 함수와 점수판이 모두 있다 · text 화면에 글이 없다 · names 홍련의 이름이 섞이지 않았다.
명령의 문법은 보지 않는다(gram.sh 가 진짜 게임의 문법으로 본다)."""
import json
from lib import *  # noqa: F401,F403
PARTS = parts(('table', 'rig', 'code', 'text', 'names'))
DESIGN = (DP / 'tools/dev/plan/raiden/design.md').read_text(encoding='utf-8')
def read(p): return p.read_text(encoding='utf-8')
def code(p): return [l.strip() for l in read(p).split('\n') if l.strip() and not l.lstrip().startswith('#')]
def rel(p): return str(p.relative_to(FN).with_suffix(''))
FILES = {rel(p): code(p) for p in RD.rglob('*.mcfunction')} if RD.is_dir() else {}
if not FILES: note('boss/raiden 이 아직 없다: table 만 뜻이 있다')
def grep(rx, files=None, skip=()): return [f'{f}: {l[:110]}' for f, ls in (files or FILES).items() if not any(f.startswith(x) for x in skip) for l in ls if re.search(rx, l)]
def show(b): return f'{len(b)}: {b[:6]}'


# ---------------------------------------------------------------- 약속표와 설계
if 'table' in PARTS:
    rows = {int(m[1]): m[2] for m in re.finditer(r'^\| (\d) [^|]*\|(.*)$', DESIGN[DESIGN.index('### 4.3'):DESIGN.index('### 4.4')], re.M)}
    bold = {n: [tuple(int(x) for x in re.findall(r'\d+', b)) for b in re.findall(r'\*\*([^*]+)\*\*', t)] for n, t in rows.items()}
    where = {'step': (1, [0]), 'back': (2, [0]), 'long': (3, [0]), 'wheel_a': (4, [0]), 'wheel_b': (4, [1]), 'wheel_c': (4, [2]), 'fall': (5, [0]), 'ankle1': (6, [0]), 'ankle2': (6, [0, 1]), 'drag': (7, [0]), 'block': (8, [0])}
    for k, (n, ix) in where.items(): ck(f'design.md {n}번의 타격 = 손으로 적은 표: {k}', sum((bold[n][i] for i in ix), ()) == D[k]['design'], (bold[n], D[k]['design']))
    pre = {k: D[k]['hits'][0] - D[k]['design'][0] - 2 for k in KEYS}
    ck('클립의 틱 = 설계의 틱 + 2(+ 0틱에서 시작하는 패턴의 자세 8)', all(tuple(h - pre[k] - 2 for h in D[k]['hits']) == D[k]['design'] for k in KEYS) and pre == {k: 0 if k in ('step', 'back') else 8 for k in KEYS}, pre)
    ck('패턴 열하나, 번호', {p.key: p.tid for p in API.PATTERNS} == {k: D[k]['tid'] for k in KEYS}, API.TID)
    reg = json.loads(read(DP / 'tools/mboss_registry.json')); atk = next(b for b in reg['boss'] if b['id'] == 'raiden'); ar = reg['arenas'][atk['arena']]
    ck('등록표: 번호 22, 체력 3700, 균형치, 약속표의 경기장', (atk['n'], atk['hp'], atk['bal'], atk['arena'], atk['fn'], atk['enabled']) == (22, BOSS_HP, True, API.ARENA, 'boss/raiden', True), atk)
    ck('등록표의 경기장 = 약속표: 가운데와 걷는 반지름', (ar['cx'], ar['cy'], ar['cz'], ar['walk']) == (API.CX, API.CY, API.CZ, API.WALK), ar)
    lv = read(FN / 'diff/apply.mcfunction'); sin = 228
    def dealt(c): x = atk['atk'] * c * atk['dmgMul'] // 10000 * atk['atkMul'] // 100; return x * 160 // 198 * sin // 100
    for k in KEYS:
        d, hs = D[k], API.HITS[k]
        ck(f'{k}: 타격의 틱', API.hit_ticks(k) == d['hits'], (API.hit_ticks(k), d['hits']))
        ck(f'{k}: 막을 수 있는 타 · 넘어뜨리는 타 · 밀어냄은 마지막에만', ''.join(h.mode for h in hs) == d['kind'] and [h.strong for h in hs] == [int(k == 'fall')] * len(hs) and all(h.kb == 0 for h in hs[:-1]) and hs[-1].kb > 0, [(h.mode, h.strong, h.kb) for h in hs])
        got = [dealt(h.dmg) for h in hs]; ck(f'{k}: 한 타의 피해 {lose(k)} HP (± 1)', all(abs(a - b) <= 1 for a, b in zip(got, lose(k))), got)
        p = API.PAT[k]; ck(f'{k}: 빈틈의 조건 · 길이 · 클립', (p.win, API.OPEN_LEN[k], p.open) == (d['win'], d['op'], d['clip']), (p.win, API.OPEN_LEN[k], p.open))
        ck(f'{k}: 세는 소리', p.counts == d['cnt'], p.counts); ck(f'{k}: 세는 소리는 타격 앞 10틱 안에 없다', not [c for c in p.counts if any(0 < h - c <= 10 for h in d['hits'])], p.counts)
        ck(f'{k}: 이어 치는가 · 멈춤을 끄는가', (p.rhythm, p.tempo) == (k in RHYTHM, bool(d['beat'])), (p.rhythm, p.tempo))
        first = min(d['cnt']); ck(f'{k}: 첫 타 앞에 해롭지 않은 움직임이 둘, 같은 빠르기(14틱)', sorted(d['cnt'])[1] - first == 14, d['cnt'])
        gap = [b - a for a, b in zip(d['hits'], d['hits'][1:])]; ck(f'{k}: 타 사이는 14틱의 배수', all(g % 14 == 0 for g in gap), gap)
        reach = [h.dims[0] + .3 for h in hs]; ck(f'{k}: 2.5칸 앞에 선 플레이어에게 닿는다(0.3칸 넘게 남는다)', all(r >= 2.8 for r in reach), reach)
    ck('막고 한 번씩: 두 번 베다 맞으면 15 % (41 HP ± 1)', abs(dealt(API.BLOCK_GREEDY) - 40) <= 1, dealt(API.BLOCK_GREEDY))
    ck('처음 여섯의 차례 1 → 2 → 6 → 3 → 4 → 5', API.FIRST == ('step', 'back', 'ankle', 'long', 'wheel', 'fall'), API.FIRST)
    ck('쉬는 틱 24 ~ 30, 박자 패턴은 잇달아 둘까지, 욕심은 콤보 두 번', (API.REST, API.RHYTHM_MAX, API.GREED['need']) == ((24, 30), 2, 2), (API.REST, API.RHYTHM_MAX, API.GREED))
    ck('달려오기는 8 ~ 12칸에서만, 가까우면 뽑히지 않는다', (API.DRAG['from'], API.DRAG['to']) == (8.0, 12.0) and API.WEIGHTS['drag'][:2] == (0, 0), (API.DRAG, API.WEIGHTS['drag']))
    ck('1페이즈의 바닥 60 %, 최대 체력 3700', (API.HP, API.FLOOR_P1, API.HP * API.FLOOR_P1 // 1000) == (BOSS_HP, 600, FLOOR))
    ck('뒤로 걷는 플레이어(.215칸/틱)에게도 닿는다: 설계 4.2 「뒤로 걷기만 해서는 벗어나지 못한다」 를 약속표의 빠르기로 셈하면', all(d <= h.dims[0] + .3 for k in KEYS if k not in ('drag', 'fall', 'ankle1', 'ankle2', 'block') for d, h in zip(chase(k, 2.4, WALK), API.HITS[k])),
       {k: (chase(k, 2.4, WALK), [round(h.dims[0] + .3, 1) for h in API.HITS[k]]) for k in KEYS if k not in ('drag', 'fall', 'ankle1', 'ankle2', 'block')})

# ---------------------------------------------------------------- 리그
if 'rig' in PARTS:
    if not API.MANIFEST.exists(): note('리그의 목록이 없다: rig 는 건너뛴다')
    else:
        m = json.loads(read(API.MANIFEST))
        try: API.check_manifest(m); ck('리그의 목록 = 약속표', True)
        except (AssertionError, KeyError) as e: ck('리그의 목록 = 약속표', False, str(e)[:200])
        ck('약속한 부름이 모두 함수로 있다', not [c for c in list(API.RIG_CALLS) + list(API.RIG_MACRO) + ['play/' + c for c in API.CLIPS] if f'boss/raiden/rig/{c}' not in FILES], [c for c in list(API.RIG_CALLS) + list(API.RIG_MACRO) + ['play/' + c for c in API.CLIPS] if f'boss/raiden/rig/{c}' not in FILES][:8])
    T = API.track()
    if T is None: note('창의 자리 표가 없다: 건너뛴다')
    else:
        C_ = T['clips']; ck('자리 표: 클립마다 길이 + 1 개', all(k in C_ and all(len(C_[k][x]) == API.CLIPS[k][0] + 1 for x in ('tip', 'base', 'butt', 'edge')) for k in API.CLIPS), [k for k in API.CLIPS if k not in C_ or len(C_[k]['tip']) != API.CLIPS[k][0] + 1][:8])
        def near(c, t, a='base', b='tip', foot=2.3):
            """창의 a ~ b 가 앞 foot 칸에 선 몸(높이 .1 ~ 1.8, 반지름 .3)에서 가장 가까운 거리"""
            p, q = c[a][t], c[b][t]; best = 9
            for i in range(41):
                x, y, z = (p[j] + (q[j] - p[j]) * i / 40 for j in range(3)); best = min(best, math.hypot(max(0, abs(x) - .3), max(0, .1 - y, y - 1.8), max(0, abs(z - foot) - .3)))
            return best
        for k in KEYS:
            c = C_.get(k)
            if not c: continue
            miss = {}
            for i, h in enumerate(D[k]['hits'], 1):
                foot = 2.3; o = [min(near(c, t, *ab, foot) for t in (h - 1, h, h + 1)) for ab in (('base', 'tip'), ('base', 'butt'))]
                if min(o) > .25: miss[h] = fmt(o)
            ck(f'{k}: 타격 틱(± 1)에 창이 앞 2.3칸의 플레이어를 지난다', not miss, miss)
            sp = [math.dist(a, b) for a, b in zip(c['tip'], c['tip'][1:])]; bt = [math.dist(a, b) for a, b in zip(c['butt'], c['butt'][1:])]
            hid = {}
            for h, kd in zip(D[k]['hits'], D[k]['kind']):
                t = h - (STAR if kd == 'F' else STAR_V); x, y, _ = c['tip'][t]; b = c['butt'][t]
                if not (y >= 1.9 or abs(x) >= .85 or (k.startswith('wheel') and b[1] >= 1.9)): hid[t] = fmt((x, y))
            ck(f'{k}: 별이 뜨는 틱에 날이 아바타에 가리지 않는다(높이 2칸 위 또는 옆 0.9칸)', not hid, hid)
            late = {h: (round(max(sp[h - 4:h + 1] + bt[h - 4:h + 1]), 2), round(max(sp[max(0, h - 14):h - 6] + bt[max(0, h - 14):h - 6]), 2)) for h in D[k]['hits'] if not k.startswith('wheel')}
            ck(f'{k}: 타격의 틱에 가장 빠르다', all(a > b for a, b in late.values()), late)
            under = min(min(p[1] for p in c[x]) for x in ('tip', 'butt')); ck(f'{k}: 창이 땅 밑으로 들어가지 않는다(0.1칸까지; 박히는 것은 빈틈의 클립뿐)', under > -.1 or k in ('fall', 'drag'), under)

# ---------------------------------------------------------------- 부르는 것이 모두 있다
if 'code' in PARTS and FILES:
    want = ['spawn', 'intro_tick', 'tick', 'on_hit', 'incoming', 'pause', 'resume', 'death_start', 'death_tick', 'cleanup', 'reload', 'bars', 'test', 'uninstall', 'test/help', 'bal_ok', 'bal_on', 'bal_tick', 'bal_off']
    ck('훅이 모두 있다', not [h for h in want if f'boss/raiden/{h}' not in FILES], [h for h in want if f'boss/raiden/{h}' not in FILES])
    bad = []; calls = {}
    for f, ls in FILES.items():
        for l in ls:
            for c in re.findall(r'(?:^|\s|run )(?:schedule )?function (?:schedule )?(rlk:[^\s{]+)', l):
                calls.setdefault(f, set()).add(c[4:])
                if '$(' in c:
                    if not list(FN.glob(c[4:].split('$(')[0] + '*')) and not list(FN.glob(c[4:].split('$(')[0] + '*/**')): bad.append((f, c))
                elif not (FN / (c[4:] + '.mcfunction')).exists() and not (c.startswith('rlk:flow/door/') and not (FN / 'flow/door').is_dir()): bad.append((f, c))          # 문의 함수는 스토리와 함께 온다: #flBs fl 이 1 일 때만 부른다
    ck('부르는 함수가 모두 있다', not bad, show(sorted(set(b[1] for b in bad))))
    allf = {rel(p): code(p) for p in FN.rglob('*.mcfunction')}
    root = [f for f, ls in allf.items() if not f.startswith('boss/raiden') and any('rlk:boss/raiden' in l for l in ls)]; ck('틀의 디스패처가 라이덴을 부른다', any(f.startswith('mboss/d/') for f in root), root[:5])
    reach, todo = set(), [h for h in FILES if any('rlk:' + h in l for f in root for l in allf[f])] + ['boss/raiden/' + h for h in want]
    while todo:
        f = todo.pop()
        if f in reach or f not in FILES: continue
        reach.add(f)
        for c in calls.get(f, ()): todo += [g for g in FILES if g.startswith(c.split('$(')[0])] if '$(' in c else [c]
    dead = sorted(f for f in FILES if f not in reach and not f.startswith(('boss/raiden/rig/', 'boss/raiden/fx/'))); ck('아무도 부르지 않는 함수가 없다(rig · fx 는 뺀다)', not dead, show(dead))
    adds = {o for ls in allf.values() for l in ls for o in re.findall(r'scoreboard objectives add (\w+)', l)}; used = set(); own = {o for ls in FILES.values() for l in ls for o in re.findall(r'scoreboard objectives add (\w+)', l)}
    for ls in FILES.values():
        for l in ls:
            used |= set(re.findall(r'scoreboard players (?:set|add|remove|get|reset|operation) \S+ (\w+)', l)) | set(re.findall(r'(?:if|unless) score \S+ (\w+)', l)) | set(re.findall(r'(?:%=|\+=|-=|\*=|/=|><|=|<|>|<=|>=) (?:@\S+|#\S+) (\w+)', l)) | set(re.findall(r'store (?:result|success) score \S+ (\w+)', l))
    adds |= set() if (FN / 'story').is_dir() else {'st'}          # 입장 장면의 점수판(#stOn st)은 스토리와 함께 온다. 없으면 그 줄만 헛돈다
    ck('쓰는 점수판이 모두 어딘가에서 만들어진다', not used - adds, sorted(used - adds))
    def closure(h):
        got, q = set(), ['boss/raiden/' + h]
        while q:
            f = q.pop()
            if f in got or f not in FILES: continue
            got.add(f); q += list(calls.get(f, ()))
        return got
    un = [l for f in closure('uninstall') for l in FILES[f]]; ck('uninstall 이 라이덴의 점수판을 모두 지운다', not [o for o in own if o.startswith('rd') and f'scoreboard objectives remove {o}' not in '\n'.join(un)], sorted(o for o in own if o.startswith('rd') and f'scoreboard objectives remove {o}' not in '\n'.join(un)))
    st = {x for ls in FILES.values() for l in ls for x in re.findall(r'data modify storage (\S+)', l) if x.startswith('rlk:rd')}; ck('uninstall 이 라이덴의 저장소를 지운다', all(any(f'data remove storage {x}' in l for l in un) for x in st), st)
    for h in ('cleanup', 'pause', 'reload', 'uninstall', 'bal_on', 'death_start'): ck(f'{h}: 박자의 스위치를 되돌린다(#btOn tmp 1)', any(re.search(r'players set #btOn tmp 1$', l) for f in closure(h) for l in FILES[f]))
    fp = set(API.FP) | set(getattr(API, 'EXTRA_FP', ())); ck('점수판 rdm 을 만드는 줄이 있다', 'rdm' in own, own)
    b = grep(r'players (add|remove) \S+ \S+ -\d'); ck('players add / remove 에 음수가 없다', not b, show(b))
    b = [f'{f}: {l[:100]}' for f, ls in FILES.items() for l in ls if ('$(' in l) != l.startswith('$')]; ck('매크로 줄에만 $( 가 있다', not b, show(b))
    b = [f for f, ls in FILES.items() if any(l.startswith('$') for l in ls) and any(re.search(rf'function rlk:{f}(\s*$)', l) for g in allf.values() for l in g)]; ck('매크로 함수는 값을 주어 부른다', not b, show(b))
    b = grep(r'(positioned|tp @\S+|summon \S+) -?\d+ '); ck('절대 자리의 x 에 소수점이 있다(없으면 반 칸 밀린다)', not b, show(b))
    b = grep(r'(positioned|tp @\S+|summon \S+) [-\d.~^]+ [-\d.~^]+ -?\d+( |$)'); ck('절대 자리의 z 에 소수점이 있다', not b, show(b))
    b = grep(r'@e(?!\[)|@e\[(?![^]]*(tag=|type=))'); ck('@e 는 태그나 종류로만 찾는다', not b, show(b))
    if API.fx_real(): ck('약속한 효과 · 소리 · 음이 모두 함수로 있다', not [x for x in [f'fx/p/{n}' for n in API.FX] + [f'fx/snd/{n}' for n in API.SOUNDS] + [f'fx/snd/note/{i}' for i in range(1, 9)] + ['fx/clear'] if f'boss/raiden/{x}' not in FILES], [x for x in [f'fx/p/{n}' for n in API.FX] + [f'fx/snd/{n}' for n in API.SOUNDS] + [f'fx/snd/note/{i}' for i in range(1, 9)] + ['fx/clear'] if f'boss/raiden/{x}' not in FILES])
    else: note('효과가 아직 없다')
    if RP:
        it = {x for ls in FILES.values() for l in ls for x in re.findall(r'rlk:raiden/[\w/]+', l) if '/function' not in l and 'function ' + x not in l}
        ck('리그가 쓰는 아이템 모델이 리소스팩에 있다', not [x for x in it if not (RP / 'assets/rlk/items' / (x[4:] + '.json')).exists()], sorted(x for x in it if not (RP / 'assets/rlk/items' / (x[4:] + '.json')).exists())[:6])
        fo = {x for ls in FILES.values() for l in ls for x in re.findall(r'font:"?(rlk:[\w/]+)', l)}; ck('쓰는 글꼴이 리소스팩에 있다', not [x for x in fo if not (RP / 'assets/rlk/font' / (x[4:] + '.json')).exists()], sorted(fo))

# ---------------------------------------------------------------- 화면의 글 · 소리
if 'text' in PARTS and FILES:
    b = grep(r'\b(tellraw|title|say|me|tell|msg|bossbar)\b (?!=)', skip=('boss/raiden/test/',)); b = [x for x in b if re.search(r': \$?(execute .* run )?(tellraw|title|say|me|tell|msg|bossbar) ', x)]; ck('test/ 밖에 tellraw · title · bossbar 가 없다', not b, show(b))
    b = [f'{f}: {t[:60]}' for f, ls in FILES.items() if not f.startswith('boss/raiden/test/') for l in ls for t in re.findall(r'text:"((?:[^"\\]|\\.)*)"', l) if re.search(r'[A-Za-z0-9가-힣ぁ-んァ-ヶ一-龥]', re.sub(r'\\u[0-9a-fA-F]{4}|\$\([\w]+\)', '', t))]; ck('화면에 뜨는 글자가 없다(그림 글리프만)', not b, show(b))
    names = [p.name for p in API.PATTERNS]; b = [f'{f}: {n}' for f, ls in FILES.items() if not f.startswith('boss/raiden/test/') for l in ls for n in names if n in l]; ck('패턴의 이름이 명령에 없다', not b, show(b))
    b = grep(r'electric_spark|lightning_bolt|end_rod|cherry|(?<!pink_)petal|minecraft:glow\b|firework|dragon_breath|soul_fire'); ck('1페이즈에는 번개 · 빛 · 꽃잎이 없다', not b, show(b))          # pink_petals 는 꽃잎이 아니다: 리소스팩이 들의 억새로 그리는 블록이다
    b = [f'{f}: {l[:90]}' for f, ls in FILES.items() for l in ls for x in re.findall(r'playsound (\S+)', l) if not x.startswith('minecraft:') and ':' in x and '$(' not in x]; ck('소리는 바닐라의 것뿐이다', not b, show(b))

# ---------------------------------------------------------------- 이름
if 'names' in PARTS and FILES:
    star = ('rlk:boss/scarlet/fx/p/glint', 'rlk:boss/scarlet/fx/snd/parry_cue'); share = {'hrRigQ', 'hrRigQx', 'hrRigQy', 'hrRigQz', 'hrRigQw'}
    b = [f'{f}: {x}' for f, ls in FILES.items() for l in ls for x in re.findall(r'rlk:boss/scarlet/[\w/]+', l) if x not in star]; ck('홍련의 함수는 별과 그 소리만 부른다', not b, show(b))
    b = [f'{f}: {l[:110]}' for f, ls in FILES.items() for l in ls if re.search(r'rlk_hr_|rlk_mb_scarlet|storage rlk:hr\b', l)]; ck('홍련의 태그 · 저장소를 쓰지 않는다', not b, show(b))
    b = [f'{f}: {x}' for f, ls in FILES.items() for l in ls for x in re.findall(r'(?:\S+) (hr\w*)\b', l) if (x == 'hr' or re.match(r'hr[A-Z]', x)) and not (f.startswith('boss/raiden/rig/') and x in share)]; ck('홍련의 점수판을 쓰지 않는다(리그가 나누는 hrRigQ 다섯은 뺀다)', not b, show(b))
    b = [f'{f}: {l[:110]}' for f, ls in FILES.items() for l in ls if re.search(r'(?:scoreboard|score) .*?(?:@\S+|#\w+) rd(?:\s|$)|objectives (?:add|remove) rd(?:\s|$)|rlk_raiden\b', l)]; ck('모델 보기의 점수판 rd · 태그 rlk_raiden 을 쓰지 않는다', not b, show(b))
    tags = {t for ls in FILES.values() for l in ls for t in re.findall(r'\brlk_\w+', l)}; okt = ('rlk_rd_', 'rlk_mb_', 'rlk_body', 'rlk_room', 'rlk_av', 'rlk_view', 'rlk_fl_', 'rlk_cb_', 'rlk_fk', 'rlk_bal_')
    b = sorted(t for t in tags if not t.startswith(okt)); ck('태그는 rlk_rd_ 와 틀의 것뿐이다', not b, b)
    ck('부품의 번호는 홍련 · 모델 보기의 것과 겹치지 않는다', not [f for f, ls in allf.items() if not f.startswith('boss/raiden') and not f.startswith(('player/def/beat/', 'story/')) and any('524c4b4d-5242-4100' in l for l in ls)] if 'code' in PARTS else True)
done()
