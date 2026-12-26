"""test_skip.py [<pack>] [<unpacked resource pack>]: 컷신의 건너뛰기 표시 (tools/build_skip.py; README 7절 게이트 8). 팩은 읽기만 한다.
장면을 흉내 내 view/skip/tick 을 틱마다 부르고, 클라이언트에 보낸 보스바(이름의 색 · 보이는지 · 차례)를 틱마다 본다. 진짜 화면은 tools/dev/client."""
import json, re, sys
from pathlib import Path
RP = Path(sys.argv[2]) if len(sys.argv) > 2 else None
sys.argv = sys.argv[:2]
from full import *
sys.path.insert(0, str(DP / 'tools'))
import build_skip as B
OK = []; FN = DP / 'data/rlk/function'
def ck(n, ok, i=''): OK.append(bool(ok)); print('ok  ' if ok else 'FAIL', n, i)
def code(f): return [l for l in (FN / (f + '.mcfunction')).read_text(encoding='utf-8').split('\n') if l.strip() and l[0] != '#']

# ---------------------------------------------------------------- 정적
want = {k: '\n'.join(v) + '\n' for k, v in B.functions().items()}
have = {p.relative_to(FN / 'view/skip').as_posix()[:-len('.mcfunction')]: p.read_text(encoding='utf-8') for p in (FN / 'view/skip').rglob('*.mcfunction')}
ck('static: view/skip/** is what the generator writes', have == want, sorted(k for k in set(have) | set(want) if have.get(k) != want.get(k))[:4])
at = lambda a: next(i for i, l in enumerate(TICK) if a in l)
ck('static: rlk:tick watches it while it is up, after the scene and the camera', at('view/skip/watch') > at('unless score #mbCam mb matches 1 as @a[tag=rlk_mb_camh]') > at('function rlk:mboss/main') and TICK[at('view/skip/watch')].startswith('execute if score #spS sk matches 1..'))
rel = code('mboss/cam/release')
ck('static: the camera\'s release takes it off, only for a player it held', rel[0].endswith('run return 0') and 'execute if score #spS sk matches 1.. run function rlk:view/skip/off' in rel)
ck('static: load prepares it after the objective sk; uninstall removes the bar and the storage', code('load').index('function rlk:view/skip/load') > code('load').index('function rlk:player/sk/load') and all(l in code('uninstall') for l in ('bossbar remove rlk:skip', *(f'data remove storage rlk:skip {k}' for k in ('hex', 'n', 'c')))))
ck('static: every path of tick, fill, full returns a number', all(code(f'view/skip/{f}')[-1].startswith('return ') for f in ('tick', 'fill', 'full')))
if RP:
    ck('resource pack: the font and the word are the generator\'s', json.loads((RP / 'assets/rlk/font/skip.json').read_text()) == B.FONT and (RP / 'assets/rlk/textures/font/skip/space.png').read_bytes() == B.png(B.TEX_W, B.TEX_H, B.word()))
    v, f = ((RP / f'assets/minecraft/shaders/core/text.{k}').read_text(encoding='utf-8') for k in ('vsh', 'fsh'))
    ck('resource pack: core/text carries the prompt\'s parts, its red byte is nobody else\'s', B.VSH_MAIN in v and B.FSH_DECL in f and B.FSH_MAIN in f and f.index(B.FSH_MAIN) < f.index('rlkTalkColor() * ColorModulator') and len(re.findall(rf'== {B.RED}\.0', v)) == 1)

# ---------------------------------------------------------------- 보스바: 클라이언트가 가진 것(보이기 시작한 차례)
class Bars(Full):
    def __init__(self, root): super().__init__(root); self.shown = {}; self.names = {}; self.sent = 0
    def cmd(self, t, ctx):
        if t[0] == 'bossbar' and t[1] == 'set' and len(t) > 4:
            if t[3] == 'visible':
                if t[4] == 'true': self.shown.setdefault(t[2], 1)
                else: self.shown.pop(t[2], None)
            elif t[3] == 'name' and t[2] == 'rlk:skip': self.names[t[2]] = ' '.join(t[4:]); self.sent += 1
        return super().cmd(t, ctx)
