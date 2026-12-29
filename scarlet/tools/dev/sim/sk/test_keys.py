"""test_keys.py [<pack> [learn new old heal space alt hits once chain mash stop walk scenes cost]]: 키의 층(player/key/**)과 F 의 막기(player/f_key: 꾹 눌러도 한 번, player/def/slow: 막는 동안의 걸음) — 키 설정 넷: C README 11.8 의 것(점프 = F, 달리기 = SPACE,
웅크리기 = 왼쪽 Alt), B 12-26b 의 것(점프 = F, 웅크리기 = SPACE, 달리기 = 왼쪽 Alt), A 그 앞의 것(점프 = SPACE, 달리기 = 왼쪽 Alt), D 점프를 SPACE 에 둔 것(달리기 = F, 웅크리기 = 왼쪽 Alt).
클라이언트가 보내는 것을 그대로 만든다(재 본 것): F 는 맞바꾸기와 이동 입력이 같은 틱이거나 한 틱 차이로 오고, 이동 입력은 뗄 때까지 이어진다. 한 틱보다 짧게 누르면 맞바꾸기만 온다. 누르고 있으면 운영체제가
맞바꾸기를 되풀이하고(처음 5 ~ 20틱 뒤, 그 뒤 초당 30번), 다른 키를 누르면 그친다. 왼쪽 Alt 는 그 입력과 함께 한 틱 뒤에 단축 바 슬롯 2 를 고른다. 뒤에 붙인 이름의 부분만 돈다(서로 기대지 않는다; hits 와 chain 은 lv0 ~ lv4 로 난이도를 고른다). 팩은 읽기만 한다. 아바타가 없는 세계라(full.py) 동작은 클립의 번호와 길이만 흉내 낸다."""
import random, re, time
from full import *
T0 = time.process_time(); OK = []; FN = DP / 'data/rlk/function'; PARTS = sys.argv[2:] or ['learn', 'new', 'old', 'heal', 'space', 'alt', 'hits', 'once', 'chain', 'mash', 'stop', 'walk', 'scenes', 'cost']
def ck(n, ok, i=''): OK.append(bool(ok)); print('ok  ' if ok else 'FAIL', n, i if not ok else '', flush=True)
s, pl = begin(); me = ('e', pl.id)
def ctx(): return Ctx(pl, tuple(pl.pos), tuple(pl.rot))
def V(h, v=None): return s.sc(h, 'view') if v is None else s.setsc(h, 'view', v)
def opt(h, v=None): return s.sc(h, 'opt') if v is None else s.setsc(h, 'opt', v)
def P(o, v=None): return (s.sc(me, o) or 0) if v is None else s.setsc(me, o, v)
for l in ('player/sk/load', 'player/hud/setup'): s.call('rlk:' + l, C0)
s.call('rlk:player/hotbar/place', ctx())
for k, v in (('#4', 4), ('#10', 10), ('#neg1', -1), ('#100', 100), ('#1000', 1000)): s.setsc(k, 'tmp', v)
H.hold(s, True)
# 클립은 번호와 길이만(test_beat.py 와 같다): 시작하면 pmClip · pmLen · pmOut, 틱마다 pmTick. 이 세계의 몸은 플레이어다(개발자 모드로 보이는 줄은 뺀다)
for f in (FN / 'char/motion/go').glob('*.mcfunction'):
    s.cache[f'rlk:char/motion/go/{f.stem}'] = [l for l in f.read_text(encoding='utf-8').split('\n') if re.match(r'scoreboard players set @s pm(Clip|Len|Out) \d+$', l)] + ['scoreboard players set @s pmTick 0']
s.cache['rlk:char/motion/tick'] = ['execute if score @s pmClip matches 1.. run scoreboard players add @s pmTick 1', 'execute if score @s pmClip matches 1.. if score @s pmTick > @s pmLen run scoreboard players set @s pmClip 0']
s.cache['rlk:char/motion/finish'] = ['scoreboard players set @s pmClip 0', 'scoreboard players set @s pmTick 0']
FX = []; _call = s.call
def call(fid, c, macro=None):
    if re.fullmatch(r'rlk:player/def/fx/p\d', fid) or fid in ('rlk:player/f_key', 'rlk:player/def/press', 'rlk:player/kd/kip', 'rlk:view/ride_mount'): FX.append((s.t, fid[4:]))
    return _call(fid, c, macro)
s.call = call

# ---------------------------------------------------------------- 클라이언트
LAY = dict(A=('', 'j', 'p'), B=('j', 's', 'p'), C=('j', 'p', 's'), D=('p', 'j', 's'))          # 키 설정: F 에 함께 걸린 이동 입력 · SPACE 의 것 · 왼쪽 Alt 의 것
def client(n, f=(), sp=(), new=True, lag=1, first=10, step=.67, other=(), shift=(), keys=lambda k: '', alt=(), slot=1, num=(), late=1):
    """f · sp · shift · alt = [(누른 틱, 뗀 틱)]: F · SPACE · 왼쪽 Shift(닷지) · 왼쪽 Alt(버스트 키). 뗀 틱 = 누른 틱 이면 한 틱보다 짧게 누른 것. new = 키 설정(LAY; True = B, False = A), lag = 이동 입력이 맞바꾸기보다 늦는 틱,
    other = 다른 키를 누른 틱(되풀이가 그친다). slot = 처음에 고른 칸, late = 왼쪽 Alt 의 칸(2번)이 그 입력보다 늦는 틱, num = [(틱, 칸)]: 다른 키가 고른 칸"""
    fi, si, ai = LAY[{True: 'B', False: 'A'}.get(new, new)]
    size = max([n] + [b for _, b in (*f, *sp, *alt)]) + 60; swaps = [0] * size; down = [''] * size; pick = dict(num)
    for a, b in f:
        swaps[a] += 1; stop = min([b] + [o for o in other if o > a]); t = a + first
        while t < stop: swaps[int(t)] += 1; t += step
        if fi:
            for k in range(a + lag, b + lag if b > a else a): down[k] += fi
    for a, b in sp:
        for k in range(a, b): down[k] += si
    for a, b in alt:
        for k in range(a, b): down[k] += ai
        pick.setdefault(a + late, 2)
    q = {a for a, b in shift}; at = []
    for k in range(n): slot = pick.get(k, slot); at.append(slot)
    return [dict(f=swaps[k] % 2 == 1, keys=down[k] + keys(k), q=k in q, **({'ix': at[k]} if alt or num else {})) for k in range(n)]
KEYS = dict(F='#kF', Fn='#kFn', H='#kH', S='#kS', Sn='#kSn', B='#kB')
def keys_now(): return {**{k: V(h) or 0 for k, h in KEYS.items()}, 'y': opt('#kyL'), 'p': opt('#kyP')}
def key_tick(f=False, keys='', q=False, cam=False, ix=None):
    """키의 층만 도는 틱: 손을 바꾸고, 부르고, 손을 되돌린다(player/hotbar/tick 이 하는 일)"""
    s.t += 1; s.keys = set(keys); inv = pl.data['inv']; w = dict(inv)
    if f: inv['hotbar.0'], inv['weapon.offhand'] = inv.get('weapon.offhand'), inv.get('hotbar.0')
    if inv.get('hotbar.0') is None: inv.pop('hotbar.0', None)
    if inv.get('weapon.offhand') is None: inv.pop('weapon.offhand', None)
    P('dgKey', 1 if q else 0); s.call('rlk:player/key/tick', ctx())
    if q: s.setsc('#dkG', 'cb', s.t - s.sc('#dkAt', 'cb')); s.setsc('#dkAt', 'cb', s.t)          # player/def/key_ev
    if ix is not None: s.setsc('#ix', 'sk', ix)          # player/sk/input 은 키의 층 뒤에 고른 칸을 적는다
    P('dgKey', 0); inv.clear(); inv.update(w)
def fresh(ky=None, kc=0, kp='', kq=4, ls=3):
    """아무 키도 누르지 않은 채 오래 지난 때. ky · kp = 알아낸 키 설정(#kyL · #kyP; None 모름. kp 를 주지 않으면 #kyL 을 알 때는 달리기 = 버스트 키인 설정), ls = 버스트 키에 칸을 지정했는가(#layS)"""
    kp = (None if ky is None else 0) if kp == '' else kp
    for k in ('#kJp', '#kNp', '#kPp', '#kNd', '#kF', '#kH', '#kS', '#kB', '#kQ', '#kSl', '#kRn', '#kWj', '#kFe', '#kFl', '#kFn', '#kSn', '#gdA', '#inStale'): V(k, 0)
    s.setsc('#dkD', 'cb', 10)
    s.setsc('#ix', 'sk', 1); s.setsc('#lay', 'sk', 2); s.setsc('#layS', 'sk', ls); s.setsc('#rcG', 'sk', 0)
    V('#kFt', 99); V('#kWt', 99); V('#kPt', 99); V('#kOn', 0); V('#gdV', 100); s.setsc('#kdJ', 'sk', 0)
    for k, v in (('#kyL', ky), ('#kyC', kc), ('#kyM', 0), ('#kyD', 0), ('#kyP', kp), ('#kyQ', kq)): s.cmd(split(f'scoreboard players reset {k} opt' if v is None else f'scoreboard players set {k} opt {v}'), C0)
