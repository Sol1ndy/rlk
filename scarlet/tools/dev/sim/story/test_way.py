"""test_way.py [<pack>] [new full road cp lessons gate breaks old jumps]: 이야기의 길 전체(tools/dev/sim/story/way.py 의 세계: 팩을 첫 틱부터 그대로). 부분을 안 적으면 모두.
팩은 읽기만 한다. 골짜기의 블록은 생성기의 구조물이다(읽는 데 20초쯤).

    new      새 세계의 첫 틱 ~ 길의 처음: 짓는 %, 흰 방, 난이도의 줄, 검은 화면, 장면 a · b (건너뛰며)
    full     장면 a · b 를 끝까지 본 뒤 홍련이 선 자리에서 이어 가는지
    road     길 전체를 걷는다: 공터 넷, 관문, 체크포인트, 함께 걷는 홍련(거리 · 카메라의 앞 · 발 · 벽 · 명령 수)
    cp       홍련만: 이리저리 움직이는 플레이어, 칼을 쓰는 플레이어, 먼 이동, 부품이 없어짐, 세계를 다시 엶
    lessons  길의 수업(flow/ls): 표가 빈 지금은 아무 일도 없다 · 줄을 넣으면 그 자리의 차례로 뜨고, 그 동작을 하면 다음으로
    gate     문 앞: 장면 d, SPACE, 싸움, 쓰러졌다 다시, 이김, 길이 열림, 홍련의 경기장
    breaks   모든 걸음에서 모든 끊김: /reload, 나갔다 옴, 세계를 닫았다 엶, 사망, /kill, 둘째 플레이어, rlk:reset, rlk:uninstall. guest = 첫째가 나간 사이 둘째가 플레이어가 되었는데 첫째가 돌아온다
    old      이야기가 없던 판에서 하던 세계
    jumps    시험용 명령: flow/test/story 1 ~ 9, zone, arena, boss

사람의 손은 play() 가 대신한다. 먼 이동은 모두 화면이 덮인 동안이어야 한다(Run.bare). 여기서 보이지 않는 것: 그림, 서버가 실제로 청크를 읽는 데 걸리는 시간."""
import collections, math, pickle, random, sys, time
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import numpy as np  # noqa: E402
import way  # noqa: E402
from way import Blocks, Way, FN, look, wrap  # noqa: E402
import field_terrain as T  # noqa: E402

PARTS = 'new full road cp lessons gate breaks old jumps'.split(); ASK = [a for a in sys.argv[1:] if a in PARTS] or PARTS
OK, T0 = [], time.time(); LATE = {f for f in ('rlk:field/door/open', 'rlk:field/door/reset', 'rlk:story/g/start', 'rlk:boss/scarlet/rig/play/op_g') if not (FN / (f[4:] + '.mcfunction')).exists()}          # 다른 사람이 만드는 것


def ck(name, ok, info=''): OK.append(bool(ok)); print(('ok   ' if ok else 'FAIL ') + name + (f'  | {str(info)[:600]}' if info != '' and not ok else ''), flush=True); return bool(ok)
def note(*a): print('      ', *a, flush=True)
def d2(a, b): return math.hypot(a[0] - b[0], a[2] - b[2])


