"""test_p1.py <팩> [still parry miss tier dodge walk start block free floor cost]: 라이덴 1페이즈의 여덟 패턴(열한 가지)을 시험 번호로 하나씩.
부분들은 서로 기대지 않는다: 이름을 붙이면 그것만 돈다(하나에 1분 안쪽). `still:step,back` 처럼 패턴을 고를 수도 있다.
기대하는 값은 lib.D(설계에서 손으로 적은 표)와 약속표의 규칙이다. 보이는 것(자세 · 궤적 · 소리의 높낮이)은 여기서 보지 않는다."""
import lib
_a = [a.split(':') for a in lib.ARGS]; ONLY = {k for a in _a if len(a) > 1 for k in a[1].split(',')}; lib.ARGS = [a[0] for a in _a]
from lib import *  # noqa: F401,F403
PARTS = lib.parts(('still', 'parry', 'miss', 'tier', 'dodge', 'walk', 'start', 'block', 'free', 'floor', 'cost'))
K = [k for k in KEYS if not ONLY or k in ONLY]
HAVE_FX, HAVE_RIG = API.fx_real(), API.rig_real()
if not HAVE_FX: note('효과가 아직 없다: 보라 별과 세는 소리는 보지 않는다')
if not HAVE_RIG: note('리그가 아직 없다: 걸린 클립은 보지 않는다')
W = World(); s = W.s


def common(r, tag, hits=None):
    """모든 패턴의 공통: 타격의 틱 · 별 · 세는 소리 · 자리 · 끝"""
    d = D[r.key]; hits = d['hits'] if hits is None else hits
    ck(f'{tag}: 시작하고 끝난다', r.started and r.end is not None, (r.started, r.end, r.rows[-1]))
    ck(f'{tag}: 타격은 {hits} 에만 있다', tuple(r.hits) == tuple(hits), r.hits)
    st = r.ticks('star'); ck(f'{tag}: 금빛 별은 막을 수 있는 타의 {STAR}틱 앞', st == [h - STAR for h, k in zip(d['hits'], d['kind']) if k == 'F'], st)
    ck(f'{tag}: 별의 색은 금빛(c 2), 도우미 소리도 같은 틱', all(int(e['a'].get('c', 0)) == 2 for e in r.of('star')) and r.ticks('starsnd') == st, r.ticks('starsnd'))
    if HAVE_FX:
        v = r.ticks('fx', 'star_v'); ck(f'{tag}: 보라 별은 막을 수 없는 타의 {STAR_V}틱 앞', v == [h - STAR_V for h, k in zip(d['hits'], d['kind']) if k == 'S'], v)
        c = {e['pt']: e['n'] for e in r.of('snd') if e['pat'] == r.tid and e['pt'] in d['cnt']}; ck(f'{tag}: 세는 소리', all(any(e['n'] == n and e['pt'] == t and e['pat'] == r.tid for e in r.of('snd')) for t, n in d['cnt'].items()), c)
        b = [(e['pt'], e['n']) for e in r.of('snd') if e['pat'] == r.tid and e['n'] in COUNTING and any(0 < h - e['pt'] <= 10 and not any(p <= e['pt'] < p + 4 for p in d['hits']) for h in d['hits'])]
        ck(f'{tag}: 타격 앞 10틱에 신호로 들릴 소리가 없다', not b, b)
    mv = r.moved(); wins = API.MOVES[r.key]; bad = {t: v for t, v in mv.items() if not any(a <= t <= b for a, b in wins)}
    ck(f'{tag}: 몸은 발을 떼는 틱에만 움직인다', not bad, bad)
    lk = {}
    for h, x in zip(d['hits'], API.HITS[r.key]):
        for t, v in r.turned().items():
            if h - x.lock < t <= h: lk[t] = v
    ck(f'{tag}: 겨눔은 타격 {API.LOCK}틱 앞(찌르기 4 · 5, 쓰러지는 창 5)부터 돌지 않는다', not lk, lk)
    ck(f'{tag}: 한 틱에 {API.TURN}도까지만 돈다', all(v <= API.TURN + .5 for v in r.turned().values()), {t: v for t, v in r.turned().items() if v > API.TURN + .5})
    hz = [(e['pt'] + e['tell'], e['dmg'], e['np'], e['st']) for e in r.of('hz') if e['pat'] == r.tid]
    ck(f'{tag}: 판정은 타마다 하나, 약속한 세기', [(h[0], h[1]) for h in hz] == [(t, x.dmg) for t, x in zip(d['hits'], API.HITS[r.key])], hz)
    ck(f'{tag}: 끝나고 60틱 뒤에 남은 것이 없다', not W.left() and not W.scheds() and s.sc('#btOn', 'tmp') == 1, (W.left(), W.scheds(), s.sc('#btOn', 'tmp')))


