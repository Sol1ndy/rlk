"""test_room.py [<pack>] [<풀어 둔 리소스팩>] [-v]: 설정(rlk:settings)의 채팅 메뉴와 스킨을 고르는 흰 방(settings/room/**; README 11.10). 몇 초. 틱마다 팩의 함수를 그대로 돌린다: 들어가기 ·
누르고 있기(신호가 비는 틱 포함) · 돌리기와 놓은 뒤 · 넘기기 · 고르기 · 나가기 · 밖에서 끊기는 모든 길. 고른 스킨으로 아바타의 리그와 컷신의 배우가 서는지, 리소스팩을 주면 스킨마다의
파일이 다 있는지도 본다. 클라이언트가 보내는 것(시선 · 방벽을 누르기 시작했다는 신호)은 tick() 의 인자다. 그림은 보지 않는다."""
import sys, math, re, json, copy
from pathlib import Path
sys.dont_write_bytecode = True
A = [a for a in sys.argv[1:] if a != '-v']; PACK = Path(A[0] if A else '.').resolve(); RP = Path(A[1]).resolve() if len(A) > 1 else None
sys.path[:0] = [str(PACK / 'tools/dev/sim/hr/tests/lib'), str(PACK / 'tools')]
from mcsim import Sim, Ent, Ctx, split, Return
import build_fade as fade
# one degree of gaze: how far the pointer goes (units: 540 = half the picture's height), how far she turns while she is held (degrees)
UNITS = fade.PTR_PER_DEG / fade.UNIT
TURN = int(re.search(r'#wdK tmp (\d+)', (PACK / 'data/rlk/function/settings/room/enter.mcfunction').read_text(encoding='utf-8'))[1]) / 10
C0 = Ctx(None, (0, 0, 0), (0, 0))
SKIP = ('rlk:player/death/room_build', 'rlk:player/dodge/cut', 'rlk:view/post/clear', 'rlk:view/stop_h', 'rlk:view/input_stale', 'rlk:view/new', 'rlk:flow/fc_set', 'rlk:diff/set', 'rlk:char/select', 'rlk:view/ride_tick', 'rlk:char/motion/turn/off', 'rlk:char/motion/ride/on', 'rlk:char/cine/hide')
class Room(Sim):
    def __init__(s, hold=True, gm='adventure'):
        super().__init__(str(PACK / 'data/rlk/function')); s.log = []; s.calls = {}; s.hold = hold; s.unknown = {}; s.loadedret = True
        s.pl = Ent('player', (900.5, 203.8, 20.5), (33.0, 21.0), ('player',)); s.av = Ent('mannequin', (900.5, 202.0, 20.5), (33.0, 0.0), ('rlk_av', 'rlk_body', 'rlk_view')); aim = Ent('marker', (900, 202, 30), (0, 0), ('rlk_aim', 'rlk_view')); s.ents = [s.pl, s.av, aim]; s.pl.data['gm'] = gm
        s.storage['rlk:config'] = {'installed': 1}
        for k, v in (('#10', 10), ('#2', 2), ('#4', 4), ('#100', 100), ('#st3', 3), ('#1000', 1000), ('#wdOn', 0)): s.setsc(k, 'tmp', v)
        for k, v in (('dead', 0), ('dthP', 0), ('dthT', 0), ('devMode', 0), ('hudHold', 0), ('vBig', 0), ('curHealth', 200), ('maxHealth', 268), ('rlkLeave', 0), ('hpDth', 0), ('hpDmg', 0), ('hpOk', 1), ('ttlT', 0)): s.setsc(s.me, k, v)
        s.setsc('#skin', 'opt', 1); s.setsc('#lv', 'opt', 1); s.setsc('#fieldBuilt', 'field', 1); s.setsc('#flPl', 'fl', 1)
    @property
    def me(s): return ('e', s.pl.id)
    def P(s, k): return s.sc(s.me, k)
    def T(s, k): return s.sc(k, 'tmp')
    def ctx(s): return Ctx(s.pl, tuple(s.pl.pos), tuple(s.pl.rot))
    def call(s, fid, ctx, macro=None):
        s.calls[fid] = s.calls.get(fid, 0) + 1
        if fid in SKIP: s.log.append((fid, macro)); return 1
        if fid == 'rlk:settings/room/item' and not s.hold: return 0
        return super().call(fid, ctx, macro)
    def select(s, sel, ctx):
        if sel[0] != '@': return [e for e in s.ents if e.alive and [x & 0xffffffff for x in e.data.get('UUID', ())] == [int(sel.replace('-', '')[i:i + 8], 16) for i in (0, 8, 16, 24)]]
        g = re.search(r',?gamemode=(!?)(\w+)', sel); r = super().select(sel.replace(g[0], '') .replace('[]', '') if g else sel, ctx)
        return r if not g else [e for e in r if (e.data.get('gm') == g[2]) != (g[1] == '!')]
    def nbt(s, t):
        t = re.sub(r'(?<=[{,])\s*([A-Za-z_][A-Za-z0-9_]*)\s*:', r'"\1":', t); t = re.sub(r'(-?\d+(?:\.\d+)?(?:[eE]-?\d+)?)[bBsSlLfFdD](?=[,\]}]|$)', r'\1', t); return json.loads(t.replace('[I;', '['))
    def cmd(s, t, ctx):
        c = t[0]
        if t[:3] == ['scoreboard', 'players', 'enable'] or t[:2] == ['scoreboard', 'objectives']: s.log.append(tuple(t)); return 1
        if c == 'summon':
            super().cmd(t, ctx); e = s.ents[-1]; n = s.nbt(t[5]) if len(t) > 5 else {}; n.pop('Tags', None); e.data.update(n); return 1
        if c == 'data' and t[1] == 'merge' and t[2] == 'entity':
            es = s.select(t[3], ctx) if t[3] != '@s' else [ctx.ex]
            if len(es) != 1: raise RuntimeError('data merge entity needs one: %s has %d' % (t[3], len(es)))
            def mg(a, b):
                for k, v in b.items():
                    if isinstance(v, dict) and isinstance(a.get(k), dict) and k not in ('left_rotation', 'right_rotation'): mg(a[k], v)
                    else: a[k] = copy.deepcopy(v)
            mg(es[0].data, s.nbt(t[4])); return 1
        if c == 'data' and t[1:3] == ['modify', 'storage'] and t[5] == 'merge': st = s.storage.setdefault(t[3], {}).setdefault(t[4], {}); st.update(s.nbt(t[7])); return 1
        if c == 'data' and t[1:3] == ['get', 'entity']:
            e = (s.select(t[3], ctx) if t[3] != '@s' else [ctx.ex])[0]; m = re.match(r'(Pos|Rotation)\[(\d)\]', t[4]); return math.floor((e.pos if m[1] == 'Pos' else e.rot)[int(m[2])] * float(t[5]))
        if c == 'data' and t[1:3] == ['remove', 'entity']: ctx.ex.data.pop(t[4], None); return 1
        if c == 'gamemode':
            es = s.select(t[2], ctx) if t[2] != '@s' else [ctx.ex]
            for e in es: e.data['gm'] = t[1]
            return len(es)
        if c == 'rotate': (s.select(t[1], ctx) if t[1] != '@s' else [ctx.ex])[0].rot = [float(t[2]), float(t[3])]; return 1
        if c == 'ride':
            e = ctx.ex
            if t[2] == 'mount': e.data['veh'] = s.select(t[3], ctx)[0]
            else: e.data.pop('veh', None)
            return 1
        if c in ('title', 'playsound', 'item', 'effect', 'attribute', 'clear', 'tellraw', 'gamerule', 'fill', 'setblock', 'trigger', 'forceload', 'team'): s.log.append(tuple(t)); return 1
        r = super().cmd(t, ctx)
        if s.ignored: s.unknown.update({str(t)[:90]: 1}); s.ignored = {}
        return r
    def execute(s, t, ctx):
        t = list(t)
        for j in range(len(t)):
            if t[j] == 'run': break
            if j and ((t[j] in ('if', 'unless') and (t[j + 1] in ('items', 'predicate', 'loaded', 'dimension') or t[j + 1:j + 3] == ['data', 'entity'])) or t[j] == 'on'): return s.execute(t[:j] + ['run', 'execute'] + t[j:], ctx)
        if t[0] == 'on':
            v = ctx.ex.data.get('veh') if t[1] == 'vehicle' else None
            return s.execute(t[2:], ctx.copy(ex=v)) if v is not None and v.alive else 0
        if t[0] in ('if', 'unless') and t[1:3] == ['data', 'entity']:
            ok = t[4] in ctx.ex.data; return 0 if ok == (t[0] == 'unless') else (s.execute(t[5:], ctx) if len(t) > 5 else 1)
        if t[0] in ('if', 'unless') and t[1] in ('predicate', 'dimension', 'loaded'):
            ok, n = {'predicate': (False, 3), 'dimension': (True, 3), 'loaded': (s.loadedret, 5)}[t[1]]
            if t[1] == 'loaded' and t[2:5] == ['120', '195', '3']: ok = True
            return 0 if ok == (t[0] == 'unless') else (s.execute(t[n:], ctx) if len(t) > n else 1)
        return super().execute(t, ctx)
    # ---- a tick of the game: the client's packets, then rlk:tick's lines for the settings
    def tick(s, dx=0., dy=0., start=False):
        s.pl.rot = [(s.pl.rot[0] + dx + 180) % 360 - 180, max(-90., min(90., s.pl.rot[1] + dy))]
        if start: s.call('rlk:settings/room/hit', s.ctx())
        if (s.P('rlkSet') or 0) >= 1: s.call('rlk:settings/click', s.ctx())
        if (s.T('#setQ') or 0) >= 1: s.call('rlk:settings/quiet', C0)
        if (s.T('#wdOn') or 0) >= 1: s.call('rlk:settings/room/tick', s.ctx())
    def fig(s, t):
        e = [e for e in s.ents if 'rlk_wd_' + t in e.tags]; assert len(e) == 1, (t, len(e)); tr = e[0].data['transformation']
        return e[0].data['item']['components']['minecraft:item_model'].split('/')[1], tuple(round(v, 3) for v in tr['translation'][:2]), tr['scale'][0], round(math.degrees(tr['right_rotation']['angle']), 2), round(math.degrees(tr['left_rotation']['angle']), 2)
    def saw(s): v = s.T('#wdSay'); r, g = v >> 16, v >> 8 & 255; return dict(name=r & 3, plate=r >> 2 & 3, worn=r >> 4 & 1, word=r >> 5, x=g & 3, left=g >> 2 & 3, right=g >> 4 & 3)
    def to(s, X, Y):
        """the pointer to X Y (units from the middle of the picture: right, down) in one tick"""
        s.tick(X / UNITS - s.T('#ptX') / 100, Y / UNITS - s.T('#ptY') / 100)
