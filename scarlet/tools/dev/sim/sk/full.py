"""full.py: scarlet's own pack, the player's REAL input + player/tick and 홍련's REAL fight in one simulated tick (rlk:tick order)."""
from own import *
import psim as PZ, re, math, os
from mcsim import split, Return
KEY = dict(in_f='f', in_b='b', in_l='l', in_r='r', in_jump='j', in_sneak='s', in_sprint='p')
# The key settings of the player (README 11.8), by the environment variable RLK_KEYS: the suites press 'p' = the burst key and 'j' = SPACE, as in the oldest settings (A). C = today's (jump = F, sprint = SPACE,
# sneak = the burst key), B = those of 12-26b (jump = F, sneak = SPACE, sprint = the burst key), D = jump = SPACE, sprint = F, sneak = the burst key
LAYOUT = os.environ.get('RLK_KEYS', 'A'); INPUT = {'A': {}, 'B': {'j': 's'}, 'C': {'j': 'p', 'p': 's'}, 'D': {'p': 's'}}[LAYOUT]
class Full(H.H1Sim):
    def __init__(self, root):
        super().__init__(root); self.keys = set(); self.slot = 0; self.errors = {}; self.log = []; self.look = (); self.pl_ = None
    inv_of, set_slot, c_item, c_clear, c_give = (getattr(PZ.PSim, k) for k in ('inv_of', 'set_slot', 'c_item', 'c_clear', 'c_give'))      # the player's inventory model of cb/tests/lib/psim.py
    def changed(self, where): pass
    def execute(self, t, ctx):
        t = list(t)                                   # `if items|predicate|loaded` and `on` inside a chain: the subcommands before it run first
        for j in range(len(t)):                       # `facing ~x ~y ~z`: a direction relative to the place (the base class knows an entity and absolute numbers)
            if t[j] == 'run': break
            if t[j] == 'facing' and t[j + 1][0] == '~':
                if j: return self.execute(t[:j] + ['run', 'execute'] + t[j:], ctx)
                d = [float(v[1:] or 0) for v in t[1:4]]; c = ctx.copy(rot=(math.degrees(math.atan2(-d[0], d[2])), math.degrees(-math.atan2(d[1], math.hypot(d[0], d[2]) or 1e-9))))
                return self.cmd(t[5:], c) if t[4] == 'run' else self.execute(t[4:], c)
        for j in range(len(t)):
            if t[j] == 'run': break
            if j and ((t[j] in ('if', 'unless') and t[j + 1] in ('items', 'predicate', 'loaded')) or (t[j] == 'on' and t[j + 1] in ('attacker', 'target', 'origin', 'vehicle', 'passengers'))):
                return self.execute(t[:j] + ['run', 'execute'] + t[j:], ctx)
        if t[0] in ('if', 'unless') and t[1] == 'predicate' and t[2].split(':')[1] in KEY: ok, n = KEY[t[2].split(':')[1]] in self.keys, 3
        elif t[0] in ('if', 'unless') and t[1:3] == ['predicate', 'rlk:on_ground']: ok, n = bool(ctx.ex and ctx.ex.data.get('ground', True)), 3
        elif t[0] in ('if', 'unless') and t[1:3] == ['items', 'entity']:
            es = self.select(t[3], ctx) if t[3] != '@s' else [ctx.ex]; p = PZ.parse_pred(t[5])
            ok, n = any(PZ.pred_ok(e.data.get('inv', {}).get(k), p) for e in es if e for k in PZ.slot_names(t[4])), 6
        elif t[0] == 'on':                            # vehicle / passengers = what `ride` made; the other relations: nobody
            es = [e for e in self.ents if e.alive and (ctx.ex is not None) and ((t[1] == 'vehicle' and ctx.ex.data.get('veh') is e) or (t[1] == 'passengers' and e.data.get('veh') is ctx.ex))]
            return max([self.execute(t[2:], ctx.copy(ex=e)) or 0 for e in es] or [0])
        else: return super().execute(t, ctx)
        if ok == (t[0] == 'unless'): return 0
        return self.execute(t[n:], ctx) if len(t) > n else 1
    def cmd(self, t, ctx):
        try:
            if t[0] == 'ride':
                e = (self.select(t[1], ctx) or [None])[0]; v = self.select(t[3], ctx) if t[2] == 'mount' else [None]
                if e is None or not v: return 0
                e.data['veh'] = v[0]; return 1
            if t[:3] == ['data', 'modify', 'entity'] and t[4:] == ['Pos', 'set', 'from', 'entity', '@s', 'Pos']:          # player/shift/put: the avatar goes to a marker's place
                for e in self.select(t[3], ctx): e.pos = tuple(ctx.ex.pos)
                return 1
            if t[:3] == ['data', 'modify', 'storage'] and t[6:8] == ['from', 'entity'] and t[9:] == ['Pos']:          # an entity's place, read into a storage
                e = (self.select(t[8], ctx) if t[8] != '@s' else [ctx.ex])[0]; self.path_set(self.storage.setdefault(t[3], {}), t[4], [float(v) for v in e.pos]); return 1
            if t[0] in ('item', 'clear', 'give'): return {'item': self.c_item, 'clear': self.c_clear, 'give': self.c_give}[t[0]](t, ctx)
            return super().cmd(t, ctx)
        except Return: raise
        except (NotImplementedError, KeyError, IndexError, ValueError, TypeError, AttributeError, RuntimeError, AssertionError) as e:
            k = (self.stack[-1] if self.stack else '', type(e).__name__, str(e)[:60]); self.errors[k] = self.errors.get(k, 0) + 1; return 0
    def select(self, sel, ctx):
        if 'type=minecraft:item,nbt=' in sel:          # weapons on the ground (the simulator itself does not read nbt)
            r = [e for e in super().select(sel.replace(',limit=1', ''), ctx) if ('rlk_off' if 'rlk_off' in sel else 'rlk_ui') in ((e.data.get('inv') or {}).get('contents') or {}).get('c', {}).get('minecraft:custom_data', {})]; return r[:1] if ',limit=1' in sel else r
        m = re.search(r'gamemode=(!?)(\w+)', sel); r = super().select(sel, ctx)
        return r if not m else [e for e in r if (e.data.get('gm', 'adventure') == m[2]) != (m[1] == '!')]
    def data_get(self, toks, ctx):
        if toks[0] == 'entity' and len(toks) > 2 and toks[2] in ('Health', 'foodLevel', 'SelectedItemSlot'):
            return int({'Health': getattr(self, 'vh', 1024.0), 'foodLevel': 20, 'SelectedItemSlot': self.slot}[toks[2]] * float(toks[3] if len(toks) > 3 else 1))
        return super().data_get(toks, ctx)
    def call(self, fid, ctx, macro=None):
        if fid.startswith(self.look): self.log.append((self.t, fid[4:]))
        if fid == 'rlk:player/die': return super(H.ScSim, self).call(fid, ctx, macro)      # the real death path (hrsim models it: s.deaths)
        return super().call(fid, ctx, macro)
