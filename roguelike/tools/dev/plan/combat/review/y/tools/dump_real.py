"""dump_real.py <dp> [sim]: the REAL core in the simulator: rift -> intro -> fight (a few ticks) -> kill -> ending; every entity
alive at ending ticks 100 and 650 (type, tags, place relative to her body / the avatar, the looks that draw)."""
import sys, math, json
from pathlib import Path
sys.dont_write_bytecode = True
SIM = Path(sys.argv[2]) if len(sys.argv) > 2 else Path(__file__).resolve().parents[1] / 'sim'
sys.path.insert(0, str(SIM / 'hr/tests/lib')); sys.path.insert(0, str(SIM / 'hr/h2'))
DP = Path(sys.argv[1]).resolve()
sys.path.insert(0, str(DP / 'tools'))
import hrsim as H, camsim as CS, seqsim as Q
s, pl = Q.setup(DP)
assert Q.fight(s, park=False)
t = 0
while (H.mb(s, '#mbSt') or 0) == 0 and t < 1500:
    CS.world(s); t += 1
print('intro over after', t, 'ticks; phase', s.sc('#ph', 'hr'))
CS.run(s, 40)
def dump(label):
    b, av = H.body_of(s), s.avatar()
    print('==', label, '#sq', s.sc('#sq', 'hr'), '#sqn', s.sc('#sqn', 'hr'), 'held', CS.held(s))
    rows = {}
    for e in s.ents:
        if not e.alive: continue
        db = math.dist(e.pos, b.pos) if b else -1
        da = math.dist(e.pos, av.pos) if av else -1
        d = e.data if isinstance(getattr(e, 'data', None), dict) else {}
        look = {k: d[k] for k in ('Glowing', 'glow_color_override', 'view_range', 'background', 'Invisible', 'profile', 'equipment', 'active_effects') if k in d}
        it = d.get('item') if isinstance(d.get('item'), dict) else None
        if it:
            look['model'] = (it.get('components') or {}).get('minecraft:item_model', it.get('id'))
        if 'text' in d: look['text'] = str(d['text'])[:40]
        if 'block_state' in d: look['block'] = d['block_state']
        key = (e.etype, tuple(sorted(e.tags))[:6])
        rows.setdefault(key, []).append((round(db, 1), round(da, 1), json.dumps(look, ensure_ascii=False)[:150]))
    for (et, tg), v in sorted(rows.items()):
        print(f'  {et:14s} x{len(v):<3d} dBody {min(x[0] for x in v)}..{max(x[0] for x in v)} dAv {min(x[1] for x in v)}..{max(x[1] for x in v)}  {",".join(tg)}  {v[0][2]}')
dump('fight tick 40')
H.hold(s, True)
H.kill(s, pl)
t = 0
while (H.mb(s, '#mbLive') or 0) == 1 and t < 1700:
    CS.world(s); t += 1
    if s.sc('#sqn', 'hr') and (s.sc('#sq', 'hr') or 0) in (100, 650) and t < 1400:
        dump(f'after the kill, world tick {t}')
