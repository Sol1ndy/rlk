"""test_cut.py: 싸움이 끊기는 모든 길. 패턴마다(앞의 순간이동과 뒤의 빈틈까지) 틱마다 한 번씩 담아 두고, 담아 둔 때마다 끊어 본다.

    python3 -B test_cut.py <팩> [부분[:패턴,…] …]

self      담아 두고 되돌리는 것 자체: 되돌려 다시 돌리면 같은 싸움이 된다
skill     베타 스킬 → 비틀거림            down     넉다운 스킬 → 날아가 눕고 일어난다            groggy   균형이 무너진다
floor     60 % 에 닿는다 → 이야기의 장면 c     knee     그로기 · 넉다운 · 순간이동 중에 닿기, 시험과 스토리의 싸움
leave     플레이어가 나갔다 돌아온다       death    플레이어가 죽는다(진짜 player/die 와 되살아남)
reload    /reload                          abort    시험의 그만두기                               kill     시험의 죽이기(사망 연출 뒤)
uninstall 지우기                           next     라이덴 다음의 홍련 · 홍련 다음의 라이덴

끊은 다음 틱: 보이고, 맞을 수 있고(60 % 의 장면에서는 아니다), `#btRun tmp` 0, 판정 · 창 · 바닥의 번개 · 허물 · 예약이 없다. 패턴마다 몇 틱은 45틱 더 돌려 효과까지 사라지고 맞지 않는지, 다시 싸우는지 본다.
60 % 뒤의 장면과 2페이즈는 test_p2.py(ends)와 test_cut2.py(scene)가 본다. 여기에는 이야기의 시계가 없어 장면은 불린 채로 멎어 있다."""
from lib import *  # noqa: F401,F403
from mboss_raiden import api2 as API2

NAMES = ('self', 'skill', 'down', 'groggy', 'floor', 'knee', 'leave', 'death', 'reload', 'abort', 'kill', 'uninstall', 'next')
PARTS, ONLY = parts(NAMES)
KEYS_ = [k for k in KEYS if ONLY is None or k in ONLY]
LAST = max(n for c, (n, *_) in API.CLIPS.items() if c.endswith('_open')) + 20          # 빈틈에서 맞은 스킬은 그 클립을 끊지 않는다: 클립의 끝에 딛는 발의 고리까지 사라지는 틱
OF = dict(skill='스킬', down='넉다운 스킬', groggy='그로기', floor='바닥(60 %)', leave='나감', death='사망', reload='/reload', abort='abort', kill='kill'); WAY = {**STAY, **GONE}


def film(w, key, plan=None, far=False, shots=None):
    """패턴 하나를 돌리며 틱마다 담는다 -> [(그 틱의 상태, 담은 것)]. far = 앞의 순간이동부터"""
    p = API.PAT[key]; dist = START[key] if not far else next((x for x in (2.6, 14.0) if p.always or not p.rng[0] <= x <= p.rng[1]), START[key]); w.ready(dist, wait=2); w.choose(key); out = []; seen = False; plan = dict(plan or {})
    for _ in range(260):
        pt = w.sc('#pt') + 1 if w.sc('#pat') == p.tid else -1; a = plan.get(pt)
        if shots and a is None and w.coming('proj'): a = shots
        w.face(); w.P('curHealth', HPMAX); r = w.tick(f=a == 'F', q=a == 'S'); w.lock(True); seen = seen or r['pat'] == p.tid
        if seen or r['bk']: out.append((r, w.snap()))
        if seen and r['pat'] == 0 and r['opn'] == 0 and r['bk'] == 0: break
    return out


def frames(w, key):
    """끊어 볼 때들: 가만히 맞는 패턴의 모든 틱(앞의 순간이동부터), 다 막은 패턴의 마지막 타부터 빈틈의 끝까지는 세 틱마다"""
    out = film(w, key, far=True); win = API.PAT[key].win
    if win:
        plan = perfect(key); o = film(w, key, plan, shots='F' if D[key]['shots'] else None); last = D[key]['hits'][-1]; tail = [x for x in o if x[0]['opn'] or x[0]['hold'] or x[0]['pat'] == 0 or x[0]['pt'] >= last]; out += [x for i, x in enumerate(tail) if x[0]['hold'] or i % 3 == 0]
    return out


