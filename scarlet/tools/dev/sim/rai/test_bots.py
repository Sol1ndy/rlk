"""test_bots.py <팩> [perfect average greedy far pick]: AI 를 풀어 놓고 90초(1,800틱)씩 싸우는 세 플레이어와, 멀리 있는 플레이어, 고르기의 규칙.
perfect 표대로 막고 피하고 빈틈 · 쉬는 때 · 쉬는 박에 벤다 · average 사람 같은 손(누르는 때의 흩어짐 2.2틱, 열에 하나는 못 누름) · greedy 막지 않고 계속 벤다.
바닥(60 %)에 닿는 때는 넣은 피해의 합 1,480 으로 재고, 싸움을 이어 보려고 라이덴의 체력은 되돌린다(바닥 자체는 test_cut 이 본다).
스킬은 쓰지 않는다: 시간은 평타만으로 잰 값이다."""
import random
from collections import Counter
from lib import *  # noqa: F401,F403
PARTS = parts(('perfect', 'average', 'greedy', 'far', 'pick'))
TICKS = 1800; NEED = BOSS_HP - FLOOR


class Bot:
    def __init__(self, kind, seed=5):
        self.w = World(seed=seed, lock=False); self.kind = kind; self.rng = random.Random(1000 + seed); self.plan = {}; self.pat = 0; self.down = 0; self.loss = 0; self.dealt = 0; self.floor = None; self.t0 = self.w.s.t; self.k = 0; self.dist = 2.5; self.grd = 0

    def new_plan(self, key):
        d = D[key]; p = {}
        for h, kd in zip(d['hits'], d['kind']):
            if self.kind == 'perfect': p[h - 1] = 'F' if kd == 'F' else 'S'
            elif self.kind == 'average':
                if self.rng.random() < .1: continue
                e = round(self.rng.gauss(2.0, 2.2)); p[h - max(-1, e)] = 'F' if kd == 'F' or self.rng.random() < .15 else 'S'          # 2틱 앞을 노리고 흩어진다
        return p

    def step(self):
        w = self.w; s = w.s; tid, pt = w.sc('#pat'), w.sc('#pt') + 1; key = KEY_OF.get(tid)
        if tid != self.pat or (tid and pt == 1): self.pat, self.plan = tid, self.new_plan(key) if key else {}; self.cuts = 0
        r = w.rows[-1] if w.rows else w.state(); act = self.plan.pop(pt, None) if key else None
        if s.sc('#btHold', 'cb') == 1 and act: self.plan[pt] = act; act = None
        free = tid == 0 and r['ph'] == 1; opened = r['opn'] > 0 or r['grg'] > 0; nxt = min([h - pt for h in D[key]['hits'] if h >= pt], default=99) if key else 99
        self.k += 1; lc = False
        if self.kind == 'greedy': lc = self.k % 3 == 0
        elif opened or free: lc = self.k % 3 == 0
        elif key and nxt >= (16 if self.kind == 'perfect' else 18) and pt > 3 and self.cuts < 2: lc = self.k % 7 == 0; self.cuts += lc          # 쉬는 박에 두 번까지
        b, p = w.body, w.pl
        if b is not None:
            d = math.hypot(b.pos[0] - p.pos[0], b.pos[2] - p.pos[2])
            if (free or opened or d > 4.5) and d > self.dist and s.sc('#kd', 'sk') != 1: w.walk(-WALK, keep=max(1.6, self.dist - .1))
            else: w.face()
        n0 = len(w.ev); r = w.tick(f=act == 'F', q=act == 'S', lc=lc)
        for e in w.ev[n0:]:
            if e['k'] == 'lose': self.loss += e['v']
            if e['k'] == 'dealt': self.dealt += e['v']
        if self.floor is None and self.dealt >= NEED: self.floor = (s.t - self.t0) / 20
        if w.body is not None: w.B('mhpC', BOSS_HP) if w.B('mhpC') < BOSS_HP - 700 else None
        if w.P('curHealth') < 90: self.down += 1; w.P('curHealth', HPMAX)

    def run(self, n=TICKS):
        for _ in range(n): self.step()
        return self


def spans(w):
    """돈 패턴들 [(이름, 처음 서버 틱, 끝난 서버 틱, 처음의 거리)]"""
    out, cur = [], None
    for r in w.rows:
        if cur and (r['pat'] != cur[0] or r['pt'] < cur[4]): out.append((KEY_OF.get(cur[0], cur[0]), cur[1], cur[2], cur[3])); cur = None
        if r['pat']:
            if cur is None: cur = [r['pat'], r['t'], r['t'], r['d'], r['pt']]
            cur[2], cur[4] = r['t'], r['pt']
    if cur: out.append((KEY_OF.get(cur[0], cur[0]), cur[1], cur[2], cur[3]))
    return out


