"""test_static.py: 라이덴 1페이즈의 표와 만든 파일을 읽기만 하는 검사(몇 초).

    python3 -B test_static.py <팩> [<리소스팩>] [table clips code ways text names …]

table  약속표(api) = 설계(design.md 4.3)의 표, 등록부            clips  리그의 목록과 클립: 타격의 틱에 날이 플레이어를 지난다, 별이 가리지 않는다, 땅 밑으로 들어가지 않는다
code   부르는 함수 · 점수판 · 저장소가 모두 있다, 아무도 부르지 않는 함수가 없다, 옛 패턴의 것이 남지 않았다            ways  끊는 길마다 순간이동 · 날아가는 것 · 멎은 박자 · 날의 번개를 끝낸다, 싸움의 한 틱의 차례
text   화면에 글이 없다, 소리는 바닐라의 것            names  홍련 · 모델 보기의 이름이 섞이지 않았다
명령의 문법은 보지 않는다(gram.sh 가 진짜 게임의 문법으로 본다)."""
from lib import *  # noqa: F401,F403
from mboss_raiden import api2 as API2, api3 as API3

NAMES = ('table', 'clips', 'code', 'ways', 'text', 'names')
PARTS, _ONLY = parts(NAMES)
DESIGN = (DP / 'tools/dev/plan/raiden/design.md').read_text(encoding='utf-8')
def read(p): return p.read_text(encoding='utf-8')
def code_of(p): return [l.strip() for l in read(p).split('\n') if l.strip() and not l.lstrip().startswith('#')]
def rel(p): return str(p.relative_to(FN).with_suffix(''))
FILES = {rel(p): code_of(p) for p in RD.rglob('*.mcfunction')} if RD.is_dir() else {}
ALL = {}
def everything():
    if not ALL: ALL.update({rel(p): code_of(p) for p in FN.rglob('*.mcfunction')})
    return ALL
def grep(rx, files=None, skip=()): return [f'{f}: {l[:110]}' for f, ls in (files or FILES).items() if not any(f.startswith(x) for x in skip) for l in ls if re.search(rx, l)]
def show(b): return f'{len(b)}: {b[:6]}'
CALL = re.compile(r'(?:^|\s|run )(?:schedule )?function (?:schedule )?(rlk:[^\s{]+)')
CALLS = {f: [c[4:] for l in ls for c in CALL.findall(l)] for f, ls in FILES.items()}
HOOKS = ['spawn', 'intro_tick', 'tick', 'on_hit', 'incoming', 'pause', 'resume', 'death_start', 'death_tick', 'cleanup', 'reload', 'bars', 'test', 'uninstall', 'test/help', 'bal_ok', 'bal_on', 'bal_tick', 'bal_off']


def closure(h):
    got, q = set(), ['boss/raiden/' + h]
    while q:
        f = q.pop()
        if f in got or f not in FILES: continue
        got.add(f); q += [c for x in CALLS.get(f, ()) for c in ([g for g in FILES if g.startswith(x.split('$(')[0])] if '$(' in x else [x])]
    return got


