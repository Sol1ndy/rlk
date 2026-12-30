"""test_ally.py: 봉인이 풀린 뒤 곁에서 함께 싸우는 홍련(boss/raiden/ally). 시계에서의 그녀는 test_clock.py 가 본다.

    python3 -B test_ally.py <팩> [부분 …]

home    오른쪽 2.2칸, 뒤 1칸(막혀 있으면 왼쪽). 경기장의 끝에서도 안에 선다. 카메라는 4.5칸으로 물러난다          move    걷고 달리고 닷지하고 돌아도: 따라오고, 화면을 가로질러 튀지 않고, 렌즈와 아바타의 사이에 다섯 틱 넘게 있지 않다
guard   함께 막는 타의 틱에 그녀의 칼에서 막히고, 플레이어의 타는 그대로다          take    소용돌이로 던진 칼의 둘째와 셋째, 등을 맞대고의 뒤의 셋은 그녀가 막는다: 플레이어에게 오지 않는다. 그녀가 막을 수 없으면 셋 다 플레이어의 것이다
part    소용돌이의 손과 별에서는 꽃잎이 되어 사라졌다가 돌아온다          cut     마지막을 퍼펙트로 막으면 1 %를 한 번 벤다. 바닥 아래로는 내려가지 않고, 막지 못하면 베지 않는다
leave   어느 길로 싸움을 떠나도 그녀도 카메라도 남지 않는다          touch   그녀는 맞지 않고, 라이덴에게도 플레이어에게도 걸리지 않는다"""
from lib3 import *  # noqa: F401,F403

NAMES = ('home', 'move', 'guard', 'take', 'part', 'cut', 'leave', 'touch'); PARTS, ONLY = parts(NAMES)
STAND, STEP, GUARD, CUT, AWAY, OUT, IN, PART, SEAL, RINGS = range(1, 11)
HOME = (2.2, 1.0); WIDE = .7; MOST, STILL = 5, 12          # 집(옆, 뒤) · 렌즈와 아바타의 줄에서 이만큼 안이면 가린다 · 가려도 되는 틱, 막으러 서 있는 동안에는
def hold(w): w.P('curHealth', HPMAX)
def hidden(w): return w.sc('#alSt') in (AWAY, OUT)


def seat(w):
    """(라이덴을 보는 쪽에서 잰 그녀의 자리: 오른쪽, 뒤), 거리"""
    a, p, b = w.one(HER), w.av.pos, w.body.pos; y = math.radians(yaw_to((p[0], p[2]), (b[0], b[2]))); f = (-math.sin(y), math.cos(y)); r = (-f[1], f[0]); dx, dz = a.pos[0] - p[0], a.pos[2] - p[2]; return dx * r[0] + dz * r[1], -(dx * f[0] + dz * f[1]), math.hypot(dx, dz)


def covers(w):
    """그녀가 렌즈와 아바타의 사이에 있는가"""
    a = w.one(HER)
    if a is None or hidden(w): return False
    y = math.radians(w.pl.rot[0]); f = (-math.sin(y), math.cos(y)); dx, dz = a.pos[0] - w.av.pos[0], a.pos[2] - w.av.pos[2]; back, side = -(dx * f[0] + dz * f[1]), abs(dx * f[1] - dz * f[0]); return 0 < back < w.s.storage['rlk:view']['ride']['d'] and side < WIDE


