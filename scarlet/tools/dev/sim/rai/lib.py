"""lib.py: 라이덴의 시험이 함께 쓰는 것. sk/full.py 의 세계(진짜 입력 · player/tick · 보스 틀 · 박자를 rlk:tick 의 차례로) 위에 라이덴과 아바타를 세운다.

    python3 -B test_x.py <팩> [<리소스팩>] [부분 …]

기대하는 값은 모두 약속표(api)에서 셈한다: 여기에는 타격의 틱도 세기도 적지 않는다. 약속표가 설계(design.md 4.3)와 같은지는 test_static 이 본다.
카메라(플레이어, w.pl)와 몸(아바타, w.av)은 따로 있다: 순간이동의 자리는 카메라가 보는 쪽에서 재고, 맞는 것은 아바타다. 닷지는 진짜로 아바타를 옮기고, 걷기만 여기서 옮긴다.
한 번 만든 세계는 snap() 으로 담아 두었다가 back() 으로 되돌린다: 한 틱마다 끊어 보는 시험이 이것으로 빨라진다."""
import json, math, os, pickle, random, re, sys, time
from pathlib import Path
sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / 'sk'))
import full
from full import *  # noqa: F401,F403   (H, C0, Ctx, Ent, DP, setup, split …)
sys.path.insert(0, str(DP / 'tools'))
from mboss_raiden import api as API, proj as PROJ

import mcsim, fast  # noqa: E402
PLAIN = os.environ.get('RAI_PLAIN') == '1'          # 지름길을 쓰지 않는다(지름길이 같은 셈을 하는가: python3 -B fast.py <팩>)
if not PLAIN: fast.put_on()

_RANGE, INF = {}, float('inf')
def span_of(r):
    """'3..' · '..5' · '2' -> (가장 작은, 가장 큰)"""
    v = _RANGE.get(r)
    if v is None: lo, dots, hi = r.partition('..'); v = _RANGE[r] = (int(lo) if lo else -INF, (int(hi) if hi else INF) if dots else int(lo))
    return v


_SEL = {}
def sel_of(sel):
    """고르개를 한 번만 읽는다 -> (종류, type, 아닌 type, 태그들, 아닌 태그들, 거리, 점수들, limit, nearest) · False(그 밖의 조건이 있다: 모의기가 읽는다)"""
    m = re.fullmatch(r'@([aesp])(?:\[(.*)\])?', sel)
    if not m: return False
    typ = no = dist = None; yes, nots, scores, limit, near, body = [], [], [], None, False, m[2] or ''; sc = re.search(r'scores=\{([^{}]*)\}', body)
    if sc: scores = [(o, span_of(r)) for o, r in (x.split('=') for x in sc[1].split(','))]; body = (body[:sc.start()] + body[sc.end():]).strip(',').replace(',,', ',')
    for a in filter(None, body.split(',')):
        k, eq, v = a.partition('=')
        if not eq or not v or v == '!' or any(x in v for x in '{}[]"'): return False
        if k == 'tag': (nots if v[0] == '!' else yes).append(v.lstrip('!'))
        elif k == 'type' and typ is None and no is None: typ, no = (None, v[1:].replace('minecraft:', '')) if v[0] == '!' else (v.replace('minecraft:', ''), None)
        elif k == 'distance' and dist is None: lo, dots, hi = v.partition('..'); dist = (float(lo) if lo else -1, (float(hi) if hi else 1e9) if dots else float(lo))
        elif k == 'limit': limit = int(v)
        elif k == 'sort' and v == 'nearest': near = True
        else: return False
    return m[1] == 's', m[1] in 'ap', typ, no, frozenset(yes), frozenset(nots), dist, scores, limit, near


CMP = {'<': lambda a, b: a < b, '<=': lambda a, b: a <= b, '=': lambda a, b: a == b, '>=': lambda a, b: a >= b, '>': lambda a, b: a > b}
SUM = {'=': lambda a, b: b, '+=': lambda a, b: a + b, '-=': lambda a, b: a - b, '*=': lambda a, b: a * b, '/=': lambda a, b: math.floor(a / b) if b else a, '%=': lambda a, b: a % b if b else a, '<': min, '>': max}

T0 = time.time()
FN = DP / 'data/rlk/function'; RD = FN / 'boss/raiden'; NS = 'rlk:boss/raiden/'
_rest = [a for a in sys.argv[1:] if not (Path(a) / 'pack.mcmeta').exists() or (Path(a) / 'assets').is_dir()]
RP = next((Path(a).resolve() for a in _rest if (Path(a) / 'assets').is_dir()), None)
ARGS = [a for a in _rest if not (Path(a) / 'assets').is_dir()]
OK, GROUP = [], []


def ck(name, ok, info=''):
    """검사 하나. 묶음(group) 안에서는 틀린 것만 제 줄에 적고, 맞은 것은 묶음의 줄이 센다"""
    ok = bool(ok); OK.append(ok)
    if GROUP: GROUP[-1].append(ok)
    if not GROUP or not ok: print(('ok  ' if ok else 'FAIL') + ' ' + name + (f'  | {str(info)[:700]}' if not ok and info != '' else ''), flush=True)
    return ok


class group:
    """with group('무엇'): 그 안의 검사들을 한 줄로 적는다"""
    def __init__(self, name): self.name = name
    def __enter__(self): GROUP.append([])
    def __exit__(self, *a): g = GROUP.pop(); GROUP and GROUP[-1].extend(g); print(('ok  ' if all(g) else '----') + f' {self.name}: {sum(g)}/{len(g)}', flush=True)


def note(*a): print('     ', *a, flush=True)


def parts(names):
    """부분의 이름과 `부분:패턴,패턴` 꼴의 고르기 -> (돌 부분, 고른 패턴 또는 None)"""
    a = [x.split(':') for x in ARGS]; bad = [x[0] for x in a if x[0] not in names]
    if bad: sys.exit(f'모르는 부분: {bad} (있는 것: {" ".join(names)})')
    only = {k for x in a if len(x) > 1 for k in x[1].split(',')}
    return [x[0] for x in a] or list(names), only or None


def done():
    print(f'{sum(OK)} ok, {len(OK) - sum(OK)} fail, {time.time() - T0:.0f} s (셈 {time.process_time():.0f} s)'); sys.exit(0 if OK and all(OK) else 1)


# ===================================================================================================== 기대하는 값: 약속표에서
REG = json.loads((DP / 'tools/mboss_registry.json').read_text(encoding='utf-8')); BOSS = next(b for b in REG['boss'] if b['id'] == API.ID); AREN = REG['arenas'][BOSS['arena']]
PCTI = {c: p for p, c in API.PCT.items()}                                       # 계수 -> 최대 체력의 %
HPMAX, DEF = 268, 38                                                            # 시험의 플레이어(sk/own.py): 최대 체력, 방어
PIPS, BOSS_HP, FLOOR = 12, API.HP, API.HP * API.FLOOR_P1 // 1000
LV = {0: 'easy', 1: 'normal', 2: 'hard', 3: 'extreme', 4: 'fish'}               # 난이도: rlk:diff/set {n} (fish = 간고등어)
ST_IN = {0: 160, 1: 228, 2: 274, 3: 296, 4: 114}                                # 받는 피해(%). sk/test_diff 가 이 값을 지킨다
WALK = .215                                                                     # 플레이어가 걷는 빠르기(칸/틱)
RIDE = 2.2                                                                       # 플레이어는 아바타의 머리 위에 앉아 있다(칸). 모듈이 플레이어의 자리를 아바타의 자리로 잘못 쓰면 여기서 드러난다
MID, RING, SAFE = (API.CX + .5, API.CZ + .5), API.WALK, AREN['safe'] - .5       # 경기장의 가운데(그 블록의 한가운데), 걷는 반지름, 라이덴이 순간이동해 설 수 있는 반지름(mboss/mv/ok)
def hp_of(c, lv=1, boss=None): b = boss or BOSS; x = b['atk'] * c * b['dmgMul'] // 10000 * b['atkMul'] // 100; return x * 160 // (160 + DEF) * ST_IN[lv] // 100
HP27 = {3: 9, 4: 11, 5: 13, 6: 18, 7: 18, 8: 22, 9: 25, 10: 27, 13: 36, 18: 47, 20: 54}      # 12-27까지 한 타가 깎은 HP(보통)
def raised(ck, coef):
    """coef {약속한 %: 계수}: 12-29(사용자: 「보스 공격력 좀 올려」)에 한 타마다 1.1 ~ 1.27배로 올랐고, 센 타가 여전히 더 세다"""
    q = {p: (hp_of(c), HP27[p]) for p, c in sorted(coef.items())}; ck('한 타의 HP 가 12-27까지의 1.1 ~ 1.27배다', all(1.1 <= a / b <= 1.27 for a, b in q.values()), q); v = [a for a, _ in q.values()]; ck('약속한 %가 큰 타가 더 세다', v == sorted(v), q)