# ===================================================================================================== 약속표와 설계
def table():
    sec = DESIGN[DESIGN.index('### 4.3'):DESIGN.index('### 4.4')].replace(r'\|', '/'); ints = lambda t: tuple(int(x) for x in re.findall(r'\d+', t)); num_of = {}          # noqa: E731
    rows = [[c.strip() for c in m.group(0).strip('|').split('|')] for m in re.finditer(r'^\| \d+ [^\n]*\|$', sec, re.M)]; rows = [r for r in rows if any(k in D for k in re.findall(r'`([a-z0-9]+)`', r[0]))]; ck('design.md 4.3: 패턴의 줄 열', len(rows) == 10, len(rows)); seen = set()
    def row(r):
        ks = [k for k in re.findall(r'`([a-z0-9]+)`', r[0]) if k in D]; n = int(r[0].split()[0]); num_of[n] = fam(ks[0]); bold = [ints(b) for b in re.findall(r'\*\*([^*]+)\*\*', r[1])]; flat_ = lambda xs: tuple(x for b in xs for x in b)          # noqa: E731
        for i, k in enumerate(ks):
            seen.add(k); want = bold[i] if len(ks) > 1 else flat_(bold); ck(f'design.md {n} {k}: 타격의 틱 {want}', want == D[k]['hits'], D[k]['hits'])
            last = r[3]; opens = [int(x) for x in re.findall(r'(\d+)틱', last)]; op = D[k]['op']; ck(f'design.md {n} {k}: 빈틈 {opens}', opens == (list(op) if isinstance(op, tuple) else [op] if op else []), op)
            pc = []
            for m in re.finditer(r'((?:\d+(?: × \d+)?(?: · )?)+) %( 씩)?', last):
                g = [int(a) for a, b in re.findall(r'(\d+)(?: × (\d+))?', m[1]) for _ in range(int(b or 1))]; pc.append(g)
            mine = list(D[k]['pct']); line = D[k]['lines']; shots = D[k]['shots']
            if shots: ok = pc == [[PCTI[shots['dmg']]], mine]
            elif line: ok = pc == [[PCTI[line['dmg']]]]
            else: ok = len(pc) == 1 and (pc[0] == mine or len(pc[0]) == 1 and set(mine) == set(pc[0]))
            ck(f'design.md {n} {k}: 세기 {pc} %', ok, mine)
        ev = API.CLIPS[API.PAT[ks[0]].clip][2]; word = {'사라짐': 'b1', '보임': 'a1', '떨어짐': 'fall', '흘림': 'g'}; bad = {w_: (int(m), ev.get(e)) for w_, e in word.items() for m in re.findall(rf'{w_} (\d+)', r[1]) if ev.get(e) != int(m)}
        for w_, e in (('던짐', 't'), ('떠남', 'w')):
            m = re.search(rf'{w_} (\d+(?: · \d+)*)', r[1])
            if m and ints(m[1]) != tuple(ev[x] for x in sorted(ev) if x[0] == e and x[1:].isdigit()): bad[w_] = m[1]
        ck(f'design.md {n}: 그 밖의 틱', not bad, bad)
    with group('design.md 4.3 의 표 = 약속표(패턴마다 타격의 틱 · 빈틈 · 세기 · 순간이동과 던짐의 틱)'):
        for r in rows: row(r)
    ck('design.md 의 패턴 = 약속표의 패턴', seen == set(KEYS), sorted(set(KEYS) ^ seen)); m = re.search(r'처음 아홉의 차례: ([\d → ]+)', sec); ck('처음 아홉의 차례', m and tuple(num_of[x] for x in ints(m[1])) == API.FIRST, m and m[1])
    b = {int(a): t for a, t in re.findall(r'^\| (\d) \| ([^|]*)\|', sec[sec.index('순간이동의 차례'):], re.M)}; ck('순간이동의 차례의 표 = BLINK', set(b) == {0, *API.BLINK.values()}, (sorted(b), API.BLINK)); ck('쉬는 틱', f'{API.REST[0]} ~ {API.REST[1]}틱이다' in sec and f'{API.REST_OUT[0]} ~ {API.REST_OUT[1]}틱만 쉰다' in sec, (API.REST, API.REST_OUT))
    ck('등록부: 번호 22, 체력, 균형치, 경기장', (BOSS['n'], BOSS['hp'], BOSS['bal'], BOSS['arena'], BOSS['fn'], BOSS['enabled']) == (API.N, API.HP, True, API.ARENA, API.ROOT, True), BOSS); ck('등록부의 경기장 = 약속표', (AREN['cx'], AREN['cy'], AREN['cz'], AREN['walk']) == (API.CX, API.CY, API.CZ, API.WALK), AREN)
    real = {p: round(hp_of(c) / HPMAX * 100, 1) for p, c in API.PCT.items()}; note(f'보통에서 진짜로 잃는 % (약속 → 셈): {real}'); ck('세기의 계수가 약속한 %의 1.2배(POWER)에서 1.2 안에 있다(보통)', API.POWER == 120 and all(abs(a * API.POWER / 100 - b) <= 1.2 for a, b in real.items()), real); raised(ck, {p: API.PCT[p] for p in (3, 4, 5, 7, 8, 9)})
    hr = next(b for b in REG['boss'] if b['id'] == 'scarlet'); q = {c: (hp_of(c, boss=hr), o) for c, o in {31: 11, 37: 11, 42: 13, 54: 18, 61: 22}.items()}; ck('홍련의 한 타도 12-27까지의 1.1 ~ 1.27배다(보통)', all(1.1 <= a / b <= 1.27 for a, b in q.values()), q)
    ck('이어 치는 타의 사이는 막은 다음 다시 누를 수 있는 틱보다 길다', all(b - a >= API.GAP_MIN for k in KEYS for a, b in zip(D[k]['hits'], D[k]['hits'][1:])))


