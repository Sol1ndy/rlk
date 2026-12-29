"""test_bots2.py: 라이덴의 AI 를 풀어 놓고 갑주를 입은 첫 틱부터 다섯째 북이 터질 때까지 싸우는 플레이어들. fighter 말고는 평타만 쓴다.

    python3 -B test_bots2.py <팩> [부분 …]                부분 = 손의 이름(보통 난이도) · easy · hard · extreme(그 난이도에서 perfect 와 average)
    python3 -B test_bots2.py <팩> table [씨앗의 수] [손 …] [lv0 …]        손 × 난이도의 표만 적는다(검사 없음)

perfect  표대로 누른다(늘 퍼펙트)          average  흩어짐 2.2틱, 10 % 는 못 누름          greedy  막지 않고 계속 벤다(욕심)          fighter  흩어짐 1.3틱, 4 %; 에너지가 차는 대로 베타 스킬(실드 브레이커부터)과 버스트를 쓴다
손의 값은 1페이즈의 test_bots.py 와 같다. 패턴은 난이도의 빠르기로 돈다(World2(pace=True)). 체력은 진짜로 줄고, 0 이 된 때를 적은 뒤 다시 채워 끝까지 본다."""
from collections import Counter
from lib2 import *  # noqa: F401,F403

TABLE = 'table' in ARGS
if TABLE: SEEDS = int((ARGS + ['2'])[ARGS.index('table') + 1]) if len(ARGS) > ARGS.index('table') + 1 and ARGS[ARGS.index('table') + 1].isdigit() else 2; PARTS = []
KINDS = {          # sd 누르는 때의 흩어짐 · miss 못 누름 · wrong 보라 별에 막기를 누름 · gap 다음 타까지 이만큼 남아야 벤다
    'perfect': dict(sd=0.0, miss=0.0, wrong=0.0, gap=12), 'average': dict(sd=2.2, miss=.10, wrong=.12, gap=18), 'greedy': dict(sd=0.0, miss=1.0, wrong=0.0, gap=0, mash=True), 'fighter': dict(sd=1.3, miss=.04, wrong=.02, gap=14, skill=True)}
LEVELS = {v: k for k, v in LV.items() if k != 1}
if not TABLE: PARTS, _ = parts((*KINDS, *LEVELS))