def on_ok(r, tag):
    d = D[r.key]; last = d['hits'][-1]; on = {x['pt']: x['on'] for x in r.pat}
    if d['beat']:
        ck(f'{tag}: 이어 치는 동안 멈춤이 꺼져 있다(#btOn tmp 0), 마지막 타부터 켜진다', all(on.get(h) == 0 for h in d['hits'][:-1]) and all(v == 0 for t, v in on.items() if 3 <= t < last) and on.get(last) == 1, {t: v for t, v in on.items() if (v == 1) != (t >= last)})
    else: ck(f'{tag}: 한 방의 패턴은 멈춤을 끄지 않는다', all(v == 1 for v in on.values()), [t for t, v in on.items() if v != 1])


# ---------------------------------------------------------------- 가만히 서 있는 플레이어
if 'still' in PARTS:
    for k in K:
        r = W.play(k); d = D[k]; common(r, k); on_ok(r, k)
        got = [e['v'] for e in r.of('lose')]; ck(f'{k}: 가만히 서 있으면 {lose(k)} HP 를 잃는다(± 1)', len(got) == len(lose(k)) and all(abs(a - b) <= 1 for a, b in zip(got, lose(k))), got)
        ck(f'{k}: 막을 수 있는 타인가', [e['np'] for e in r.judged] == [int(x == 'S') for x in d['kind']], [e['np'] for e in r.judged])
        kd = [e['pt'] for e in r.of('struck')]; ck(f'{k}: 넘어뜨리는 것은 쓰러지는 창뿐', kd == ([66] if k == 'fall' else []), kd)
        ds = [r.at(h)['d'] if r.at(h) else None for h in d['hits']]; far = (2.0, 3.6) if k == 'long' else (2.0, 2.6)
        ck(f'{k}: 타격 때의 거리 2.0 ~ 2.6(마지막 찌르기는 3.6까지)', None not in ds and all(1.95 <= x <= (3.65 if k == 'long' and i == 3 else 2.65) for i, x in enumerate(ds)), ds and fmt([x or -1 for x in ds]))
        ck(f'{k}: 빈틈이 없다', r.opening() is None, r.opening())
        if HAVE_RIG: ck(f'{k}: 클립 {k} 하나만 걸린다', [p for p in r.plays if p in D or p.endswith('_open') or p == 'flinch'] == [k], r.plays)
        rest = r.rows[r.rows.index(r.pat[-1])]['pt']; ck(f'{k}: 패턴은 마지막 타 뒤 8 ~ 28틱에 끝난다', 8 <= rest - d['hits'][-1] <= 28, rest)
        note(f'{k}: 거리 {fmt(ds)}, 패턴의 틱 {rest}, 옮긴 거리 {round(sum(r.moved().values()), 2)}')

