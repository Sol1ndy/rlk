"""test_bots3.py: 라이덴의 AI 를 풀어 놓고 3페이즈의 첫 틱부터 시계의 셋째 빈틈까지 싸우는 플레이어 다섯. 35 % 의 장면 j 는 건너뛴다. fighter 말고는 평타만 쓴다.

    python3 -B test_bots3.py <팩> [부분 …]                부분 = 손의 이름(보통 난이도) · easy · hard · extreme · fish(그 난이도에서 perfect 와 average) · idle · random[:씨앗,…] · whole
    python3 -B test_bots3.py <팩> table [씨앗의 수] [손 …] [lv0 …]        손 × 난이도의 표만 적는다(검사 없음)

perfect  표대로 누른다(늘 퍼펙트), 펴진 손바닥은 치지 않는다          average  흩어짐 2.2틱, 10 % 는 못 누름          greedy  막지 않고 계속 벤다(욕심). 막아야만 지나가는 시계에서는 average 처럼 막는다          fighter  흩어짐 1.3틱, 4 %; 에너지가 차는 대로 베타 스킬과 버스트를 쓴다          dodger  막지 않고 늘 닷지한다(제때면 퍼펙트 닷지)
idle     서 있기만 한다(3분)          random   아무 키나 누른다: 막기 · 닷지 · 베기 · 스킬 · 걷기(씨앗마다 3분)          whole    1페이즈의 처음부터 끝까지, 60 % 의 장면은 건너뛰고: 다 막아 내는 손

손의 값은 앞 페이즈의 test_bots.py · test_bots2.py 와 같다. 패턴은 난이도의 빠르기로 돈다(pace=True). 체력은 진짜로 줄고, 0 이 된 때를 적은 뒤 다시 채워 끝까지 본다."""
from itertools import groupby
from lib3 import *  # noqa: F401,F403

TABLE = 'table' in ARGS
if TABLE: SEEDS = int((ARGS + ['2'])[ARGS.index('table') + 1]) if len(ARGS) > ARGS.index('table') + 1 and ARGS[ARGS.index('table') + 1].isdigit() else 2; PARTS = []
KINDS = {          # sd 누르는 때의 흩어짐 · miss 못 누름 · wrong 보라 별에 막기를 누름 · gap 다음 타까지 이만큼 남아야 벤다 · palm 펴진 손바닥을 치고 만다
    'perfect': dict(sd=0.0, miss=0.0, wrong=0.0, gap=12, palm=0.0), 'average': dict(sd=2.2, miss=.10, wrong=.12, gap=18, palm=.3), 'greedy': dict(sd=0.0, miss=1.0, wrong=0.0, gap=0, palm=1.0, mash=True), 'fighter': dict(sd=1.3, miss=.04, wrong=.02, gap=14, palm=.1, skill=True), 'dodger': dict(sd=.9, miss=.03, wrong=0.0, gap=12, palm=0.0, dodge=True)}
LEVELS = {v: k for k, v in LV.items() if k != 1}
if not TABLE: PARTS, ONLY = parts((*KINDS, *LEVELS, 'idle', 'random', 'whole'))
ALL = {**{d['tid']: (1, k, d) for k, d in D.items()}, **{d['tid']: (2, k, d) for k, d in D2.items()}, **{d['tid']: (3, k, d) for k, d in D3.items()}}; assert len(ALL) == len(D) + len(D2) + len(D3)          # 패턴의 번호는 페이즈끼리 겹치지 않는다
HP1 = BOSS_HP // 100; FIGHT3 = (PH['p3'], PH['clock']); LAPT = tuple(D3[k]['tid'] for k in LAP3)


