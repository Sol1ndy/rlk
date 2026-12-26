"""test_blink.py: 라이덴의 순간이동. 자리와 틱은 모두 약속표(BLINK · SPOTS · BLINKS)에서 셈한다.

    python3 -B test_blink.py <팩> [부분 …]

ticks   패턴 앞 · 패턴 안 · 시험 98 의 순간이동마다: 감춰지고 맞지 않는 틱(1 ~ 보이는 틱 앞), 번개 · 허물 · 옮기는 틱, 도착한 자리(화면에서의 각도 · 거리), 플레이어를 본다,
        꽂힌 번개에서 타격까지 TELL_MIN 넘게 · 다시 보이고 SEEN_MIN 넘게, 끝난 뒤에 남은 것 없음. 플레이어는 서 있거나 걷는다
place   자리마다(일곱 가지) 경기장의 가운데 · 중간 · 끝에서 카메라를 한 바퀴 돌려 가며: 화면 밖(±95도 밖)이나 설 수 없는 자리에 나타나지 않는다. 몸의 방향이 아니라 카메라에서 잰다
edge    경기장의 끝에서 바깥을 보며 패턴 전부: 끝까지 가고 타격이 같은 틱에 닿는다
hurt    감춰진 동안: 평타 · 스킬 · 넉다운 스킬이 아무 일도 하지 않고 패턴이 이어진다. 그 자리에 선 아바타를 밀지 않는다
away    패턴이 끝난 뒤에 물러나는 순간이동(시험 98 의 mid · front 가 번갈아)
"""
from lib import *  # noqa: F401,F403

NAMES = ('ticks', 'place', 'edge', 'hurt', 'away')
PARTS, ONLY = parts(NAMES)
def keys(all_=KEYS): return [k for k in all_ if ONLY is None or k in ONLY]
ATTACK = lambda r: [e for e in r.ev if e['k'] == 'judge']          # noqa: E731


def why(b, i=0, moved=0.0):
    """순간이동 하나의 어긋난 것들"""
    return b['faults'] + [x for x in [spot_why(b['spot'], i, b['at'], b['cam'], b['old'], b['new'], b['key'])] if x]


def order_of(key, b):
    """'lane' 의 몇째 각도부터인가: 지나가며 베기의 b1 은 1, b2 는 2"""
    ev = {v: k for k, v in D[key]['blinks'].items()} if key else {}
    return int(ev[b['pt']][1:]) if b['spot'] == 'lane' and b['pt'] in ev else 0


def rules(key, r, log):
    """번개가 꽂힌 틱과 다시 보인 틱에서 다음 타격까지"""
    hits = sorted(((e['t'], e) for e in r.of('judge')), key=lambda x: x[0]); out, say = [], []
    for b in log:
        nx = next((t for t, e in hits if t > b['bolt'] and e['src'] == 'body'), None)
        if nx is None: continue
        big = any(h.strong for h in API.HITS[key]); need = API.TELL_BIG if big else API.TELL_MIN; t0 = b['t'] if b['spot'] == 'above' else b['bolt']          # 내려꽂기의 첫 신호는 위로 사라지는 것이다
        hold = sum(x['hold'] for x in r.rows if b['t'] < x['t'] <= nx)
        if nx - t0 - hold < need: out.append(f'{b["spot"]}: 알리는 번개에서 타격까지 {nx - t0 - hold}틱')
        if nx - b['seen'] - hold < API.SEEN_MIN: out.append(f'{b["spot"]}: 다시 보이고 {nx - b["seen"] - hold}틱 만에 친다')
        say.append(f'{key} {b["spot"]}: 번개 {nx - b["bolt"] - hold}틱 · 보임 {nx - b["seen"] - hold}틱 뒤에 친다, 자리 {b["ang"]:+.0f}도 {b["d"]:.2f}칸')
    return out, say