def want_of(p):
    hs = API.HITS[p.key]; ts = API.hit_ticks(p.key); evs = API.CLIPS[p.clip][2]
    return dict(tid=p.tid, hits=ts, kind=''.join(h.mode for h in hs), pct=tuple(PCTI[h.dmg] for h in hs), win=p.win, clip=p.open, op=API.OPEN_LEN[p.key], len=API.CLIPS[p.clip][0],
                stars={API.star_tick(p.key, i): i for i, h in enumerate(hs, 1) if h.mode == 'F' and API.star_tick(p.key, i) is not None}, signs={API.star_tick(p.key, i): i for i, h in enumerate(hs, 1) if h.mode == 'S' and API.star_tick(p.key, i) is not None},
                blinks={e: evs[e] for e in API.BLINKS.get(p.clip, {})}, shots=API.SHOTS.get(p.key), lines=API.LINES.get(p.key))
D = {p.key: want_of(p) for p in API.PATTERNS}
for _k, _d in D.items():
    if _d['lines']: _d['signs'].update({API.ev(API.PAT[_k].clip, e): e for e in API.CLIPS[API.PAT[_k].clip][2] if e[0] == 'v' and e[1:].isdigit()})
KEYS = list(D); KEY_OF = {v['tid']: k for k, v in D.items()}
FAM = {k: f for f, ks in API.FAMILY.items() for k in ks}
def fam(k): return FAM.get(k, k)
START = {k: (API.PAT[k].rng[0] + .01 <= 2.6 <= API.PAT[k].rng[1] and 2.6) or API.SPOTS[API.PAT[k].pre][0] for k in KEYS}          # 순간이동 없이 시작하는 자리(always 는 어디서든 순간이동한다)
def lose(key, lv=1): return [hp_of(h.dmg, lv) for h in API.HITS[key]]
def off(x, z): return math.hypot(x - MID[0], z - MID[1])          # 경기장의 가운데에서 잰 거리
def wrap(a): return (a + 180) % 360 - 180
def yaw_to(a, b): return math.degrees(math.atan2(-(b[0] - a[0]), b[1] - a[1]))          # (x, z) 에서 (x, z) 를 보는 각도. + 로 갈수록 화면의 오른쪽
def way(yaw): r = math.radians(yaw); return -math.sin(r), math.cos(r)
def fmt(xs): return [round(x, 2) if isinstance(x, (int, float)) else x for x in xs]


# ===================================================================================================== 세계
_DATA = {}
def data_of(s, nbt):
    """summon 의 NBT 에서 카드가 품은 것(data) 가운데 수명(w)과 다음 모습(n)만. 모습의 나머지는 셈에 쓰이지 않는다"""
    if nbt not in _DATA:
        i = nbt.index(',data:{') + 6; n, j = 0, i
        while True:
            n += {'{': 1, '}': -1}.get(nbt[j], 0); j += 1
            if n == 0: break
        def cut(d): return {k: (cut(v) if isinstance(v, dict) else v) for k, v in d.items() if k in ('w', 'n', 'data')}
        try: _DATA[nbt] = cut(s.snbt(nbt[i:j]))
        except ValueError: _DATA[nbt] = {}
    return json.loads(json.dumps(_DATA[nbt]))


def merge(a, b):
    """게임의 NBT 덮어쓰기: 묶음끼리는 안으로 들어가 덮어쓴다"""
    for k, v in json.loads(json.dumps(b)).items():
        if isinstance(v, dict) and isinstance(a.get(k), dict): merge(a[k], v)
        else: a[k] = v


# 그리기만 하는 함수들: light 세계는 돌리지 않는다(싸움의 결과는 같고 두 배쯤 빠르다). 라이덴의 리그 · 효과 · 허물은 부른 것만 적는다
SIGHT = tuple('rlk:' + f for f in ('player/hud/tick', 'player/hotbar/fill', 'mboss/bars', 'player/def/fx/tick', 'player/def/fx/g/x', 'view/post/grade_want', 'char/motion/yaw', 'char/motion/observe', 'char/motion/clip/show', 'char/motion/arc/cue', 'char/motion/turn/off'))