# ===================================================================================================== 리그의 클립
def clips():
    if not API.MANIFEST.exists(): return ck('리그의 목록이 있다', False)
    m = json.loads(read(API.MANIFEST))
    try: API.check_manifest(m); ck('리그의 목록 = 약속표', True)
    except (AssertionError, KeyError) as e: ck('리그의 목록 = 약속표', False, str(e)[:200])
    want = [*API.RIG_CALLS, *API.RIG_MACRO, *('play/' + c for c in API.CLIPS)]; ck('약속한 부름이 모두 함수로 있다', not [c for c in want if f'boss/raiden/rig/{c}' not in FILES], [c for c in want if f'boss/raiden/rig/{c}' not in FILES][:8]); T = API.track(); ck('창의 자리 표가 있다', T is not None)
    if T is None: return
    C_ = T['clips']; bad = [k for k in API.CLIPS if k not in C_ or any(len(C_[k][x]) != API.CLIPS[k][0] + 1 for x in ('tip', 'base', 'butt', 'edge'))]; ck('자리 표: 클립마다 길이 + 1 개', not bad, bad[:8])
    def near(c, t, a, b, foot):
        """창의 a ~ b 가 앞 foot 칸에 선 몸(높이 .1 ~ 1.8, 반지름 .3)에서 가장 가까운 거리. 틱 t 의 자리(소수면 두 틱 사이: 화면은 그 사이를 곧게 잇는다)"""
        i0 = int(t); f = t - i0; mix = lambda e: [u + (v - u) * f for u, v in zip(c[e][i0], c[e][min(i0 + 1, len(c[e]) - 1)])]; p, q = mix(a), mix(b); best = 9          # noqa: E731
        for i in range(41): x, y, z = (p[j] + (q[j] - p[j]) * i / 40 for j in range(3)); best = min(best, math.hypot(max(0, abs(x) - .3), max(0, .1 - y, y - 1.8), max(0, abs(z - foot) - .3)))
        return best
    for k in KEYS:
        if C_.get(API.PAT[k].clip) and API.PAT[k].clip not in bad:
            with group(f'{k}: 클립 {API.PAT[k].clip} 의 창이 약속한 틱과 자리를 지난다'): said = clip_of(k, C_[API.PAT[k].clip], near)
            note(said)