class Bot:
    def __init__(self, kind, seed=5, lv=1, whole=False):
        self.k = KINDS[kind]; self.kind = kind; self.rng = random.Random(1000 + seed); self.plan = {}; self.pat = 0; self.pt0 = -1; self.n = 0; self.hp = HPMAX; self.deaths = []; self.loss = 0; self.keys = []; self.used = Counter(); self.palm = False; self.whole = whole
        self.w = w = World3(seed=seed, lv=lv, light=True, pace=True, lock=not whole)
        if not whole: w.go(81); w.until(lambda: w.sc('#ph') == PH['p3'], 260, '3페이즈에 들어가지 않는다'); w.tick()
        w.heal(); w.lock(False); [w.sc(o, 'sk', 0) for o in ('#be', '#bu')]; self.t0, self.r0, self.e0 = w.s.t, len(w.rows), len(w.ev)
        if self.k.get('skill'): w.s.cache.pop('rlk:player/hotbar/fill', None)          # 칸을 옮겨 다니는 손에는 단축 바의 아이템이 있어야 한다

    def lead(self): return 1 if self.k['sd'] == 0 else max(-3, min(11, round(self.rng.gauss(2.0, self.k['sd']))))

    def new_plan(self, d):
        p, k = {}, KINDS['average'] if self.k.get('mash') and d['tid'] in LAPT else self.k
        for h, kd in zip(d['hits'], d['kind']):
            if self.rng.random() < k['miss']: continue
            p[h - self.lead()] = 'S' if k.get('dodge') else 'F' if kd == 'F' or self.rng.random() < k['wrong'] else 'S'
        return p

    def flying(self):
        """앞의 두 페이즈의 날아오는 것(창 · 줄 · 고리): 두 틱을 미리 돌려 보고, 닿으면 막는다. 막히지 않는 것이면 피한다. 표에 없는 때에 오므로 이렇게 안다"""
        w = self.w; sn = w.snap(); n0 = len(w.ev); hit = None
        for _ in range(2):
            w.tick(); hit = hit or next((e for e in w.ev[n0:] if e['k'] == 'judge' and e['src'] != 'body' and not e['dodged']), None)
        w.back(sn); return hit and ('S' if hit['np'] else 'F')

    def camera(self):
        """사람의 카메라: 보이는 라이덴 쪽으로 늦게 돈다"""
        w = self.w; b, p = w.body, w.av
        if b is None: return
        if w.vis: self.want = yaw_to((p.pos[0], p.pos[2]), (b.pos[0], b.pos[2]))
        e = wrap(getattr(self, 'want', w.pl.rot[0]) - w.pl.rot[0]); w.pl.rot = [w.pl.rot[0] + max(-22, min(22, e * .45)), 0.0]; w.face(cam=False)

    def step(self):
        w, k = self.w, self.k; s = w.s; tid, pt = w.sc('#pat'), w.sc('#pt') + 1; ph, key, d = ALL.get(tid, (0, None, None)); r = w.rows[-1] if w.rows else w.state(); self.n += 1
        if tid != self.pat or (tid and pt < self.pt0): self.pt0 = -1; self.pat = tid; self.plan = self.new_plan(d) if d else {}; self.palm = self.rng.random() < k['palm']
        self.pt0 = pt; act = due(self.plan, pt) if d else None
        if self.whole and act is None and ph < 3 and (w.shots() or key == 'rings'): act = self.flying()
        if act and (s.sc('#btHold', 'cb') == 1 or w.standing()): self.plan[pt] = act; act = None
        opened = r['opn'] > 0 or r['grg'] > 0 or r['down'] > 0; free = tid == 0 and r['bk'] == 0 and r['ph'] != PH['clock']; nxt = min([h - pt for h in d['hits'] if h >= pt] + [t + 4 - pt for t in d.get('throw', ()) if ph == 2 and t + 4 >= pt], default=99) if d else 99
        still = key == 'catch' and pt <= PALM[1] + 2 and not self.palm or w.sc('#kd', 'sk') == 1          # 손바닥이 펴져 있으면 참는다
        lc = self.n % 3 == 0 and act is None and r['vis'] and not still and (bool(k.get('mash')) or opened or free or nxt >= k['gap'])
        if w.body is not None and w.sc('#kd', 'sk') != 1 and r['vis'] and (r['d'] or 9) > 2.5 and (free or opened or k.get('mash') or r['d'] > 4.0 and key not in ('pass', 'wave', 'spears', 'throw', 'rift', 'star', 'gate_a', 'gate_b', 'round', 'seal', *LAP3)): w.walk(-.28 if opened else -WALK, keep=2.35, cam=False)
        self.camera(); n0 = len(w.ev); more = self.skill(r, nxt, opened or free) if k.get('skill') and act is None and not still else {}; r = w.tick(f=act == 'F', q=act == 'S', lc=lc and not more, **more)
        for e in w.ev[n0:]:
            if e['k'] == 'lose' and e['v'] > 0: self.loss += e['v']; self.hp -= e['v']
        if self.hp <= 0: self.deaths.append((s.t - self.t0) / 20); self.hp = HPMAX
        if w.P('curHealth') < 110: w.P('curHealth', HPMAX)

    def skill(self, r, nxt, safe):
        """스킬의 키: 버스트가 차면 그것을, 아니면 베타 스킬을 돌아가며"""
        w = self.w
        if self.keys: return self.keys.pop(0)
        if w.sc('#id', 'sk') or w.sc('#rq', 'sk') or not r['vis'] or r['inv'] or not r['d'] or r['d'] > 3.0 or not (safe or nxt >= 20): return {}
        if w.sc('#bu', 'sk') >= 16: self.used['burst'] += 1; self.keys = [dict(keys='p'), dict(keys='p', slot=3), dict(keys='p')]; return dict(keys='p', slot=0)
        if w.sc('#be', 'sk') >= w.sc('#cost', 'sk'): n = self.used['beta'] % 4; self.used['beta'] += 1; return dict(rc=True, slot=n)
        return {}

    def over(self): r = self.w.rows[-1]; return self.w.body is None or r['ph'] not in (*FIGHT3, PH['seal']) and (not self.whole or any(x['ph'] == PH['p3'] for x in self.w.rows[-3:]))          # 셋째 빈틈의 끝: 장면 h 가 불렸다

    def run(self, limit=4200):
        w = self.w
        for _ in range(limit):
            if self.over(): break
            if w.sc('#stOn', 'st') or w.sc('#ph') == PH['seal']: w.tick(keys='s' if w.sc('#stT', 'st') >= 30 else ''); continue          # 장면은 스페이스를 눌러 건너뛴다
            self.step()
        self.rows = w.rows[self.r0:]; self.ev = w.ev[self.e0:]; return self

    # ---------------------------------------------------------------- 셈
    def sums(self):
        rs = [r for r in self.rows if r['ph'] in FIGHT3]; n = max(1, len(rs)); share = lambda f: round(100 * sum(map(f, rs)) / n); first = lambda f: next((r['t'] for r in self.rows if f(r)), None)          # noqa: E731
        t3, a = first(lambda r: r['ph'] == PH['p3']) or self.t0, first(lambda r: r['ph'] == PH['p3'] and r['mhp'] <= HP35); c = first(lambda r: r['ph'] == PH['clock']); end = self.rows[-1]['t'] if self.over() and c else None; at = [t3, a, c, end]; j = [e for e in self.ev if e['k'] == 'judge' and e['pat'] in KEY3]; sq = [k for k, _, _ in seq3(rs)]
        return dict(T=end and (end - t3) / 20, parts=[round((y - x) / 20, 1) if x and y else None for x, y in zip(at, at[1:])], loss=round(self.loss / HPMAX, 2), dead=self.deaths[:1] and round(self.deaths[0], 1) or None, deaths=len(self.deaths), seq=sq, n=Counter(fam3(k) for k in sq), hits=len(j), perfect=sum(e['parT'] == 3 for e in j), dodged=sum(e['parT'] != 3 and bool(e['dodged']) for e in j), grg=sum(y['grg'] > 0 and not x['grg'] for x, y in zip(rs, rs[1:])), opens=sum(y['opn'] > 0 and not x['opn'] for x, y in zip(rs, rs[1:])),
                    pat=share(lambda r: r['pat'] > 0), opened=share(lambda r: r['opn'] > 0), groggy=share(lambda r: r['grg'] > 0), hidden=share(lambda r: r['gone'] == 1), rest=share(lambda r: r['pat'] == 0 and r['opn'] == 0 and r['bk'] == 0 and r['grg'] == 0 and r['down'] == 0), last=(self.rows[-1]['ph'], self.rows[-1]['mhp'], self.rows[-1]['lap']), used=dict(self.used), secs=n / 20)