class Bot:
    def __init__(self, kind, seed=5, lv=1):
        self.w = w = World2(seed=seed, lv=lv, light=True, pace=True); self.k = KINDS[kind]; self.kind = kind; self.rng = random.Random(1000 + seed); self.plan, self.wave = {}, {}; self.pat = 0; self.pt0 = -1; self.n = 0; self.hp = HPMAX; self.deaths = []; self.loss = 0; self.keys = []; self.used = Counter()
        w.to2(0); w.place(9.0); w.heal(); w.lock(False); [w.sc(o, 'sk', 0) for o in ('#be', '#bu')]; self.t0, self.r0, self.e0 = w.s.t, len(w.rows), len(w.ev); self.ends = []
        if self.k.get('skill'): w.s.cache.pop('rlk:player/hotbar/fill', None)          # 칸을 옮겨 다니는 손에는 단축 바의 아이템이 있어야 한다

    def lead(self): return 1 if self.k['sd'] == 0 else max(-3, min(11, round(self.rng.gauss(2.0, self.k['sd']))))

    def new_plan(self, key):
        d, p, k = D2[key], {}, self.k
        for h, kd in zip(d['hits'], d['kind']):
            if self.rng.random() < k['miss']: continue
            p[h - self.lead()] = 'F' if kd == 'F' or self.rng.random() < k['wrong'] else 'S'
        return p

    def flying(self, pt, key):
        """날아오는 창과 퍼지는 고리: 창은 떠난 틱에, 고리는 자루 끝이 물에 닿기 3틱 앞(보라 별 뒤)부터 언제 닿을지 어림해 누를 틱을 정한다. 완벽한 손은 닿기 두 틱 앞, 고리는 한 틱 앞이다(닷지의 걸음과 라이덴의 걸음에 닿는 때가 한 틱 바뀔 수 있고, 극한의 창은 0 ~ 2틱 앞이다)"""
        d, w, k = D2[key], self.w, self.k; r = w.rows[-1]; lead = self.lead if k['sd'] else lambda: 2; past = lambda t: self.pt0 < t <= pt          # noqa: E731
        for t in d['throw']:
            if past(t + 1) and self.rng.random() >= k['miss']: self.plan[t + round((r['d'] - .6) / API2.SHOTS2['spears']['speed']) - lead()] = 'F'
        for t in d['rings']:
            if past(t - 3) and self.rng.random() >= k['miss']: self.wave[t] = (lead() if k['sd'] else 1, 'F' if self.rng.random() < k['wrong'] else 'S')
        for t, (n, a) in list(self.wave.items()):          # 고리가 발밑에 오는 때는 걷는 동안 바뀌므로 틱마다 다시 어림한다
            if pt >= t + (meets(abs(r['d'] - API2.RINGS2['rings']['at'][2])) or 0) - n: self.plan[pt] = a; del self.wave[t]

    def camera(self):
        """사람의 카메라: 보이는 라이덴 쪽으로 늦게 돈다"""
        w = self.w; b, p = w.body, w.av
        if b is None: return
        if w.vis: self.want = yaw_to((p.pos[0], p.pos[2]), (b.pos[0], b.pos[2]))
        e = wrap(getattr(self, 'want', w.pl.rot[0]) - w.pl.rot[0]); w.pl.rot = [w.pl.rot[0] + max(-22, min(22, e * .45)), 0.0]; w.face(cam=False)

    def step(self):
        w, k = self.w, self.k; s = w.s; tid, pt = w.sc('#pat'), w.sc('#pt') + 1; key = KEY2.get(tid); r = w.rows[-1]; self.n += 1; dk0 = r['dk']
        if tid != self.pat or (tid and pt < self.pt0): self.pt0 = -1; self.pat = tid; self.plan = self.new_plan(key) if key else {}; self.wave = {}
        if key: self.flying(pt, key)
        self.pt0 = pt; act = due(self.plan, pt) if key else None
        if act and (s.sc('#btHold', 'cb') == 1 or w.standing()): self.plan[pt] = act; act = None
        opened = r['opn'] > 0; free = tid == 0 and r['bk'] == 0; d2 = D2.get(key, {}); nxt = min([h - pt for h in (*d2.get('hits', ()), *(t + 4 for t in d2.get('throw', ())), *(t + 3 for t in d2.get('rings', ()))) if h >= pt], default=99) if key else 99
        lc = self.n % 3 == 0 and act is None and r['vis'] and (bool(k.get('mash')) or opened or free or nxt >= k['gap'])
        if w.body is not None and w.sc('#kd', 'sk') != 1 and r['vis'] and (r['d'] or 9) > 2.6 and (free or opened or k.get('mash') or nxt >= k['gap'] or r['d'] > 5.0) and key not in ('spears',): w.walk(-WALK, keep=2.4, cam=False)
        self.camera(); n0 = len(w.ev); more = self.skill(r, nxt, opened or free) if k.get('skill') and act is None else {}; r = w.tick(f=act == 'F', q=act == 'S', lc=lc and not more, **more)
        for e in w.ev[n0:]:
            if e['k'] == 'lose' and e['v'] > 0: self.loss += e['v']; self.hp -= e['v']
        if self.hp <= 0: self.deaths.append((s.t - self.t0) / 20); self.hp = HPMAX
        if w.P('curHealth') < 110: w.P('curHealth', HPMAX)
        if w.sc('#dk') > dk0: self.ends.append(s.t)

    def skill(self, r, nxt, safe):
        """스킬의 키: 버스트가 차면 그것을, 아니면 베타 스킬을 돌아가며. 실드를 깎는 셋째부터 쓴다"""
        w = self.w
        if self.keys: return self.keys.pop(0)
        if w.sc('#id', 'sk') or w.sc('#rq', 'sk') or not r['vis'] or r['inv'] or not r['d'] or r['d'] > 3.2 or not (safe or nxt >= 20): return {}
        if w.sc('#bu', 'sk') >= 16: self.used['burst'] += 1; self.keys = [dict(keys='p'), dict(keys='p', slot=3), dict(keys='p')]; return dict(keys='p', slot=0)
        if w.sc('#be', 'sk') >= w.sc('#cost', 'sk'): n = (2 + self.used['beta']) % 4; self.used['beta'] += 1; return dict(rc=True, slot=n)
        return {}

    def run(self, limit=3000):
        for _ in range(limit):
            if self.w.body is None or self.w.sc('#ph') != PH['p2'] or len(self.ends) >= 5: break
            self.step()
        self.rows = self.w.rows[self.r0:]; self.ev = self.w.ev[self.e0:]; return self

    # ---------------------------------------------------------------- 셈
    def sums(self):
        rs = self.rows; n = max(1, len(rs)); share = lambda f: round(100 * sum(map(f, rs)) / n); seq, last, was = [], (0, 99), None          # noqa: E731
        for r in rs:
            if r['pat'] and (r['pat'] != last[0] or r['pt'] < last[1]): seq.append(KEY2.get(r['pat'], str(r['pat'])))
            elif was and not r['pat'] and not was['pat'] and r['dk'] == was['dk'] and r['fo'] == was['fo'] + 1: seq.append(ORDER[was['fo']])          # 시작한 바로 그 틱에 베타 스킬이 끊은 패턴: 줄에는 남지 않는다
            last, was = (r['pat'], r['pt']), r
        at = [self.t0, *self.ends]; T = (self.ends[4] - self.t0) / 20 if len(self.ends) >= 5 else None; j = [e for e in self.ev if e['k'] == 'judge']
        return dict(T=T, drums=[round((b - a) / 20, 1) for a, b in zip(at, at[1:])], tries=[sum(x == f'drum{i}' for x in seq) for i in range(1, 6)], loss=round(self.loss / HPMAX, 2), dead=self.deaths[:1] and round(self.deaths[0], 1) or None, deaths=len(self.deaths), seq=seq, hits=len(j), perfect=sum(e['parT'] == 3 for e in j), dodged=sum(e['parT'] != 3 and bool(e['dodged']) for e in j),
                    pat=share(lambda r: r['pat'] > 0), opened=share(lambda r: r['opn'] > 0), rest=share(lambda r: r['pat'] == 0 and r['opn'] == 0 and r['bk'] == 0), chips=sum(e['k'] == 'dealt' for e in self.ev), stuck=(rs[-1]['dk'], rs[-1]['dp'], rs[-1]['dch']), used=dict(self.used), secs=n / 20)