def clip_of(k, c, near):
    clip = API.PAT[k].clip; hs = API.HITS[k]
    foot = {'pass': API.DASH['stop'] + .1, 'drop': API.DROP['land']}.get(k, API.LUNGE_STOP); miss = {}
    for h, x in zip(D[k]['hits'], hs):
        part = ('base', 'butt') if API.BY.get(clip, {}).get(x.event) == 'butt' else ('base', 'tip'); o = min(near(c, h + s / 4, *part, foot) for s in range(-4, 5))
        if o > .25: miss[h] = round(o, 2)
    if k == 'drop': t = D[k]['hits'][0]; x, y, z = c['tip'][t]; ck(f'{k}: 타격 틱에 날이 앞 1칸 바닥에 박힌다(치는 것은 떨어지는 자리의 원이다)', y < -.2 and .6 <= z <= 1.5 and abs(x) < .9, fmt((x, y, z)))
    else: ck(f'{k}: 타격 틱(± 1)에 {"자루나 날" if clip in API.BY else "날"}이 앞 {foot}칸의 플레이어를 지난다', not miss, miss)
    if k == 'wave': up = {t: fmt([c['tip'][q][1] for q in (t - 2, t, t + 2)]) for t in (API.ev(clip, e) for e in D[k]['lines']['fan'])}; ck(f'{k}: 번개가 떠나는 틱에 날 끝이 바닥에서 올라온다', all(a < .6 and a < q and b < 1.6 for a, b, q in up.values()), up)
    stars = {**D[k]['stars'], **D[k]['signs']}; hid = {}
    for t in stars:
        x, y, z = ((c['tip'][t][j] * .65 + c['base'][t][j] * .35) for j in range(3)); q = 3.5 / (3.5 + max(.1, foot - z)); hgt, side = 2.7 + (y - 2.7) * q, abs(x) * q          # 카메라에서 본 자리를 아바타의 자리로 옮겨 견준다
        if (hgt < 1.9 and side < .28) or (hgt < 1.45 and side < .45): hid[t] = fmt((x, y, z))
    ck(f'{k}: 별이 뜨는 틱 {sorted(stars)} 에 날이 아바타에 가리지 않는다', not hid or k == 'pass', hid); low = min(min(p[1] for p in c[x]) for x in ('tip', 'butt')); ck(f'{k}: 창이 땅 밑으로 들어가지 않는다(0.1칸까지; 박히는 것은 내려꽂기뿐)', low > -.1 or k == 'drop', round(low, 2))
    sp = [math.dist(a, b) for a, b in zip(c['tip'], c['tip'][1:])]; way_ = [round(sum(sp[max(0, h - 5):h + 1]), 1) for h in D[k]['hits']]; return (f'{k}: 타격 앞 5틱에 날 끝이 지나는 길 {way_}칸, 타격 틱의 빠르기 {fmt([max(sp[h - 1:h + 1]) for h in D[k]["hits"]])}칸/틱')


