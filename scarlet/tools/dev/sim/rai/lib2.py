"""lib2.py: 라이덴 2페이즈(번개 갑주, 실드 = 북 다섯)의 시험이 함께 쓰는 것. lib.py 의 세계에 둘째 리그와 북과 이야기의 장면 c 를 얹는다.

기대하는 값 D2 는 설계(design.md 4.4)의 표를 손으로 옮긴 것이다: 모듈도 약속표(api2)도 보지 않고 적었다. 약속표가 이 표와 같은지는 test_static2 가 본다.
설계의 표에 없는 것(판정의 모양 · 잠그는 틱 · 움직이지 않는 틱 · 자리의 이름)만 약속표에서 읽는다.
2페이즈에는 시험 번호 71 ~ 75 로 들어간다(장면 없이, 찢어진 북 0 ~ 4). 60 % 에 닿아 장면을 지나 오는 길은 World2.scene 이다."""
from lib import *  # noqa: F401,F403
import full
from mboss_raiden import api2 as API2

PH = {**API.PH, **API2.PH2}; A2MACRO = tuple(API2.RIG2_MACRO)          # outline · outline_g: 큰 손이나 언월도에만 윤곽선


def _p(tid, hits, by, pct, stars, **k):
    """hits 타격의 틱 · by 무엇이(g 언월도, h 큰 손, b 벼락, c 두 손의 덮치기) · pct 최대 체력의 % · kind F 막는다, S 닷지로만 · stars 금빛 별의 틱 · again 같은 북이 세 번째 올 때의 별 · don 북을 치는 틱 · clack 북채를 맞부딪치는 틱 ·
    share 막은 타 하나의 몫 · gone 순간이동(사라짐, 보임) · throw 창을 던지는 틱 · rings 고리가 떠나는 틱 · signs 보라 별의 틱 · strong 넘어뜨리는 타 · op 마지막 타를 퍼펙트로 막았을 때의 빈틈"""
    return {**dict(tid=tid, hits=hits, by=by, pct=pct, kind='F' * len(hits), stars=stars, again=stars, don=(), clack=(), gone=(), throw=(), rings=(), signs=(), strong=(), share=0, op=0), **k}