def go(w, name):
    """끊고 한 틱(멈춰 있으면 풀릴 때까지). 나감은 플레이어의 줄이 빠진 rlk:tick 이다: 박자의 시계와 mboss/main"""
    WAY[name](w)
    if name == '나감':
        n = 0
        while n < 3:
            w.s.t += 1; [w.s.cmd(split(l), C0) for l in full.TICK if 'function rlk:player/def/beat/clock' in l or 'function rlk:mboss/main' in l]; n += w.sc('#btHold', 'cb') != 1
        return
    w.tick()
    for _ in range(12):
        if w.sc('#btHold', 'cb') == 0 or w.body is None: break
        w.tick()
    if name in ('그로기', '사망'): w.tick()          # 균형의 셈(bal/tick)과 사망의 알림은 한 틱 늦게 모듈에 닿는다


def back_in(w, name):
    """끊긴 뒤 이어지게 한다(나간 사람이 돌아온다 · 되살아난다)"""
    if name == '바닥(60 %)': w.run(20); cut_abort(w); w.fn('story/stop')          # 장면이 돌지 않으므로 그만두고 다음 싸움을 본다(장면은 싸움이 없으면 스스로 멎는다: 이야기의 시계가 하는 일)
    if name == '나감': w.pl.tags.add('player')
    if name == '사망': w.run(20); w.P('dead', 0); w.P('curHealth', HPMAX); w.fn('player/death/cleanup'); w.fn('player/on_respawn')


def to_scene(w):
    """60 % 뒤: 이야기의 장면 c 가 불렸다 -> 어긋난 것들"""
    c, on, ph = w.s.storage.get('rlk:story', {}).get('sc'), w.sc('#stOn', 'st'), w.sc('#ph'); return [] if (c, on, ph, w.B('mhpC')) == ({'s': 'c'}, 1, API2.PH2['armor'], FLOOR) else [('장면', c, on, '페이즈', ph, '체력', w.B('mhpC'))]


def watch(w):
    """이 뒤로 불린 장면과 싸움의 끝 [(부른 틱, 이름)]"""
    seen, c0 = [], w.s.call
    def spy(fid, c, macro=None): seen.append((w.s.t, fid[4:])) if fid in ('rlk:story/go', 'rlk:flow/door/fade', 'rlk:flow/door/won', 'rlk:mboss/test/end', 'rlk:mboss/cleanup') else None; return c0(fid, c, macro)
    w.s.call = spy; return seen


