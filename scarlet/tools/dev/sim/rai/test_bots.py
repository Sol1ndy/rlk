"""test_bots.py: 라이덴의 AI 를 풀어 놓고 60 % 까지 싸우는 플레이어들. fighter 말고는 평타만 쓴다.

    python3 -B test_bots.py <팩> [부분 …]                부분 = 손의 이름(보통 난이도) · easy · hard · extreme(그 난이도에서 perfect 와 average)
    python3 -B test_bots.py <팩> table [씨앗의 수] [손 …] [lv0 …]        손 × 난이도의 표만 적는다(검사 없음). 한 싸움에 셈 4초쯤

perfect  표대로 누른다(늘 퍼펙트)          good     흩어짐 1.3틱, 4 % 는 못 누름          average  흩어짐 2.2틱, 10 %          weak  흩어짐 3.2틱, 28 %
walker   average 의 손으로 쉬지 않고 옆으로 · 뒤로 걷는다          greedy  막지 않고 계속 벤다(욕심)
fighter  good 의 손에 스킬까지: 에너지 0 에서 시작해, 차는 대로 베타 스킬과 버스트(템페스트)를 그녀가 닿는 데 있을 때 쓴다

패턴은 난이도의 빠르기로 돈다(World(pace=True)). 손은 타격 2틱 앞을 노린다. 카메라는 라이덴을 늦게 따라 돈다. 체력은 진짜로 줄고, 0 이 된 때를 적은 뒤 다시 채워 싸움을 끝까지 본다."""
from collections import Counter
from lib import *  # noqa: F401,F403

TABLE = 'table' in ARGS
if TABLE: SEEDS = int((ARGS + ['2'])[ARGS.index('table') + 1]) if len(ARGS) > ARGS.index('table') + 1 else 2; PARTS = []
KINDS = {          # sd 누르는 때의 흩어짐 · miss 못 누름 · wrong 보라 별에 막기를 누름 · gap 다음 타까지 이만큼 남아야 벤다 · walk 도는 동안 걷는다
    'perfect': dict(sd=0.0, miss=0.0, wrong=0.0, gap=12), 'good': dict(sd=1.3, miss=.04, wrong=.02, gap=14), 'average': dict(sd=2.2, miss=.10, wrong=.12, gap=18), 'weak': dict(sd=3.2, miss=.28, wrong=.25, gap=24),
    'walker': dict(sd=2.2, miss=.10, wrong=.12, gap=18, walk=True), 'greedy': dict(sd=0.0, miss=1.0, wrong=0.0, gap=0, mash=True), 'fighter': dict(sd=1.3, miss=.04, wrong=.02, gap=14, skill=True)}
LEVELS = {v: k for k, v in LV.items() if k != 1}
if not TABLE: PARTS, _ = parts((*KINDS, *LEVELS))
NEED = BOSS_HP - FLOOR