D2 = {
    'drum1': _p(11, (80, 92, 104), 'ggg', (6, 6, 7), (73, 85, 97), don=(8, 26, 44), share=340),
    'drum2': _p(12, (79, 89, 94, 104), 'ghhg', (6, 5, 5, 7), (72, 82, 97), don=(8, 23, 34, 49), share=250),
    'drum3': _p(13, (86, 94, 102, 110, 118), 'ghghg', (6, 5, 6, 5, 7), (79,), don=(8, 21, 34, 47, 60), share=200),
    'drum4': _p(14, (120, 130, 135, 145, 155, 160, 170), 'ghbghbg', (6, 5, 4, 6, 5, 4, 7), (113,), again=(113, 123, 138, 148, 163), don=(8, 23, 49, 64, 90), clack=(34, 75), share=150),
    'drum5': _p(15, (125, 135, 144, 152, 159, 165, 170, 175), 'ghghbhhg', (6, 5, 6, 5, 4, 5, 5, 7), (118,), again=(118, 128), don=(8, 23, 37, 50, 73, 84, 95), clack=(62,), share=125),
    'cuts': _p(16, (16, 25, 34, 45), 'gggg', (5, 5, 5, 8), (9, 38), op=34),
    'blinks': _p(17, (20, 40, 60), 'ggg', (7, 7, 10), (13, 33, 53), gone=((3, 8), (23, 28), (43, 48)), op=34),
    'spears': _p(18, (90,), 'g', (10,), (83,), throw=(26, 36, 46, 56, 66), gone=((2, 7), (73, 78)), strong=(90,), op=34),
    'clap': _p(20, (24, 40), 'cg', (8, 8), (33,), kind='SF', signs=(12,), op=34),
    'rings': _p(21, (), '', (), (), rings=(20, 34), signs=(8, 22)),
}
# 박과 박 사이의 세계 틱(난이도의 빠르기 10 % · 21 %): 북소리로 들려주는 것도 치는 것도 이것이다. 퍼펙트 패링이 세계를 멈추는 다섯 틱까지 센다. 그리고 마지막 북소리에서 첫 타까지: 두 박 + 1(박에 꼭 맞춰 누른 F 가 늦지 않게)
EVEN = {10: dict(drum1=(16, 16), drum2=(14, 10, 14), drum3=(12, 12, 12, 12), drum4=(14, 10, 14, 14, 10, 14), drum5=(14, 13, 12, 11, 10, 10, 10)), 21: dict(drum1=(15, 15), drum2=(13, 10, 13), drum3=(11, 11, 11, 11), drum4=(13, 10, 13, 13, 10, 13), drum5=(13, 12, 11, 11, 10, 10, 10))}
REST = {10: dict(drum1=33, drum2=29, drum3=25, drum4=29, drum5=29), 21: dict(drum1=31, drum2=27, drum3=23, drum4=27, drum5=27)}
HEARD = {12: 18, 10: 15, 9: 14, 8: 13, 7: 12, 6: 11, 5: 11}          # 표에서 치는 사이 -> 북소리의 사이(멎는 다섯 틱까지)
STOP = 5          # 퍼펙트 패링에 세계가 멎는 틱. 북의 마디에서는 퍼펙트가 아닌 타 뒤에도 갑주가 그만큼 서 있는다(마지막 타는 빼고)
def stood(r): return [x['pt'] for x in r.pat if 1 <= x['wt'] <= STOP]          # 박자가 멎어 있던 틱마다의 패턴의 틱
ORDER = ('cuts', 'drum1', 'rings', 'drum2', 'blinks', 'drum3', 'clap', 'drum4', 'spears', 'drum5')          # 처음의 차례
TEAR = dict(basic=30, perfect=50, beta=150, burst=300, shield=400, dual=500); HALF, BURST, REEL = 500, 40, 24          # 때려서 깎는 양 · 북 하나에서의 한도 · 터진 뒤의 휘청 · 스킬에 맞은 휘청
SPEAR, WAVE = 4, 6          # 번개 창 하나 · 번개 고리 하나의 %
FIVE = dict(n=5, len=5000)          # 체력 막대 아래의 다섯 칸
K2 = list(D2); DRUM = [k for k in K2 if k.startswith('drum')]; FILL = [k for k in K2 if k not in DRUM]; KEY2 = {v['tid']: k for k, v in D2.items()}; DIST = 4.2
def nth(key): return int(key[4]) - 1 if key in DRUM else 0          # 그 북이 칠 북이 되는, 찢어진 북의 수
def lose2(key, lv=1): return [hp_of(API2.PCT2[p], lv) for p in D2[key]['pct']]
def meets(d):
    """번개 고리가 떠난 뒤 몇 걸음째에, 떠난 자리에서 d 칸 떨어진 사람을 지나는가. None = 거기까지 가지 않는다"""
    R = API2.RINGS2['rings']; return None if d > R['to'] + R['half'] else max(0, math.ceil((d - R['half'] - R['from']) / R['speed'] - 1e-6))
def perfect2(key, skip=(), lead=1):
    """표대로 막는 손: 타마다 lead 틱 앞에 F(막을 수 없는 타는 닷지). skip = 놓칠 타의 차례(1부터)"""
    return {h - lead: 'F' if k == 'F' else 'S' for i, (h, k) in enumerate(zip(D2[key]['hits'], D2[key]['kind']), 1) if i not in skip}


# rlk:tick 의 줄 셋을 더 돌린다: 이야기의 장면, 그 카메라의 잠금과 풀기. 장면이 없는 동안에는 아무 일도 하지 않는다
full.MAIN = full.MAIN + full.L('function rlk:story/tick') + full.L('if score #mbCam mb matches 1 as @a') + full.L('unless score #mbCam mb matches 1 as @a')


AIMED = (['facing', 'entity'], ['positioned', 'as'], ['rotated', 'as'])
STORY2 = ('flow/door/won', 'story/go', 'story/stop', *(f'flow/op/done_{s}' for s in 'cfhj'), *(f'story/{s}/{x}' for s in 'cfhj' for x in ('start', 'land', 'fin')))          # 적어 두는 이야기의 부름
GALE = ('minecraft:item.elytra.flying', 290, 292)          # 넷째 북 뒤의 바람: 소리의 이름, 다시 부르는 사이, 소리 하나의 길이(틱)


