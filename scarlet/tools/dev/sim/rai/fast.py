"""fast.py: 모의기(mcsim … full)의 셈은 그대로 두고 되풀이하는 일만 적어 둔다: 줄을 토막 내기, 함수에서 쓸 줄 고르기, 아이템의 시험 풀이, 명령을 겹마다 물어보기. lib.py 가 put_on() 을 부른다.

    python3 -B fast.py <팩>          본디 모의기와 같은 싸움을 내는가: 패턴 전부를 하나씩(막거나 맞으며), 끊어 가며 두 번 돌려 견준다

환경변수 RAI_PLAIN=1 이면 lib.py 가 이것도 World 의 지름길도 쓰지 않는다. (처음 만든 이: 틀 rm1/w/t/fast.py)"""
import functools, hashlib, os, re, subprocess, sys, time

ODD = frozenset(('items', 'predicate', 'loaded', 'on', 'summon'))          # 위의 겹들(full · hrsim · cmsim)만 아는 execute 의 하위 명령
FAIL = (NotImplementedError, KeyError, IndexError, ValueError, TypeError, AttributeError, RuntimeError, AssertionError)          # full.Full.cmd 가 삼키고 errors 에 적는 것


def put_on():
    """모의기의 클래스에 지름길을 얹는다"""
    import azsim, full, mcsim
    old = mcsim.split; Full, Sim = full.Full, mcsim.Sim

    @functools.lru_cache(maxsize=200000)
    def toks(s):
        """mcsim.split 과 같은 것: 따옴표가 없는 줄은 빈칸으로 갈라 괄호가 맞을 때까지 다시 잇는다"""
        if '"' in s or "'" in s: return tuple(old(s))
        if '[' not in s and '{' not in s: return tuple(p for p in s.split(' ') if p)
        out, cur = [], None
        for p in s.split(' '):
            if cur is None:
                if '[' not in p and '{' not in p and ']' not in p and '}' not in p:
                    if p: out.append(p)
                    continue
                cur = p
            else: cur += ' ' + p
            if cur.count('[') + cur.count('{') == cur.count(']') + cur.count('}'): out.append(cur); cur = None
        return tuple(out + [cur] if cur else out)
    split = lambda s: list(toks(s))          # noqa: E731   부르는 쪽이 고쳐 쓸 수 있게 늘 새 목록을 준다
    for m in list(sys.modules.values()):
        if getattr(m, 'split', None) is old: m.split = split
    full.PZ.parse_pred = functools.lru_cache(maxsize=5000)(full.PZ.parse_pred); full._slots = functools.lru_cache(maxsize=500)(full._slots)

    whole, inner = Full.execute, azsim.AzSim.execute
    def execute(self, t, ctx):
        """위의 겹들이 아는 하위 명령이 하나도 없으면 바로 azsim 의 것으로"""
        for i, w in enumerate(t):
            if w == 'run': break
            if w in ODD or w == 'facing' and t[i + 1] != 'entity': return whole(self, t, ctx)
        return inner(self, t, ctx)
    Full.execute = execute

    def oops(self, e): k = (self.stack[-1] if self.stack else '', type(e).__name__, str(e)[:60]); self.errors[k] = self.errors.get(k, 0) + 1; return 0
    def one(self): self.ncmd += 1; self.nkit += bool(self._kit_depth)
    def score(self, t, ctx):
        op, h, sc = t[2], t[3], self.scores
        if op in ('set', 'add', 'remove'):
            v = int(t[5])
            for q in (h,) if h[0] == '#' else self.holders(h, ctx): self.setsc(q, t[4], v if op == 'set' else (sc.get((q, t[4])) or 0) + (v if op == 'add' else -v))
            return 1 if h[0] == '@' else self.sc(self.holder(h, ctx), t[4])
        if op == 'get': return self.sc(self.holder(h, ctx), t[4])
        for q in self.holders(h, ctx): sc.pop((q, t[4]), None)
        return 1
    layers = Full.cmd
    def cmd(self, t, ctx):
        """점수 · execute · function · return 은 겹들을 지나지 않는다(세는 것과 예외를 삼키는 것은 겹들과 같다)"""
        k, n = t[0], len(t)
        if k == 'execute' and not (n == 9 and t[1] == 'store' and t[6] == 'if'): f = lambda: self.execute(t[1:], ctx)          # noqa: E731
        elif k == 'scoreboard' and t[1] == 'players' and t[3] != '*' and t[2] in ('set', 'add', 'remove', 'get', 'reset'): f = lambda: score(self, t, ctx)          # noqa: E731
        elif k == 'function' and n == 2: f = lambda: self.call(t[1], ctx, None)          # noqa: E731
        elif k == 'return': one(self); raise mcsim.Return(self.cmd(t[2:], ctx) if t[1] == 'run' else 0 if t[1] == 'fail' else int(t[1]))
        else: return layers(self, t, ctx)
        one(self)
        try: return f()
        except FAIL as e: return oops(self, e)
    Full.cmd = cmd

    lines = {}
    def call(self, fid, ctx, macro=None):
        raw = self.load(fid); got = lines.get(id(raw))
        if got is None or got[0] is not raw: got = lines[id(raw)] = (raw, [s for s in (x.strip() for x in raw) if s and s[0] != '#'])
        try:
            for s in got[1]: self.cmd(split(re.sub(r'\$\((\w+)\)', lambda m: str(macro[m[1]]), s[1:]) if s[0] == '$' else s), ctx)
        except mcsim.Return as r: return r.v
        return 1
    Sim.call = call