# ---------------------------------------------------------------- 모두 퍼펙트로 막는다
if 'parry' in PARTS:
    for k in K:
        d = D[k]; r = W.play(k, perfect(k)); common(r, f'{k} 막기'); on_ok(r, f'{k} 막기')
        ck(f'{k}: 타격의 수를 먼저 센다', len(r.judged) == len(d['hits']), r.hits); ck(f'{k}: 피해가 없다', sum(r.lost) == 0, r.lost)
        if 'S' not in d['kind']: ck(f'{k}: 모두 퍼펙트 패링', r.tiers == [3] * len(d['hits']), r.tiers)
        else: ck(f'{k}: 모두 퍼펙트 닷지', [e['pdg'] for e in r.judged] == [1] * len(d['hits']), [(e['pt'], e['parT'], e['dodged'], e['pdg']) for e in r.judged])
        o = r.opening(); n = d['op'][1] if isinstance(d['op'], tuple) else d['op']
        ck(f'{k}: 빈틈의 클립 {d["clip"]}, {n}틱', o is not None and (o[0] == d['clip'] or not HAVE_RIG) and n <= o[1] <= n + 3 and o[2] <= 2, o)
        held = [x['pt'] for x in r.rows if x['hold']]; last = d['hits'][-1]; hz = [x for x in r.pat if x['hold'] and x['pt'] < last]
        ck(f'{k}: 세계가 멈추는 것은 마지막 타에서만', not hz and (bool(held) if 'S' not in d['kind'] else True), (held, [x['pt'] for x in hz]))
        if HAVE_FX and 'S' not in d['kind']:
            nt = [e['n'] for e in r.of('snd') if e['n'].startswith('note/')]; ck(f'{k}: 막을 때마다 다음 음', nt == [f'note/{i}' for i in range(1, len(d['hits']) + 1)], nt)
        ck(f'{k}: 빈틈 동안 치지 않는다', not [e for e in r.judged if e['pat'] != r.tid], r.hits)
        note(f'{k}: 빈틈 {o}')

# ---------------------------------------------------------------- 하나를 놓친다
if 'miss' in PARTS:
    for k in K:
        d = D[k]; n = len(d['hits'])
        if 'S' in d['kind']: continue
        for i in ([1, n] if n > 1 else [1]):
            r = W.play(k, perfect(k, (i,)), after=20); want = d['win'] == 'last' and i != n; o = r.opening()
            ck(f'{k}: {i}번째를 놓치면 그 타만 맞는다', r.tiers == [0 if j == i else 3 for j in range(1, n + 1)] and abs(sum(r.lost) - lose(k)[i - 1]) <= 1, (r.tiers, r.lost))
            ck(f'{k}: {i}번째를 놓치면 빈틈이 ' + ('있다(마지막이 퍼펙트면 된다)' if want else '없다'), (o is not None) == want, o)
            if d['win'] == 'all' and i != n and HAVE_RIG: ck(f'{k}: 모두는 아니고 마지막만 퍼펙트면 flinch', 'flinch' in r.plays, r.plays)
            if HAVE_FX and i == 1 and n > 1: nt = [e['n'] for e in r.of('snd') if e['n'].startswith('note/')]; ck(f'{k}: 놓친 뒤의 음은 1부터', nt == [f'note/{j}' for j in range(1, n)], nt)

# ---------------------------------------------------------------- 막는 단계
if 'tier' in PARTS:
    for k, i in (('step', 1), ('back', 2), ('fall', 1)):
        if k not in K: continue
        h, full_ = D[k]['hits'][i - 1], lose(k)[i - 1]; got = {}
        for lead in (0, 1, 3, 4, 6, 7, 10, 11): r = W.play(k, {h - lead: 'F'}, after=5); got[lead] = (r.tiers[i - 1] if len(r.tiers) >= i else None, r.lost[i - 1] if len(r.lost) >= i else None, len(r.of('struck')))
        ck(f'{k} {i}번째: F 를 0 ~ 3틱 앞 = 퍼펙트, 4 ~ 6 = 2단계, 7 ~ 10 = 1단계, 11 = 맞음', {a: b[0] for a, b in got.items()} == {0: 3, 1: 3, 3: 3, 4: 2, 6: 2, 7: 1, 10: 1, 11: 0}, got)
        ck(f'{k} {i}번째: 2단계는 1/5, 1단계는 1/2', abs(got[4][1] - full_ / 5) <= 1.5 and abs(got[7][1] - full_ / 2) <= 1.5 and got[1][1] == 0, got)
        ck(f'{k} {i}번째: 막으면 넘어지지 않는다', all(v[2] == 0 for a, v in got.items() if a < 11), got)
    if not ONLY:          # 쉬는 박에 헛누른 F 는 다음 타를 맞게 하지 않는다: 한 박 앞(14틱)에 눌러도 다음 박에 다시 누를 수 있다
        r = W.play('step', {50: 'F', **perfect('step')}, after=5); ck('step: 쉬는 박(50)에 헛눌러도 다음 타(64)는 막힌다', r.tiers == [3, 3, 3], r.tiers)