class World2(World):
    """2페이즈의 세계. ready(n=찢어진 북의 수) 는 시험 번호로 들어간 싸움의 한가한 때, scene() 은 이야기의 장면을 지나 온 싸움"""
    LOOSE = (*World.LOOSE, 'gale')          # gale: 바람 소리를 부른 때(끄면 None)

    def __init__(self, **k):
        self.b2 = {}; self.wave = []; super().__init__(**k); self.sc('#kyL', 'opt', 1)          # 키 설정: F 를 누르고 있는 것이 점프 입력으로 온다
        self.s.storage.setdefault('rlk:view', {}).setdefault('ride', dict(d=3.5, s=.5))          # load 가 적는 카메라의 거리: 장면이 카메라를 놓을 때 읽는다
        store, self.s.gale = self.s.store, None
        def kept(spec, v, c): (c.ex.data.update(count=int(v or 0)) if spec[1] == 'entity' and spec[3] == 'item.count' else store(spec, v, c))
        self.s.store = kept          # 퍼지는 고리는 제 너비를 아이템의 개수에 적어 둔다

    # ---------------------------------------------------------------- 기록
    def cmd(self, t, c):
        if t[:3] == ['data', 'get', 'entity'] and len(t) > 4:          # 둘째 리그가 읽는 원반의 각, 고리가 읽는 제 너비
            if t[4].startswith('transformation.left_rotation['): return math.floor(self.rot.get(t[3], (0., 0., 0., 1.))[int(t[4][-2])] * float(t[5]))
            if t[4] == 'item.count': return c.ex.data.get('count', 1)
        if t[0] == 'stopsound' and (len(t) < 3 or t[2] in ('*', 'hostile')) and (len(t) < 4 or t[3] == GALE[0]): self.s.gale = None
        try: return super().cmd(t, c)
        except IndexError as e:          # 아바타가 없는 틱의 facing entity: 게임에서는 그 줄이 돌지 않을 뿐인데 모의기는 멈춘다(그 줄 안에서 부른 것의 잘못은 그대로 알린다)
            if t[0] == 'execute' and not getattr(e, 'inner', False) and any(t[i:i + 2] in AIMED for i in range(len(t))): return 0
            e.inner = True; raise

    @property
    def gale(self): return self.s.gale is not None and self.s.t - self.s.gale < GALE[2]          # 바람 소리가 아직 나는가

    def call(self, fid, c, macro=None):
        s = self.s
        if fid.startswith(NS):
            x = fid[len(NS):]; here = dict(pos=tuple(c.pos), yaw=c.rot[0] % 360, pitch=c.rot[1])
            if x.startswith('rig2/'):
                y = x[5:]
                if y.startswith('play/'): self.log('play', y[5:])
                elif y in ('hide', 'unhide'): self.vis = y == 'unhide'; self.log('rig', y)
                elif y in ('spawn', 'armor'): self.vis = True; self.log('rig2', y)
                elif y.startswith(('volt/', 'model/')) or y.startswith('sink/') and y[5:].isdigit(): k, _, n = y.partition('/'); self.log(k, n)          # (sink/step 은 리그가 스스로 부른다)
                elif y in A2MACRO: self.log('outline', y, a=dict(macro or {}))
            elif x.startswith('fx/p2/'): self.log('fx2', x[6:], a=dict(macro or {}), **here)
            elif x == 'fx/snd/p2/don': self.log('don', int((macro or {}).get('p', 0)))
            elif x == 'fx/snd/p2/wind': self.log('gale', self.s.t - self.s.gale if self.gale else 0); self.s.gale = self.s.t          # 앞의 것이 아직 나면 그것을 부른 뒤로 지난 틱
            elif x.startswith('ghost2/') and x.count('/') == 1: self.log('ghost2', x[7:], **here)
            if self.light and x.startswith(('rig2/', 'ghost2/')): return 1
        elif fid.startswith('rlk:mboss/music/') and fid != 'rlk:mboss/music/tick': self.log('music', fid[16:], a=dict(macro or {}))
        elif fid.startswith(('rlk:flow/', 'rlk:story/')) and fid[4:] in STORY2: self.log('story', fid[4:], a=dict(macro or {}))
        elif fid == 'rlk:mboss/hz/make' and any('/ring' in f for f in s.stack):
            r = super().call(fid, c, macro); self.made[s.sc('#hzLast', 'mb')] = 'ring'; self.ev[-1]['src'] = 'ring'; return r
        return super().call(fid, c, macro)

    def state(self):
        g = self.sc; r = super().state()
        r.update({k: g('#' + k) for k in ('dk', 'dp', 'dch', 'dtr', 'dst', 'fo', 'lf', 'gv', 'res', 'stg', 'rec')}, st=g('#stOn', 'st'), stt=g('#stT', 'st'), sub=g('#buSub', 'bu'), subm=g('#buSubMax', 'bu'), subc=g('#buSubCol', 'bu'), qk=g('#mbQk', 'mb'), qn=g('#mbQkN', 'mb'), spec='rlk_mb_camh' in self.pl.tags, wt=g('#wt')); return r

    def count_lines(self):
        """lib.World.count_lines 와 같다: 둘째 리그와 그 허물의 줄도 뺀다"""
        s, base, act, others = self.s, self.s.cmd, [], tuple(NS + x for x in ('rig/', 'rig2/', 'fx/', 'ghost/', 'ghost2/'))
        def cmd(t, c):
            d = len(s.stack); f = s.stack[-1] if d else ''
            if f.startswith(NS) and not f.startswith(others) and not (act and act[-1] == d): self.lines += 1
            act.append(d)
            try: return base(t, c)
            finally: act.pop()
        s.cmd = cmd

    def tick(self, **k):
        """F 를 누른 틱에는 점프 입력도 함께 온다(키 설정이 그렇다). 번개 고리가 떠난 자리를 적어 둔다"""
        if k.get('f') and 'j' not in k.get('keys', ''): k['keys'] = k.get('keys', '') + 'j'
        p0 = self.sc('#pt') if self.sc('#pat') == D2['rings']['tid'] else -1; r = super().tick(**k)
        if r['pat'] != D2['rings']['tid']: self.wave = []
        else: f = way(r['yaw']); z = API2.RINGS2['rings']['at'][2]; self.wave += [[t, (r['pos'][0] + f[0] * z, r['pos'][1] + f[1] * z), False] for t in D2['rings']['rings'] if p0 < t <= r['pt']]
        return r

    def standing(self):
        """이번 틱에 갑주가 박자를 맞추느라 서 있는가: 패턴의 틱이 가지 않는다(#wt 는 이 틱의 처음에 하나 준다)"""
        return 2 <= self.sc('#wt') <= STOP + 1

    def coming(self, src=None, lead=1):
        """다음 틱에 칠 판정이 있는가. 'ring' = 번개 고리가 lead 걸음 안에 발밑을 지난다(표의 빠르기로 어림한다; 고리마다 한 번만 답한다)"""
        if src != 'ring': return super().coming(src)
        for q in self.wave:
            k = meets(math.dist(q[1], self.av.pos[::2]))
            if not q[2] and k is not None and q[0] + k - lead <= self.sc('#pt') + 1: q[2] = True; return True
        return False

    def errors(self, name='모의기가 모르는 명령 · 없는 함수'):
        """모의기는 「facing entity」 의 상대가 없으면 멈춘다(게임에서는 그 줄만 아무 일도 하지 않는다): 장면의 카메라를 놓을 때 라이덴이 이미 없으면 그렇다"""
        self.s.errors.pop(('rlk:mboss/cam/back', 'IndexError', 'list index out of range'), None)
        if self.light: self.s.errors.pop((NS + 'drum/fore', 'IndexError', 'list index out of range'), None)          # 리그를 돌리지 않는 세계에는 북의 조각이 없어, 때려서 터뜨린 북의 표식도 서지 않는다
        super().errors(name)

    # ---------------------------------------------------------------- 들어가기 · 준비
    def heal(self):
        for o, v in (('curHealth', HPMAX), ('dead', 0), ('dashInvT', 0), ('dashCool', 0)): self.P(o, v)
        if self.body and self.sc('#ph') == PH['p1']: self.B('mhpC', BOSS_HP); self.B('bal', PIPS); self.B('balT', 0)

    def to2(self, n=0, limit=260):
        """시험 번호 71 + n: 장면 없이, 북 n 개가 찢어진 2페이즈로 -> 한가해질 때까지 걸린 틱"""
        self.fn('boss/test/pattern', None, {'id': 71 + n}); self.lock(True)
        for i in range(limit):
            if self.sc('#ph') == PH['p2'] and self.idle(): return i
            self.face(); self.tick()
        raise AssertionError(f'2페이즈에 들어가지 않는다: #ph {self.sc("#ph")} {self.rows[-1]}')

    def ready(self, dist=DIST, wait=12, n=0, **k):
        """찢어진 북 n 개의 한가한 때(한 번 만들어 담아 둔 것)로 되돌리고 자리를 잡는다. 기록은 지우지 않는다"""
        t = self.s.t
        if n not in self.b2:
            if self.b2: self.back(next(iter(self.b2.values())), keep=True); self.shift(t + 200 - self.s.t)
            self.to2(n); self.place(DIST); self.heal(); self.run(40); self.heal(); self.b2[n] = self.snap()
        else: self.back(self.b2[n], keep=True); self.shift(t + 200 - self.s.t)
        self.lock(True); self.place(dist, **k); self.run(wait); self.place(dist, **k); self.heal()

    def set(self, **k): [self.sc('#' + o, 'rdm', v) for o, v in k.items()]          # set(dp=600, dch=300)

    def begin(self, key, limit=60, **k):
        e0, r0 = len(self.ev), len(self.rows); self.test(D2[key]['tid'])
        for _ in range(limit):
            if self.sc('#pat') == D2[key]['tid']: break
            self.tick(**k)
        return e0, r0

    def choose(self, key):
        """싸움에서처럼 다음 틱에 스스로 그 패턴으로 간다: 쉼이 끝났고 그것을 골라 둔 때"""
        self.lock(False); self.set(nx=D2[key]['tid'], rec=0, stg=0)

    def play(self, key, plan=None, dist=DIST, n=None, move=None, act=None, after=40, limit=460, at=None, shots=None, rings=None, cam=True, wait=12, have=None, own=False, **k):
        """패턴 하나를 처음부터 끝까지, 빈틈까지, 그 뒤 after 틱 더. plan {패턴의 틱: 'F' 막기 · 'S' 닷지 · 'L' 베기 · 'H' 이 틱부터 F 를 누르고 있는다 · 'U' 뗀다}, move(w) 는 틱마다 아바타를 옮긴다, act(pt) -> tick 의 키, at {틱: 할 일},
        shots · rings 'F' · 'S' = 날아오는 창 · 고리가 닿기 직전에 막는다 · 피한다, n = 찢어진 북의 수(북은 제 차례), have = 시작할 때의 점수,
        own = 시험의 명령이 아니라 싸움에서처럼 틱 안에서 스스로 시작한다(난이도의 빠르기를 셈하는 자리가 그때와 같다)"""
        self.ready(dist, wait=wait, n=nth(key) if n is None else n, **k); self.set(**(have or {})); plan = dict(plan or {}); at = dict(at or {}); e0, r0 = (len(self.ev), len(self.rows)) if own else self.begin(key); tid = D2[key]['tid']; end = None; seen = self.sc('#pat') == tid; held = False
        if own: self.choose(key)
        for _ in self.span(limit):
            pt = self.sc('#pt') + 1 if self.sc('#pat') == tid else -1; a = due(plan, -1 if self.standing() else pt); new = a == 'H' and not held; held = a == 'H' or held and a != 'U'
            for src, k_ in (('proj', shots), ('ring', rings)):
                if k_ and a is None and self.coming(src): a = k_
            kw = dict(f=a == 'F' or new, q=a == 'S', lc=a == 'L', keys='j' if held or a == 'F' else '')
            if act: kw.update(act(pt) or {})
            if pt in at: at.pop(pt)(self)
            if move: move(self)
            else: self.face(cam)
            r = self.tick(**kw); seen = seen or r['pat'] == tid
            if own and seen: self.lock(True)
            if seen and r['pat'] != tid and r['opn'] == 0 and end is None: end = len(self.rows)
            if end is not None and len(self.rows) - end >= after: break
        return Run2(self, key, e0, r0, end, seen)

    # ---------------------------------------------------------------- 이야기의 장면
    def scene(self, skip=None, limit=1400, look=None):
        """1페이즈의 싸움에서 60 % 에 닿아 장면 c 를 지나 2페이즈가 시작되기까지 -> 걸린 틱"""
        strike(self, 9999); return self.through(PH['p2'], skip, limit, look)

    def through(self, to, skip=None, limit=2400, look=None):
        """도는 장면을 지나 페이즈 to 의 싸움이 시작되기까지(to None = 싸움이 접히기까지) -> 걸린 틱. skip = 장면의 그 틱부터 SPACE 를 누르고 있는다. look(w) 는 틱마다"""
        for i in range(limit):
            if self.sc('#stOn', 'st') == 0 and (self.sc('#ph') == to if to is not None else self.body is None): return i
            self.tick(keys='s' if skip is not None and self.sc('#stOn', 'st') and self.sc('#stT', 'st') >= skip else '')
            if look: look(self)
        raise AssertionError(f'장면이 끝나지 않는다: #ph {self.sc("#ph")} #stOn {self.sc("#stOn", "st")} #stT {self.sc("#stT", "st")}')

    # ---------------------------------------------------------------- 스킬
    def cast(self, n, burst=False, hold=0, ticks=70, dist=2.6, follow=False):
        """진짜 키로 스킬 n(1 ~ 4)을 쓴다: 숫자를 고르고 우클릭(베타)이나 버스트 키. hold = 우클릭을 누르고 있는 틱(듀얼 브레이커), follow = 12틱에 추가타. 그동안 둘을 dist 칸에 세워 둔다 -> 그동안의 기록"""
        self.s.cache.pop('rlk:player/hotbar/fill', None); self.fn('player/sk/cut'); self.sc('#lay', 'sk', -3); self.sc('#layS', 'sk', -3); self.tick(slot=n % 4); self.tick(slot=n - 1); e0 = len(self.ev)          # #lay -3 = 숫자가 제 칸으로 옮기는 키 설정
        for k in ('#be', '#bu'): self.sc(k, 'sk', 32)
        keys = {0: dict(keys='p') if burst else dict(rc=True)}
        if follow: keys.update({12: dict(rc=True, slot=8), 14: dict(slot=n - 1)})
        for k in range(ticks):
            if self.body is not None: self.place(dist)
            kw = dict(keys.get(k, {}))
            if hold and k < hold and k % 4 == 0: kw['rc'] = True
            self.tick(**kw)
        return self.ev[e0:]