class Watch:
    """틱마다: 가린 틱의 가장 긴 줄, 보이는 채로 한 틱에 옮긴 거리, 사라져 있던 틱, 집에서의 거리"""
    def __init__(self): self.run = self.most = self.hid = self.n = self.held = 0; self.jump = 0.0; self.far = []; self.last = None; self.where = None; self.out = 0.0
    def __call__(self, w):
        self.n += 1; away = abs(wrap(w.pl.rot[0] - yaw_to(w.av.pos[::2], w.body.pos[::2]))) > 20; self.run = self.run + 1 if covers(w) and w.sc('#pat') != D3['round']['tid'] and not (away and w.sc('#alSt') == GUARD) else 0          # 등을 맞대는 패턴은 다르다. 라이덴을 보지 않고 카메라를 돌리는 동안의 막기도 끝까지 한다
        self.held = self.held + 1 if self.run and w.sc('#alSt') == GUARD else 0 if not self.run else self.held; run = self.run - self.held if self.held <= STILL else self.run          # 막으러 선 동안(타의 12틱 앞부터)에는 자리를 지킨다: 그 틱은 따로 센다
        if run > self.most: self.most, self.where = run, (w.sc('#pat'), w.sc('#pt'), w.sc('#alSt'))
        a, h = w.one(HER), hidden(w); self.hid += h
        if a is None: self.none = True; return
        if not h: self.far.append(seat(w)[2]); self.out = max(self.out, off(a.pos[0], a.pos[2]))
        came = any(e['n'].endswith('ally_in') for e in w.ev[-60:] if e['t'] == w.s.t and e.get('n'))          # 꽃잎으로 옮겨 선 틱
        if self.last and not h and not came and w.sc('#alSt') not in (IN, CUT, PART): self.jump = max(self.jump, math.dist(self.last, a.pos[::2]))
        self.last = None if h or w.sc('#alSt') == IN else (a.pos[0], a.pos[2])


# ===================================================================================================== 집
def home_():
    w = World3(); w.ready(n='low', wait=30); x, back, d = seat(w); z = w.rows[-1]; ck(f'집은 오른쪽 {HOME[0]}칸, 뒤 {HOME[1]}칸이고 카메라는 4.5칸이다', abs(x - HOME[0]) < .35 and abs(back - HOME[1]) < .35 and z['lens'] == 4.5 and z['alSt'] == STAND and z['alS'] == 1, (round(x, 2), round(back, 2), z['lens'], z['alSt'], z['alS'])); ck('한 사람만, 부품을 다 입고 서 있다', len(w.tags(HER)) == 1 and len(w.tags('rlk_hr_part')) > 10, (len(w.tags(HER)), len(w.tags('rlk_hr_part'))))
    at = (w.one(HER).pos[0], w.one(HER).pos[2]); s = seen_at((at[0], 202.2, at[1]), w.av.pos[::2], w.pl.rot[0], edge=1.0, back=4.5); note(f'집에 선 그녀는 화면에서 {s or "보인다"}'); w.errors(); bad, sides = {}, Counter()
    w = World3(light=True)
    for a in range(0, 360, 30):
        for turn in (0, 65, 295):          # 플레이어는 끝에, 라이덴은 그에게서 turn 도 돌아간 쪽 7칸에
            u = way(a); px, pz = MID[0] + u[0] * 24, MID[1] + u[1] * 24; v = way(a + 180 + turn); x, z = px + v[0] * 7, pz + v[1] * 7
            if not standable((x, z)): continue
            w.ready(wait=1, n='low', x=x, z=z, yaw=yaw_to((x, z), (px, pz)), dist=7.0); w.put(px, pz); e = Watch()
            for _ in range(110): w.face(); hold(w); w.tick(); e(w)
            r, bk, d = seat(w); sides['오른쪽' if r > 0 else '왼쪽'] += 1
            if e.out > 25.2 or hidden(w) or d > 3.2 or e.most > MOST: bad[a, turn] = (round(e.out, 2), w.sc('#alSt'), round(d, 2), e.most)
    ck('경기장의 끝에서도 안에 서고, 110틱 뒤에는 곁에 있다', not bad, (len(bad), dict(list(bad.items())[:5]))); ck('양쪽에 다 설 수 있다', len(sides) == 2, sides); note(f'선 쪽 {dict(sides)}'); w.errors('끝')