class World:
    """라이덴전 하나. rows = 틱마다의 상태, ev = 그 틱에 불린 것 (dict: t · pat · pt · k 종류 · n 이름 …)"""

    def __init__(self, seed=11, boss='raiden', lock=True, kit=False, ready=True, lv=1, light=False, pace=False):
        full.SLOT[0] = 0          # 고른 칸은 모의기의 전역이다: 앞의 세계에서 스킬을 쓴 손이 남긴 칸이면 F 도 닷지 키도 들어가지 않는다
        s, pl = setup(seed=seed, hp=BOSS_HP, cls=full.Full); self.s, self.pl, self.me = s, pl, ('e', pl.id); s.pl_ = pl; s.setsc('#10', 'tmp', 10); s.kit_real = kit
        for k, v in (('#kyP', 1 if full.LAYOUT in 'CD' else 0), ('#kyQ', 4), ('#kyD', 0)): s.setsc(k, 'opt', v)          # 팩은 버스트 키가 어느 입력인지 이미 안다(player/key/ask): 'p' 한 틱도 버스트 키다
        for l in (FN / 'load.mcfunction').read_text(encoding='utf-8').split('\n'):          # 닷지 키를 거르는 값과 박자의 스위치의 처음 값
            if ('#dk' in l or '#btOn' in l) and not l.startswith('#'): s.cmd(split(l), C0)
        for k in ('rlk:player/die', 'rlk:combat/input/poll_attack', 'rlk:combat/input/poll_right', 'rlk:player/knockback/start', 'rlk:view/stop_h'): s.cache.pop(k, None)
        s.cache['rlk:player/def/beat/st/one'] = []          # 느린 화면이 디스플레이의 보간을 늘이는 것: 화면의 일이고 모의기는 엔티티의 NBT 전체를 읽지 못한다
        s.cache['rlk:view/talk/name/get'] = []          # 이름표의 글자 폭: rlk:load 가 저장소에 적는 표를 읽는다. 여기서는 load 를 다 돌리지 않는다(이름표는 sk/test_talk 의 것이다)
        self.av = Ent('mannequin', tuple(pl.pos), (pl.rot[0], 0.0), ['rlk_view', 'rlk_av', 'rlk_body']); self.av.data.update(ground=True, Motion=[0.0] * 3); s.ents += [self.av, Ent('marker', tuple(pl.pos), (0.0, 0.0), ['rlk_view', 'rlk_aim'])]; pl.tags.discard('rlk_body')          # 아바타: 맞고 움직이는 몸. rlk_aim = 조준점의 표식
        self.ev, self.rows, self.cmds, self.mine, self.lines = [], [], [], [], 0; self._at = None; self._src = None; self._call = s.call; s.call = self.call; self._cmd = s.cmd; s.cmd = self.cmd; self._select = s.select; s.select = self.pick; self.rot, self.pc = {}, {}; self.vis = True; self.made = {}; self._setup = False; self.lv = lv
        if PLAIN: self.quick, self.count, s.select = (lambda t, c: t), (lambda t, c: None), self._select
        self.light = light; self.fn('diff/set', C0, {'n': lv})
        if not pace: self.sc('#qk', 'opt', 0)          # 패턴을 표의 틱으로 돌린다. pace = True 면 난이도의 빠르기로(mboss/quick: 한 틱에 두 걸음이 섞인다)
        self.start(boss)
        if light: s.cache.update({f: [] for f in SIGHT})
        if ready and boss == 'raiden': self.to_fight(); self.lock(lock)

    # ---------------------------------------------------------------- 점수
    def sc(self, h, o='rdm', v=None): return (self.s.sc(h, o) or 0) if v is None else self.s.setsc(h, o, v)
    def P(self, o, v=None): return self.sc(self.me, o, v)
    @property
    def body(self): return H.body_of(self.s)
    def B(self, o, v=None): return self.sc(('e', self.body.id), o, v)
    def lock(self, on=True): self.sc('#lock', 'rdm', 1 if on else 0)
    def pctx(self): return Ctx(self.pl, tuple(self.pl.pos), tuple(self.pl.rot))
    def bctx(self): b = self.body; return Ctx(b, tuple(b.pos), tuple(b.rot))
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
        self.av.pos = list(self.pl.pos); self.vis = True

    def to_fight(self, limit=80):
        """등장(클립 intro)을 그대로 지나 싸움까지. -> 걸린 틱"""
        for n in range(limit):
            if self.sc('#mbSt', 'mb') == 1 and self.sc('#ph') == API.PH['p1']: return n
            self.tick()
        raise AssertionError(f'싸움이 시작되지 않는다: #mbSt {self.sc("#mbSt", "mb")} #ph {self.sc("#ph")}')

    # ---------------------------------------------------------------- 담아 두기 · 되돌리기
    LOOSE = ('fl', 'bars', 'iframe_end', 'difficulty', 'revive', 'rn_left', 'dash_t0', 'gt_off', 'rig')          # 모의기의 나머지 상태(읽힌 청크 · 보스바 …)

    def snap(self):
        """지금의 세계. 0.5ms"""
        s = self.s
        if not hasattr(self, 'big'): self.big = {k for k, v in s.storage.items() if len(json.dumps(v, default=str)) > 60000}          # 바뀌지 않는 큰 표는 담지 않는다
        return (pickle.dumps((s.ents, {k: v for k, v in s.storage.items() if k not in self.big}, s.motion, s.attrs, self.rot, self.made, {k: getattr(s, k) for k in self.LOOSE}), 4), dict(s.scores), dict(s.sched), (s.t, s.slot, full.SLOT[0], self.vis, len(self.ev), len(self.rows), len(self.cmds)),
                s.erng.getstate(), random.getstate(), (s.zone.id if s.zone else None))

    def back(self, sn, keep=False):
        """담아 둔 때로. keep = 기록(ev · rows)은 그대로 두고 이어 쓴다"""
        s = self.s; s.ents, st, s.motion, s.attrs, self.rot, self.made, loose = pickle.loads(sn[0]); s.storage = {**{k: v for k, v in s.storage.items() if k in self.big}, **st}; s.scores = dict(sn[1]); s.sched = dict(sn[2])
        for k, v in loose.items(): setattr(s, k, v)
        s.t, s.slot, full.SLOT[0], self.vis, ne, nr, nc = sn[3]; s.erng.setstate(sn[4]); random.setstate(sn[5]); s.stack.clear(); s.keys = set(); self._at = self._src = None
        self.pl = s.pl_ = s.pl = next(e for e in s.ents if e.id == self.me[1]); self.av = next(e for e in s.ents if 'rlk_av' in e.tags); s.zone = next((e for e in s.ents if e.id == sn[6]), s.zone)
        if not keep: del self.ev[ne:], self.rows[nr:], self.cmds[nc:], self.mine[nc:]

    # ---------------------------------------------------------------- 기록
    def log(self, k, n, **a): p = self._at or (self.sc('#pat'), self.sc('#pt')); self.ev.append(dict(t=self.s.t, pat=p[0], pt=p[1], k=k, n=n, **a))          # _at: 판정의 처음에 본 패턴(그 안에서 균형이 0 이 되면 패턴이 바로 지워진다)

    def call(self, fid, c, macro=None):
        s = self.s
        if fid == 'rlk:mboss/hurt':
            self._at = (self.sc('#pat'), self.sc('#pt')); self._src = self.made.get(s.sc(('e', c.ex.id), 'mbHzI') if c.ex is not None else None)
            try: return self._call(fid, c, macro)
            finally: self._at = self._src = None
        if fid.startswith(NS):
            x = fid[len(NS):]; here = dict(pos=tuple(c.pos), yaw=c.rot[0] % 360)
            if x.startswith('rig/play/'): self.log('play', x[9:])
            elif x in ('rig/hide', 'rig/unhide'): self.vis = x == 'rig/unhide'; self.log('rig', x[4:])
            elif x == 'rig/spawn': self.vis = True
            elif x.startswith('rig/volt/'): self.log('volt', x[9:])
            elif x == 'rig/outline': self.log('outline', x, a=dict(macro or {}))
            elif x.startswith('fx/snd/'): self.log('snd', x[7:], **here)
            elif x.startswith('fx/p/'): self.log('fx', x[5:], a=dict(macro or {}), pitch=c.rot[1], **here)
            elif x == 'fx/clear': self.log('fx', 'clear', a={}, **here)
            elif x.count('/') == 2 and x.startswith(('ghost/out/', 'ghost/in/')) or x == 'ghost/clear': self.log('ghost', x[6:], **here)          # 그 밑(at/)은 허물이 스스로 고른 자세
            elif x == 'proj/clear': self.log('proj', 'clear')
            if self.light and x.startswith(('rig/', 'fx/', 'ghost/')): return 1
        elif fid == 'rlk:boss/scarlet/fx/p/glint': self.log('star', 'glint', pos=tuple(c.pos), a=dict(macro or {}))
        elif fid == 'rlk:boss/scarlet/fx/snd/parry_cue': self.log('starsnd', 'parry_cue')
        elif fid == 'rlk:mboss/hz/make':
            src = 'proj' if any(f.startswith(NS + 'proj/') for f in s.stack) else 'body'
            self.log('hz', 'make', src=src, dmg=s.sc('#hzD', 'mb'), tell=s.sc('#hzW', 'mb'), np=s.sc('#hzNoParry', 'mb'), kb=s.sc('#hzKB', 'mb'), st=s.sc('#hzStr', 'mb') or 0, shape=s.sc('#hzK', 'mb'), r=s.sc('#hzR', 'mb'), hw=s.sc('#hzHW', 'mb'), ang=s.sc('#hzAng', 'mb'), pos=tuple(c.pos), yaw=c.rot[0] % 360)
            r = self._call(fid, c, macro); self.made[s.sc('#hzLast', 'mb')] = src; return r
        elif fid == 'rlk:player/def/end': self.log('judge', 'judge', src=self._src, d=math.dist(self.av.pos[::2], self.body.pos[::2]) if self.body else None, parT=self.sc('#parT', 'tmp'), dodged=self.sc('#dodged', 'tmp'), pdg=self.sc('#pdg', 'tmp'), np=self.sc('#hcNP', 'tmp'))
        elif fid == 'rlk:player/kd/struck': self.log('struck', 'struck')
        elif fid == 'rlk:player/knockback/start': self.log('push', 'push', v=self.sc('#cmKB', 'tmp'))
        elif fid == 'rlk:player/take_damage':
            h0 = self.P('curHealth'); pat, pt = self._at or (self.sc('#pat'), self.sc('#pt')); src = self._src; r = self._call(fid, c, macro)
            self.ev.append(dict(t=s.t, pat=pat, pt=pt, k='lose', n='lose', src=src, v=h0 - self.P('curHealth'))); return r
        elif fid == 'rlk:combat/apply' and c.ex is not None and c.ex is self.body:
            h0 = self.B('mhpC'); b0 = self.B('bal'); a = dict(basic=self.sc('#basic', 'tmp'), skill=self.sc('#skillDmg', 'tmp'), fin=self.P('atkStep') == 3, inv='rlk_mb_inv' in c.ex.tags); pt, pat, opn, grg = self.sc('#pt'), self.sc('#pat'), self.sc('#opn'), self.B('grgT'); r = self._call(fid, c, macro)
            self.ev.append(dict(t=s.t, pat=pat, pt=pt, k='dealt', n='dealt', v=h0 - (self.B('mhpC') if self.body else 0), bal=b0 - (self.B('bal') if self.body else 0), opn=opn, grg=grg, **a)); return r
        return self._call(fid, c, macro)

    def quick(self, t, c):
        """execute 의 맨 앞에 붙은 if|unless score 들을 바로 셈한다(뜻은 모의기의 것과 같다. 명령의 셋 가운데 둘이 이것이다) -> 끝났으면 그 값, 남았으면 남은 execute 의 토큰들"""
        s = self.s; sc = s.scores; i, n = 1, len(t); me = ('e', c.ex.id) if c.ex is not None else None
        while i + 5 < n and t[i + 1] == 'score' and (t[i] == 'if' or t[i] == 'unless'):
            h = t[i + 2]
            if h[0] != '#': h = me if h == '@s' else None
            if h is None: break
            a = sc.get((h, t[i + 3])); op = t[i + 4]
            if op == 'matches': j = i + 6; ok = False
            else:
                g = t[i + 5]; j = i + 7
                if g[0] != '#': g = me if g == '@s' else None
                if g is None or j > n: break
            if op != 'matches': b = sc.get((g, t[i + 6])); ok = a is not None and b is not None and CMP[op](a, b)
            elif a is not None: lo, hi = span_of(t[i + 5]); ok = lo <= a <= hi
            if ok == (t[i] == 'unless'): s.ncmd += 1; return 0
            i = j
        if i == 1: return t
        if i >= n: s.ncmd += 1; return 1
        if t[i] == 'run': s.ncmd += 1; return self.cmd(t[i + 1:], c)
        return ['execute', *t[i:]]

    def pick(self, sel, c):
        """모의기의 select 와 같은 것을 고르개를 다시 읽지 않고 한 번에 거른다"""
        q = _SEL.get(sel)
        if q is None: q = _SEL[sel] = sel_of(sel)
        if q is False: return self._select(sel, c)
        me, player, typ, no, yes, nots, dist, scores, limit, near = q; out = []; sc = self.s.scores; at = c.pos
        for e in (self.s.ents if not me else (c.ex,) if c.ex is not None else ()):
            if not yes.issubset(e.tags) or not e.alive or (typ is not None and e.etype != typ) or (player and e.etype != 'player') or (nots and not nots.isdisjoint(e.tags)) or (no is not None and e.etype == no): continue
            if dist and not dist[0] <= math.dist(e.pos, at) <= dist[1]: continue
            if scores and not all(v is not None and lo <= v <= hi for v, lo, hi in ((sc.get((('e', e.id), o)), *r) for o, r in scores)): continue
            out.append(e)
            if limit and not near and len(out) == limit: break
        if near: out.sort(key=lambda e: math.dist(e.pos, at)); out = out[:limit] if limit else out
        return out

    def count(self, t, c):
        """가짜 이름과 @s 의 scoreboard players set · add · remove · operation 을 바로 셈한다. 그 밖의 것과 아직 없는 점수를 읽는 것은 None: 모의기에게 맡긴다"""
        s = self.s; sc = s.scores; op, h = t[2], t[3]; me = ('e', c.ex.id) if c.ex is not None else None
        if t[1] != 'players' or (h[0] != '#' and (h != '@s' or me is None)): return None
        q = (h if h[0] == '#' else me, t[4]); a = sc.get(q) or 0
        if len(t) == 6:
            if op not in ('set', 'add', 'remove'): return None
            v = int(t[5]); v = mcsim.i32(v if op == 'set' else a + v if op == 'add' else a - v)
        else:
            g = t[6]; f = SUM.get(t[5])
            if op != 'operation' or f is None or (g[0] != '#' and (g != '@s' or me is None)): return None
            b = sc.get((g if g[0] == '#' else me, t[7]))
            if b is None: return None
            v = mcsim.i32(f(a, b))
        sc[q] = v; s.ncmd += 1; return v if len(t) == 6 and h[0] == '#' else 1

    def cmd(self, t, c):
        """모의기가 모르는 것 셋: 부품의 회전과 도장 PortalCooldown(리그가 클립을 이을 때 지금 자세를, 날의 번개를 바꿀 때 움직임이 끝나는 틱을 읽는다. merge 한 값을 부품의 번호마다 적어 두었다가 돌려준다), summon 의 소수점 없는 x · z 는 그 블록의 한가운데라는 것(경기장의 표식),
        효과의 카드와 허물이 제 다음 모습과 수명을 `data` 에 품고 스스로 이어 가는 것(data.n 을 덮어쓰고 지운다, 있는지 묻는다, data.w 를 점수로 읽는다: 길이 없으면 0)"""
        k = t[0]
        if k == 'execute':
            t = self.quick(t, c)
            if type(t) is not list: return t
            i = next((i for i in range(1, len(t) - 4) if t[i] in ('if', 'unless') and t[i + 1:i + 4] == ['data', 'entity', '@s'] and t[i + 4].startswith('data.')), None) if '@s' in t and 'data' in t else None
            if i is None: return self._cmd(t, c)
            q = ['#has', t[i], t[i + 4], *t[i + 5:]]; return self.cmd(q, c) if i == 1 else self._cmd([*t[:i], 'run', *q], c)
        if k == '#has':
            try: ok = self.s.path_get(c.ex.data, t[2][5:]) is not None
            except (KeyError, IndexError): ok = False
            return 0 if ok != (t[1] == 'if') else self.cmd(t[4:], c) if t[3] == 'run' else self.cmd(['execute', *t[3:]], c)
        if k == 'scoreboard' and len(t) in (6, 8):
            v = self.count(t, c)
            if v is not None: return v
        if k not in ('data', 'summon'): return self._cmd(t, c)
        if t[:4] == ['data', 'remove', 'entity', '@s'] and t[4].startswith('data.'):
            m = re.fullmatch(r'data\.(.+?)(?:\[(\d+)\])?', t[4]); d = c.ex.data
            try: (d[m[1]].pop(int(m[2])) if m[2] else d.pop(m[1])); return 1
            except (KeyError, IndexError): return 0
        if t[0] == 'summon' and len(t) > 4:
            if any(re.fullmatch(r'-?\d+', x) for x in (t[2], t[4])): t = [*t[:2], *(str(float(x) + .5) if i != 1 and re.fullmatch(r'-?\d+', x) else x for i, x in enumerate(t[2:5])), *t[5:]]
            r = self._cmd(t, c)
            if len(t) > 5 and ',data:{' in t[5]: self.s.ents[-1].data.update(data_of(self.s, t[5]))
            return r
        if t[:3] == ['data', 'get', 'entity'] and len(t) > 4 and t[4] == 'PortalCooldown': return self.pc.get(t[3], 0)
        if t[:3] == ['data', 'get', 'entity'] and len(t) > 4 and t[4].startswith('data.'):
            try: return self._cmd(t, c)
            except KeyError: return 0
        if t[:3] == ['data', 'modify', 'entity'] and t[4:7] == ['{}', 'merge', 'from'] and t[3] == '@s' == t[8]:
            try: merge(c.ex.data, (self.s.path_get(c.ex.data, t[9][5:]) or {}).get('data', {}))
            except (KeyError, IndexError): return 0
            return 1
        if t[:3] == ['data', 'merge', 'entity'] and len(t) > 4 and 'left_rotation:[' in t[4]:
            self.rot[t[3]] = [float(x.rstrip('f')) for x in re.search(r'left_rotation:\[([^\]]*)\]', t[4])[1].split(',')]; m = re.search(r'PortalCooldown:(\d+)', t[4])
            if m: self.pc[t[3]] = int(m[1])
        if t[:3] == ['data', 'modify', 'storage'] and t[-1] == 'transformation.left_rotation' and t[6:8] == ['from', 'entity']: self.s.storage.setdefault(t[3], {})[t[4]] = list(self.rot.get(t[8], [0., 0., 0., 1.])); return 1
        return self._cmd(t, c)

    def state(self):
        b, p = self.body, self.av; g = self.sc; xz = (p.pos[0], p.pos[2])
        r = dict(t=self.s.t, pat=g('#pat'), pt=g('#pt'), hold=g('#btHold', 'cb'), wt=g('#wt'), opn=g('#opn'), rec=g('#rec'), hp=self.P('curHealth'), kd=g('#kd', 'sk'), down=g('#kd'), ph=g('#ph'), at=xz, cam=self.pl.rot[0] % 360,
                 bk=g('#bk'), bs=g('#bs'), gone=g('#gone'), pj=g('#pj'), vis=self.vis, last=g('#last'), sq=g('#sq'), hz=g('#mbHzOn', 'mb'), pos=None, yaw=None, d=None, ang=None, inv=None, rule=None, bal=0, grg=0, mhp=0, y=0)
        if b is not None:
            bx = (b.pos[0], b.pos[2]); r.update(pos=bx, y=b.pos[1], yaw=b.rot[0] % 360, d=math.dist(bx, xz), ang=wrap(yaw_to(xz, bx) - self.pl.rot[0]), inv='rlk_mb_inv' in b.tags, rule=API.BODY_TAG in b.tags, bal=self.B('bal'), grg=self.B('grgT'), mhp=self.B('mhpC'))
        return r

    def tick(self, **k):
        self.P('pmAirN', 0)          # 아바타는 늘 땅에 서 있다(모의기는 땅을 모른다: 놓아 두면 공중에 뜬 것으로 세어 스킬이 나가지 않는다)
        n = self.s.ncmd; self.s.storage.setdefault('rlk:pos', {}).update(body=list(self.av.pos), p=list(self.av.pos)); full.tick(self.s, **k); self.cmds.append(self.s.ncmd - n); self.mine.append(self.lines); self.lines = 0; self.sit(); r = self.state(); self.rows.append(r); return r

    def count_lines(self):
        """이제부터 틱마다 모듈 자신의 줄(리그 · 효과 · 허물의 것은 빼고, 부르는 줄도 하나)이 몇 개 도는지 self.mine 에 적는다"""
        s, base, act, others = self.s, self.s.cmd, [], tuple(NS + x for x in ('rig/', 'fx/', 'ghost/'))
        def cmd(t, c):
            d = len(s.stack); f = s.stack[-1] if d else ''
            if f.startswith(NS) and not f.startswith(others) and not (act and act[-1] == d): self.lines += 1          # 같은 깊이의 명령 안에서 불린 것은 그 줄의 run 뒤다
            act.append(d)
            try: return base(t, c)
            finally: act.pop()
        s.cmd = cmd

    def run(self, n, f=lambda: {}):
        for _ in range(n): self.tick(**f())

    # ---------------------------------------------------------------- 자리
    def put(self, x, z):
        """아바타를 (x, z) 로 (걸어서든 놓아서든: 틱과 틱 사이의 일). 모듈은 거리를 앞 틱에서 이어 셈하므로, 걸음보다 멀리 놓았으면 처음부터 재게 한다"""
        if math.dist(self.av.pos[::2], (x, z)) > 1.2: self.sc('#dc', 'rdm', -2)
        self.av.pos = [float(x), 201.0, float(z)]; self.sit(); C.moved(self.s)

    def stand(self, x, z): H.place_body(self.s, x, z); self.sc('#dc', 'rdm', -2)          # 라이덴을 그 자리에 놓는다

    def sit(self): x, y, z = self.av.pos; self.pl.pos = [x, y + RIDE, z]

    def place(self, dist=2.6, x=MID[0], z=MID[1], yaw=0.0, cam=None):
        """라이덴을 (x, z) 에, 아바타를 그 yaw 쪽(0 = 남쪽) dist 칸에. 둘이 마주 본다. cam = 카메라가 보는 쪽(라이덴에게서 잰 각도; 없으면 그녀를 본다)"""
        w = way(yaw); self.stand(x, z); self.put(x + w[0] * dist, z + w[1] * dist); self.body.rot = [yaw % 360, 0.0]; self.face()
        if cam is not None: self.pl.rot = [self.pl.rot[0] + cam, 0.0]

    def face(self, cam=True):
        """아바타가 (cam 이면 카메라도) 라이덴을 본다"""
        b, p = self.body, self.av
        if b:
            y = yaw_to((p.pos[0], p.pos[2]), (b.pos[0], b.pos[2])); p.rot = [y, 0.0]
            if cam: self.pl.rot = [y, 0.0]

    def walk(self, v, keep=1.4, cam=True):
        """플레이어가 라이덴에게서 v 칸 멀어진다(음수 = 다가간다, keep 칸 앞에서 막힌다: rlk_bodyr 의 규칙)"""
        b, p = self.body, self.av; dx, dz = p.pos[0] - b.pos[0], p.pos[2] - b.pos[2]; d = math.hypot(dx, dz) or 1e-6
        if v < 0: v = -min(-v, max(0.0, d - keep))
        self.put(p.pos[0] + dx / d * v, p.pos[2] + dz / d * v); self.face(cam)

    def strafe(self, v, cam=True):
        """라이덴의 둘레를 v 칸(+ = 플레이어의 오른쪽)"""
        b, p = self.body, self.av; dx, dz = p.pos[0] - b.pos[0], p.pos[2] - b.pos[2]; d = math.hypot(dx, dz) or 1e-6
        self.put(p.pos[0] + dz / d * v, p.pos[2] - dx / d * v); self.face(cam)

    # ---------------------------------------------------------------- 준비 · 패턴 하나
    def idle(self): return self.sc('#pat') == 0 and self.sc('#opn') == 0 and self.sc('#kd') == 0 and self.sc('#bk') == 0 and self.B('grgT') == 0 and self.sc('#btK', 'cb') == 0 and not self.shots()

    def ready(self, dist=2.6, wait=12, **k):
        """아무 일도 없는 때(처음에 한 번 만들어 담아 둔 것)로 되돌리고 자리를 잡는다. 기록은 지우지 않는다"""
        if not hasattr(self, 'base'):
            self.lock(True)
            for _ in range(300):
                if self.idle(): break
                self.tick()
            else: raise AssertionError(f'한가해지지 않는다: {self.rows[-1]}')
            self.place(2.6); self.heal(); self.run(36); self.heal(); self.base = self.snap()
        else: t = self.s.t; self.back(self.base, keep=True); self.shift(t + 200 - self.s.t)
        self.lock(True); self.place(dist, **k); self.run(wait, lambda: {}); self.place(dist, **k); self.heal()

    def shift(self, n):
        """되돌린 세계의 시각을 n 틱 뒤로: 기록의 시각이 늘 자라게 한다. 게임의 시각으로 적은 점수(누른 때 …)는 옛것이 되어도 그대로 「한참 전」 이다"""
        self.s.t += n; self.s.sched = {k: v + n for k, v in self.s.sched.items()}

    def heal(self):
        for o, v in (('curHealth', HPMAX), ('dead', 0), ('dashInvT', 0), ('dashCool', 0)): self.P(o, v)
        if self.body: self.B('mhpC', BOSS_HP); self.B('bal', PIPS); self.B('balT', 0)

    def test(self, n):
        """시험 명령. 틱과 틱 사이에 돈다: 그 자리에서 순간이동이 시작되면 그 0틱을 기록에 한 줄 더 적는다(싸움에서는 틱 안에서 시작한다)"""
        self.fn('boss/test/pattern', None, {'id': n}); self.lock(True)
        if self.sc('#bk') == 1: self.cmds.append(0); self.mine.append(0); self.rows.append(self.state())

    def choose(self, key):
        """싸움에서처럼 다음 틱에 스스로 그 패턴으로 간다: 쉼이 끝났고 그것을 골라 둔 때"""
        self.lock(False); self.sc('#nx', 'rdm', D[key]['tid']); self.sc('#rec', 'rdm', 0); self.sc('#stg', 'rdm', 0)

    def begin(self, key, limit=60, **k):
        """시험 번호로 패턴을 건다 -> 부르기 전의 기록 번호(ev, rows). 앞에 순간이동이 있으면 패턴의 0틱은 그 2틱째다"""
        e0, r0 = len(self.ev), len(self.rows); self.test(D[key]['tid'])
        for _ in range(limit):
            if self.sc('#pat') == D[key]['tid']: break
            self.tick(**k)
        return e0, r0

    def coming(self, src=None):
        """다음 틱에 칠 판정이 있는가"""
        s = self.s
        for e in s.ents:
            if e.alive and 'rlk_mb_hz' in e.tags:
                g = lambda o: s.sc(('e', e.id), o) or 0
                if g('mbHzT') == g('mbHzW') - 1 and not g('mbHzHit') and (src is None or self.made.get(g('mbHzI')) == src): return True
        return False

    def span(self, limit):
        """limit 틱. 세계나 갑주가 멎어 있는 틱(퍼펙트의 멈춤 #btHold, 북의 박자의 멈춤 #wt)은 세지 않는다"""
        n = 0
        while n < limit: yield n; r = self.rows[-1]; n += not (r['hold'] or 1 <= r.get('wt', 0) <= 5)

    def play(self, key, plan=None, dist=None, move=None, act=None, after=40, limit=420, at=None, shots=None, cam=True, wait=12, **k):
        """패턴 하나를 처음부터 끝까지, 빈틈까지, 그 뒤 after 틱 더. plan {패턴의 틱: 'F' 막기 · 'S' 닷지 · 'L' 베기}, move(w) 는 틱마다 아바타를 옮긴다, act(pt) -> tick 의 키, at {틱: 할 일},
        shots 'F' · 'S' = 날아오는 것(창 · 바닥의 번개)이 닿기 직전에 막는다 · 피한다"""
        self.ready(START[key] if dist is None else dist, wait=wait, **k); plan = dict(plan or {}); at = dict(at or {}); e0, r0 = self.begin(key); tid = D[key]['tid']; end = None; seen = self.sc('#pat') == tid
        for _ in self.span(limit):
            pt = self.sc('#pt') + 1 if self.sc('#pat') == tid else -1; a = due(plan, pt)
            if shots and a is None and self.coming('proj'): a = shots
            kw = dict(f=a == 'F', q=a == 'S', lc=a == 'L')
            if act: kw.update(act(pt) or {})
            if pt in at: at.pop(pt)(self)
            if move: move(self)
            else: self.face(cam)
            r = self.tick(**kw); seen = seen or r['pat'] == tid
            if seen and r['pat'] != tid and r['opn'] == 0 and r['grg'] == 0 and end is None: end = len(self.rows)
            if end is not None and len(self.rows) - end >= after: break
        return Run(self, key, e0, r0, end, seen)

    # ---------------------------------------------------------------- 남은 것
    SOFT = (API.TAGS['fx'], API.TAGS['trail'])          # 효과의 카드의 꼬리표: 제 시계가 거둔다
    def hers(self): return [e for e in self.s.ents if e.alive and any(t.startswith('rlk_rd_') for t in e.tags) and API.TAGS['part'] not in e.tags and e is not self.body]
    def shots(self): return [e for e in self.hers() if e.tags & {PROJ.PJ, PROJ.PIC, PROJ.HZ}]          # 날아가는 것의 표식 · 그림 · 판정

    def spent(self, e): g = lambda o: self.s.sc(('e', e.id), o) or 0; return 'rlk_mb_hz' in e.tags and (g('mbHzHit') != 0 or g('mbHzT') >= g('mbHzW') + g('mbHzA'))          # 이미 친 판정: 다시 맞지 않고 몇 틱 뒤에 스스로 사라진다   # noqa: E731

    def left(self, fx=True, spent=True):
        """라이덴의 것 가운데 남은 것: 리그의 부품을 뺀 rlk_rd_* 와 판정. fx = False 면 효과의 카드(스스로 사라진다)를, spent = False 면 이미 친 판정을 뺀다"""
        soft = self.SOFT
        return sorted({f'{e.etype}:{t}' for e in self.s.ents if e.alive and (spent or not self.spent(e)) for t in e.tags if t == 'rlk_mb_hz' or (t.startswith('rlk_rd_') and t != API.TAGS['part'] and API.TAGS['part'] not in e.tags and e is not self.body and (fx or not e.tags & set(soft)))})

    def scheds(self, fx=True): return sorted(f for f in self.s.sched if f.startswith(NS) and (fx or not f.startswith(NS + 'fx/')))          # fx = False: 효과의 시계는 뺀다(카드가 다 사라지면 스스로 멎는다)

    def errors(self, name='모의기가 모르는 명령 · 없는 함수'):
        miss = {k: v for k, v in self.s.missing.items() if k != 'rlk:player/elem_tick'}
        ck(f'{name}: 없다', not self.s.errors and not miss, (list(self.s.errors.items())[:5], dict(list(miss.items())[:8])))


