"""lib3.py: 라이덴 3페이즈(다섯 손, 큰 칼 한 자루, 체력 60 → 0 %)의 시험이 함께 쓰는 것. lib2.py 의 세계에 셋째 리그 · 소용돌이의 팔 · 사라지는 박자의 판을 얹는다.

기대하는 값 D3 는 설계(design.md 4.5)의 표와 글을 손으로 옮긴 것이다: 모듈은 보지 않고 적었다. 약속표(api3)가 이 표와 같은지는 test_static3 이 본다.
설계에 없는 것(판정의 모양 · 잠그는 틱 · 움직이지 않는 틱 · 자리의 이름)만 약속표에서 읽는다.
3페이즈에는 시험 번호로 들어간다: 81 처음, 83 체력 35 %, 84 체력 10 %(사라지는 박자), 85 손 넷이 떨어진 뒤, 86 빈손. 80 은 다섯째 북이 터진 틱(갑주가 벗겨지는 장면)부터다."""
from collections import Counter  # noqa: F401
from lib2 import *  # noqa: F401,F403
from mboss_raiden import api3 as API3

PH = {**PH, **API3.PH3}; A3MACRO = tuple(API3.RIG3_MACRO)
HP60, HP35, HP10, HP2 = (BOSS_HP * p // 100 for p in (60, 35, 10, 2))          # 시작 · 오프닝의 검기 · 사라지는 박자 · 손 하나의 몫
LOW, PIPS3 = 1800, 20          # 35 % 아래의 패턴을 볼 때의 체력 · 균형치의 칸


def _t(tid, hits, by, pct, stars, ln, **k):
    """hits 타격의 틱 · by 벨 손(a1 a2 a3 검은 세 팔, l r 그녀의 두 손) · pct 최대 체력의 % · kind F 막는다, S 닷지로만 · stars 금빛 별의 틱 · signs 보라 별의 틱 · ln 클립의 길이 · gone 순간이동(사라짐, 보임) ·
    strong 넘어뜨리는 타 · op 빈틈 · win 빈틈을 주는 것 · at 순간이동 없이 시작하는 거리 · tempo 안쪽의 타에 멈춤이 없다"""
    return {**dict(tid=tid, hits=hits, by=tuple(by.split()), pct=pct, kind='F' * len(hits), stars=stars, signs=(), ln=ln, gone=(), strong=(), op=34, win='last', at=2.6, tempo=True), **k}


D3 = {
    'pass': _t(31, (18, 28, 37, 45, 52), 'r a3 a2 l a1', (4, 4, 4, 4, 7), (11, 21, 30, 38), 70),
    'pass7': _t(32, (18, 27, 35, 42, 48, 54, 60), 'r a3 a2 l r a3 a1', (4, 4, 4, 4, 4, 4, 7), (11, 20, 28), 78),
    'empty': _t(33, (16, 30, 42, 56), 'r a3 r a2', (6, 7, 6, 7), (9, 35), 74, kind='FSFS', signs=(18, 44), win='all'),
    'throw': _t(34, (18, 32, 50, 62), 'r a1 r r', (5, 8, 5, 7), (11, 25, 43, 55), 80, gone=((15, 20), (34, 39), (47, 52)), at=7.5),
    'rift': _t(35, (20, 30, 40, 54), 'a3 a2 a1 l', (5, 5, 5, 8), (13, 23, 33), 72, kind='FFFS', signs=(42,), win='third', op=40, at=6.5),
    'hide_a': _t(36, (14, 22, 41), 'r a3 a2', (4, 4, 10), (7, 15, 34), 59, op=30),
    'hide_b': _t(41, (14, 22, 50), 'r a3 a3', (4, 4, 10), (7, 15, 43), 68, op=30),
    'hide_c': _t(42, (14, 22, 58), 'r a3 a1', (4, 4, 10), (7, 15, 51), 76, op=30),
    'hide2_a': _t(43, (14, 22, 41, 48), 'r a3 a2 a3', (4, 4, 7, 7), (7, 15, 34), 66, op=30),
    'hide2_b': _t(46, (14, 22, 50, 57), 'r a3 a3 a2', (4, 4, 7, 7), (7, 15, 43), 75, op=30),
    'hide2_c': _t(47, (14, 22, 58, 65), 'r a3 a1 r', (4, 4, 7, 7), (7, 15, 51), 83, op=30),
    'catch': _t(37, (38,), 'r', (10,), (31,), 56, win='skill', tempo=False),
    'caught': _t(38, (16,), 'a1', (10,), (9,), 36, win=None, op=0, tempo=False),
    'five': _t(44, (76,), 'r', (20,), (69,), 98, strong=(76,), op=60, gone=((1, 6),), tempo=False),
    'star': _t(45, (16, 30, 43, 55, 66, 80), 'r a3 a2 l a1 r', (5, 5, 5, 5, 5, 8), (9, 23, 36, 48, 59), 98, kind='FFFFFS', signs=(68,), win='burst', at=7.5, gone=((17, 20), (31, 34), (44, 47), (56, 59), (67, 70))),
    'fade1': _t(51, (20, 29, 38, 47, 56), 'l a2 a3 a1 r', (5, 5, 5, 5, 8), (13, 22, 31, 40, 49), 88, win='round', op=0),
    'fade2': _t(52, (20, 29, 38, 56), 'l a2 a3 r', (5, 5, 5, 8), (13,), 88, win='round', op=0),
    'fade3': _t(53, (20, 38, 56), 'l a3 r', (5, 5, 8), (13,), 88, win='round', op=0),
    'fade4': _t(54, (20, 56), 'l r', (5, 8), (13,), 88, win='round', op=0),
    'fade5': _t(55, (56,), 'r', (18,), (49,), 88, win='round', op=0, strong=(56,)),
}
K3 = list(D3); FADES = tuple(k for k in K3 if k.startswith('fade')); RUN3 = [k for k in K3 if k not in FADES]; KEY3 = {v['tid']: k for k, v in D3.items()}
BEAT = (20, 29, 38, 47, 56); FELL = ('a1', 'a2', 'a3', 'l')          # 다섯 박 · 판을 다 막고 벤 차례로 떨어지는 손
DROOP, NEXT, RETRY = (60, 84), 88, 63          # 손이 늘어져 있는 동안 · 다음 판의 처음 · 마지막 타를 막고도 놓친 판이 다시 시작하는 틱
THROW = dict(out=(13, 45), hit=(18, 50)); OPENS = (8, 18, 28); PALM = (11, 26); FIVE3 = dict(grip=(14, 20, 26, 32, 38), pillar=39, still=56, swing=66); STAR3 = dict(sign=68, plant=78, burst=80)
FAM3 = {'pass': 'pass', 'pass7': 'pass', **{k: 'hide' for k in K3 if k.startswith('hide')}}          # 고를 때 하나로 세는 것
FIRST3 = ('pass', 'empty', 'throw', 'rift', 'hide'); FAR3 = ('throw', 'rift', 'star')          # 처음의 차례 · 멀리서 시작하는 것(잇달아 나오지 않는다)
QUIET3 = {'five': (56, 65), 'fade5': (0, 47)}          # 아무 소리도 나지 않는 틱: 휘두르기 앞 · 다섯째 판의 네 박
def fam3(k): return FAM3.get(k, k)
def home(key): return 'low' if key in ('pass7', 'star') or key.startswith('hide2') else 'p3'          # 그 패턴이 나오는 때의 세계
def lose3(key, lv=1): return [hp_of(API3.PCT3[p], lv) for p in D3[key]['pct']]
def perfect3(key, skip=(), lead=1):
    """표대로 막는 손: 타마다 lead 틱 앞에 F(막을 수 없는 타는 닷지). skip = 놓칠 타의 차례(1부터)"""
    return {h - lead: 'F' if k == 'F' else 'S' for i, (h, k) in enumerate(zip(D3[key]['hits'], D3[key]['kind']), 1) if i not in skip}


# ===================================================================================================== 화면
EYE, BACK, TILT, TAN_V, TAN_H = 2.7, 3.5, 5.6, .70, 1.245          # 카메라: 아바타의 3.5칸 뒤, 바닥에서 2.7칸 위에서 5.6도 아래를 본다. 시야 70도, 16:9
def pic(p, at, cam):
    """자리 p (x, 높이, z) 가 화면의 어디에 보이는가 -> (옆, 위, 깊이). ± 1 이 화면의 가장자리, + 가 오른쪽과 위. 깊이가 0 보다 작으면 카메라의 뒤다"""
    f, r = way(cam), way(cam + 90); dx, dz = p[0] - at[0], p[2] - at[1]; a, s, h, t = dx * f[0] + dz * f[1] + BACK, dx * r[0] + dz * r[1], p[1] - 201 - EYE, math.radians(TILT); deep = a * math.cos(t) - h * math.sin(t); k = max(deep, .05)
    return s / (k * TAN_H), (h * math.cos(t) + a * math.sin(t)) / (k * TAN_V), deep
def seen_at(p, at, cam, edge=.97):
    """자리 p 가 화면에 보이는가 -> 까닭('' = 보인다): 화면 밖 · 아바타의 등(너비 .7칸, 높이 1.85칸)에 가림"""
    x, y, deep = pic(p, at, cam)
    if deep <= .1 or abs(x) > edge or abs(y) > edge: return f'화면 밖 ({x:.2f}, {y:.2f}, 깊이 {deep:.1f})'
    top, side = pic((at[0], 202.85, at[1]), at, cam)[1], .35 / (BACK * TAN_H); return f'아바타에 가린다 ({x:.2f}, {y:.2f})' if deep > BACK + .2 and abs(x) < side and y < top else ''


FLYERS = {'fx/p3/thrown': 'rlk_rd_tb', 'fx/p3/wave': 'rlk_rd_wv'}          # 효과가 세우고 모듈이 옮기는 것: 그리지 않는 세계(light)에도 있어야 한다


class World3(World2):
    """3페이즈의 세계. ready() 는 싸움의 한가한 때, fade(n) 은 사라지는 박자의 n 번째 판이 막 시작한 때, out() 은 다섯째 북이 터진 틱"""
    SOFT = (*World2.SOFT, 'rlk_rd_f3')          # 3페이즈의 글꼴로 그린 카드도 제 시계(fx/e/p3/clock)가 거둔다. 나는 것과 별의 줄은 loose() 가 따로 본다
    MORE = ('hnd', 'rnd', 'rok', 'hng', 'hdn', 'hdl', 'fvn', 'fvo', 'fvw', 'cgt', 'own', 'rfx', 'rfz', 'stx', 'stz', 'gr3')          # 약속한 점수(FP3): 틱마다 줄에 담는다

    def __init__(self, **k): self.b3, self.f3, self.hp3, self.held, self.n3 = {}, {}, HP60, False, 0; super().__init__(**k); self.b1 = self.snap() if self.body and self.sc('#ph') == PH['p1'] else None          # 1페이즈의 처음: 시험 71 ~ 75 는 3페이즈에서 되돌아가지 않는다(test/enter)

    # ---------------------------------------------------------------- 기록
    def call(self, fid, c, macro=None):
        if fid.startswith(NS):
            x = fid[len(NS):]; here = dict(pos=tuple(c.pos), yaw=c.rot[0] % 360, pitch=c.rot[1]); a = dict(macro or {})
            if x.startswith('rig3/'):
                y = x[5:]; k, _, n = y.partition('/')
                if k in ('play', 'model') and n and not n.startswith('_') or k == 'volt' and '/' in n and '/o_' not in n or k == 'hand' and n.endswith('/off'): self.log(k, n)          # 리그가 제 안에서 부르는 것(보는 쪽에 따라 다른 번개 모델, 떨어지는 손의 틱)은 적지 않는다
                elif k == 'arm' and n in ('h1', 'h2', 'h3', 'h4r', 'h4l', 'clear'): self.log('arm', n, **here)
                elif y in ('hide', 'unhide'): self.vis = y == 'unhide'; self.log('rig', y)
                elif y in ('spawn', 'strip'): self.vis = True; self.log('rig3', y)
                elif y in A3MACRO: self.log('outline', y, a=a)
            elif x == 'rig2/shed': self.log('rig2', 'shed')
            elif x.startswith('fx/p3/') and x.count('/') == 2: self.log('fx3', x[6:], a=a, **here)
            elif x.startswith('fx/out/') and x.count('/') == 2: self.log('fxo', x[7:], a=a, **here)
            elif x.startswith('ghost3/') and x.count('/') == 1: self.log('ghost3', x[7:], **here)
            if self.light and x in FLYERS: self.s.cmd(split(f'summon minecraft:item_display ~ ~ ~ {{Tags:["{FLYERS[x]}","rlk_rd_fx","rlk_room","rlk_mb_aux"]}}'), c); next(e for e in reversed(self.s.ents) if FLYERS[x] in e.tags).rot = [c.rot[0], 0.0]          # 모듈은 이것을 옮기고 이것이 있는 데에서 친다
            if self.light and x == 'fx/p3/wave_split': [e.tags.discard('rlk_rd_wv') or setattr(e, 'alive', False) for e in self.s.ents if 'rlk_rd_wv' in e.tags]
            if self.light and x.startswith(('rig3/', 'ghost3/')): return 1
        return super().call(fid, c, macro)

    def state(self): r = super().state(); r.update({k: self.sc('#' + k) for k in self.MORE}, bmax=self.B('balMax') if self.body else 0, bt=self.sc('#mbTest', 'mb')); return r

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
        q = self.rows[-1]; raise AssertionError(f'{what or "기다리던 것이 오지 않는다"}: {({k: q[k] for k in ("t", "ph", "pat", "pt", "opn", "bk", "gone", "rec", "stg", "mhp", "inv", "hnd", "rnd", "hng", "fvn", "fvo")})}')

    def heal(self):
        super().heal()
        if self.body and self.sc('#ph') == PH['p3']: self.B('mhpC', self.hp3); self.B('bal', PIPS3); self.B('balT', 0)

    def to3(self, limit=360):
        """시험 번호 81: 3페이즈의 처음 -> 싸움이 시작되어(p3_ready 가 끝나) 한가해질 때까지 걸린 틱"""
        self.go(81); n = self.until(lambda: self.sc('#ph') == PH['p3'], limit, '3페이즈에 들어가지 않는다'); self.run(API3.READY['len'] + 2, lambda: self.face() or {}); return n + self.until(self.idle, limit, '3페이즈가 한가해지지 않는다')

    def ready(self, dist=2.6, wait=12, n='p3', **k):
        """싸움의 한가한 때(한 번 만들어 담아 둔 것)로 되돌리고 자리를 잡는다. n = 'p3' 체력 60 %, 'low' 35 % 아래(오프닝의 검기는 막은 뒤), 0 ~ 4 는 북이 그만큼 찢어진 2페이즈(lib2). 기록은 지우지 않는다"""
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
        """35 % 아래로, 싸움에서처럼: 한 타로 35 % 에 닿고, 오프닝의 검기를 퍼펙트로 막고, 다음 한가한 때까지"""
        five = D3['five']; self.hp3 = HP35; self.lock(False); strike(self, 99999); self.until(lambda: self.sc('#pat') == five['tid'], 300, '35 % 에 닿아도 오프닝의 검기가 오지 않는다'); self.lock(True)
        self.until(lambda: self.sc('#pt') >= five['hits'][0] - 2 or self.sc('#pat') != five['tid'], 160); self.tick(f=True); self.until(lambda: self.sc('#opn') > 0, 12, '퍼펙트로 막아도 검기가 갈라지지 않는다'); self.until(self.idle, 300, '검기의 빈틈이 끝나지 않는다'); self.hp3 = LOW; self.place(); self.heal(); self.run(40); self.heal()

    def begin(self, key, limit=60, **k):
        if key in D2: return super().begin(key, limit, **k)
        e0, r0 = len(self.ev), len(self.rows); self.test(D3[key]['tid'])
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
        own = 시험의 명령이 아니라 싸움에서처럼 틱 안에서 스스로 시작한다. 사라지는 박자의 판은 round() 로 본다. 2페이즈의 패턴의 이름이면 lib2 의 것"""
        if key in D2: return super().play(key, plan, **{k_: v for k_, v in dict(dist=dist, n=n, move=move, act=act, after=after, limit=limit, at=at, cam=cam, wait=wait, have=have, own=own).items() if v is not None}, **k)
        d = D3[key]; tid = d['tid']; ours = (tid, D3['caught']['tid']) if key == 'catch' else (tid,); self.ready(d['at'] if dist is None else dist, wait=wait, n=n or home(key), **k); self.set(**(have or {})); plan, at = dict(plan or {}), dict(at or {})
        e0, r0 = (len(self.ev), len(self.rows)) if own else self.begin(key); end = None; seen = self.sc('#pat') == tid
        if own: self.choose(key)
        for _ in range(limit):
            pt = self.sc('#pt') + 1 if self.sc('#pat') == tid else -1; kw = self.hand(plan, pt)
            if act: kw.update(act(pt) or {})
            if pt in at: at.pop(pt)(self)
            if move: move(self)
            else: self.face(cam)
            r = self.tick(**kw); seen = seen or r['pat'] == tid
            if own and seen: self.lock(True)
            if seen and r['pat'] not in ours and r['opn'] == 0 and r['grg'] == 0 and end is None: end = len(self.rows)
            if end is not None and len(self.rows) - end >= after: break
        return Run3(self, key, e0, r0, end, seen)

    # ---------------------------------------------------------------- 사라지는 박자
    def fade(self, n=1):
        """n 번째 판이 막 시작한 때로 되돌린다. 앞의 판들은 표대로 막고 늘어진 손을 베어 지나왔다(한 번 만들어 담아 둔다)"""
        t = self.s.t; self.held = False
        if n in self.f3: self.back(self.f3[n], keep=True); self.shift(t + 200 - self.s.t); return
        if n == 1: self.ready(wait=2, n='low'); self.go(84, lock=False); self.until(lambda: self.sc('#pat') == D3['fade1']['tid'], 300, '사라지는 박자가 시작되지 않는다')
        else:
            r = self.round(n - 1, perfect3(f'fade{n - 1}'))
            if self.sc('#pat') != D3[f'fade{n}']['tid']: self.until(lambda: self.sc('#pat') == D3[f'fade{n}']['tid'], 60, f'{n - 1}번째 판을 다 막고 손을 베어도 {n}번째 판이 오지 않는다 {r.next} {r.hits} {r.tiers}')
        self.heal(); self.f3[n] = self.snap()

    def round(self, n, plan=None, cut=66, blow=None, act=None, at=None, move=None, limit=180, fresh=True, after=0):
        """n 번째 판 하나를 그 처음부터: plan 대로 막고 cut 틱에 늘어진 손을 벤다(None = 베지 않는다, blow(w) = 베는 것). 다음 판이나 다른 일이 시작된 틱에서(after 틱 더 돌고) 멎는다: Run3.next = 그때의 (페이즈, 패턴)"""
        if fresh: self.fade(n)
        key = f'fade{n}'; tid = D3[key]['tid']; plan, at = dict(plan or {}), dict(at or {}); e0, r0, last, end = len(self.ev), len(self.rows), self.sc('#pt'), None
        for _ in range(limit):
            on = self.sc('#pat') == tid and end is None; pt = self.sc('#pt') + 1 if on else -1; kw = self.hand(plan, pt)
            if act: kw.update(act(pt) or {})
            if pt in at: at.pop(pt)(self)
            if on and cut is not None and pt >= cut and self.sc('#btHold', 'cb') != 1: (blow or strike)(self); cut = None
            if move: move(self)
            else: self.face()
            r = self.tick(**kw)
            if end is None and (r['pat'] != tid or r['pt'] < last or r['ph'] != PH['fade']): end = len(self.rows); nxt = r['ph'], KEY3.get(r['pat'], r['pat'])
            last = r['pt']
            if end is not None and len(self.rows) - end >= after: break
        q = Run3(self, key, e0, r0, end, True, stop=end); q.next = nxt if end is not None else None; return q

    # ---------------------------------------------------------------- 갑주가 벗겨지는 장면
    def out(self, true=False):
        """갑주가 벗겨지는 장면의 처음으로(#ph 5). true = 다섯째 북을 진짜로 다 막아 터뜨린다, 아니면 시험 번호 80"""
        if true: self.play('drum5', perfect2('drum5'), after=0, limit=D2['drum5']['hits'][-1] + 6)
        else: self.ready(n=4, wait=2); self.go(80)
        self.until(lambda: self.sc('#ph') == PH['out'], 40, '갑주가 벗겨지는 장면이 시작되지 않는다')


class Run3(Run2):
    """3페이즈의 패턴 하나의 기록. past = 끝난 틱까지의 줄의 수(rows 에서). 타격은 누가 쳤든(몸 · 날아간 칼 · 소용돌이의 팔 · 검기 · 별) 모두 차례대로 센다"""

    def __init__(self, w, key, e0, r0, end, seen, stop=None):
        self.w, self.key, self.tid, self.started, self.end, self.past = w, key, D3[key]['tid'], seen, end, None if end is None else end - r0; self.ev = w.ev[e0:]; self.rows = w.rows[r0:]; self.cmds = w.cmds[r0:]; self.mine = w.mine[r0:]
        self.pat = [r for r in (w.rows[r0:stop - 1] if stop else self.rows) if r['pat'] == self.tid]; self.t0 = self.pat[0]['t'] - self.pat[0]['pt'] if self.pat else None; self.t1 = self.pat[-1]['t'] if self.pat else 0

    @property
    def judged(self): return [e for e in self.of('judge') if self.key not in FADES or e['t'] <= self.t1]
    @property
    def hits(self): return [e['pt'] if e['pat'] == self.tid else (KEY3.get(e['pat'], e['pat']), e['pt']) for e in self.judged]
    @property
    def lost(self): return [e['v'] for e in self.of('lose')]
    @property
    def tiers(self): return [e['parT'] for e in self.judged]
    def names(self, k): return [e['n'] for e in self.of(k)]


# ===================================================================================================== 물음들
def parts_of(w): return sum(e.alive and API.TAGS['part'] in e.tags for e in w.s.ents)          # 서 있는 리그의 부품의 수
FLYING = ('rlk_rd_tb', 'rlk_rd_wv', 'rlk_rd_st')          # 던진 칼 · 검기 · 물 위에 남은 별의 줄
def loose(w, tags=FLYING): return [e for e in w.s.ents if e.alive and set(tags) & set(e.tags)]


def quiet3(w):
    """끊긴 뒤 아무것도 남지 않았는가(lib2.quiet) + 던진 칼 · 검기 · 별의 줄 · 소용돌이에서 나온 팔도 없다"""
    out = quiet(w); more = sorted({t for e in loose(w) for t in e.tags if t in FLYING}); n = parts_of(w); out += [f'남은 것 {more}'] if more else []
    return out + ([f'부품이 {n}개다(한 벌은 {w.n3}개)'] if w.body is not None and w.n3 and w.sc('#ph') == PH['p3'] and n > w.n3 else [])


def open3(r, key):
    """-> 빈틈이 약속대로인가, 그 값(클립, 클립에서 빈틈의 끝까지의 틱, 타에서 클립까지). 멀리서 휘청한 검기의 빈틈은 다가올 때까지 기다린 틱을 뺀다"""
    d, p, o = D3[key], API3.PAT3[key], r.opening()
    if not d['op'] or o is None: return o is None and not d['op'], o
    return o[0] == p.open and abs(o[1] - (API3.CLIPS3[p.open][2]['open'] + d['op'])) <= 1, o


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


def cut_floor3(w, to=HP35):
    """3페이즈의 바닥에 닿는다. 감춰진 동안에는 맞지 않으므로 시험의 명령으로"""
    if 'rlk_mb_inv' in w.body.tags: w.fn('boss/test/pattern', None, {'id': {HP35: 83, HP10: 84}[to]})
    else: strike(w, 99999)


def seq3(rows):
    """[(패턴의 이름, 시작한 틱, 그때의 체력)]"""
    out, last = [], (0, 99)
    for r in rows:
        if r['pat'] and (r['pat'] != last[0] or r['pt'] < last[1]): out.append((KEY3.get(r['pat'], KEY2.get(r['pat'], r['pat'])), r['t'], r['mhp']))
        last = (r['pat'], r['pt'])
    return out
