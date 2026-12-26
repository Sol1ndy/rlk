"""way.py: 팩 전체를 첫 틱부터 그대로 돌리는 세계(test_way.py 가 쓴다). rlk:load · rlk:tick · 예약된 함수를 파일 그대로 부르고, 비워 두는 함수는 없다.

모의하는 것: 청크(forceload 와 플레이어의 둘레만 읽히고, 안 읽힌 곳의 엔티티는 잡히지 않는다) · 골짜기의 블록(tools/field_preview.load; 그 밖은 y 200 까지 땅) · 탈것 · 관전 ·
아바타의 몸(Motion 과 벽) · 인벤토리 · 나감과 돌아옴. 없는 함수는 s.missing, 모르는 명령과 오류는 s.errors 에 모인다: 시험이 끝난 뒤 둘 다 비어 있어야 한다.
execute 는 게임처럼 단계마다 모든 실행자를 거른 뒤 한꺼번에 돌린다. 값을 돌려주지 않는 함수는 `if function` 에서 거짓이다."""
import copy, json, math, random, re, sys
from pathlib import Path
sys.dont_write_bytecode = True
SIM = Path(__file__).resolve().parents[1]; PACK = SIM.parents[2]
if not (PACK / 'pack.mcmeta').exists(): PACK = Path(sys.argv[1]).resolve(); SIM = PACK / 'tools/dev/sim'
for p in (SIM / 'cb/tests/lib', SIM / 'hr/tests/lib', PACK / 'tools'): sys.path.insert(0, str(p))
from mcsim import Ent, Return, split, i32  # noqa: E402
import psim as PZ  # noqa: E402
from psim import snbt_parse, snbt_dump  # noqa: E402

FN = PACK / 'data/rlk/function'
KEY = dict(in_f='f', in_b='b', in_l='l', in_r='r', in_jump='j', in_sneak='s', in_sprint='p')
BOX = {'player': (.6, 1.8), 'mannequin': (.6, 1.8), 'husk': (.6, 1.95), 'zombie': (.6, 1.95), 'armor_stand': (.25, .99), 'item': (.25, .25)}
NOP = set('title playsound particle tellraw stopsound posteffect bossbar team gamerule advancement weather spawnpoint setworldspawn swing effect damage place clone'.split())
SAID = {'title', 'tellraw', 'spawnpoint', 'gamemode'}
VANILLA = {'#minecraft:replaceable': 'air water lava short_grass fern dead_bush bush short_dry_grass tall_dry_grass seagrass tall_seagrass fire soul_fire snow vine glow_lichen light tall_grass large_fern structure_void void_air '
           'cave_air bubble_column warped_roots nether_sprouts crimson_roots leaf_litter hanging_roots', '#minecraft:small_flowers': 'dandelion poppy blue_orchid allium azure_bluet red_tulip orange_tulip white_tulip pink_tulip '
           'oxeye_daisy cornflower lily_of_the_valley wither_rose torchflower closed_eyeblossom open_eyeblossom golden_dandelion', '#minecraft:rails': 'rail powered_rail detector_rail activator_rail',
           '#minecraft:buttons': '', '#minecraft:wool_carpets': ' '.join(c + '_carpet' for c in 'white orange magenta light_blue yellow lime pink gray light_gray cyan purple blue brown green red black'.split())}
LOAD = 6                                                       # 청크가 읽히는 데 걸리는 틱
RIDE = {'mannequin': 1.8, 'armor_stand': 0.0}                  # 탄 것의 발이 놓이는 높이


class C:
    """실행 문맥: 실행자 · 자리 · 방향 · 눈 기준인가 · store 들"""
    __slots__ = ('ex', 'pos', 'rot', 'anc', 'st')

    def __init__(s, ex=None, pos=(0., 0., 0.), rot=(0., 0.), anc=False, st=()): s.ex, s.pos, s.rot, s.anc, s.st = ex, pos, rot, anc, st

    def to(s, **k):
        c = C(s.ex, s.pos, s.rot, s.anc, s.st)
        for a, v in k.items(): setattr(c, a, v)
        return c


C0 = C()
PROG, SELS, SNB, MAC = {}, {}, {}, {}                          # 읽은 함수 · 선택자 · SNBT · 매크로 줄: 모든 세계가 함께 쓴다


class Nobody(Exception): pass          # 고른 엔티티가 없다: 게임에서도 그 명령만 실패한다


def look(a, b):
    d = [b[i] - a[i] for i in range(3)]
    return (math.degrees(math.atan2(-d[0], d[2])), math.degrees(-math.atan2(d[1], math.hypot(d[0], d[2]))))


def wrap(a): return (a + 180) % 360 - 180


def path_of(p):
    """NBT 경로 -> 마디들: 이름 · 번호 · None(모두) · 거르개(dict)"""
    out, i = [], 0
    while i < len(p):
        c = p[i]
        if c == '.': i += 1
        elif c == '"': j = p.index('"', i + 1); out.append(p[i + 1:j]); i = j + 1
        elif c in '[{':
            d, j = 0, i
            while True:
                d += (p[j] in '[{') - (p[j] in ']}'); j += 1
                if not d: break
            b = p[i:j] if c == '{' else p[i + 1:j - 1]; i = j
            out.append(None if b == '' else snbt_parse(b) if b[0] == '{' else int(b))
        else: m = re.match(r'[^.\[{"]+', p[i:]); out.append(m[0]); i += m.end()
    return out


