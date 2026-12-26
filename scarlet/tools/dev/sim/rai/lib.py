"""lib.py: 라이덴의 시험이 함께 쓰는 것. sk/full.py 의 세계(진짜 입력 · player/tick · 보스 틀 · 박자를 rlk:tick 의 차례로) 위에 홍련 대신 라이덴을 세운다.

    python3 -B test_x.py <팩> [<리소스팩>] [부분 …]

기대하는 값(표 D)은 design.md 4.3 을 보고 손으로 적었다. 생성기의 표와 견주는 것은 test_static 이 한다: 여기서 api 를 읽어 기대를 만들면 틀린 표도 통과한다.
api 에서 가져오는 것은 몸이 움직일 수 있는 틱(MOVES)뿐이다(설계에는 없고 약속표에만 있다)."""
import math, re, sys, time
from pathlib import Path
sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / 'sk'))
import full
from full import *  # noqa: F401,F403   (H, C0, Ctx, Ent, DP, setup, split …)
sys.path.insert(0, str(DP / 'tools'))
from mboss_raiden import api as API

T0 = time.time()
FN = DP / 'data/rlk/function'; RD = FN / 'boss/raiden'; NS = 'rlk:boss/raiden/'
_rest = [a for a in sys.argv[1:] if not (Path(a) / 'pack.mcmeta').exists() or (Path(a) / 'assets').is_dir()]
RP = next((Path(a).resolve() for a in _rest if (Path(a) / 'assets').is_dir()), None)
ARGS = [a for a in _rest if not (Path(a) / 'assets').is_dir()]
OK, NOTE = [], []


def ck(name, ok, info=''):
    OK.append(bool(ok)); print(('ok  ' if ok else 'FAIL') + ' ' + name + (f'  | {info}' if not ok and info != '' else ''), flush=True); return bool(ok)


def note(*a): print('     ', *a, flush=True)


def parts(names):
    bad = [a for a in ARGS if a not in names]
    if bad: sys.exit(f'모르는 부분: {bad} (있는 것: {" ".join(names)})')
    return ARGS or list(names)


def done():
    print(f'{sum(OK)} ok, {len(OK) - sum(OK)} fail, {time.time() - T0:.0f} s'); sys.exit(0 if OK and all(OK) else 1)