def rules(w, sp, name, first=True):
    ks = [x[0] for x in sp]; fam = [FAM.get(k, k) for k in ks]
    if first: base = [f for f in fam if f not in ('block', 'drag')][:6]; ck(f'{name}: 처음 여섯의 차례 1 → 2 → 6 → 3 → 4 → 5', base == ['step', 'back', 'ankle', 'long', 'wheel', 'fall'], base)
    wh = [k for k in ks if FAM.get(k) == 'wheel']; an = [k for k in ks if FAM.get(k) == 'ankle']
    if first: ck(f'{name}: 물레는 처음 a, 둘째 b', wh[:2] == ['wheel_a', 'wheel_b'][:len(wh[:2])], wh); ck(f'{name}: 발목 베기는 처음 한 번, 그 뒤 두 번', an[:1] == ['ankle1'][:len(an[:1])] and all(k == 'ankle2' for k in an[1:]), an)
    ck(f'{name}: 방금 쓴 것을 또 쓰지 않는다', not [a for a, b in zip(fam, fam[1:]) if a == b and a != 'block'], fam)
    run_, worst = 0, 0
    for k in ks:
        if k == 'block': continue          # 욕심으로 부르는 것은 고르기의 규칙 밖이다
        run_ = run_ + 1 if k in RHYTHM else 0; worst = max(worst, run_)
    ck(f'{name}: 박자 패턴은 잇달아 둘까지', worst <= 2, ks); far = [(k, round(d, 1)) for k, _, _, d in sp if k == 'drag' and not 7.5 <= d <= 12.6]; ck(f'{name}: 달려오기는 8 ~ 12칸에서만', not far, far)
    gaps = [(sp[i + 1][1] - sp[i][2] - sum(r['hold'] for r in w.rows if sp[i][2] < r['t'] < sp[i + 1][1]), sp[i][0], sp[i + 1][0]) for i in range(len(sp) - 1)]
    opened = [any(r['opn'] > 0 for r in w.rows if sp[i][2] < r['t'] < sp[i + 1][1]) for i in range(len(sp) - 1)]; grg = [any(r['grg'] > 0 for r in w.rows if sp[i][2] <= r['t'] < sp[i + 1][1]) for i in range(len(sp) - 1)]
    plain = [g for g, o, q in zip(gaps, opened, grg) if not o and not q and g[2] != 'block']; rh = [g for g in plain if g[1] in RHYTHM]
    ck(f'{name}: 이어 치는 패턴 뒤에 24 ~ 30틱을 쉰다(달려가 시작하면 40틱까지 더)', all(23 <= g[0] <= 72 for g in rh), rh); note(f'{name}: 패턴 사이의 틱(빈틈 없이): {[g[0] for g in plain]}; 빈틈을 보인 뒤(빈틈까지 더해) {[g[0] for g, o in zip(gaps, opened) if o]}')
    b = [(e['t'], e['pat'], e['pt']) for e in w.ev if e['k'] == 'judge' and (lambda r: r and (r['opn'] > 0 or r['grg'] > 1))(next((r for r in w.rows if r['t'] == e['t'] - 1), None))]; ck(f'{name}: 빈틈 · 그로기 동안에는 아무것도 치지 않는다', not b, b[:5])
    idle = 0; worst = 0
    for r in w.rows: idle = 0 if r['pat'] or r['opn'] or r['grg'] else idle + 1; worst = max(worst, idle)
    ck(f'{name}: 200틱 넘게 아무 일도 없는 때가 없다', worst <= 200, worst); late = [e for e in w.ev if e['k'] == 'judge' and (e['pat'] not in KEY_OF or e['pt'] not in D[KEY_OF[e['pat']]]['hits'])]; ck(f'{name}: 모든 타격이 표의 틱에 있다', not late, [(e['pat'], e['pt']) for e in late][:5])
    m = max(off(*r['pos']) for r in w.rows if r['pos']); ck(f'{name}: 몸이 걷는 반지름 안에 있다', m <= RING, round(m, 1))
    ck(f'{name}: 끝에 남은 것이 없다(패턴 밖에서)', w.sc('#pat') != 0 or not [x for x in w.left() if not any(k in x for k in ('_fx', '_f_', '_tr'))], w.left())          # 걸음의 물결은 쉬는 동안에도 인다