class Run2(Run):
    """2페이즈의 패턴 하나의 기록"""

    def __init__(self, w, key, e0, r0, end, seen):
        self.w, self.key, self.tid, self.started, self.end = w, key, D2[key]['tid'], seen, end; self.ev = w.ev[e0:]; self.rows = w.rows[r0:]; self.cmds = w.cmds[r0:]; self.mine = w.mine[r0:]
        self.pat = [r for r in self.rows if r['pat'] == self.tid]; self.t0 = self.pat[0]['t'] - self.pat[0]['pt'] if self.pat else None

    @property
    def bursts(self): return self.of('play', 'p2_burst')
    @property
    def rung(self): return [e for e in self.of('judge') if self.key == 'rings']
    @property
    def last(self): return next((r for r in reversed(self.rows) if r['pos'] is not None), self.rows[-1])          # 라이덴이 있는 마지막 틱: 다섯째 북 뒤에는 싸움을 거두면서 셈도 지워진다

    def burst(self):
        """-> None 또는 (마지막 타의 판정에서 터지는 클립까지, 그 클립에서 빈틈이 끝나기까지)의 세계 틱. 멈춤은 뺀다"""
        if not self.bursts: return None
        t = self.bursts[0]['t']; w = [r for r in self.rows if not r['hold']]; j = max([e['t'] for e in self.of('judge') if e['t'] <= t], default=t); on = [r['t'] for r in w if r['t'] >= t and (r['opn'] > 0 or r['ph'] == PH['out'] and r['pos'] is not None and not r['inv'])]          # 다섯째 북 뒤(#ph 5)에는 맞는 동안이 빈틈이다
        return sum(j < r['t'] <= t for r in w), sum(t <= r['t'] <= (on[-1] if on else t - 1) for r in w)

    def torn(self):
        """셈이 바뀐 때마다 [(패턴의 틱 또는 -1, 찢어진 북의 수, 깎인 양, 앞보다 는 양)]"""
        return [(b['pt'] if b['pat'] == self.tid else -1, b['dk'], b['dp'], b['dp'] - a['dp']) for a, b in zip(self.rows, self.rows[1:]) if (a['dk'], a['dp']) != (b['dk'], b['dp'])]

    def snds(self, *names): return [e['pt'] for e in self.of('snd') if e['pat'] == self.tid and e['n'] in ['p2/' + n for n in names]]

    def steps(self, pat=True):
        """몸이 플레이어 쪽으로 간 거리(+ 다가섬, - 물러섬)와 옆으로 간 거리 {패턴의 틱: (앞, 옆)}. 감춰진 틱은 뺀다"""
        out = {}
        for a, b in zip(self.rows, self.rows[1:]):
            if a['pos'] is None or b['pos'] is None or a['gone'] or b['gone'] or b['hold'] or (a['pat'] != self.tid or b['pat'] != self.tid or a['pt'] == b['pt'] if pat else False): continue
            x, z = b['pos'][0] - a['pos'][0], b['pos'][1] - a['pos'][1]; px, pz = a['at'][0] - a['pos'][0], a['at'][1] - a['pos'][1]; d = math.hypot(px, pz) or 1e-6; out[b['pt'] if pat else b['t']] = (round((x * px + z * pz) / d, 3), round(abs(x * pz - z * px) / d, 3))
        return out