def fight():
    """패턴마다 한 번은 끝까지, 한 번은 도중에 스킬로 끊는다. 틱마다의 상태 · 불린 것 · 엔티티의 자리 · 점수 · 모르는 명령을 모두 섞은 값과, 명령의 수(본디 모의기는 앞에 다른 조건이 있는 `if items` 를 둘로 나누어 하나 더 센다)"""
    from lib import API, D, KEYS, START, World, cut_down, cut_skill, perfect, random
    w = World(); h = hashlib.md5(); put = lambda x: h.update(repr(x).encode())          # noqa: E731
    for i, k in enumerate(KEYS):
        random.seed(i); w.s.erng.seed(i); r = w.play(k, perfect(k) if i % 2 else None, shots='F' if D[k]['shots'] else None, after=8, wait=2); put([sorted(x.items()) for x in r.rows]); put([sorted(e.items(), key=str) for e in r.ev])
        w.ready(START[k], wait=2); w.begin(k); w.run(API.ev(API.PAT[k].clip, 'b1') + 2 if i % 3 == 2 and API.PAT[k].clip in API.BLINKS else 14); (cut_skill if i % 2 else cut_down)(w); w.run(9); put(sorted(w.rows[-1].items())); put(sorted(str(e.pos) for e in w.s.ents if e.alive))
    put(sorted((str(k), v) for k, v in w.s.scores.items())); put(sorted(map(str, w.s.errors.items()))); print(h.hexdigest(), len(w.ev), sum(w.cmds))


if __name__ == '__main__':
    if sys.argv[2:] == ['one']: sys.argv = sys.argv[:2]; fight(); sys.exit()
    out = []
    for plain in ('1', ''): t = time.time(); r = subprocess.run([sys.executable, '-B', __file__, sys.argv[1], 'one'], env={**os.environ, 'RAI_PLAIN': plain}, capture_output=True, text=True); out.append((r.stdout.strip() or r.stderr[-900:], round(time.time() - t, 1)))
    a, b = (x.split() for x, _ in out); ok = len(a) == len(b) == 3 and a[:2] == b[:2] and abs(int(a[2]) - int(b[2])) < 40; print('ok  ' if ok else 'FAIL', f'지름길이 본디 모의기와 같은 싸움을 낸다: {out[0][1]}초 → {out[1][1]}초', '' if ok else out); print(f'{ok:d} ok, {not ok:d} fail'); sys.exit(not ok)