# ===================================================================================================== 부르는 것이 모두 있다
def code():
    ck('훅이 모두 있다', not [h for h in HOOKS if f'boss/raiden/{h}' not in FILES], [h for h in HOOKS if f'boss/raiden/{h}' not in FILES]); bad = []
    for f, cs in CALLS.items():
        for c in cs:
            if '$(' in c:
                if not list(FN.glob(c.split('$(')[0] + '*')) and not list(FN.glob(c.split('$(')[0] + '*/**')): bad.append((f, c))
            elif not (FN / (c + '.mcfunction')).exists() and not (c.startswith('flow/door/') and not (FN / 'flow/door').is_dir()): bad.append((f, c))          # 문의 함수는 스토리와 함께 온다: #flBs fl 이 1 일 때만 부른다
    ck('부르는 함수가 모두 있다', not bad, show(sorted({b[1] for b in bad}))); al = everything(); root = [f for f, ls in al.items() if not f.startswith('boss/raiden') and any('rlk:boss/raiden' in l for l in ls)]; ck('틀의 디스패처가 라이덴을 부른다', any(f.startswith('mboss/d/') for f in root), root[:5])
    reach, todo = set(), [h for h in FILES if any('rlk:' + h in l for f in root for l in al[f])] + ['boss/raiden/' + h for h in HOOKS]
    while todo:
        f = todo.pop()
        if f in reach or f not in FILES: continue
        reach.add(f)
        for c in CALLS.get(f, ()): todo += [g for g in FILES if g.startswith(c.split('$(')[0])] if '$(' in c else [c]
    dead = sorted(f for f in FILES if f not in reach and not re.match('boss/raiden/(rig[23]?|fx|ghost[23]?)/', f)); ck('아무도 부르지 않는 함수가 없다(rig · fx · ghost 는 뺀다)', not dead, show(dead))
    idle = sorted(f[12:] for f in FILES if f not in reach and re.match(r'boss/raiden/(fx/p/\w+|fx/snd/\w+|ghost/(out|in)/\w+|rig/volt/\w+|rig/play/\w+)$', f)); note(f'만들어 두고 부르지 않는 효과 · 소리 · 허물 · 클립 {len(idle)}: {" ".join(idle)}')
    LATER = {*API2.PAT2, *(p.clip for p in API3.PATTERNS3), *(f'p3_{k}' for k in API3.PAT3)}; ps = {f.split('/')[3] for f in FILES if f.startswith('boss/raiden/p/')}; st = {f.split('/')[4] for f in FILES if f.startswith('boss/raiden/core/start/')}; ck('패턴의 폴더는 약속표의 것뿐이다(옛 패턴이 남지 않았다)', ps <= {*KEYS, *LATER} and st - LATER == set(KEYS), (sorted(ps - {*KEYS, *LATER}), sorted((st - LATER) ^ set(KEYS))))
    old = [f for f in FILES if re.search(r'raiden/(core|ai)/(.*/)?(hop|run|drag|block|wheel|answer|come|repick)\w*$', f)]; ck('옛 싸움의 함수(뛰어 물러남 · 달려오기 · 막고 한 번씩 · 물레)가 없다', not old, old)
    adds = {o for ls in al.values() for l in ls for o in re.findall(r'scoreboard objectives add (\w+)', l)}; used = set(); own = {o for ls in FILES.values() for l in ls for o in re.findall(r'scoreboard objectives add (\w+)', l)}
    for ls in FILES.values():
        for l in ls: used |= set(re.findall(r'scoreboard players (?:set|add|remove|get|reset|operation) \S+ (\w+)', l)) | set(re.findall(r'(?:if|unless) score \S+ (\w+)', l)) | set(re.findall(r'(?:%=|\+=|-=|\*=|/=|><|=|<|>|<=|>=) (?:@\S+|#\S+) (\w+)', l)) | set(re.findall(r'store (?:result|success) score \S+ (\w+)', l))
    adds |= set() if (FN / 'story').is_dir() else {'st'}; ck('쓰는 점수판이 모두 어딘가에서 만들어진다', not used - adds, sorted(used - adds))          # 입장 장면의 점수판(#stOn st)은 스토리와 함께 온다
    un = '\n'.join(l for f in closure('uninstall') for l in FILES[f]); ck('uninstall 이 라이덴의 점수판을 모두 지운다', not [o for o in own if o.startswith('rd') and f'scoreboard objectives remove {o}' not in un], sorted(o for o in own if o.startswith('rd') and f'scoreboard objectives remove {o}' not in un))
    st = {x for ls in FILES.values() for l in ls for x in re.findall(r'(?:data modify|store \w+) storage (\S+)', l) if x.startswith('rlk:rd')}; ck('uninstall 이 라이덴의 저장소를 지운다', all(f'data remove storage {x}' in un for x in st), st)
    r_, w_ = set(), set()
    for ls in FILES.values():
        for l in ls: w_ |= set(re.findall(r'players (?:set|add|remove|operation) (#\w+) rdm', l)) | set(re.findall(r'store (?:result|success) score (#\w+) rdm', l)); r_ |= set(re.findall(r'(?:if|unless) score (#\w+) rdm', l)) | set(re.findall(r'(?:%=|\+=|-=|\*=|/=|=|<|>|<=|>=) (#\w+) rdm', l))
    ck('읽는 가짜 이름은 모두 어딘가에서 적는다', not r_ - w_, sorted(r_ - w_)); lone = sorted(w_ - r_); note(f'적기만 하고 읽지 않는 이름 {len(lone)}: {" ".join(lone)}')
    b = grep(r'players (add|remove) \S+ \S+ -\d'); ck('players add / remove 에 음수가 없다', not b, show(b)); b = [f'{f}: {l[:100]}' for f, ls in FILES.items() for l in ls if ('$(' in l) != l.startswith('$')]; ck('매크로 줄에만 $( 가 있다', not b, show(b))
    b = [f for f, ls in FILES.items() if any(l.startswith('$') for l in ls) and any(re.search(rf'function rlk:{f}(\s*$)', l) for g in al.values() for l in g)]; ck('매크로 함수는 값을 주어 부른다', not b, show(b))
    b = grep(r'(positioned|tp @\S+|summon \S+) -?\d+ ') + grep(r'(positioned|tp @\S+|summon \S+) [-\d.~^]+ [-\d.~^]+ -?\d+( |$)'); ck('절대 자리에 소수점이 있다(없으면 반 칸 밀린다)', not b, show(b)); b = grep(r'@e(?!\[)|@e\[(?![^]]*(tag=|type=))'); ck('@e 는 태그나 종류로만 찾는다', not b, show(b))
    if API.fx_real(): want = [f'fx/p/{n}' for n in API.FX] + [f'fx/snd/{n}' for n in API.SOUNDS] + [f'fx/snd/note/{i}' for i in range(1, 9)] + ['fx/clear'] + [f'ghost/{a}/{p}' for a in ('out', 'in') for p in API.GHOST_POSES if (a, p) != ('out', 'air')] + ['ghost/clear']; miss = [x for x in want if f'boss/raiden/{x}' not in FILES]; ck('약속한 효과 · 소리 · 음 · 허물이 모두 함수로 있다', not miss, miss)
    tick = {f: len(ls) for f, ls in FILES.items() if re.match(r'boss/raiden/(p/\w+/|core/fight|core/state|core/blink/tick|proj/tick|ai/)', f)}; top = sorted(tick.items(), key=lambda x: -x[1])[:5]; note('한 함수의 줄 수가 가장 많은 것(패턴 · 틀): ' + ' · '.join(f'{f[12:]} {n}' for f, n in top)); note(f'모듈의 함수 {sum(not f.startswith(("boss/raiden/rig", "boss/raiden/fx", "boss/raiden/ghost")) for f in FILES)}, 줄 {sum(len(l) for f, l in FILES.items() if not f.startswith(("boss/raiden/rig", "boss/raiden/fx", "boss/raiden/ghost")))}')
    if RP:
        it = {x for ls in FILES.values() for l in ls for x in re.findall(r'(?:item_model|minecraft:item_model|id)"?[:=]"?(rlk:raiden/[\w/]+)', l)} | {x for ls in FILES.values() for l in ls for x in re.findall(r'item_model"?:"(rlk:[\w/]+)"', l)}; miss = sorted(x for x in it if not (RP / 'assets/rlk/items' / (x[4:] + '.json')).exists()); ck(f'쓰는 아이템 모델 {len(it)}개가 리소스팩에 있다', not miss, miss[:6])
        fo = {x for ls in FILES.values() for l in ls for x in re.findall(r'font:"?(rlk:[\w/]+)', l)}; ck('쓰는 글꼴이 리소스팩에 있다', not [x for x in fo if not (RP / 'assets/rlk/font' / (x[4:] + '.json')).exists()], sorted(fo))