class Run:
    """패턴 하나의 기록"""

    def __init__(self, w, key, e0, r0, end, seen):
        self.w, self.key, self.tid, self.started, self.end = w, key, D[key]['tid'], seen, end; self.ev = w.ev[e0:]; self.rows = w.rows[r0:]; self.cmds = w.cmds[r0:]; self.mine = w.mine[r0:]
        self.pat = [r for r in self.rows if r['pat'] == self.tid]; self.t0 = self.pat[0]['t'] - self.pat[0]['pt'] if self.pat else None          # 패턴의 0틱의 세계 틱(멈춤이 없을 때)

    def of(self, k, n=None, src=None): return [e for e in self.ev if e['k'] == k and (n is None or e['n'] == n) and (src is None or e.get('src') == src)]
    def ticks(self, k, n=None): return [e['pt'] for e in self.of(k, n) if e['pat'] == self.tid]
    @property
    def judged(self): return self.of('judge', src='body')
    @property
    def flown(self): return self.of('judge', src='proj')
    @property
    def hits(self): return [e['pt'] if e['pat'] == self.tid else (-1, e['pt']) for e in self.judged]
    @property
    def lost(self): return [e['v'] for e in self.of('lose', src='body')]
    @property
    def tiers(self): return [e['parT'] for e in self.judged]
    @property
    def reach(self): return fmt([e['d'] for e in self.judged])          # 판정하는 순간 둘의 거리(밀려나기 전)
    @property
    def plays(self): return [e['n'] for e in self.of('play')]

    def opening(self):
        """-> None 또는 (클립, 클립이 걸린 뒤 #opn 이 0 이 되기까지의 세계 틱, 마지막 타격에서 클립까지의 세계 틱)"""
        o = [e for e in self.of('play') if e['n'].endswith('_open')]; on = [r for r in self.rows if r['opn'] > 0]
        if not o and not on: return None
        t = o[0]['t'] if o else on[0]['t']; j = max([e['t'] for e in self.of('judge') if e['t'] <= t], default=t); w = [r for r in self.rows if not r['hold']]
        return (o[0]['n'] if o else None, sum(r['t'] >= t and r['t'] <= (on[-1]['t'] if on else t - 1) for r in w), sum(j < r['t'] <= t for r in w))

    def moved(self, eps=.004):
        """패턴이 도는 동안 몸이 자리를 옮긴 틱 {틱: 칸}"""
        out = {}
        for a, b in zip(self.rows, self.rows[1:]):
            if b['pat'] == self.tid and a['pat'] == self.tid and b['pt'] != a['pt']:
                m = math.dist(b['pos'], a['pos'])
                if m > eps: out[b['pt']] = round(m, 3)
        return out

    def turned(self):
        out = {}
        for a, b in zip(self.rows, self.rows[1:]):
            if b['pat'] == self.tid and a['pat'] == self.tid and b['pt'] != a['pt']:
                m = abs(wrap(b['yaw'] - a['yaw']))
                if m > .01: out[b['pt']] = round(m, 2)
        return out

    def at(self, pt): return next((r for r in self.pat if r['pt'] == pt), None)