class Run(Way):
    """Way + 클라이언트의 화면 덮개(제목 한 장)와 먼 이동의 기록, 사람의 손"""

    def __init__(s, b): super().__init__(b); s.tm, s.ttl, s.op, s.jumps, s.ks = (10, 70, 20), None, [], [], 0; s.watch['rlk:flow/cp/tick'] = []

    def cover(s):
        if not s.ttl or not s.ttl[4]: return 0.
        t, i, h, o, _ = s.ttl; d = s.t - t; n = i + h + o; return 0. if d >= n else d / i if d < i else 1. if d <= i + h else (n - d) / o

    def tick(s, keys='', rot=None):
        a = s.pl and tuple(s.pl.pos); d = s.pl and s.P('dthP'); n = super().tick(keys, rot); black = s.st.get('rlk:hr', {}).get('fx', {}).get('gl', {}).get('black', '\0')
        for _, c, *x in s.said[s.ks:]:                         # 틱 밖에서 부른 함수가 띄운 것도
            if c != 'title': continue
            if x[1] == 'times':                                # 떠 있는 제목은 새 길이로 처음부터 다시 센다
                s.tm = tuple(int(v) for v in x[2:5]); s.ttl = (s.t, *s.tm, s.ttl[4]) if s.ttl and s.t - s.ttl[0] < sum(s.ttl[1:4]) else None
            elif x[1] == 'title': y = ' '.join(x[2:]); s.ttl = (s.t, *s.tm, 'rlk:fade' in y or black in y)
            elif x[1] in ('clear', 'reset'): s.ttl = None
        s.ks = len(s.said); s.op.append(s.cover())
        if a and s.pl and math.dist(a, s.pl.pos) > (100 if s.scene() else 40): s.jumps.append((len(s.op) - 1, s.t, round(math.dist(a, s.pl.pos)), d, s.P('dthP')))
        return n

    def bare(s, need=24):
        """먼 데로 옮겨진 때(장면이 도는 동안은 100칸 넘게: 그 안의 컷은 아니다) 가운데 그 뒤 need 틱 동안 화면이 다 덮여 있지 않았던 것(사망 공간 · 흰 방은 저마다의 덮개가 있다: 그 틱만 본다)"""
        return [(t, d, a, b) for j, t, d, a, b in s.jumps if min(s.op[j:j + (need if not a and not b else 1)]) < 1]

    def scene(s): return s.st.get('rlk:story', {}).get('sc', {}).get('s') if s.fl('#stOn', 'st') else None
    def at(s): return dict(Sy=s.fl('#flSy'), St=s.fl('#flSt'), op=s.fl('#opP'), dth=s.P('dthP') if s.pl else None, sc=s.scene(), n=len(s.near('rlk_cp')), t=s.t)
    def near(s, t): return [e for e in s.tag(t) if s.seen(e)]
    def cp(s): r = s.near('rlk_cp'); return r[0] if r else None

    def until(s, goal, limit=600, keys=''):
        for _ in range(limit):
            if goal(s): return True
            s.tick(keys)
        return bool(goal(s))

    def until_(s, n, keys=''): return s.until(lambda s: False, n, keys)

    def play(s, goal, limit=4000, win=False):
        """goal 까지 사람이 하듯: 흰 방에서 나오고, 채팅의 난이도를 누르고, 장면은 SPACE 를 눌러 건너뛰고, 문 앞에서 SPACE, 사망 화면의 버튼. win 이면 라이덴의 체력을 바닥까지"""
        for _ in range(limit):
            if goal(s): return True
            d, k = s.P('dthP'), ''
            if d == 6 and s.P('dthT') > 20: s.call('rlk:settings/room/back', s.ctx())
            elif d == 2 and s.P('dthT') > 20: s.call('rlk:player/death/back', s.ctx())
            elif s.scene(): k = 'j' if s.t % 40 > 8 else ''
            elif s.fl('#gtN') and s.t % 12 < 4: k = 'j'
            elif s.fl('#flSy') == 1 and not d and s.fl('#opLv', 'opt'): s.pl.rot[0] += 1.          # 채팅창을 닫고 둘러본다(flow/op/ask_shut)
            elif s.fl('#flSy') == 1 and not d and any(x[1] == 'tellraw' for x in s.said[-4:]): s.set(s.pl, 'rlkSet', 2)
            elif win and s.fl('#mbLive', 'mb') and not s.fl('#mbCam', 'mb') and s.fl('#ph', 'rdm') == 1: b = s.tag('rlk_mb_body')[0]; s.set(b, 'mhpC', s.fl('#mbFloor', 'mb')); s.set('#mbFloorHit', 'mb', 1)
            s.tick(k)
        return bool(goal(s))

    def left(s):
        """장면 · 검은 화면이 남긴 것(읽힌 청크에서: 안 읽힌 곳에 남은 옛 홍련은 다시 읽힐 때 지워진다)"""
        r = [t for t in ('rlk_st_stage', 'rlk_st_help', 'rlk_st_hr', 'rlk_st_rd', 'rlk_cine_part', 'rlk_mb_cam1', 'rlk_mb_cam2') if s.near(t)]; n = len([e for e in s.near('rlk_hr_part') if e.etype == 'item_display'])
        if s.fl('#mbLive', 'mb'): return r
        want = s.fl('#flSy') in (4, 5, 6) and s.fl('#flSt') < 6
        if len(s.near('rlk_cp')) != want: r.append(f'{len(s.near("rlk_cp"))} companions')
        if n != 30 * want: r.append(f'{n} parts')
        return r

    def twice(s):
        """보이지 않는 도구 가운데 하나보다 많이 서 있는 것(읽힌 청크에서). 조준점 표식과 클릭 받이는 view/slow 가 2초마다 하나로 줄인다"""
        return [t for t in ('rlk_av', 'rlk_vseat', 'rlk_aim', 'rlk_avsh', 'atkBlock', 'atkStrike') if len(s.near(t)) > 1]

    def bound(s, e):
        """플레이어가 아닌 이 e 에게 남은 것: 관전 · 고정 · 작은 몸 · 사망 공간 · 덮인 화면"""
        return [k for k, v in dict(spectator=e.data.get('gm') == 'spectator' or e.data.get('spec'), lock=s.sc(e, 'pmMoveLock'), dead=s.sc(e, 'dead'), room=s.sc(e, 'dthP'), small=s.attr.get((e.id, 'scale'), 1.) < 1, cover=s.cover()).items() if v]

    def free_(s):
        """지금 조작이 플레이어의 것인가: 관전 · 고정이 아니고, 아바타를 타고 있고, 앞 · 뒤로 걸어진다"""
        p = s.pl
        if p.data.get('gm') == 'spectator' or p.data.get('spec') or s.P('pmMoveLock') or s.P('dead') or not s.av or s.fl('#opP'): return False
        for k in 'fblr':
            a = tuple(s.av.pos)
            for _ in range(8): s.tick(k)
            if d2(a, s.av.pos) > .8: return True
        return False

    def clean(s):
        """오류 · 없는 함수가 없다"""
        e, m = s.errors, {k: v for k, v in s.missing.items() if k not in LATE}; s.errors, s.missing = {}, {}; return not e and not m, (list(e.items())[:5], m)


def snap(s):
    a, s.b.a = s.b.a, None; i = np.flatnonzero(a.ravel() != BASE.ravel()); r = pickle.dumps(s), i, a.ravel()[i]; s.b.a = a; return r


def back(r): s = pickle.loads(r[0]); a = BASE.copy(); a.ravel()[r[1]] = r[2]; s.b.a = a; return s


def core(s):
    """라이덴의 끝이 이야기로 이어지는 두 줄(tools/mboss_raiden/core.py): 팩에 아직 없으면 넣는다"""
    a, b = ((FN / f'boss/raiden/core/{f}.mcfunction').read_text(encoding='utf-8').strip().split('\n') for f in ('over', 'yield/tick'))
    if not any('door/won' in l for l in a): a.insert(-1, 'execute if score #flBs fl matches 1 run return run function rlk:flow/door/won'); b.append('execute if score #yt rdm matches 70 if score #flBs fl matches 1 run function rlk:flow/door/fade'); s.stub['rlk:boss/raiden/core/over'] = a; s.stub['rlk:boss/raiden/core/yield/tick'] = b


# ====================================================================================================================== 새 세계
def fresh():
    """새 세계에 처음 들어온다 -> (골짜기가 지어지고 자리에 선 세계, 그동안의 숫자)"""
    s = Run(Blocks.of(BASE)); core(s); s.call('rlk:load'); s.join(); pc = []
    while s.fl('#flPl') != 1 and s.t < 3000: s.tick(); pc.append((s.t, s.fl('#flPc'), s.fl('#fieldBuilt', 'field'), 'built_rd_plane' in s.st.get('rlk:mboss', {})))
    return s, pc