# ===================================================================================================== 끊는 길과 차례
def ways():
    need = {'순간이동을 끝낸다': lambda c: 'boss/raiden/core/blink/off' in c, '날아가는 것을 치운다': lambda c: 'boss/raiden/proj/clear' in c, '멎은 박자를 푼다(#wt rdm 0)': lambda c: any(re.search(r'players set #wt rdm 0$|players reset \* rdm$|objectives remove rdm$', l) for f in c for l in FILES[f]), '날의 번개를 끈다': lambda c: any(f in c for f in ('boss/raiden/rig/volt/off', 'boss/raiden/rig/kill', 'boss/raiden/rig/uninstall', 'boss/raiden/rig/spawn'))}
    for h in ('cleanup', 'pause', 'reload', 'uninstall', 'bal_on', 'death_start', 'core/pat/cut', 'core/yield/start'):
        if f'boss/raiden/{h}' not in FILES: ck(f'{h}: 있다', False); continue
        c = closure(h); miss = [n for n, f in need.items() if not f(c)]; ck(f'{h}: 순간이동 · 날아가는 것 · 멎은 박자 · 날의 번개를 끝낸다', not miss or h in ('uninstall', 'cleanup') and miss in (['순간이동을 끝낸다'], ['날의 번개를 끈다']), miss)
    f = FILES.get('boss/raiden/core/fight', []); at = lambda n: next((i for i, l in enumerate(f) if f'rlk:boss/raiden/{n}' in l), None); seq = {n: at(n) for n in ('core/yield/start', 'core/blink/tick', 'core/state', 'proj/tick', 'core/body')}; v = list(seq.values())          # noqa: E731
    ck('싸움의 한 틱의 차례: 바닥 → 순간이동 → 상태(패턴) → 날아가는 것 → 몸의 규칙', None not in v and v == sorted(v), seq); tl = [l for l in FILES.get('boss/raiden/tick', []) if '#mbQk mb' not in l]; ck('한 틱의 끝에 리그가 돈다(그 뒤에는 빠르기를 청하는 줄뿐)', [i for i, l in enumerate(tl) if re.search('rig2?/tick', l)][-1:] == [len(tl) - 1], FILES.get('boss/raiden/tick'))
    # 판정은 core/hz 로 이름표를 단다: 지우는 태그(rlk_rd_p)가 모든 판정에 붙는다
    hz = [g for g, ls in FILES.items() if any('function rlk:mboss/hz/' in l and 'hz/opt' not in l for l in ls)]; tagged = [g for g in hz if any(re.search(r'core/hz/|proj/hz/', l) for l in FILES[g])]; ck(f'판정을 놓는 함수 {len(hz)}개가 모두 라이덴의 태그를 단다', hz and len(hz) == len(tagged), sorted(set(hz) - set(tagged))[:5])
    b = [f'{g}: {l[:90]}' for g, ls in FILES.items() if g.startswith('boss/raiden/p/') for l in ls if 'schedule function' in l and 'schedule function rlk:boss/raiden/fx/' not in l]; ck('패턴은 예약을 쓰지 않는다(효과의 시계만)', not b, show(b))