def report(b, name, t):
    w = b.w; sp = spans(w); note(f'{name}: {t} 틱 동안 패턴 {len(sp)}: {" ".join(x[0] for x in sp)}')
    note(f'{name}: 잃은 체력 {b.loss} ({b.loss / HPMAX:.1f}번 몫, 쓰러질 뻔한 수 {b.down}), 넣은 피해 {b.dealt}, 60 % 까지 {b.floor} 초, 판정 {Counter((e["parT"], e["pdg"]) for e in w.ev if e["k"] == "judge").most_common()} (막은 단계, 퍼펙트 닷지)')
    tl = [round(sum(e['v'] for e in w.ev if e['k'] == 'dealt' and e['t'] - b.t0 <= x * 20) / BOSS_HP * 100) for x in range(10, 91, 10)]; note(f'{name}: 10초마다 넣은 피해의 합(최대 체력의 %): {tl}; 빈틈 {sum(r["opn"] > 0 for r in w.rows)}틱, 그로기 {sum(r["grg"] > 0 for r in w.rows)}틱'); return sp


if 'perfect' in PARTS:
    b = Bot('perfect').run(); w = b.w; sp = report(b, 'perfect', TICKS); rules(w, sp, 'perfect'); j = [e for e in w.ev if e['k'] == 'judge']
    ck('perfect: 타격이 스무 번 넘게 왔고 하나도 맞지 않는다', len(j) >= 20 and b.loss == 0, (len(j), b.loss, [(KEY_OF.get(e['pat']), e['pt']) for e in w.ev if e['k'] == 'lose' and e['v']][:8]))
    nx = [x[1] for x in sp[1:]]; full_ = [(x, n) for x, n in zip(sp, nx) if not any(x[1] <= r['t'] <= x[2] + 9 and r['grg'] > 0 for r in w.rows)]; got = [x[0] for x, n in full_ if any(r['opn'] > 0 and x[1] <= r['t'] < n for r in w.rows)]          # 그 타에서 균형이 0 이 된 것은 뺀다
    ck('perfect: 끝까지 간 패턴마다 빈틈이 있다', full_ and len(got) == len(full_), ([x[0] for x, _ in full_], got)); ck('perfect: 처음 여섯이 40초쯤에 다 나온다(50초까지)', len(sp) >= 7 and (sp[5][2] - b.t0) / 20 <= 50, sp[5:6] and (sp[5][2] - b.t0) / 20)
    ck('perfect: 1페이즈가 36 ~ 70초', b.floor is not None and 36 <= b.floor <= 70, b.floor); W_ = w; W_.errors('perfect')
if 'average' in PARTS:
    b = Bot('average', 7).run(); sp = report(b, 'average', TICKS); rules(b.w, sp, 'average'); ck('average: 몇 번은 막고 몇 번은 맞는다', b.loss > 0 and any(e['parT'] == 3 for e in b.w.ev if e['k'] == 'judge')); b.w.errors('average')
if 'greedy' in PARTS:
    b = Bot('greedy', 9).run(); w = b.w; sp = report(b, 'greedy', TICKS); rules(w, sp, 'greedy', first=True); n = sum(x[0] == 'block' for x in sp); ck('greedy: 욕심내면 「막고 한 번씩」 이 나온다', n >= 1, [x[0] for x in sp]); note(f'greedy: block {n}번')
    # 패턴이 도는 동안 넷째 타가 두 번 들어간 패턴의 다음은 block 이다. 빈틈 · 그로기의 것과, 설계가 때려도 된다고 한 때의 것은 세지 않는다
    want, bad = 0, []
    for a, c in zip(sp, sp[1:]):
        f4 = [e for e in w.ev if e['k'] == 'dealt' and e['basic'] and e['fin'] and a[1] <= e['t'] <= a[2] and not (a[0] == 'fall' and 36 <= e['pt'] <= 48)]          # 쓰러지는 창의 손을 놓은 동안은 때려도 되는 때다(설계 4.3 의 28 ~ 40틱)
        if a[0] != 'block' and len({e['t'] for e in f4}) >= 2: want += 1; bad += [] if c[0] == 'block' else [(a[0], c[0], len(f4))]
    note(f'greedy: 넷째 타가 두 번 넘게 든 패턴 {want}번'); ck('greedy: 그 다음은 늘 block', not bad, bad); w.errors('greedy')