# ===================================================================================================== 틱과 자리
def ticks():
    w = World(); ways = {'서서': None, '뒤로 걸으며': lambda w: w.walk(WALK), '옆으로 걸으며': lambda w: w.strafe(WALK)}
    for key in keys():
        p = API.PAT[key]; far = next((x for x in (2.6, 14.0) if not p.rng[0] <= x <= p.rng[1]), None); inside = list(API.BLINKS.get(p.clip, {}).items())
        if far is None and not inside and not p.always: continue
        want = ([p.pre] if p.always or far else []) + [s for _, s in inside]
        with group(f'{key}: 순간이동 {want}, 패턴의 {[D[key]["blinks"][e] for e, _ in inside]} 틱에: 서서 · 뒤로 · 옆으로 걸으며'):
            slip = {}
            for name, f in ways.items():
                r = w.play(key, dist=far or 14.0, move=f, after=30, wait=2); log = blink_log(r.rows, r.ev); bad = [(b['spot'], b['pt'], x) for b in log for x in why(b, order_of(key, b))]
                ck(f'{key} · {name}: 순간이동 {want}', [b['spot'] for b in log] == want, [(b['spot'], b['pt']) for b in log]); ck(f'{key} · {name}: 감춰지는 틱 · 번개 · 허물 · 자리 · 방향', not bad, bad)
                slip[name] = max(b['slip'] for b in log) if log else 0; at = [b['pt'] for b in log if b['pat'] == r.tid]; ck(f'{key} · {name}: 패턴 안에서 부르는 틱', at == [D[key]['blinks'][e] for e, _ in inside], at)
                if name == '서서': q, say = rules(key, r, log); ck(f'{key}: 번개에서 타격까지 {API.TELL_MIN}틱 넘게, 다시 보이고 {API.SEEN_MIN}틱 넘게', not q, q)
                left = w.left(); ck(f'{key} · {name}: 허물도 번개도 남지 않는다', not left and not w.hers() and w.sc('#bk') == 0 and w.sc('#gone') == 0 and API.BODY_TAG in w.body.tags, (left, w.sc('#bk'), w.sc('#gone')))
        for x in say: note(x)
        if max(slip.values()) > .2: note(f'{key}: 고른 자리에서 이만큼 걸어 나온 채 보인다 ' + ' · '.join(f'{k} {v:.2f}칸' for k, v in slip.items()))
    w.errors()


# ===================================================================================================== 자리
def trial(w, sn, spot, i, at, cam, her):
    """담아 둔 때(순간이동을 부르기 바로 앞)에서 아바타를 at 에, 카메라를 cam 으로, 라이덴을 her 에 두고 순간이동 하나"""
    w.back(sn); w.stand(*her); w.put(*at); w.av.rot = [wrap(cam + 137), 0.0]; w.pl.rot = [cam, 0.0]; w.rows.append(w.state()); n, m = len(w.rows), len(w.ev); T = times(spot)
    for _ in range(T['show'] + 8):
        w.tick()
        if w.rows[-1]['bk'] == 0 and any(x['bk'] for x in w.rows[n:]): break
    w.run(1); log = blink_log(w.rows[n - 1:], w.ev[m:]); return next((b for b in log if b['spot'] == spot), None)


def before(w, key, event):
    """key 의 순간이동 event 를 부르기 한 틱 앞까지 돌려 담는다 (event None = 패턴 앞의 것)"""
    p = API.PAT[key]
    if event is None:
        w.ready(2.6 if key in ('pass', 'cast', 'wave') else 14.0, wait=2); w.choose(key); sn = w.snap(); r = w.tick(); assert r['bk'] == 1, f'{key}: 패턴 앞의 순간이동이 없다'; return sn
    w.ready(START[key], wait=2); w.begin(key); at = D[key]['blinks'][event]
    for _ in range(200):
        if w.sc('#pat') == p.tid and w.sc('#pt') == at - 1: return w.snap()
        w.face(); w.tick()
    raise AssertionError(f'{key} {event}: 그 틱에 이르지 못한다')


SPOT_BY = [('front', 'tri', None, 0), *(('front', k, None, 0) for k in AIM), ('mid', 'pass', None, 0), ('far', 'cast', None, 0), ('side', 'turn', 'b1', 0), ('lane', 'pass', 'b1', 1), ('stop', 'pass', 'b3', 0), ('above', 'drop', 'b1', 0)]