# ===================================================================================================== 손
def due(plan, pt):
    """계획 {패턴의 틱: 할 일}에서 이번 틱에 할 것을 꺼낸다. 한 틱에 두 걸음을 디딘 뒤에는 지나친 것도 꺼낸다(두 걸음 앞에 있던 타는 그 다음 틱에 친다)"""
    ks = [k for k in plan if 0 <= k <= pt]; return plan.pop(max(ks)) if ks else None


def perfect(key, skip=(), lead=1):
    """표대로 막는 손: 타마다 lead 틱 앞에 F(막을 수 없는 타는 닷지). skip = 놓칠 타의 차례(1부터)"""
    return {h - lead: 'F' if k == 'F' else 'S' for i, (h, k) in enumerate(zip(D[key]['hits'], D[key]['kind']), 1) if i not in skip}


def strike(w, dmg=40, skill=0, down=0, basic=None, step=None):
    """플레이어의 타격 하나가 라이덴에게 닿는다(진짜 combat/apply → on_hit). step 3 = 콤보의 넷째 타"""
    c = w.bctx(); w.fn('combat/clear_atkflags', c); st = w.P('atkStep')
    if step is not None: w.P('atkStep', step)
    for k, v in (('#dmg', dmg), ('#crit', 0), ('#basic', int(not skill) if basic is None else basic), ('#skillDmg', skill), ('#skDown', down), ('#trueDmg', 0), ('#hitLanded', 0)): w.sc(k, 'tmp', v)
    w.fn('combat/apply', c); land = w.sc('#hitLanded', 'tmp')
    for k in ('#skillDmg', '#skDown', '#basic'): w.sc(k, 'tmp', 0)
    if step is not None: w.P('atkStep', st)
    return land