if 'far' in PARTS:
    def away(w, v):          # 물러난다. 경기장의 가장자리(걷는 반지름의 3칸 안)에서는 둘레를 따라 돈다: 밖으로 놓으면 라이덴이 반지름에서 멈춰 서고, 경기장이 플레이어를 도로 밀어 넣는다(진짜 게임에서는 나갈 수 없다)
        (w.walk if off(w.pl.pos[0], w.pl.pos[2]) < RING - 3 else w.strafe)(v)
    # 쉴 때마다 뒤로 걸으며 다 막는 플레이어 · 패턴 동안에도 쉬지 않고 뒤로만 걷는(막지 않는) 플레이어
    for name, always, n in (('far', False, 1200), ('뒤로만', True, 1200)):
        b = Bot('perfect', 13); w = b.w
        for i in range(n):
            r = w.rows[-1] if w.rows else w.state(); k = KEY_OF.get(w.sc('#pat')); pt = w.sc('#pt') + 1; hit = bool(k) and not always and any(h - 1 == pt for h in D[k]['hits'])
            if (always or r['pat'] == 0) and r['d'] and r['d'] < 10: away(w, WALK)
            else: w.face()
            w.tick(f=hit and k[:5] != 'ankle', q=hit and k[:5] == 'ankle')
            if w.P('curHealth') < 90: w.P('curHealth', HPMAX)
        sp = spans(w); note(f'{name}:', ' '.join(f'{x[0]}({x[3]:.1f})' for x in sp)); ck(f'{name}: 멀리 서 있어도 싸움이 이어진다', len(sp) >= 5, sp)
        def hopped(t0): return any(e['k'] == 'play' and e['n'] == 'hop' and 0 < t0 - e['t'] <= 14 for e in w.ev)          # 1.7칸 안이라 물러 뛴 바로 뒤
        bad = [(k, round(d, 1)) for k, a, _, d in sp if k != 'drag' and d > API.START_MAX + WALK + .05 and not (API.rig_real() and hopped(a))]; ck(f'{name}: 달려오기 말고는 3.6칸 안에서 시작한다(물러 뛴 바로 뒤는 뺀다)', not bad, bad)
        got = {(x[0], x[1]): tuple(e['pt'] for e in w.ev if e['k'] == 'judge' and x[1] <= e['t'] <= x[2]) for x in sp[:-1]}; note(f'{name}: 닿은 타격 {sum(map(len, got.values()))} / {sum(len(D[k]["hits"]) for k, _ in got)}')
        if not always: ck('far: 쉴 때만 물러나는 플레이어에게는 모든 타격이 온다(균형이 0 이 된 패턴은 뺀다)', not [q for q, h in got.items() if h != D[q[0]]['hits'] and not any(q[1] <= r['t'] <= q[1] + 130 and r['grg'] > 0 for r in w.rows)], got)
        else:
            miss = {q: h for q, h in got.items() if q[0] in RHYTHM - {'block'} and h != D[q[0]]['hits']}; ck('뒤로만: 뒤로 걷기만 해서는 박자 패턴에서 벗어나지 못한다(설계 4.2)', not miss and any(q[0] in RHYTHM for q in got), miss); ck('뒤로만: 8칸보다 멀어지면 끌고 달려오기가 끼어든다', any(x[0] == 'drag' for x in sp), [x[0] for x in sp])
            bad = [(k, round(d, 1)) for k, _, _, d in sp if k == 'drag' and not 7 <= d <= 14.3]; ck('뒤로만: 달려오기는 8 ~ 12칸에서 시작한다(14칸까지는 그 자리에서)', not bad, bad)
        w.errors(name)
if 'pick' in PARTS:          # 씨앗을 바꿔 고르기만 본다: 처음 여섯을 지난 뒤로 놓고 패턴을 바로 끝낸다
    seen, seq = Counter(), []; wheels = Counter()
    w = World(seed=21, lock=False); ksum = 0; last = None
    for n in range(2600):
        w.walk(-WALK, keep=2.4); w.heal(); w.tick(f=False)
        if w.sc('#pat') and w.sc('#pat') != last or (w.sc('#pat') and w.sc('#pt') == 0): last = w.sc('#pat')
    sp = spans(w); ks = [x[0] for x in sp]; after = [FAM.get(k, k) for k in ks[6:]]; note('pick: ', ' '.join(ks)); wheels.update(k for k in ks if k.startswith('wheel')); rules(w, sp, 'pick')
    ck('pick: 여섯 뒤에도 여러 가지가 나온다(넷 넘게)', len(set(after)) >= 4 or len(after) < 8, Counter(after)); w.errors('pick')
done()