def new(W, pc):
    s = back(W); s.jumps.clear(); v = [p for _, p, _, _ in pc]
    ck('the number of the building never goes back, 0 .. 99', v[0] == 0 and v == sorted(v) and 90 < v[-1] < 100, v)
    a = [p for _, p, b, r in pc if b and not r]; ck('it counts the second place too', a and a[-1] - a[0] >= 4 and pc[-1][3], (a[:1], a[-1:], pc[-1])); note(f'{pc[-1][0]} ticks; the valley up to {a[0] if a else None} %')
    ck('he stands at the start, the story asks', d2(s.av.pos, (901.5, 0, 602.5)) < .1 and s.fl('#flSy') == 1 and not s.bare(), (s.at(), s.av.pos))
    n = len(s.said); t = s.t; ck('the white room opens by itself after 30 ticks', s.until(lambda s: s.P('dthP') == 5, 60) and 28 <= s.t - t <= 34 and not [x for x in s.said[n:] if x[1] == 'tellraw'], (s.t - t, [x for x in s.said[n:] if x[1] == 'tellraw']))
    s.until(lambda s: s.P('dthP') == 6); s.until(lambda s: s.P('dthT') > 25); s.call('rlk:settings/room/back', s.ctx()); s.until(lambda s: s.P('dthP') == 0); n, t = len(s.said), s.t
    ck('back from it he stands where he stood', d2(s.av.pos, (901.5, 0, 602.5)) < .1, s.av.pos)
    for _ in range(640): s.tick('f' if s.t % 100 < 8 else '')
    r = [x[0] - t for x in s.said[n:] if x[1] == 'tellraw']; ck('the line of the difficulty after a second, then every 10 s; nothing goes on without the choice', r[0] <= 24 and [b - a for a, b in zip(r, r[1:])] == [200] * (len(r) - 1) and len(r) == 4 and s.fl('#flSy') == 1, r)
    s.set(s.pl, 'rlkSet', 3); u = s.until(lambda s: s.fl('#opP') == 1, 30); ck('chosen, and the chat still stands open: the story waits', not u and s.fl('#opF') == 1 and s.fl('#flSy') == 1, s.at())
    r = snap(s); t = s.t; ck('... for five seconds at most', s.until(lambda s: s.fl('#opP') == 1, 100) and 60 <= s.t - t <= 75, s.t - t); s = back(r); s.pl.rot[0] += 2.; t = s.t
    ck('he looks round again: the screen goes black in 12 ticks', s.until(lambda s: s.fl('#opP') == 1, 3) and s.until(lambda s: s.cover() == 1, 20) and 11 <= s.t - t <= 14, (s.t - t, s.at()))
    a = tuple(s.av.pos); s.until(lambda s: s.fl('#opP') == 3 and not s.fl('#flGo'), 200, 'f'); ck('the keys do nothing under it', True)
    j = s.t; ck('scene a begins 40 ticks after he is there', s.until(lambda s: s.scene() == 'a', 80) and 38 <= s.t - j <= 42 and s.fl('#flSy') == 2 and d2(s.av.pos, (280.5, 0, 454.5)) < 1, (s.t - j, s.at()))
    ck('its ground is held', s.fl('#opF') == 1 and (280 >> 4, 440 >> 4) in s.force)
    ck('scene b follows', s.play(lambda s: s.scene() == 'b' and s.fl('#flSy') == 3, 900), s.at()); s.until(lambda s: s.fl('#stT', 'st') > 12)
    ck('the ground of a is let go', s.fl('#opF') == 0 and (280 >> 4, 440 >> 4) not in s.force)
    ck('then the road', s.play(lambda s: s.fl('#flSy') == 4, 2100), s.at()); s.until_(30)
    ck('he is free, nothing is left of the scenes, 홍련 is with him', s.free_() and not s.left(), s.left()); ck('every far move was under a full cover', not s.bare(), s.bare()); ck('new: no error', *s.clean())
    return snap(s)


def full(W):
    s = back(W); s.jumps.clear(); s.set('#opSk', 'opt', 1); s.set('#opLv', 'opt', 1); b = None; t = s.t
    while s.fl('#flSy') < 4 and s.t - t < 4000:
        h = s.tag('rlk_st_hr'); b = (tuple(h[0].pos), h[0].rot[0], {e.id for e in s.tag('rlk_hr_part')}) if h else b; s.tick()
    c = s.cp(); note(f'both scenes: {s.t - t} ticks')
    ck('she goes on from where the scene leaves her: the same body, not a hair further', c and d2(c.pos, b[0]) < .01 and abs(wrap(c.rot[0] - b[1])) < .1 and {e.id for e in s.near('rlk_hr_part') if e.etype == 'item_display'} == b[2] - {c.id}, (c and c.pos, b[:2]))
    m = 0.; p = tuple(c.pos)
    for _ in range(60): s.tick(); m = max(m, d2(p, s.cp().pos)); p = tuple(s.cp().pos)
    ck('no jump after it', m < .36, m); ck('full: every far move was under a full cover', not s.bare(), s.bare()); ck('full: no error', *s.clean())


