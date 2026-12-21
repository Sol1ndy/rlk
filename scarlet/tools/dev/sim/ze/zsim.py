#!/usr/bin/env python3
"""zsim.py (round Z, lane ZE): the whole `rlk:tick` in the offline interpreter, for profiling and for before / after traces.

PSim (cb/tests/lib/psim.py: mcsim + player inventory + per-function attribution) with what the engine's every-tick path
needs on top: entity NBT (summon SNBT, data get / modify / merge / remove entity, `if data entity`, `nbt=`), riding
(`ride`, `execute on passengers|vehicle|target|attacker`, summon Passengers), attributes, effects, teams, game time, the
input predicates (rlk:in_*), a block world (setblock / fill / `if block` with the datapack's block tags), a seeded
`random value`, `schedule`, a small physics step (Motion, riders follow the vehicle), and COST COUNTERS next to the
command count:

  cmds      commands run (every `run` target and every top-level line counts one, as PSim)
  scans     `@e` / `@n` selector evaluations that are not bounded by distance / a volume (the game walks every loaded entity
            of the dimension unless `limit=` without `sort=` lets it stop at the first match)
  visits    entities those scans looked at (first match + 1 for `limit=1` without a sort, else all)
  near      bounded `@e` evaluations (distance= / dx..: the game only walks the entity sections in the box)
  nbt_r / nbt_w        entity NBT reads / writes on non-player entities (a read serialises the whole entity)
  pnbt_r / pnbt_w      the same on a player (inventory, attributes, effects, recipe book ...: by far the dearest read)
  macro     macro function instantiations; macro_new = of those, with an argument set not seen before for that function
            (the game caches the last 8 instantiations per function: a new set is parsed again)
  summon / kill        entities created / removed
  blocks    block positions written by setblock / fill (volume), fills = fill commands
  particle / sound / text   particle, playsound, title / tellraw / bossbar commands
  attr      attribute writes, items = player slot writes, if_items = `if items` tests
  nbt_wc    of nbt_w: the writes that changed something (the entity is loaded from the new NBT: a second full pass,
            and for anything a client sees, its synced data goes out)
  tp        entities moved by tp / rotate
  pkt       commands that make the server send something to the client: particle, playsound, title / tellraw / bossbar,
            tp / rotate of a non-marker entity that really moved, a changed NBT write on a non-marker entity, summon /
            kill of a non-marker entity, a player slot write, an attribute write. (What the entity tracker sends for
            entities that move by themselves is not in this number.)

Nothing here is shipped: tools/dev/sim/ze is a test tool (README 0-8). Run from a copy outside the datapack.
"""
import collections
import copy
import json
import math
import random
import re
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / 'cb' / 'tests' / 'lib'))
import mcsim  # noqa: E402
import psim  # noqa: E402
from psim import PSim, Ent, Ctx, split, snbt_parse, snbt_dump, Byte  # noqa: E402

NONLIVING = {'item_display', 'block_display', 'text_display', 'interaction', 'marker', 'item', 'experience_orb', 'arrow',
             'area_effect_cloud', 'item_frame', 'glow_item_frame', 'painting', 'falling_block', 'tnt', 'snowball',
             'small_fireball', 'fireball', 'lightning_bolt', 'firework_rocket', 'evoker_fangs', 'shulker_bullet',
             'spectral_arrow', 'trident', 'wind_charge', 'end_crystal', 'block_marker'}
HITBOX = {'player': (0.6, 1.8), 'mannequin': (0.6, 1.8), 'zombie': (0.6, 1.95), 'husk': (0.6, 1.95), 'skeleton': (0.6, 1.99),
          'armor_stand': (0.5, 1.975), 'marker': (0.0, 0.0), 'item_display': (0.0, 0.0), 'block_display': (0.0, 0.0),
          'text_display': (0.0, 0.0), 'item': (0.25, 0.25), 'slime': (0.52, 0.52), 'silverfish': (0.4, 0.3),
          'vindicator': (0.6, 1.95), 'pillager': (0.6, 1.95), 'iron_golem': (1.4, 2.7), 'wolf': (0.6, 0.85)}
ATTR_DEF = {'max_health': 20.0, 'movement_speed': 0.1, 'scale': 1.0, 'knockback_resistance': 0.0, 'follow_range': 32.0,
            'jump_strength': 0.42, 'gravity': 0.08, 'attack_damage': 2.0, 'step_height': 0.6, 'armor': 0.0,
            'safe_fall_distance': 3.0, 'fall_damage_multiplier': 1.0, 'explosion_knockback_resistance': 0.0,
            'attack_speed': 4.0, 'block_interaction_range': 4.5, 'entity_interaction_range': 3.0, 'camera_distance': 4.0,
            'waypoint_transmit_range': 0.0, 'attack_knockback': 0.0, 'water_movement_efficiency': 0.0}
OUT_CMDS = {'particle': 'particle', 'playsound': 'sound', 'stopsound': 'sound', 'title': 'text', 'tellraw': 'text',
            'bossbar': 'text'}
TICK_HOOKS = []         # called with the sim at the end of every tick (ztrace.py)
COUNTERS = ('cmds', 'scans', 'visits', 'near', 'nbt_r', 'nbt_w', 'nbt_wc', 'pnbt_r', 'pnbt_w', 'macro', 'macro_new', 'summon',
            'kill', 'blocks', 'fills', 'particle', 'sound', 'text', 'tp', 'attr', 'items', 'if_items', 'forceload', 'pkt')
DISPLAYS = ('item_display', 'block_display', 'text_display')


def _sel_parse(sel):
    m = re.match(r'^@([aesprn])(?:\[(.*)\])?$', sel, re.S)
    if not m:
        return None
    kind, body = m.group(1), m.group(2) or ''
    args, depth, cur, q = [], 0, '', None
    for c in body:
        if q:
            cur += c
            if c == q:
                q = None
            continue
        if c in '"\'':
            q = c
        elif c in '{[':
            depth += 1
        elif c in '}]':
            depth -= 1
        if c == ',' and depth == 0:
            args.append(cur)
            cur = ''
        else:
            cur += c
    if cur.strip():
        args.append(cur)
    out = []
    for a in args:
        k, _, v = a.partition('=')
        out.append((k.strip(), v.strip()))
    return kind, out


def _rng(v):
    """'a..b' | 'a..' | '..b' | 'a' -> (lo, hi) floats."""
    if '..' in v:
        lo, hi = v.split('..')
        return (float(lo) if lo else -1e18, float(hi) if hi else 1e18)
    return float(v), float(v)