# ===================================================================================================== 기대하는 값 (design.md 4.1 ~ 4.3 에서 손으로)
# tid 번호 · hits 타격의 틱(클립의 틱 = 설계의 틱 + 2, 0틱에서 시작하는 패턴은 자세를 잡는 8틱이 더 앞에 있다) · pct 최대 체력의 몫 · kind F 막는다, S 막을 수 없다
# win all 모두 퍼펙트, last 마지막이 퍼펙트, dodge 피함 · op 빈틈의 틱 · clip 빈틈의 클립 · cnt 세는 소리 · beat 이어 치는 동안 멈춤을 끄는가 · d 시작하는 거리
D = {
    'step': dict(tid=1, design=(34, 62, 90), hits=(36, 64, 92), pct=(10, 10, 10), kind='FFF', win='all', op=25, clip='step_open', cnt={6: 'foot', 20: 'foot'}, beat=1, d=2.4),
    'back': dict(tid=2, design=(34, 48, 76, 90), hits=(36, 50, 78, 92), pct=(9, 9, 9, 9), kind='FFFF', win='all', op=30, clip='back_open', cnt={6: 'draw', 20: 'draw'}, beat=1, d=2.4),
    'long': dict(tid=3, design=(28, 42, 56, 84), hits=(38, 52, 66, 94), pct=(8, 8, 8, 16), kind='FFFF', win='last', op=35, clip='long_open', cnt={8: 'tap', 22: 'tap'}, beat=1, d=2.4),
    'wheel_a': dict(tid=4, design=(28, 56, 70, 84), hits=(38, 66, 80, 94), pct=(8, 8, 8, 8), kind='FFFF', win='all', op=30, clip='wheel_open', cnt={8: 'turn', 22: 'turn', 52: 'turn'}, beat=1, d=2.4),
    'wheel_b': dict(tid=42, design=(28, 42, 56, 70, 84), hits=(38, 52, 66, 80, 94), pct=(8, 8, 8, 8, 8), kind='FFFFF', win='all', op=30, clip='wheel_open', cnt={8: 'turn', 22: 'turn'}, beat=1, d=2.4),
    'wheel_c': dict(tid=43, design=(28, 42, 56, 84), hits=(38, 52, 66, 94), pct=(8, 8, 8, 8), kind='FFFF', win='all', op=30, clip='wheel_open', cnt={8: 'turn', 22: 'turn', 80: 'turn'}, beat=1, d=2.4),
    'fall': dict(tid=5, design=(56,), hits=(66,), pct=(22,), kind='F', win='last', op=40, clip='fall_open', cnt={8: 'stamp', 22: 'stamp'}, beat=0, d=2.4),
    'ankle1': dict(tid=6, design=(28,), hits=(38,), pct=(15,), kind='S', win='dodge', op=(20, 30), clip='ankle_open', cnt={8: 'tap', 22: 'lay'}, beat=0, d=2.4),
    'ankle2': dict(tid=62, design=(28, 56), hits=(38, 66), pct=(15, 15), kind='SS', win='dodge', op=(20, 30), clip='ankle_open', cnt={8: 'tap', 22: 'lay'}, beat=1, d=2.4),
    'drag': dict(tid=7, design=(56, 84), hits=(66, 94), pct=(12, 15), kind='FF', win='last', op=30, clip='drag_open', cnt={8: 'heavy', 22: 'heavy', 36: 'heavy', 50: 'heavy'}, beat=1, d=10.0),
    'block': dict(tid=8, design=(28, 56, 84), hits=(38, 66, 94), pct=(12, 12, 12), kind='FFF', win='last', op=25, clip='block_open', cnt={8: 'guard', 22: 'shove'}, beat=1, d=2.4),
}
KEYS = list(D); KEY_OF = {v['tid']: k for k, v in D.items()}
FAM = {'wheel_a': 'wheel', 'wheel_b': 'wheel', 'wheel_c': 'wheel', 'ankle1': 'ankle', 'ankle2': 'ankle'}
RHYTHM = {'step', 'back', 'long', 'wheel_a', 'wheel_b', 'wheel_c', 'block'}      # 이어 치는 박자 패턴 (4.2 「박자 패턴은 잇달아 둘까지」)
HPMAX = 268                                                                     # 플레이어의 최대 체력. 피해의 몫은 여기의 %
PIPS, BOSS_HP, FLOOR = 12, 3700, 2220
STAR, STAR_V = 7, 12                                                            # 금빛 별 · 보라 별이 타격 앞에 뜨는 틱
COUNTING = {'foot', 'heavy', 'tap', 'draw', 'turn', 'stamp', 'lay', 'guard', 'shove'}
WALK = .215                                                                     # 플레이어가 걷는 빠르기(칸/틱)
MID, RING = (API.CX + .5, API.CZ + .5), API.WALK                                # 경기장의 가운데(그 블록의 한가운데)와 몸이 걷는 반지름: 어느 경기장인지는 약속표가 안다
def off(x, z): return math.hypot(x - MID[0], z - MID[1])          # 경기장의 가운데에서 잰 거리
def lose(key): return [round(p * HPMAX / 100) for p in D[key]['pct']]


