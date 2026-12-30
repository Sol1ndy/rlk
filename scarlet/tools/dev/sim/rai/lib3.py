"""lib3.py: 라이덴 3페이즈(다섯 손, 큰 칼 한 자루, 체력 60 → 0 %)의 시험이 함께 쓰는 것. lib2.py 의 세계에 셋째 리그 · 소용돌이의 팔과 창 · 봉인이 풀리는 장면 · 함께 싸우는 홍련 · 마지막 시계를 얹는다.

기대하는 값 D3 와 그 아래의 표는 설계(plan.md 와 design.md 4.5)를 손으로 옮긴 것이다: 모듈은 보지 않고 적었다. 약속표(api3)가 이 표와 같은지는 test_static3 이 본다.
설계에 없는 것(판정의 모양 · 잠그는 틱 · 움직이지 않는 틱 · 자리의 이름)만 약속표에서 읽는다.
3페이즈에는 시험 번호로 들어간다: 81 처음, 83 체력 35 %(장면 j), 84 싸움의 끝(장면 h), 85 봉인이 풀린 바로 뒤(홍련과 함께), 86 마지막 10 % 의 시계, 51 52 53 그 바퀴. 80 은 다섯째 북이 터진 틱(장면 f)부터다."""
from collections import Counter  # noqa: F401
from lib2 import *  # noqa: F401,F403
from mboss_raiden import api3 as API3