class ZSim(PSim):
    def __init__(self, root, seed=1):
        super().__init__(root)
        self.gt = 1000                       # game time
        self.rng = random.Random(seed)
        self.blocks = {}
        self.block_default = 'minecraft:air'
        self.inputs = set()                  # {'f','b','l','r','jump','sneak','sprint'}: the rlk:in_* predicates
        self.cost = collections.Counter()
        self.fcost = collections.defaultdict(collections.Counter)   # fid -> Counter (self, for the non-command counters)
        self.out = []                        # this tick's presentation commands (resolved), for traces
        self.sched = []                      # (due gt, fid)
        self.selcache = {}
        self.tagcache = {}
        self.teams = {}
        self.macro_seen = collections.defaultdict(set)
        self.trace_out = False
        self.criteria = {}
        self.dp = Path(root).parents[2]      # <dp>/data/rlk/function -> <dp>
        self.physics_on = True
        self.forceloaded = []

    # ------------------------------------------------------------ counters
    def bump(self, k, n=1):
        self.cost[k] += n
        if self.stack:
            self.fcost[self.stack[-1]][k] += n

    def _nbt_touch(self, e, write=False):
        if e is None:
            return
        p = 'p' if e.etype == 'player' else ''
        self.bump(p + ('nbt_w' if write else 'nbt_r'))

    # ------------------------------------------------------------ entities
    def ent_init(self, e):
        if not hasattr(e, 'nbt'):
            e.nbt = {}
            e.attrs = {}
            e.effects = {}
            e.vehicle = None
            e.riders = []
            e.team = None
            e.motion = [0.0, 0.0, 0.0]
            e.ground = True
            e.gamemode = 'adventure' if e.etype == 'player' else None
            e.data.setdefault('hb', HITBOX.get(e.etype, (0.6, 1.8)))
            if e.etype not in NONLIVING:
                e.nbt.setdefault('Health', 20.0)
        return e

    def add_ent(self, etype, pos, rot=(0.0, 0.0), tags=(), nbt=None):
        e = Ent(etype, pos, rot, tags)
        self.ent_init(e)
        if nbt:
            self._apply_nbt(e, nbt, summon=True)
        self.ents.append(e)
        return e

    def _apply_nbt(self, e, nbt, summon=False):
        for k, v in nbt.items():
            if k == 'Tags':
                e.tags = set(v) if summon else set(v)
            elif k == 'Rotation':
                e.rot = [float(v[0]), float(v[1])]
            elif k == 'Pos':
                e.pos = [float(x) for x in v]
            elif k == 'Motion':
                e.motion = [float(x) for x in v]
            elif k == 'Passengers':
                for pn in v:
                    pn = dict(pn)
                    r = self.add_ent(str(pn.pop('id')).replace('minecraft:', ''), tuple(e.pos), (0.0, 0.0), (), pn)
                    self._mount(r, e)
                    self.bump('summon')
            elif k == 'OnGround':
                e.ground = bool(v)
            elif isinstance(v, dict) and isinstance(e.nbt.get(k), dict) and not summon:
                self._merge(e.nbt[k], v)
            else:
                e.nbt[k] = copy.deepcopy(v)
        if summon and e.etype not in NONLIVING and 'Health' not in nbt:
            e.nbt['Health'] = 20.0

    @staticmethod
    def _merge(dst, src):
        for k, v in src.items():
            if isinstance(v, dict) and isinstance(dst.get(k), dict):
                ZSim._merge(dst[k], v)
            else:
                dst[k] = copy.deepcopy(v)

    def _mount(self, r, v):
        self._dismount(r)
        r.vehicle = v
        v.riders.append(r)
        r.pos = list(v.pos)

    def _dismount(self, r):
        if getattr(r, 'vehicle', None) is not None:
            if r in r.vehicle.riders:
                r.vehicle.riders.remove(r)
            r.vehicle = None

    def ent_view(self, e):
        """The entity's NBT as `data get entity` sees it (live fields merged in)."""
        d = dict(e.nbt)
        d['Pos'] = [float(x) for x in e.pos]
        d['Rotation'] = [float(e.rot[0]), float(e.rot[1])]
        d['Motion'] = [float(x) for x in e.motion]
        d['OnGround'] = Byte(1 if e.ground else 0)
        d['Tags'] = sorted(e.tags)
        if e.etype == 'player':
            d.setdefault('foodLevel', 20)
            d.setdefault('Health', 20.0)
            d['active_effects'] = [dict(id=k, **v) for k, v in e.effects.items()]
            inv = e.data.get('inv', {})
            if inv.get('hotbar.0'):
                d['SelectedItem'] = {'id': inv['hotbar.0']['id'], 'count': inv['hotbar.0'].get('count', 1),
                                     'components': inv['hotbar.0'].get('c', {})}
        elif e.effects:
            d['active_effects'] = [dict(id=k, **v) for k, v in e.effects.items()]
        return d

    def _ents_of(self, tok, ctx):
        if tok == '@s':
            return [ctx.ex] if ctx.ex is not None and ctx.ex.alive else []
        return self.select(tok, ctx)

    def kill_ent(self, e):
        if not e.alive:
            return
        e.alive = False
        self.bump('kill')
        if e.etype != 'marker':
            self.bump('pkt')
        self._dismount(e)
        for r in list(getattr(e, 'riders', [])):
            r.vehicle = None
        e.riders = []

    # ------------------------------------------------------------ selectors
    def type_in(self, etype, v):
        if v.startswith('#'):
            key = v
            if key not in self.tagcache:
                ns, _, name = v[1:].partition(':')
                p = self.dp / 'data' / ns / 'tags' / 'entity_type' / (name + '.json')
                vals = set()
                if p.exists():
                    for x in json.loads(p.read_text())['values']:
                        x = x['id'] if isinstance(x, dict) else x
                        vals.add(x.replace('minecraft:', ''))
                self.tagcache[key] = vals
            return etype in self.tagcache[key]
        return etype == v.replace('minecraft:', '')

    def select(self, sel, ctx):
        ps = self.selcache.get(sel)
        if ps is None:
            ps = self.selcache[sel] = _sel_parse(sel)
        kind, args = ps
        if kind == 's':
            res = [ctx.ex] if ctx.ex is not None and ctx.ex.alive else []
        elif kind in 'apr':
            res = [e for e in self.ents if e.alive and e.etype == 'player']
        else:
            res = [e for e in self.ents if e.alive]
        total = len(res)
        limit, sort = None, None
        vol = {}
        bounded = False
        for k, v in args:
            if k in ('x', 'y', 'z', 'dx', 'dy', 'dz'):
                vol[k] = float(v)
        org = (vol.get('x', ctx.pos[0]), vol.get('y', ctx.pos[1]), vol.get('z', ctx.pos[2]))
        if any(k in vol for k in ('dx', 'dy', 'dz')):
            bounded = True
            d = [vol.get('dx', 0.0), vol.get('dy', 0.0), vol.get('dz', 0.0)]
            lo = [org[i] + min(0, d[i]) for i in range(3)]
            hi = [org[i] + max(0, d[i]) + 1 for i in range(3)]

            def hit(e):
                hw, hh = e.data.get('hb', (0.6, 1.8))
                sc = self.attr_get(e, 'scale') if getattr(e, 'attrs', None) else 1.0
                hw, hh = hw * sc, hh * sc
                return (e.pos[0] - hw / 2 < hi[0] and e.pos[0] + hw / 2 > lo[0] and e.pos[1] < hi[1] and e.pos[1] + hh > lo[1]
                        and e.pos[2] - hw / 2 < hi[2] and e.pos[2] + hw / 2 > lo[2])
            res = [e for e in res if hit(e)]
        for k, v in args:
            if not res and k not in ('limit', 'sort'):
                continue
            if k == 'tag':
                if v.startswith('!'):
                    v = v[1:]
                    res = [e for e in res if v not in e.tags] if v else [e for e in res if e.tags]
                else:
                    res = [e for e in res if v in e.tags] if v else [e for e in res if not e.tags]
            elif k == 'type':
                if v.startswith('!'):
                    res = [e for e in res if not self.type_in(e.etype, v[1:])]
                else:
                    res = [e for e in res if self.type_in(e.etype, v)]
            elif k == 'limit':
                limit = int(v)
            elif k == 'sort':
                sort = v
            elif k == 'distance':
                bounded = True
                lo_, hi_ = _rng(v)
                res = [e for e in res if lo_ <= math.dist(e.pos, org) <= hi_]
            elif k == 'scores':
                for kv in v.strip('{}').split(','):
                    if not kv.strip():
                        continue
                    o, r = kv.split('=')
                    neg = r.startswith('!')
                    if neg:
                        r = r[1:]
                    res = [e for e in res if self.in_range(self.sc(('e', e.id), o.strip()), r) != neg]
            elif k == 'nbt':
                neg = v.startswith('!')
                pat = snbt_parse(v[1:] if neg else v)
                keep = []
                for e in res:
                    self._nbt_touch(e)
                    if psim.nbt_match(self.ent_view(e), pat) != neg:
                        keep.append(e)
                res = keep
            elif k == 'team':
                if v.startswith('!'):
                    v = v[1:]
                    res = [e for e in res if (getattr(e, 'team', None) != v) if v] if v else [e for e in res if getattr(e, 'team', None)]
                else:
                    res = [e for e in res if getattr(e, 'team', None) == v] if v else [e for e in res if not getattr(e, 'team', None)]
            elif k == 'gamemode':
                if v.startswith('!'):
                    res = [e for e in res if getattr(e, 'gamemode', None) != v[1:]]
                else:
                    res = [e for e in res if getattr(e, 'gamemode', None) == v]
            elif k == 'name':
                res = [e for e in res if e.data.get('name') == v.strip('"')]
            elif k in ('x_rotation', 'y_rotation'):
                lo_, hi_ = _rng(v)
                j = 1 if k == 'x_rotation' else 0
                res = [e for e in res if lo_ <= e.rot[j] <= hi_]
            elif k == 'predicate':
                neg = v.startswith('!')
                res = [e for e in res if self.predicate(v[1:] if neg else v, e) != neg]
            elif k in ('dx', 'dy', 'dz', 'x', 'y', 'z'):
                pass
            else:
                raise NotImplementedError('selector arg ' + k)
        if kind == 'p' or kind == 'n':
            sort = sort or 'nearest'
            limit = limit or 1
        if kind == 'r':
            sort, limit = 'random', limit or 1
        # cost
        if kind in 'en':
            if bounded:
                self.bump('near')
            else:
                self.bump('scans')
                if limit and sort in (None, 'arbitrary') and len(res) >= limit:
                    first = res[limit - 1]
                    n = 0
                    for e in self.ents:
                        if e.alive:
                            n += 1
                            if e is first:
                                break
                    self.bump('visits', n)
                else:
                    self.bump('visits', total)
        if sort == 'nearest':
            res.sort(key=lambda e: math.dist(e.pos, org))
        elif sort == 'furthest':
            res.sort(key=lambda e: -math.dist(e.pos, org))
        elif sort == 'random':
            res = list(res)
            self.rng.shuffle(res)
        if limit:
            res = res[:limit]
        return res

    def predicate(self, name, e):
        m = re.match(r'^rlk:in_(\w+)$', name)
        if m:
            return e is not None and e.etype == 'player' and m.group(1) in self.inputs
        return False

    # ------------------------------------------------------------ blocks
    def bpos(self, p):
        return (math.floor(p[0]), math.floor(p[1]), math.floor(p[2]))

    def block_at(self, p):
        return self.blocks.get(self.bpos(p), self.block_default)

    def block_tag(self, tag):
        if tag not in self.tagcache:
            ns, _, name = tag.partition(':')
            p = self.dp / 'data' / ns / 'tags' / 'block' / (name + '.json')
            ids, subs = set(), []
            if p.exists():
                for x in json.loads(p.read_text())['values']:
                    x = x['id'] if isinstance(x, dict) else x
                    if x.startswith('#'):
                        subs.append(x[1:])
                    else:
                        ids.add(x)
            self.tagcache[tag] = (ids, subs)
        return self.tagcache[tag]

    VANILLA_TAGS = {
        'minecraft:air': lambda b: b.endswith(':air') or b.endswith('_air'),
        'minecraft:replaceable': lambda b: b.endswith(':air') or b.endswith('_air') or b in (
            'minecraft:water', 'minecraft:lava', 'minecraft:short_grass', 'minecraft:tall_grass', 'minecraft:fern',
            'minecraft:snow', 'minecraft:fire', 'minecraft:light', 'minecraft:structure_void', 'minecraft:dead_bush'),
        'minecraft:leaves': lambda b: b.endswith('_leaves'),
        'minecraft:slabs': lambda b: b.endswith('_slab'),
        'minecraft:fences': lambda b: b.endswith('_fence'),
        'minecraft:walls': lambda b: b.endswith('_wall'),
        'minecraft:stairs': lambda b: b.endswith('_stairs'),
        'minecraft:buttons': lambda b: b.endswith('_button'),
        'minecraft:wool_carpets': lambda b: b.endswith('_carpet') and 'moss' not in b,
        'minecraft:rails': lambda b: b.endswith('rail'),
        'minecraft:small_flowers': lambda b: b in ('minecraft:dandelion', 'minecraft:poppy', 'minecraft:blue_orchid',
                                                    'minecraft:allium', 'minecraft:azure_bluet', 'minecraft:oxeye_daisy',
                                                    'minecraft:cornflower', 'minecraft:lily_of_the_valley',
                                                    'minecraft:torchflower') or b.endswith('_tulip'),
        'minecraft:flowers': lambda b: b.endswith('_tulip') or b in ('minecraft:dandelion', 'minecraft:poppy'),
        'minecraft:bars': lambda b: b.endswith('_bars'),
        'minecraft:impermeable': lambda b: b.endswith('glass') or b == 'minecraft:barrier',
        'minecraft:signs': lambda b: b.endswith('_sign'),
        'minecraft:banners': lambda b: b.endswith('_banner'),
        'minecraft:trapdoors': lambda b: b.endswith('_trapdoor'),
        'minecraft:doors': lambda b: b.endswith('_door'),
        'minecraft:pressure_plates': lambda b: b.endswith('_pressure_plate'),
        'minecraft:candles': lambda b: b.endswith('candle'),
        'minecraft:saplings': lambda b: b.endswith('_sapling'),
        'minecraft:crops': lambda b: b in ('minecraft:wheat', 'minecraft:carrots', 'minecraft:potatoes', 'minecraft:beetroots'),
        'minecraft:corals': lambda b: 'coral' in b and 'block' not in b,
        'minecraft:climbable': lambda b: b in ('minecraft:ladder', 'minecraft:vine'),
        'minecraft:fence_gates': lambda b: b.endswith('_fence_gate'),
    }

    def block_is(self, bid, pred):
        pid = pred.split('[', 1)[0].split('{', 1)[0]
        if pid.startswith('#'):
            tag = pid[1:]
            if ':' not in tag:
                tag = 'minecraft:' + tag
            f = self.VANILLA_TAGS.get(tag)
            if f is not None and tag.startswith('minecraft:') and not (self.dp / 'data/minecraft/tags/block' / (tag[10:] + '.json')).exists():
                return f(bid)
            ids, subs = self.block_tag(tag)
            return bid in ids or any(self.block_is(bid, '#' + s) for s in subs)
        if ':' not in pid:
            pid = 'minecraft:' + pid
        return bid == pid

    def block_test(self, pos, pred):
        full = self.block_at(pos)
        bid = full.split('[', 1)[0].split('{', 1)[0]
        if '[' in pred and not pred.startswith('#'):
            want = pred[pred.index('['):].split(']')[0] + ']'
            if want != '[]' and want not in full:
                # every listed state must be present
                have = full[full.index('[') + 1:full.index(']')].split(',') if '[' in full else []
                if not all(s in have for s in want[1:-1].split(',')):
                    return False
        return self.block_is(bid, pred)

    def set_block(self, p, bid):
        if ':' not in bid.split('[', 1)[0]:
            bid = 'minecraft:' + bid
        if bid.split('[', 1)[0] == self.block_default:
            self.blocks.pop(p, None)
        else:
            self.blocks[p] = bid

    def solid(self, p):
        b = self.block_at(p).split('[', 1)[0]
        return not (b.endswith(':air') or b.endswith('_air') or b in ('minecraft:light', 'minecraft:structure_void')
                    or self.block_is(b, '#rlk:view_pass') and not b.endswith('_slab') and not b.endswith('_leaves')
                    and not b.endswith('_fence') and b != 'minecraft:barrier' and not b.endswith('glass'))

    # ------------------------------------------------------------ attributes
    def attr_get(self, e, name, base=False):
        name = name.replace('minecraft:', '')
        a = e.attrs.get(name)
        b = a['base'] if a and a.get('base') is not None else ATTR_DEF.get(name, 0.0)
        if base or not a:
            return b
        v = b
        mods = a.get('mods', {})
        v += sum(m[0] for m in mods.values() if m[1] == 'add_value')
        v += b * sum(m[0] for m in mods.values() if m[1] == 'add_multiplied_base')
        for m in mods.values():
            if m[1] == 'add_multiplied_total':
                v *= 1 + m[0]
        return v

    def c_attribute(self, t, ctx):
        ents = self._ents_of(t[1], ctx)
        if not ents:
            return 0
        e = ents[0]
        name = t[2].replace('minecraft:', '')
        a = e.attrs.setdefault(name, {'base': None, 'mods': {}})
        op = t[3]
        if op == 'get':
            return int(self.attr_get(e, name) * (float(t[4]) if len(t) > 4 else 1.0))
        if op == 'base':
            if t[4] == 'get':
                return int(self.attr_get(e, name, base=True) * (float(t[5]) if len(t) > 5 else 1.0))
            self.bump('attr')
            self.bump('pkt')
            if t[4] == 'set':
                a['base'] = float(t[5])
            elif t[4] == 'reset':
                a['base'] = None
            return 1
        if op == 'modifier':
            if t[4] == 'add':
                if t[5] in a['mods']:
                    return 0                      # already present: the command fails
                self.bump('attr')
                self.bump('pkt')
                a['mods'][t[5]] = (float(t[6]), t[7])
                return 1
            if t[4] == 'remove':
                if t[5] not in a['mods']:
                    return 0
                self.bump('attr')
                self.bump('pkt')
                del a['mods'][t[5]]
                return 1
            if t[4] == 'value':
                m = a['mods'].get(t[6])
                return int(m[0] * (float(t[7]) if len(t) > 7 else 1.0)) if m else 0
        return 1

    # ------------------------------------------------------------ entity NBT
    def ent_get(self, e, path):
        self._nbt_touch(e)
        view = self.ent_view(e)
        sl = mcsim.nbt_slots(view, mcsim.nbt_nodes(path))
        if not sl:
            raise KeyError(path)
        c, k = sl[0]
        return view if c is None else c[k]

    def ent_has(self, e, path):
        self._nbt_touch(e)
        try:
            return bool(mcsim.nbt_slots(self.ent_view(e), mcsim.nbt_nodes(path)))
        except (KeyError, IndexError, TypeError, ValueError):
            return False

    def ent_set(self, e, path, val, force=False):
        """data modify entity <e> <path> set value <val> (returns 1 if something changed)."""
        self._nbt_touch(e, write=True)
        view = self.ent_view(e)
        before = snbt_dump(view)
        nodes = mcsim.nbt_nodes(path)
        obj = view
        for node in nodes[:-1]:
            if node[0] == 'k' and node[2] is None and isinstance(obj, dict):
                if node[1] not in obj:
                    obj[node[1]] = {}
                elif isinstance(obj[node[1]], (dict, list)) and obj[node[1]] is e.nbt.get(node[1]) is not None:
                    pass
                obj = obj[node[1]]
            else:
                sl = mcsim.nbt_slots(obj, [node])
                if not sl:
                    return 0
                c, k = sl[0]
                obj = c[k] if c is not None else obj
        last = nodes[-1]
        val = copy.deepcopy(val)
        if last[0] == 'k' and last[2] is None:
            obj[last[1]] = val
        else:
            sl = mcsim.nbt_slots(obj, [last])
            if not sl:
                return 0
            for c, k in sl:
                c[k] = val
        self._commit(e, view)
        ch = 0 if snbt_dump(self.ent_view(e)) == before else 1
        if ch or force:
            self._nbt_changed(e, ch)
        return ch

    def _nbt_changed(self, e, real=1):
        if e.etype != 'player':
            self.bump('nbt_wc')
        if real and e.etype != 'marker':
            self.bump('pkt')

    def _commit(self, e, view):
        e.pos = [float(x) for x in view.pop('Pos')]
        r = view.pop('Rotation')
        e.rot = [float(r[0]), float(r[1])]
        e.motion = [float(x) for x in view.pop('Motion')]
        e.ground = bool(view.pop('OnGround'))
        e.tags = set(view.pop('Tags'))
        view.pop('active_effects', None)
        if e.etype == 'player':
            view.pop('SelectedItem', None)
        e.nbt = view

    def ent_remove(self, e, path):
        self._nbt_touch(e, write=True)
        view = self.ent_view(e)
        try:
            slots = [(c, k) for c, k in mcsim.nbt_slots(view, mcsim.nbt_nodes(path)) if c is not None]
        except (KeyError, IndexError, TypeError, ValueError):
            slots = []
        for c, k in sorted(slots, key=lambda ck: ck[1] if isinstance(ck[1], int) else 0, reverse=True):
            del c[k]
        for k in ('Pos', 'Rotation', 'Motion', 'OnGround', 'Tags'):
            if k not in view:
                view[k] = self.ent_view(e)[k]
        self._commit(e, view)
        if slots:
            self._nbt_changed(e)
        return len(slots)

    def _value_of(self, t, i, ctx):
        """`value <snbt>` | `from storage|entity ..` | `string ..` at t[i] -> (ok, value)."""
        if t[i] == 'value':
            return True, self.snbt(' '.join(t[i + 1:]))
        if t[i] == 'from':
            try:
                if t[i + 1] == 'storage':
                    st = self.storage.get(t[i + 2], {})
                    return True, (self.path_get(st, t[i + 3]) if len(t) > i + 3 else st)
                es = self._ents_of(t[i + 2], ctx)
                if not es:
                    return False, None
                if len(t) > i + 3:
                    return True, self.ent_get(es[0], t[i + 3])
                self._nbt_touch(es[0])
                return True, self.ent_view(es[0])
            except (KeyError, IndexError, TypeError, ValueError):
                return False, None
        if t[i] == 'string':
            try:
                if t[i + 1] == 'storage':
                    src = self.path_get(self.storage[t[i + 2]], t[i + 3])
                else:
                    src = self.ent_get(self._ents_of(t[i + 2], ctx)[0], t[i + 3])
            except (KeyError, IndexError, TypeError, ValueError):
                return False, None
            src = src if isinstance(src, str) else snbt_dump(src, top=True)
            a = int(t[i + 4]) if len(t) > i + 4 else 0
            b = int(t[i + 5]) if len(t) > i + 5 else len(src)
            return True, src[a:b]
        raise NotImplementedError(t[i])

    def c_data(self, t, ctx):
        op, kind = t[1], t[2]
        if kind == 'entity':
            es = self._ents_of(t[3], ctx)
            if not es:
                return 0
            e = es[0]
            if op == 'get':
                if len(t) < 5:
                    self._nbt_touch(e)
                    return 1
                try:
                    v = self.ent_get(e, t[4])
                except (KeyError, IndexError, TypeError, ValueError):
                    return 0
                scale = float(t[5]) if len(t) > 5 else 1.0
                if isinstance(v, (list, dict, str)):
                    return len(v)
                return math.floor(float(v) * scale)
            if op == 'merge':
                self._nbt_touch(e, write=True)
                before = snbt_dump(self.ent_view(e))
                self._apply_nbt(e, self.snbt(' '.join(t[4:])))
                ch = 0 if snbt_dump(self.ent_view(e)) == before else 1
                if ch:
                    self._nbt_changed(e)
                return ch
            if op == 'remove':
                return self.ent_remove(e, t[4])
            if op == 'modify':
                path, act = t[4], t[5]
                if act in ('set', 'merge'):
                    ok, val = self._value_of(t, 6, ctx)
                    if not ok:
                        return 0
                    if act == 'merge':
                        try:
                            cur = copy.deepcopy(self.ent_get(e, path))
                        except (KeyError, IndexError, TypeError, ValueError):
                            cur = {}
                        self._merge(cur, val)
                        val = cur
                    return self.ent_set(e, path, val)
                if act in ('append', 'prepend'):
                    ok, val = self._value_of(t, 6, ctx)
                    if not ok:
                        return 0
                    try:
                        cur = copy.deepcopy(self.ent_get(e, path))
                    except (KeyError, IndexError, TypeError, ValueError):
                        cur = []
                    cur = cur + [val] if act == 'append' else [val] + cur
                    return self.ent_set(e, path, cur)
                raise NotImplementedError('data modify entity ' + act)
        if kind == 'storage' and op == 'modify' and len(t) > 7 and t[6] in ('from', 'string') and t[7] == 'entity':
            ok, val = self._value_of(t, 6, ctx)
            if not ok:
                return 0
            st = self.storage.setdefault(t[3], {})
            act = t[5]
            val = copy.deepcopy(val)
            if act == 'set':
                try:
                    old = self.path_get(st, t[4])
                except (KeyError, IndexError, TypeError, ValueError):
                    old = KeyError
                self.path_set(st, t[4], val)
                return 0 if old is not KeyError and old == val else 1
            if act == 'append':
                try:
                    lst = self.path_get(st, t[4])
                except KeyError:
                    lst = []
                    self.path_set(st, t[4], lst)
                lst.append(val)
                return 1
            if act == 'merge':
                try:
                    dst = self.path_get(st, t[4])
                except KeyError:
                    self.path_set(st, t[4], {})
                    dst = self.path_get(st, t[4])
                self._merge(dst, val)
                return 1
            raise NotImplementedError('data modify storage ' + act + ' from entity')
        if kind == 'storage' and op == 'modify' and len(t) > 6 and t[5] == 'append' and t[6] == 'value':
            st = self.storage.setdefault(t[3], {})
            val = self.snbt(' '.join(t[7:]))
            try:
                lst = self.path_get(st, t[4])
            except KeyError:
                lst = []
                self.path_set(st, t[4], lst)
            lst.append(val)
            return 1
        return None

    # ------------------------------------------------------------ commands
    def call(self, fid, ctx, macro=None):
        if macro is not None and fid not in self.stub:
            lines = self.load(fid)
            if any(l.lstrip().startswith('$') for l in lines):
                self.bump('macro')
                try:
                    key = snbt_dump(macro)
                except Exception:
                    key = repr(macro)
                seen = self.macro_seen[fid]
                if key not in seen:
                    self.bump('macro_new')
                    seen.add(key)
        return super().call(fid, ctx, macro)

    def data_get(self, toks, ctx):
        """`data get storage <id> <path> [scale]`: the game floors a number (NumericTag / Mth.floor(value * scale)); the base class
        truncates towards zero, which is one off for a negative coordinate (player/dash_prev reads the body's Pos from a storage)."""
        if toks[0] == 'storage' and len(toks) >= 3:
            st = self.storage.get(toks[1], {})
            sl = mcsim.nbt_slots(st, mcsim.nbt_nodes(toks[2]))
            if not sl:
                raise KeyError(toks[2])
            cc, k = sl[0]
            v = cc[k] if cc is not None else st
            if isinstance(v, (int, float)) and not isinstance(v, bool):
                return math.floor(float(v) * (float(toks[3]) if len(toks) > 3 else 1.0))
        return super().data_get(toks, ctx)

    def cmd(self, t, ctx):
        c = t[0]
        if c in OUT_CMDS:
            self.n += 1
            for f in set(self.stack):
                self.incl[f] += 1
            if self.stack:
                self.selfc[self.stack[-1]] += 1
            self.bump(OUT_CMDS[c])
            self.bump('pkt')
            if self.trace_out:
                self.out.append((' '.join(t), tuple(round(x, 4) for x in ctx.pos), tuple(round(x, 3) for x in ctx.rot)))
            return 1
        if c == 'function' and len(t) >= 5 and t[2] == 'with' and t[3] == 'entity':
            self.n += 1
            for f in set(self.stack):
                self.incl[f] += 1
            if self.stack:
                self.selfc[self.stack[-1]] += 1
            es = self._ents_of(t[4], ctx)
            if not es:
                return 0
            try:
                macro = self.ent_get(es[0], t[5]) if len(t) > 5 else self.ent_view(es[0])
            except (KeyError, IndexError):
                return 0
            return self.call(t[1], ctx, macro)
        if c == 'function' and len(t) >= 5 and t[2] == 'with' and t[3] == 'storage':
            try:
                self.path_get(self.storage.get(t[4], {}), t[5]) if len(t) > 5 else None
            except (KeyError, IndexError, TypeError):
                self.n += 1
                return 0
        if c == 'data' and len(t) > 2:
            if t[2] == 'entity' or (t[2] == 'storage' and len(t) > 7 and t[1] == 'modify' and (
                    (t[6] in ('from', 'string') and t[7] == 'entity') or (t[5] == 'append' and t[6] == 'value'))):
                self._count()
                r = self.c_data(t, ctx)
                if r is not None:
                    return r
                return 1
            if t[1] == 'modify' and t[2] == 'storage' and len(t) > 6 and t[5] == 'set' and t[6] == 'value':
                # values with spaces (text components): PSim takes t[7] only
                t = t[:7] + [' '.join(t[7:])]
            if t[1] == 'modify' and t[2] == 'storage' and len(t) > 6 and t[6] == 'string' and t[7] == 'storage':
                self._count()
                ok, val = self._value_of(t, 6, ctx)
                if not ok:
                    return 0
                self.path_set(self.storage.setdefault(t[3], {}), t[4], val)
                return 1
        if c in ('summon', 'kill', 'tag', 'tp', 'teleport', 'attribute', 'effect', 'ride', 'time', 'random', 'team', 'damage',
                 'setblock', 'fill', 'schedule', 'rotate', 'gamemode', 'forceload', 'experience', 'xp', 'spectate'):
            self._count()
            return getattr(self, 'z_' + c)(t, ctx)
        if c == 'scoreboard' and len(t) > 4 and t[1] == 'objectives' and t[2] == 'add':
            self.criteria[t[3]] = t[4]          # `food` is kept equal to the player's foodLevel (tick()); the others only by commands
        if c == 'scoreboard' and len(t) > 5 and t[1] == 'players' and t[2] in ('set', 'add', 'remove', 'operation') and t[3] != '*':
            # the game returns the resulting score(s), not 1 (`execute store result .. run scoreboard players add ..`)
            hs = list(self.holders(t[3], ctx))
            r = super().cmd(t, ctx)
            if not hs:
                return 0
            return sum(self.sc(h, t[4]) or 0 for h in hs)
        return super().cmd(t, ctx)

    def _count(self):
        self.n += 1
        for f in set(self.stack):
            self.incl[f] += 1
        if self.stack:
            self.selfc[self.stack[-1]] += 1

    def z_summon(self, t, ctx):
        pos = self.coords(t[2:5], ctx) if len(t) >= 5 else ctx.pos
        nbt = self.snbt(' '.join(t[5:])) if len(t) > 5 else {}
        self.bump('summon')
        if 'marker' not in t[1]:
            self.bump('pkt')
        self.add_ent(t[1].replace('minecraft:', ''), pos, (0.0, 0.0), (), nbt)
        return 1

    def z_kill(self, t, ctx):
        es = self._ents_of(t[1], ctx) if len(t) > 1 else ([ctx.ex] if ctx.ex else [])
        for e in es:
            self.kill_ent(e)
        if es:
            self.ents = [e for e in self.ents if e.alive]
        return len(es)

    def z_tag(self, t, ctx):
        n = 0
        for e in self._ents_of(t[1], ctx):
            if t[2] == 'add':
                if t[3] not in e.tags:
                    e.tags.add(t[3])
                    n += 1
            elif t[2] == 'remove':
                if t[3] in e.tags:
                    e.tags.discard(t[3])
                    n += 1
        return n

    def _rot_args(self, t, i, ctx, e):
        if len(t) > i and t[i] == 'facing':
            if t[i + 1] == 'entity':
                tg = self._ents_of(t[i + 2], ctx)
                if not tg:
                    return None
                tgt = list(tg[0].pos)
                if len(t) > i + 3 and t[i + 3] == 'eyes':
                    tgt[1] += tg[0].data.get('eye', 1.62 if tg[0].etype in ('player', 'mannequin') else 0.0)
            else:
                tgt = self.coords(t[i + 1:i + 4], ctx)
            dx, dy, dz = (tgt[j] - e.pos[j] for j in range(3))
            if abs(dx) + abs(dz) < 1e-9:
                return [e.rot[0], -90.0 if dy > 0 else 90.0]
            return [math.degrees(math.atan2(-dx, dz)), math.degrees(-math.atan2(dy, math.hypot(dx, dz)))]
        if len(t) > i + 1:
            return [ctx.rot[0] + float(t[i][1:] or 0) if t[i].startswith('~') else float(t[i]),
                    ctx.rot[1] + float(t[i + 1][1:] or 0) if t[i + 1].startswith('~') else float(t[i + 1])]
        return None

    def z_tp(self, t, ctx):
        if len(t) == 2:                                   # tp <dest entity>
            d = self._ents_of(t[1], ctx)
            if d and ctx.ex:
                self._move(ctx.ex, d[0].pos)
                ctx.ex.rot = list(d[0].rot)
            return 1
        if len(t) == 3 and (t[2].startswith('@')):
            ents = self._ents_of(t[1], ctx)
            d = self._ents_of(t[2], ctx)
            if not d:
                return 0
            for e in ents:
                self._move(e, d[0].pos)
                e.rot = list(d[0].rot)
            return len(ents)
        if t[1].startswith('@'):
            ents = self._ents_of(t[1], ctx)
            ci = 2
        else:
            ents = [ctx.ex] if ctx.ex else []
            ci = 1
        pos = self.coords(t[ci:ci + 3], ctx)
        for e in ents:
            self._move(e, pos)
            r = self._rot_args(t, ci + 3, ctx, e)
            if r is not None:
                e.rot = r
            elif len(t) <= ci + 3 and False:
                pass
        return len(ents)

    z_teleport = z_tp

    def _move(self, e, pos):
        if getattr(e, 'vehicle', None) is not None:
            self._dismount(e)
        self.bump('tp')
        new = [float(x) for x in pos]
        if e.etype != 'marker' and new != e.pos:
            self.bump('pkt')
        e.pos = new
        self._carry(e)

    def _carry(self, e):
        for r in getattr(e, 'riders', []):
            r.pos = [e.pos[0], e.pos[1] + e.data.get('hb', (0.6, 1.8))[1] * 0.0, e.pos[2]]
            self._carry(r)

    def z_rotate(self, t, ctx):
        n = 0
        for e in self._ents_of(t[1], ctx):
            r = self._rot_args(t, 2, ctx, e)
            if r is not None:
                self.bump('tp')
                if e.etype != 'marker' and r != e.rot:
                    self.bump('pkt')
                e.rot = r
                n += 1
        return n

    def z_attribute(self, t, ctx):
        return self.c_attribute(t, ctx)

    def z_effect(self, t, ctx):
        n = 0
        if t[1] == 'give':
            for e in self._ents_of(t[2], ctx):
                dur = t[4] if len(t) > 4 else '30'
                e.effects[t[3]] = {'duration': -1 if dur == 'infinite' else int(dur) * 20,
                                   'amplifier': Byte(int(t[5])) if len(t) > 5 else Byte(0)}
                n += 1
        elif t[1] == 'clear':
            for e in (self._ents_of(t[2], ctx) if len(t) > 2 else [ctx.ex]):
                if len(t) > 3:
                    n += 1 if e.effects.pop(t[3], None) is not None else 0
                else:
                    n += len(e.effects)
                    e.effects.clear()
        return n

    def z_ride(self, t, ctx):
        es = self._ents_of(t[1], ctx)
        if not es:
            return 0
        if t[2] == 'mount':
            v = self._ents_of(t[3], ctx)
            if not v or v[0] is es[0]:
                return 0
            if es[0].vehicle is not None:
                return 0                             # already riding: the command fails
            self._mount(es[0], v[0])
            return 1
        if es[0].vehicle is None:
            return 0
        self._dismount(es[0])
        return 1

    def z_time(self, t, ctx):
        if t[1] == 'query':
            return self.gt if t[2] == 'gametime' else self.gt % 24000
        return 1

    def z_random(self, t, ctx):
        a, b = t[2].split('..')
        return self.rng.randint(int(a), int(b))

    def z_team(self, t, ctx):
        if t[1] == 'join':
            es = self._ents_of(t[3], ctx) if len(t) > 3 else [ctx.ex]
            for e in es:
                e.team = t[2]
            return len(es)
        if t[1] == 'leave':
            es = self._ents_of(t[2], ctx)
            for e in es:
                e.team = None
            return len(es)
        return 1

    def z_damage(self, t, ctx):
        es = self._ents_of(t[1], ctx)
        amt = float(t[2]) if len(t) > 2 else 0.0
        by = None
        if 'by' in t:
            b = self._ents_of(t[t.index('by') + 1], ctx)
            by = b[0] if b else None
        for e in es:
            if e.etype in NONLIVING:
                continue
            if by is not None:
                e.data['attacker'] = by
                if e.etype != 'player' and not e.nbt.get('NoAI'):
                    e.data['target'] = by
            if amt > 0 and 'Health' in e.nbt:
                e.nbt['Health'] = max(0.0, float(e.nbt['Health']) - amt)
                if e.etype == 'player':                 # Player.actuallyHurt: the damage_taken statistic, round(damage x 10)
                    for obj, crit in self.criteria.items():
                        if crit == 'minecraft.custom:minecraft.damage_taken':
                            self.setsc(('e', e.id), obj, (self.scores.get((('e', e.id), obj)) or 0) + int(math.floor(amt * 10 + 0.5)))
                        elif crit == 'deathCount' and e.nbt['Health'] <= 0:
                            self.setsc(('e', e.id), obj, (self.scores.get((('e', e.id), obj)) or 0) + 1)
        return len(es)

    def z_setblock(self, t, ctx):
        p = self.bpos(self.coords(t[1:4], ctx))
        self.set_block(p, t[4])
        self.bump('blocks')
        return 1

    def z_fill(self, t, ctx):
        a = self.bpos(self.coords(t[1:4], ctx))
        b = self.bpos(self.coords(t[4:7], ctx))
        lo = [min(a[i], b[i]) for i in range(3)]
        hi = [max(a[i], b[i]) for i in range(3)]
        vol = (hi[0] - lo[0] + 1) * (hi[1] - lo[1] + 1) * (hi[2] - lo[2] + 1)
        mode = t[8] if len(t) > 8 else ''
        rep = t[9] if mode == 'replace' and len(t) > 9 else None
        n = 0
        for x in range(lo[0], hi[0] + 1):
            for y in range(lo[1], hi[1] + 1):
                for z in range(lo[2], hi[2] + 1):
                    p = (x, y, z)
                    if rep is not None and not self.block_test(p, rep):
                        continue
                    if mode == 'keep' and self.blocks.get(p, self.block_default) != 'minecraft:air':
                        continue
                    if mode in ('hollow', 'outline') and not (x in (lo[0], hi[0]) or y in (lo[1], hi[1]) or z in (lo[2], hi[2])):
                        if mode == 'hollow':
                            self.set_block(p, 'minecraft:air')
                            n += 1
                        continue
                    self.set_block(p, t[7])
                    n += 1
        self.bump('blocks', vol)
        self.bump('fills')
        return n

    def z_schedule(self, t, ctx):
        if t[1] == 'function':
            d = t[3]
            n = int(float(d[:-1]) * (20 if d.endswith('s') else 1)) if d[-1] in 'ts' else int(d)
            if len(t) <= 4 or t[4] != 'append':
                self.sched = [(g, f) for g, f in self.sched if f != t[2]]
            self.sched.append((self.gt + n, t[2]))
        elif t[1] == 'clear':
            self.sched = [(g, f) for g, f in self.sched if f != t[2]]
        return 1

    def z_gamemode(self, t, ctx):
        for e in (self._ents_of(t[2], ctx) if len(t) > 2 else [ctx.ex]):
            e.gamemode = t[1]
        return 1

    def z_forceload(self, t, ctx):
        self.bump('forceload')
        self.forceloaded.append(' '.join(t[1:]))
        return 1

    def z_experience(self, t, ctx):
        es = self._ents_of(t[2], ctx)
        if not es:
            return 0
        e = es[0]
        xp = e.data.setdefault('xp', {'levels': 0, 'points': 0})
        if t[1] == 'query':
            return xp[t[3]]
        if t[1] == 'set':
            xp[t[4] if len(t) > 4 else 'points'] = int(t[3])
        elif t[1] == 'add':
            xp[t[4] if len(t) > 4 else 'points'] += int(t[3])
        return 1

    z_xp = z_experience

    def z_spectate(self, t, ctx):
        return 1

    def set_slot(self, e, slot, item, where):
        self.bump('items')
        self.bump('pkt')
        return super().set_slot(e, slot, item, where)

    # ------------------------------------------------------------ execute
    def execute(self, t, ctx):
        # rewrite the sub-commands PSim does not know (or fakes) and hand the rest to PSim one clause at a time
        i, stores, last = 0, [], 1
        n = len(t)
        while i < n:
            k = t[i]
            if k == 'run':
                v = self.cmd(t[i + 1:], ctx)
                for s in stores:
                    self.store(s, v, ctx)
                return v
            if k == 'store':
                m = 4 if t[i + 2] == 'score' else (4 if t[i + 2] == 'bossbar' else 6)
                stores.append(t[i + 1:i + 1 + m])
                i += 1 + m
                continue
            if k == 'as':
                ents = self.select(t[i + 1], ctx)
                rest = t[i + 2:]
                v = 0
                for e in ents:
                    if e.alive:
                        v = self.execute(rest, ctx.copy(ex=e))
                for s in stores:
                    self.store(s, v if ents else 0, ctx)
                return v
            if k == 'on':
                rel = t[i + 1]
                e = ctx.ex
                if e is None:
                    tg = []
                elif rel == 'passengers':
                    tg = [r for r in list(e.riders) if r.alive]
                elif rel == 'vehicle':
                    tg = [e.vehicle] if getattr(e, 'vehicle', None) is not None and e.vehicle.alive else []
                elif rel in ('target', 'attacker', 'origin', 'owner', 'controller', 'leasher'):
                    x = e.data.get(rel)
                    tg = [x] if x is not None and x.alive else []
                else:
                    raise NotImplementedError('on ' + rel)
                rest = t[i + 2:]
                v = 0
                for x in tg:
                    v = self.execute(rest, ctx.copy(ex=x))
                for s in stores:
                    self.store(s, v if tg else 0, ctx)
                return v
            if k in ('if', 'unless'):
                neg = k == 'unless'
                kind = t[i + 1]
                cnt = None
                if kind == 'items':
                    self.bump('if_items')
                    cnt, m = self.items_test(t, i + 1, ctx)
                    ok = cnt > 0
                    m += 1
                elif kind == 'predicate':
                    ok, m = self.predicate(t[i + 2], ctx.ex), 3
                elif kind == 'dimension':
                    ok, m = True, 3
                elif kind == 'biome':
                    ok, m = False, 6
                elif kind == 'data' and t[i + 2] == 'entity':
                    es = self._ents_of(t[i + 3], ctx)
                    ok = bool(es) and self.ent_has(es[0], t[i + 4])
                    m = 5
                elif kind == 'data' and t[i + 2] == 'block':
                    ok, m = False, 8
                elif kind == 'entity':
                    es = self.select(t[i + 2], ctx)
                    ok, m, cnt = bool(es), 3, len(es)
                elif kind == 'loaded':
                    ok, m = True, 5
                elif kind == 'block':
                    ok, m = self.block_test(self.coords(t[i + 2:i + 5], ctx), t[i + 5]), 6
                elif kind == 'blocks':
                    ok, m = True, 12
                elif kind == 'score':
                    a = self.sc(self.holder(t[i + 2], ctx), t[i + 3])
                    if t[i + 4] == 'matches':
                        ok, m = self.in_range(a, t[i + 5]), 6
                    else:
                        b = self.sc(self.holder(t[i + 5], ctx), t[i + 6])
                        op = t[i + 4]
                        ok = a is not None and b is not None and {'<': a < b, '<=': a <= b, '=': a == b, '>=': a >= b, '>': a > b}[op]
                        m = 7
                elif kind == 'data' and t[i + 2] == 'storage':
                    try:
                        sl = mcsim.nbt_slots(self.storage.get(t[i + 3], {}), mcsim.nbt_nodes(t[i + 4]))
                        ok, cnt = bool(sl), len(sl)
                    except (KeyError, IndexError, TypeError, ValueError):
                        ok = False
                    m = 5
                elif kind == 'function':
                    ok, m = bool(self.call(t[i + 2], ctx)), 3
                else:
                    raise NotImplementedError('if ' + kind)
                if ok == neg:
                    if stores and i + m >= n:
                        for s in stores:
                            self.store(s, 0, ctx)
                    return 0
                last = cnt if (cnt is not None and not neg) else 1
                i += m
                continue
            if k == 'align':
                ax = t[i + 1]
                p = list(ctx.pos)
                for j, c in enumerate('xyz'):
                    if c in ax:
                        p[j] = float(math.floor(p[j]))
                ctx = ctx.copy(pos=tuple(p))
                i += 2
                continue
            if k == 'positioned' and t[i + 1] == 'over':
                i += 3
                continue
            if k == 'facing' and t[i + 1] != 'entity':
                tgt = self.coords(t[i + 1:i + 4], ctx)
                dx, dy, dz = (tgt[j] - ctx.pos[j] for j in range(3))
                if abs(dx) + abs(dy) + abs(dz) > 1e-9:
                    ctx = ctx.copy(rot=(math.degrees(math.atan2(-dx, dz)), math.degrees(-math.atan2(dy, math.hypot(dx, dz)))))
                i += 4
                continue
            if k == 'facing':
                ents = self.select(t[i + 2], ctx)
                if not ents:
                    return 0
                e = ents[0]
                tgt = list(e.pos)
                if t[i + 3] == 'eyes':
                    tgt[1] += e.data.get('eye', 1.62 if e.etype in ('player', 'mannequin') else 0.0)
                src = list(ctx.pos)
                if getattr(ctx, 'anc', False) and ctx.ex is not None:
                    src[1] += ctx.ex.data.get('eye', 1.62)
                dx, dy, dz = (tgt[j] - src[j] for j in range(3))
                if abs(dx) + abs(dy) + abs(dz) > 1e-9:
                    ctx = ctx.copy(rot=(math.degrees(math.atan2(-dx, dz)), math.degrees(-math.atan2(dy, math.hypot(dx, dz)))))
                i += 4
                continue
            if k == 'summon':
                e = self.add_ent(t[i + 1].replace('minecraft:', ''), ctx.pos, (0.0, 0.0), ())
                self.bump('summon')
                ctx = ctx.copy(ex=e)
                i += 2
                continue
            if k in ('at', 'positioned', 'rotated', 'in', 'anchored'):
                nctx, m = self._one_mod(t, i, ctx)
                if nctx is None:
                    return 0
                ctx = nctx
                i += m
                continue
            raise NotImplementedError(k)
        for s in stores:
            self.store(s, last, ctx)
        return last

    def store(self, spec, v, ctx):
        mode, kind = spec[0], spec[1]
        if mode == 'success':
            v = 1 if v else 0
        if v is None:
            v = 0
        if kind == 'entity':
            es = self._ents_of(spec[2], ctx)
            if not es:
                return
            val = v * float(spec[5])
            val = float(val) if spec[4] in ('double', 'float') else int(val)
            try:
                self.ent_set(es[0], spec[3], Byte(val) if spec[4] == 'byte' else val, force=True)
            except (KeyError, IndexError, TypeError, ValueError):
                pass
            return
        if kind == 'bossbar':
            return
        if kind == 'storage':
            val = v * float(spec[5])
            try:
                self.path_set(self.storage.setdefault(spec[2], {}), spec[3],
                              float(val) if spec[4] in ('double', 'float') else (Byte(int(val)) if spec[4] == 'byte' else int(val)))
            except (KeyError, IndexError, TypeError, ValueError):
                pass
            return
        return super().store(spec, v, ctx)

    # ------------------------------------------------------------ the tick
    def ai(self):
        """Stand-in for the vanilla walk-to-target goal: a mob with a target (set by `damage .. by`) and with AI walks at it."""
        for e in self.ents:
            if not e.alive or e.etype in NONLIVING or e.etype in ('player', 'mannequin', 'armor_stand'):
                continue
            tg = e.data.get('target')
            if tg is None or not tg.alive or e.nbt.get('NoAI'):
                continue
            sp = self.attr_get(e, 'movement_speed')
            if 'minecraft:slowness' in e.effects:
                sp = 0.0
            dx, dz = tg.pos[0] - e.pos[0], tg.pos[2] - e.pos[2]
            d = math.hypot(dx, dz)
            if d < 1.2 or sp <= 0:
                continue
            v = min(sp * 0.5, d - 1.2)
            e.motion = [dx / d * v / 0.546, e.motion[1], dz / d * v / 0.546] if False else [dx / d * v, e.motion[1], dz / d * v]
            e.rot = [math.degrees(math.atan2(-dx, dz)), 0.0]

    def physics(self):
        self.ai()
        for e in self.ents:
            if not e.alive or getattr(e, 'vehicle', None) is not None:
                continue
            m = getattr(e, 'motion', None)
            if m is None or e.etype in ('marker', 'item_display', 'block_display', 'text_display', 'interaction'):
                continue
            if abs(m[0]) + abs(m[1]) + abs(m[2]) < 1e-6:
                e.motion = [0.0, 0.0, 0.0]
                continue
            nx, ny, nz = e.pos[0] + m[0], e.pos[1] + m[1], e.pos[2] + m[2]
            # walls: a solid block at the feet or the head of the new column stops that axis
            if self.solid((nx, e.pos[1], e.pos[2])) or self.solid((nx, e.pos[1] + 1, e.pos[2])):
                nx, m[0] = e.pos[0], 0.0
            if self.solid((nx, e.pos[1], nz)) or self.solid((nx, e.pos[1] + 1, nz)):
                nz, m[2] = e.pos[2], 0.0
            if m[1] < 0 and self.solid((nx, ny, nz)):
                ny = float(math.floor(ny) + 1)
                m[1] = 0.0
                e.ground = True
            elif m[1] > 0:
                e.ground = False
            e.pos = [nx, ny, nz]
            nograv = bool(e.nbt.get('NoGravity'))
            below = self.solid((nx, ny - 0.01, nz))
            if e.etype in NONLIVING:
                m[0] *= 0.98
                m[2] *= 0.98
                if not nograv:
                    m[1] = (m[1] - 0.04) * 0.98 if not below else 0.0
            else:
                f = 0.546 if below else 0.91
                m[0] *= f
                m[2] *= f
                if not nograv and not below and self.blocks:
                    m[1] = (m[1] - 0.08) * 0.98
                    e.ground = False
                else:
                    m[1] = 0.0 if below or not self.blocks else m[1]
                    e.ground = True
            e.motion = [0.0 if abs(x) < 0.003 else x for x in m]
            self._carry(e)
        for e in self.ents:
            if e.alive and getattr(e, 'riders', None) and getattr(e, 'vehicle', None) is None:
                self._carry(e)

    def tick(self, root=None):
        """One server tick: scheduled functions and rlk:tick (the tick tag), then entity physics."""
        self.gt += 1
        self.t += 1
        self.out = []
        root = root or Ctx(None, (0.0, 0.0, 0.0), (0.0, 0.0))
        due = [f for g, f in self.sched if g <= self.gt]
        self.sched = [(g, f) for g, f in self.sched if g > self.gt]
        for f in due:
            self.call(f, root)
        self.call('rlk:tick', root)
        self.ents = [e for e in self.ents if e.alive]
        if self.physics_on:
            self.physics()
        for e in self.ents:                     # the player's own tick, after the functions: instant effects apply and end
            if e.etype == 'player':
                if e.effects.pop('minecraft:instant_health', None) is not None and float(e.nbt.get('Health', 20.0)) > 0:
                    e.nbt['Health'] = float(self.attr_get(e, 'max_health'))      # amplifier 20: far more than the bar holds
                if e.effects.pop('minecraft:saturation', None) is not None:
                    e.nbt['foodLevel'] = 20
                if float(e.nbt.get('Health', 20.0)) > self.attr_get(e, 'max_health'):
                    e.nbt['Health'] = float(self.attr_get(e, 'max_health'))
        for obj, crit in self.criteria.items():
            if crit == 'food':                  # the game sets it in the player's own tick, after the functions
                for e in self.ents:
                    if e.etype == 'player':
                        self.setsc(('e', e.id), obj, int(e.nbt.get('foodLevel', 20)))
        for h in TICK_HOOKS:
            h(self)

    # ------------------------------------------------------------ traces
    def state(self, skip_scores=(), skip_storage=()):
        """Everything observable after a tick, as plain data with entity ids made relative (order of creation)."""
        ids = {e.id: n for n, e in enumerate(self.ents)}
        ents = []
        for e in self.ents:
            ents.append((e.etype, tuple(sorted(e.tags)), tuple(round(x, 5) for x in e.pos), tuple(round(x, 4) for x in e.rot),
                         tuple(round(x, 5) for x in e.motion), snbt_dump(e.nbt), getattr(e, 'team', None),
                         ids.get(e.vehicle.id) if getattr(e, 'vehicle', None) is not None else None,
                         json.dumps(e.attrs, sort_keys=True), json.dumps(e.effects, sort_keys=True),
                         snbt_dump(e.data.get('inv', {})) if e.etype == 'player' else ''))
        scores = {}
        for (h, o), v in self.scores.items():
            if isinstance(h, tuple):
                if h[1] not in ids:
                    continue
                h = 'ent%d' % ids[h[1]]
            if (h, o) in skip_scores or o in skip_scores:
                continue
            scores[(h, o)] = v
        st = {k: v for k, v in self.storage.items() if k not in skip_storage}
        return {'ents': ents, 'scores': scores, 'storage': snbt_dump(st), 'out': list(self.out),
                'sched': sorted((g - self.gt, f) for g, f in self.sched), 'blocks': dict(self.blocks)}