def skill_hit(w, sid, st=0, new=True, down=0, dmg=40):
    """스킬의 타 하나가 라이덴에게 닿는다: sid 1 ~ 4 베타(3 실드 브레이커), 5 ~ 8 버스트. new = 새로 쓴 것(#cs sk + 1). st 1 = 추가타(sid 3 이면 듀얼 브레이커)"""
    w.sc('#id', 'sk', sid); w.sc('#st', 'sk', st)
    if new: w.sc('#cs', 'sk', w.sc('#cs', 'sk') + 1)
    r = strike(w, dmg, skill=1, down=down); w.sc('#id', 'sk', 0); w.sc('#st', 'sk', 0); return r


def spots2(spot, at, cam, old, new, first=0):
    """갑주째 도착한 자리가 약속대로인가 -> 까닭('' = 맞다). lib.spot_why 와 같다: at 아바타 · cam 카메라가 보는 쪽 · old 옛 자리 · new 새 자리"""
    d0, spec = API2.SPOTS2[spot]; her = wrap(yaw_to(at, old) - cam); got = math.dist(at, new); ang = wrap(yaw_to(at, new) - cam); home = math.dist(new, old) < .06
    if not standable(new) and not home: return f'설 수 없는 자리 {fmt(new)}: 가운데에서 {off(*new):.1f}칸'
    if abs(ang) > 96 and not home: return f'{spot}: 화면 밖이다, {ang:.0f}도 {got:.2f}칸'
    table = [max(-spec[1], min(spec[1], her))] if spec[0] == 'her' else list(spec); free = [a for a in table if standable(spot_place(at, cam, a, d0))]
    if not free: return ''          # 약속한 자리에 설 수 없다: 화면 안의 설 수 있는 자리면 된다
    want = range(-spec[1] - 2, spec[1] + 3) if spec[0] == 'her' else [free[0]]
    return '' if abs(got - d0) < .12 and any(abs(wrap(ang - a)) < 2.5 for a in want) else f'{spot}: {"±%d" % spec[1] if spec[0] == "her" else free[0]}도 {d0}칸이어야 한다, {ang:.0f}도 {got:.2f}칸'


def quiet(w, way=''):
    """끊긴 뒤 아무것도 남지 않았는가 -> 어긋난 것들: 보이고, 박자가 멎어 있지 않고, 판정 · 창 · 고리 · 허물 · 예약이 없다. 몸이 없으면 그녀의 점수는 보지 않는다"""
    r = w.state(); out = []
    if r['wt']: out.append(f'박자가 멎은 채다 {r["wt"]}')
    if r['pos'] is not None:
        if not r['vis']: out.append('감춰진 채다')
        if r['gone'] or r['bk']: out.append(f'#gone {r["gone"]} #bk {r["bk"]}')
        if r['pj']: out.append(f'#pj {r["pj"]}')
    left = w.left(fx=False, spent=False)
    if left: out.append(f'남은 것 {left[:4]}')
    if w.scheds(fx=False): out.append(f'예약 {w.scheds(fx=False)[:3]}')
    return out