s, pl = setup(cls=Bars); s.pl_ = pl
for f in ('load', 'hide'): s.cache.pop(f'rlk:view/skip/{f}', None)
s.call('rlk:view/skip/load', C0)
WATCH = TICK[at('view/skip/watch')]
def S(k): return s.sc('#sp' + k, 'sk')
def look():
    """(start tick, blue byte) of what the client shows, None = nothing"""
    if 'rlk:skip' not in s.shown: return None
    m = re.search(r'color:"#(..)(..)(..)"', s.names['rlk:skip']); assert int(m[1], 16) == B.RED and 'shadow_color:0' in s.names['rlk:skip'] and B.GLYPH in s.names['rlk:skip'], s.names
    return int(m[2], 16), int(m[3], 16)
def run(keys, scene=None, other=None):
    """one tick for every sign of keys ('_' up, 'S' down). scene = the ticks in which the scene calls tick (default: all). Returns [(returned, look, gametime)]"""
    out = []
    for k, c in enumerate(keys):
        s.t += 1; pl.data['jump'] = c == 'S'; s.keys = {'j'} if c == 'S' else set(); s.setsc('#kS', 'view', int(c == 'S')); r = None          # (#kS view: player/key/tick)
        if scene is None or k in scene: s.setsc('#tR', 'tmp', -7); s.cmd(split('execute store result score #tR tmp run function rlk:view/skip/tick'), C0); r = s.sc('#tR', 'tmp')
        if other and k in other: other[k]()
        s.cmd(split(WATCH), C0); out.append((r, look(), s.t))
    return out
def blue(o): return [l and l[1] for _r, l, _t in o]
def gone(): s.call('rlk:view/skip/load', C0)
def fresh(): gone(); return run('_' * (B.IN + 2))
def steady(o):
    """a movement (all but the rest) keeps its start tick, and that is the tick in which it was sent first"""
    bad = []; last = None
    for k, (_r, l, t) in enumerate(o):
        kind = l and ('held' if 0 < l[1] < 32 else l[1])
        if kind and k and l[0] != (g if kind == last else t % B.MOD): bad.append((t, l))
        last = kind; g = l and l[0]
    return not bad, bad[:3]
IN, HOLD, BACK, FULL, OUT = B.IN, B.HOLD, B.BACK, B.FULL, B.OUT

gone(); o = run('_' * 30)
ck('it comes in for its ticks, then rests', blue(o) == [96] * IN + [0] * (30 - IN) and not any(r for r, *_ in o), blue(o)[:10])
n = s.sent; run('_' * 40); ck('at rest nothing is sent', s.sent == n)
fresh(); o = run('S' * 40)
ck(f'held: {HOLD} ticks down fill the circle, 1 is returned in that tick only', [r for r, *_ in o][:HOLD] == [0] * (HOLD - 1) + [1] and blue(o)[:HOLD] == [*range(1, HOLD), 64], [r for r, *_ in o][:HOLD + 1])
ck('the movements carry the tick they began in', steady(o)[0], steady(o)[1])
ck('the scene goes on calling: it comes in again, and the key still held counts nothing', blue(o)[HOLD - 1:] == [64] + [96] * IN + [0] * (40 - HOLD - IN) and sum(r for r, *_ in o) == 1, blue(o)[HOLD - 1:])
o = run('_' + 'S' * HOLD); ck('let go and held again: counts', [r for r, *_ in o] == [0] * HOLD + [1])
fresh(); o = run('S' * HOLD + 'S' * 10, scene=range(HOLD)); ck('the scene ends with the skip: the flash runs out, then the bar is gone', blue(o)[HOLD - 1:] == [64] * FULL + [None] * (11 - FULL), blue(o)[HOLD - 1:])
gone(); o = run('S' * 60 + '__' + 'S' * HOLD); ck('the key already down at the start of the scene: counts only after it was up once', [k for k, (r, *_) in enumerate(o) if r] == [61 + HOLD] and blue(o)[IN:62] == [0] * (62 - IN))
gone(); o = run('__' + 'S' * 40); ck('pressed while it comes in, in the scene\'s second tick already: counted from there', blue(o)[:4] == [96] * 2 + [1, 2] and [k for k, (r, *_) in enumerate(o) if r] == [1 + HOLD] and steady(o)[0], blue(o)[:IN + 3])
bad = []
for c in (1, 2, 9, 10, HOLD - 1):
    fresh(); o = run('S' * c + '_' * 12); b = blue(o)
    if b != [*range(1, c + 1), *[32 + c] * BACK, *[0] * (12 - BACK)] or any(r for r, *_ in o) or not steady(o)[0]: bad.append((c, b))