# ===================================================================================================== 세계
class World:
    """라이덴전 하나. row = 틱마다의 상태, ev = 그 틱에 불린 것 (dict: t · pat · pt · k 종류 · n 이름 · a 값)"""

    def __init__(self, seed=11, boss='raiden', lock=True, kit=False, ready=True):
        s, pl = setup(seed=seed, hp=BOSS_HP, cls=full.Full); self.s, self.pl, self.me = s, pl, ('e', pl.id); s.pl_ = pl; s.setsc('#10', 'tmp', 10); s.kit_real = kit
        for l in (FN / 'load.mcfunction').read_text(encoding='utf-8').split('\n'):          # 닷지 키를 거르는 값과 박자의 스위치의 처음 값
            if ('#dk' in l or '#btOn' in l) and not l.startswith('#'): s.cmd(split(l), C0)
        for k in ('rlk:player/die', 'rlk:combat/input/poll_attack', 'rlk:combat/input/poll_right', 'rlk:player/knockback/start'): s.cache.pop(k, None)
        self.ev, self.rows, self.cmds = [], [], []; self._at = None; self._call = s.call; s.call = self.call; self._cmd = s.cmd; s.cmd = self.cmd; self.rot = {}; self._setup = False
        self.start(boss)
        if ready and boss == 'raiden': self.to_fight(); self.lock(lock)

    # ---------------------------------------------------------------- 점수
    def sc(self, h, o='rdm', v=None): return (self.s.sc(h, o) or 0) if v is None else self.s.setsc(h, o, v)
    def P(self, o, v=None): return self.sc(self.me, o, v)
    @property
    def body(self): return H.body_of(self.s)
    def B(self, o, v=None): return self.sc(('e', self.body.id), o, v)
    def lock(self, on=True): self.sc('#lock', 'rdm', 1 if on else 0)
    def pctx(self): return Ctx(self.pl, tuple(self.pl.pos), tuple(self.pl.rot))
    def fn(self, f, c=None, m=None): return self.s.call('rlk:' + f, c or self.pctx(), m)

    # ---------------------------------------------------------------- 시작
    def start(self, boss='raiden', limit=400):
        s = self.s; self.boss = boss
        self.fn('boss/test/special', None, {'id': boss})
        for _ in range(limit):
            if self.body is not None and self.sc('#mbOn', 'mb') == 1: break
            H.world_sc(s)
        assert self.body is not None, f'{boss}: 몸이 서지 않는다'
        if not self._setup:
            self.P('pid', 1); self.P('init', 1); self.fn('char/setup', C0); self.fn('player/reset_one')
            for l in ('player/sk/load', 'player/hud/setup'): self.fn(l, C0)
            for k, v in (('#4', 4), ('#10', 10), ('#neg1', -1), ('#100', 100), ('#1000', 1000)): self.sc(k, 'tmp', v)
            self._setup = True

    def to_fight(self, limit=80):
        """등장(클립 intro, 20틱)을 그대로 지나 싸움까지. -> 걸린 틱"""
        for n in range(limit):
            if self.sc('#mbSt', 'mb') == 1 and self.sc('#ph') == 1: return n
            self.tick()
        raise AssertionError(f'싸움이 시작되지 않는다: #mbSt {self.sc("#mbSt", "mb")} #ph {self.sc("#ph")}')

    # ---------------------------------------------------------------- 기록
    def log(self, k, n, **a): p = self._at or (self.sc('#pat'), self.sc('#pt')); self.ev.append(dict(t=self.s.t, pat=p[0], pt=p[1], k=k, n=n, **a))          # _at: 판정의 처음에 본 패턴(그 안에서 균형이 0 이 되면 패턴이 바로 지워진다)

    def call(self, fid, c, macro=None):
        s = self.s
        if fid == 'rlk:mboss/hurt':
            self._at = (self.sc('#pat'), self.sc('#pt'))
            try: return self._call(fid, c, macro)
            finally: self._at = None
        if fid.startswith(NS):
            x = fid[len(NS):]
            if x.startswith('rig/play/'): self.log('play', x[9:])
            elif x.startswith('fx/snd/'): self.log('snd', x[7:])
            elif x.startswith('fx/p/'): self.log('fx', x[5:], pos=tuple(c.pos), a=dict(macro or {}))
            elif x == 'rig/outline': self.log('outline', x, a=dict(macro or {}))
        elif fid == 'rlk:boss/scarlet/fx/p/glint': self.log('star', 'glint', pos=tuple(c.pos), a=dict(macro or {}))
        elif fid == 'rlk:boss/scarlet/fx/snd/parry_cue': self.log('starsnd', 'parry_cue')
        elif fid == 'rlk:mboss/hz/make': self.log('hz', 'make', dmg=s.sc('#hzD', 'mb'), tell=s.sc('#hzW', 'mb'), np=s.sc('#hzNoParry', 'mb'), kb=s.sc('#hzKB', 'mb'), st=s.sc('#hzStr', 'mb') or 0, shape=s.sc('#hzK', 'mb'), r=s.sc('#hzR', 'mb'), ang=s.sc('#hzAng', 'mb'), yaw=c.rot[0] % 360)
        elif fid == 'rlk:player/def/end': self.log('judge', 'judge', parT=self.sc('#parT', 'tmp'), dodged=self.sc('#dodged', 'tmp'), pdg=self.sc('#pdg', 'tmp'), np=self.sc('#hcNP', 'tmp'))
        elif fid == 'rlk:player/kd/struck': self.log('struck', 'struck')
        elif fid == 'rlk:player/take_damage':
            h0 = self.P('curHealth'); pat, pt = self._at or (self.sc('#pat'), self.sc('#pt')); r = self._call(fid, c, macro)
            self.ev.append(dict(t=s.t, pat=pat, pt=pt, k='lose', n='lose', v=h0 - self.P('curHealth'))); return r
        elif fid == 'rlk:combat/apply' and c.ex is not None and c.ex is self.body:
            h0 = self.B('mhpC'); a = dict(basic=self.sc('#basic', 'tmp'), skill=self.sc('#skillDmg', 'tmp'), fin=self.P('atkStep') == 3); pt, pat = self.sc('#pt'), self.sc('#pat'); r = self._call(fid, c, macro)
            self.ev.append(dict(t=s.t, pat=pat, pt=pt, k='dealt', n='dealt', v=h0 - (self.B('mhpC') if self.body else 0), **a)); return r
        return self._call(fid, c, macro)

    def cmd(self, t, c):
        """모의기가 모르는 것 하나: 부품의 회전(리그가 클립을 이을 때 지금 자세를 읽는다). merge 한 값을 부품의 번호마다 적어 두었다가 돌려준다"""
        if t[:3] == ['data', 'merge', 'entity'] and len(t) > 4 and 'left_rotation:[' in t[4]: self.rot[t[3]] = [float(x.rstrip('f')) for x in re.search(r'left_rotation:\[([^\]]*)\]', t[4])[1].split(',')]
        if t[:3] == ['data', 'modify', 'storage'] and t[-1] == 'transformation.left_rotation' and t[6:8] == ['from', 'entity']: self.s.storage.setdefault(t[3], {})[t[4]] = list(self.rot.get(t[8], [0., 0., 0., 1.])); return 1
        return self._cmd(t, c)

    def state(self):
        b, p = self.body, self.pl; g = self.sc
        return dict(t=self.s.t, pat=g('#pat'), pt=g('#pt'), hold=g('#btHold', 'cb'), on=self.s.sc('#btOn', 'tmp'), opn=g('#opn'), rec=g('#rec'), hp=self.P('curHealth'), kd=g('#kd', 'sk'),
                    ph=g('#ph'), bal=self.B('bal') if b else 0, grg=self.B('grgT') if b else 0, mhp=self.B('mhpC') if b else 0, pos=(b.pos[0], b.pos[2]) if b else None, yaw=b.rot[0] % 360 if b else None,
                    d=math.hypot(b.pos[0] - p.pos[0], b.pos[2] - p.pos[2]) if b else None, at=(p.pos[0], p.pos[2]))

    def tick(self, **k):
        n = self.s.ncmd; full.tick(self.s, **k); self.cmds.append(self.s.ncmd - n); r = self.state(); self.rows.append(r); return r

    def run(self, n, f=lambda: {}):
        for _ in range(n): self.tick(**f())

    # ---------------------------------------------------------------- 자리
    def place(self, dist=2.4, x=MID[0], z=MID[1], side=0.0):
        """라이덴을 가운데에, 플레이어를 그 남쪽 dist 칸에. 둘이 마주 본다"""
        H.place_player(self.s, x + side, z + dist); H.place_body(self.s, x, z); self.face()

    def face(self):
        b, p = self.body, self.pl
        if b: p.rot = [math.degrees(math.atan2(-(b.pos[0] - p.pos[0]), b.pos[2] - p.pos[2])), 0.0]

    def walk(self, v, keep=1.4):
        """플레이어가 라이덴에게서 v 칸 멀어진다(음수 = 다가간다, keep 칸 앞에서 막힌다: rlk_bodyr 의 규칙)"""
        b, p = self.body, self.pl; dx, dz = p.pos[0] - b.pos[0], p.pos[2] - b.pos[2]; d = math.hypot(dx, dz) or 1e-6
        if v < 0: v = -min(-v, max(0.0, d - keep))
        H.place_player(self.s, p.pos[0] + dx / d * v, p.pos[2] + dz / d * v); self.face()

    def strafe(self, v):
        b, p = self.body, self.pl; dx, dz = p.pos[0] - b.pos[0], p.pos[2] - b.pos[2]; d = math.hypot(dx, dz) or 1e-6
        H.place_player(self.s, p.pos[0] - dz / d * v, p.pos[2] + dx / d * v); self.face()

    # ---------------------------------------------------------------- 준비 · 패턴 하나
    def idle(self): return self.sc('#pat') == 0 and self.sc('#opn') == 0 and self.sc('#kd') == 0 and self.B('grgT') == 0 and self.sc('#btK', 'cb') == 0

    def ready(self, dist=2.4, wait=36, **k):
        """아무 일도 없는 때까지 기다리고, 체력 · 균형 · 자리를 처음으로 돌린다"""
        self.lock(True)
        for _ in range(300):
            if self.idle(): break
            self.tick()
        else: raise AssertionError(f'한가해지지 않는다: {self.rows[-1]}')
        self.fn('player/sk/cut'); self.place(dist, **k); self.heal(); self.run(wait); self.heal(); self.place(dist, **k)
        self.sc('#gr', 'rdm', 0)

    def heal(self):
        for o, v in (('curHealth', HPMAX), ('dead', 0), ('dashInvT', 0), ('dashCool', 0)): self.P(o, v)
        if self.body: self.B('mhpC', BOSS_HP); self.B('bal', PIPS); self.B('balT', 0)

    def begin(self, key, limit=60):
        """시험 번호로 패턴을 건다 -> 시작한 뒤의 첫 틱까지의 기록 번호"""
        e0, r0 = len(self.ev), len(self.rows); self.fn('boss/test/pattern', None, {'id': D[key]['tid']}); self.lock(True)
        for _ in range(limit):
            if self.sc('#pat') == D[key]['tid']: break
            self.tick()
        return e0, r0

    def play(self, key, plan=None, dist=None, move=None, act=None, after=60, limit=420, at=None, **k):
        """패턴 하나를 처음부터 끝까지, 빈틈까지, 그 뒤 after 틱 더. plan {패턴의 틱: 'F' 막기 · 'S' 닷지 · 'L' 베기}, move(w) 는 틱마다 플레이어를 옮긴다, act(pt) -> tick 의 키, at {틱: 할 일}"""
        self.ready(D[key]['d'] if dist is None else dist, **k); plan = dict(plan or {}); at = dict(at or {}); e0, r0 = self.begin(key); tid = D[key]['tid']; end = None; seen = self.sc('#pat') == tid
        for i in range(limit):
            pt = self.sc('#pt') + 1 if self.sc('#pat') == tid else -1; a = plan.pop(pt, None); kw = dict(f=a == 'F', q=a == 'S', lc=a == 'L')
            if act: kw.update(act(pt) or {})
            if pt in at: at.pop(pt)(self)
            if move: move(self)
            else: self.face()
            r = self.tick(**kw); seen = seen or r['pat'] == tid
            if seen and r['pat'] != tid and r['opn'] == 0 and r['grg'] == 0 and end is None: end = len(self.rows)
            if end is not None and len(self.rows) - end >= after: break
        return Run(self, key, e0, r0, end, seen)

    def left(self):
        """라이덴의 것 가운데 남은 것: 리그의 부품을 뺀 rlk_rd_* 와 판정"""
        return sorted({f'{e.etype}:{t}' for e in self.s.ents if e.alive for t in e.tags if (t.startswith('rlk_rd_') and 'rlk_rd_part' not in e.tags and t != 'rlk_rd_part' and e is not self.body) or t == 'rlk_mb_hz'})

    def scheds(self): return sorted(f for f in self.s.sched if f.startswith(NS))

    def errors(self, name='모의기가 모르는 명령 · 없는 함수'):
        miss = {k: v for k, v in self.s.missing.items() if k != 'rlk:player/elem_tick'}
        ck(f'{name}: 없다', not self.s.errors and not miss, (list(self.s.errors.items())[:5], dict(list(miss.items())[:8])))