def light(seq, ky=None, kc=0, cam=False, delay=10, **k):
    """delay = 알아낸 처음 되풀이까지의 틱(#dkD; 모르면 Windows 의 기본값 10)"""
    fresh(ky, kc, **k); s.setsc('#dkD', 'cb', delay); pl.tags.discard('rlk_mb_camh')
    if cam: pl.tags.add('rlk_mb_camh'); pl.data['gm'] = 'spectator'; seq = [{**x, 'f': False} for x in seq]          # 컷신(관전 모드)에는 이동 입력만 온다
    out = []
    for x in seq: key_tick(**x); out.append(keys_now())
    pl.tags.discard('rlk_mb_camh'); pl.data['gm'] = 'adventure'; return out
def on(o, k): return [i for i, x in enumerate(o) if x[k]]
KNOW = dict(A=dict(ky=0, kp=0), B=dict(ky=1, kc=3, kp=0), C=dict(ky=1, kc=3, kp=1), D=dict(ky=2, kc=3, kp=1))          # 알아낸 뒤의 값

if 'learn' in PARTS:
    bad = {}
    for lay in 'BCD':
        for lag in (0, 1):
            for b in (1, 2, 5, 9, 40):
                o = light(client(60, [(3, 3 + b)], lag=lag, new=lay)); w = (on(o, 'Fn'), o[4]['y'], on(o, 'S'), on(o, 'B'))
                if w != ([3], 2 if lay == 'D' else 1, [], []): bad[lay, lag, b] = w
    ck('모르던 설정: 첫 F 에서 점프 = F(또는 달리기 = F)를 안다. 새로 누른 F 는 한 번, SPACE 와 버스트 키는 없다', not bad, bad)
    o = light(client(30, sp=[(3, 8)], new=False)); ck('모르던 설정: 맞바꾸기 없는 점프 입력 하나로 점프 = SPACE', o[2]['y'] is None and o[3]['y'] == 0 and on(o, 'S') == list(range(3, 8)) and not on(o, 'F'), o[:9])
    o = light(client(60, [(3, 5), (15, 17), (27, 29)], new=False)); ck('모르던 설정: 점프 입력 없는 맞바꾸기 셋이면 점프 = SPACE', o[27]['y'] is None and o[28]['y'] == 0, [x['y'] for x in o[25:30]])
    o = light(client(60, [(3, 3), (15, 17), (27, 27)])); ck('아주 짧게 누른 F 사이에 제대로 누른 것이 있으면 바뀌지 않는다', o[-1]['y'] == 1, o[-1])
    o = light(client(80, [(3, 3), (13, 13), (23, 23), (40, 44)])); ck('아주 짧은 F 셋으로 잘못 짚어도 다음 F 하나에 돌아온다', o[30]['y'] == 0 and o[41]['y'] == 1 and on(o, 'Fn') == [3, 13, 23, 40], (o[30]['y'], o[41]['y'], on(o, 'Fn')))
    pl.data['gm'] = 'spectator'; o = light([dict(keys='j')] * 5); pl.data['gm'] = 'adventure'; ck('관전 모드(맞바꾸기가 올 수 없다)의 점프 입력으로는 배우지 않는다', o[-1]['y'] is None, o[-1])
    o = light(client(20, [(3, 9)], sp=[(3, 9)], new=False), ky=0); o2 = [];  # 예전 설정에서 F 와 SPACE 를 한 틱에
    for x in client(20, sp=[(4, 8)], new=False): key_tick(**x); o2.append(opt('#kyL'))
    ck('예전 설정에서 F 와 SPACE 를 한 틱에 눌러 잘못 짚어도 다음 SPACE 하나에 돌아온다', o2[4] == 0 and o2[-1] == 0, (o[-1]['y'], o2))
if 'new' in PARTS:
    for lay in 'CBD':
        kn = KNOW[lay]; bad = {}
        for lag in (0, 1):
            for first in ((5, 7, 10, 13, 20) if lay == 'C' else (5, 10)):
                for step in ((.5, .67, 1, 1.5, 2) if lay == 'C' else (.67, 1.5)):
                    for b in (1, 2, 4, 6, 30, 70):
                        o = light(client(90, [(3, 3 + b)], lag=lag, first=first, step=step, new=lay), **kn, delay=first)
                        if on(o, 'Fn') != [3] or on(o, 'F') != list(range(3, 3 + b + lag)) or on(o, 'S') or on(o, 'B') or (o[-1]['y'], o[-1]['p']) != (kn['ky'], kn['kp']): bad[lag, first, step, b] = (on(o, 'Fn'), on(o, 'F')[-1:], o[-1])
        ck(f'{lay}: 누르고 있는 F: 새로 누른 것은 누른 틱 한 번뿐, 누르고 있음은 떼는 틱까지(되풀이의 빠르기와 상관없다)', not bad, dict(list(bad.items())[:4]))
        bad = {}
        for lag in (0, 1):
            for per in (3, 4, 5, 6, 8, 12):
                for b in (1, 2, min(per - 1, 4)):
                    pr = [(3 + per * i, 3 + per * i + b) for i in range(8)]; o = light(client(3 + per * 8 + 5, pr, lag=lag, new=lay), **kn)
                    if on(o, 'Fn') != [a for a, _ in pr] or on(o, 'S') or on(o, 'B'): bad[lag, per, b] = on(o, 'Fn')
        ck(f'{lay}: 연타(3 ~ 12틱 간격): 하나하나가 새로 누른 F', not bad, bad)
        bad = {}          # 떼었다 곧바로 다시 누른 F: 떼어 있던 순간이 서버의 틱 사이에 묻혀 입력이 이어져 보인다
        for lag in (0, 1):
            for g in range(1, 8):
                seq = client(80, [(3, 40)], lag=lag, first=99, new=lay); seq[3 + g]['f'] = True; o = light(seq, **kn)
                if on(o, 'Fn') != [3, 3 + g]: bad[lag, g] = on(o, 'Fn')
                if g < 4: continue
                w = light(client(80, [(3, 3 + g - 1), (3 + g, 3 + g + 3), (3 + 2 * g, 3 + 2 * g + 3)], lag=lag, new=lay), **kn)
                if on(w, 'Fn') != [3, 3 + g, 3 + 2 * g]: bad[lag, g, '이어'] = on(w, 'Fn')
        ck(f'{lay}: 떼는 것이 보이지 않았어도 1 ~ 7틱 뒤에 다시 누른 F 는 새로 누른 것이다', not bad, bad)
        bad = {}          # 처음 되풀이가 늦은 컴퓨터(0.6 ~ 1초 뒤): 되풀이의 마지막 하나가 다른 입력이 바뀌는 틱에 와도 새로 누른 것이 아니다
        for first in (10, 12, 13, 15, 20):
            for lag in (0, 1):
                for end in range(24, 32):
                    seq = client(70, [(3, end)], lag=lag, first=first, step=1, new=lay); seq[end]['f'] = True; o = light(seq, delay=first, **kn)
                    if on(o, 'Fn') != [3] or s.sc('#dkD', 'cb') != first: bad[first, lag, end] = (on(o, 'Fn'), s.sc('#dkD', 'cb'))
                    k = {'sp': [(end - 6, end - 2)]} if end % 2 else {'alt': [(end - 6, end - 2)]}; seq = client(70, [(3, end + 9)], lag=lag, first=first, step=1, new=lay, **k); o = light(seq, delay=first, **kn)
                    if on(o, 'Fn') != [3] or s.sc('#dkD', 'cb') != first: bad[first, lag, end, '다른 키'] = (on(o, 'Fn'), s.sc('#dkD', 'cb'))
        ck(f'{lay}: 처음 되풀이가 0.5 ~ 1초 뒤에 오는 컴퓨터: 누르고 있는 동안의 되풀이는 떼는 틱이나 다른 키가 바뀌는 틱에 와도 새로 누른 것이 아니고, 배운 틱도 그대로다', not bad, dict(list(bad.items())[:6]))
        bad = {}          # 되풀이가 일찍(0.25 ~ 0.35초 뒤) 시작되는 컴퓨터를 아직 모를 때: 처음 꾹 누른 한 번만 하나 더
        for first in (5, 6, 7):
            for step in (.5, .67, 1, 1.5, 2, 4, 8):
                o = light(client(90, [(3, 70)], first=first, step=step, new=lay), **kn); d = s.sc('#dkD', 'cb'); two = []
                for x in client(60, [(3, 50)], first=first, step=step, new=lay): key_tick(**x); two.append(keys_now())
                one = ([3], [3, 3 + first], [3, 4 + first])          # 한 틱에 둘이 온 되풀이는 서로 되돌려 다음 틱에야 보인다
                more = on(o, 'Fn') != [3]          # 하나 더 나갔으면 배운다(8틱에 하나씩 되풀이하는 설정은 배울 만큼 오지 않는다: 늘 하나 더)
                if on(o, 'Fn') not in one or on(two, 'Fn') not in (one if step == 8 else ([3],)) or (more and step < 8 and d not in (5, first, first + 1)): bad[first, step] = (on(o, 'Fn'), d, on(two, 'Fn'))
        ck(f'{lay}: 되풀이가 5 ~ 7틱에 시작되는 컴퓨터를 아직 모르면 처음 꾹 누른 한 번만 막기가 하나 더 나가고, 그 뒤로는 한 번이다(가장 느린 되풀이에서는 늘 하나 더: 이어지지는 않는다)', not bad, dict(list(bad.items())[:6]))
        o = light(client(40, [(3, 3)], new=lay), **kn); ck(f'{lay}: 한 틱보다 짧은 F: 새로 누른 F 하나, 누르고 있음은 그 틱뿐', on(o, 'Fn') == [3] and on(o, 'F') == [3], (on(o, 'Fn'), on(o, 'F')))
        o = light(client(90, [(3, 60)], other=(8, 20, 33), sp=[(20, 24)], shift=[(33, 35)], alt=[(40, 47)], new=lay), **kn); ck(f'{lay}: 누르고 있는 동안 다른 키를 눌러도(되풀이가 그친다) 뗄 때까지 누르고 있음. SPACE 는 SPACE 로, 왼쪽 Alt 는 버스트 키로', on(o, 'Fn') == [3] and on(o, 'F') == list(range(3, 61)) and on(o, 'S') == list(range(20, 24)) and on(o, 'B') == list(range(40, 47)), (on(o, 'Fn'), on(o, 'S'), on(o, 'B')))
        o = light(client(60, [(3, 20)], first=10, new=lay)[:21] + client(40, [(1, 1)], new=lay), **kn); ck(f'{lay}: 뗀 바로 뒤의 F 는 새로 누른 것이다', on(o, 'Fn') == [3, 22], on(o, 'Fn'))
        # 되풀이 하나가 뗀 틱에 함께 온다 · 서버가 밀려 두 틱의 것이 한 틱에 온다
        seq = client(60, [(3, 25)], lag=0, new=lay); seq[25]['f'] = True; o = light(seq, **kn); ck(f'{lay}: 뗀 틱에 함께 온 마지막 되풀이는 새로 누른 것이 아니다', on(o, 'Fn') == [3], on(o, 'Fn'))