def line_of(name, lv, q): return f'{name:8s} {LV[lv]:7s} 끝까지 {q["T"] if q["T"] else "못 감(" + str(q["secs"]) + "초에 " + str(q["last"]) + ")":>5} 초 · 60→35→10→0 % {q["parts"]} · 바퀴 {sum(q["n"][k] for k in LAP3)} · 잃은 체력 {q["loss"]:.2f}번 몫 · 처음 쓰러지는 때 {q["dead"] or "-"}({q["deaths"]}번) · 타 {q["hits"]}: 퍼펙트 {q["perfect"]} · 닷지 {q["dodged"]} · 덜 막거나 맞음 {q["hits"] - q["perfect"] - q["dodged"]} · 빈틈 {q["opens"]} · 그로기 {q["grg"]} · 패턴 {q["pat"]} % · 빈틈 {q["opened"]} % · 그로기 {q["groggy"]} % · 감춰짐 {q["hidden"]} % · 쉼 {q["rest"]} %' + (f' · 스킬 {q["used"]}' if q['used'] else '')
def fight(name, seed, lv=1, limit=4200): b = Bot(name, seed, lv).run(limit); q = b.sums(); note(line_of(name, lv, q)); note('   ' + ' '.join(map(str, q['seq']))); return b, q


def common(b, name, free=True, low=False):
    """어느 손과 싸우든 지켜야 하는 것. free = 표대로 도는 싸움이다(아무 키나 누르는 손은 스킬로 패턴을 끊는다), low = 35 % 아래에서 시작한 싸움이다"""
    w = b.w; rs = [r for r in b.rows if r['ph'] in FIGHT3]; j = [e for e in b.ev if e['k'] == 'judge' and e['pat'] in KEY3 or e['k'] == 'judge' and e['pat'] == 0]; late = [(KEY3.get(e['pat'], e['pat']), e['pt'], e['src']) for e in j if e['pat'] not in KEY3 or e['pt'] not in D3[KEY3[e['pat']]]['hits']]; ck(f'{name}: 모든 타격이 표의 틱에 있다', not late, late[:6]); by = {r['t']: r for r in rs}; q = [(KEY3.get(e['pat']), e['pt']) for e in j if (lambda x: x and (x['opn'] > 1 or x['grg'] > 1 or x['down'] > 1))(by.get(e['t'] - 1))]; ck(f'{name}: 빈틈 · 그로기 · 넘어진 동안에는 치지 않는다', not q, q[:5])
    idle, worst, at = 0, 0, None
    for x in rs:
        idle = 0 if x['pat'] or x['opn'] or x['bk'] or x['grg'] or x['down'] else idle + 1
        if idle > worst: worst, at = idle, (x['t'], x['ph'], x['mhp'])
    ck(f'{name}: 60틱 넘게 아무 일도 없는 때가 없다(p3_ready 는 38틱)', worst <= 60, (worst, at)); xs = [x for x in rs if x['pos']]; m = max(off(*x['pos']) for x in xs); ck(f'{name}: 몸이 걷는 반지름 안에 있다', m <= RING, round(m, 1)); run = {(D3['star']['tid'], t) for h in D3['star']['hits'][:5] for t in range(h - API3.STAR3['ticks'], h + 2)}; low = min((x['d'] for x in xs if not x['gone'] and not x['hold'] and (x['pat'], x['pt']) not in run), default=9)          # 별의 다섯 번은 그의 자리를 지나 달린다
    near = [x['t'] for x in xs if not x['gone'] and not x['hold'] and (x['pat'], x['pt']) not in run and x['d'] < API.BODY['rule'] - .1]; most = max((len([t for t in near if s <= t < s + 12]) for s in near), default=0)          # 아무 키나 누르는 손은 달려드는 그녀에게 마주 뛰어들기도 한다: 스치는 몇 틱 뒤에 밀려난다
    ck(f'{name}: {API.BODY["rule"]}칸보다 가까워지지 않는다' + ('' if free else '(마주 뛰어든 때의 다섯 틱까지, .9칸까지만)'), not near if free else low >= .9 and most <= 5, (round(low, 2), near[:8]))
    hp = [x['mhp'] for x in rs]; up = [(a, b_) for a, b_ in zip(hp, hp[1:]) if b_ > a]; ck(f'{name}: 라이덴의 체력은 줄기만 한다', not up, up[:4]); a = min((x['mhp'] for x in rs if not x['sld']), default=HP60); b2 = min((x['mhp'] for x in rs if x['ph'] == PH['p3']), default=HP60); ck(f'{name}: 장면 j 의 앞에는 35 %, 시계의 앞에는 10 % 아래로 내려가지 않는다', a >= HP35 and b2 >= HP10, (a, b2)); fl = [(x['lap'], x['mhp']) for x in rs if x['ph'] == PH['clock'] and x['mhp'] < (HP10 if not x['opn'] and x['lap'] < 2 else BOSS_HP * CLOCK['floor'][max(x['lap'], 1) - 1] // 100)]; ck(f'{name}: 시계의 체력은 바퀴의 바닥 아래로 내려가지 않는다', not fl, fl[:4]); n = sum(e.alive and 'rlk_mb_body' in e.tags for e in w.s.ents); ck(f'{name}: 라이덴의 몸은 하나다', n == (w.body is not None), n)
    stuck = max((len(list(g)) for _, g in groupby((x['pat'], x['pt']) for x in rs if x['pat'] and not x['hold'] and not 1 <= x['wt'] <= 5)), default=0); ck(f'{name}: 패턴의 시계가 멎지 않는다', stuck <= 3, stuck)
    if free:
        sq = [fam3(k) for k, _, h in seq3(rs) if k not in ('caught', *LAP3)]; i = sq.index('seal') if 'seal' in sq else len(sq); one_ = [k for k in sq[:i] if k != 'catch']; two = [k for k in sq[i + 1:] if k != 'catch']; low or ck(f'{name}: 처음은 {" ".join(FIRST3)}, 봉인이 풀린 뒤의 처음은 {" ".join(AFTER3)}', tuple(one_[:5]) == FIRST3[:len(one_[:5])] and tuple(two[:2]) == AFTER3[:len(two[:2])], sq); ck(f'{name}: 같은 것도, 멀리서 하는 둘도 잇달아 나오지 않는다(풀린 뒤의 처음 둘은 빼고)', not [1 for z in (one_, two) for a, c in zip(z, z[1:]) if a == c or a in FAR3 and c in FAR3 and (a, c) != AFTER3], sq)
    w.errors(name)


def ended(b, name):
    """셋째 빈틈 뒤: 끝나는 길을 다 지나고 나면 아무것도 남지 않는다"""
    w = b.w
    q = gone_to(w, 'h', PH['over'], HP1); ck(f'{name}: 셋째 빈틈 뒤에 장면 h 가 시작된다', not q, q)
    for _ in range(400):          # 장면은 건너뛴다
        if w.body is None: break
        w.tick(keys='s' if w.sc('#stT', 'st') >= 20 else '')
    w.run(3); ck(f'{name}: 장면 h 뒤에 싸움이 끝나고 아무것도 남지 않는다', w.body is None and not w.left() and not w.scheds() and not loose(w), (w.body is not None, w.left(), w.scheds()[:3])); w.errors(f'{name}: 끝나는 길')


# ===================================================================================================== 손마다
def one(name):
    qs = []
    for seed in (5, 12, 19, 26) if name == 'average' else (5, 12):
        b, q = fight(name, seed, limit=3600 if name == 'greedy' else 4200); qs.append(q); common(b, f'{name} {seed}'); q['T'] and ended(b, f'{name} {seed}')
        if name == 'perfect': ck(f'perfect {seed}: 하나도 맞지 않는다', b.loss == 0, [(KEY3.get(e['pat']), e['pt'], e['v'], e['src']) for e in b.ev if e['k'] == 'lose' and e['v']][:8]); ck(f'perfect {seed}: 봉인이 풀린 뒤의 한 번은 한 번, 바퀴는 셋이다', q['seq'].count('seal') == 1 and [k for k in q['seq'] if k in LAP3] == list(LAP3), q['seq'])
    T = [q['T'] for q in qs]; ok = all(T); mean = sum(T) / len(T) if ok else None
    if name == 'perfect': ck('perfect: 35 % 의 장면을 빼고 셋째 빈틈의 끝까지 85 ~ 115초', ok and 85 <= mean <= 115, T)
    if name == 'average': ck('average: 110 ~ 185초', ok and 110 <= mean <= 185, T)
    note(f'{name}: 끝까지 {T}초, 부분마다(35 % 까지 · 10 % 까지 · 시계) {[q["parts"] for q in qs]}, 잃은 체력(가득의 배) {[q["loss"] for q in qs]}, 처음 쓰러지는 때 {[q["dead"] for q in qs]}초, 바퀴 {[sum(k in LAP3 for k in q["seq"]) for q in qs]}')
    if name in ('fighter', 'dodger'): ck(f'{name}: 220초 안에 끝까지 간다', ok and max(T) <= 220, T)
    if name == 'greedy': note(f'greedy: 끝까지 {T}초, 처음 쓰러지는 때 {[q["dead"] for q in qs]}'); n = sum(q['seq'].count('catch') for q in qs), sum(q['seq'].count('caught') for q in qs); ck('greedy: 욕심내면 칼 잡는 손이 나오고 붙잡힌다', all(n), n)


def level(part):
    for name, seed in (('perfect', 5), ('average', 12)):
        b, q = fight(name, seed, LEVELS[part]); common(b, f'{name} {part}'); ck(f'{name} {part}: 끝까지 간다', q['T'] is not None, q['last'])
        if name == 'perfect': ck(f'perfect {part}: 하나도 맞지 않는다', b.loss == 0, [(KEY3.get(e['pat']), e['pt'], e['v'], e['src']) for e in b.ev if e['k'] == 'lose' and e['v']][:8])


# ===================================================================================================== 아무것도 안 하는 손 · 아무 키나 누르는 손
def idle():
    for hp, seed in ((None, 3), (LOW, 4)):
        b = Bot('perfect', seed); w = b.w
        if hp: w.ready(wait=2, n='low'); w.lock(False); b.t0, b.r0, b.e0 = w.s.t, len(w.rows), len(w.ev)
        for _ in range(3600): b.camera(); w.tick(); w.P('curHealth', HPMAX) if w.P('curHealth') < 110 else None
        b.rows, b.ev = w.rows[b.r0:], w.ev[b.e0:]; n = seq3(b.rows); common(b, f'서 있기만 한다({"봉인이 풀린 뒤" if hp else "처음부터"})', low=bool(hp)); ck('3분 동안 쉬지 않고 싸운다', len(n) >= 30 and w.sc('#ph') == PH['p3'], (len(n), w.sc('#ph'))); note(f'3분에 패턴 {len(n)}개: {dict(Counter(fam3(k) for k, _, _ in n))}')


def random_():
    for seed in [int(x) for x in ONLY] if ONLY else (1, 2):
        b = Bot('perfect', seed, lv=seed % 5); w = b.w; g = b.rng; w.s.cache.pop('rlk:player/hotbar/fill', None); far = 0; stuck = 0
        for i in range(3600):
            if b.over(): break
            r = w.rows[-1]; x = g.random(); kw = {}
            if x < .12: kw = dict(f=True)
            elif x < .16: kw = dict(q=True)
            elif x < .45: kw = dict(lc=True)
            elif x < .47: kw = dict(rc=True, slot=g.randrange(4))
            elif x < .475: kw = dict(keys='p', slot=g.randrange(4))
            if i % 200 == 0: [w.sc(o, 'sk', 32) for o in ('#be', '#bu')]
            if i % 40 == 0: far = g.choice((-.28, -WALK, -WALK, 0, WALK)); side = g.choice((-WALK, 0, 0, WALK))
            if w.body is not None and w.sc('#kd', 'sk') != 1: (w.walk if g.random() < .7 else w.strafe)(far if g.random() < .7 else side, cam=False)
            b.camera(); w.tick(**kw); w.P('curHealth', HPMAX) if w.P('curHealth') < 110 else None
        b.rows, b.ev = w.rows[b.r0:], w.ev[b.e0:]; q = b.sums(); common(b, f'아무 키나({seed}, {LV[seed % 5]})', free=False); note(f'아무 키나({seed}, {LV[seed % 5]}): {len(b.rows) / 20:.0f}초에 {q["last"]}, 끝까지 {q["T"]}초, {dict(q["n"])}')


# ===================================================================================================== 처음부터 끝까지
def whole():
    b = Bot('perfect', 5, whole=True).run(9000); w = b.w; rs = b.rows; at = {}; [at.setdefault(r['ph'], r['t']) for r in rs]; q = b.sums(); t0 = rs[0]['t']; say = lambda a, c: round((at[c] - at[a]) / 20, 1) if a in at and c in at else None          # noqa: E731
    note(f'처음부터 끝까지 {(rs[-1]["t"] - t0) / 20:.1f}초: 1페이즈 {say(PH["p1"], PH["scene"] if "scene" in PH else 3)} · 장면 c(건너뜀) {say(3, PH["p2"])} · 2페이즈 {say(PH["p2"], PH["out"])} · 장면 f(건너뜀) {say(PH["out"], PH["p3"])} · 3페이즈 {q["T"]} {q["parts"]}'); ck('처음부터 끝까지 간다', q['T'] is not None, (at, q['last'])); ck('하나도 맞지 않는다', b.loss == 0, [(ALL.get(e['pat'], (0, 0))[:2], e['pt'], e['v'], e['src']) for e in b.ev if e['k'] == 'lose' and e['v']][:8]); sq = [k for k, _, _ in seq3([r for r in rs if r['ph'] in FIGHT3])]; note(f'3페이즈의 차례: {" ".join(map(str, sq))}'); ck('페이즈의 차례', [p for p in at] == sorted(at, key=at.get) and [p for p in at if p not in (0, 3)] == [PH['p1'], PH['p2'], PH['out'], PH['p3'], PH['seal'], PH['clock'], PH['over']], at); w.errors('처음부터 끝까지')


def table():
    names = [a for a in ARGS if a in KINDS] or list(KINDS); lvs = [int(a[2:]) for a in ARGS if a.startswith('lv')] or list(LV)
    for lv in lvs:
        for name in names:
            qs = [Bot(name, seed, lv).run().sums() for seed in range(5, 5 + SEEDS)]; print(f'{LV[lv]:8s}{name:9s} 끝까지 {[q["T"] for q in qs]} 초, 부분마다 {[q["parts"] for q in qs]}, 잃은 체력 {[q["loss"] for q in qs]}, 처음 쓰러지는 때 {[q["dead"] for q in qs]}, 바퀴 {[sum(k in LAP3 for k in q["seq"]) for q in qs]}, 다 막아 낸 부분 {[q["perfect"] for q in qs]}/{[q["hits"] for q in qs]}', flush=True)


if TABLE: table(); sys.exit(0)
for part in PARTS: level(part) if part in LEVELS else one(part) if part in KINDS else {'random': random_}.get(part, globals().get(part))()
done()