# ===================================================================================================== 화면의 글 · 소리
def text():
    b = grep(r'(?:^|run |\$)(tellraw|title|say|me|tell|msg|bossbar) ', skip=('boss/raiden/test/',)); ck('test/ 밖에 tellraw · title · bossbar 가 없다', not b, show(b))
    b = [f'{f}: {t[:60]}' for f, ls in FILES.items() if not f.startswith('boss/raiden/test/') for l in ls for t in re.findall(r'text:"((?:[^"\\]|\\.)*)"', l) if re.search(r'[A-Za-z0-9가-힣ぁ-んァ-ヶ一-龥]', re.sub(r'\\u[0-9a-fA-F]{4}|\$\([\w]+\)', '', t))]; ck('화면에 뜨는 글자가 없다(그림 글리프만)', not b, show(b))
    names = [p.name for p in API.PATTERNS]; b = [f'{f}: {n}' for f, ls in FILES.items() if not f.startswith('boss/raiden/test/') for l in ls for n in names if n in l]; ck('패턴의 이름이 명령에 없다', not b, show(b))
    b = [f'{f}: {l[:90]}' for f, ls in FILES.items() for l in ls for x in re.findall(r'playsound (\S+)', l) if not x.startswith('minecraft:') and ':' in x and '$(' not in x]; ck('소리는 바닐라의 것뿐이다', not b, show(b))
    snd = {n: re.findall(r'playsound (?:minecraft:)?(\S+) \S+ \S+ \S+ \S+ \S+ ([\d.]+)', '\n'.join(FILES.get(f'boss/raiden/fx/snd/{n}', []))) for n in API.SOUNDS}; b = {n: s for n, s in snd.items() if not 1 <= len(s) <= 4 or any(not 0 < float(v) <= 1 for _, v in s)}; ck('이름마다 소리가 하나 이상 있고 크기가 1을 넘지 않는다', not b, b)
    try: from raiden_fx.sounds import OVER          # 약속표의 소리 가운데 박자를 덮는 것을 바꾼 표(tools/raiden_fx 의 것. 그 폴더가 없으면 견주지 않고 알리기만 한다)
    except ImportError: OVER = None
    other = {n: [x for x, _ in snd[n]] for n, s in {**API.SOUNDS, **(OVER or {})}.items() if sorted(x for x, *_ in s) != sorted(x for x, _ in snd[n])}
    if OVER is None: note(f'tools/raiden_fx 가 없어 견주지 못한다: 약속표와 다른 소리를 내는 이름 {len(other)}: {" ".join(other)}')
    else: ck(f'소리의 함수가 약속표의 소리를 낸다(raiden_fx/sounds.py 가 바꾼 {len(OVER)}개는 그 표의 것)', not other, other)
    b = grep(r'particle (?:minecraft:)?(end_rod|firework|soul_fire_flame|flash|explosion\w*|dragon_breath|totem_of_undying|enchant\w*|cherry_leaves|sonic_boom)\b'); b = [x for x in b if 'boss/raiden/ally/petals' not in str(x)]          # 홍련이 사라지고 나타나는 자리의 꽃잎은 그녀의 것이다
    ck('빛나는 낱알 · 폭발 · 마법진의 낱알이 없다(번개는 획으로만 그린다)', not b, show(b))