# ===================================================================================================== 끊는 길: 이름 -> 틱과 틱 사이에 하는 일
def cut_skill(w): strike(w, 40, skill=1)
def cut_down(w): strike(w, 40, skill=1, down=1)
def cut_groggy(w): w.B('bal', 1); w.B('balT', 0); w.fn('bal/hit', w.bctx(), {'n': 1})          # 퍼펙트 패링도 이 길로 균형을 깎는다
def cut_floor(w):
    """60 % 에 닿는다. 감춰진 동안에는 맞지 않으므로 시험의 명령(60)으로 닿게 한다"""
    if 'rlk_mb_inv' in w.body.tags: w.fn('boss/test/pattern', None, {'id': 60})
    else: strike(w, 9999)
    w.B('mhpC', min(w.B('mhpC'), FLOOR))
def cut_die(w): w.P('curHealth', 0); w.fn('player/die')
def cut_leave(w): w.pl.tags.discard('player')          # 나갔다: 다음 틱부터 mboss/main 이 멈춘 틱(pause_tick)을 돈다
def cut_abort(w): w.fn('boss/test/abort')
def cut_kill(w): w.fn('boss/test/kill')
def cut_reload(w):
    s = w.s
    for e in s.ents:
        if e.alive and 'rlk_mb_aux' in e.tags: e.alive = False          # load 가 부르는 mboss/init 은 보조 엔티티를 지운다
    s.ents = [e for e in s.ents if e.alive]; s.sched.clear(); w.fn('mboss/reload', w.bctx())