# ===================================================================================================== 걷고 달리고 닷지하고 돌아도
def spin(w, v): w.face(); w.pl.rot = [(w.pl.rot[0] + v * w.s.t) % 360, 0.0]
MOVES = {'뒤로 걷기': lambda w: w.walk(WALK, keep=99) if w.rows[-1]['d'] < 9 else w.walk(-WALK * 4), '옆으로 걷기': lambda w: w.strafe(WALK), '왼쪽으로 걷기': lambda w: w.strafe(-WALK), '달리기': lambda w: w.strafe(.28), '왼쪽으로 달리기': lambda w: w.strafe(-.28), '왔다 갔다': lambda w: w.strafe(.28 if w.s.t // 25 % 2 else -.28), '제자리에서 돌기': lambda w: spin(w, 9), '홱 돌아보기': lambda w: spin(w, 90 if w.s.t % 40 < 2 else 0),
         '카메라만 딴 데': lambda w: (w.strafe(WALK, cam=False), setattr(w.pl, 'rot', [(w.pl.rot[0] + 2) % 360, 0.0]))}
def move():
    w = World3(light=True); said = []
    for free in (False, True):
        bad = {}
        for name, f in {**MOVES, '닷지': None}.items():
            w.ready(n='low', wait=8); w.lock(not free); e = Watch()
            for i in range(420 if free else 240):
                (f or World3.face)(w); hold(w); w.sc('#kd', 'sk') and w.fn('player/kd/up'); w.tick(q=f is None and i % 24 == 5, keys='fblr'[i // 24 % 4] if f is None else ''); w.sc('#ph') == PH['p3'] and e(w)
            q = ['렌즈를 가렸다', e.most, e.where] * (e.most > MOST) + ['튀었다', round(e.jump, 2)] * (e.jump > .75) + ['경기장 밖', round(e.out, 2)] * (e.out > 25.2) + ['표식이 없다'] * hasattr(e, 'none')
            if q: bad[name] = q
            said.append(f'{name}{"(싸움)" if free else ""} 없음 {100 * e.hid // e.n} %, 멀리 {max(e.far, default=0):.1f}칸, 가린 틱 {e.most}')
            if not free:
                for _ in range(100): w.face(); hold(w); w.tick()
                if hidden(w) or seat(w)[2] > 3.2: bad[name, '멈춘 뒤'] = (w.sc('#alSt'), [round(v, 2) for v in seat(w)])
        ck(f'{"싸우는" if free else "쉬는"} 동안 걷고 달리고 닷지하고 돌아도 그녀는 렌즈를 다섯 틱 넘게 가리지 않고 튀지 않는다{"" if free else ", 멈추면 곁에 있다"}', not bad, bad)
    note('; '.join(said)); w.errors()


# ===================================================================================================== 막기
def blocks(r): return [e['pt'] for e in r.of('fx3', 'ally_block') if e['pat'] == r.tid]
def guard():
    w = World3()
    for key, ts in HERS.items():
        bad = {}
        for name, f in {'서서': None, '오른쪽으로': lambda w: w.strafe(WALK), '왼쪽으로': lambda w: w.strafe(-WALK), '뒤로': lambda w: w.walk(WALK)}.items():
            for hand in (True, False):
                r = w.play(key, perfect3(key) if hand else None, move=f, n='low', after=4, wait=6); b = blocks(r); arm = [e['pt'] for e in r.of('arm') if e['n'].endswith('s') and e['pat'] == r.tid]; q = []
                if any(h not in D3[key]['hits'] for h in r.hits) or hand and any(v != 3 for h, v in zip(r.hits, r.tiers) if perfect3(key).get(h - 1) == 'F'): q.append(('플레이어의 타', r.hits, r.tiers))
                if any(t not in ts for t in b) or arm != [t - 8 for t in b]: q.append(('막은 틱', b, arm))
                if key != 'empty' and b != list(ts): q.append(('다 막지 않았다', b))
                if q: bad[name, hand] = q
        ck(f'{key}: {ts} 틱에 옆에서 온 창을 그녀가 막고, 플레이어의 타는 그대로다', not bad, bad)
    r = w.play('pass7', n='low', after=0, wait=6); at = [(e['pos'], next((x['al'] for x in r.rows if x['t'] == e['t']), None)) for e in r.of('fx3', 'ally_block')]; far = [round(math.dist(p[::2], a[:2]), 2) for p, a in at if a]; ck('불꽃은 그녀의 칼이 닿는 데서 난다(2칸 안)', far and max(far) < 2.0, far); w.errors()


def take():
    w = World3(); ways_ = {'서서': None, '오른쪽으로': lambda w: w.strafe(WALK), '왼쪽으로': lambda w: w.strafe(-WALK), '뒤로': lambda w: w.walk(WALK)}
    for key, hers in (('gate_a', TAKES['gate_a']), ('gate_b', TAKES['gate_b']), ('round', D3['round']['hers'])):
        bad = {}; seen = Counter(); mine = [h for h in D3[key]['hits'] if h not in hers]
        for name, f in ways_.items():
            r = w.play(key, {h - 1: 'F' for h in D3[key]['hits']}, move=f, n='low', after=4, wait=6); b = blocks(r); with_ = any(x['alG'] for x in r.pat); want = mine if with_ or key == 'round' else list(D3[key]['hits']); seen[with_] += 1; st = [e['pt'] for e in r.of('star') if e['pat'] == r.tid]; stars_ = [s for s, h in zip(D3[key]['stars'], D3[key]['hits']) if h in want]
            if r.hits != want or set(r.tiers) != {3} or b != (list(hers) if with_ else []) or st != stars_: bad[name] = (with_, r.hits, r.tiers, b, st)
            if f is None and not with_: bad[name, '곁에 있는데'] = '그녀가 막지 않는다'
        ck(f'{key}: 그녀가 {hers} 를 막고, 플레이어에게는 {mine} 만 온다. 막을 수 없으면 창도 불꽃도 없다', not bad, bad); note(f'{key}: 그녀가 막은 판 {dict(seen)}')
    w.errors(); w = World3(light=True); bad = {}
    for key in ('gate_a', 'round'):          # 패턴이 도는 동안에 그녀가 막을 수 없게 된다: 놓친 칼이 허공에 멎거나 플레이어에게 예고 없이 오지 않는다
        for t in range(1, D3[key]['hits'][2], 6): r = w.play(key, at={t: lambda w: w.sc('#alG', v=0)}, n='low', after=6, wait=2); q = [x for x in quiet3(w)] + [f'타 {r.hits}'] * any(h not in D3[key]['hits'] for h in r.hits) + [f'별 없는 타 {h}' for h, s in zip(D3[key]['hits'], D3[key]['stars']) if h in r.hits and s not in r.ticks('star')]; bad.update({(key, t): q} if q else {})
    ck('패턴의 한가운데에 그녀가 물러나도: 남는 것이 없고, 예고하지 않은 타가 오지 않는다', not bad, (len(bad), dict(list(bad.items())[:5])))


# ===================================================================================================== 꽃잎
def part():
    w = World3(light=True)
    for key in PARTED:
        bad = {}
        for hand in (True, False):
            r = w.play(key, perfect3(key) if hand else None, n='low', after=0, wait=6); vis = [x['pt'] for x in r.pat if x['pt'] >= 14 and x['alSt'] not in (AWAY, OUT)]; e = Watch()
            for i in range(200):
                if w.sc('#alSt') == STAND and w.sc('#opn') == 0: break
                w.face(); hold(w); w.tick(); e(w); w.sc('#kd', 'sk') and w.fn('player/kd/up')
            if vis or w.sc('#alSt') != STAND: bad[hand] = (vis[:5], w.sc('#alSt'), i)
        ck(f'{key}: 도는 동안 사라져 있다가 돌아온다', not bad, bad)
    w.errors()


# ===================================================================================================== 한 칼
def cut():
    w = World3(light=True); one = BOSS_HP // 100
    for key in ('pass7', 'hide2_a', 'gate_a', 'round', 'empty'):
        r = w.play(key, perfect3(key), n='low', after=70, wait=6); n = [e for e in r.ev if e['k'] == 'fx3' and e['n'] == 'ally_cut']; ck(f'{key}: 마지막을 퍼펙트로 막으면 {one} 을 한 번 벤다', len(n) <= 1 and r.rows[-1]['mhp'] == LOW - one * len(n) and (len(n) == 1 or key == 'empty'), (len(n), LOW - r.rows[-1]['mhp']))
    r = w.play('pass7', n='low', after=60, wait=6); ck('막지 못하면 베지 않는다', r.rows[-1]['mhp'] == LOW and not r.of('fx3', 'ally_cut'), r.rows[-1]['mhp']); bad = {}
    for more in (0, 1, 20, one, one + 7): r = floor_cut(w, HP10 + more); bad.update({more: r} if r != min(HP10 + more, max(HP10 + 1, HP10 + more - one)) else {})
    ck(f'10 % 의 바닥({HP10}) 에는 닿지 않는다(그 한 칸은 플레이어의 몫이다)', not bad, bad); w.errors()


def floor_cut(w, hp):
    w.ready(n='low', wait=6); w.hp3 = hp; w.heal(); w.begin('pass7'); plan = perfect3('pass7')
    for _ in range(170): w.face(); hold(w); w.tick(**w.hand(plan, w.sc('#pt') + 1 if w.sc('#pat') == D3['pass7']['tid'] else -1))
    return w.B('mhpC')


# ===================================================================================================== 떠나는 길
def leave():
    w = World3(); w.s.cache['rlk:flow/on_death'] = []; at = {}
    w.ready(n='low', wait=6); at['서 있다'] = w.snap()
    for name, key, t in (('막는다', 'pass7', 35), ('함께 막는다', 'gate_a', 30), ('등을 맞댄다', 'round', 40), ('사라지는 중', 'rift', 5), ('사라져 있다', 'star', 40)): w.ready(D3[key]['at'], n='low', wait=6); w.begin(key); w.run(t, lambda: (w.face(), hold(w)) and {}); at[name] = w.snap()
    w.ready(n='low', wait=6); w.begin('pass7'); plan = perfect3('pass7')
    for _ in range(170):
        if w.sc('#alSt') == CUT and w.sc('#btHold', 'cb') == 0: break
        w.face(); hold(w); w.tick(**w.hand(plan, w.sc('#pt') + 1 if w.sc('#pat') else -1))
    w.run(8); at['벤다'] = w.snap(); w.play('rift', n='low', after=0, wait=6); w.until(lambda: w.sc('#alSt') == IN, 120, '돌아오지 않는다'); at['내려선다'] = w.snap(); w.seal(); w.tick(); w.run(10); at['검기를 받친다'] = w.snap(); bad = {}
    for name, do in (('abort', cut_abort), ('kill', cut_kill), ('죽음', cut_die), ('uninstall', lambda w: w.fn('mboss/uninstall', C0)), ('3페이즈의 처음', lambda w: w.go(81, lock=False)), ('장면 h 로', lambda w: w.go(84, lock=False))):
        for tag, sn in at.items():
            w.back(sn)
            try: do(w)
            except AssertionError as e: bad[name, tag] = str(e)[:120]; continue
            if name == '죽음': w.run(20); w.P('dead', 0); hold(w); w.fn('player/death/cleanup'); w.fn('player/on_respawn')
            if name != 'uninstall': w.run({'kill': 110, '죽음': 40, 'abort': 45}.get(name, 4))
            d = w.s.storage['rlk:view']['ride']['d'] if 'rlk:view' in w.s.storage else 3.5; n = len(w.tags(HER)), len(w.tags('rlk_hr_part')); q = []
            if name != '장면 h 로' and (abs(d - 3.5) > .001 or any(n)) or w.tags(HER): q.append((d, *n))
            if q: bad[name, tag] = q
    ck(f'그녀의 상태 {len(at)}가지 × 떠나는 길 여섯: 그녀도 그녀의 부품도 남지 않고 카메라는 3.5칸으로 돌아온다', not bad, (len(bad), dict(list(bad.items())[:6]))); w.errors()


def touch():
    w = World3(light=True); w.ready(n='low', wait=6); a = w.one(HER); hp = w.B('mhpC'); w.put(a.pos[0], a.pos[2]); q = [e.etype for e in w.s.ents if e.alive and HER in e.tags]; ck('그녀의 몸은 표식이다: 맞을 것도 걸릴 것도 없다', q == ['marker'], q)
    big = [e.tags for e in w.s.ents if e.alive and any(t.startswith('rlk_hr_') for t in e.tags) and e.etype not in ('marker', 'item_display', 'block_display', 'text_display')]; ck('그녀의 것은 모두 그림이다', not big, [sorted(t) for t in big][:3]); w.run(40, lambda: (w.face(), hold(w)) and {}); ck('그녀의 자리에 서도 비켜서고, 체력은 그대로다', w.B('mhpC') == hp and seat(w)[2] > .8 or hidden(w), (seat(w), w.sc('#alSt'))); w.errors()


for part_ in PARTS: globals()[{'home': 'home_'}.get(part_, part_)]()
done()