# ===================================================================================================== 이름
HERS = ('boss/raiden/ally/', 'boss/raiden/p/p3_seal/late')          # 3페이즈의 끝에 곁에서 싸우는 홍련: 여기에서만 그녀의 리그 · 태그 · 점수판을 만진다
def names():
    star = ('rlk:boss/scarlet/fx/p/glint', 'rlk:boss/scarlet/fx/snd/parry_cue'); share = {'hrRigQ', 'hrRigQx', 'hrRigQy', 'hrRigQz', 'hrRigQw'}; b = [f'{f}: {x}' for f, ls in FILES.items() for l in ls for x in re.findall(r'rlk:boss/scarlet/[\w/]+', l) if not f.startswith(HERS) and x not in star and not (x == 'rlk:boss/scarlet/fx/hud/ovl' and re.fullmatch(r'boss/raiden/\w+/scene', f))]; ck('홍련의 함수는 별과 그 소리만 부른다(화면을 한 번 덮는 ovl 은 싸움에서 장면으로 넘어가는 한 틱에만)', not b, show(b))
    b = [f'{f}: {l[:110]}' for f, ls in FILES.items() for l in ls if not f.startswith(HERS) and re.search(r'rlk_hr_|rlk_mb_scarlet|storage rlk:hr\b', l)]; ck('홍련의 태그 · 저장소를 쓰지 않는다', not b, show(b))
    b = [f'{f}: {x}' for f, ls in FILES.items() for l in ls for x in re.findall(r'(?:\S+) (hr\w*)\b', l) if not f.startswith(HERS) and (x == 'hr' or re.match(r'hr[A-Z]', x)) and not (re.match('boss/raiden/rig2?/', f) and x in share)]; ck('홍련의 점수판을 쓰지 않는다(리그가 나누는 hrRigQ 다섯은 뺀다)', not b, show(b))
    b = [f'{f}: {l[:110]}' for f, ls in FILES.items() for l in ls if re.search(r'(?:scoreboard|score) .*?(?:@\S+|#\w+) rd(?:\s|$)|objectives (?:add|remove) rd(?:\s|$)|rlk_raiden\b', l)]; ck('모델 보기의 점수판 rd · 태그 rlk_raiden 을 쓰지 않는다', not b, show(b))
    tags = {t for f, ls in FILES.items() for l in ls for t in re.findall(r'\brlk_\w+', l) if not (f.startswith(HERS) and t.startswith('rlk_hr_') or t == 'rlk_st_hr')}          # rlk_st_hr = 장면 j 가 남긴 홍련의 표식
    okt = ('rlk_rd_', 'rlk_mb_', 'rlk_body', 'rlk_room', 'rlk_av', 'rlk_pm', 'rlk_view', 'rlk_fl_', 'rlk_cb_', 'rlk_fk', 'rlk_bal_', 'rlk_dgo'); b = sorted(t for t in tags if not t.startswith(okt)); ck('태그는 rlk_rd_ 와 틀의 것뿐이다', not b, b)
    b = [f for f, ls in everything().items() if not f.startswith('boss/raiden') and not f.startswith(('player/def/beat/', 'story/')) and any('524c4b4d-5242-4100' in l for l in ls)]; ck('부품의 번호는 홍련 · 모델 보기의 것과 겹치지 않는다', not b, b)


ck('boss/raiden 이 만들어져 있다', bool(FILES))
for part in PARTS: globals()[part]()
done()