def line_of(name, lv, q): return f'{name:8s} {LV[lv]:7s} 다섯 북까지 {q["T"] if q["T"] else "못 감(" + str(q["secs"]) + "초에 북 " + str(q["stuck"][0]) + ", " + str(q["stuck"][1]) + ")":>5} 초 · 북마다 {q["drums"]} · 마디를 친 수 {q["tries"]} · 잃은 체력 {q["loss"]:.2f}번 몫 · 처음 쓰러지는 때 {q["dead"] or "-"}({q["deaths"]}번) · 타 {q["hits"]}: 퍼펙트 {q["perfect"]} · 닷지 {q["dodged"]} · 덜 막거나 맞음 {q["hits"] - q["perfect"] - q["dodged"]} · 때린 수 {q["chips"]} · 패턴 {q["pat"]} % · 빈틈과 휘청 {q["opened"]} % · 쉼 {q["rest"]} %' + (f' · 스킬 {q["used"]}' if q['used'] else '')
def fight(name, seed, lv=1, limit=3000): b = Bot(name, seed, lv).run(limit); q = b.sums(); note(line_of(name, lv, q)); note('   ' + ' '.join(q['seq'])); return b, q


def common(b, q, name):
    w = b.w; rs = b.rows; f = [k for k in q['seq'] if k in FILL]; ck(f'{name}: 체력 · 균형은 움직이지 않는다', all((r['mhp'], r['bal'], r['grg'], r['down']) == (FLOOR, 0, 0, 0) for r in rs), next(({k: r[k] for k in ('t', 'mhp', 'bal', 'grg', 'down')} for r in rs if (r['mhp'], r['bal'], r['grg'], r['down']) != (FLOOR, 0, 0, 0)), None))
    ck(f'{name}: 차례 - 처음은 {ORDER[0]}, 마디와 다른 패턴이 번갈아, 같은 것이 잇달아 나오지 않는다', q['seq'][:1] == [ORDER[0]] and not [1 for a, c in zip(q['seq'], q['seq'][1:]) if a in DRUM and c in DRUM] and not [a for a, c in zip(f, f[1:]) if a == c], q['seq'][:14]); hit = [e for e in b.ev if e['k'] == 'judge' and e['src'] == 'body']; late = [(KEY2.get(e['pat'], e['pat']), e['pt']) for e in hit if e['pat'] not in KEY2 or e['pt'] not in D2[KEY2[e['pat']]]['hits']]; ck(f'{name}: 모든 타격이 표의 틱에 있다', not late, late[:6])
    by = {r['t']: r for r in rs}; q2 = [(e['t'], e['pt']) for e in b.ev if e['k'] == 'judge' and (lambda x: x and x['opn'] > 1)(by.get(e['t'] - 1))]; ck(f'{name}: 빈틈 · 터진 뒤에는 치지 않는다', not q2, q2[:5]); idle, worst = 0, 0
    for x in rs: idle = 0 if x['pat'] or x['opn'] or x['bk'] else idle + 1; worst = max(worst, idle)
    ck(f'{name}: 40틱 넘게 아무 일도 없는 때가 없다', worst <= 40, worst); m = max(off(*x['pos']) for x in rs if x['pos']); ck(f'{name}: 몸이 걷는 반지름 안에 있다', m <= RING, round(m, 1)); low = min((x['d'] for x in rs if x['d'] and not x['gone'] and not x['hold']), default=9); ck(f'{name}: {API2.BODY_RULE}칸보다 가까워지지 않는다(제 걸음으로 파고든 틱에만 0.1칸까지, 세계가 멎은 틱은 뺀다)', low >= API2.BODY_RULE - .1, round(low, 2)); w.errors(name)