ck('let go after 1, 2, 9, 10, 19 ticks: runs back, rests, nothing is returned', not bad, bad[:2])
fresh(); o = run('S' * 10 + '_' + 'S' * 30); b = blue(o); ck('let go and pressed again at once: it runs back first, then counts from the start', b[10:10 + BACK] == [42] * BACK and b[10 + BACK] == 1 and [k for k, (r, *_) in enumerate(o) if r] == [10 + BACK + HOLD - 1], b[8:18])
fresh(); o = run('S_' * 40); ck('tapped quickly for 80 ticks: never full', not any(r for r, *_ in o))
bad = []
for name, keys, first in (('at rest', '_' * 10, 160), ('held', 'S' * 10, 170), ('running back', '_' * 5 + 'SSS__', None), ('coming in', '', None)):
    if name == 'coming in': gone(); run('_' * 3); o = run('_' * 12, scene=())
    else: fresh(); run(keys); o = run('_' * 12, scene=())
    b = blue(o); k = b.index(None) if None in b else 99
    if name == 'coming in': good = b == [None] * 12
    elif name == 'running back': good = b[:BACK - 2] == [35] * (BACK - 2) and b[BACK - 2:] == [160] * OUT + [None] * (12 - OUT - BACK + 2)
    else: good = b == [first] * OUT + [None] * (12 - OUT)
    if not good or not steady(o)[0]: bad.append((name, b))
ck('the scene stops calling (its last ticks, a pause): it fades and the bar is gone', not bad, bad[:2])
bad = []
for name, keys in (('nothing', None), ('coming in', '__'), ('at rest', '_' * 12), ('held', '_' * 10 + 'S' * 9), ('running back', '_' * 10 + 'SSS__'), ('going out', '_' * 10 + '..')):
    gone()
    if keys: run(keys.replace('.', '_'), scene=[k for k, c in enumerate(keys) if c != '.'])
    n = s.sent; s.call('rlk:view/skip/off', C0); s.call('rlk:view/skip/off', C0)
    if look() or S('S') != 0 or s.sent != n: bad.append((name, look(), S('S')))
    o = run('_' * 3, scene=())
    if any(blue(o)): bad.append((name, blue(o)))
ck('off at any time: gone in that tick, and again: nothing', not bad, bad[:3])
fresh(); run('S' * HOLD); s.call('rlk:view/skip/off', C0); o = run('_' * 10, scene=()); ck('off just after the skip: the closing flash runs out by itself', blue(o) == [64] * (FULL - 1) + [None] * (11 - FULL), blue(o))
bad = []
for name, keys in (('coming in', '__'), ('at rest', '_' * 12), ('held', '_' * 10 + 'S' * 9), ('full', '_' * 10 + 'S' * HOLD)):
    gone(); run(keys); s.call('rlk:view/skip/load', C0); a = look(); o = run('S' * 30)
    if a or blue(o)[0] != 96 or any(r for r, *_ in o): bad.append((name, a, blue(o)))
ck('/reload under it: gone; the scene shows it again and the held key does not count', not bad, bad[:2])
gone(); s.storage.pop('rlk:skip'); o = run('__' + 'S' * HOLD); ck('without its storage (load was never run): prepared by itself', blue(o) == [96] * 2 + [*range(1, HOLD), 64] and o[-1][0] == 1, blue(o)[:4])
bad = []
for g in (235, 238, 239, 240, 241, 475):
    s.t = g + 24000 * 3 - IN - 2; o = fresh() + run('S' * 10 + '_' * 8 + 'S' * 25)
    if sum(r for r, *_ in o) != 1 or not steady(o)[0]: bad.append((g, steady(o)))
ck('over the wrap of the clock in the green byte', not bad, bad[:2])
BOSS = ['rlk:mboss', 'rlk:mboss_state', 'rlk:mboss_sub']
gone(); s.call('rlk:mboss/bars_hide', C0); fresh(); s.call('rlk:mboss/bars_show', C0); a = list(s.shown); s.call('rlk:mboss/bars_hide', C0); gone(); s.call('rlk:mboss/bars_show', C0); b = list(s.shown); fresh(); c = list(s.shown)
ck('the boss\'s bars come on under it, without it, before it: it is always the last bar', a == c == BOSS + ['rlk:skip'] and b == BOSS, (a, b, c))
ck('no command of the simulated ticks failed', not s.errors, list(s.errors.items())[:4])
print(f'test_skip: {sum(OK)}/{len(OK)}'); sys.exit(sum(OK) != len(OK))