class Bot:
    def __init__(self, kind, seed=5, lv=1):
        self.w = w = World(seed=seed, lock=False, lv=lv, light=True, pace=True); self.k = KINDS[kind]; self.kind = kind; self.rng = random.Random(1000 + seed); self.plan = {}; self.pat = 0; self.pt0 = -1; self.n = 0; self.t0 = w.s.t; self.hp = HPMAX; self.deaths = []; self.loss = 0; self.floor = None; self.side = 1; self.thrown = set(); self.r0 = len(w.rows); self.e0 = len(w.ev); self.press = Counter(); self.used = Counter(); self.keys = []; w.heal(); [w.sc(o, 'sk', 0) for o in ('#be', '#bu')]
        if self.k.get('skill'): w.s.cache.pop('rlk:player/hotbar/fill', None)          # 칸을 옮겨 다니는 손에는 단축 바의 아이템이 있어야 한다

    def lead(self): return 1 if self.k['sd'] == 0 else max(-3, min(11, round(self.rng.gauss(2.0, self.k['sd']))))

    def new_plan(self, key):
        d, p, k = D[key], {}, self.k
        for h, kd in zip(d['hits'], d['kind']):
            if self.rng.random() < k['miss']: continue
            p[h - self.lead()] = 'F' if kd == 'F' or self.rng.random() < k['wrong'] else 'S'
        return p

    def past(self, pt, t): return self.pt0 < t <= pt          # 이번 틱에 이르렀다(한 틱에 두 걸음을 디디기도 한다)

    def flying(self, pt, key):
        """날아오는 것: 창이 떠난 틱에 닿을 때를 어림해 누를 틱을 정한다. 완벽한 손은 닿기 두 틱 앞이다(한 틱에 두 걸음을 디딜 때는 판정이 생긴 틱에 바로 닿아, 판정을 보고 누르면 늦는다)"""
        d, w, k = D[key], self.w, self.k; lead = self.lead if k['sd'] else lambda: 2
        if d['shots']:
            for i in range(d['shots']['n']):
                if self.past(pt, API.ev(API.PAT[key].clip, f't{i + 1}') + 1) and self.rng.random() >= k['miss']: r = w.rows[-1]; self.plan[pt + round((r['d'] - .6) / d['shots']['speed']) - lead()] = 'F'
        if d['lines']:
            for e, fan in d['lines']['fan'].items():
                if self.past(pt, API.ev(API.PAT[key].clip, e) + 1) and 0 in fan and self.rng.random() >= k['miss']: r = w.rows[-1]; self.plan[pt + round((r['d'] - d['lines']['from']) / d['lines']['speed']) - lead()] = 'S'

    def camera(self):
        """사람의 카메라: 보이는 라이덴 쪽으로 늦게 돈다"""
        w = self.w; b, p = w.body, w.av
        if b is None: return
        if w.vis: self.want = yaw_to((p.pos[0], p.pos[2]), (b.pos[0], b.pos[2]))
        e = wrap(getattr(self, 'want', w.pl.rot[0]) - w.pl.rot[0]); w.pl.rot = [w.pl.rot[0] + max(-22, min(22, e * .45)), 0.0]; w.face(cam=False)

    def step(self):
        w, k = self.w, self.k; s = w.s; tid, pt = w.sc('#pat'), w.sc('#pt') + 1; key = KEY_OF.get(tid); r = w.rows[-1] if w.rows else w.state(); self.n += 1
        if tid != self.pat or (tid and pt < self.pt0): self.pt0 = -1; self.pat = tid; self.plan = self.new_plan(key) if key else {}; self.side = self.rng.choice((-1, 1))
        if key: self.flying(pt, key)
        self.pt0 = pt; act = due(self.plan, pt) if key else None
        if k['sd'] == 0 and not k.get('mash') and w.coming('proj'): act = 'F' if key != 'wave' and not (r['last'] == D['wave']['tid'] and not key) else 'S'
        if s.sc('#btHold', 'cb') == 1 and act: self.plan[pt] = act; act = None
        opened = r['opn'] > 0 or r['grg'] > 0 or r['down'] > 0; free = tid == 0 and r['bk'] == 0; nxt = min([h - pt for h in D[key]['hits'] if h >= pt] + ([API.ev(API.PAT[key].clip, 't1') - pt] if D[key]['shots'] and pt < API.ev(API.PAT[key].clip, 't3') + 8 else []), default=99) if key else 99
        lc = self.n % 3 == 0 and act is None and r['vis'] and (bool(k.get('mash')) or opened or free or nxt >= k['gap'])
        if w.body is not None:
            d = r['d'] or 9.0; busy = s.sc('#kd', 'sk') == 1
            if busy: pass
            elif k.get('walk') and key and not opened: (w.walk if self.n // 25 % 3 == 2 and off(w.av.pos[0], w.av.pos[2]) < RING - 3 else w.strafe)(WALK * (self.side if self.n // 25 % 3 != 2 else 1), cam=False)
            elif r['vis'] and d > 2.4 and (free or opened or k.get('mash') or (d > 4.0 and key not in ('pass', 'wave'))): w.walk(-WALK, keep=2.3, cam=False)
        self.camera(); n0 = len(w.ev); self.press[act] += 1; more = self.skill(r, nxt, opened or free) if k.get('skill') and act is None else {}; r = w.tick(f=act == 'F', q=act == 'S', lc=lc and not more, **more)
        for e in w.ev[n0:]:
            if e['k'] == 'lose' and e['v'] > 0: self.loss += e['v']; self.hp -= e['v']
        if self.hp <= 0: self.deaths.append((s.t - self.t0) / 20); self.hp = HPMAX
        if w.P('curHealth') < 110: w.P('curHealth', HPMAX)

    def skill(self, r, nxt, safe):
        """스킬의 키: 버스트(왼쪽 Alt 를 누른 채 숫자 4)가 차면 그것을, 아니면 베타 스킬(우클릭 + 숫자)을 돌아가며"""
        w = self.w
        if self.keys: return self.keys.pop(0)
        if w.sc('#id', 'sk') or w.sc('#rq', 'sk') or not r['vis'] or r['inv'] or not r['d'] or r['d'] > 3.0 or not (safe or nxt >= 20): return {}
        if w.sc('#bu', 'sk') >= 16: self.used['burst'] += 1; self.keys = [dict(keys='p'), dict(keys='p', slot=3), dict(keys='p')]; return dict(keys='p', slot=0)
        if w.sc('#be', 'sk') >= w.sc('#cost', 'sk'): n = self.used['beta'] % 4; self.used['beta'] += 1; return dict(rc=True, slot=n)
        return {}

    def run(self, limit=2600):
        for _ in range(limit):
            if self.w.sc('#ph') != API.PH['p1'] or self.w.body is None: self.floor = (self.w.s.t - self.t0) / 20; break
            self.step()
        self.rows = self.w.rows[self.r0:]; self.ev = self.w.ev[self.e0:]; return self

    # ---------------------------------------------------------------- 셈
    def sums(self):
        rs = [r for r in self.rows if r['ph'] == API.PH['p1']]; n = max(1, len(rs)); sp = spans(self.w, self.rows); c = Counter(fam(x[0]) for x in sp); T = self.floor or n / 20
        def runs(f): return sum(1 for a, b in zip([None] + rs, rs) if f(b) and not (a and f(a)))
        share = lambda f: round(100 * sum(map(f, rs)) / n)          # noqa: E731
        j = [e for e in self.ev if e['k'] == 'judge']
        return dict(T=self.floor, loss=round(self.loss / HPMAX, 2), per=round(self.loss / HPMAX / T * 60, 2), dead=self.deaths[:1] and round(self.deaths[0], 1) or None, deaths=len(self.deaths), grg=runs(lambda r: r['grg'] > 0), grg_at=[round((b['t'] - self.t0) / 20) for a, b in zip(rs, rs[1:]) if b['grg'] and not a['grg']], opens=runs(lambda r: r['opn'] > 0), pats=len(sp), n=c, seq=[x[0] for x in sp], hits=len(j), perfect=sum(e['parT'] == 3 or e['pdg'] == 1 for e in j),
                    hidden=share(lambda r: r['gone'] == 1), opened=share(lambda r: r['opn'] > 0), groggy=share(lambda r: r['grg'] > 0), rest=share(lambda r: r['pat'] == 0 and r['bk'] == 0 and r['opn'] == 0 and r['grg'] == 0 and r['down'] == 0), pat=share(lambda r: r['pat'] > 0), dealt=sum(e['v'] for e in self.ev if e['k'] == 'dealt'),
                    dps_open=round(sum(e['v'] for e in self.ev if e['k'] == 'dealt' and (e['opn'] or e['grg'])) / max(1, NEED) * 100))


def line_of(name, lv, q): return f'{name:8s} {LV[lv]:7s} 60 %까지 {q["T"] or "못 감":>5} 초 · 잃은 체력 {q["loss"]:.2f}번 몫(1분에 {q["per"]:.2f}) · 처음 쓰러지는 때 {q["dead"] or "-"} · 그로기 {q["grg"]} · 빈틈 {q["opens"]} · 패턴 {q["pats"]} · 감춰짐 {q["hidden"]} % · 빈틈 {q["opened"]} % · 그로기 {q["groggy"]} % · 쉼 {q["rest"]} % · 패턴 {q["pat"]} %'


def fight(name, seed, lv=1): b = Bot(name, seed, lv).run(); q = b.sums(); note(line_of(name, lv, q)); note('   ' + ' '.join(q['seq']) + '  | ' + ' '.join(f'{k} {v}' for k, v in q['n'].most_common())); return b, q


def common(b, q, name):
    w = b.w; legal(q['seq'], name, first=q['pats'] >= len(API.FIRST) + 1); log = blink_log(b.rows, b.ev); bad = [(x['spot'], y) for x in log for y in x['faults']]; ck(f'{name}: 순간이동 {len(log)}번이 약속대로 감춰지고 나타난다', not bad, (len(bad), bad[:4]))
    r = {x['t']: x for x in b.rows}; hit = [e for e in b.ev if e['k'] == 'judge' and e['src'] == 'body']; late = [(KEY_OF.get(e['pat'], e['pat']), e['pt']) for e in hit if e['pat'] not in KEY_OF or e['pt'] not in D[KEY_OF[e['pat']]]['hits']]; ck(f'{name}: 모든 타격이 표의 틱에 있다', not late, late[:6])
    q2 = [e['pt'] for e in b.ev if e['k'] == 'judge' and (lambda x: x and (x['opn'] > 0 or x['grg'] > 1))(r.get(e['t'] - 1)) and e['src'] == 'body']; ck(f'{name}: 빈틈 · 그로기 동안에는 치지 않는다', not q2, q2[:5])
    idle, worst = 0, 0
    for x in b.rows: idle = 0 if x['pat'] or x['opn'] or x['grg'] or x['down'] or x['bk'] else idle + 1; worst = max(worst, idle)
    ck(f'{name}: 40틱 넘게 아무 일도 없는 때가 없다', worst <= 40, worst); m = max(off(*x['pos']) for x in b.rows if x['pos']); ck(f'{name}: 몸이 걷는 반지름 안에 있다', m <= RING, round(m, 1)); w.errors(name)


def one(name):
    qs = []
    for seed in (5, 12):
        b, q = fight(name, seed); qs.append(q); common(b, q, f'{name} {seed}')
        if name == 'perfect': ck(f'perfect {seed}: 하나도 맞지 않는다', b.loss == 0, [(KEY_OF.get(e['pat']), e['pt'], e['v'], e['src']) for e in b.ev if e['k'] == 'lose' and e['v']][:8])
    T = [q['T'] for q in qs]; ok = all(T); mean = sum(T) / len(T) if ok else None
    if name == 'perfect': ck('perfect: 60 % 까지 45초쯤(38 ~ 54)', ok and 38 <= mean <= 54, T); ck('perfect: 그로기는 25초에 한 번까지', all(b - a >= 25 for q in qs for a, b in zip(q['grg_at'], q['grg_at'][1:])), [q['grg_at'] for q in qs])
    if name == 'average': ck('average: 60 ~ 75초(55 ~ 82)', ok and 55 <= mean <= 82, T)
    if name == 'weak': ck('weak: 보통 난이도에서 30초 넘게 버틴다', all(q['dead'] is None or q['dead'] >= 30 for q in qs), [q['dead'] for q in qs])
    if name == 'greedy': n = sum(q['n']['turn'] for q in qs); ck('greedy: 욕심내면 흘려내기가 나온다', n >= 1, n)


def level(part):
    for name, seed in (('perfect', 5), ('average', 12)):
        b, q = fight(name, seed, LEVELS[part]); common(b, q, f'{name} {part}')
        if name == 'perfect': ck(f'perfect {part}: 하나도 맞지 않는다', b.loss == 0, [(KEY_OF.get(e['pat']), e['pt'], e['v'], e['src']) for e in b.ev if e['k'] == 'lose' and e['v']][:8])


def table():
    names = [a for a in ARGS if a in KINDS] or list(KINDS); lvs = [int(a[2:]) for a in ARGS if a.startswith('lv')] or list(LV)
    for lv in lvs:
        for name in names:
            qs = []
            for seed in range(SEEDS): q = Bot(name, 5 + 7 * seed, lv).run().sums(); qs.append(q); note(line_of(name, lv, q)); note('   ' + ' '.join(q['seq']))
            avg = lambda k: sum(q[k] or 0 for q in qs) / len(qs); done_ = [q['T'] for q in qs if q['T']]; dead = [q['dead'] for q in qs if q['dead']]; c = sum((q['n'] for q in qs), Counter())          # noqa: E731
            print(f'표 | {name} | {LV[lv]} | {sum(done_) / len(done_) if done_ else 0:.0f} 초 ({len(done_)}/{len(qs)}) | {avg("loss"):.2f} | {avg("per"):.2f} | {f"{sum(dead) / len(dead):.0f} 초 ({len(dead)}/{len(qs)})" if dead else "-"} | {avg("grg"):.1f} | {avg("opens"):.1f} | {avg("pats"):.1f} | {avg("hidden"):.0f} | {avg("opened"):.0f} | {avg("groggy"):.0f} | {avg("rest"):.0f} | {avg("pat"):.0f} | {avg("dps_open"):.0f} | ' + ' '.join(f'{k} {v / len(qs):.1f}' for k, v in c.most_common()), flush=True)


if TABLE: table(); sys.exit(0)
for part in PARTS: level(part) if part in LEVELS else one(part)
done()