class Run:
    """패턴 하나의 기록"""

    def __init__(self, w, key, e0, r0, end, seen):
        self.w, self.key, self.tid, self.started, self.end = w, key, D[key]['tid'], seen, end; self.ev = w.ev[e0:]; self.rows = w.rows[r0:]; self.cmds = w.cmds[r0:]
        self.pat = [r for r in self.rows if r['pat'] == self.tid]

    def of(self, k, n=None): return [e for e in self.ev if e['k'] == k and (n is None or e['n'] == n)]
    def ticks(self, k, n=None): return [e['pt'] for e in self.of(k, n) if e['pat'] == self.tid]
    @property
    def judged(self): return self.of('judge')
    @property
    def hits(self): return [e['pt'] if e['pat'] == self.tid else (-1, e['pt']) for e in self.judged]
    @property
    def lost(self): return [e['v'] for e in self.of('lose')]
    @property
    def tiers(self): return [e['parT'] for e in self.judged]
    @property
    def plays(self): return [e['n'] for e in self.of('play')]

    def opening(self):
        """-> None 또는 (클립, 클립이 걸린 뒤 #opn 이 0 이 되기까지의 세계 틱, 마지막 타격에서 클립까지의 세계 틱)"""
        o = [e for e in self.of('play') if e['n'].endswith('_open')]; on = [r for r in self.rows if r['opn'] > 0]
        if not o and not on: return None
        t = o[0]['t'] if o else on[0]['t']; j = max([e['t'] for e in self.judged if e['t'] <= t], default=t); w = [r for r in self.rows if not r['hold']]
        return (o[0]['n'] if o else None, sum(r['t'] >= t and r['t'] <= (on[-1]['t'] if on else t - 1) for r in w), sum(j < r['t'] <= t for r in w))

    def moved(self, eps=.004):
        """패턴이 도는 동안 몸이 자리를 옮긴 틱 {틱: 칸}"""
        out = {}
        for a, b in zip(self.rows, self.rows[1:]):
            if b['pat'] == self.tid and a['pat'] == self.tid and b['pt'] != a['pt']:
                m = math.hypot(b['pos'][0] - a['pos'][0], b['pos'][1] - a['pos'][1])
                if m > eps: out[b['pt']] = round(m, 3)
        return out

    def turned(self):
        out = {}
        for a, b in zip(self.rows, self.rows[1:]):
            if b['pat'] == self.tid and a['pat'] == self.tid and b['pt'] != a['pt']:
                m = abs((b['yaw'] - a['yaw'] + 180) % 360 - 180)
                if m > .01: out[b['pt']] = round(m, 2)
        return out

    def at(self, pt): return next((r for r in self.pat if r['pt'] == pt), None)