PH = {**PH, **API3.PH3}; A3MACRO = tuple(API3.RIG3_MACRO)
HP60, HP35, HP10 = (BOSS_HP * p // 100 for p in (60, 35, 10))          # 시작 · 봉인이 풀리는 장면 · 마지막 시계
LOW, PIPS3 = 1800, 20          # 봉인이 풀린 뒤(35 % 아래)의 패턴을 볼 때의 체력 · 균형치의 칸


def _t(tid, hits, by, pct, stars, ln, **k):
    """hits 타격의 틱 · by 벨 손(a1 a2 a3 검은 세 팔, l r 그녀의 두 손) · pct 최대 체력의 % · kind F 막는다, S 닷지로만 · stars 금빛 별의 틱 · hers 홍련이 막는 틱 · signs 보라 별의 틱 · ln 클립의 길이 · gone 순간이동(사라짐, 보임) ·
    strong 넘어뜨리는 타 · op 빈틈 · win 빈틈을 주는 것 · at 순간이동 없이 시작하는 거리"""
    return {**dict(tid=tid, hits=hits, by=tuple(by.split()), pct=pct, kind='F' * len(hits), stars=stars, signs=(), hers=(), ln=ln, gone=(), strong=(), op=34, win='last', at=2.6), **k}


D3 = {
    'pass': _t(31, (18, 30, 41, 51, 60), 'r a3 a2 l a1', (4, 4, 4, 4, 7), (11, 23, 34, 44), 78),
    'pass7': _t(32, (18, 29, 39, 48, 57, 66, 75), 'r a3 a2 l r a3 a1', (4, 4, 4, 4, 4, 4, 7), (11, 22, 32), 93),
    'empty': _t(33, (16, 30, 42, 56), 'r a3 r a2', (6, 7, 6, 7), (9, 35), 74, kind='FSFS', signs=(18, 44), win='all'),
    'throw': _t(34, (18, 32, 50, 62), 'r a1 r r', (5, 8, 5, 7), (11, 25, 43, 55), 80, gone=((15, 20), (34, 39), (47, 52)), at=7.5),
    'rift': _t(35, (20, 30, 40, 54), 'a3 a2 a1 l', (5, 5, 5, 8), (13, 23, 33), 72, kind='FFFS', signs=(42,), win='third', op=40, at=6.5),
    'hide_a': _t(36, (14, 24, 43), 'r a3 a2', (4, 4, 10), (7, 17, 36), 61, op=30),
    'hide_b': _t(41, (14, 24, 52), 'r a3 a3', (4, 4, 10), (7, 17, 45), 70, op=30),
    'hide_c': _t(42, (14, 24, 60), 'r a3 a1', (4, 4, 10), (7, 17, 53), 78, op=30),
    'hide2_a': _t(43, (14, 24, 43, 52), 'r a3 a2 a3', (4, 4, 7, 7), (7, 17, 36), 70, op=30),
    'hide2_b': _t(46, (14, 24, 52, 61), 'r a3 a3 a2', (4, 4, 7, 7), (7, 17, 45), 79, op=30),
    'hide2_c': _t(47, (14, 24, 60, 69), 'r a3 a1 r', (4, 4, 7, 7), (7, 17, 53), 87, op=30),
    'catch': _t(37, (38,), 'r', (10,), (31,), 56, win='skill'),
    'caught': _t(38, (16,), 'a1', (10,), (9,), 36, win=None, op=0),
    'gate_a': _t(48, (22, 34, 45, 63), 'r r r r', (5, 5, 5, 7), (15, 27, 38, 56), 81, gone=((48, 53),), at=7.0),
    'gate_b': _t(49, (22, 34, 45, 63), 'r r r r', (5, 5, 5, 7), (15, 27, 38, 56), 81, gone=((48, 53),), at=7.0),
    'round': _t(56, (20, 38, 56, 74), 'a3 a1 a2 a3', (5, 5, 5, 7), (13, 31, 49, 67), 92, hers=(29, 47, 65), op=40, at=6.5),
    'seal': _t(44, (30,), 'r', (20,), (23,), 52, strong=(30,), op=60, at=14.0),
    'star': _t(45, (16, 30, 43, 55, 66, 80), 'r a3 a2 l a1 r', (5, 5, 5, 5, 5, 8), (9, 23, 36, 48, 59), 98, kind='FFFFFS', signs=(68,), win='burst', at=7.5, gone=((17, 20), (31, 34), (44, 47), (56, 59), (67, 70))),
    'lap1': _t(51, (74, 85, 96, 107, 118, 129), 'a3 a2 a1 a3 a2 a1', (5,) * 6, (67,), 132, hers=(8, 19, 30, 41, 52, 63), win='lap', op=0, at=6.5),
    'lap2': _t(52, (68, 78, 88, 98, 108, 118), 'a3 a2 a1 a3 a2 a1', (5,) * 6, (61,), 120, hers=(8, 18, 28, 38, 48, 58), win='lap', op=0, at=6.5),
    'lap3': _t(53, (62, 71, 80, 89, 98, 107), 'a3 a2 a1 a3 a2 a1', (5,) * 6, (55,), 108, hers=(8, 17, 26, 35, 44, 53), win='lap', op=0, at=6.5),
}
K3 = list(D3); LAP3 = ('lap1', 'lap2', 'lap3'); SPECIAL = ('seal', *LAP3); RUN3 = [k for k in K3 if k not in SPECIAL]; KEY3 = {v['tid']: k for k, v in D3.items()}          # SPECIAL: 고르는 것이 아니라 제 때에 한 번 오는 것
CLOCK = dict(n=12, first=15, step=30, back=3, r=3.4, y=(2.2, 3.6), stay=0.5, need=5, more=300, floor=(6.6, 3.3, 1.0), stand=(6.8, 20), pace=(11, 10, 9), lead=8, open=40)          # 소용돌이의 수 · 첫 자리와 사이(도) · 빛이 시작하는 자리 · 반지름 · 높이 · 머무는 거리 · 막아야 하는 수 · 빈틈의 피해(%) · 바퀴마다의 바닥(%) · 라이덴의 자리 · 빛이 한 자리를 가는 틱 · 빛에서 창까지 · 빈틈
GATE = dict(out=13, open=(10, 22, 33), places=dict(gate_a=((80, 3.4), (-100, 3.0), (100, 3.0)), gate_b=((-80, 3.4), (100, 3.0), (-100, 3.0))), y=1.5, ahead=.85, exit=6, fly=3, lock=5)          # 던지는 틱 · 소용돌이가 열리는 틱 · 자리(플레이어의 앞 ahead 칸에서 잰 화면의 각도, 거리) · 높이 · 맞은편이 열리는 때 · 칼이 나오는 때 · 자리를 잠그는 때
ROUND = dict(h1=(-42, 3.0, 3.4), h2=(42, 3.0, 3.4), h3=(-42, 3.0, 3.4), h4=(0, 2.9, 3.6), g1=(140, 2.6, 1.8), g2=(-140, 2.6, 1.8), g3=(140, 2.6, 1.8))
HERS = {'pass7': (39, 66), 'empty': (16, 42), 'hide2_a': (24,), 'hide2_b': (24,), 'hide2_c': (24,)}; TAKES = dict(gate_a=(34, 45), gate_b=(34, 45)); PARTED = ('rift', 'star')          # 홍련이 함께 막는 타의 틱 · 플레이어 대신 막는 타 · 그녀가 사라져 있는 패턴
CAMS = dict(play=350, ally=450, clock=600, step=10)          # 플레이 카메라의 거리(백분의 1칸)
SEALED = dict(pips=3, near=3.6, most=60)          # 봉인이 풀린 뒤의 한 번: 균형 세 칸, 다가오기를 기다리는 거리와 틱
THROW = dict(out=(13, 45), hit=(18, 50)); OPENS = (8, 18, 28); PALM = (11, 26); STAR3 = dict(sign=68, plant=78, burst=80)
FAM3 = {'pass': 'pass', 'pass7': 'pass', 'gate_a': 'gate', 'gate_b': 'gate', **{k: 'hide' for k in K3 if k.startswith('hide')}}          # 고를 때 하나로 세는 것
FIRST3 = ('pass', 'gate', 'empty', 'rift', 'hide'); AFTER3 = ('round', 'star'); FAR3 = ('gate', 'throw', 'rift', 'star', 'round')          # 처음의 차례 · 봉인이 풀린 뒤의 처음 둘 · 멀리서 시작하는 것(잇달아 나오지 않는다)
def fam3(k): return FAM3.get(k, k)
def home(key): return 'low' if key in ('pass7', 'star', 'round', *SPECIAL) or key.startswith('hide2') else 'p3'          # 그 패턴이 나오는 때의 세계
def lose3(key, lv=1): return [hp_of(API3.PCT3[p], lv) for p in D3[key]['pct']]
def perfect3(key, skip=(), lead=1):
    """표대로 막는 손: 타마다 lead 틱 앞에 F(막을 수 없는 타는 닷지). skip = 놓칠 타의 차례(1부터)"""
    return {h - lead: 'F' if k == 'F' else 'S' for i, (h, k) in enumerate(zip(D3[key]['hits'], D3[key]['kind']), 1) if i not in skip}


# ===================================================================================================== 화면
EYE, BACK, TILT, TAN_V, TAN_H = 2.7, 3.5, 5.6, .70, 1.245          # 카메라: 아바타의 3.5칸 뒤, 바닥에서 2.7칸 위에서 5.6도 아래를 본다. 시야 70도, 16:9
def pic(p, at, cam, back=BACK):
    """자리 p (x, 높이, z) 가 화면의 어디에 보이는가 -> (옆, 위, 깊이). ± 1 이 화면의 가장자리, + 가 오른쪽과 위. back = 카메라가 물러난 거리(홍련과 함께면 4.5, 시계에서는 6). 깊이가 0 보다 작으면 카메라의 뒤다"""
    f, r = way(cam), way(cam + 90); dx, dz = p[0] - at[0], p[2] - at[1]; a, s, h, t = dx * f[0] + dz * f[1] + back, dx * r[0] + dz * r[1], p[1] - 201 - EYE, math.radians(TILT); deep = a * math.cos(t) - h * math.sin(t); k = max(deep, .05)
    return s / (k * TAN_H), (h * math.cos(t) + a * math.sin(t)) / (k * TAN_V), deep
def seen_at(p, at, cam, edge=.97, back=BACK):
    """자리 p 가 화면에 보이는가 -> 까닭('' = 보인다): 화면 밖 · 아바타의 등(너비 .7칸, 높이 1.85칸)에 가림"""
    x, y, deep = pic(p, at, cam, back)
    if deep <= .1 or abs(x) > edge or abs(y) > edge: return f'화면 밖 ({x:.2f}, {y:.2f}, 깊이 {deep:.1f})'
    top, side = pic((at[0], 202.85, at[1]), at, cam, back)[1], .35 / (back * TAN_H); return f'아바타에 가린다 ({x:.2f}, {y:.2f})' if deep > back + .2 and abs(x) < side and y < top else ''


FLYERS = {'fx/p3/thrown': 'rlk_rd_tb', 'fx/p3/wave': 'rlk_rd_wv'}          # 효과가 세우고 모듈이 옮기는 것: 그리지 않는 세계(light)에도 있어야 한다


def pace_of(w):
    """F 를 받은 뒤의 걸음은 느리다(player/def/slow): 퍼펙트의 멈춤 동안에도 걷지만 그만큼만 간다"""
    return (w.sc('#gdV', 'view') or 100) / 100 if w.sc('#gdA', 'view') == 1 else 1.0


class World3(World2):
    """3페이즈의 세계. ready() 는 싸움의 한가한 때, seal() 은 장면 j 가 끝나고 그 뒤의 한 번이 막 시작한 때, clock(n) 은 시계의 n 바퀴가 막 시작한 때, out() 은 다섯째 북이 터진 틱"""
    SOFT = (*World2.SOFT, 'rlk_rd_f3')          # 3페이즈의 글꼴로 그린 카드도 제 시계(fx/e/p3/clock)가 거둔다. 나는 것과 별의 줄은 loose() 가 따로 본다
    MORE = ('sld', 'due', 'lap', 'rok', 'hdn', 'hdl', 'cgt', 'own', 'rfx', 'rfz', 'stx', 'stz', 'gr3', 'alSt', 'alG', 'alS', 'alW', 'ckN', 'ckR')          # 약속한 점수(FP3)와 홍련 · 시계의 것: 틱마다 줄에 담는다

    def __init__(self, **k): self.b3, self.hp3, self.held, self.n3 = {}, HP60, False, 0; super().__init__(**k); self.b1 = self.snap() if self.body and self.sc('#ph') == PH['p1'] else None          # 1페이즈의 처음: 시험 71 ~ 75 는 3페이즈에서 되돌아가지 않는다(test/enter)

    # ---------------------------------------------------------------- 기록
    def call(self, fid, c, macro=None):
        if fid.startswith(NS):
            x = fid[len(NS):]; here = dict(pos=tuple(c.pos), yaw=c.rot[0] % 360, pitch=c.rot[1]); a = dict(macro or {})
            if x.startswith('rig3/'):
                y = x[5:]; k, _, n = y.partition('/')
                if k in ('play', 'model') and n and not n.startswith('_') or k == 'volt' and '/' in n and '/o_' not in n: self.log(k, n)          # 리그가 제 안에서 부르는 것(보는 쪽에 따라 다른 번개 모델)은 적지 않는다
                elif k == 'arm' and n in ARMS3: self.log('arm', n, **here)
                elif y in ('hide', 'unhide'): self.vis = y == 'unhide'; self.log('rig', y)
                elif y in ('spawn', 'strip'): self.vis = True; self.log('rig3', y)
                elif y in A3MACRO: self.log('outline', y, a=a)
            elif x == 'clock/free': self.log('free', 'clock')
            elif x == 'rig2/shed': self.log('rig2', 'shed')
            elif x.startswith('fx/p3/') and x.count('/') == 2: self.log('fx3', x[6:], a=a, **here)
            elif x.startswith('fx/out/') and x.count('/') == 2: self.log('fxo', x[7:], a=a, **here)
            elif x.startswith('ghost3/') and x.count('/') == 1: self.log('ghost3', x[7:], **here)
            if self.light and x in FLYERS: self.s.cmd(split(f'summon minecraft:item_display ~ ~ ~ {{Tags:["{FLYERS[x]}","rlk_rd_fx","rlk_room","rlk_mb_aux"]}}'), c); next(e for e in reversed(self.s.ents) if FLYERS[x] in e.tags).rot = [c.rot[0], 0.0]          # 모듈은 이것을 옮기고 이것이 있는 데에서 친다
            if self.light and x == 'fx/p3/wave_split': [e.tags.discard('rlk_rd_wv') or setattr(e, 'alive', False) for e in self.s.ents if 'rlk_rd_wv' in e.tags]
            if self.light and x.startswith(('rig3/', 'ghost3/')): return 1
        elif fid.startswith(HRIG + 'play/'): self.log('hr', fid[len(HRIG) + 5:])          # 홍련의 클립
        return super().call(fid, c, macro)

    def state(self): r = super().state(); r.update({k: self.sc('#' + k) for k in self.MORE}, bmax=self.B('balMax') if self.body else 0, bt=self.sc('#mbTest', 'mb'), lens=(self.sc('#cam') or CAMS['play']) / 100, al=(lambda e: e and (*e.pos[::2], e.rot[0] % 360))(self.one(HER)), mid=(lambda e: e and tuple(e.pos[::2]))(self.one(MIDDLE))); return r

    def count_lines(self):
        """lib.World.count_lines 와 같다: 세 리그와 그 허물, 효과의 줄을 뺀 모듈 자신의 줄"""
        s, base, act, others = self.s, self.s.cmd, [], tuple(NS + x for x in ('rig/', 'rig2/', 'rig3/', 'fx/', 'ghost/', 'ghost2/', 'ghost3/'))
        def cmd(t, c):
            d = len(s.stack); f = s.stack[-1] if d else ''
            if f.startswith(NS) and not f.startswith(others) and not (act and act[-1] == d): self.lines += 1
            act.append(d)
            try: return base(t, c)
            finally: act.pop()
        s.cmd = cmd

    # ---------------------------------------------------------------- 들어가기 · 준비
    def go(self, n, lock=True): self.fn('boss/test/pattern', None, {'id': n}); self.lock(lock)          # 시험의 명령

    def until(self, f, limit=300, what='', **k):
        """f() 가 참이 될 때까지 서서 기다린다 -> 걸린 틱"""
        for i in range(limit):
            if f(): return i
            self.face(); self.tick(**k)
        q = self.rows[-1]; raise AssertionError(f'{what or "기다리던 것이 오지 않는다"}: {({k: q[k] for k in ("t", "ph", "pat", "pt", "opn", "bk", "gone", "rec", "stg", "mhp", "inv", "sld", "due", "lap", "rok", "alSt", "ckN")})}')

    def heal(self):
        super().heal()
        if self.body and self.sc('#ph') == PH['p3']: self.B('mhpC', self.hp3); self.B('bal', PIPS3); self.B('balT', 0)

    def to3(self, limit=360):
        """시험 번호 81: 3페이즈의 처음 -> 싸움이 시작되어(p3_ready 가 끝나) 한가해질 때까지 걸린 틱"""
        self.go(81); n = self.until(lambda: self.sc('#ph') == PH['p3'], limit, '3페이즈에 들어가지 않는다'); self.run(API3.READY['len'] + 2, lambda: self.face() or {}); return n + self.until(self.idle, limit, '3페이즈가 한가해지지 않는다')

    def ready(self, dist=2.6, wait=12, n='p3', **k):
        """싸움의 한가한 때(한 번 만들어 담아 둔 것)로 되돌리고 자리를 잡는다. n = 'p3' 체력 60 %, 'low' 봉인이 풀린 뒤(홍련과 함께, 그 뒤의 한 번은 막은 뒤), 0 ~ 4 는 북이 그만큼 찢어진 2페이즈(lib2). 기록은 지우지 않는다"""
        t = self.s.t
        if isinstance(n, int):
            if not self.b2 and self.b1 and self.sc('#ph') not in (PH['p1'], PH['p2']): self.back(self.b1, keep=True); self.shift(t + 200 - self.s.t)
            return super().ready(dist, wait, n, **k)
        self.hp3 = {'p3': HP60, 'low': LOW}[n]; self.held = False
        if 'p3' not in self.b3: hp, self.hp3 = self.hp3, HP60; self.to3(); self.place(); self.heal(); self.run(40); self.heal(); self.b3['p3'] = self.snap(); self.n3 = parts_of(self); self.hp3 = hp
        if n not in self.b3: self.back(self.b3['p3'], keep=True); self.shift(t + 200 - self.s.t); self.low(); self.b3[n] = self.snap()
        else: self.back(self.b3[n], keep=True); self.shift(t + 200 - self.s.t)
        self.lock(True); self.place(dist, **k); self.run(wait); self.place(dist, **k); self.heal()

    def low(self):
        """봉인이 풀린 뒤로, 싸움에서처럼: 35 % 에 닿아 장면 j 를 지나고, 그 뒤의 한 번을 퍼펙트로 가르고, 빈틈이 끝나 한가해질 때까지. 홍련이 곁에 서 있다"""
        self.seal(); self.tick(); self.until(lambda: self.sc('#pt') >= D3['seal']['hits'][0] - 2 or self.sc('#pat') != D3['seal']['tid'], 60); self.tick(f=True); self.until(lambda: self.sc('#opn') > 0, 12, '퍼펙트로 막아도 검기가 갈라지지 않는다'); self.lock(True); self.until(self.idle, 300, '봉인이 풀린 뒤의 빈틈이 끝나지 않는다')
        self.hp3 = LOW; self.place(); self.heal(); self.run(40); self.heal(); self.until(lambda: self.sc('#alSt') == 1, 200, '홍련이 곁에 서지 않는다')

    def edge(self, f, limit, what, **k):
        """f() 가 참이 되는 틱의 바로 앞까지 간다: 그 틱은 부르는 이가 다시 돌린다"""
        for _ in range(limit):
            sn = self.snap(); n, m = len(self.rows), len(self.ev); self.face(); self.tick(**k)
            if f(): self.back(sn, keep=True); del self.rows[n:], self.cmds[n:], self.mine[n:], self.ev[m:]; return
        raise AssertionError(f'{what}: #ph {self.sc("#ph")} #pat {self.sc("#pat")} #pt {self.sc("#pt")} #stT {self.sc("#stT", "st")}')

    def once_at(self, key, make):
        """make() 가 만든 때로(한 번 만들어 담아 둔다)"""
        t = self.s.t; self.held = False
        if key not in self.b3: make(); self.b3[key] = self.snap()
        else: self.back(self.b3[key], keep=True); self.shift(t + 200 - self.s.t)

    def scene_j(self, skip=30):
        """한 타로 35 % 에 닿아 장면 j 가 시작된 때(#ph 8)까지. skip 이 있으면 장면의 끝의 바로 앞 틱까지"""
        self.ready(wait=2); self.lock(False); strike(self, 99999); self.until(lambda: self.sc('#ph') == PH['seal'], 300, '35 % 에 닿아도 장면 j 가 오지 않는다')
        if skip is None: return
        self.until(lambda: self.sc('#stT', 'st') >= skip, 200, '장면 j 가 돌지 않는다')
        for _ in range(60):          # SPACE 를 누르고 있으면 장면의 끝부분으로 간다
            t = self.sc('#stT', 'st'); self.tick(keys='s')
            if self.sc('#stT', 'st') > t + 1: break
        self.edge(lambda: self.sc('#pat') == D3['seal']['tid'], 900, '장면 j 가 끝나지 않는다')

    def seal(self):
        """장면 j 의 마지막 틱: 다음 틱에 봉인이 풀린 뒤의 한 번(패턴 44)이 시작된다"""
        self.once_at('seal', self.scene_j); self.lock(False)

    def ticking(self, n):
        """10 % 에 닿아 시계로. 앞의 바퀴들은 표대로 막고 지나왔다"""
        if n == 1: self.ready(wait=2, n='low'); self.lock(False); strike(self, 99999); self.until(lambda: self.sc('#ph') == PH['clock'], 300, '10 % 에 닿아도 시계가 서지 않는다')
        else:
            k = LAP3[n - 2]; self.clock(n - 1); self.tick(); plan = perfect3(k)
            while self.sc('#pat') == D3[k]['tid']: self.face(); self.tick(**self.hand(plan, self.sc('#pt') + 1))
            assert self.sc('#opn') > 0, f'{n - 1}바퀴를 다 막아도 빈틈이 오지 않는다 #rok {self.sc("#rok")}'; self.until(lambda: self.sc('#opn') == 0, 120, '시계의 빈틈이 끝나지 않는다')
        self.P('curHealth', HPMAX); self.edge(lambda: self.sc('#pat') == D3[LAP3[n - 1]]['tid'], 200, f'시계의 {n}바퀴가 시작되지 않는다')

    def clock(self, n=1):
        """시계의 n 바퀴가 시작되는 틱의 바로 앞"""
        self.once_at(f'lap{n}', lambda: self.ticking(n)); self.lock(False)

    def enter(self, key):
        """제 때에 한 번 오는 것(SPECIAL)의 바로 앞 틱으로"""
        self.seal() if key == 'seal' else self.clock(int(key[3]))

    def left(self, fx=True, spent=True):
        """남은 것(lib): 봉인이 풀린 뒤의 홍련의 표식과, 시계가 도는 동안의 소용돌이 · 빛 · 가운데는 제자리에 있는 것이라 뺀다"""
        keep = ((HER, 'rlk_rd_ah') if self.sc('#sld') else ()) + (TICKING if self.sc('#ph') == PH['clock'] else ()); return [x for x in super().left(fx, spent) if not (x.split(':', 1)[1].startswith(keep) if keep else False)]

    def tags(self, t): return [e for e in self.s.ents if e.alive and t in e.tags]
    def one(self, t): x = self.tags(t); return x[0] if x else None

    def begin(self, key, limit=60, **k):
        if key in D2: return super().begin(key, limit, **k)
        e0, r0 = len(self.ev), len(self.rows)
        if key in SPECIAL: self.enter(key); e0, r0 = len(self.ev), len(self.rows); self.tick(); return e0, r0
        self.test(D3[key]['tid'])
        for _ in range(limit):
            if self.sc('#pat') == D3[key]['tid']: break
            self.tick(**k)
        return e0, r0

    def choose(self, key):
        """싸움에서처럼 다음 틱에 스스로 그 패턴으로 간다: 쉼이 끝났고 그것을 골라 둔 때"""
        if key in D2: return super().choose(key)
        self.lock(False); self.set(nx=D3[key]['tid'], rec=0, stg=0)

    def hand(self, plan, pt):
        """계획에서 이번 틱의 키를 꺼낸다: F 막기 · S 닷지 · L 베기 · H 이 틱부터 F 를 누르고 있는다 · U 뗀다"""
        a = due(plan, pt); new = a == 'H' and not self.held; self.held = a == 'H' or self.held and a != 'U'; return dict(f=a == 'F' or new, q=a == 'S', lc=a == 'L', keys='j' if self.held or a == 'F' else '')

    def play(self, key, plan=None, dist=None, n=None, move=None, act=None, after=40, limit=460, at=None, cam=True, wait=12, have=None, own=False, **k):
        """패턴 하나를 처음부터 끝까지, 빈틈까지, 그 뒤 after 틱 더(잡힌 칼은 칼 잡는 손의 이어진 것이다). plan {패턴의 틱: hand 의 글자}, move(w) 는 틱마다 아바타를 옮긴다, act(pt) -> tick 의 키, at {틱: 할 일(w)}, n = ready 의 때, have = 시작할 때의 점수,
        own = 시험의 명령이 아니라 싸움에서처럼 틱 안에서 스스로 시작한다. 제 때에 한 번 오는 것(SPECIAL)은 언제나 싸움에서처럼 그때에서 시작하고 dist 를 보지 않는다. 2페이즈의 패턴의 이름이면 lib2 의 것"""
        if key in D2: return super().play(key, plan, **{k_: v for k_, v in dict(dist=dist, n=n, move=move, act=act, after=after, limit=limit, at=at, cam=cam, wait=wait, have=have, own=own).items() if v is not None}, **k)
        d = D3[key]; tid = d['tid']; ours = (tid, D3['caught']['tid']) if key == 'catch' else (tid,); key in SPECIAL or self.ready(d['at'] if dist is None else dist, wait=wait, n=n or home(key), **k); plan, at = dict(plan or {}), dict(at or {})
        own = own and key not in SPECIAL; key in SPECIAL or self.set(**(have or {})); e0, r0 = (len(self.ev), len(self.rows)) if own else self.begin(key); end = None; seen = self.sc('#pat') == tid
        if own: self.choose(key)
        if key == 'seal': self.lock(True)
        for _ in self.span(limit):
            pt = self.sc('#pt') + 1 if self.sc('#pat') == tid else -1; kw = self.hand(plan, -1 if self.standing() else pt)
            if act: kw.update(act(pt) or {})
            if pt in at: at.pop(pt)(self)
            if move: move(self)
            else: self.face(cam)
            r = self.tick(**kw); seen = seen or r['pat'] == tid
            if own and seen: self.lock(True)
            if seen and r['pat'] not in ours and r['opn'] == 0 and r['grg'] == 0 and end is None: end = len(self.rows)
            if end is not None and len(self.rows) - end >= after: break
        return Run3(self, key, e0, r0, end, seen)

    # ---------------------------------------------------------------- 갑주가 벗겨지는 장면
    def end(self):
        """싸움의 끝으로, 싸움에서처럼: 시계의 셋째 바퀴를 다 막고 그 빈틈에서 한 타로 바닥에 닿는다. 그 틱에 장면 h 가 불린다(#ph 9)"""
        self.last_open(); strike(self, 99999); self.until(lambda: self.sc('#ph') == PH['over'], 4, '셋째 빈틈에서 바닥에 닿아도 싸움이 끝나지 않는다')

    def last_open(self):
        """시계의 셋째 빈틈의 셋째 틱"""
        def make():
            self.clock(3); self.tick(); plan = perfect3('lap3')
            while self.sc('#pat') == D3['lap3']['tid']: self.face(); self.tick(**self.hand(plan, self.sc('#pt') + 1))
            self.until(lambda: self.sc('#opn') > 0 and self.sc('#btHold', 'cb') == 0, 12, '셋째 바퀴를 다 막아도 빈틈이 오지 않는다'); self.run(2)
        self.once_at('open3', make); self.lock(False)

    def out(self, true=False):
        """갑주가 벗겨지는 장면의 처음으로(#ph 5, 장면 f). true = 다섯째 북을 진짜로 다 막아 터뜨린다, 아니면 시험 번호 80"""
        if true: self.play('drum5', perfect2('drum5'), after=0, limit=D2['drum5']['hits'][-1] + 6)
        else: self.ready(n=4, wait=2); self.go(80)
        self.until(lambda: self.sc('#ph') == PH['out'], 40, '갑주가 벗겨지는 장면이 시작되지 않는다')


class Run3(Run2):
    """3페이즈의 패턴 하나의 기록. past = 끝난 틱까지의 줄의 수(rows 에서). 타격은 누가 쳤든(몸 · 날아간 칼 · 소용돌이의 팔 · 검기 · 별) 모두 차례대로 센다. 시계에서는 같은 바퀴가 바로 다시 올 수 있으므로 pat 은 첫 바퀴의 줄만이다"""

    def __init__(self, w, key, e0, r0, end, seen, stop=None):
        self.w, self.key, self.tid, self.started, self.end, self.past = w, key, D3[key]['tid'], seen, end, None if end is None else end - r0; self.ev = w.ev[e0:]; self.rows = w.rows[r0:]; self.cmds = w.cmds[r0:]; self.mine = w.mine[r0:]
        self.pat = [r for r in (w.rows[r0:stop - 1] if stop else self.rows) if r['pat'] == self.tid]; self.t0 = self.pat[0]['t'] - self.pat[0]['pt'] if self.pat else None
        if key in LAP3: self.pat = self.pat[:next((i for i, (a, b) in enumerate(zip(self.pat, self.pat[1:]), 1) if b['pt'] < a['pt'] or b['t'] > a['t'] + 1), len(self.pat))]
        self.t1 = self.pat[-1]['t'] if self.pat else 0

    @property
    def judged(self): return [e for e in self.of('judge') if self.key not in LAP3 or e['t'] <= self.t1 + 1]
    @property
    def hits(self): return [e['pt'] if e['pat'] == self.tid else (KEY3.get(e['pat'], e['pat']), e['pt']) for e in self.judged]
    @property
    def lost(self): return [e['v'] for e in self.of('lose')]
    @property
    def tiers(self): return [e['parT'] for e in self.judged]
    def names(self, k): return [e['n'] for e in self.of(k)]


# ===================================================================================================== 물음들
HRIG, HER, MIDDLE = 'rlk:boss/scarlet/rig/', 'rlk_rd_al', 'rlk_rd_ring'          # 홍련의 리그 · 그녀의 표식 · 시계의 가운데
ARMS3 = ('h1', 'h2', 'h3', 'h4r', 'h4l', 'clear', *(f't{i}{x}' for i in (1, 2, 3) for x in ('', 's')))          # 소용돌이의 팔 · 창 · 홍련이 막는 창
def parts_of(w): return sum(e.alive and API.TAGS['part'] in e.tags for e in w.s.ents)          # 서 있는 리그의 부품의 수
FLYING = ('rlk_rd_tb', 'rlk_rd_wv', 'rlk_rd_st', 'rlk_rd_fl')          # 던진 칼 · 검기 · 물 위에 남은 별의 줄 · 나는 것의 표식
TICKING = ('rlk_rd_rg', 'rlk_rd_lt', MIDDLE)          # 시계의 소용돌이 · 빛 · 가운데
def loose(w, tags=FLYING): return [e for e in w.s.ents if e.alive and set(tags) & set(e.tags)]


def quiet3(w):
    """끊긴 뒤 아무것도 남지 않았는가(lib2.quiet) + 던진 칼 · 검기 · 별의 줄 · 소용돌이에서 나온 팔도 없다"""
    out = quiet(w); more = sorted({t for e in loose(w) for t in e.tags if t in FLYING}); n = parts_of(w); out += [f'남은 것 {more}'] if more else []
    ph, hers = w.sc('#ph'), len(w.tags(HER)); on = sorted({t for e in loose(w, TICKING) for t in e.tags if t in TICKING}); out += [f'시계가 남았다 {on}'] if on and ph != PH['clock'] else []
    if hers > 1 or hers and not w.sc('#sld') or w.tags('rlk_hr_part') and not hers and ph in (PH['p3'], PH['clock']): out.append(f'홍련 {hers}, 부품 {len(w.tags("rlk_hr_part"))}')
    if w.body is None or ph in (PH['p3'], PH['clock']) and not w.sc('#sld'): d = w.s.storage['rlk:view']['ride']['d']; out += [f'카메라 {d}'] if abs(d - CAMS['play'] / 100) > .001 else []
    return out + ([f'부품이 {n}개다(한 벌은 {w.n3}개)'] if w.body is not None and w.n3 and w.sc('#ph') == PH['p3'] and n > w.n3 else [])


def open3(r, key):
    """-> 빈틈이 약속대로인가, 그 값(클립, 클립에서 빈틈의 끝까지의 틱, 타에서 클립까지). 봉인이 풀린 뒤의 빈틈은 다가올 때까지 기다린 틱(#own)을 뺀다"""
    d, p, o = D3[key], API3.PAT3[key], r.opening()
    if not d['op'] or o is None: return o is None and not d['op'], o
    return o[0] == p.open and abs(o[1] - (API3.CLIPS3[p.open][2]['open'] + d['op']) - (max(x['own'] for x in r.rows) if key == 'seal' else 0)) <= 1, o


def volts3(r, key):
    """벨 손의 번개와 칼의 번개가 표(VOLT3)대로 바뀌는가 -> 어긋난 것 {(부품, 틱): (본 것, 약속)}. 감춰진 틱과, 칼이 손을 떠나 있는 틱의 칼은 뺀다"""
    rows = API3.VOLT3.get(API3.PAT3[key].clip, ()); bad = {}; gone = {x['pt'] for x in r.pat if x['gone']}
    for part in API3.VOLT_PARTS3:
        cur, ev = 'off', {}
        for e in r.of('volt'):
            if e['pat'] == r.tid and e['n'].startswith(part + '/'): ev[e['pt']] = e['n'].split('/')[1]
        for t in range(r.pat[-1]['pt'] + 1):
            cur = ev.get(t, cur); want = next((v for p, _, a, b, v in reversed(rows) if p == part and a <= t <= b), 'off')
            if cur != want and t not in gone: bad[part, t] = (cur, want)
    return bad


def spots3(spot, at, cam, old, new, i=0):
    """순간이동해 온 자리가 약속대로인가 -> 까닭('' = 맞다). at 아바타 · cam 카메라가 보는 쪽 · old 옛 자리 · new 새 자리, i = 별의 몇째 줄(0부터: STAR3 의 at 에서). 설 수 없는 자리였으면 화면 안의 설 수 있는 자리면 된다"""
    her = wrap(yaw_to(at, old) - cam); got = math.dist(at, new); ang = wrap(yaw_to(at, new) - cam); home_ = math.dist(new, old) < .06
    if spot == 'star': d0, table = API3.STAR3['d'], [API3.STAR3['at'][i]]
    else:
        d0, spec = API3.SPOTS3.get(spot) or API.SPOTS[spot]; low = min(LEAST.get(spot, BESIDE[0] if spot == 'front' else 0), spec[1]) if spec[0] == 'her' else 0
        table = [math.copysign(max(low, min(spec[1], abs(her))), s) for s in ((1, -1) if abs(her) < 4.5 or abs(her) > 175 else (math.copysign(1, her),))] if spec[0] == 'her' else list(spec)
    if not standable(new) and not home_: return f'설 수 없는 자리 {fmt(new)}: 가운데에서 {off(*new):.1f}칸'
    if abs(ang) > 96 and not home_: return f'{spot}: 화면 밖이다, {ang:.0f}도 {got:.2f}칸'
    free = [a for a in table if standable(spot_place(at, cam, a, d0))]
    if spot in API3.SPOTS3 and abs(got - d0) < .12 and min(map(abs, table)) - 2.5 < abs(ang) < spec[1] + 2.5 and any(a * ang > 0 or abs(a) < 1 for a in table): return ''          # 정면이면 플레이어의 등에 가리므로 조금 더 비켜서도 된다
    return '' if not free or abs(got - d0) < .12 and any(abs(wrap(ang - a)) < 2.5 for a in free) else f'{spot}: {fmt(free)}도 {d0}칸이어야 한다, {ang:.0f}도 {got:.2f}칸'


def gone_to(w, s, ph, hp=None):
    """이 틱까지 장면 s 가 불렸고 하던 것이 모두 거둬졌는가 -> 어긋난 것들. 끝의 장면(h)에서는 홍련이 장면의 첫 그림까지 곁에 서 있다: 그 뒤에 없는지는 w.left 가 본다"""
    g = w.sc; got = dict(장면=(w.s.storage.get('rlk:story', {}).get('sc') or {}).get('s'), stOn=g('#stOn', 'st'), ph=g('#ph'), pat=g('#pat'), opn=g('#opn'), kd=g('#kd'), bk=g('#bk'), gone=g('#gone'), grg=w.B('grgT'), 음악=g('#mbMusPh', 'mb'), 맞는다='rlk_mb_inv' not in w.body.tags, 홍련=len(w.tags(HER)), 카메라=w.s.storage['rlk:view']['ride']['d'])
    want = dict(장면=s, stOn=1, ph=ph, pat=0, opn=0, kd=0, bk=0, gone=0, grg=0, 음악=0, 맞는다=False, 홍련=int(s == 'h'), 카메라=3.5)
    if hp is not None: got['체력'], want['체력'] = w.B('mhpC'), hp
    return {k: (got[k], v) for k, v in want.items() if got[k] != v}


def cut_floor3(w, to=HP35):
    """3페이즈의 바닥에 닿는다. 감춰진 동안에는 맞지 않으므로 시험의 명령으로"""
    if 'rlk_mb_inv' in w.body.tags: w.fn('boss/test/pattern', None, {'id': {HP35: 83, HP10: 86}[to]})
    else: strike(w, 99999)


def seq3(rows):
    """[(패턴의 이름, 시작한 틱, 그때의 체력)]"""
    out, last = [], (0, 99)
    for r in rows:
        if r['pat'] and (r['pat'] != last[0] or r['pt'] < last[1]): out.append((KEY3.get(r['pat'], KEY2.get(r['pat'], r['pat'])), r['t'], r['mhp']))
        last = (r['pat'], r['pt'])
    return out