# ---------------------------------------------------------------- 발목 베기: 막을 수 없고 피한다
if 'dodge' in PARTS:
    for k in ('ankle1', 'ankle2'):
        if k not in K: continue
        d = D[k]; r = W.play(k, {h - 1: 'F' for h in d['hits']}, after=10); ck(f'{k}: F 로는 막히지 않는다', r.tiers == [0] * len(d['hits']) and all(abs(a - b) <= 1 for a, b in zip(r.lost, lose(k))) and len(r.lost) == len(d['hits']), (r.tiers, r.lost)); ck(f'{k}: F 를 눌러도 빈틈은 없다', r.opening() is None, r.opening())
        for lead, okp in ((1, 1), (2, 1), (3, 1), (5, 0)):
            r = W.play(k, {h - lead: 'S' for h in d['hits']}, after=10); e = r.judged[-1] if r.judged else None
            if okp: ck(f'{k}: {lead}틱 앞의 닷지는 퍼펙트, 빈틈 30틱', len(r.judged) == len(d['hits']) and e['pdg'] == 1 and sum(r.lost) == 0 and r.opening() and 30 <= r.opening()[1] <= 33, (r.hits, r.lost, r.opening()))
            else: note(f'{k}: {lead}틱 앞의 닷지: 판정 {[(x["pt"], x["pdg"], x["dodged"]) for x in r.judged]}, 피해 {r.lost}, 빈틈 {r.opening()}, 거리 {fmt([r.at(h)["d"] for h in d["hits"] if r.at(h)])}')
        last = d['hits'][-1]
        def out(w, last=last): w.walk(.6) if last - 8 <= w.sc('#pt') < last - 1 and w.sc('#pat') == d['tid'] else w.face()          # 마지막 쓸기에서 4칸을 물러나 닿지 않는 곳으로
        r = W.play(k, {**({d['hits'][0] - 1: 'S'} if k == 'ankle2' else {}), last - 6: 'S'}, move=out, after=10); o = r.opening()
        ck(f'{k}: 닿지 않게 피하면 빈틈 20틱', len(r.judged) == len(d['hits']) - 1 and sum(r.lost) == 0 and o is not None and 20 <= o[1] <= 23, (r.hits, r.lost, o, fmt([r.at(h)['d'] for h in d['hits'] if r.at(h)])))
    if 'ankle2' in K:
        r = W.play('ankle2', {37: 'S'}, after=10); ck('ankle2: 처음만 피하고 둘째를 맞으면 빈틈이 없다', r.opening() is None and [e['pdg'] for e in r.judged] == [1, 0], (r.opening(), r.lost))
        r = W.play('ankle2', {65: 'S'}, after=10); ck('ankle2: 처음을 맞아도 둘째를 피하면 빈틈이 있다(마지막 쓸기)', r.opening() is not None and [e['pdg'] for e in r.judged] == [0, 1], (r.opening(), r.lost))
    for k in ('step', 'fall'):
        if k in K: r = W.play(k, {h - 1: 'S' for h in D[k]['hits']}, after=10); ck(f'{k}: 막는 타는 닷지로도 피한다(피해 없음), 빈틈은 없다', sum(r.lost) == 0 and len(r.judged) == len(D[k]['hits']) and r.opening() is None, (r.hits, r.lost, r.opening()))