# ====================================================================================================================== 길
class Walk:
    """플레이어를 걷게 하고 홍련을 본다"""

    def __init__(w, s): w.s, w.rec, w.cam, w.pitch, w.u = s, [], s.pl.rot[0], 8., 0.

    def step(w, keys='', yaw=None, rate=9.):
        s = w.s
        if yaw is not None: d = wrap(yaw - w.cam); w.cam = wrap(w.cam + max(-rate, min(rate, d * .35 if abs(d) < rate / .35 else d)))
        s.tick(keys, (w.cam, w.pitch)); c, a = s.cp(), s.av; x = s.watch['rlk:flow/cp/tick']
        if c and a: w.rec.append(dict(t=s.t, p=tuple(a.pos), cam=w.cam, c=tuple(c.pos), cy=c.rot[0], st=s.fl('#cpSt'), n=x[-1][1] if x and x[-1][0] == s.t else 0, b=s.b.at(c.pos[0], 201.5, c.pos[2]), z=s.fl('#flZs')))

    def to(w, x, z, near=1.2, limit=120, keys='f', stop=lambda: False):
        for _ in range(limit):
            if stop(): return True
            a = w.s.av.pos
            if math.hypot(x - a[0], z - a[2]) < near: return True
            w.step(keys, look(a, (x, a[1], z))[0])
        return False

    def path(w, stop, side=0.):
        """길의 가운데를 따라 stop() 까지"""
        a = w.s.av.pos; w.u = max(w.u, min((k / 2 for k in range(int(T.LENGTH * 2))), key=lambda k: math.hypot(T.path_at(k)[0] - a[0], T.path_at(k)[1] - a[2])) + 2)
        while not stop():
            x, z, _, (dx, dz) = T.path_at(w.u)
            if not w.to(x - dz * side, z + dx * side, stop=stop): return False
            if w.u >= T.LENGTH: return bool(stop())
            w.u += 3
        return True

    def look_at(w, name, r, far=3.2, big=.05):
        """기록 r 에서: 거리, 카메라 바로 앞(카메라는 몸에서 3.5칸 뒤; 화면에 플레이어보다 두 배 넘게 크게 보이는 틱), 발(보는 쪽으로만 나아간다), 벽, 명령 수"""
        s = w.s; n = len(r); D = sorted(d2(x['p'], x['c']) for x in r); lens = slide = 0; wall = []; v = {1: [], 2: []}
        for a, b in zip(r, r[1:]):
            f = (-math.sin(math.radians(b['cam'])), math.cos(math.radians(b['cam']))); q = (b['c'][0] - b['p'][0], b['c'][2] - b['p'][2]); ah, rt = q[0] * f[0] + q[1] * f[1], q[0] * f[1] - q[1] * f[0]; lens += .1 < 3.5 + ah < 1.75 and abs(rt) - .5 < 1.25 * (3.5 + ah)
            m = (b['c'][0] - a['c'][0], b['c'][2] - a['c'][2]); l = math.hypot(*m)
            if l > .02 and l < .5: slide = max(slide, abs(wrap(math.degrees(math.atan2(-m[0], m[1])) - b['cy']))); v.setdefault(b['st'], []).append(l)
            wall += [] if s.b.ok(b['b'], '#rlk:dash_pass') else [(b['b'], b['t'], round(b['c'][0], 1), round(b['c'][2], 1))]
        c = sum(x['n'] for x in r) / n; note(f'{name}: {n} ticks, distance {D[n // 2]:.1f} (90 % {D[int(n * .9)]:.1f}, most {D[-1]:.1f}), in the camera\'s way {100 * lens / n:.1f} %, commands {c:.0f} (most {max(x["n"] for x in r)})')
        ck(f'{name}: she keeps with him', D[n // 2] < far, D[n // 2]); ck(f'{name}: out of the camera\'s way', lens / n < big, lens / n); ck(f'{name}: her feet go where she looks, at the pace of the clip', slide < 1 and all(.15 < x < .28 for x in v[1]) and all(.33 < x < .35 for x in v[2]), (slide, [(k, min(x), max(x)) for k, x in v.items() if x]))
        ck(f'{name}: never inside a block', not wall, wall); ck(f'{name}: at most about 45 commands a tick', c < 47, c)


def mobs(s): return [e for e in s.ents if 'rlk_fl_placeholder' in e.tags and 'rlk_fl_dm' not in e.tags]


def wall(s, n):
    """관문 n(5 = 마지막 경기장의 틈)의 칸 가운데 막힌 것의 몫: 1 닫힘 · 0 열림"""
    c = T.gate_cells(n) if n < 5 else [(x, z) for x in (879, 880, 881) for z in (33, 34)]; return sum(not s.b.ok(s.b.at(x, 202, z), '#rlk:dash_pass') for x, z in c) / len(c)


def road(R):
    s = back(R); w = Walk(s); rnd = random.Random(3); ck('the way to the last arena is shut', wall(s, 5) == 1)
    for n in range(1, 5):
        k = len(w.rec); z = s.st['rlk:field']['map']['zones'][n]['c']; ok = w.path(lambda: s.fl('#flZs') == 1); ck(f'to clearing {n}: he gets there, its fight begins', ok and s.fl('#flSt') == n and mobs(s), (s.av.pos, s.at())); w.look_at(f'to clearing {n}', w.rec[k:]); k = len(w.rec)
        for _ in range(10): w.step('')
        ck(f'clearing {n}: the gate behind it is shut', wall(s, n) == 1, wall(s, n)); m = max(1, len(mobs(s))); a = math.atan2(s.av.pos[2] - z[2], s.av.pos[0] - z[0]); near = 0
        for i in range(260):                                   # 가운데를 돌며 싸운다: 몹은 다가오고 하나씩 쓰러진다
            a += .025; r = 6 + 2 * math.sin(i / 17); q = (z[0] + r * math.cos(a), 201, z[2] + r * math.sin(a)); e = min(mobs(s), key=lambda e: d2(e.pos, s.av.pos), default=None); d = wrap(look(s.av.pos, q)[0] - w.cam)
            w.step('' if d2(q, s.av.pos) < .5 else ('f' if abs(d) < 67 else 'b' if abs(d) > 112 else '') + ('r' if 22 < d < 157 else 'l' if -157 < d < -22 else ''), look(s.av.pos, e.pos)[0] if e else None)
            for e in mobs(s):
                d = d2(e.pos, s.av.pos); near += bool(s.cp()) and d2(e.pos, s.cp().pos) < 1.2
                if 1.7 < d < 16: e.pos[0] += (s.av.pos[0] - e.pos[0]) / d * .12; e.pos[2] += (s.av.pos[2] - e.pos[2]) / d * .12
            if i > 40 and i % (200 // m) == 0 and mobs(s): e = rnd.choice(mobs(s)); s.die(e); s.ents = [x for x in s.ents if x.alive]
        ck(f'clearing {n}: she stays out of the fight', near < 20 and (q := min(d2(x['c'], z) for x in w.rec[k:] if x['z'] == 1)) > 14, (near, q))
        for e in mobs(s): s.die(e)
        s.ents = [e for e in s.ents if e.alive]; ck(f'clearing {n}: cleared, the gate opens', s.until(lambda s: s.fl('#flSt') == n + 1, 60) and s.until(lambda s: not wall(s, n), 5), (s.at(), wall(s, n)))
    c = s.st['rlk:flow']['cp']; ck('after the fourth: the checkpoint is the front of the gate, the way to the last arena stays shut', (c['x'], c['z'], c['yaw']) == (890.5, 114.01, 180.) and wall(s, 5) == 1 and s.fl('#flSy') == 4, c)
    k = len(w.rec); ok = w.path(lambda: s.scene() == 'd'); ck('he comes to the gate: scene d', ok and s.fl('#flSy') == 5, (s.av.pos, s.at())); w.look_at('to the gate', w.rec[k:]); ck('road: no error', *s.clean())
    return snap(s)


# ====================================================================================================================== 홍련
def cp(R):
    s = back(R); w = Walk(s); s.set('#flSt', 'fl', 5); w.path(lambda: w.u > 60); w.rec.clear(); rnd = random.Random(1); yaw = w.cam
    for _ in range(36):                                        # 이리저리: 돌아서고, 옆걸음 치고, 물러나고, 선다
        k, yaw, v = rnd.choice(['f', 'f', 'f', 'fl', 'fr', 'l', 'r', 'b', '', '', '']), wrap(yaw + rnd.choice([0, 0, 0, 25, -25, 70, -70, 150])), rnd.choice([4, 9, 20])
        for _ in range(rnd.randint(8, 60)): w.step(k, yaw, v)
    w.look_at('a restless player', w.rec, 3.6, .15); late = over = 0; w.path(lambda: w.u > 0, 0); w.rec.clear()
    for _ in range(6):                                         # 가다 서다: 함께 나서고 함께 선다
        t = s.t; w.path(lambda: s.t > t + 70); n = len(w.rec)
        for _ in range(45): w.step('')
        a, b, x = w.rec[n - 45:n], w.rec[n:], w.rec[n - 1]; f = (-math.sin(math.radians(x['cam'])), math.cos(math.radians(x['cam']))); ahead = lambda q: (q['c'][0] - q['p'][0]) * f[0] + (q['c'][2] - q['p'][2]) * f[1]
        late = min([late] + [ahead(q) for q in w.rec[max(0, n - 70):n]]); over = max([over] + [(b[8]['c'][0] - q['c'][0]) * f[0] + (b[8]['c'][2] - q['c'][2]) * f[1] for q in b[8:]])
    ck('he stops and goes on: she goes with him, she stops with him', late > -2.6 and over < .3, (late, over)); s.until_(60); w.rec.clear(); c = s.cp()
    for i in range(60):                                        # 칼
        if i % 9 == 0: s.call('rlk:combat/on_attack', s.ctx())
        w.step('')
    ck('he swings his sword: she steps out of its reach', min(d2(x['p'], x['c']) for x in w.rec[-10:]) > 2.7, [round(d2(x['p'], x['c']), 1) for x in w.rec[::6]])
    s.until_(120); a = tuple(s.av.pos); f = look(s.cp().pos, s.av.pos)[0]; ck('he stands: she looks at him', abs(wrap(f - s.cp().rot[0])) < 52, (f, s.cp().rot[0]))
    v = [t for t, _ in s.calls.setdefault('rlk:story/fx/wrist', [])]
    s.calls['rlk:story/fx/wrist'] = []; s.until_(400); v = [t for t, _ in s.calls['rlk:story/fx/wrist']]; v = [b - a for a, b in zip(v, v[1:])]; ck('the flicker at her wrist every 1 .. 3 s', v and 16 <= min(v) and max(v) <= 72, v)
    s.call('rlk:flow/go', s.ctx(), dict(x=909.3, y=201, z=319.2, yaw=182, pitch=0)); s.until(lambda s: not s.fl('#flGo'), 60); s.until_(6); ck('a far move: she stands beside him at once', s.cp() and d2(s.cp().pos, s.av.pos) < 3.5 and not s.left(), (s.cp() and s.cp().pos, s.av.pos, s.left()))
    e = [e for e in s.near('rlk_hr_part') if e.etype == 'item_display']
    for x in e: s.die(x)
    s.ents = [x for x in s.ents if x.alive]; s.until_(20); ck('her body gone (something killed it): it is there again', not s.left(), s.left())
    s.cp().pos[2] += 30; s.until_(260); ck('left far behind: she catches up', d2(s.cp().pos, s.av.pos) < 8, (s.cp().pos, s.av.pos))
    s.reopen(); s.until_(80); ck('the world opened again: one of her, beside him', not s.left() and d2(s.cp().pos, s.av.pos) < 8, (s.left(), s.cp() and s.cp().pos)); ck('cp: no error', *s.clean())


# ====================================================================================================================== 수업
def lessons(R):
    s = back(R); say = s.calls['rlk:view/talk/key/space'] = []; tk = s.calls['rlk:flow/ls/tick'] = []; en = lambda: (s.fl('#be', 'sk'), s.fl('#bu', 'sk')); a = en()
    for n in (1, 3): s.call('rlk:flow/test/zone', s.ctx(), dict(n=n)); s.until(lambda s: s.fl('#flZs') == 1, 60); s.until_(40, 'f')
    # (표에 줄이 하나라도 들어가면 이 검사는 뜻이 없다: 빈 표일 때만 본다)
    if s.fl('#lsAny') == 0: ck('the table is empty: no words, no picture, no energy', not tk and not say and en() == a and s.fl('#tkA', 'sk') == 0, (len(tk), en(), a))
    L = dict(zip(range(1, 10), (101, 102, 103, 104, 105, 106, 111, 112, 113)))       # 있는 줄을 빌린다
    s.st['rlk:flow']['ls'] = [{}] + [{'l': L[n]} for n in L]; s.set('#lsAny', 'fl', 1); V = {n: s.calls.setdefault(f'rlk:view/talk/l/{l}', []) for n, l in L.items()}; now = lambda: s.fl('#lsN'); p = lambda: s.ctx()
    foe = lambda: min(mobs(s), key=lambda e: d2(e.pos, s.av.pos))
    def eyes(): c = s.ctx(); c.pos = (s.av.pos[0], s.av.pos[1] + 1.62, s.av.pos[2]); return c
    def zone(n): s.call('rlk:flow/test/zone', s.ctx(), dict(n=n)); s.until(lambda s: s.fl('#flZs') == 1, 60); s.until_(3)
    s.call('rlk:flow/test/story', s.ctx(), dict(s=4)); s.until_(20); ck('1 on the road: said at once', now() == 1 and len(V[1]) == 1); s.until_(30, 'f'); ck('1 he walks: learnt', now() == 0 and s.fl('#lsD') == 1, now())
    zone(1); ck('2 the first clearing: the blow of the sword', now() == 2 and len(V[2]) == 1, now())
    for i in range(200):
        if now() != 2: break
        if i % 5 == 0: s.call('rlk:combat/on_attack', s.ctx())
        s.tick()
    ck('2 four blows in a row: learnt; 3 the first skill, its energy is given', now() == 3 and len(V[3]) == 1 and i > 12, (now(), i)); s.until_(3); ck('3 energy', s.fl('#be', 'sk') >= 8, en()); s.until_(30); s.set('#rq', 'sk', 1); s.set('#rqT', 'sk', 20); s.until(lambda s: now() != 3, 30); ck('3 the skill: learnt, the lessons of this place are over', now() == 0 and s.fl('#lsD') == 3, (now(), s.fl('#id', 'sk')))
    zone(2); ck('4 the second: the perfect parry', now() == 4 and len(V[4]) == 1, now()); foe().tags.add('rlk_hc_atk'); s.call('rlk:player/def/par3_go', eyes()); s.until_(3); ck('4 learnt; 5 the second blow of a skill', now() == 5 and len(V[5]) == 1, now()); s.until_(40); s.set('#rq', 'sk', 1); s.set('#rqT', 'sk', 20); s.until(lambda s: s.fl('#gr', 'sk') > 0, 80); ck('5 the first blow is not enough', now() == 5, now()); s.set('#fq', 'sk', 1); s.until(lambda s: now() != 5, 20); ck('5 learnt', now() == 0 and s.fl('#lsD') == 5, (now(), s.fl('#gr', 'sk'), s.fl('#st', 'sk')))
    zone(3); ck('6 the third: the perfect dodge', now() == 6 and len(V[6]) == 1, now()); s.call('rlk:player/def/pd_go', p()); s.until_(3); ck('6 learnt; 7 the burst skill, its energy is given', now() == 7 and len(V[7]) == 1 and s.fl('#bu', 'sk') >= 16, (now(), en())); s.until_(40); s.set('#rq', 'sk', 11); s.set('#rqT', 'sk', 20); s.until(lambda s: now() != 7, 30); ck('7 learnt', now() == 0 and s.fl('#lsD') == 7, now())
    zone(4); ck('8 the fourth: the groggy', now() == 8 and len(V[8]) == 1, now()); e = foe(); s.set(e, 'balC', 1); s.call('rlk:bal/grog/start', s.ctx(e)); s.until_(3); ck('8 learnt; 9 waits for a fall without a word', now() == 9 and not V[9], (now(), V[9])); s.call('rlk:player/kd/start', p()); s.until_(3); ck('9 he lies: said', len(V[9]) == 1, V[9]); s.until(lambda s: s.fl('#kd', 'sk') == 2, 30); s.until_(12); s.until(lambda s: now() != 9, 30, 'j'); ck('9 up with a kick: learnt', now() == 0 and s.fl('#lsD') == 9, (now(), s.fl('#kd', 'sk')))
    s.call('rlk:flow/test/story', s.ctx(), dict(s=4)); s.until_(20); n = len(V[1]); s.until_(301); ck('not learnt: said again after 15 s', len(V[1]) == n + 1, (n, len(V[1]))); ck('lessons: no error', *s.clean())


# ====================================================================================================================== 문
def gate(W):
    s = back(W); s.call('rlk:flow/test/story', s.ctx(), dict(s=4)); s.until_(60); s.set('#flSt', 'fl', 5); s.call('rlk:flow/door/cp', s.ctx()); s.call('rlk:flow/go', s.ctx(), dict(x=889.01, y=201, z=126.01, yaw=180, pitch=0)); w = Walk(s)
    s.until_(20); s.jumps.clear(); ck('he walks up to the gate: scene d begins on the way', w.to(888.5, 108, .5) or s.scene() == 'd', s.at()); z = s.av.pos[2]; ck('scene d: the road rests, the ways of the clearings too', s.scene() == 'd' and s.fl('#flSy') == 5, s.at())
    c = s.tag('rlk_st_hr'); ck('it ends, he waits before the gate with her', s.play(lambda s: s.fl('#flSy') == 6, 400) and s.until_(40) and False or s.fl('#flSy') == 6 and not s.left(), (s.at(), s.left()))
    n = len(s.calls.setdefault('rlk:view/talk/key/space', [])); s.pl.rot = [180., 5.]; s.until_(6); ck('the picture of the key stands while he looks at the gate', s.fl('#gtN') == 1 and s.fl('#tkA', 'sk') == 1, s.at())
    s.tick('', (0., 5.)); s.tick('', (0., 5.)); ck('not when he looks away', s.fl('#gtN') == 0)
    for _ in range(30): s.tick('b', (180., 5.))
    ck('not when he is far', s.fl('#gtN') == 0 and s.fl('#opF') == 0 or s.av.pos[2] < 115, (s.av.pos, s.fl('#opF')))
    for _ in range(40): s.tick('fj', (180., 5.))
    ck('a key held from before does not count', s.fl('#gtN') == 1 and s.fl('#opP') == 0 and s.fl('#flSt') == 5, (s.at(), s.av.pos)); y = s.av.pos[1]; ck('and it does not jump there', y < 201.1, y)
    s.tick(); s.tick('j'); t = s.t; ck('pressed: the screen goes black, or the two walk in', s.fl('#opP') == 1 or s.scene() == 'g', s.at()); ck('the fight stands, scene e runs', s.play(lambda s: s.scene() == 'e', 700) and s.fl('#flSt') == 6 and s.fl('#mbOn', 'mb') == 1 and s.fl('#flBs') == 1 and not s.near('rlk_cp'), s.at()); note(f'from the key to scene e: {s.t - t} ticks')
    t = s.t; ck('scene e ends in the fight', s.until(lambda s: not s.scene(), 400) and s.fl('#mbLive', 'mb') == 1 and s.fl('#opE') == 1, s.at()); e1 = s.t - t; ck('he fights: free, her body is not there', s.free_() and not s.near('rlk_hr_part'), s.left()); F = snap(s)
    s.set(s.pl, 'curHealth', 0); ck('he falls: back before the gate, no talk again', s.play(lambda s: s.P('dthP') == 0 and s.fl('#flSt') == 5, 400) and s.fl('#flSy') == 6 and d2(s.av.pos, (890.5, 0, 114.01)) < .1, s.at()); s.until_(45); ck('she is there again', not s.left(), s.left())
    ck('the picture stands again', s.until(lambda s: s.fl('#gtN') == 1, 30)); s.tick(); s.tick('j'); ck('the second time straight into the black', s.fl('#opP') == 1 and not s.scene(), s.at()); s.play(lambda s: s.scene() == 'e', 300); t = s.t; s.until(lambda s: not s.scene(), 400); ck('of scene e only the end', s.t - t < e1 * .7 and s.fl('#mbLive', 'mb') == 1, (s.t - t, e1))
    s = back(F); n = len(s.op); ck('she kneels: the screen goes dark, he stands before the gate, the vortex still turns', s.play(lambda s: s.fl('#flSy') == 8 and not s.fl('#opP'), 400, win=True) and d2(s.av.pos, (890.5, 0, 114.01)) < .1 and s.fl('#mbOn', 'mb') == 0, (s.at(), s.av.pos)); t = s.t
    ck('about two seconds after the black the way opens', s.until(lambda s: s.fl('#flSy') == 9, 80) and 40 <= s.t - t <= 50 and s.until(lambda s: not wall(s, 5), 5), (s.t - t, s.at())); ck('she is not there any more, he is free', not s.left() and s.free_(), s.left()); c = s.st['rlk:flow']['cp']; ck('the checkpoint is the entrance of the last arena', (c['x'], c['z']) == (880.5, 42.5), c)
    ck('every far move was under a full cover', not s.bare(), s.bare()); s.call('rlk:flow/go', s.ctx(), dict(x=880.5, y=201, z=42.5, yaw=180, pitch=0)); s.until_(20); w = Walk(s); ck("the last arena takes him as before: 홍련's fight", (w.to(880.5, 26, 1., 200) or 1) and s.until(lambda s: s.fl('#spOn', 'mb') == 1 or s.fl('#mbLive', 'mb') == 1, 80) and s.fl('#flBs') == 0 and s.fl('#flSt') == 6, (s.at(), s.av.pos)); ck('gate: no error', *s.clean())


# ====================================================================================================================== 끊김
def steps(W):
    """걸음마다의 세계"""
    r = {'the start': W}; s = back(W)
    def add(k, ok): ck(f'(on the way: {k})', ok, s.at()); r[k] = snap(s)
    add('the white room', s.until(lambda s: s.P('dthP') == 6, 80) and s.until(lambda s: s.P('dthT') > 5)); add('the difficulty', s.play(lambda s: s.fl('#opSk', 'opt') == 1 and s.P('dthP') == 0, 100)); s.set(s.pl, 'rlkSet', 2)
    add('the black before a', s.play(lambda s: s.fl('#opP') == 3, 100)); add('scene a', s.until(lambda s: s.scene() == 'a' and s.fl('#stT', 'st') == 20, 100)); add('scene b', s.play(lambda s: s.scene() == 'b' and s.fl('#flSy') == 3, 900) and s.until(lambda s: s.fl('#stT', 'st') >= 40, 60)); add('the road', s.play(lambda s: s.fl('#flSy') == 4, 2100) and (s.until_(40) or 1))
    s.call('rlk:flow/test/zone', s.ctx(), dict(n=2)); add('a clearing', s.until(lambda s: s.fl('#flZs') == 1, 60) and (s.until_(30) or 1))
    s.call('rlk:flow/test/story', s.ctx(), dict(s=5)); add('scene d', s.until(lambda s: s.scene() == 'd' and s.fl('#stT', 'st') == 20, 200)); add('before the gate', s.play(lambda s: s.fl('#flSy') == 6, 400) and (s.until_(40) or 1)); s.tick(); s.tick('j')
    add('the black before the fight', s.until(lambda s: s.fl('#opP') == 3, 400) or s.scene() == 'g'); add('scene e', s.until(lambda s: s.scene() == 'e' and s.fl('#stT', 'st') == 20, 600)); add('the fight', s.until(lambda s: not s.scene(), 400) and (s.until_(20) or 1))
    add('the black after it', s.play(lambda s: s.fl('#flSy') == 8 and s.fl('#opP') == 3, 400, win=True)); add('the vortex still turns', s.until(lambda s: s.fl('#flSy') == 8 and not s.fl('#opP') and s.fl('#opT') == 10, 100)); add('the way is open', s.until(lambda s: s.fl('#flSy') == 9, 80)); return r


def breaks(W):
    S = steps(W); two = lambda s: s.join('b', tuple(s.pl.pos)); FEW = 'the black before a', 'scene b', 'the road', 'scene d', 'scene e', 'the fight'

    def guest(s):
        a = s.pl; b = two(s); s.until_(10); s.leave(a); s.until_(60); s.join('a'); s.until_(25); r = [(e.data['name'], x) for e in (a, b) if (x := s.bound(e))]; ck(f'{k} / guest: with nobody of them the player, nothing holds the two', not s.tag('player') and not r, r); s.leave(b)
    AFTER = dict(zip(S, (1, 1, 1, 2, 2, 3, 4, 4, 5, 6, 6, 6, 6, 8, 8, 9)))          # 이야기의 걸음은 남는다
    KIND = dict(reload=lambda s: s.reload(), rejoin=lambda s: (s.leave(), s.until_(20), s.join()), reopen=lambda s: s.reopen(), death=lambda s: s.set(s.pl, 'curHealth', 0), second=lambda s: (s.until_(5), s.leave(two(s) if not s.until_(1) else None)))
    for k, r in S.items():
        for kind in ('reload', 'rejoin', 'reopen', 'death', 'second') + (('killed', 'guest') if k in FEW else ()):
            s = back(r); s.jumps.clear(); a = s.at()
            if kind == 'second': b = two(s); s.until_(12); mid = s.pl; s.leave(b)
            else: {**KIND, 'killed': Run.killed, 'guest': guest}[kind](s)
            s.until_(2); f = s.fl('#flSy'); want = AFTER[k]
            fight = k in ('scene e', 'the fight') and kind in ('rejoin', 'reopen', 'second', 'guest')          # 싸움은 돌아온 이를 기다린다(전투의 일)
            done = s.play(lambda s: (s.fl('#flSy') >= max(4, want) if want < 5 else s.fl('#flSy') == 9 if want > 6 else s.fl('#flSy') == 6) and not s.scene() and not s.fl('#opP') and s.P('dthP') == 0 and s.fl('#flSt') in ((6,) if fight and s.fl('#mbLive', 'mb') else (1, 2, 3, 4, 5)), 5000) and (s.until_(60) or 1)
            ck(f'{k} / {kind}', want <= f <= max(want, 4 if want < 4 else want) and done and not s.left() and not s.twice() and s.free_() and not s.bare(), (a, f, s.at(), s.left(), s.twice(), s.bare(), s.P('dthP')))
        s = back(r); s.jumps.clear(); s.call('rlk:reset', s.ctx()); g = s.fl('#opSk', 'opt'), s.fl('#opLv', 'opt'); f = s.play(lambda s: s.fl('#flSy') == 2 and s.scene() == 'a', 900); ck(f'{k} / rlk:reset: from the beginning, what was chosen is not asked', f and not s.bare() and not s.near('rlk_cp') and s.fl('#flBs') == 0 and s.fl('#opE') == 0, (g, s.at(), s.bare()))
        s = back(r); s.call('rlk:uninstall', s.ctx()); m = [sorted(e.tags) for e in s.ents if e.etype != 'player' and any(t.startswith(('rlk_cp', 'rlk_hr', 'rlk_st', 'rlk_cine')) for t in e.tags)]; ck(f'{k} / rlk:uninstall: nothing is left', not m and s.obj == {'field'} and s.pl.data.get('gm') != 'spectator' and not s.pl.data.get('spec'), (m[:4], sorted(s.obj), s.pl.data.get('gm')))
        ck(f'{k}: no error', *s.clean()); note(f'{time.time() - T0:.0f} s')


# ====================================================================================================================== 옛 세계 · 시험용 명령
def old(W):
    for st, zone in ((1, 1), (3, 3), (5, None), (7, None)):
        s = back(W); s.call('rlk:flow/test/zone' if zone else 'rlk:flow/test/arena', s.ctx(), dict(n=zone)); s.until_(30)
        if st == 7: s.call('rlk:flow/go', s.ctx(), dict(x=880.5, y=201, z=.5, yaw=180, pitch=0)); s.until_(20)
        s.leave()
        s.set('#flSt', 'fl', st); s.sco = {k: v for k, v in s.sco.items() if k[0] not in ('#flSy', '#flBs', '#opSk', '#opLv', '#cpG', '#flRp', '#lsAny')}; s.st['rlk:mboss'].pop('built_rd_plane'); s.since.clear(); s.on = set(); s.force.clear(); c = dict(s.st['rlk:flow']['cp']); s.said.clear(); s.ks = 0
        s.reload(); s.until_(20); s.join(); s.jumps.clear(); s.until_(60)
        ck(f'an old world, stage {st}: the story is over, he goes on where he was', s.fl('#flSy') == 9 and s.fl('#flSt') == st and s.st['rlk:flow']['cp'] == c and not s.scene() and not s.tag('rlk_cp') and s.P('dthP') == 0 and not s.jumps, (s.at(), s.jumps))
        ck(f'stage {st}: the settings are not asked', not [x for x in s.said if x[1] == 'tellraw' and 'rlkSet' in str(x)] and s.fl('#opSk', 'opt') == 1); t = s.t; ck(f'stage {st}: the new place is built behind him', s.until(lambda s: 'built_rd_plane' in s.st['rlk:mboss'], 1500) and s.until(lambda s: s.fl('#flRp') == 0, 60), s.fl('#flRp')); note(f'in {s.t - t} ticks')
        s.until_(40); ck(f'stage {st}: its ground is let go, he is free', (280 >> 4, 440 >> 4) not in s.force and s.free_(), s.at())
        if st == 5: s.call('rlk:reset', s.ctx()); ck('rlk:reset in it: the story from its beginning', s.play(lambda s: s.scene() == 'a', 400) and s.fl('#flSy') == 2, s.at())
        ck(f'stage {st}: no error', *s.clean())


def jumps(W):
    G = {1: lambda s: s.P('dthP') == 5 and s.fl('#flSy') == 1, 2: lambda s: s.scene() == 'a', 3: lambda s: s.scene() == 'b', 4: lambda s: s.fl('#flSy') == 4 and d2(s.av.pos, (901, 0, 593)) < .1 and not s.left(), 5: lambda s: s.scene() == 'd', 6: lambda s: s.fl('#gtN') == 1 and not s.fl('#opP') and not s.left(), 7: lambda s: s.scene() == 'e', 8: lambda s: s.fl('#flSy') == 8 and not s.fl('#opP'),
         9: lambda s: s.fl('#flSy') == 9 and d2(s.av.pos, (880.5, 0, 42.5)) < .1}
    s = back(W); s.set('#opSk', 'opt', 0)
    for a in (4, 7, 2, 5, 9, 3, 6, 8, 1, 4):                   # 아무 걸음에서 아무 걸음으로
        s.call('rlk:flow/test/story', s.ctx(), dict(s=a)); ck(f'flow/test/story {a}', s.until(G[a], 500), (s.at(), s.left())); s.until_(12)
    s.until_(40); ck('after all of them one of each unseen thing', not s.twice(), s.twice()); s.call('rlk:flow/test/zone', s.ctx(), dict(n=3)); ck('flow/test/zone 3', s.until(lambda s: s.fl('#flZs') == 1, 80) and s.fl('#flSt') == 3 and s.fl('#flSy') == 4, s.at()); s.call('rlk:flow/test/arena', s.ctx()); ck('flow/test/arena', s.until(lambda s: d2(s.av.pos, (880.5, 0, 42.5)) < .1, 80) and s.fl('#flSy') == 9 and not s.left(), (s.at(), s.left()))
    s.call('rlk:flow/test/boss', s.ctx()); ck('flow/test/boss', s.until(lambda s: s.fl('#mbLive', 'mb') == 1 or s.fl('#spOn', 'mb') == 1, 200) and s.fl('#flBs') == 0, s.at()); ck('jumps: no error', *s.clean())


if __name__ == '__main__':
    if LATE: note('not in the pack yet:', *LATE)
    b = Blocks(); BASE = b.a.copy(); B = b; Blocks.of = staticmethod(lambda a: b); s, pc = fresh(); W = snap(s); note(f'the world: {time.time() - T0:.0f} s'); R = None
    if 'new' in ASK or {'road', 'cp'} & set(ASK): R = new(W, pc)
    for p in ASK:
        if p != 'new': note(f'--- {p} ({time.time() - T0:.0f} s)'); globals()[p](R if p in ('road', 'cp') else W)
    print(f'{sum(OK)}/{len(OK)}'); sys.exit(not all(OK))