def place():
    w = World()
    for spot, key, event, i in SPOT_BY:
        if ONLY and spot not in ONLY and key not in ONLY: continue
        sn = before(w, key, event); bad, homes, n, angs = [], 0, 0, []
        for ring in (0.0, 14.0, 24.4):
            for a in range(0, 360, 30 if ring else 45):
                u = way(200); at = (MID[0] + u[0] * ring, MID[1] + u[1] * ring); cam = (a + 200) % 360; d = 14.0 if spot == 'front' else 2.6 if event is None else 3.0          # 라이덴은 가운데 쪽에 있다
                v = way(20 if ring else 200); her = (at[0] + v[0] * d, at[1] + v[1] * d); b = trial(w, sn, spot, i, at, cam, her); n += 1
                if b is None: bad.append((ring, a, '순간이동이 없다')); continue
                homes += b['home']; angs += [] if b['home'] else [b['ang']]; q = why(b, i)
                if q: bad.append((ring, a, q))
        ck(f'{spot}({key}): 카메라 {n}방향, 경기장의 가운데 · 중간 · 끝: 자리가 약속대로', not bad, (len(bad), bad[:4])); note(f'{spot}({key}): 설 자리가 없어 제자리에 다시 나타난 것 {homes}/{n}, 그 밖의 각도 {min(angs, default=0):+.0f} ~ {max(angs, default=0):+.0f}, 카메라의 줄에서 {BESIDE[0]}도 안에 선 것 {sum(abs(a) < BESIDE[0] - 1 for a in angs)}')
    w.errors()


# ===================================================================================================== 경기장의 끝
def edge():
    w = World()
    for key in keys([k for k in KEYS if D[k]['hits']]):
        bad, how = [], []
        for ring, cam in ((24.4, 0), (24.4, 90), (24.4, 180)):          # 바깥을 본다 · 옆을 본다 · 가운데를 본다
            u = way(250); at = (MID[0] + u[0] * ring, MID[1] + u[1] * ring); w.ready(2.6, wait=2); her = way(70); st = START[key]; w.stand(at[0] + her[0] * st, at[1] + her[1] * st); w.put(*at); w.face(); w.heal(); e0, r0 = w.begin(key); c = (250 + cam) % 360
            for _ in range(D[key]['len'] + 30):
                w.pl.rot = [c, 0.0]; w.tick()
                if w.sc('#pat') == 0 and any(x['pat'] == D[key]['tid'] for x in w.rows[r0:]): break
            r = Run(w, key, e0, r0, None, True); log = blink_log(r.rows, r.ev); q = [x for b in log for x in b['faults']]; got = r.hits
            lone = log and log[-1]['home'] and r.at(D[key]['hits'][-1]) and r.at(D[key]['hits'][-1])['d'] > 3.9          # 설 자리가 없어 제자리에 다시 나타났고 걸어서는 닿지 못했다: 약속대로 헛친다
            if got != list(D[key]['hits'])[:-1 if lone else None]: bad.append((cam, '타격', got, [round(r.at(h)['d'], 2) if r.at(h) else None for h in D[key]['hits']]))
            if q: bad.append((cam, q))
            if any(off(*x['pos']) > API.WALK + .1 for x in r.rows): bad.append((cam, '경기장 밖'))
            how.append((cam, [f'{b["spot"]} {"제자리" if b["home"] else format(b["ang"], "+.0f")}' for b in log] + ([f'→ 마지막 타는 {r.at(D[key]["hits"][-1])["d"]:.1f}칸 앞에서 헛친다'] if lone else [])))
        ck(f'{key}: 경기장의 끝에서도 같은 틱에 닿는다', not bad, bad); note(f'{key}: ' + ' · '.join(f'{c}도 {q}' for c, q in how if q))
    w.errors()