def one(name):
    qs = []
    for seed in (5, 12):
        b, q = fight(name, seed, limit=2000 if name == 'greedy' else 3000); qs.append(q); common(b, q, f'{name} {seed}')
        if name == 'perfect': ck(f'perfect {seed}: 하나도 맞지 않는다', b.loss == 0, [(KEY2.get(e['pat']), e['pt'], e['v'], e['src']) for e in b.ev if e['k'] == 'lose' and e['v']][:8]); ck(f'perfect {seed}: 처음의 차례대로 한 번씩', q['seq'] == list(ORDER)[:len(q['seq'])] or not [1 for k in DRUM if q['seq'].count(k) > 1], q['seq'])
    T = [q['T'] for q in qs]; ok = all(T); mean = sum(T) / len(T) if ok else None
    if name == 'perfect': ck('perfect: 다섯 북까지 1분쯤(50 ~ 72)', ok and 50 <= mean <= 72, T)
    if name == 'average': ck('average: 65 ~ 100초(55 ~ 110)', ok and 55 <= mean <= 110, T)
    if name == 'greedy': ck(f'greedy: 때리기만 해서는 북이 터지지 않는다({HALF}에 멎는다)', all(q['stuck'] == (0, HALF, HALF) for q in qs), [q['stuck'] for q in qs])


def level(part):
    for name, seed in (('perfect', 5), ('average', 12)):
        b, q = fight(name, seed, LEVELS[part]); common(b, q, f'{name} {part}'); ck(f'{name} {part}: 다섯 북을 다 찢는다', q['T'] is not None, q['stuck'])
        if name == 'perfect': ck(f'perfect {part}: 하나도 맞지 않는다', b.loss == 0, [(KEY2.get(e['pat']), e['pt'], e['v'], e['src']) for e in b.ev if e['k'] == 'lose' and e['v']][:8])


def table():
    names = [a for a in ARGS if a in KINDS] or list(KINDS); lvs = [int(a[2:]) for a in ARGS if a.startswith('lv')] or list(LV)
    for lv in lvs:
        for name in names:
            qs = [Bot(name, seed, lv).run().sums() for seed in range(5, 5 + SEEDS)]; T = [q['T'] for q in qs]; print(f'{LV[lv]:8s}{name:9s} 다섯 북까지 {T} 초, 북마다 {[q["drums"] for q in qs]}, 잃은 체력 {[q["loss"] for q in qs]}, 처음 쓰러지는 때 {[q["dead"] for q in qs]}, 마디 {[q["tries"] for q in qs]}', flush=True)


if TABLE: table(); sys.exit(0)
for part in PARTS: level(part) if part in LEVELS else one(part)
done()