class Blocks:
    """골짜기의 블록(생성기의 구조물). 문이 바꾸는 것(setblock · fill)도 여기에 적힌다"""

    def __init__(s):
        import field_preview as P
        g = P.load('moon')
        s.a, s.n, s.i, s.o = g.a, g.names, g.idx, (g.x0, P.Y0, g.z0); s.base = [k.split(':')[-1].split('[')[0] for k in s.n]; s.tags = {}
        # 상자 밖: 경기장이 제대로 지어졌는지 엔진이 보는 표(그 블록은 언제나 있다)
        s.x = {tuple(map(int, m.groups()[:3])): m[4].split(':')[-1] for f in (FN / 'mboss/arena').glob('*/vdone.mcfunction') for m in re.finditer(r'unless block (-?\d+) (-?\d+) (-?\d+) ([\w:]+)', f.read_text(encoding='utf-8'))}

    def at(s, x, y, z):
        i, j, k = math.floor(x) - s.o[0], math.floor(y) - s.o[1], math.floor(z) - s.o[2]; A = s.a.shape
        return s.base[s.a[i, j, k]] if 0 <= i < A[0] and 0 <= j < A[1] and 0 <= k < A[2] else s.x.get((math.floor(x), math.floor(y), math.floor(z)), 'stone' if y < 201 else 'air')

    def put(s, x, y, z, b, only=None):
        i, j, k = x - s.o[0], y - s.o[1], z - s.o[2]; A = s.a.shape
        if not (0 <= i < A[0] and 0 <= j < A[1] and 0 <= k < A[2]) or (only and not s.ok(s.base[s.a[i, j, k]], only)): return
        if b not in s.i: s.i[b] = len(s.n); s.n.append(b); s.base.append(b.split(':')[-1].split('[')[0])
        s.a[i, j, k] = s.i[b]

    def tag(s, t):
        if t not in s.tags:
            if t in VANILLA: r = set(VANILLA[t].split())
            else:
                ns, n = t[1:].split(':'); f = PACK / f'data/{ns}/tags/block/{n}.json'; r = set()
                for v in json.loads(f.read_text(encoding='utf-8'))['values'] if f.exists() else (): v = v if isinstance(v, str) else v['id']; r |= s.tag(v) if v[0] == '#' else {v.split(':')[-1]}
            s.tags[t] = r
        return s.tags[t]

    def ok(s, name, pred): p = pred.split('[')[0].split('{')[0]; return name in s.tag(p) if p[0] == '#' else name == p.split(':')[-1]