SLOT = [0]; _slots = PZ.slot_names
PZ.slot_names = lambda spec: [f'hotbar.{SLOT[0]}'] if spec in ('weapon', 'weapon.mainhand') else _slots(spec)      # the selected slot
TICK = [l for l in (DP / 'data/rlk/function/tick.mcfunction').read_text(encoding='utf-8').split('\n') if l.strip() and not l.startswith('#')]
def L(a, b=None): i = next(i for i, l in enumerate(TICK) if a in l); return TICK[i:(next(j for j, l in enumerate(TICK) if b in l) if b else i) + 1]
PRE, PT, MAIN, NEAR, POST, MAN = L('#now cb run time query', 'player/def/box_end'), L('function rlk:player/tick'), L('function rlk:mboss/main'), L('mboss/near_all'), L('function rlk:player/def/fx/world') + L('player/def/beat/post'), L('atkblock_manage')
def drop(s):
    """the game's drop key = the dodge key (left Shift): the stack leaves the selected slot, is counted (minecraft.drop) and lies on the ground. An empty hand counts nothing: one event a tick"""
    pl = s.pl_; me = ('e', pl.id); it = pl.data.setdefault('inv', {}).pop(f'hotbar.{SLOT[0]}', None)
    if it: e = Ent('item', tuple(pl.pos)); e.data['inv'] = {'contents': it}; s.ents.append(e); s.setsc(me, 'dgKey', (s.sc(me, 'dgKey') or 0) + 1)