def way_part(part):
    name = OF[part]; w = World(); w.s.cache['rlk:flow/on_death'] = []; bad, late, n, m, skipped = {}, {}, 0, 0, 0; ends = name in GONE or name in ('바닥(60 %)', '사망'); hidden = {'스킬', '넉다운 스킬', '그로기'}
    for key in KEYS_:
        fr = frames(w, key); mid = {len(fr) // 2, (len(fr) * 4) // 5} | ({len(fr) // 5} if not ends else set())          # 싸움을 다시 시작해 보는 것은 비싸다: 두 곳(과 감춰진 틱 하나)만
        gone = [i for i, (r, _) in enumerate(fr) if r['gone']]; mid |= {gone[1]} if len(gone) > 1 else set()
        for i, (r, sn) in enumerate(fr):
            if name in hidden and (r['inv'] or r['gone']): skipped += 1; continue          # 감춰진 동안에는 스킬도 균형의 깎임도 닿지 않는다(test_blink hurt)
            w.back(sn); e0 = len(w.ev); tag = f'{key} {"빈틈" if r["opn"] else ("앞 " + str(r["bk"]) if r["pat"] == 0 else r["pt"])}{" 멈춤" if r["hold"] else ""}'; go(w, name); n += 1; q = [] if name in GONE and w.body is None else seen_why(w, name, r)
            if name == '바닥(60 %)': q += to_scene(w)
            if name == '넉다운 스킬' and not (w.sc('#kd') or w.sc('#stg')): q.append('넘어지지 않는다')
            if name == '스킬' and not r['opn'] and 'stagger' not in [e['n'] for e in w.ev[e0:] if e['k'] == 'play']: q.append('비틀거리지 않는다')
            if name == '그로기' and not w.B('grgT'): q.append('그로기가 아니다')
            if q: bad[tag] = q
            if i in mid:          # 오래 돌려 본다
                m += 1; e1 = len(w.ev); back_in(w, name); w.lock(True); k = {'kill': 105, '사망': 30}.get(name, LAST if r['opn'] else 45); c = []
                for _ in range(k):
                    if w.body is not None: w.face(); w.lock(True)
                    w.tick()
                j = [e for e in w.ev[e1:] if e['k'] == 'judge']; x = w.left()
                if j: c.append(f'끊긴 뒤에 타격 {len(j)}번')
                if x: c.append(f'남은 것 {x[:4]}')
                if w.scheds(): c.append(f'예약 {w.scheds()[:3]}')
                if w.sc('#btRun', 'tmp') != 0: c.append('btRun 1')
                if ends:
                    if w.body is not None or w.sc('#mbOn', 'mb') or [e for e in w.s.ents if e.alive and any(t.startswith('rlk_rd_') for t in e.tags)]: c.append(f'싸움이 끝나지 않았다: #mbOn {w.sc("#mbOn", "mb")}')
                    else:          # 다음 싸움이 깨끗하다
                        w.P('dead', 0); w.P('curHealth', HPMAX); w.pl.tags.add('player'); w.put(MID[0], MID[1] + 22); w.start(); w.to_fight(); st = {v: w.sc(v) for v in ('#pat', '#opn', '#kd', '#gr', '#n', '#pf', '#sq', '#an', '#bk', '#gone', '#pj') if w.sc(v)}
                        if st or not w.vis or 'rlk_mb_inv' in w.body.tags: c.append(('다음 싸움', st, w.vis))
                else:
                    for _ in range(140):
                        if w.idle(): break
                        w.face(); w.lock(True); w.tick()
                    r_ = w.rows[-1]
                    if not w.idle() or not r_['vis'] or r_['inv']: c.append(('다시 싸우지 않는다', {v: r_[v] for v in ('pat', 'opn', 'down', 'grg', 'bk', 'vis', 'inv')}))
                if c: late[tag] = c
    ck(f'{name}: 패턴 {len(KEYS_)}, {n}틱마다 끊어도 다음 틱에 보이고 · 맞을 수 있고 · 스위치 1 · 판정과 날아가던 것이 없다', not bad, f'{len(bad)}곳: {dict(list(bad.items())[:6])}')
    ck(f'{name}: {m}곳에서 오래 돌려도 남는 것이 없고 ' + ('다음 싸움이 처음 값으로 시작한다' if ends else '다시 싸운다'), not late, f'{len(late)}곳: {dict(list(late.items())[:5])}')
    if skipped: note(f'{name}: 맞지 않는 동안의 {skipped}틱은 뺐다')
    return w


def tri_works(w, name):
    r = w.play('tri', perfect('tri'), after=5); ck(f'{name}: 그 뒤에도 패턴이 제대로 돈다', r.hits == list(D['tri']['hits']) and r.tiers == [3] * 3 and r.opening() is not None, (r.hits, r.tiers, r.opening()))


# ===================================================================================================== 부분들
def p_self():
    w = World(); w.ready(); w.begin('tri'); w.run(4); sn = w.snap(); a = [w.tick(f=i == 6) for i in range(60)]; ev = [(e['t'], e['k'], e['n']) for e in w.ev[-80:]]; w.back(sn); b = [w.tick(f=i == 6) for i in range(60)]; ck('담아 두기: 되돌려 다시 돌리면 같은 싸움이 된다', a == b and ev == [(e['t'], e['k'], e['n']) for e in w.ev[-80:]], next(((x, y) for x, y in zip(a, b) if x != y), '')); w.errors()


def skill():
    w = way_part('skill')
    if 'tri' in KEYS_: w.ready(); w.begin('tri'); w.run(9); strike(w, 40); w.run(12); ck('평타에는 끊기지 않는다', w.sc('#pat') == D['tri']['tid'] and any(e['k'] == 'judge' for e in w.ev[-60:]), w.sc('#pat')); tri_works(w, '스킬')
    w.errors()


def down():
    w = way_part('down'); far, up, clips = [], [], []
    for key, pt in (('tri', 10), ('stab', 32), ('wave', 20), ('pass', 26), ('cast', 12)):
        if key not in KEYS_: continue
        w.ready(START[key], wait=2); w.begin(key)
        while w.sc('#pt') < pt: w.face(); w.tick()
        p0, n, e0 = tuple(w.body.pos), 0, len(w.ev); strike(w, 40, skill=1, down=1); w.sc('#kdRe', 'rdm', 0); w.tick()
        while not w.idle() and n < 200: w.tick(); n += 1
        far.append(math.hypot(w.body.pos[0] - p0[0], w.body.pos[2] - p0[2])); up.append(n); clips.append([c for c in (e['n'] for e in w.ev[e0:] if e['k'] == 'play') if c in ('kd_fly', 'down', 'rise')])
    if far:
        ck('넉다운: 3 ~ 7.5칸 뒤로 날아가고 55 ~ 130틱 안에 일어난다', all(3 <= x <= 7.5 for x in far) and all(55 <= x <= 130 for x in up), (fmt(far), up)); ck('넉다운의 클립 kd_fly → down → rise', all(c == ['kd_fly', 'down', 'rise'] for c in clips), clips)
        n = w.sc('#kdRe'); p0 = tuple(w.body.pos); w.run(20); strike(w, 40, skill=1, down=1); w.run(12); ck('넉다운: 일어난 지 얼마 안 되면 다시 넘어지지 않고 비틀거린다', n > 100 and w.sc('#kd') == 0 and math.dist(p0, w.body.pos) < 1.5, (n, w.sc('#kd'), math.dist(p0, w.body.pos))); w.sc('#kdRe', 'rdm', 0)
        w.ready(z=MID[1] - RING + 5); strike(w, 40, skill=1, down=1); w.run(100); ck('넉다운: 경기장 끝에서는 밖으로 나가지 않는다', off(w.body.pos[0], w.body.pos[2]) <= RING, tuple(w.body.pos)); tri_works(w, '넉다운')
    w.errors()


def groggy(): w = way_part('groggy'); tri_works(w, '그로기') if 'tri' in KEYS_ else None; w.errors()
def leave(): w = way_part('leave'); tri_works(w, '돌아온 뒤') if 'tri' in KEYS_ else None; w.errors()
def death(): way_part('death').errors()
def abort(): way_part('abort').errors()
def kill(): way_part('kill').errors()
def reload():
    w = way_part('reload'); w.ready(); cut_reload(w); w.run(5); n = sum(e.alive and API.TAGS['part'] in e.tags for e in w.s.ents); ck('/reload 뒤에 부품이 한 벌만 다시 선다', n in (len(API.PARTS), len(API.PARTS) + 1), n); tri_works(w, '/reload'); w.errors()


def floor(): way_part('floor').errors()


def knee():
    for name, make in (('그로기 동안', lambda w: (cut_groggy(w), w.run(30))), ('넘어져 있는 동안', lambda w: (strike(w, 40, skill=1, down=1), w.run(15))), ('순간이동 중', lambda w: (w.test(98), w.run(4)))):
        w = World(); w.ready(); make(w); seen = watch(w); cut_floor(w); hp = w.B('mhpC'); w.run(20); q = to_scene(w) + seen_why(w, '바닥(60 %)'); ck(f'바닥: {name} 닿아도 넘친 피해는 버려지고 장면 c 가 한 번 불린다', hp == FLOOR and not q and [x for _, x in seen] == ['story/go'], (hp, q, seen))
    # 스토리의 싸움(#flBs fl 1, 시험의 시작이 아니다)도 같은 장면으로 간다. 싸움의 끝은 이제 다섯째 북 뒤다(test_p2.py 의 ends)
    for name, bs in (('시험의 싸움', 0), ('스토리의 싸움', 1)):
        w = World(); w.ready(); w.sc('#flBs', 'fl', bs); w.sc('#mbTest', 'mb', 1 - bs); seen = watch(w); n = len(w.ev); strike(w, 9999); w.run(100); k = [e['n'] for e in w.ev[n:] if e['k'] == 'play']; ck(f'바닥: {name}은 여기서 끝나지 않고 라이덴의 클립은 장면이 맡는다', [x for _, x in seen] == ['story/go'] and w.body is not None and not k and w.sc('#flSt', 'fl') != 7, (seen, k, w.sc('#flSt', 'fl')))
        w.fn('mboss/cleanup'); w.sc('#flBs', 'fl', 0); ck(f'바닥: {name}을 그 뒤에 거두면 남는 것이 없다', w.body is None and not w.left(), w.left()); w.errors()


def uninstall():
    bad = {}; w = World()
    for key in KEYS_:
        fr = film(w, key, far=True)
        for r, sn in fr[2::9]:
            w.back(sn); w.fn('mboss/uninstall', C0); s = w.s; o = {x for _, x in s.scores if x.startswith('rd') and x != 'rd'}; tg = [t for e in s.ents if e.alive for t in e.tags if t.startswith('rlk_rd_') or t.startswith('rlk_mb_b') or t == 'rlk_mb_inv']
            if o or tg or s.storage.get('rlk:rdm') or w.scheds() or s.sc('#btRun', 'tmp') != 0: bad[key, r['pt']] = (sorted(o), tg[:4], bool(s.storage.get('rlk:rdm')), w.scheds(), s.sc('#btRun', 'tmp'))
    ck('uninstall: 언제 지워도 점수판 · 태그 · 저장소 · 예약이 남지 않는다', not bad, (len(bad), dict(list(bad.items())[:4]))); w.errors()
    w = World(boss='scarlet', ready=False); w.fn('mboss/uninstall', C0); ck('라이덴이 한 번도 나오지 않은 월드의 uninstall 도 탈이 없다', not w.s.errors, w.s.errors)


def next_():
    hr = REG['arenas'][next(b['arena'] for b in REG['boss'] if b['id'] == 'scarlet')]          # 홍련은 제 경기장에 선다
    def hers(w, n=30):
        """홍련이 선 뒤 싸움으로 넘기고 n 틱: 그녀의 점수 · 몸 · 태그의 수"""
        s = w.s; w.start('scarlet')
        for _ in range(900):
            if (H.hr(s, '#ph') or 0) == 0 and (s.sc('#sq', 'hr') or 0) >= 1 and w.sc('#mbSt', 'mb') == 0: break
            H.world_sc(s)
        H.call_sc(s, 'core/intro/done'); H.hold(s, True); w.place(2.4, hr['cx'] + .5, hr['cz'] + .5)
        for _ in range(n): full.tick(s)
        b = w.body; skip = {'#clk', '#rec', '#ai_mv', '#ai_t', '#ai_sd'}; sc = {k[0]: v for k, v in s.scores.items() if k[1] == 'hr' and isinstance(k[0], str) and v is not None and k[0] not in skip}
        mb = {k: w.sc(k, 'mb') for k in ('#mbId', '#mbSt', '#mbOn', '#mbLive', '#mbFloor', '#mbNpOwn', '#mbBalOff', '#mbBarOff', '#mbCine', '#mbNoLeash', '#mbPause')}
        return dict(hr=sc, mb=mb, on=s.sc('#btRun', 'tmp'), bal=w.B('bal'), body=sorted(t for t in b.tags), parts=sorted(t for e in s.ents if e.alive for t in e.tags if t.startswith('rlk_hr_') and not t.startswith('rlk_hr_fx')), rd=[t for e in s.ents if e.alive for t in e.tags if t.startswith('rlk_rd_')])
    def fresh(): w = World(boss='scarlet', ready=False); w.fn('mboss/cleanup', C0); w.run(5); return hers(w)          # 라이덴이 나온 적 없는 세계의 홍련
    base = fresh(); w = World(); w.play('tri', perfect('tri'), after=5); w.ready(START['pass'], wait=2); w.begin('pass'); w.run(19); w.fn('boss/test/abort'); w.run(40); got = hers(w)
    diff = {k: ({x: (base[k].get(x), got[k].get(x)) for x in set(base[k]) | set(got[k]) if base[k].get(x) != got[k].get(x)} if isinstance(base[k], dict) else (base[k], got[k])) for k in base if base[k] != got[k]}
    ck('라이덴 다음의 홍련전은 처음부터 홍련만 있던 세계와 같은 값으로 시작한다', not diff, str(diff)[:600]); ck('홍련전에 라이덴의 태그가 없다', not got['rd'], got['rd'][:5])
    s = w.s; H.heal(s); H.start_pattern(s, 1); n0 = len(w.ev); w.run(60); j = [e for e in w.ev[n0:] if e['k'] == 'judge']; ck('홍련의 첫 패턴(a1)이 돈다', len(j) >= 1, j)
    w.fn('boss/test/abort'); w.run(40); w.start(); w.to_fight(); w.lock(True); tri_works(w, '홍련 다음의 라이덴'); w.errors()


for part in PARTS: {'self': p_self, 'next': next_}.get(part, globals().get(part))()
done()