if 'old' in PARTS:
    bad = {}
    for per in (3, 4, 5, 6, 8, 12, 20):
        pr = [(3 + per * i, 4 + per * i) for i in range(8)]; o = light(client(3 + per * 8 + 5, pr, new=False), ky=0)
        if on(o, 'Fn') != [a for a, _ in pr] or on(o, 'H') or on(o, 'S') or o[-1]['y'] != 0: bad[per] = (on(o, 'Fn'), on(o, 'H'))
    ck('예전 설정, 연타(3 ~ 20틱 간격): 하나하나가 새로 누른 F, 누르고 있음은 확실해지지 않는다', not bad, bad)
    bad = {}
    for first in (5, 7, 10, 15, 20):
        for step in (.67, 1, 1.5):          # (한 틱에 꼭 둘씩 오는 되풀이는 늘 서로 되돌려 보이지 않는다)
            o = light(client(90, [(3, 63)], new=False, first=first, step=step), ky=0); h = on(o, 'H')
            gap = [i for i in range(h[0], 63) if i not in h] if h else None; n = on(o, 'Fn')
            if not h or gap or h[0] > 3 + first + 5 or h[-1] > 63 + 5 or len(n) > 2 or n[0] != 3: bad[first, step] = (n, h[:1], h[-1:], gap)
    ck('예전 설정, 누르고 있는 F: 되풀이가 이어지는 동안 누르고 있음이고 떼면 다섯 틱 안에 끝난다', not bad, bad)
    o = light(client(30, sp=[(3, 9)], new=False), ky=0); ck('예전 설정, SPACE = 점프 입력: 누른 틱 한 번, 뗄 때까지', on(o, 'S') == list(range(3, 9)) and on(o, 'Sn') == [3] and not on(o, 'F'), o[3:9])
if 'heal' in PARTS:
    o = light(client(50, [(3, 6)]), ky=0); ck('0 으로 잘못 알고 있어도 F 하나에 1', o[4]['y'] == 1 and on(o, 'Fn') == [3], (o[4], on(o, 'Fn')))
    lost = client(80, [(3, 7), (20, 24), (40, 44)]); lost[20]['f'] = False          # 밀린 한 틱에 맞바꾸기 둘이 와서 서로 되돌렸다
    o = light(lost, ky=1, kc=3); ck('맞바꾸기를 놓친 F 하나로는 설정이 바뀌지 않고, 그 F 도 새로 누른 것으로 받는다', all(x['y'] == 1 for x in o) and on(o, 'Fn') == [3, 21, 40] and not on(o, 'S'), (on(o, 'Fn'), on(o, 'S')))
    o = light(lost); ck('모르던 설정에서 처음 본 F 바로 뒤에 맞바꾸기를 놓쳐도 그대로다', [x['y'] for x in o[4:]] == [1] * 76 and on(o, 'Fn') == [3, 21, 40] and not on(o, 'S'), (on(o, 'Fn'), on(o, 'S')))
    o = light(client(60, sp=[(3, 7), (20, 24)], new=False), ky=1, kc=3); ck('1 로 잘못 알고 있으면 SPACE 두 번째에 0', o[3]['y'] == 1 and o[20]['y'] == 0 and on(o, 'S') == list(range(20, 24)), (o[3]['y'], o[20]['y'], on(o, 'S')))
    bad, res = {}, {}
    for lay in 'ABCD':          # 마구 누른 4000틱(겹쳐 누르지는 않는다): 설정이 저절로 맞고, 틀려 있는 틱은 드물다
        for seed in (5, 6, 7):
            rnd = random.Random(seed); t = 0; F, S, D, E, N = [], [], [], [], []
            while t < 4000:
                w = rnd.random(); a = t + rnd.randint(2, 14); b = a + rnd.choice((0, 1, 1, 2, 2, 3, 5, 12, 40)); to = F if w < .45 else S if w < .7 else D if w < .85 else E
                if to is not F: b = max(b, a + (3 if to is E else 1))
                to.append((a, b)); t = b
                if to is E and rnd.random() < .7: N.append((b, rnd.choice((9, 8, 3, 4)))); t += 1          # 버스트 키와 숫자
            seq = client(4000, F, S, lay, lag=0 if rnd.random() < .5 else 1, shift=D, alt=E, num=N, slot=9); w = KNOW[lay]; o = light(seq); wrong = [i for i, x in enumerate(o) if x['y'] not in (w['ky'], None) or x['p'] not in (w['kp'], None)]
            n = len(on(o, 'Fn')); again = 0 if lay != 'A' else sum(b - a > 10 for a, b in F); hold = lambda k, P: sum(1 for i in on(o, k) if not any(a <= i <= b + 1 for a, b in P))
            miss = sum(1 for a, b in S if not any(a <= i <= b + 1 for i in on(o, 'Sn'))) + sum(1 for a, b in E if b > a and not any(a <= i <= b + 1 for i in on(o, 'B'))); res[lay, seed] = (len(wrong), n - len(F) - again, len(F), hold('S', S), hold('B', E), miss, len(S) + len(E))
            if len(wrong) > 200 or abs(n - len(F) - again) > .06 * len(F) + 2 or hold('S', S) > 60 or hold('B', E) > 60 or miss > 6: bad[lay, seed] = res[lay, seed]
    ck('마구 누른 4000틱, 네 설정: 설정이 저절로 맞고 새로 누른 F 의 수가 맞는다(예전 설정에서는 누르고 있는 F 의 첫 되풀이도 새로 누른 것이다). SPACE 와 버스트 키는 제 것으로만 온다', not bad, res)
if 'space' in PARTS:
    for lay in 'BCD': o = light(client(30, sp=[(3, 9)], new=lay), **KNOW[lay]); ck(f'{lay}: SPACE: 누른 틱 한 번, 뗄 때까지', on(o, 'S') == list(range(3, 9)) and on(o, 'Sn') == [3] and not on(o, 'F') and not on(o, 'B'), o[3:9])
    # 왼쪽 Shift 에 웅크리기도 걸려 있는 채(예전에 권하지 않던 설정)
    bad = {}
    for ky in (0, 1):
        for lag in (0, 1):
            seq = [dict(q=k == 3, keys='s' if 3 + lag <= k < 9 else '') for k in range(20)]; o = light(seq, ky=ky, kc=3)
            if on(o, 'S'): bad[ky, lag] = on(o, 'S')
    ck('닷지 키와 함께 온 웅크리기(왼쪽 Shift)는 SPACE 가 아니다', not bad, bad)
    seq = [dict(q=k % 20 == 3, keys='s' if 4 <= k % 20 < 9 else '', ix=1) for k in range(80)]; o = light(seq, **KNOW['C']); ck('버스트 키 = 웅크리기로 아는데 왼쪽 Shift 에 웅크리기가 남아 있으면, 둘째 닷지부터는 버스트 키가 아니다', on(o, 'B') == list(range(4, 9)) and not on(o, 'S'), (on(o, 'B'), on(o, 'S')))
    o = light([dict(q=k == 3, keys='s' if 3 <= k < 9 else '', ix=2 if k >= 4 else 1) for k in range(20)], **KNOW['C']); ck('왼쪽 Alt 와 닷지 키를 한 틱에 눌러도 버스트 키다', on(o, 'B') == list(range(3, 9)), on(o, 'B'))
    seq = [dict(q=k in (3, 13, 14, 15, 16, 17, 18, 19, 20, 21), keys='s' if 17 <= k < 23 else '') for k in range(30)]; o = light(seq, ky=1, kc=3); ck('닷지 키를 누른 채(되풀이) SPACE 를 누르면 SPACE 다', on(o, 'S') == list(range(17, 23)), on(o, 'S'))
    # 바닐라가 웅크린 승객을 내린 틱의 끝(view/seat_again): 앉힐 때 크기와 카메라 거리도 정한다. 사망 공간과 흰 방에서 돌아온 몸의 크기는 1 이다
    seat, av = Ent('armor_stand', (880.5, 202.0, 40.5)), Ent('mannequin', (880.5, 201.0, 40.5)); seat.tags.add('rlk_vseat'); av.tags.add('rlk_av'); s.ents += [seat, av]; got = []
    for veh, tag, dth in ((None, 0, 0), (None, 0, 1), (None, 0, 5), (seat, 0, 0), (None, 1, 0), (None, 0, 2), (None, 0, 3), (None, 0, 6), (None, 0, 7)):
        pl.data['veh'] = veh; (pl.tags.add if tag else pl.tags.discard)('rlk_mb_camh'); P('dthP', dth); FX.clear(); s.call('rlk:view/seat_again', ctx()); got.append((sum(f == 'view/ride_mount' for _, f in FX), pl.data['veh'] is seat))
    pl.data['veh'] = None; pl.tags.discard('rlk_mb_camh'); P('dthP', 0); FX.clear(); s.ents.remove(seat); s.ents.remove(av)
    ck('내려진 플레이어는 크기까지 정해 다시 앉힌다(쓰러지는 동안과 흰 방으로 가는 동안에도). 이미 앉아 있는 때 · 컷신 · 사망 공간 · 흰 방에서는 하지 않는다', got == [(1, True)] * 3 + [(0, True)] + [(0, False)] * 5, got)