class Way:
    def __init__(s, blocks, seed=7):
        s.b, s.t, s.n = blocks, 0, 0; s.sco, s.ents, s.st, s.sched, s.force, s.since, s.on = {}, [], {}, {}, set(), {}, set()
        s.errors, s.missing, s.said, s.stack, s.keys, s.slot, s.stub, s.watch, s.away, s.calls = {}, {}, [], [], set(), 0, {}, {}, [], {}; s.attr = {}; s.ck = None; random.seed(seed); s.look_at = None; s.bones = 0; s.obj = set()

    # ---------------------------------------------------------------- 점수
    @staticmethod
    def h(e): return ('e', e.id)
    def sc(s, h, o): return s.sco.get((h if isinstance(h, (str, tuple)) else ('e', h.id), o))
    def fl(s, h, o='fl'): return s.sc(h, o) or 0
    def set(s, h, o, v): s.sco[(h if isinstance(h, (str, tuple)) else ('e', h.id), o)] = i32(int(v))

    def holders(s, t, c):
        if t == '@s': return [('e', c.ex.id)] if c.ex else []
        if t[0] == '@' or s.uuid(t): return [('e', e.id) for e in s.select(t, c)]
        return [t]

    # ---------------------------------------------------------------- 고르기
    @staticmethod
    def uuid(t): return len(t) == 36 and t[8] == '-'

    def sel(s, t):
        r = SELS.get(t)
        if r is None:
            m = re.match(r'@([aespn])(?:\[(.*)\])?$', t, re.S); r = dict(k=m[1], typ=[], tag=[], vol={}, dist=None, sco=[], gm=[], rot=[], nbt=[], lim=1 if m[1] in 'pn' else None, sort='nearest' if m[1] in 'pn' else None)
            for a in PZ._top_split(m[2] or ''):
                k, v = a.split('=', 1); k = k.strip(); neg = v[0] == '!'; w = v[neg:]
                if k == 'tag': r['tag'].append((neg, w))
                elif k == 'type': r['typ'].append((neg, w.replace('minecraft:', '')))
                elif k in ('x', 'y', 'z', 'dx', 'dy', 'dz'): r['vol'][k] = float(v)
                elif k == 'distance': a, d, b = v.partition('..'); r['dist'] = (float(a or 0), float(b or 1e9)) if d else (float(v), float(v))
                elif k == 'scores': r['sco'] = [(x.split('=')[0], s.rng(x.split('=')[1])) for x in v.strip('{}').split(',')]
                elif k == 'gamemode': r['gm'].append((neg, w))
                elif k in ('x_rotation', 'y_rotation'): a, d, b = v.partition('..'); r['rot'].append((k == 'x_rotation', float(a or -360), float(b or 360)))
                elif k == 'nbt': r['nbt'].append((neg, snbt_parse(w)))
                elif k == 'limit': r['lim'] = int(v)
                elif k == 'sort': r['sort'] = v
                elif k == 'team': r['tag'].append((neg, 'team:' + w))
                else: raise NotImplementedError('selector ' + k)
            SELS[t] = r
        return r

    @staticmethod
    def rng(r): a, d, b = r.partition('..'); return (int(a) if a else -1 << 31, int(b) if b else 1 << 31) if d else (int(r), int(r))

    def seen(s, e): return e.etype == 'player' or (math.floor(e.pos[0]) >> 4, math.floor(e.pos[2]) >> 4) in s.on

    def select(s, t, c):
        if s.uuid(t): u = PZ.snbt_parse('[I;%s]' % ','.join(str(i32(int(t.replace('-', '')[i:i + 8], 16))) for i in (0, 8, 16, 24))); return [e for e in s.ents if e.alive and e.data.get('UUID') == u and s.seen(e)]
        q = s.sel(t); k = q['k']
        r = ([c.ex] if c.ex is not None and c.ex.alive else []) if k == 's' else [e for e in s.ents if e.alive and (e.etype == 'player' if k in 'ap' else True)]
        for neg, v in q['typ']: r = [e for e in r if (e.etype == v) != neg]
        for neg, v in q['tag']: r = [e for e in r if (v in e.tags) != neg]
        if k != 's': r = [e for e in r if s.seen(e)]
        if not r: return r
        for o, (a, b) in q['sco']: r = [e for e in r if (v := s.sco.get((('e', e.id), o))) is not None and a <= v <= b]
        for neg, v in q['gm']: r = [e for e in r if (e.data.get('gm', 'survival') == v) != neg]
        for px, a, b in q['rot']: r = [e for e in r if s.inrot(e.rot[1 if px else 0], a, b, px)]
        for neg, v in q['nbt']: r = [e for e in r if PZ.nbt_match(s.view(e), v) != neg]
        v = q['vol']; p = (v.get('x', c.pos[0]), v.get('y', c.pos[1]), v.get('z', c.pos[2]))
        if 'dx' in v or 'dy' in v or 'dz' in v:
            d = (v.get('dx', 0), v.get('dy', 0), v.get('dz', 0)); lo = [p[i] + min(0, d[i]) for i in range(3)]; hi = [p[i] + max(0, d[i]) + 1 for i in range(3)]

            def hit(e):
                w, h = s.box(e); return e.pos[0] - w / 2 < hi[0] and e.pos[0] + w / 2 > lo[0] and e.pos[1] < hi[1] and e.pos[1] + h > lo[1] and e.pos[2] - w / 2 < hi[2] and e.pos[2] + w / 2 > lo[2]
            r = [e for e in r if hit(e)]
        if q['dist']: a, b = q['dist']; r = [e for e in r if a <= math.dist(e.pos, p) <= b]
        if q['sort'] in ('nearest', 'furthest'): r.sort(key=lambda e: math.dist(e.pos, p), reverse=q['sort'] == 'furthest')
        elif q['sort'] == 'random': random.shuffle(r)
        return r[:q['lim']] if q['lim'] else r

    def first(s, t, c):
        r = s.select(t, c)
        if not r: raise Nobody
        return r[0]

    @staticmethod
    def inrot(v, a, b, px):
        if px: return a <= v <= b
        v, a, b = wrap(v), wrap(a), wrap(b); return a <= v <= b if a <= b else v >= a or v <= b

    @staticmethod
    def box(e): return (e.data.get('width', 1.), e.data.get('height', 1.)) if e.etype == 'interaction' else BOX.get(e.etype, (0, 0))

    # ---------------------------------------------------------------- 자리
    def coords(s, t, c):
        if t[0][0] == '^':
            l, u, f = (float(v[1:] or 0) for v in t); y, p = math.radians(c.rot[0]), math.radians(c.rot[1]); o = c.pos if not c.anc else (c.pos[0], c.pos[1] + s.eye(c.ex), c.pos[2])
            F = (-math.sin(y) * math.cos(p), -math.sin(p), math.cos(y) * math.cos(p)); L = (math.cos(y), 0., math.sin(y)); U = (F[1] * L[2] - F[2] * L[1], F[2] * L[0] - F[0] * L[2], F[0] * L[1] - F[1] * L[0])
            return tuple(o[i] + l * L[i] + u * U[i] + f * F[i] for i in range(3))
        return tuple(c.pos[i] + float(v[1:] or 0) if v[0] == '~' else float(v) + (.5 if i != 1 and '.' not in v else 0) for i, v in enumerate(t))

    @staticmethod
    def eye(e): return {'player': 1.62, 'mannequin': 1.62, 'husk': 1.74, 'zombie': 1.74, 'armor_stand': 1.7775}.get(e.etype, 0.) if e else 0.
    @staticmethod
    def turn(t, c): return tuple(c.rot[i] + float(v[1:] or 0) if v[0] == '~' else float(v) for i, v in enumerate(t))

    # ---------------------------------------------------------------- 함수
    @staticmethod
    def lines(src): return [l if l[0] == '$' else split(l) for l in (x.strip() for x in src) if l and l[0] != '#']

    def load(s, f):
        if f in s.stub: return s.lines(s.stub[f])
        p = PROG.get(f)
        if p is None:
            q = FN / (f.split(':', 1)[1] + '.mcfunction')
            if not q.exists(): s.missing[f] = s.missing.get(f, 0) + 1; return []
            p = PROG[f] = s.lines(q.read_text(encoding='utf-8').split('\n'))
        return p

    def call(s, f, c=C0, m=None):
        if f in s.stub and callable(s.stub[f]): return s.stub[f](s, c, m)
        if f in s.calls: s.calls[f].append((s.t, m))
        n = s.n; s.stack.append(f)
        if len(s.stack) > 300: raise RecursionError(f)
        try:
            for l in s.load(f):
                s.n += 1
                if l.__class__ is str: l = s.macro(l, m)
                s.cmd(l, c)
        except Return as r: return r.v
        finally:
            s.stack.pop()
            if f in s.watch: s.watch[f].append((s.t, s.n - n))

    def macro(s, l, m):
        x = re.sub(r'\$\((\w+)\)', lambda k: snbt_dump(m[k[1]], top=True), l[1:]); r = MAC.get(x)
        if r is None: r = MAC[x] = split(x)
        return r

    def snbt(s, t):
        r = SNB.get(t)
        if r is None: r = SNB[t] = snbt_parse(t)
        return copy.deepcopy(r)

    def cmd(s, t, c):
        k = t[0]
        try:
            if k in NOP:
                if k in SAID: s.said.append((s.t, *t))
                return 1
            return getattr(s, 'c_' + k)(t, c)
        except (Return, RecursionError): raise
        except Nobody: return 0
        except (NotImplementedError, KeyError, IndexError, ValueError, TypeError, AttributeError, AssertionError) as e:
            q = (s.stack[-1] if s.stack else '', type(e).__name__, str(e)[:70], ' '.join(t)[:120]); s.errors[q] = s.errors.get(q, 0) + 1; return 0

    def c_function(s, t, c):
        m = None
        if len(t) > 2: m = s.snbt(t[2]) if t[2][0] == '{' else s.node(s.st.get(t[4], {}), t[5] if len(t) > 5 else '') if t[3] == 'storage' else s.view(s.first(t[4], c))
        if t[1][0] == '#':
            f = PACK / 'data' / t[1][1:].split(':')[0] / 'tags/function' / (t[1].split(':')[1] + '.json')
            for v in json.loads(f.read_text())['values']: s.call(v, c, m)
            return 1
        return s.call(t[1], C(c.ex, c.pos, c.rot, c.anc), m)

    def c_return(s, t, c):
        if t[1] == 'run': raise Return(s.cmd(t[2:], c) or 0)
        raise Return(0 if t[1] == 'fail' else int(t[1]))

    # ---------------------------------------------------------------- execute
    def c_execute(s, t, c):
        cs, i, n = [c], 1, len(t)
        while i < n:
            k = t[i]
            if k == 'run':
                r, v = t[i + 1:], 0
                for x in cs:
                    v = s.cmd(r, x)
                    if v is not None:
                        for q in x.st: s.store(q, v, x)
                return v
            if k in ('if', 'unless'):
                j = i + 2 + {'score': 4 if t[i + 1] == 'score' and t[i + 4] == 'matches' else 5, 'entity': 1, 'data': 3, 'block': 4, 'predicate': 1, 'items': 4, 'loaded': 3, 'function': 1, 'dimension': 1}[t[i + 1]]; q = t[i + 1:j]; last = j >= n; keep = []
                for x in cs:
                    v = s.test(q, x); v = v if k == 'if' else int(not v)
                    if last:
                        for w in x.st: s.store(w, v, x)
                    elif v: keep.append(x)
                if last: return v if cs else 0
                cs, i = keep, j
            elif k == 'as': q = t[i + 1]; cs = [x.to(ex=e) for x in cs for e in s.select(q, x)]; i += 2
            elif k == 'at': q = t[i + 1]; cs = [x.to(pos=tuple(e.pos), rot=tuple(e.rot)) for x in cs for e in s.select(q, x)]; i += 2
            elif k == 'positioned':
                if t[i + 1] == 'as': cs = [x.to(pos=tuple(e.pos)) for x in cs for e in s.select(t[i + 2], x)]; i += 3
                elif t[i + 1] == 'over': cs = [x.to(pos=(x.pos[0], 201., x.pos[2])) for x in cs]; i += 3
                else: q = t[i + 1:i + 4]; cs = [x.to(pos=s.coords(q, x), anc=False) for x in cs]; i += 4
            elif k == 'rotated':
                if t[i + 1] == 'as': cs = [x.to(rot=tuple(e.rot)) for x in cs for e in s.select(t[i + 2], x)]
                else: q = t[i + 1:i + 3]; cs = [x.to(rot=s.turn(q, x)) for x in cs]
                i += 3
            elif k == 'facing':
                if t[i + 1] == 'entity': cs = [x.to(rot=look(s.from_(x), (e.pos[0], e.pos[1] + (s.eye(e) if t[i + 3] == 'eyes' else 0), e.pos[2]))) for x in cs for e in s.select(t[i + 2], x)]
                else: q = t[i + 1:i + 4]; cs = [x.to(rot=look(s.from_(x), s.coords(q, x))) for x in cs]
                i += 4
            elif k == 'store': m = 5 if t[i + 2] == 'score' else 7; q = tuple(t[i + 1:i + m]); cs = [x.to(st=x.st + (q,)) for x in cs]; i += m
            elif k == 'anchored': cs = [x.to(anc=t[i + 1] == 'eyes') for x in cs]; i += 2
            elif k == 'in': i += 2
            elif k == 'align': cs = [x.to(pos=tuple(float(math.floor(v)) if a in t[i + 1] else v for a, v in zip('xyz', x.pos))) for x in cs]; i += 2
            elif k == 'summon': cs = [x.to(ex=s.spawn(t[i + 1], x.pos, {})) for x in cs]; i += 2
            elif k == 'on':
                r = t[i + 1]; i += 2
                cs = [x.to(ex=e) for x in cs for e in (([x.ex.data['veh']] if x.ex.data.get('veh') else []) if r == 'vehicle' else [e for e in s.ents if e.alive and e.data.get('veh') is x.ex] if r == 'passengers' else [])]
            else: raise NotImplementedError('execute ' + k)
            if not cs: return 0
        return 1

    def from_(s, x): return (x.pos[0], x.pos[1] + s.eye(x.ex), x.pos[2]) if x.anc else x.pos

    def test(s, q, c):
        k = q[0]
        if k == 'score':
            a = s.sco.get((s.one(q[1], c), q[2]))
            if q[3] == 'matches': lo, hi = s.rng(q[4]); return int(a is not None and lo <= a <= hi)
            b = s.sco.get((s.one(q[4], c), q[5])); return int(a is not None and b is not None and {'<': a < b, '<=': a <= b, '=': a == b, '>=': a >= b, '>': a > b}[q[3]])
        if k == 'entity': return len(s.select(q[1], c))
        if k == 'data':
            o = s.st.get(q[2], {}) if q[1] == 'storage' else [s.view(e) for e in s.select(q[2], c)[:1]]
            if q[1] != 'storage': o = o[0] if o else {}
            return len(s.nodes(o, q[3]))
        if k == 'block':
            p = s.coords(q[1:4], c)
            if (math.floor(p[0]) >> 4, math.floor(p[2]) >> 4) not in s.on: return 0
            return int(s.b.ok(s.b.at(*p), q[4]))
        if k == 'loaded': p = s.coords(q[1:4], c); return int((math.floor(p[0]) >> 4, math.floor(p[2]) >> 4) in s.on)
        if k == 'function': return s.call(q[1], C(c.ex, c.pos, c.rot, c.anc)) or 0
        if k == 'dimension': return 1
        if k == 'predicate':
            n = q[1].split(':')[1]
            return int(KEY[n] in s.keys and c.ex is not None and c.ex.etype == 'player') if n in KEY else int(bool(c.ex and c.ex.data.get('ground', True)))
        if k == 'items':
            p = PZ.parse_pred(q[4]); return sum(it['count'] for e in s.select(q[2], c) for z in s.slots(q[3]) if PZ.pred_ok(it := (e.data.get('inv') or {}).get(z), p))
        raise NotImplementedError('if ' + k)

    def slots(s, v): return [f'hotbar.{s.slot}'] if v in ('weapon', 'weapon.mainhand') else PZ.slot_names(v)
    def one(s, t, c): r = s.holders(t, c); return r[0] if r else None

    def store(s, q, v, c):
        v = v if q[0] == 'result' else int(bool(v))
        if q[1] == 'score':
            for h in s.holders(q[2], c): s.sco[(h, q[3])] = i32(int(v))
            return
        x = v * float(q[5]); x = float(x) if q[4] in ('double', 'float') else int(x)
        if q[1] == 'storage': s.put(s.st.setdefault(q[2], {}), q[3], x)
        elif q[1] == 'entity':
            for e in s.select(q[2], c)[:1]: s.eput(e, q[3], x)
        else: raise NotImplementedError(q[1])

    # ---------------------------------------------------------------- NBT
    def nodes(s, o, p):
        """경로에 맞는 (그릇, 열쇠) 들"""
        r = [([o], 0)]
        for m in path_of(p):
            n = []
            for a, k in r:
                x = a[k]
                if isinstance(m, dict) and isinstance(x, dict): n += [(a, k)] if PZ.nbt_match(x, m) else []
                elif isinstance(m, str): n += [(x, m)] if isinstance(x, dict) and m in x else []
                elif isinstance(x, list): n += [(x, i) for i, v in enumerate(x) if m is None or (isinstance(m, dict) and PZ.nbt_match(v, m)) or m == i or (isinstance(m, int) and m < 0 and m + len(x) == i)]
            r = n
        return r

    def node(s, o, p):
        r = s.nodes(o, p)
        if not r: raise KeyError('no node ' + p)
        return r[0][0][r[0][1]]

    def put(s, o, p, v):
        ms = path_of(p)
        for i, m in enumerate(ms):
            last = i == len(ms) - 1
            if isinstance(m, str):
                if last: o[m] = v
                else: o = o.setdefault(m, [] if not isinstance(ms[i + 1], str) else {})
            elif isinstance(m, int):
                if last: o[m] = v
                else: o = o[m]
            elif isinstance(m, dict): o = next(x for x in o if PZ.nbt_match(x, m)) if isinstance(o, list) else o
            else: raise NotImplementedError('put []')

    def view(s, e):
        d = dict(e.data); d['Pos'], d['Rotation'] = list(map(float, e.pos)), list(map(float, e.rot)); d.setdefault('Motion', [0., 0., 0.]); d.setdefault('UUID', [0, 0, 0, e.id]); d.setdefault('PortalCooldown', 0); d['Dimension'] = 'minecraft:overworld'; d.pop('veh', None)
        if e.etype in ('player', 'mannequin', 'husk', 'zombie'): d.setdefault('Health', 1024.)
        if e.etype == 'player': d['SelectedItemSlot'] = s.slot; d.setdefault('foodLevel', 20)
        tr = d.get('transformation')
        if tr:
            tr = d['transformation'] = dict(tr)
            for k in ('left_rotation', 'right_rotation'):
                if isinstance(tr.get(k), dict): a, x = tr[k]['angle'], tr[k]['axis']; tr[k] = [v * math.sin(a / 2) for v in x] + [math.cos(a / 2)]
        return d

    def eput(s, e, p, v):
        ms = path_of(p)
        if p == 'text' and isinstance(v, dict) and 'selector' in v: n = s.select(v['selector'], C(e, tuple(e.pos)))[0].data['name']; v = dict(text=n, insertion=n)          # 글 표시가 선택자를 푼다
        if ms and ms[0] in ('Pos', 'Rotation'):
            q = e.pos if ms[0] == 'Pos' else e.rot
            if len(ms) == 1: q[:] = [float(x) for x in v]
            else: q[ms[1]] = float(v)
        else:
            if ms[0] == 'Motion': e.data.setdefault('Motion', [0., 0., 0.])
            s.put(e.data, p, v)

    def c_data(s, t, c):
        op = t[1]
        if op == 'get':
            o = s.st.get(t[3], {}) if t[2] == 'storage' else s.view(s.first(t[3], c)); v = s.node(o, t[4]) if len(t) > 4 else o
            if isinstance(v, (list, dict, str)): return len(v)
            return math.floor(v * (float(t[5]) if len(t) > 5 else 1) + 1e-9)
        if op == 'merge':
            n = s.snbt(t[4])
            for e in ([None] if t[2] == 'storage' else s.select(t[3], c)): s.merge(s.st.setdefault(t[3], {}) if e is None else e.data, n) if e is None or not {'Pos', 'Rotation'} & set(n) else [s.eput(e, k, v) for k, v in n.items()]
            return 1
        if op == 'remove':
            r = s.nodes(s.st.setdefault(t[3], {}) if t[2] == 'storage' else s.first(t[3], c).data, t[4])
            for a, k in reversed(r): del a[k]
            return len(r)
        ent = t[2] == 'entity'; es = s.select(t[3], c) if ent else None
        if ent and not es: return 0
        o = s.st.setdefault(t[3], {}) if not ent else es[0].data; act, src = t[5], t[6]; j = 7
        if act == 'insert': src, j = t[7], 8
        if src == 'value': v = s.snbt(' '.join(t[j:]))
        else:
            a = s.st.get(t[j + 1], {}) if t[j] == 'storage' else (lambda r: s.view(r[0]) if r else {})(s.select(t[j + 1], c)); r = s.nodes(a, t[j + 2]) if len(t) > j + 2 else [([a], 0)]
            if not r: return 0
            v = copy.deepcopy(r[0][0][r[0][1]])
            if src == 'string': v = v if isinstance(v, str) else snbt_dump(v); v = v[int(t[j + 3]) if len(t) > j + 3 else 0:int(t[j + 4]) if len(t) > j + 4 else None]
        if act == 'set':
            if ent: s.eput(es[0], t[4], v)
            elif t[4] == '{}' or t[4] == '': o.clear(); o.update(v)
            else: s.put(o, t[4], v)
        elif act == 'merge':
            if t[4] in ('{}', ''): tgt = o
            else:
                if not s.nodes(o, t[4]): s.put(o, t[4], {})
                tgt = s.node(o, t[4])
            s.merge(tgt, v)
        else:
            if not s.nodes(o, t[4]): s.put(o, t[4], [])
            l = s.node(o, t[4]); l.insert({'append': len(l), 'prepend': 0}[act] if act != 'insert' else int(t[6]), v)
        return 1

    @staticmethod
    def merge(a, b):
        for k, v in b.items():
            if isinstance(v, dict) and isinstance(a.get(k), dict) and k not in ('left_rotation', 'right_rotation'): Way.merge(a[k], v)
            else: a[k] = v

    # ---------------------------------------------------------------- 명령
    def c_scoreboard(s, t, c):
        if t[1] == 'objectives':
            if t[2] == 'add': s.obj.add(t[3])
            if t[2] == 'remove': s.obj.discard(t[3]); s.sco = {k: v for k, v in s.sco.items() if k[1] != t[3]}
            return 1
        op = t[2]
        if op == 'get': return s.sco[(s.one(t[3], c), t[4])]
        if op == 'enable': s.said.append((s.t, 'enable', t[4])); return 1
        if op == 'reset':
            if t[3] == '*': s.sco = {k: v for k, v in s.sco.items() if k[1] != t[4]}; return 1
            for h in s.holders(t[3], c): s.sco.pop((h, t[4]), None)
            return 1
        hs = s.holders(t[3], c); o = t[4]
        if op in ('set', 'add', 'remove'):
            v = int(t[5]); assert op == 'set' or v >= 0
            for h in hs: s.sco[(h, o)] = r = v if op == 'set' else i32((s.sco.get((h, o)) or 0) + (v if op == 'add' else -v))
            return r if hs else 0
        if op != 'operation': raise NotImplementedError('players ' + op)
        q, src = t[5], s.holders(t[6], c)
        for h in hs:
            for g in src:
                a, b = s.sco.get((h, o)) or 0, s.sco.get((g, t[7])) or 0
                if q == '><': s.sco[(g, t[7])] = a; r = b
                else: r = b if q == '=' else a + b if q == '+=' else a - b if q == '-=' else a * b if q == '*=' else (a // b if b else a) if q == '/=' else (a % b if b else a) if q == '%=' else min(a, b) if q == '<' else max(a, b)
                s.sco[(h, o)] = i32(r)
        return s.sco.get((hs[0], o), 0) if hs else 0

    def spawn(s, typ, pos, n):
        e = Ent(typ.replace('minecraft:', ''), pos, n.pop('Rotation', (0., 0.)), n.pop('Tags', ())); e.data.update(n)
        if e.etype.endswith('_display'): e.data['transformation'] = {**dict(left_rotation=[0., 0., 0., 1.], right_rotation=[0., 0., 0., 1.], translation=[0., 0., 0.], scale=[1., 1., 1.]), **(n.get('transformation') or {})}
        s.ents.append(e); return e

    def c_summon(s, t, c):
        n = s.snbt(' '.join(t[5:])) if len(t) > 5 else {}; pas = n.pop('Passengers', []); e = s.spawn(t[1], s.coords(t[2:5], c) if len(t) > 4 else c.pos, n)
        for p in pas: q = s.spawn(p.pop('id'), e.pos, p); q.data['veh'] = e
        return 1

    def die(s, e):
        e.alive = False
        for x in s.ents:
            if x.data.get('veh') is e: x.data.pop('veh')

    def c_kill(s, t, c):
        r = s.select(t[1], c) if len(t) > 1 else [c.ex]
        for e in r:
            assert e.etype != 'player', 'kill player'
            s.die(e)
        s.ents = [e for e in s.ents if e.alive]; return len(r)

    def c_tag(s, t, c):
        r = s.select(t[1], c); n = 0
        for e in r: n += (t[3] in e.tags) == (t[2] == 'remove'); (e.tags.add if t[2] == 'add' else e.tags.discard)(t[3])
        return n

    def c_tp(s, t, c):
        one = len(t) == 2 or (t[1][0] not in '@' and not s.uuid(t[1])); es = [c.ex] if one else s.select(t[1], c); a = t[1:] if one else t[2:]; rot = None
        if a[0][0] == '@' or s.uuid(a[0]): d = s.first(a[0], c); pos, rot = tuple(d.pos), tuple(d.rot)
        else:
            pos = s.coords(a[:3], c)
            if len(a) > 3:
                if a[3] == 'facing': rot = look(pos, (lambda e: (e.pos[0], e.pos[1] + (s.eye(e) if a[-1] == 'eyes' else 0), e.pos[2]))(s.first(a[5], c)) if a[4] == 'entity' else s.coords(a[4:7], c))
                else: rot = s.turn(a[3:5], c)
        for e in es:
            e.pos = list(pos); e.data.pop('veh', None)
            if rot is not None: e.rot = [wrap(rot[0]), max(-90., min(90., rot[1]))]
            if e.etype == 'player' and e.data.get('spec'): e.data['spec'] = None
        return len(es)

    def c_rotate(s, t, c):
        for e in s.select(t[1], c):
            if t[2] == 'facing': e.rot = list(look(e.pos, s.coords(t[3:6], c)) if t[3] != 'entity' else look(e.pos, s.first(t[4], c).pos))
            else: e.rot = list(s.turn(t[2:4], c))
        return 1

    def c_random(s, t, c): a, b = t[2].split('..'); return random.randint(int(a), int(b))
    def c_time(s, t, c): return s.t if t[1] == 'query' and t[-1] == 'gametime' else 1
    def c_difficulty(s, t, c): return 2

    def c_schedule(s, t, c):
        f = t[2]
        if t[1] == 'clear': r = f in s.sched; s.sched.pop(f, None); return int(r)
        if not (FN / (f.split(':', 1)[1] + '.mcfunction')).exists() and f not in s.stub:
            s.missing[f] = s.missing.get(f, 0) + (len(t) > 4 or 'door/has' not in s.stack[-1]); return 0
        u = t[3]; n = int(float(u.rstrip('tsd')) * {'s': 20, 'd': 24000}.get(u[-1], 1)); q = s.sched.setdefault(f, []); assert len(t) < 5 or t[4] in ('append', 'replace')
        if len(t) < 5 or t[4] == 'replace': q.clear()
        q.append(s.t + n); return n

    def c_forceload(s, t, c):
        if t[1:] == ['remove', 'all']: s.force.clear(); return 1
        v = [math.floor(c.pos[0 if i % 2 == 0 else 2] + float(x[1:] or 0)) if x[0] == '~' else int(float(x)) for i, x in enumerate(t[2:])]; v = [x >> 4 for x in (v if len(v) == 4 else v * 2)]
        for x in range(min(v[0], v[2]), max(v[0], v[2]) + 1):
            for z in range(min(v[1], v[3]), max(v[1], v[3]) + 1): (s.force.add if t[1] == 'add' else s.force.discard)((x, z))
        s.ck = None; return 1

    def c_ride(s, t, c):
        for e in s.select(t[1], c):
            if t[2] == 'dismount': e.data.pop('veh', None)
            else: e.data['veh'] = s.first(t[3], c)
        s.seat(); return 1

    def c_gamemode(s, t, c):
        for e in (s.select(t[2], c) if len(t) > 2 else [c.ex]):
            s.said.append((s.t, *t)); e.data['gm'] = t[1]
            if t[1] == 'spectator': e.data.pop('veh', None)
            else: e.data['spec'] = None
        return 1

    def c_spectate(s, t, c): c.ex.data['spec'] = s.first(t[1], c) if len(t) > 1 else None; return 1

    def c_setblock(s, t, c): p = s.coords(t[1:4], c); s.b.put(*(math.floor(v) for v in p), t[4]); return 1

    def c_fill(s, t, c):
        if s.stack and s.stack[-1].startswith(('rlk:mboss/arena/', 'rlk:field/build/s/')): return 1          # 짓는 일: 다 지어진 블록이 이미 있다
        a, b = ([math.floor(v) for v in s.coords(t[i:i + 3], c)] for i in (1, 4)); lo, hi = [min(x, y) for x, y in zip(a, b)], [max(x, y) for x, y in zip(a, b)]; only = t[9] if len(t) > 9 and t[8] == 'replace' else None
        for x in range(lo[0], hi[0] + 1):
            for y in range(max(lo[1], s.b.o[1]), min(hi[1], s.b.o[1] + 54) + 1):
                for z in range(lo[2], hi[2] + 1): s.b.put(x, y, z, t[7], only)
        return 1

    inv_of, set_slot, c_item, c_clear, c_give = (getattr(PZ.PSim, k) for k in ('inv_of', 'set_slot', 'c_item', 'c_clear', 'c_give'))
    def changed(s, where): pass

    def c_attribute(s, t, c):
        e = (s.select(t[1], c) or [None])[0]
        if e is None: return 0
        k = (e.id, t[2].split(':')[-1])
        if t[3:5] == ['base', 'set']: s.attr[k] = float(t[5])
        if t[3:5] == ['base', 'reset']: s.attr.pop(k, None)
        if t[3] == 'get': return math.floor(s.attr.get(k, {'jump_strength': .42, 'scale': 1.}.get(k[1], 0.)) * float(t[4] if len(t) > 4 else 1))
        return 1

    # ---------------------------------------------------------------- 틱
    @property
    def pl(s): return next((e for e in s.ents if e.etype == 'player' and 'player' in e.tags), next((e for e in s.ents if e.etype == 'player'), None))
    @property
    def av(s): return next((e for e in s.ents if 'rlk_av' in e.tags and s.seen(e)), None)
    def ctx(s, e=None): e = e or s.pl; return C(e, tuple(e.pos), tuple(e.rot))
    def P(s, o): return s.sc(s.pl, o) or 0
    def tag(s, *t): return [e for e in s.ents if all(x in e.tags for x in t)]

    def chunks(s):
        """읽힌 청크: 붙들린 지 LOAD 틱이 지난 것"""
        k = frozenset((math.floor(e.pos[0]) >> 4, math.floor(e.pos[2]) >> 4) for e in s.ents if e.etype == 'player')
        if s.ck == k and all(s.t - v > LOAD for v in s.since.values()): return
        s.ck = k; w = set(s.force) | {(x + i, z + j) for x, z in k for i in range(-8, 9) for j in range(-8, 9)}
        for q in w: s.since.setdefault(q, s.t)
        for q in [q for q in s.since if q not in w]: del s.since[q]
        s.on = {q for q, t in s.since.items() if s.t - t >= LOAD}

    def seat(s):
        """탄 것은 탈것을, 관전자는 보는 것을 따라간다"""
        for _ in range(2):
            for e in s.ents:
                v = e.data.get('veh')
                if v is not None:
                    if v.alive: e.pos = [v.pos[0], v.pos[1] + RIDE.get(v.etype, BOX.get(v.etype, (0, 0))[1]), v.pos[2]]
                    else: e.data.pop('veh')
        for e in s.ents:
            v = e.data.get('spec')
            if v is not None:
                if v.alive: e.pos, e.rot = list(v.pos), list(v.rot)
                else: e.data['spec'] = None

    def free(s, x, y, z):
        """아바타의 몸이 여기 설 수 있나"""
        return all(s.b.ok(s.b.at(x + a, y + h, z + b), '#rlk:dash_pass') for a in (-.3, .3) for b in (-.3, .3) for h in (.1, 1.1))

    def body(s):
        """아바타의 한 틱: 받은 Motion 만큼, 벽에서 멈추고, 바닥 위에(흙길은 1/16 낮다)"""
        a = s.av
        if a is None or not s.seen(a) or a.data.get('NoGravity'): return
        m = a.data.setdefault('Motion', [0., 0., 0.])
        for i in (0, 2):
            q = list(a.pos); q[i] += m[i]
            if s.free(*q) or not s.free(*a.pos): a.pos = q
            else: m[i] = 0.
            m[i] *= .546
        if a.data.get('floor', True) and 199 < a.pos[1] < 202: a.pos[1] = 200.9375 if s.b.ok(s.b.at(a.pos[0], 200.5, a.pos[2]), '#rlk:low_top') else 201.

    def tick(s, keys=None, rot=None, fns=('rlk:tick',)):
        s.t += 1
        if keys is not None: s.keys = set(keys)
        p = s.pl
        if rot is not None and p and not p.data.get('spec'): p.rot = [wrap(rot[0]), rot[1]]
        s.chunks(); n = s.n
        for f in fns: s.call(f)
        for f in sorted((f for f, q in s.sched.items() if any(x <= s.t for x in q)), key=lambda f: min(s.sched[f])):
            s.sched[f] = [x for x in s.sched[f] if x > s.t]
            if not s.sched[f]: del s.sched[f]
            s.call(f)
        s.body(); s.seat(); s.last = s.n - n; return s.last

    # ---------------------------------------------------------------- 사람
    def join(s, name='a', pos=(0.5, 100., 0.5)):
        e = next((x for x in s.away if x[0].data['name'] == name), None)
        if e:
            s.away.remove(e); s.ents += [x for x in e if x is not None]; s.set(e[0], 'rlkLeave', s.fl(e[0], 'rlkLeave') + 1); s.ck = None; return e[0]
        p = Ent('player', pos); p.data.update(name=name, gm='survival', inv={}); s.ents.append(p); s.set(p, 'vhp', 1024); s.ck = None; return p

    def leave(s, p=None):
        """나간다: 타고 있던 것(좌석 · 아바타)도 함께 거두어졌다가 돌아올 때 함께 온다"""
        p = p or s.pl; g = [p]; v = p.data.get('veh')
        while v is not None: g.append(v); v = v.data.get('veh')
        p.data['spec'] = None; s.away.append(g); s.ents = [e for e in s.ents if not any(e is x for x in g)]; s.ck = None

    def killed(s):
        """/kill · 공허: 바닐라의 죽음(immediate_respawn: 같은 틱에 부활 자리에 선다). 타고 있던 것 · 보고 있던 카메라에서 떨어진다"""
        p = s.pl; q = s.st['rlk:flow']['cp']; p.data.pop('veh', None); p.data['spec'] = None; s.set(p, 'hpDth', (s.sc(p, 'hpDth') or 0) + 1); p.pos = [float(q[k]) for k in 'xyz']; s.ck = None

    def reload(s): s.call('rlk:load')
    def reopen(s, name='a', wait=30):
        """세계를 닫았다가 다시 연다: 강제로 읽히는 청크만 남고, load 가 돌고, 조금 뒤 플레이어가 돌아온다"""
        s.leave(); s.since.clear(); s.on = set(); s.reload()
        for _ in range(wait): s.tick()
        return s.join(name)