# ---------------------------------------------------------------- 걷는 플레이어
if 'walk' in PARTS:
    tbl = {}
    for k in K:
        d = D[k]
        if k == 'drag': continue
        for name, v in (('뒤로', WALK), ('앞으로', -WALK)):
            r = W.play(k, None, move=lambda w: w.walk(v) if w.sc('#pat') else w.face(), after=1); ds = [r.at(h)['d'] if r.at(h) else 99 for h in d['hits']]; best = chase(k, 2.4, v); tbl[k, name] = (fmt(ds), best, r.hits)
            pre = [r.at(h - 1)['d'] + v if r.at(h - 1) else 99 for h in d['hits']]          # 닿는 순간의 거리: 타격 틱의 끝에 재면 마지막 타가 밀어낸 첫 틱(0.3칸)이 섞인다. 타격의 틱에는 몸이 움직이지 않는다
            if v > 0: ck(f'{k} {name} 걷기: 약속의 빠르기로 할 수 있는 만큼 따라붙는다(± 0.45칸)', all(a <= max(b, 2.6) + .45 for a, b in zip(pre, best)), (fmt(pre), best))
            else: ck(f'{k} {name} 걷기: 몸이 겹치지 않고(1.35칸 밖) 타격은 제 틱에 온다', all(a >= 1.35 for a in ds) and tuple(r.hits) == d['hits'], (fmt(ds), r.hits))
            mv = r.moved(); bad = {t: x for t, x in mv.items() if not any(a <= t <= b for a, b in API.MOVES[k])}; ck(f'{k} {name} 걷기: 발을 떼는 틱에만 움직인다', not bad, bad)
            top = max(mv.values(), default=0); ck(f'{k} {name} 걷기: 한 틱에 {API.STEP}칸을 넘지 않는다', top <= max(API.STEP, API.LONG_BACK['speed'] if k == 'long' else 0) + .02, top)
        r = W.play(k, None, move=lambda w: w.strafe(.1) if w.sc('#pat') else w.face(), after=1); ck(f'{k} 옆 걷기(.1칸): 타격은 같은 틱에 다 온다', tuple(r.hits) == d['hits'], r.hits)
        r = W.play(k, None, move=lambda w: w.strafe(WALK) if w.sc('#pat') else w.face(), after=1); tbl[k, '옆'] = (fmt([r.at(h)['d'] if r.at(h) else 99 for h in d['hits']]), None, r.hits)
        if k in ('step', 'back', 'long') or k.startswith('wheel'): ck(f'{k}: 뒤로 걷기만 해서는 벗어나지 못한다(설계 4.2)', tuple(tbl[k, '뒤로'][2]) == d['hits'], tbl[k, '뒤로'])
    for (k, n), v in tbl.items(): note(f'{k} {n}: 거리 {v[0]}' + (f' (약속의 한도 {v[1]})' if v[1] else '') + f' 맞은 틱 {v[2]}')
    if 'drag' in K:
        for d0 in (8.0, 10.0, 12.0):
            for name, v in (('서서', 0), ('뒤로', WALK)):
                r = W.play('drag', None, dist=d0, move=lambda w: w.walk(v) if v and w.sc('#pat') and w.sc('#pt') < 64 else w.face(), after=1); ds = [r.at(h)['d'] if r.at(h) else 99 for h in D['drag']['hits']]; note(f'drag {d0}칸 {name}: 거리 {fmt(ds)} 맞은 틱 {r.hits} 가장 빠른 틱 {max(r.moved().values(), default=0)}')
                if not v: ck(f'drag {d0}칸 {name}: 도착해서 두 번 친다', tuple(r.hits) == (66, 94) and all(1.9 <= x <= 2.7 for x in ds), (r.hits, fmt(ds)))
                ck(f'drag {d0}칸 {name}: 달리는 빠르기는 {API.DRAG["max"]}칸/틱까지', max(r.moved().values(), default=0) <= API.DRAG['max'] + .02, max(r.moved().values(), default=0))

# ---------------------------------------------------------------- 다른 거리 · 벽
if 'start' in PARTS:
    for k in K:
        if k == 'drag': continue
        for d0 in (1.5, 3.5):
            r = W.play(k, None, dist=d0, after=1); ds = [r.at(h)['d'] if r.at(h) else 99 for h in D[k]['hits']]
            ck(f'{k}: {d0}칸에서 시작해도 거리 1.95 ~ 2.7 로 맞춘다', tuple(r.hits) == D[k]['hits'] and all(1.9 <= x <= (3.65 if k == 'long' and i == 3 else 2.75) for i, x in enumerate(ds)), (fmt(ds), r.hits))
        # 벽에 등을 댄 플레이어(걷는 반지름의 1.6칸 안): 몸이 경기장 밖으로 나가지 않는다
        r = W.play(k, None, z=MID[1] + RING - 4, after=1); m = max(off(*x['pos']) for x in r.pat) if r.pat else 99
        ck(f'{k}: 벽 앞에서도 제 틱에 치고 걷는 반지름 안에 있다', tuple(r.hits) == D[k]['hits'] and m <= RING, (r.hits, round(m, 2)))