def enter(**k):
    s = Room(**k); s.call('rlk:settings', C0); s.setsc(s.me, 'rlkSet', 10); s.tick(); assert s.P('dthP') == 5, s.P('dthP')
    n = 0
    while s.P('dthP') != 6: s.tick(); n += 1; assert n < 40
    s.n_enter = n
    for _ in range(18): s.tick()
    return s
if __name__ == '__main__':
    ok = bad = 0
    def ck(name, c, *info):
        global ok, bad; ok += bool(c); bad += not c; print(('ok  ' if c else 'FAIL ') + name, *(info if not c or '-v' in sys.argv else ()))
    # the menu
    s = Room(); s.call('rlk:settings', C0); t = [x for x in s.log if x[0] == 'tellraw']; ck('menu: two lines, the first can be clicked', len(t) == 2 and 'rlkSet set 10' in t[0][2] and t[1][2].count('click_event') == 5, len(t))
    ck('the levels from the easiest to the hardest', re.findall(r'text:"([^"]+)"', re.sub(r'hover_event:\{action:"show_text",value:\{[^{}]*\}\}', '', t[1][2]))[-9::2] == ['간고등어', '쉬움', '보통', '어려움', '극한'], t[1][2])
    ck('the present level is the red one', re.search(r'text:"보통",color:"#E0483D"', t[1][2]) and t[1][2].count('#E0483D') == 1)
    # the shader leaves these lines out in the white room: it knows them by their colours, and by the colours the game makes for their shadows
    # (what a line shows under the pointer is a box of its own over the open chat: it is not one of them, and must not have their colours)
    HOV = r'hover_event:\{action:"show_text",value:\{[^{}]*\}\}'
    cols = lambda: {c for x in s.log if x[0] == 'tellraw' for c in re.findall(r'color:"([^"]+)"', re.sub(HOV, '', x[2]))}; used = cols()
    hov = {c for x in s.log if x[0] == 'tellraw' for h in re.findall(HOV, x[2]) for c in re.findall(r'color:"([^"]+)"', h)}; ck('the text under the pointer has a colour the lines do not have', len(hov) == 1 and not hov & used, hov, used)
    glsl = (PACK / 'tools/build_player_hud.py').read_text(encoding='utf-8'); say = lambda v: 'vec3(%s)' % ', '.join('%d.0' % x for x in (v if len(set(v)) > 1 else v[:1]))
    rgb = [tuple(bytes.fromhex(c[1:])) for c in used]; ck('the white room: the shader knows the colours of the lines and of their shadows', len(rgb) == 4 and all('rlk == ' + say(v) in glsl and 'rlk == ' + say([x // 4 for x in v]) in glsl for v in rgb), used)
    s.setsc(s.me, 'dead', 1); s.log.clear(); s.call('rlk:settings', C0); t = [x for x in s.log if x[0] == 'tellraw']; ck('refused: grey and no click', '#55565C' in t[0][2] and 'click_event' not in t[0][2])
    # the death screen is the same box: what is printed there must not have a colour the shader hides, nor a shadow of one
    hidden = lambda c: any('rlk == ' + say(v) in glsl for v in (tuple(bytes.fromhex(c[1:])), [x // 4 for x in bytes.fromhex(c[1:])]))
    for p in (1, 2, 3):
        for lv in range(5):
            s.setsc(s.me, 'dthP', p); s.log.clear(); s.setsc(s.me, 'rlkSet', 0); s.call('rlk:settings', C0); a = cols(); s.log.clear(); s.setsc(s.me, 'rlkSet', lv + 1); s.call('rlk:settings/click', s.ctx()); b = cols()
            ck(f'the death screen (step {p}): the lines, and the one after a click on level {lv}, are drawn', len(a) == 4 and len(b) == 4 and not any(map(hidden, a | b)) and ('rlk:diff/set', {'n': lv}) in s.log, a, b)
    s.setsc(s.me, 'dthP', 0); s.setsc('#lv', 'opt', 1)
    s.setsc(s.me, 'dead', 0); s.log.clear(); s.setsc(s.me, 'rlkSet', 4); s.tick(); ck('level 극한 → diff/set 3, one line again', ('rlk:diff/set', {'n': 3}) in s.log and sum(x[0] == 'tellraw' for x in s.log) == 1 and s.P('rlkSet') == 0, [x for x in s.log][:3])
    n = 0
    while s.T('#setQ') > 0: s.tick(); n += 1
    ck('the answers of commands come back after 60 s', n in (1199, 1200) and ('gamerule', 'send_command_feedback', 'true') in s.log, n)
    # in and out
    s = enter(); ck('entered', s.P('dthP') == 6 and s.P('dead') == 1 and s.n_enter in (12, 13), 'white ticks', s.n_enter, 'at', s.pl.pos, 'gaze', s.pl.rot); 
    ck('three figures', (s.fig('c')[0], s.fig('r')[0], s.fig('l')[0]) == ('rapi', '2b', 'eve')); ck('return place kept', s.storage['rlk:skin']['ret'] == {'x': 900.5, 'y': 202.0, 'z': 20.5, 'yaw': 33.0, 'pitch': 21.0}, s.storage['rlk:skin']['ret'])
    # grab and turn, no gaps: once round
    def drag(s, per, n, gaps=()):
        """hold and turn her per degrees a tick for n ticks; gaps = the ticks without a START"""
        y = []
        s.tick(0, 0, True)
        for i in range(n): s.tick(per / TURN, 0, i not in gaps); y.append(s.T('#wdYaw'))
        return y
    s = enter(); a = s.T('#wdYaw'); y = drag(s, 18., 20); tot = sum((b - c + 18000) % 36000 - 18000 for b, c in zip(y, [a] + y)); ck('once round', abs(tot - 36000) <= 40, tot, 'tick by tick', y[:5]); ck('lit while held', s.T('#ptLit') == 2)
    v = s.T('#wdVy'); q = []
    for i in range(30): s.tick(); q.append(s.T('#wdYaw'))
    d = [(b - c + 18000) % 36000 - 18000 for b, c in zip(q, [y[-1]] + q)]; ck('let go: runs out', d[-1] == 0 and s.T('#wdG') == 0, 'speed', v, 'per tick', d, 'sum', sum(d) / 100)
    # a stop before letting go: no inertia
    s = enter(); drag(s, 14.4, 10); [s.tick(0, 0, True) for _ in range(6)]; z = s.T('#wdYaw'); [s.tick() for _ in range(20)]; ck('stopped, then let go: it stays', abs(s.T('#wdYaw') - z) <= 60, s.T('#wdYaw') - z)
    # gaps while holding
    for gaps in ((3,), (3, 7, 11), (3, 4, 9, 10), (2, 5, 8, 11, 14, 17)):
        s = enter(); a = s.T('#wdYaw'); y = drag(s, 10.8, 20, gaps); tot = sum((b - c + 18000) % 36000 - 18000 for b, c in zip(y, [a] + y)); s.tick(0, 0, True); tot += (s.T('#wdYaw') - y[-1] + 18000) % 36000 - 18000; ck('gaps %s: still held, nothing lost' % (gaps,), s.T('#wdG') == 1 and abs(tot - 21600) <= 40, tot, 'per tick', [(b - c + 18000) % 36000 - 18000 for b, c in zip(y, [a] + y)])
    # let go in the middle of a flick, the hand goes on to a button
    s = enter(); y = drag(s, 21.6, 8); [s.tick(72 / TURN, 36 / TURN) for _ in range(3)]; z = s.T('#wdYaw'); ck('let go in a flick: the hand after it does not turn her', s.T('#wdG') == 2, 'speed', s.T('#wdVy'), 'moved in the three ticks', (z - y[-1] + 18000) % 36000 - 18000)
    # up and down
    s = enter(); [s.tick(0, 0, True) for _ in range(2)]; [s.tick(0, 10.8 / TURN, True) for _ in range(12)]; ck('from above: 85 at most', s.fig('c')[4] == 85.0, s.fig('c')); [s.tick(0, -14.4 / TURN, True) for _ in range(20)]; ck('from below: -85', s.fig('c')[4] == -85.0, s.fig('c'))
    # the wrap of the gaze
    s = enter(); y = drag(s, 144., 30); ck('fast and far: no jump', all(abs((b - c + 18000) % 36000 - 18000) <= 15000 for b, c in zip(y, y[1:])), y[:6])
    s = enter(); s.to(233, 0); s.tick(); s.tick(10.8 / TURN, 0, True); [s.tick(43.2 / TURN, 0, True) for _ in range(5)]; ck('grabbed at her edge and flung outwards: a turn, not a slide', s.T('#wdG') == 1 and s.T('#wdSl') == 0 and abs(s.T('#wdYaw') + 14400) <= 40, s.T('#wdYaw'))
    s = enter(); s.tick(0, 0, True); s.tick(420 / UNITS, 0, True); [s.tick() for _ in range(3)]; ck('a slow client: the click comes before the gaze lands on the arrow: a slide', s.T('#wdSl') >= 1 and s.T('#wdDir') == 1, s.T('#wdSl'))
    s = enter(); s.tick(0, 0, True); s.tick(0, 0, True); [s.tick() for _ in range(6)]; ck('a mere click on her does nothing', s.T('#wdSl') == 0 and s.P('dthP') == 6 and s.T('#wdYaw') == 0)
    # slides
    for d, X in ((1, 467), (-1, -467)):
        s = enter(); s.to(X, 0); s.tick(); s.tick(0, 0, True); k = [(s.fig('c')[0], s.fig('c')[1], s.saw()['name'], s.saw()['word'])]
        while s.T('#wdSl'): s.tick(); k.append((s.fig('c')[0], s.fig('c')[1], s.saw()['name'], s.saw()['word']))
        ck('slide %+d' % d, s.fig('c')[0] == ('2b' if d == 1 else 'eve') and s.fig('c')[1:] == ((0, 0), 2.2, -24.0, 6.0) and len(k) == 8, len(k), s.fig('c'), s.fig('r'), s.fig('l'), s.saw())
    s = enter(); s.to(467, 0); s.tick(); s.tick(0, 0, True); s.tick(); s.tick(); s.tick(); s.tick(); s.tick(0, 0, True); [s.tick() for _ in range(16)]; ck('a second click while it slides: one more', s.fig('c')[0] == 'eve', s.fig('c'))
    s = enter(); y = drag(s, 18., 9); [s.tick() for _ in range(20)]; s.to(467, 0); s.tick(); s.tick(0, 0, True); [s.tick() for _ in range(7)]; ck('turned, then slid away: at rest', s.fig('l')[3:] == (-34.0, 6.0), s.fig('l'))
    # pick
    s = enter(); s.to(467, 0); s.tick(); s.tick(0, 0, True); [s.tick() for _ in range(9)]; s.to(0, 429); s.tick(); s.tick(); s.tick(); ck('the plate is lit', s.saw()['plate'] == 3 and s.saw()['worn'] == 0 and s.saw()['name'] == 1, s.saw()); s.tick(0, 0, True); ck('picked 2B, leaving', s.sc('#skin', 'opt') == 2 and s.P('dthP') == 7)
    n = 0
    while s.P('dthP'): s.tick(); n += 1; assert n < 90
    ck('back where I was', s.pl.pos == [900.5, 202.0, 20.5] and s.pl.rot == [33.0, 21.0] and s.P('dead') == 0 and s.T('#wdOn') == 0 and not [e for e in s.ents if e.tags & {'rlk_wd', 'rlk_dth'}] and 'rlk_body' in s.av.tags, 'after', n, 'health', s.P('curHealth'), s.pl.pos, s.pl.rot)
    # the cross; the click before its gaze
    s = enter(); s.tick(0, 0, True); s.to(877, -467); [s.tick() for _ in range(3)]; ck('clicked, the gaze comes a tick later: leaves', s.P('dthP') == 7 and s.sc('#skin', 'opt') == 1)
    # held from outside
    s = Room(); s.setsc(s.me, 'rlkSet', 10); [s.tick(0, 0, True) for _ in range(40)]; ck('held since before the room: nothing is pressed', s.P('dthP') == 6 and s.T('#wdG') == 0)
    # fallback
    s = enter(hold=False); ck('fallback: an interaction', any('rlk_wd_int' in e.tags for e in s.ents))
    def click(s): next(e for e in s.ents if 'rlk_wd_int' in e.tags).data['attack'] = 1
    click(s); s.tick(); [s.tick(10.8 / TURN) for _ in range(10)]; ck('fallback: one click takes her, she turns', s.T('#wdG') == 1 and abs(s.T('#wdYaw') - 10800) <= 40, s.T('#wdYaw')); click(s); s.tick(0.); z = s.T('#wdYaw'); [s.tick(10.8 / TURN) for _ in range(30)]; ck('fallback: another click lets go', s.T('#wdG') == 0 and s.T('#wdVy') == 0, (s.T('#wdYaw') - z) / 100); s.to(467, 0); s.tick(); click(s); s.tick(); [s.tick() for _ in range(9)]; ck('fallback: the arrow', s.fig('c')[0] == '2b', s.fig('c'))
    # the ways out
    for nm, f in (('reload', lambda s: s.setsc('#wdOn', 'tmp', 2)), ('reconnect', lambda s: s.setsc(s.me, 'rlkLeave', 1)), ('rlk:fix', lambda s: s.setsc(s.me, 'dead', 0)), ('/tp away', lambda s: setattr(s.pl, 'pos', [10., 70., 10.]))):
        for gm in ('adventure', 'creative'):
            s = enter(gm=gm); f(s); s.tick(); home = [900.5, 202.0, 20.5] if 'tp' not in nm else [10., 70., 10.]
            ck(f'{nm} ({gm})', s.pl.pos == home and s.av.pos == home and s.P('dthP') == 0 and s.P('dead') == 0 and s.pl.data['gm'] == gm and s.T('#wdOn') == 0 and not [e for e in s.ents if e.tags & {'rlk_wd', 'rlk_dth'}], s.pl.pos)
    s = enter(); s.setsc(s.me, 'hpDth', 1); s.call('rlk:settings/room/hp', s.ctx()); ck('/kill: the vanilla way', s.P('dead') == 1 and s.P('dthP') == 0 and s.T('#wdOn') == 0)
    s = enter(); s.loadedret = False; s.call('rlk:settings/room/back', s.ctx()); n = 0
    while s.P('dthP'): s.tick(); n += 1; assert n < 200
    ck('the chunk does not come: 3.6 s at most', n <= 73, n)
    for v in (1, 2, 3, 4, 5, 10):
        s = enter(); s.log.clear(); lv = s.sc('#lv', 'opt'); s.setsc(s.me, 'rlkSet', v); s.tick(); ck(f'in the room a click on a line of the chat (which is not drawn) does nothing: {v}', s.P('dthP') == 6 and s.P('rlkSet') == 0 and s.sc('#lv', 'opt') == lv and not [x for x in s.log if x[0] == 'tellraw'])
    s = enter(); s.log.clear(); s.call('rlk:settings', C0); ck('rlk:settings in the room: leaves as the cross does', s.P('dthP') == 7 and s.sc('#skin', 'opt') == 1 and not [x for x in s.log if x[0] == 'tellraw'])
    s = Room(); s.setsc(s.me, 'rlkSet', 10); s.tick(); [s.tick() for _ in range(5)]; s.setsc('#flZs', 'fl', 1); [s.tick() for _ in range(12)]
    ck('a fight begins while the screen turns white: only the screen clears', s.pl.pos == [900.5, 203.8, 20.5] and s.P('dthP') == 0 and s.P('dead') == 0 and s.T('#wdOn') == 0 and ('title', '@s', 'times', '0', '0', '10') in s.log, s.P('dthP'), s.pl.pos)
    for what, k, o, v in (('a boss fight', '#mbLive', 'mb', 1), ('a scene', '#spWait', 'mb', 1), ('a skill', '#id', 'sk', 2), ('knocked down', '#kd', 'sk', 1), ('the map is being built', '#fieldBuilt', 'field', 0), ('cleared', '#flCl', 'fl', 1)):
        s = Room(); s.setsc(k, o, v); s.setsc(s.me, 'rlkSet', 10); s.tick(); t = [x for x in s.log if x[0] == 'tellraw']; ck(f'refused: {what}', s.P('dthP') == 0 and len(t) == 2 and '#55565C' in t[0][2] and 'click_event' not in t[0][2])
    s = Room(); s.setsc(s.me, 'rlkSet', 10); s.tick()
    while s.P('dthP') != 6: s.tick()
    seen = []
    for _ in range(60): before = copy.deepcopy([e.data for e in s.ents if 'rlk_wd_c' in e.tags or 'rlk_wd_bg' in e.tags]); s.tick(); seen.append(before == [e.data for e in s.ents if 'rlk_wd_c' in e.tags or 'rlk_wd_bg' in e.tags])
    ck('nothing is written while nothing moves', all(seen[20:]), seen)
    # the skins themselves: the avatar's rig, the actor of the scenes, the files
    SK = json.loads((PACK / 'tools/player_motion/cine/skin/skins.json').read_text(encoding='utf-8')); part = ['body', 'head', *(a + b for a in ('left_', 'right_') for b in ('arm', 'forearm', 'leg', 'shin'))]
    parts = lambda x: part + (['hair1', 'hair2', 'hair3'] if x.get('hair') else [])                  # the ponytail
    ck('the ponytail: 이브 alone', [x['name'] for x in SK if x.get('hair')] == ['이브'])
    ck('the skins: 1 라피 · 2 2B · 3 이브', [(x['n'], x['name']) for x in SK] == [(1, '라피'), (2, '2B'), (3, '이브')])
    def models(s, tag): return sorted(e.data['item']['components']['minecraft:item_model'] for e in s.ents if e.alive and tag in e.tags and e.etype == 'item_display')
    s = Room()
    for x in [*SK, SK[0]]:
        s.setsc('#skin', 'opt', x['n']); s.call('rlk:char/load_cur', s.ctx()); want = [f'rlk:player_motion/{x["k"]}/{p}' for p in parts(x)]
        s.call('rlk:char/motion/spawn', s.ctx()); m = models(s, 'rlk_pm'); ck(f'{x["name"]}: the rig of the avatar', [a for a in m if '/weapons/' not in a] == sorted(want) and len(m) == len(want) + 1, m)
        s.call('rlk:char/cine/spawn', s.ctx()); m = models(s, 'rlk_cine_part'); n = sorted(id(e) for e in s.ents if e.alive and 'rlk_cine_part' in e.tags); ck(f'{x["name"]}: the actor of the scenes', [a for a in m if '/weapons/' not in a] == sorted(want) and len(m) == len(want) + 1, m)
        s.call('rlk:char/cine/spawn', s.ctx()); ck(f'{x["name"]}: called again it is the same actor', n == sorted(id(e) for e in s.ents if e.alive and 'rlk_cine_part' in e.tags))
    ck('nothing of the old skin in data/', not [f for f in (PACK / 'data').rglob('*') if f.is_file() and ('lumine' in f.name.lower() or re.search(rb'lumine|\xeb\xa3\xa8\xeb\xaf\xb8\xeb\x84\xa4', f.read_bytes(), re.I))])
    if RP:
        a = {x.get('resource') for x in json.loads((RP / 'assets/minecraft/atlases/items.json').read_text(encoding='utf-8'))['sources']}
        for x in SK:
            k = x['k']; f = [RP / f'assets/rlk/{d}/player_motion/{k}/{p}.json' for d in ('items', 'models/item') for p in parts(x)] + [RP / f'assets/rlk/items/player_motion/{k}/figure.json', RP / f'assets/rlk/textures/skin/{k}.png']
            ck(f'{x["name"]}: its files', all(p.is_file() for p in f) and f'rlk:skin/{k}' in a, [str(p) for p in f if not p.is_file()])
        ck('nothing of the old skin in the resource pack', not [p for p in RP.rglob('*') if 'lumine' in str(p.relative_to(RP)).lower()] and not [p for p in RP.rglob('*.json') if b'lumine' in p.read_bytes()])
    ck('no command the engine does not know', not s.unknown, s.unknown); print(f'{ok}/{ok + bad}'); sys.exit(bool(bad))