def fmt(xs): return [round(x, 2) for x in xs]


def perfect(key, skip=()):
    """표대로 막는 손: 타마다 1틱 앞에 F(막을 수 없는 타는 닷지). skip = 놓칠 타의 차례(1부터)"""
    return {h - 1: 'F' if k == 'F' else 'S' for i, (h, k) in enumerate(zip(D[key]['hits'], D[key]['kind']), 1) if i not in skip}


def chase(key, d0, v):
    """약속표의 규칙(발을 떼는 틱 안에서만, 다가섬 .48 · 물러섬 .15 · 잠근 뒤 .34, 2.2칸에서 멈춤)으로 가장 잘 따라붙었을 때 타격 틱의 거리. v = 플레이어가 멀어지는 빠르기"""
    d, hits = d0, D[key]['hits']; locks = [h - x.lock for h, x in zip(hits, API.HITS[key])]; out = []
    for t in range(1, hits[-1] + 1):
        d = max(d + v, 1.4)
        if any(a < t <= b for a, b in API.MOVES[key]):
            far = API.LONG_BACK['dist']; lk = any(l < t < h for l, h in zip(locks, hits))
            if key == 'long' and API.LONG_BACK['from'] < t <= API.LONG_BACK['to']: d += min(far - d, API.LONG_BACK['speed']) if d < far else -min(d - far, .48)          # 길어지는 찌르기의 쉬는 박: 4.6칸을 지킨다
            elif d > 2.5 or (lk and d > 2.2): d -= min(d - 2.2, .34 if lk else .48)
            elif d < 2.0: d += min(2.0 - d, .15)
        if t in hits: out.append(round(d, 2))
    return out