# ---------------------------------------------------------------- 막고 한 번씩: 열린 가슴
if 'block' in PARTS and 'block' in K:
    def bal(r, pt): x = [q for q in r.rows if q['pat'] == 8 and q['pt'] == pt]; return x[-1]['bal'] if x else None
    r = W.play('block', perfect('block'), after=5); b0 = bal(r, 93); ck('block: 막기만 하면 균형은 퍼펙트마다 한 칸', (bal(r, 41), bal(r, 69), b0) == (11, 10, 10), (bal(r, 41), bal(r, 69), b0))
    r = W.play('block', {**perfect('block'), 43: 'L', 71: 'L'}, after=5); hit = [(e['pt'], e['v']) for e in r.of('dealt') if e['pat'] == 8]
    ck('block: 열린 가슴(42 ~ 56 · 70 ~ 84)에 한 번씩 벤 칼이 닿는다', len(hit) == 2 and 42 <= hit[0][0] <= 56 and 70 <= hit[1][0] <= 84, hit); ck('block: 벤 칼 한 번마다 균형 한 칸이 더 준다', (bal(r, 65), bal(r, 93)) == (10, 8), (bal(r, 65), bal(r, 93)))
    ck('block: 한 번씩 벤 뒤의 타는 그대로 세 번 다 막힌다, 빈틈 25틱', r.tiers == [3, 3, 3] and r.opening() and 25 <= r.opening()[1] <= 28, (r.tiers, r.opening()))
    for n, want in ((1, 32), (2, 40), (3, 40)):          # 두 번 이상 베면 다음 타가 15 %
        def act(pt, n=n, e0=len(W.ev), pr=[0]):          # 이번 판에 든 칼만 센다. 누른 칼은 두 틱 뒤에 닿으므로, 앞에 누른 것이 닿은 뒤에만 다시 누른다(먼저 누르면 콤보에 쌓여 하나 더 벤다)
            if pt == 42: pr[0] = 0
            got = sum(e['k'] == 'dealt' and e['pat'] == 8 and 42 <= e['pt'] <= 56 for e in W.ev[e0:]); go = 42 <= pt <= 56 and got < n and pr[0] == got; pr[0] += go
            return dict(lc=go)
        r = W.play('block', {37: 'F'}, act=act, after=5); hit = [e['pt'] for e in r.of('dealt') if e['pat'] == 8 and 42 <= e['pt'] <= 56]; second = next((e['v'] for e in r.of('lose') if e['pt'] == 66), None)
        ck(f'block: 열린 가슴을 {n}번 베고 다음 타를 맞으면 {want} HP(± 1)', len(hit) == n and second is not None and abs(second - want) <= 1, (hit, second))
        ck(f'block: {n}번 베어도 균형은 한 칸만 더 준다', bal(r, 65) == 10, bal(r, 65))

# ---------------------------------------------------------------- 욕심의 셈: 도는 동안과 쉬는 동안의 콤보만 센다
if 'block' in PARTS and 'step' in K:
    got = {}
    def four(pt):          # 지금 콤보의 넷째 타가 닿으면(on_hit) 셈이 얼마나 오르는가
        opn = W.sc('#opn'); name = '도는 동안' if pt == 20 else '빈틈' if opn == 10 else '빈틈의 끝자락' if pt < 0 == opn and W.sc('#stg') > 0 else '쉬는 동안' if pt < 0 == opn and '빈틈' in got else ''
        if name and name not in got:
            b = W.body; W.P('atkStep', 3); W.sc('#basic', 'tmp', 1); W.fn('boss/raiden/on_hit', Ctx(b, tuple(b.pos), tuple(b.rot))); got[name] = W.sc('#gr'); W.P('atkStep', 0); [W.sc(k, o, 0) for k, o in (('#basic', 'tmp'), ('#gr', 'rdm'), ('#gq', 'rdm'))]
    W.play('step', perfect('step'), act=four, after=30); ck('욕심: 빈틈과 그 끝자락에 넣은 콤보는 세지 않는다', got == {'도는 동안': 1, '빈틈': 0, '빈틈의 끝자락': 0, '쉬는 동안': 1}, got)