STAY = {'스킬': cut_skill, '넉다운 스킬': cut_down, '그로기': cut_groggy, '바닥(60 %)': cut_floor, '/reload': cut_reload, '나감': cut_leave, '사망': cut_die}          # 라이덴이 남는 길
GONE = {'abort': cut_abort, 'kill': cut_kill}          # 싸움이 끝나는 길


def seen_why(w, way, pre=None):
    """끊은 틱의 끝: 보이고, 맞을 수 있고, 박자가 멎어 있지 않고, 판정도 날아가던 것도 허물도 없다 -> 어긋난 것들. pre = 끊기 바로 앞의 틱: 빈틈이었으면 끊을 패턴이 없으므로 마지막 타의 이미 친 판정은 남아 있어도 좋다"""
    r = w.state(); out = []; keep = not (pre and pre['opn']); hurtless = way in ('바닥(60 %)', 'kill')          # 무릎 꿇는 장면과 쓰러지는 동안은 맞지 않는 것이 맞다
    if r['pos'] is None: return ['몸이 없다']
    if not r['vis']: out.append('감춰진 채다')
    if r['gone'] or r['bk']: out.append(f'#gone {r["gone"]} #bk {r["bk"]}')
    if r['inv'] and not hurtless: out.append('맞지 않는 태그가 남았다')
    if r['wt']: out.append(f'#wt {r["wt"]}')
    if r['pat'] and way != '나감': out.append(f'#pat {r["pat"]}')
    if r['pj']: out.append(f'#pj {r["pj"]}')
    hz = [e for e in w.s.ents if e.alive and 'rlk_mb_hz' in e.tags and (keep or not w.spent(e))]
    if hz: out.append(f'판정 {len(hz)}')
    left = w.left(fx=False, spent=keep)
    if left: out.append(f'남은 것 {left[:4]}')
    if w.scheds(fx=False): out.append(f'예약 {w.scheds(fx=False)[:3]}')
    if API.BODY_TAG not in w.body.tags and not hurtless: out.append(f'{API.BODY_TAG} 가 없다')
    return out


def spans(w, rows=None):
    """돈 패턴들 [(이름, 처음 서버 틱, 끝난 서버 틱, 처음의 거리)]. 처음의 거리 = 앞의 순간이동을 부르기 전에 선 거리"""
    out, cur = [], None; prev = None; rows = w.rows if rows is None else rows
    for r in rows:
        if cur and (r['pat'] != cur[0] or r['pt'] < cur[4]): out.append((KEY_OF.get(cur[0], cur[0]), cur[1], cur[2], cur[3])); cur = None
        if r['pat']:
            if cur is None: cur = [r['pat'], r['t'], r['t'], prev if prev is not None else r['d'], r['pt']]
            cur[2], cur[4] = r['t'], r['pt']
        elif not r['bk']: prev = r['d']
    if cur: out.append((KEY_OF.get(cur[0], cur[0]), cur[1], cur[2], cur[3]))
    return out


def legal(seq, name, first=True):
    """고른 차례(패턴 이름들)의 규칙"""
    every = [fam(k) for k in seq]; f = [k for k in every if k != 'turn']; ck(f'{name}: 같은 것이 잇달아 나오지 않는다', not [a for a, b in zip(every, every[1:]) if a == b], [(a, i) for i, (a, b) in enumerate(zip(every, every[1:])) if a == b][:5]); ck(f'{name}: 멀리서 쏘는 둘이 잇달아 나오지 않는다', not [a for a, b in zip(every, every[1:]) if a in API.RANGED and b in API.RANGED], every[:30])
    if first: n = min(len(f), len(API.FIRST)); ck(f'{name}: 처음 아홉의 차례 {" ".join(API.FIRST)}', n == len(API.FIRST) and tuple(f[:n]) == API.FIRST, f[:9]); an = [k for k in seq if fam(k) == 'ankle']; ck(f'{name}: 발목 쓸기는 처음에 한 번짜리', an[:1] == ['ankle1'], an)


# ===================================================================================================== 순간이동
SPOT = dict(enumerate(API.SPOTS, 1)); LONG = API.ev('drop', 'a1') - API.ev('drop', 'b1')          # 내려꽂기만 오래 감춰진다: 자리는 show-5, 번개는 show-3, 옮김은 show-2
def times(spot): k = LONG if spot == 'above' else API.BLINK['show']; return dict(choose=k - 5, bolt=k - API.BLINK['show'] + API.BLINK['bolt'], move=k - API.BLINK['show'] + API.BLINK['move'], show=k)
def standable(p): return off(*p) <= SAFE + .01
def spot_place(at, cam, a, d): w = way(cam + a); return at[0] + w[0] * d, at[1] + w[1] * d