# ===================================================================================================== 감춰진 동안
def hurt():
    w = World(kit=False)
    for key, event in (('flash', 'b1'), ('pass', 'b1'), ('pass', 'b2'), ('drop', 'b1'), ('cast', 'b1'), ('turn', 'b1'), ('tri', None)):
        if ONLY and key not in ONLY: continue
        sn = before(w, key, event); bad = []; T = times(D[key]['blinks'][event] and API.BLINKS[API.PAT[key].clip][event] if event else 'front')
        w.back(sn); n0 = len(w.rows); w.run(T['show'] + 24, lambda: {}); ref = [(x['pat'], x['pt']) for x in w.rows[n0:]]; hits0 = [e['pt'] for e in w.ev if e['k'] == 'hz' and e['src'] == 'body']
        for name, k in (('평타', dict(basic=1)), ('스킬', dict(skill=1)), ('넉다운 스킬', dict(skill=1, down=1))):
            for q in range(1, T['show']):
                w.back(sn); n = len(w.rows); w.run(q + 1); h, b = w.B('mhpC'), w.B('bal')
                if not w.rows[-1]['gone']: bad.append((name, q, '감춰져 있지 않다')); continue
                strike(w, 400, **k); w.run(T['show'] + 24 - q - 1); got = [(x['pat'], x['pt']) for x in w.rows[n:]]
                if w.B('mhpC') != h or w.B('bal') != b: bad.append((name, q, '피해', h - w.B('mhpC'), b - w.B('bal')))
                if got != ref or w.sc("#kd") or w.sc("#skc") or w.sc("#skd"): bad.append((name, q, "패턴이 달라졌다", next(((i, x, y) for i, (x, y) in enumerate(zip(got, ref)) if x != y), (len(got), len(ref))), w.sc("#kd"), w.sc("#skc"), w.sc("#skd")))
        ck(f'{key} {event or "앞"}: 감춰진 {T["show"] - 1}틱 동안 평타 · 스킬 · 넉다운 스킬이 아무 일도 하지 않는다', not bad, bad[:5])
        # 그 자리에 선 아바타를 밀지 않는다
        w.back(sn); w.run(2); old = w.rows[-2]['pos']; w.put(old[0] + .3, old[1]); p0 = tuple(w.av.pos); push = []
        for q in range(2, T['show']):
            w.tick()
            if math.dist(p0, w.av.pos) > .01 and w.rows[-1]['gone']: push.append((q, fmt(w.av.pos)))
            p0 = tuple(w.av.pos)
        ck(f'{key} {event or "앞"}: 보이지 않는 몸이 아바타를 밀지 않는다', not push, push)
    w.errors()


# ===================================================================================================== 물러나기
def away():
    w = World(); w.ready(2.6, wait=2); n, m = len(w.rows), len(w.ev); seq = []
    for i in range(6):
        w.test(98)
        for _ in range(30): w.face(); w.tick()
    log = blink_log(w.rows[n:], w.ev[m:]); bad = [(b['spot'], x) for b in log for x in why(b)]
    ck('시험 98: 물러나고(mid) 다가오기(front)를 번갈아 여섯 번', [b['spot'] for b in log] == ['mid', 'front'] * 3, [b['spot'] for b in log]); ck('시험 98: 순간이동마다 약속대로', not bad, bad)
    ck('시험 98: 온 자리에서 자세를 잡는 클립 arrive', len([e for e in w.ev[m:] if e['k'] == 'play' and e['n'] == 'arrive']) >= 3, [e['n'] for e in w.ev[m:] if e['k'] == 'play'][:12]); ck('시험 98: 남은 것이 없다', not w.left() and w.idle(), (w.left(), w.rows[-1]))
    # 몸(아바타)의 방향이 아니라 카메라에서 잰다
    got = []
    for turn in (0, 60, -60, 180):
        w.ready(2.6, wait=2, cam=turn); w.av.rot = [wrap(w.pl.rot[0] + 90), 0.0]; n, m = len(w.rows), len(w.ev); w.test(98); w.run(12); log = blink_log(w.rows[n:], w.ev[m:]); got.append((turn, log and round(log[0]['ang']), [x for b in log for x in why(b)] if log else '없다'))
    ck('카메라가 보는 쪽에서 자리를 고른다(아바타의 방향은 상관없다)', all(not q for _, _, q in got) and all(a is not None and abs(a) <= 29 for _, a, _ in got), got)
    w.errors()


for part in PARTS: globals()[part]()
done()