# ---------------------------------------------------------------- 쓰러지는 창: 손을 놓은 동안은 때려도 그대로
if 'free' in PARTS and 'fall' in K:
    r = W.play('fall', perfect('fall'), act=lambda pt: dict(lc=36 <= pt <= 48 and pt % 3 == 0), after=5); hit = [(e['pt'], e['v']) for e in r.of('dealt') if e['pat'] == 5]
    ck('fall: 36 ~ 48틱에 벤 칼이 닿고 패턴은 그대로다', hit and tuple(r.hits) == (66,) and r.started and r.end, (hit, r.hits)); ck('fall: 때린 뒤에도 66틱에 막을 수 있다, 빈틈 40틱', r.tiers == [3] and r.opening() and 40 <= r.opening()[1] <= 43, (r.tiers, r.opening()))
    for k in ('step', 'long', 'wheel_a'):
        if k in K: r = W.play(k, None, act=lambda pt: dict(lc=pt > 0 and pt % 3 == 0), after=5); ck(f'{k}: 평타를 맞아도 패턴이 끊기지 않는다', tuple(r.hits) == D[k]['hits'], (r.hits, len(r.of('dealt'))))

# ---------------------------------------------------------------- 균형 0: 그 타에서 끝난다
if 'floor' in PARTS and 'step' in K:
    r = W.play('step', perfect('step'), at={40: lambda w: w.B('bal', 1)}, after=5, limit=500); g = [x for x in r.rows if x['grg'] > 0]
    ck('step: 둘째 타에서 균형이 0 이 되면 거기서 끝나고 그로기', tuple(r.hits) == (36, 64) and g and not [e for e in r.judged if e['t'] > g[0]['t']], (r.hits, len(g)))
    ck('그로기 100틱쯤, 끝나면 균형이 다시 찬다', 90 <= len([x for x in g if not x['hold']]) <= 125 and W.B('bal') == PIPS, (len(g), W.B('bal'))); ck('그로기가 시작되면 박자의 스위치가 돌아온다', g and all(x['on'] == 1 for x in g), [x['on'] for x in g[:5]])
    if HAVE_RIG: ck('그로기의 클립 grog_in → grog → grog_out', [p for p in r.plays if p.startswith('grog')] == ['grog_in', 'grog', 'grog_out'], r.plays)

# ---------------------------------------------------------------- 명령의 수
if 'cost' in PARTS:
    s.kit_real = True; allc = []
    W.ready(); W.run(60); b = W.cmds[-60:]; note(f'서 있을 때(시험의 잠금): 한 틱 평균 {sum(b) / 60:.0f}, 가장 많을 때 {max(b)}')
    for k in K:
        for n, pl_ in (('서서', None), ('막기', perfect(k))):
            r = W.play(k, pl_, after=1); c = r.cmds; allc += c; ck(f'{k} {n}: 한 틱의 명령(온 게임) 평균 830 까지', sum(c) / len(c) <= 830, round(sum(c) / len(c))); top = sorted(((c[i], r.rows[i]['pt']) for i in range(len(c))), reverse=True)[:3]
            ck(f'{k} {n}: 가장 많은 틱도 1,200 까지(홍련은 같은 잣대로 1,470 ~ 3,450)', max(c) <= 1200, top); note(f'{k} {n}: 평균 {sum(c) / len(c):.0f}, 가장 많은 틱 {top}, 830 을 넘는 틱 {sum(x > 830 for x in c)}/{len(c)}')
    s.kit_real = False
W.errors()
done()