BESIDE = (25, 40)          # 아바타의 바로 앞은 그 등에 가린다: 카메라의 줄에서 적어도, 많아야 이만큼 비켜선다(약속표에는 없는 수다). 쉬는 동안의 걸음과 자리 front 의 것
AIM = {'duo': BESIDE, 'ankle1': (-15, 0), 'ankle2': (0, 0)}          # 한쪽에서만 읽히는 패턴이 앞(front)에 나타나는 폭(+ = 화면의 오른쪽). 다른 패턴은 지금 있는 쪽으로 BESIDE 만큼, 바로 그 줄에 있었으면 어느 쪽으로든
LEAST = {'above': 44, 'stop': 22, 'mid': 18, 'far': 17}          # 다른 자리에서도 카메라의 줄에서 적어도 이만큼(도)
def spot_why(spot, i, at, cam, old, new, key=None):
    """도착한 자리가 약속대로인가 -> 까닭('' = 맞다). i = 'lane' 의 몇째 각도부터. at 아바타 · cam 카메라가 보는 쪽 · old 옛 자리 · new 새 자리 (고른 틱의 것) · key 시작하는 패턴"""
    d0, spec = API.SPOTS[spot]; her = wrap(yaw_to(at, old) - cam); got = math.dist(at, new); ang = wrap(yaw_to(at, new) - cam)
    if spot == 'front': a = math.copysign(max(BESIDE[0], min(BESIDE[1], abs(her))), her); table = [max(AIM[key][0], min(AIM[key][1], ang))] if key in AIM else [a, -a] if abs(her) < 4.5 else [a]
    elif spec[0] == 'her': low = LEAST.get(spot, 0); a = math.copysign(max(low, min(spec[1], abs(her))), her); table = [a, -a] if low and abs(her) < 4.5 else [a]
    elif spot == 'side': table = sorted(spec, key=lambda a: a * her > 0) if 6 < abs(her) < 174 else [min(spec, key=lambda a: abs(a - ang)), *spec]
    else: table = [spec[(i + k) % len(spec)] for k in range(len(spec))]
    wide = [a for k in range(1, 13) for a in (table[0] + 15 * k, table[0] - 15 * k) if abs(a) <= 95]; home = math.dist(new, old) < .06
    free = [a for a in table if standable(spot_place(at, cam, a, d0))]
    if not standable(new) and not home: return f'설 수 없는 자리 {fmt(new)}: 가운데에서 {off(*new):.1f}칸'
    if free: want = [table[0]] if table[0] in free and not (table[1:] and (spot == 'front' or spot in LEAST)) else free; return '' if abs(got - d0) < .08 and any(abs(wrap(ang - a)) < 2 for a in want) else f'{spot}: {want}도 {d0}칸이어야 한다, {ang:.0f}도 {got:.2f}칸'
    for d in [d0] + ([d for d in (7.0, 4.5) if d < d0] if spot in ('mid', 'far', 'lane') else []):
        ok = [a for a in (table[0], *wide) if standable(spot_place(at, cam, a, d))]
        if ok: return '' if abs(got - d) < .08 and abs(ang) <= 96 else f'{spot}: {d}칸의 {[round(a) for a in ok][:4]}도에 설 수 있는데 {ang:.0f}도 {got:.2f}칸' + (' (제자리)' if home else '')
    return '' if home else f'{spot}: 설 자리가 없으면 제자리여야 한다, {ang:.0f}도 {got:.2f}칸'


TRK = (API.track() or {}).get('clips', {})
def lean(key, t, p, at):
    """p 에 서서 at 을 보는 몸의 가슴이 key 의 클립 t 틱에 있는 자리: 클립에 따라 원점에서 반 칸까지 비켜 있다"""
    c = TRK.get(API.PAT[key].clip, {}).get('chest') if key else None
    if not c or t >= len(c): return p
    y = yaw_to(p, at); l, f = way(y - 90), way(y); return p[0] + l[0] * c[t][0] + f[0] * c[t][2], p[1] + l[1] * c[t][0] + f[1] * c[t][2]


def blink_log(rows, ev, i0=0):
    """기록 속의 순간이동마다 dict(t 부른 틱, spot, at, cam, old, new, faults [까닭], sup 고른 자리가 약속대로인가를 뺀 나머지의 증거 …). 멈춘 틱은 빼고 센다"""
    rs = [r for r in rows if not r['hold']]; by = {}
    for e in ev: by.setdefault(e['t'], []).append(e)
    out = []
    for i, r in enumerate(rs):
        if r['bk'] != 1 or i < i0: continue
        spot = SPOT.get(r['bs'], '?'); T = times(spot); seq = rs[i:i + T['show'] + 2]; bad = []
        if len(seq) < T['show'] + 1: continue
        if not seq[1]['bk'] and seq[1]['pat'] != r['pat']:          # 부른 틱에 스킬을 맞아 패턴이 끊겼다: 사라지지 않은 것이므로, 몸이 그대로 보이고 맞는 것만 본다
            if any(x['gone'] or not x['vis'] or x['inv'] for x in seq[1:3]): out.append(dict(t=r['t'], pat=r['pat'], pt=r['pt'], spot=spot, faults=['끊긴 뒤에도 감춰져 있다']))
            continue
        old = rs[i - 1]['pos'] if i else r['pos']; c = seq[T['choose']]; new = seq[T['move']]['pos']; end = seq[T['show']]; f = lambda k, n: [(q, e) for q in range(len(seq)) for e in by.get(seq[q]['t'], []) if e['k'] == k and e['n'].startswith(n)]
        hid = [q for q, x in enumerate(seq) if x['gone']]; want = list(range(API.BLINK['hide'], T['show'])); unseen = [q for q, x in enumerate(seq) if not x['vis']]; safe = [q for q, x in enumerate(seq) if x['inv']]
        if hid != want: bad.append(f'#gone 이 1 인 틱 {hid}, 약속 {want}')
        if unseen != want: bad.append(f'몸이 보이지 않는 틱 {unseen}, 약속 {want}')
        if [q for q in safe if q <= T['show']] != want + ([T['show']] if spot == 'above' else []): bad.append(f'맞지 않는 틱 {safe}, 약속 {want}')
        if spot != '?' and any(math.dist(seq[q]['pos'], old) > .02 for q in range(1, T['move'])): bad.append('옮기기 전에 움직였다')
        if any(x['at'] != seq[0]['at'] and math.dist(x['at'], seq[0]['at']) > 9 for x in seq): bad.append('아바타가 옮겨졌다')
        q = abs(wrap(yaw_to(end['pos'], end['at']) - end['yaw']))
        if q > API.TURN + 2: bad.append(f'다시 보일 때 플레이어를 보지 않는다: {q:.0f}도')
        g_out, g_in = f('ghost', 'out/'), f('ghost', 'in/'); bolts = [(q, e) for q, e in f('fx', 'bolt') if q <= T['show']]; key = KEY_OF.get(end['pat'])
        if API.fx('bolt') and [q for q, _ in bolts] != [T['bolt']]: bad.append(f'번개가 꽂히는 틱 {[q for q, _ in bolts]}, 약속 {T["bolt"]}')
        here = [e['pos'][::2] for _, e in g_in or bolts]          # 고른 자리는 허물이 모이는 자리다. 나타날 때까지 패턴의 첫 걸음이 끼어들 수 있다(감춰진 틱에도 발을 떼는 창이면 걷는다)
        if here: new = tuple(here[0])
        far = math.dist(new, end['pos'])
        if far > (T['show'] - T['move'] + 1) * API.STEP + .06: bad.append(f'고른 자리에서 {far:.2f}칸 떨어져 나타난다')
        if bolts: q = min(math.dist(bolts[0][1]['pos'][::2], x) for x in (new, lean(key, end['pt'], new, c['at']))); bad += [f'번개가 고른 자리에도 나타날 몸에도 꽂히지 않는다: {q:.2f}칸'] * (q > .2)
        if API.ghost('out', p='low'):
            if [q for q, _ in g_out] != [0]: bad.append(f'허물 out 의 틱 {[q for q, _ in g_out]}')
            if [q for q, _ in g_in] != [T['move']]: bad.append(f'허물 in 의 틱 {[q for q, _ in g_in]}, 약속 {T["move"]}')
        out.append(dict(t=r['t'], pat=r['pat'], pt=r['pt'], key=key, spot=spot, at=c['at'], cam=c['cam'], old=old, new=new, seen=end['t'], ang=wrap(yaw_to(c['at'], new) - c['cam']), d=math.dist(c['at'], new), bolt=seq[T['bolt']]['t'], faults=bad, i=i, home=math.dist(old, new) < .06, slip=far, out=g_out and g_out[0][1]['n'], into=g_in and g_in[0][1]['n'], leave=[e['n'] for q, e in f('fx', '') if q == 1 and e['n'] in ('streak', 'rise')]))
    return out
