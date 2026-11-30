"""leftovers.py <dp> [sim]: test_flow's whole fight (the real core, a perfect parrier) with a watch on every HELD tick of every
locked sequence: which entities made BEFORE the sequence began are still in the world (fight leftovers), her rig's stored
looks (form / blade / flash) and tags, and the living entities. Scratch tool."""
import sys, re, math, collections
from pathlib import Path
sys.dont_write_bytecode = True
DPARG = sys.argv[1]
SIM = Path(sys.argv[2]) if len(sys.argv) > 2 else Path(__file__).resolve().parents[1] / 'sim'
src = (SIM / 'hr/tests/test_flow.py').read_text(encoding='utf-8')
cut = src.index('def at_cs1(n):')
src = src[:cut]
src = src.replace("HERE = Path(__file__).resolve().parent", f"HERE = Path({str(SIM / 'hr/tests')!r})")
sys.argv = ['test_flow.py', DPARG]
WATCH = collections.OrderedDict()      # (seq id, kind) -> {'first': tick, 'last': tick, 'n': count, 'ex': example}
STATE = {'sqn': 0, 'born': None, 'ids': set()}
hook = '''
_world0 = world
def world(s):
    _world0(s)
    _watch(s)
'''
src = src.replace("\ndef ph(s):", hook + "\n\ndef ph(s):", 1)
def _watch(s):
    import hrsim as H, camsim as CS
    sqn = H.hr(s, '#sqn') or 0
    sq = s.sc('#sq', 'hr') or 0
    if sqn != STATE['sqn'] or (sq <= 1 and STATE.get('lastsq', 0) > 1):
        STATE['sqn'] = sqn
        STATE['ids'] = {e.id for e in s.ents if e.alive} if sqn else set()
        STATE['t0'] = s.t
    STATE['lastsq'] = sq
    if not sqn or not CS.held(s):
        return
    b = H.body_of(s)
    def note(kind, ex=''):
        r = WATCH.setdefault((sqn, kind), {'first': sq, 'last': sq, 'n': 0, 'ex': ex})
        r['last'] = sq; r['n'] += 1
    if b is not None:
        bid = ('e', b.id)
        for k in ('hrRigForm', 'hrRigBl', 'hrRigF'):
            v = s.sc(bid, k) or 0
            if v:
                note(f'her rig: {k} = {v}')
        for tg in ('rlk_hr_ghost',):
            if tg in b.tags:
                note(f'her body tag {tg}')
    for e in s.ents:
        if not e.alive:
            continue
        if e.etype not in ('marker', 'item_display', 'block_display', 'text_display', 'interaction', 'player', 'item', 'experience_orb'):
            note(f'LIVING {e.etype} {sorted(t for t in e.tags if t.startswith("rlk_"))[:5]}')
        if e.id in STATE['ids'] and e.etype in ('item_display', 'block_display', 'text_display', 'item', 'experience_orb'):
            tg = sorted(e.tags)
            if any(t in e.tags for t in ('rlk_hr_part', 'rlk_hr_deco', 'rlk_mb_camx')):
                continue
            d = math.dist(e.pos, s.avatar().pos) if s.avatar() else -1
            note(f'OLD {e.etype} {[t for t in tg if t not in ("rlk_room", "rlk_mb_aux")][:5]}', f'dAv {d:.1f}')
exec(compile(src, 'test_flow_cut', 'exec'), {'__name__': 'flow', '_watch': _watch})
print('==== watch (held ticks only): sequence id, what, first..last #sq, ticks')
for (sqn, kind), r in WATCH.items():
    print(f'  seq {sqn}: {kind}: #sq {r["first"]}..{r["last"]} ({r["n"]} t) {r["ex"]}')