def tick(s, keys='', f=False, rc=False, lc=False, slot=None, q=False):          # keys 'p' = the sprint key = the burst key (left Alt), held; q = the drop key = the dodge
    pl = s.pl_; s.t += 1; s.keys = {INPUT.get(k, k) for k in keys}; inv = pl.data.setdefault('inv', {})
    if slot is not None: s.slot = SLOT[0] = slot
    if f:                                                          # F: the client swaps the hands, and sends the input that is on the same key
        s.keys |= {'A': set(), 'B': {'j'}, 'C': {'j'}, 'D': {'p'}}[LAYOUT]
        h, o = f'hotbar.{SLOT[0]}', 'weapon.offhand'; a, b = inv.pop(h, None), inv.pop(o, None)
        if a: inv[o] = a
        if b: inv[h] = b
    if q: drop(s)
    sh = next((e for e in s.ents if e.alive and 'atkBlock' in e.tags), None)
    if sh:
        if rc: sh.data['interaction'] = {'timestamp': s.t}
        if lc: sh.data['attack'] = {'timestamp': s.t}
    for l in PRE + PT: s.cmd(split(l), C0)
    b = H.body_of(s)
    if b is not None and (s.sc(('e', b.id), 'balT') or 0) >= 1 and s.sc('#btHold', 'cb') != 1: s.call('rlk:bal/tick', Ctx(b, tuple(b.pos), tuple(b.rot)))          # the line of mob/tick: the clock of the balance stands still in a held tick
    for l in MAIN + NEAR + POST + MAN: s.cmd(split(l), C0)
    s.run_sched()
def begin():
    s, pl = setup(cls=Full); s.pl_ = pl
    s.setsc('#10', 'tmp', 10)
    for l in (DP / 'data/rlk/function/load.mcfunction').read_text(encoding='utf-8').split('\n'):          # the start values of the dodge key's filter, of the keys and of the held guard
        if ('#dk' in l or re.search(r' #(k[A-Z]|gd)\w* view', l)) and not l.startswith('#'): s.cmd(split(l), C0)
    for k, v in (('#kyP', 1 if LAYOUT in 'CD' else 0), ('#kyQ', 4), ('#kyD', 0)): s.setsc(k, 'opt', v)          # the pack already knows which input the burst key gives (player/key/ask)
    for k in ('rlk:player/die', 'rlk:combat/input/poll_attack', 'rlk:combat/input/poll_right', 'rlk:player/knockback/start'): s.cache.pop(k, None)
    assert fight(s); s.setsc(('e', pl.id), 'pid', 1); s.setsc(('e', pl.id), 'init', 1); s.call('rlk:char/setup', C0); s.call('rlk:player/reset_one', Ctx(pl, tuple(pl.pos), tuple(pl.rot)))
    return s, pl
def hurt(s, dmg, np=0, nd=0, attacker=None):
    """one enemy hit on the player with the real judge (what player/hit_in and mboss/hurt end in): returns the health lost"""
    pl = s.pl_; b = attacker or H.body_of(s); h0 = s.sc(('e', pl.id), 'curHealth')
    for k, v in (('#hcK', 1), ('#hcC', 0), ('#hcNP', np), ('#hcND', nd), ('#dmgIn', dmg)): s.setsc(k, 'tmp', v)
    b.tags.add('rlk_hc_atk'); s.call('rlk:player/take_damage', Ctx(pl, tuple(pl.pos), tuple(pl.rot))); return h0 - s.sc(('e', pl.id), 'curHealth')