if 'alt' in PARTS:          # 버스트 키(왼쪽 Alt)와 SPACE 가 달리기와 웅크리기 가운데 어느 것인지
    for name, know in (('12-26b 에서 온 세계(점프 = F 만 안다)', dict(ky=1, kc=3, kp=None)), ('새 세계', dict(ls=0))):
        bad, bad2, bad3 = {}, {}, {}
        for lay in 'BC':
            for b in (1, 2, 4, 6, 12, 40):
                o = light(client(110, sp=[(3, 3 + b), (60, 65), (80, 81)], new=lay, slot=9, num=[(0, 9)]), **know); w = on(o, 'Sn')
                if len(w) != 3 or not 3 < w[0] <= 7 or w[1:] != [60, 80] or on(o, 'B') or o[-1]['p'] != KNOW[lay]['kp']: bad[lay, b] = (w, on(o, 'B'), o[-1])
                for late in (0, 1, 2):
                    if b < 2 and late: continue
                    o = light(client(110, alt=[(3, 3 + b), (40, 44)], sp=[(60, 65), (80, 81)], new=lay, slot=9, late=late), **know); w = on(o, 'B')
                    if on(o, 'Sn') != [60, 80] or not set(range(40, 44)) <= set(w) or set(w) - set(range(3, 3 + b)) - set(range(40, 44)) or (b > late + 1 and 3 + late + 1 not in w) or o[-1]['p'] != KNOW[lay]['kp']: bad2[lay, b, late] = (on(o, 'Sn'), w, o[-1])
            for n in (9, 8, 3, 4):          # 버스트 키와 숫자를 한 클라이언트 틱에: 숫자의 칸만 온다
                o = light(client(60, alt=[(3, 12)], num=[(4, n)], new=lay, slot=1), **know)
                if on(o, 'S') or on(o, 'B')[-1:] != [11] or on(o, 'B')[0] > 5: bad3[lay, n] = (on(o, 'S'), on(o, 'B'))
        ck(f'{name}: 처음 누른 SPACE 는 늦어도 네 틱 뒤에 받고(이미 떼었어도), 다음부터는 바로 받는다. 버스트 키로는 가지 않는다', not bad, bad)
        ck(f'{name}: 처음 누른 버스트 키는 칸이 온 다음 틱부터 받는다. SPACE 로는 가지 않는다', not bad2, bad2)
        ck(f'{name}: 버스트 키와 숫자를 같은 순간에 눌러도 버스트 키임을 안다', not bad3, bad3)
    bad = {}
    for a, b in ('BC', 'CB'):          # 놀던 중에 키 설정을 바꿨다: 우클릭의 칸에서는 두 번, 숫자의 칸에서는 세 번 누르면 안다(칸이 그대로인 까닭이 같은 순간에 누른 같은 숫자일 수도 있어서다)
        for sl in (1, 9):
            o = light(client(120, sp=[(3, 6), (20, 23), (40, 43), (60, 63), (80, 83)], new=b, slot=sl, num=[(0, sl)]), **KNOW[a]); w = on(o, 'Sn'); want = [40, 60, 80] if sl == 1 else [60, 80]
            if w[-len(want):] != want or o[-1]['p'] != KNOW[b]['kp']: bad[a, b, 'SPACE', sl] = (w, on(o, 'B'))
        o = light(client(100, alt=[(3, 8), (20, 25), (40, 45)], num=[(0, 9), (8, 9), (25, 9)], new=b, slot=9), **KNOW[a]); w = on(o, 'B')
        if not set(range(40, 45)) <= set(w) or o[-1]['p'] != KNOW[b]['kp']: bad[a, b, 'Alt'] = (on(o, 'Sn'), w)
    ck('놀던 중에 키 설정을 바꾼 뒤에는 SPACE 는 셋째나 넷째부터, 버스트 키는 셋째부터 맞는다', not bad, bad)
    bad = {}
    for lay in 'BC':          # 칸이 이미 2번이거나 같은 숫자를 버스트 키와 같은 순간에 눌러, 칸이 바뀌지 않은 버스트 키 하나로는 흔들리지 않는다
        for ix in (2, 3, 9): o = light([dict(keys=LAY[lay][2] if 3 <= k < 9 else '', ix=ix) for k in range(30)], **{**KNOW[lay], 'ls': 3}); bad.update({(lay, ix): o[-1]} if o[-1]['p'] != KNOW[lay]['kp'] or on(o, 'B') != list(range(3, 9)) or on(o, 'S') else {})
    ck('칸이 바뀌지 않은 버스트 키도 버스트 키다', not bad, bad)
    bad = {}
    for lay in 'BC':          # 같은 버스트 스킬을 잇달아: 버스트 키와 숫자를 같은 순간에 이어서 두 번 누르고 한 번은 따로 눌러도(칸이 바뀌는 것은 셋에 한 번만 보인다) 그대로 버스트 키다
        for ix in (3, 4, 8, 9): o = light([dict(keys=LAY[lay][2] if k % 20 < 5 else '', ix=2 if k // 20 % 3 == 2 and 1 <= k % 20 < 3 else ix) for k in range(160)], **{**KNOW[lay], 'ls': 3}); w = [k for k in range(160) if k % 20 < 5]; bad.update({(lay, ix): o[-1]} if o[-1]['p'] != KNOW[lay]['kp'] or on(o, 'B') != w or on(o, 'S') else {})
    ck('같은 숫자와 같은 순간에 이어서 두 번 누른 버스트 키도 버스트 키다', not bad, bad)
    o = light(client(80, [(3, 6)], sp=[(3, 7), (30, 34)], alt=[(50, 54)], new='C'), **KNOW['C']); ck('F 와 SPACE 를 한 틱에 눌러도 저마다 제 것이다', on(o, 'Fn') == [3] and on(o, 'S') == list(range(3, 7)) + list(range(30, 34)) and on(o, 'B') == list(range(50, 54)), (on(o, 'Fn'), on(o, 'S'), on(o, 'B')))
    o = light(client(80, sp=[(3, 20)], alt=[(5, 12)], new='C'), **KNOW['C']); ck('SPACE 를 누른 채 버스트 키를 눌러도 저마다 제 것이다', on(o, 'S') == list(range(3, 20)) and on(o, 'B') == list(range(5, 12)), (on(o, 'S'), on(o, 'B')))

# ---------------------------------------------------------------- 싸움 속의 막기: 누를 때마다 한 번(사용자 12-27: 「꾹 눌러도 한 번만 작동되고 해제되도록」)
def ready(ky=1, wait=5, lv=1, kp=''):
    s.call('rlk:diff/set', C0, {'n': lv}); s.call('rlk:player/sk/cut', ctx()); s.call('rlk:player/def/reset', ctx()); fresh(ky, 3, kp); H.place_player(s, 880.5, 11.1); H.place_body(s, 880.5, 8.5); pl.rot = [180.0, 0.0]
    pl.tags.discard('rlk_mb_camh'); P('curHealth', 268); P('pmClip', 0); P('dead', 0); P('pmMoveLock', 0)
    for _ in range(wait): tick(s)
    P('dashCool', 0); P('dashInvT', 0); P('parHit', -1000); P('parAt', -1000); s.setsc('#htAt', 'cb', -1000); s.setsc('#parN', 'cb', 0); s.setsc('#parM', 'cb', 0); P('parLk', -1000); s.setsc('#dkAt', 'cb', -1000); FX.clear(); s.log.clear()
def go(seq, hits={}, do={}):
    """seq 를 돌며 hits[k] 의 타격을 그 틱에 준다: [(피해, 패링 불가)]. -> 틱마다의 상태, 잃은 체력 {k: [..]}"""
    out, lost = [], {}
    for k, x in enumerate(seq):
        if k in do: do[k]()
        tick(s, **x)
        for d, np in hits.get(k, ()): P('curHealth', 268); lost.setdefault(k, []).append(hurt(s, d, np=np)); s.setsc('#btInv', 'cb', 0)
        out.append({**keys_now(), 'v': V('#gdV'), 'c': P('pmClip'), 't': P('pmTick'), 'fx': [f for t, f in FX if t == s.t]})
    return out, lost
def presses(o): return [k for k, x in enumerate(o) if 'player/def/press' in x['fx']]
LAYS = {n: dict(ky=KNOW[n]['ky'], kp=KNOW[n]['kp']) for n in 'CBDA'}; WALK = [83, 66] + [50] * 8 + [67, 84, 100]          # 받은 F 의 틱부터 걷는 속도의 %: 세 틱에 반, 자세가 이동 키에 길을 내주는 11틱째부터 세 틱에 제 속도
if {'hits', 'once', 'stop'} & set(PARTS): ready(); full_ = go([{}] * 2, {1: [(100, 0)]})[1][1][0]          # 막지 않은 타격 100 의 피해
if 'hits' in PARTS:
    for lv, (w3, w2, w1), name in ((0, (4, 7, 11), '쉬움'), (1, (4, 7, 11), '보통'), (2, (3, 6, 10), '어려움'), (3, (3, 6, 10), '극한'), (4, (5, 8, 12), '간고등어')):
        if {'lv0', 'lv1', 'lv2', 'lv3', 'lv4'} & set(PARTS) and f'lv{lv}' not in PARTS: continue
        ready(lv=lv); base = go([{}] * 2, {1: [(100, 0)]})[1][1][0]; bad = {}
        for d in list(range(0, 16)) + [20, 33, 58]:
            ready(lv=lv); o, l = go(client(d + 4, [(1, 200)], lag=1), {1 + d: [(100, 0)]}); want = 0 if d < w3 else .2 if d < w2 else .5 if d < w1 else 1
            if abs(l[1 + d][0] - base * want) > 1.01: bad[d] = (l[1 + d][0], round(base * want, 1))
        ck(f'{name}: 꾹 누른 F 의 틱마다 맞은 피해 — 퍼펙트 0 ~ {w3 - 1}, 2단계 ~ {w2 - 1}, 1단계 ~ {w1 - 1}, 그 뒤로는 아직 누르고 있어도 그대로', not bad, (base, bad))
        bad = {}
        for d in (0, 2, 5, 9, 12, 25):
            ready(lv=lv); o, l = go(client(d + 4, [(1, 200)]), {1 + d: [(100, 1)]})
            if l[1 + d][0] != base: bad[d] = (l[1 + d][0], base)
        ck(f'{name}: 패링할 수 없는 공격은 언제나 그대로 맞는다', not bad, bad)
if 'once' in PARTS:
    for lay, kn in LAYS.items():
        if lay == 'A': continue          # F 를 뗀 것을 모른다: 첫 되풀이는 새로 누른 것과 가릴 수 없다(아래)
        ready(**kn); o, l = go(client(90, [(1, 85)], new=lay), {k: [(100, 0)] * n for k, n in ((12, 1), (13, 1), (16, 2), (30, 3), (31, 1), (60, 1), (84, 1))})
        ck(f'{lay}: 4초 동안 꾹 누르고 있어도 막기는 한 번이다: 창이 지난 뒤의 공격은 모두 그대로 맞는다(한 틱에 셋이 와도)', presses(o) == [1] and all(v == full_ for x in l.values() for v in x), (presses(o), l, full_))
        ready(**kn); o, l = go(client(90, [(1, 85)], new=lay)); c = [x['c'] for x in o]; ck(f'{lay}: 막는 자세(5)는 누른 틱부터 14틱이고 저절로 풀린다. 그 뒤로 다시 서지 않는다', c[1:15] == [5] * 14 and not any(c[15:]) and presses(o) == [1], c[:24])
        bad = {}
        for d, want in ((0, 0), (3, 0), (4, .2), (6, .2), (7, .5), (10, .5), (11, 1), (12, 1), (14, 1), (25, 1), (40, 1)):
            ready(**kn); o, l = go(client(d + 4, [(1, 200)], new=lay), {1 + d: [(100, 0)]})
            if abs(l[1 + d][0] / full_ - want) > .02: bad[d] = round(l[1 + d][0] / full_, 2)
        ck(f'{lay}: 그 한 번의 창: 퍼펙트 0 ~ 3, 2단계 4 ~ 6, 1단계 7 ~ 10', not bad, bad)
        ready(**kn); o, l = go(client(80, [(1, 30), (34, 70)], new=lay), {2: [(100, 0)], 20: [(100, 0)], 35: [(100, 0)], 55: [(100, 0)]}); ck(f'{lay}: 막은 뒤에도 누르고 있는 것으로는 다시 막지 않는다. 떼었다 새로 누르면 다시 한 번 막는다', l == {2: [0], 20: [full_], 35: [0], 55: [full_]} and presses(o) == [1, 34], (l, presses(o)))
    bad = {}
    for first, hit in ((5, {}), (10, {}), (10, {2: [(100, 0)]}), (15, {}), (20, {}), (15, {2: [(100, 0)]})):
        ready(ky=0); o, _ = go(client(90, [(1, 85)], new=False, first=first), hit); p = presses(o)
        if (p != [1]) if first < 10 else len(p) != 2 or p[0] != 1 or not 0 <= p[1] - 1 - first <= 2: bad[first, bool(hit)] = p          # 다섯 틱 뒤의 되풀이는 패링의 쿨타임 안이다
    ck('A(점프 = SPACE)는 F 를 뗀 것을 모른다: 운영체제의 첫 되풀이에 한 번 더 막는다(새로 누른 것과 가릴 수 없다. 쿨타임 안의 되풀이는 받지 않는다). 그 뒤로는 없다', not bad, bad)
    ready(); be, bal = s.sc('#be', 'sk'), s.sc(('e', H.body_of(s).id), 'balC'); o, l = go(client(60, [(1, 55)]), {k: [(100, 0)] for k in (14, 25, 40)}); ck('창이 지난 뒤에 맞은 것은 막은 것이 아니다: 불꽃도 에너지도 균형치도 없다', s.sc('#be', 'sk') == be and s.sc(('e', H.body_of(s).id), 'balC') == bal and not any('fx/p' in f for x in o for f in x['fx']), (be, s.sc('#be', 'sk'), bal))
    ready(); o, l = go(client(46, [(1, 3), (8, 10), (15, 42)]), {2: [(100, 0)], 9: [(100, 0)], 16: [(100, 0)], 36: [(100, 0)]}); ck('막았으면 바로 다시 막을 수 있다', l == {2: [0], 9: [0], 16: [0], 36: [full_]} and presses(o) == [1, 8, 15], (l, presses(o)))
    for lv, cd in ((1, 10), (3, 10)):
        ready(lv=lv); o, l = go(client(60, [(1, 2), (4, 5), (cd, cd + 1), (cd + 2, cd + 3), (30, 46)]), {31: [(100, 0)]}); ck(f'난이도 {lv}: 막지 못한 F 뒤로 {cd}틱 동안 누른 F 는 받지 않는다(쿨타임을 늘리지도 않는다). 끝나기 바로 앞에 누른 것은 끝나는 틱에 받는다', presses(o) == [1, 1 + cd, 30] and l == {31: [0]}, (l, presses(o)))
        got = {}
        for early in range(3, cd + 2): ready(lv=lv); o, _ = go(client(40, [(1, 2), (early, early + 1)])); got[early] = presses(o)
        ck(f'난이도 {lv}: 끝나기 4틱 앞부터 누른 F 만 기억한다', got == {k: [1] + [1 + cd] * (k >= cd - 3) for k in got}, got)
        ready(lv=lv); o, l = go(client(40, [(1, 2), (8, 9)]), {9: [(100, 0)]}); ck(f'난이도 {lv}: 기억한 F 는 그 전에 타격이 오면 잊는다', presses(o) == [1] and 0 < l[9][0] < full_, (l, presses(o)))
        ready(lv=lv); o, _ = go(client(40, [(1, 2), (8, 9)], shift=[(9, 10)])); ck(f'난이도 {lv}: 기억한 F 는 그 전에 닷지하면 잊는다', presses(o) == [1], presses(o))
    ready()
    # 맞바꾸기는 왼손의 채움 아이템(player/hotbar/fill)을 핫바로 옮긴다
    ready(); go(client(400, [(4 + 9 * i, 6 + 9 * i) for i in range(34)] + [(320, 390)])); go(client(60, [(4 + 9 * i, 6 + 9 * i) for i in range(5)], shift=[(8 + 9 * i, 9 + 9 * i) for i in range(5)])); left = sorted(k for k, x in pl.data['inv'].items() if x and 'rlk_off' in x.get('c', {}).get('minecraft:custom_data', {}))
    go([{}] * 30); o, _ = go(client(12, shift=[(5, 6)])); ck('F 를 아무리 누르고 있어도, 닷지 키와 섞어 눌러도 채움 아이템은 왼손에 하나뿐이고, 그 뒤의 닷지 키는 닷지만 한다', left == ['weapon.offhand'] and not any('player/f_key' in x['fx'] for x in o), (left, [x['fx'] for x in o]))
if {'chain', 'mash'} & set(PARTS):          # 가벼운 세계: 틱마다 F 의 입력과 타격의 판정만 돈다(그림 · 소리 · 걸음은 뺀다). 퍼펙트가 세계를 멈추는 다섯 틱도 뺀다: 여기의 틱은 모두 멎지 않은 틱이다(#now cb)
    W3, W1_ = {0: 4, 1: 4, 2: 3, 3: 3, 4: 5}, {0: 11, 1: 11, 2: 10, 3: 10, 4: 12}; DEFS = ((0, '쉬움'), (1, '보통'), (2, '어려움'), (3, '극한'), (4, '간고등어'))
    LIGHT = ['rlk:' + f for f in ('player/def/guard', 'player/def/beat/act', 'player/def/par3_go', 'player/def/fx/p1', 'player/def/fx/p2', 'char/motion/go/guard_hit', 'char/motion/hurt', 'view/post/hit', 'player/def/tags')]; kept = {f: s.cache.get(f) for f in LIGHT}; s.cache.update({f: [] for f in LIGHT})
    def light_def(ps, hits, lv=None):
        """ps = F 를 누른 틱들, hits = 타격의 틱들. -> 타격마다 받은 피해의 몫, 그 틱에 받지 않은 F 의 틱들. light_def.on = 막기가 나간 틱들(기억했다가 받은 F 도)"""
        if lv is not None: s.call('rlk:diff/set', C0, {'n': lv})
        s.call('rlk:player/def/reset', ctx()); s.setsc('#btInv', 'cb', 0); s.setsc('#btAdj', 'cb', 0); P('dashInvT', 0); P('pmMoveLock', 0); P('dead', 0); P('dthP', 0); pl.tags.discard('rlk_mb_camh'); s.setsc('#kyL', 'opt', 1); s.t += 100; t0, ps, hs, no, got = s.t, set(ps), set(hits), [], []; light_def.on = []
        for k in range(max(*ps, *hs) + 1 if ps else max(hs) + 1):
            s.t = t0 + k; s.setsc('#now', 'cb', s.t)
            if k in ps: s.call('rlk:player/f_key', ctx()); no += [k] * (P('parAt') != s.t)
            if s.sc('#parB', 'cb') == 1: s.call('rlk:player/def/early_go', ctx())
            light_def.on += [k] * (P('parAt') == s.t)
            if k in hs: P('curHealth', 268); s.setsc('#dmgIn', 'tmp', 100); s.setsc('#hcK', 'tmp', 1); s.setsc('#hcC', 'tmp', 2); s.setsc('#hcNP', 'tmp', 0); s.setsc('#hcND', 'tmp', 0); s.call('rlk:player/take_damage', ctx()); got.append(268 - P('curHealth'))
        return got, no
    FULL = {}
    def share(ps, hits, lv=1):
        if lv not in FULL: FULL[lv] = light_def((), (3,), lv)[0][0]
        got, no = light_def(ps, hits); return [round(x / FULL[lv], 1) for x in got], no
CD, QK_, LO = {n: 10 for n in range(5)}, {0: 10, 1: 10, 2: 10, 3: 21, 4: 10}, {0: 8, 1: 8, 2: 8, 3: 7, 4: 8}          # 패링의 쿨타임(스텔라 블레이드에서 연타한 F: 0.5초에 하나) · 보스의 빠르기 · 막을 수 있는 두 타의 가장 짧은 사이(rai/test_gap.py)
def levels(): return [(lv, name) for lv, name in DEFS if not {'lv0', 'lv1', 'lv2', 'lv3', 'lv4'} & set(PARTS) or f'lv{lv}' in PARTS]
if 'chain' in PARTS:          # 사용자 12-29: 「이론상 전부 퍼펙트 패링할 수 있도록 몹의 공격사이 최소간격 >= 패링 쿨타임이 되도록」. 퍼펙트로 막으면 세계가 다섯 틱 멎어 다음 타가 쿨타임보다 일찍 오지 않는다(rai/test_gap.py). 여기서는 그 다섯 틱을 뺀 사이로 센다
    n_ = 0
    for lv, name in levels():
        s.call('rlk:diff/set', C0, {'n': lv}); w3, w1, cd, lo, bad = W3[lv], W1_[lv], CD[lv], LO[lv], {}; share((), (3,), lv); ck(f'{name}: 쿨타임은 {cd}틱이다', s.sc('#parGap', 'tmp') == cd <= w1, s.sc('#parGap', 'tmp'))
        for g in range(lo, 14):          # 타와 타의 사이
            for lead in range(w3):
                h = 20; nxt = h + g - lead
                for what, p in [('늦게', h + k) for k in range(1, 6)] + [('헛', h - w1 - k) for k in range(3)] + [('막음', h - k) for k in range(w1)]:
                    if nxt <= h or nxt - p < 2: continue          # 앞 타보다 먼저 누른 것은 앞 타를 막는다. 한 틱 만에 두 번 누를 수는 없다
                    got, no = share([p, nxt], [h, h + g], lv); n_ += 1
                    if got[1] != 0 or no: bad[g, lead, what, p - h] = (got, no)
        ck(f'{name}: {lo} ~ 13틱 사이의 두 타: 앞 타를 막았든, 너무 일찍 헛눌렀든, 맞고 나서 늦게 눌렀든, 다음 타에 맞춰(앞 {w3 - 1}틱 안) 누른 F 는 언제나 퍼펙트다', not bad, (len(bad), dict(list(bad.items())[:5])))
        bad = {}
        for d in range(1, 26):          # 한 타의 d 틱 앞에 헛누르고, 다시 맞춰 누른다: 쿨타임이 지났으면 퍼펙트, 안 지났으면 앞의 F 가 아직 막아 준다. 앞의 F 의 창이 막 끝난 한두 틱(d = w1 ..)에서는 너무 일찍 다시 누른 F 만 헛된다
            good = 0
            for lead in range(w3):
                if d - lead < 2: continue
                got, no = share([40 - d, 40 - lead], [40], lv); n_ += 1; free = d - lead >= cd; good += got == [0]; kept_ = cd - 4 <= d - lead < cd and d >= cd          # 쿨타임이 끝나기 4틱 앞부터 누른 것은 끝나는 틱에 받는다: 그 틱이 타격보다 늦지 않으면 그것이 막는다
                if got[0] not in ((0,) if free else ({0: 0, 1: .2, 2: .5}[(d - cd >= w3) + (d - cd >= w3 + 3)],) if kept_ else (0, .2, .5) if d < w1 else (1,)) or no != ([] if free else [40 - lead]): bad[d, lead] = (got, no)
            if d >= w1 and good < (1 if lv in (2, 3) else 2): bad[d, '맞춰 누를 틱'] = good
        ck(f'{name}: 헛누른 F 뒤에 맞춰 누른 F: 쿨타임({cd}틱)이 지났으면 퍼펙트고, 안 지났으면 받지 않는 대신 앞의 F 가 그 타를 막는다(끝나기 4틱 앞부터 누른 것은 끝나는 틱에 받아 그것으로 막는다). 어느 틱에 헛눌렀든 퍼펙트로 막을 틱이 남는다', not bad, (len(bad), dict(list(bad.items())[:5])))
        bad = {}
        for g in range(lo, 13):          # 여덟 타가 이어지는 동안 하나를 놓치거나 늦어도 나머지는 모두 퍼펙트
            hs = [20 + g * i for i in range(8)]
            for i in range(8):
                for d in (None, 1, 2, 3):
                    ps = sorted({h - 1 for j, h in enumerate(hs) if j != i} | ({hs[i] + d} if d and (i == 7 or d < g - 2) else set())); got, no = share(ps, hs, lv); n_ += 1
                    if [x for j, x in enumerate(got) if j != i] != [0] * 7 or got[i] != 1 or no: bad[g, i, d] = (got, no)
            for k in (2, 3, 5, 8, 11): got, no = share([19 - k] + [h - 1 for h in hs], hs, lv); n_ += 1; bad.update({(g, '첫 타 앞의 헛누름', k): (got, no)} if got[1:] != [0] * 7 or got[0] > .5 or (k >= cd and (got[0] or no)) else {})
        ck(f'{name}: 여덟 타({lo} ~ 12틱 간격) 가운데 하나를 놓치거나 1 ~ 3틱 늦어도 나머지 일곱은 모두 퍼펙트고, 첫 타 앞에 한 번 헛눌러도 첫 타는 막고 나머지는 모두 퍼펙트다', not bad, (len(bad), dict(list(bad.items())[:5])))
    print('     ', n_, '번 겨뤄 봄')
if 'mash' in PARTS:          # 사용자 12-29: 「F 연타한게 다 입력되면 안되지」
    def took(ps, hits, lv): light_def(ps, hits, lv); return [k for k in light_def.on if k <= max(ps)]          # 막기가 나간 틱들
    for lv, name in levels():
        s.call('rlk:diff/set', C0, {'n': lv}); share((), (3,), lv); w3, w1, cd, lo, bad = W3[lv], W1_[lv], CD[lv], LO[lv], {}
        for step in range(1, 13):
            ps, want = list(range(2, 80, step)), []
            for x in ps:          # 끝나기 4틱 앞부터 누른 것은 끝나는 틱에
                if not want or x - want[-1] >= cd: want.append(x)
                elif x - want[-1] >= cd - 4 and want[-1] + cd <= max(ps): want.append(want[-1] + cd)
            if (got := took(ps, [200], lv)) != want: bad[step] = (got, want)
        ck(f'{name}: 1 ~ 12틱마다 두드린 F: 막기는 {cd}틱마다 하나다. 1 ~ 5틱마다 두드리면 꼭 {cd}틱마다 나간다', not bad and all(set(b - a for a, b in zip(g_, g_[1:])) == {cd} for g_ in [took(list(range(2, 80, st)), [200], lv) for st in range(1, 6)]), bad); bad = {}
        for step in (1, 2, 3):          # 맞은 뒤에 두드린다: 늦게 누른 것으로 치는 것은 첫 F 하나뿐
            ps = list(range(41, 80, step)); got = took(ps, [40], lv)
            if got[0] != 41 or got[1] != 41 + max(step, 1) or any(b - a < cd for a, b in zip(got[1:], got[2:])): bad[step] = got
        ck(f'{name}: 맞고 나서 두드린 F: 첫 F 와 그다음 F 뒤로는 다시 {cd}틱에 하나다', not bad, bad)
        rnd = random.Random(lv)
        def shares(press):          # press(타격의 틱들) -> F 를 누른 틱들. 이어지는 여섯 타(가장 짧은 사이 ~ 12틱 간격)에서 (퍼펙트의 몫, 받은 피해의 몫)
            q = [0, 0, 0]
            for g in range(lo, 13):
                hs = [40 + g * i for i in range(6)]
                for ps in press(hs): v = share(ps, hs, lv)[0]; q[0] += len(v); q[1] += sum(x == 0 for x in v); q[2] += sum(v)
            return round(q[1] / q[0], 2), round(q[2] / q[0], 2)
        def train(t, end, by=(2, 3, 4)):          # 2 ~ 4틱마다 고르지 않게
            while t <= end: yield t; t += rnd.choice(by)
        hand = shares(lambda hs: [sorted({h - max(-3, min(6, round(rnd.gauss((W3[lv] - 1) / 2, 1.5)))) for h in hs}) for _ in range(6)])          # 맞춰 누르는 보통 손: 흔들림 1.5틱(0.075초)
        tot = {step: shares(lambda hs: [range(first + 1, hs[-1] + 1, step) for first in range(step)]) for step in (2, 3, 4, 5, 6, 8, 10)}; tot['2 ~ 4'] = shares(lambda hs: [list(train(rnd.randint(1, 8), hs[-1])) for _ in range(6)])
        tot['첫 타만 맞추고 2 ~ 4'] = shares(lambda hs: [list(train(hs[0] - 1, hs[-1])) for _ in range(6)])
        ck(f'{name}: 눈 감고 두드리는 F 는 맞춰 누르는 보통 손보다 퍼펙트가 적고 피해가 적지 않다', all(x < hand[0] - .1 and y >= hand[1] for x, y in tot.values()), (hand, tot)); print('     ', '(퍼펙트의 몫, 받은 피해의 몫): 맞춰 누르는 손', hand, '· 누르는 간격마다', tot)
        # 홍련의 연격(다섯을 퍼펙트로 받으면 해낸다): 잠기는 틱을 난이도의 빠르기로
        real = lambda t: next(r for r in range(t + 1) if r + r * QK_[lv] // 100 >= t); at = dict(on=s.sc('#mbOn', 'mb'), id=s.sc('#mbId', 'mb'), ph=s.sc('#ph', 'hr')); best, luck, good, fix = {}, {}, {}, {}          # noqa: E731
        for g, ph, hs in (('G1', 4, (31, 45, 64, 88, 108, 138, 163, 181, 195)), ('G2', 9, (28, 46, 66, 89, 112, 127, 151, 170, 189, 205, 219))):
            hs = [real(t) for t in hs]; won = lambda ps: sum(x == 0 for x in share(ps, hs, lv)[0]); s.setsc('#mbOn', 'mb', 1); s.setsc('#mbId', 'mb', 21); s.setsc('#ph', 'hr', ph)          # noqa: E731
            for step in (2, 3, 4): best[g, step] = max(won(range(first + 1, hs[-1] + 1, step)) for first in range(step))
            luck[g] = sum(won(list(train(rnd.randint(1, 8), hs[-1]))) >= 5 for _ in range(60)) / 60; tries = [sorted({max(1, h - round(rnd.gauss((w3 - 1) / 2, 1.5))) for h in hs}) for _ in range(20)]; good[g] = sum(won(ps) >= 5 for ps in tries) / 20
            slip = [sorted({1 if h < 14 else h - 12 for h in hs[::3]} | {h - 1 for h in hs}) for _ in range(1)]; fix[g] = [won(ps) for ps in slip]          # 셋에 하나는 먼저 헛누르고 다시 맞춰 누른다
            s.setsc('#ph', 'hr', 7); luck[g, '다른 국면'] = sum(won(list(train(rnd.randint(1, 8), hs[-1]))) >= 5 for _ in range(30)) / 30
        ck(f'{name}: 홍련의 연격은 두드려서(2 ~ 4틱마다) 넘기지 못한다: 고르게 두드리면 어디서 시작하든 퍼펙트 넷 이하, 손으로 두드려도 열에 하나가 안 된다(간고등어는 다섯에 하나)', max(best.values()) <= 4 and max(luck['G1'], luck['G2']) < (.2 if lv == 4 else .1), (best, luck))
        ck(f'{name}: 맞춰 누르는 보통 손은 연격을 넘긴다. 한 번 헛누른 뒤에 다시 맞춰 누른 F 도 퍼펙트다', min(good.values()) >= (.7 if lv in (2, 3) else .9) and fix == {'G1': [9], 'G2': [11]}, (good, fix)); print('     ', '연격을 넘긴 몫: 두드림', luck, '· 고르게 두드린 가장 좋은 때', best, '· 손', good)
        for k, h, o in (('on', '#mbOn', 'mb'), ('id', '#mbId', 'mb'), ('ph', '#ph', 'hr')): s.setsc(h, o, at[k] or 0)
if {'chain', 'mash'} & set(PARTS):          # 뺐던 함수를 되돌린다: 뒤의 부분은 온전한 세계에서 돈다
    for f, x in kept.items(): s.cache.pop(f) if x is None else s.cache.update({f: x})
    s.call('rlk:diff/set', C0, {'n': 1})
if 'stop' in PARTS:
    for lay, kn in LAYS.items():
        bad = {}
        for b in (1, 3, 6, 40):
            ready(**kn); o, _ = go(client(60, [(1, 1 + b)], new=lay)); v = [x['v'] for x in o]; two = lay == 'A' and b == 40 and presses(o) == [1, 12]
            if v != ([100] + WALK[:11] + [50] * 2 + WALK[2:] + [100] * 35 if two else [100] + WALK + [100] * 46): bad[b] = (presses(o), v[:26])
        ck(f'{lay}: 걸음은 F 를 받은 틱부터 세 틱에 반, 자세가 풀리는 틱부터 세 틱에 제 속도. 짧게 눌러도 꾹 눌러도 같다' + ('(F 에 이동 입력이 없는 이 설정에서는 꾹 누르면 첫 되풀이에 한 번 더 막는다)' if lay == 'A' else ''), not bad, bad)
    # 끊는 것: 그 틱부터 제 속도로 돌아가고, F 를 아직 누르고 있어도 막기가 저절로 다시 서지 않는다
    def after(o, l, cut): v = [x['v'] for x in o]; k = next((i for i in range(cut, len(v)) if v[i] == 100), 99); return k <= cut + 3 and all(x == 100 for x in v[k:]) and presses(o) == [1] and l[50] == [full_] and not any(x['c'] == 5 for x in o[16:])
    seq = client(80, [(1, 200)], other=(6,)); seq[6]['lc'] = True; ready(); o, l = go(seq, {50: [(100, 0)]}); c = [x['c'] for x in o]; cut = next((k for k in range(6, 30) if c[k] == 1), 99); ck('평타는 막는 자세를 끊고 나간다. 끝나도 막기가 다시 서지 않는다', cut <= 15 and after(o, l, cut), (cut, c[:40], [x['v'] for x in o][:30], l))
    seq = client(80, [(1, 200)], other=(6,), shift=[(6, 8)]); ready(); o, l = go(seq, {50: [(100, 0)]}); c = [x['c'] for x in o]; ck('닷지는 막는 자세를 바로 끊는다. 끝나도 막기가 다시 서지 않는다', c[5] == 5 and c[6] != 5 and after(o, l, 6), (c[:30], [x['v'] for x in o][:30], l))
    ready(); o, l = go(client(80, [(1, 200)]), {3: [(100, 0)], 50: [(100, 0)]}); c = [x['c'] for x in o]; ck('퍼펙트 패링이면 그 동작(11)으로 넘어가고 다음 틱부터 제 속도로 돌아온다', c[3] == 11 and l[3] == [0] and after(o, l, 4), (c[:24], [x['v'] for x in o][:16], l))
    ready(); o, l = go(client(80, [(1, 200)]), {9: [(100, 0)], 50: [(100, 0)]}); c = [x['c'] for x in o]; ck('1단계로 막으면 칼이 밀리고(6) 다음 틱부터 제 속도로 돌아온다', c[9] == 6 and abs(l[9][0] - full_ / 2) <= 1 and after(o, l, 10), (c[:24], [x['v'] for x in o][:20], l))
    for name, on_, off_ in (('스킬 · 넉다운(움직임의 잠금)', lambda: P('pmMoveLock', 1), lambda: P('pmMoveLock', 0)), ('컷신', lambda: pl.tags.add('rlk_mb_camh'), lambda: pl.tags.discard('rlk_mb_camh'))):
        ready(); o, l = go(client(70, [(1, 200)]), {50: [(100, 0)]}, {6: on_, 40: off_}); ck(f'{name}이 끝났을 때 F 를 아직 누르고 있어도 막기는 서지 않는다', after(o, l, 11), ([x['c'] for x in o][:20], [x['v'] for x in o][:20], l, presses(o)))
        ready(); o, l = go(client(70, [(10, 60)]), {50: [(100, 0)]}, {6: on_, 40: off_}); ck(f'{name} 동안 누른 F 는 아무 일도 하지 않는다', not presses(o) and all(x['v'] == 100 and x['c'] == 0 for x in o[:50]) and l[50] == [full_], (presses(o), [x['v'] for x in o][:20], l))
if 'walk' in PARTS:          # 아바타가 있는 세계: 걷는 속도와 점프
    for l in (FN / 'load.mcfunction').read_text(encoding='utf-8').split('\n'):
        if l.startswith('scoreboard players set ') and l.split()[4] in ('tmp', 'view', 'cb'): s.cmd(split(l), C0)
    s.ents[:] = [e for e in s.ents if 'rlk_av' not in e.tags]          # (앞 부분의 컷신이 끝나며 팩이 세운 아바타)
    av = Ent('mannequin', (880.5, 201.0, 40.5)); av.tags |= {'rlk_av', 'rlk_body', 'rlk_view'}; av.data['ground'] = True; av.data['Motion'] = [0.0] * 3; s.ents.append(av); pl.tags.discard('rlk_body'); s.cache.pop('rlk:view/stop_h', None)
    def walk(seq, ky, kp=''):
        s.call('rlk:player/sk/cut', ctx()); s.call('rlk:player/def/reset', ctx()); fresh(ky, 3, kp); P('pmClip', 0); P('dashCool', 0); P('dashMoveT', 0); P('vAimT', 0); V('#jBuf', 0); out = []
        for x in seq:
            x.pop('ix', 0); V('#vJmp', 0); tick(s, **x); av.pos = (880.5, 201.0, 40.5); s.motion[av.id] = [0.0] * 3; s.call('rlk:view/move', ctx()); m = s.motion[av.id]; out.append((math.hypot(m[0], m[2]), math.degrees(math.atan2(m[0], m[2])), V('#vJmp') or 0))
        return out
    bad = {}; full = walk(client(14, keys=lambda k: 'f'), 1)[-1][0]
    for way in ('f', 'b', 'l', 'r', 'fl', 'fr', 'bl', 'br'):
        a, b = walk(client(14, keys=lambda k: way), 1), walk(client(18, [(1, 200)], keys=lambda k: way), 1)
        if abs(a[-1][0] - full) > .002 or abs(b[9][0] - full / 2) > .002 or abs((a[-1][1] - b[9][1] + 180) % 360 - 180) > 1 or abs(b[-1][0] - full) > .002: bad[way] = (a[-1], b[9], b[-1])
    ck('막는 동안의 걸음: 여덟 방향 모두 같은 쪽으로 꼭 반 속도이고, F 를 누르고 있어도 자세가 풀리면 제 속도다', full > .1 and not bad, (full, bad))
    vs = [[round(x[0] / full, 2) for x in walk(client(28, [(8, 8 + b)], keys=lambda k: 'f'), 1)] for b in (1, 4, 19)]; ck('걷던 중에 F 를 누르면 세 틱에 걸쳐 반이 되고 자세가 풀리면 세 틱에 걸쳐 돌아온다. 얼마나 오래 눌렀는지와 상관없다', all(v[6:24] == [1, 1] + [x / 100 for x in WALK] + [1] * 3 for v in vs), vs)
    for lay in 'ABCD':
        kn = KNOW[lay]; a, b, c = (walk(client(40, new=lay, **{k: [(4, 6 if k == 'sp' else 36)]}), kn['ky'], kn['kp']) for k in ('sp', 'f', 'alt')); ck(f'{lay}: SPACE 는 뛰고 F 와 버스트 키는 뛰지 않는다', sum(x[2] for x in a) >= 1 and not any(x[2] for x in b + c), ([x[2] for x in a], [x[2] for x in b], [x[2] for x in c]))
    pl.tags.add('rlk_body'); s.ents.remove(av)
if 'scenes' in PARTS:
    use = [p.relative_to(FN).as_posix() for p in FN.rglob('*.mcfunction') if re.search(r'rlk:in_(jump|sneak|sprint)', p.read_text(encoding='utf-8'))]; ck('점프 · 웅크리기 · 달리기 입력을 읽는 함수는 키의 층 하나뿐이다', use == ['player/key/tick.mcfunction'], use)
    def reads(fn, h, o, seq, ky):
        fresh(ky, 3); got = []
        for x in seq: s.setsc(h, o, 0); key_tick(**x); s.call('rlk:' + fn, ctx()); got.append(s.sc(h, o) or 0)
        return any(got)
    for fn, h, o in (('player/kd/lie', '#kdB', 'sk'), ('player/kd/fall', '#kdB', 'sk')):
        s.setsc('#kdT', 'sk', 0); s.setsc('#kdUp', 'sk', 99); s.setsc('#kdLie', 'sk', 999); r = [reads(fn, h, o, client(30, **{k: [(3, 25)]}, new=new), int(new)) for new in (True, False) for k in ('sp', 'f')]
        ck(f'{fn}: 빠르게 일어나기는 SPACE 뿐이다(두 설정에서)', r == [True, False, True, False], r)
    for lay in 'ABCD':
        for know in (KNOW[lay], dict(ky=None), dict(ky=KNOW[lay]['ky'], kc=3, kp=None)):
            f_, sp, al = (light(client(40, new=lay, **{k: [(3, 30)]}), cam=True, **know) for k in ('f', 'sp', 'alt')); a = know is KNOW[lay]
            ck(f'컷신, 설정 {lay}, ' + ('아는 세계: SPACE 는 SPACE, F 와 버스트 키는 아니다' if a else f'모르는 세계({know["ky"]}): SPACE 는 SPACE'), on(sp, 'S') == list(range(3, 30)) and not (a and (on(f_, 'S') or on(al, 'S'))), (on(f_, 'S')[:3], on(al, 'S')[:3], on(sp, 'S')[:3]))
    fresh(None); pl.tags.add('rlk_mb_camh'); pl.data['gm'] = 'spectator'; got = []
    for k in range(40):
        if k == 20: pl.tags.discard('rlk_mb_camh'); pl.data['gm'] = 'adventure'
        key_tick(keys='j' if k >= 5 else ''); got.append(V('#kS') or 0)
    ck('설정을 모르는 채 컷신에서 누르고 있던 키는 컷신이 끝난 틱부터 SPACE 가 아니다(뛰지 않는다)', got == [0] * 5 + [1] * 15 + [0] * 20, got)
if 'cost' in PARTS:
    n = [0]; _cmd = s.cmd
    def cmd(t, c): n[0] += 1; return _cmd(t, c)
    def cost(seq, ky=1):
        fresh(ky, 3); s.cmd = cmd; r = []
        for x in seq: n[0] = 0; key_tick(**x); r.append(n[0])
        s.cmd = _cmd; return r
    a = cost([{}] * 100); b = cost(client(200, [(5, 190)])); c = cost(client(200, [(5 + 12 * i, 8 + 12 * i) for i in range(16)])); print('     명령의 수: 아무 키도 없음', max(a), '· 누르고 있음 평균 %.1f · 연타 평균 %.1f 최대 %d' % (sum(b) / len(b), sum(c) / len(c), max(c)))
    ck('키의 층은 아무 키도 없는 틱에 12명령, 누르고 있는 동안 평균 16명령을 넘지 않는다', max(a) <= 12 and sum(b) / len(b) <= 16, (max(a), sum(b) / len(b)))
if 'stop' in PARTS:          # (맨 끝에: 쓰러지면 홍련이 물러난다)
    ready(); o, _ = go(client(80, [(1, 200)]), do={6: lambda: P('dead', 1), 60: lambda: (P('dead', 0), P('pmClip', 0))}); ck('막는 동안에 쓰러져도, 다시 일어났을 때 느린 걸음이 남지 않고 누르고 있던 F 로 막기가 서지도 않는다', presses(o) == [1] and all(x['v'] == 100 for x in o[64:]) and not any(x['c'] for x in o[61:]), ([x['v'] for x in o][:12], [(x['v'], x['c']) for x in o[58:68]], presses(o)))
mine = [e for e in s.errors.items() if e[0][0].startswith(('rlk:player/key/', 'rlk:player/def/', 'rlk:player/f_key', 'rlk:player/hotbar/off'))]; ck('이 함수들의 명령은 시뮬레이터가 모두 안다', not mine, mine[:6])
print(f'{sum(OK)}/{len(OK)}  {time.process_time() - T0:.0f} s'); sys.exit(0 if all(OK) else 1)
