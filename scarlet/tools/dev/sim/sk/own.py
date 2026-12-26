"""own.py: the H1 world (hrsim) on scarlet's OWN pack (argv[1], default: this one): no rift, no elements. Missing functions run as empty and
are logged in s.missing. Libraries: ../hr/tests/lib (mcsim, fgsim, azsim, cmsim, hrsim) and ../cb/tests/lib (psim only)."""
import sys, time
from pathlib import Path
sys.dont_write_bytecode = True
H0 = Path(__file__).resolve().parent; sys.path.insert(0, str(H0.parent / 'hr' / 'tests' / 'lib'))
import hrsim as H
from hrsim import A, C, C0, Ctx, Ent
sys.path.append(str(H0.parent / 'cb' / 'tests' / 'lib'))        # behind hr/tests/lib: both folders have an mcsim.py
DP = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 and (Path(sys.argv[1]) / 'pack.mcmeta').exists() else H0.parents[3]
def setup(dp=DP, seed=11, hp=8000, cls=None):
    s, zone, pl = A.setup(force=0, lv=15, hp=hp, seed=seed, player_level=15, player_pos=(880.5, 201.0, 12.5), dp=dp, cls=cls or H.H1Sim)
    C.install(s, lv=15, hp=hp)
    s.missing = {}; base = s.load
    def load(fid):
        if fid not in s.cache and not (s.root / (fid.split(':', 1)[1] + '.mcfunction')).exists():
            s.missing[fid] = s.missing.get(fid, 0) + 1; s.cache[fid] = []
        return base(fid)
    s.load = load
    for k in [k for k in s.cache if k.startswith('rlk:room/') or k == 'rlk:cm/hit_pl2']:
        if not (s.root / (k.split(':', 1)[1] + '.mcfunction')).exists(): pass
    s.call('rlk:mboss/init', C0)
    zone.alive = False; s.ents = [e for e in s.ents if e.alive]
    s.cache['rlk:mob/setup'] = ['tag @s add rlk_mob', 'scoreboard players set @s mhpM %d' % hp, 'scoreboard players set @s mhpC %d' % hp, 'function rlk:bal/init']
    s.call('rlk:bal/load', C0); s.call('rlk:diff/apply', C0); s.setsc('#qk', 'opt', 0)          # the numbers of the difficulty (load calls it; load_constants reads only the plain lines of load), the patterns at the ticks of their tables
    s.setsc('#fieldBuilt', 'field', 1); s.setsc(('e', pl.id), 'maxHealth', 268); s.setsc(('e', pl.id), 'curHealth', 268); s.setsc(('e', pl.id), 'pmMoveLock', 0)
    return s, pl
def fight(s, limit=900):
    s.call('rlk:mboss/sp/start', C0, {'id': 'scarlet'})
    ok = H.until_sc(s, lambda s: H.body_of(s) is not None and (H.mb(s, '#mbSt') or 0) == 0 and (H.hr(s, '#ph') or 0) == 0 and (s.sc('#sq', 'hr') or 0) >= 1, limit)
    if ok: H.call_sc(s, 'core/intro/done')
    return ok
if __name__ == '__main__':
    t0 = time.time(); s, pl = setup(); print('setup %.2fs' % (time.time() - t0))
    ok = fight(s); print('fight', ok, 'ticks', s.t, '%.2fs' % (time.time() - t0), 'body', H.body_of(s) and H.body_of(s).pos, 'mbSt', H.mb(s, '#mbSt'), 'ph', H.hr(s, '#ph'))
    print('missing', dict(list(s.missing.items())[:30]))
    print('says', s.tells[-3:])
