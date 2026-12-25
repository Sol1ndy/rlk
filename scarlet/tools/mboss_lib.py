"""Shared helpers for the boss generators. Importing this module has no side effects.

Used by tools/build_mboss_core.py, tools/build_mboss_arena.py and the boss module generator
(tools/build_mboss_<id>.py). The runtime contract these helpers target is documented in
README.md and in the framework comments of F:mboss/*.
"""
from pathlib import Path
import importlib
import json
import sys

ROOT = Path(__file__).resolve().parents[1]
FN = ROOT / 'data/rlk/function'
MB = FN / 'mboss'
REGISTRY = ROOT / 'tools/mboss_registry.json'

# Hooks every boss module implements as F:<fn root>/<hook>.mcfunction (fn_root: mboss/<id> or the entry's "fn"; stubs allowed).
# 'test' is a macro hook ({id:N}); the rest take no arguments. 'uninstall' is dispatched to every enabled
# module (not only the running one): it removes what the module itself created (e.g. its rig objectives).
HOOKS = ['spawn', 'intro_tick', 'tick', 'on_hit', 'incoming', 'pause', 'resume',
         'death_start', 'death_tick', 'cleanup', 'reload', 'bars', 'test', 'uninstall']
ALL_MODULE_HOOKS = {'uninstall'}
MACRO_HOOKS = {'test': ['id']}
# Every module also writes F:<fn root>/test/help (no macro): its test numbers with their names, shown by
# /function rlk:mboss/test/pattern {id:"help"} (and lock / the rlk:boss/test aliases) through mboss/d/test_help.
HELP_HOOKS = ['test/help']
# A boss (kind "special", the only kind this pack has) is started by F:mboss/sp (the flow, or F:boss/test/special), fought in
# its own arena and implements HOOKS + HELP_HOOKS; the framework (F:mboss/sp, tools/build_mboss_core.py) routes its incoming
# hook through the damage floor (mboss/cb/inc/<id>). SPECIAL_HOOKS = what this kind needs beyond that (nothing).
SPECIAL_HOOKS = []
# Optional special hooks (hr FN-b, S1 of the 홍련 plan: scratchpad hr/PLAN.md §7.1.4, hr/contract.md §3.1): registry flag ->
# hook. Required only when an enabled special entry sets the flag (true): it then implements F:<fn root>/<hook> (no macro;
# @s = the player, not positioned) and the core writes one literal line for it in F:mboss/sp/reward (special_hook_line),
# so entries without the flag keep their outputs. rwHook: called once per kill after the clear title
# (cur and #mbId still set, #mbOn 0).
SPECIAL_OPT_HOOKS = {'rwHook': 'reward'}
# Registry fields of roguelike/ this pack removed (the roll, chapters, the economy, the level system, elements, the rift):
# load_registry refuses an entry that still has one, so no generator reads a stale value.
REMOVED_FIELDS = ('w', 'minCh', 'maxCh', 'el', 'xp', 'lvAdd', 'goldMul', 'sap', 'picks', 'lvup', 'res', 'icon', 'ch',
                  'route', 'px', 'pxBase')
# Balance gauge (균형치, combat overhaul lane B; tools/build_balance.py, rlk:bal/**): registry flag "bal" (any kind, JSON
# boolean). An enabled entry with bal true gets the 12-pip gauge (rlk:bal/init asks mboss/d/bal_has) and implements these
# hooks (no macro; @s = the body, at it, fight state): bal_ok = return 1 when the groggy may start now (fail otherwise: a
# scripted / invulnerable / mechanic state; rlk:bal retries every fight tick), bal_on = stop cleanly and start the
# groggy look (grgT already set), bal_tick = one groggy tick INSTEAD of the module tick (mboss/d/tick: the flagged lines
# say `unless score @s grgT matches 1..`, the last line runs d/bal_tick), bal_off = the groggy is over (gauge full again):
# resume the AI. Entries without the flag have no gauge and need none of them. The gauge clock runs in mob/tick (paused
# with the fight); the boss row is the bossbar name's second component (storage rlk:bal brow).
BAL_HOOKS = ['bal_ok', 'bal_on', 'bal_tick', 'bal_off']
# hr FN-a: the clear title's word of a special entry (winWord, F:mboss/sp/win_title): at most this many chars; empty or
# absent = no clear title
WIN_WORD_MAX = 12
# Combat overhaul (reviews B-02 / B-03): the unparriable-attack warning glint. NP_LEAD = the least ticks between the glint
# and the strike (the telegraph rule: >= 12 t, >= 20 t for the big hits where the pattern's tell allows): the framework
# flashes it at a hazard's creation only when the hazard's own wind-up is at least this (F:mboss/hz/np_auto); a module whose
# hazard is made later calls np_warn() at the pattern's tell tick. Registry field "glint" [up, forward] (blocks from the
# body anchor, any kind): the chest / head of the visible rig at rest, where F:mboss/d/np_at draws it (glint_of).
NP_LEAD = 12
NP_LEAD_BIG = 20


# Block rectangles (x0, z0, x1, z1) force-loaded outside the arenas (F:load): an arena box (load_registry) may not share a
# chunk with them.
FIXED_FORCELOADS = {
    'death room (load)': (113, 0, 127, 10),
    'far chunk (load)': (1000000, 1000000, 1000000, 1000000),
}


# Vanilla music events a boss may name (sounds.json of 26.3, asset index 34): event -> the length of
# every track it can play, in ticks (rounded down; measured from the .ogg files). An event with several
# tracks is a random pool: every playsound picks one, so a loop period shorter than its longest track would cut the picked
# track. A pool's `len` is therefore 0 (play once) or a re-pick period >= its longest track (music_len).
MUSIC_TRACKS = {
    'minecraft:music.end': [18090],
    'minecraft:music.dragon': [6883],
    'minecraft:music.overworld.deep_dark': [6870, 6068],
    'minecraft:music.nether.soul_sand_valley': [5600, 5189, 6076, 6376, 4789],
    # the basalt deltas pool holds the same five nether tracks
    'minecraft:music.nether.basalt_deltas': [5600, 5189, 6076, 6376, 4789],
    'minecraft:music.overworld.lush_caves': [6627, 4031, 5923, 6881, 4104, 6859, 5617, 5210, 5571, 5502, 6400, 5935, 6254,
                                             6492, 4595],
    # (sounds.json 7975165a): ballad_of_the_cats, concrete_halls,
    # crimson_forest/chrysopoeia (48 kHz, 14 564 352 samples = 303.42 s), dead_voxel, warmth (the nether pool's values)
    'minecraft:music.nether.crimson_forest': [5600, 5189, 6068, 6076, 4789],
    # hr S1 (2026-11-04, FN-e; the same asset index 34 = sha1 e787e8af, sounds.json 7975165a): the last-page granule
    # position / the Vorbis rate of each .ogg, floored to ticks, in sounds.json order: below_and_above, bromeliad, clark,
    # echo_in_the_wind, featherfall, home (48 kHz, 18 250 230 samples = 380.21 s), left_to_bloom, memories, minecraft,
    # nightly, sweden (clark, echo_in_the_wind, featherfall, left_to_bloom, minecraft and sweden = the lush_caves values)
    'minecraft:music.overworld.cherry_grove': [4247, 6245, 4031, 5923, 6881, 7604, 6859, 4905, 5210, 6042, 4595],
}


def music_len(ev):
    """The registry `len` that repeats event ev without ever cutting a track: the track length of a single-track event
    (an exact loop), the longest track of a pool (a re-pick period: each replay picks a new random track; a shorter track
    leaves a silence until the period ends, as vanilla's own music gaps)."""
    return max(MUSIC_TRACKS[ev])


def load_registry():
    """The registry, validated: unique ids / n, the rules of a boss entry and of the arena entries."""
    data = json.loads(REGISTRY.read_text(encoding='utf-8'))
    ids, ns = set(), set()
    arenas = data.get('arenas', {})
    arn = set()
    # chunk rectangles (cx0, cz0, cx1, cz1) an arena's forceload must never touch: its fl_off would release them
    fl_taken = {f'fixed forceload {k}': tuple(v >> 4 for v in r) for k, r in FIXED_FORCELOADS.items()}
    for aid, a in arenas.items():
        assert isinstance(a.get('n'), int) and a['n'] >= 1 and a['n'] not in arn, f'arena {aid}: n must be unique and >= 1'
        arn.add(a['n'])
        for k in ('theme', 'ver', 'cx', 'cy', 'cz', 'r', 'walk', 'safe', 'start', 'box', 'looks'):
            assert k in a, f'arena {aid}: missing {k}'
        assert a['looks'], f'arena {aid}: looks[] is empty'
        bx = a['box']
        assert bx['x0'] <= a['cx'] <= bx['x1'] and bx['z0'] <= a['cz'] <= bx['z1'] and bx['y0'] < a['cy'] <= bx['y1'], aid
        ch = (bx['x0'] >> 4, bx['z0'] >> 4, bx['x1'] >> 4, bx['z1'] >> 4)
        nch = (ch[2] - ch[0] + 1) * (ch[3] - ch[1] + 1)
        assert nch <= 256, f'arena {aid}: the box spans {nch} chunks (one forceload add takes at most 256)'
        for oid, o in fl_taken.items():
            assert ch[2] < o[0] or o[2] < ch[0] or ch[3] < o[1] or o[3] < ch[1], \
                f'arena {aid}: the box chunks overlap those of {oid} (releasing one forceload would release the other)'
        fl_taken[f'arena {aid}'] = ch
    # the 홍련 pack (scarlet/): kind "special" only; the economy / level / element / rift fields of roguelike/ are gone
    for b in data['boss']:
        assert b['id'] not in ids, 'duplicate id ' + b['id']
        assert b['n'] not in ns, 'duplicate n %d' % b['n']
        assert 1 <= b['n'] <= 9999
        ids.add(b['id'])
        ns.add(b['n'])
        kind = b.get('kind', 'special')
        assert kind == 'special', f'{b["id"]}: kind {kind} (this pack has special bosses only)'
        for k in REMOVED_FIELDS:
            assert k not in b, f'{b["id"]}: {k} is a field of roguelike/ that this pack removed'
        assert b.get('arena') in arenas or not b.get('enabled', True), f'{b["id"]}: names no arena of arenas{{}} ({b.get("arena")})'
        # hr FN-a (scratchpad hr/PLAN.md §7.1.3): the clear title's word (sp/win_title); '' = no clear title
        if 'winWord' in b:
            ww = b['winWord']
            assert isinstance(ww, str) and (ww == '' or ww.strip()) and ww.isprintable() and len(ww) <= WIN_WORD_MAX, \
                f'{b["id"]}: winWord must be a printable string of at most {WIN_WORD_MAX} chars (empty = no clear title)'
        # hr FN-b (§7.1.4): an optional hook flag is a JSON boolean
        for f in SPECIAL_OPT_HOOKS:
            assert f not in b or isinstance(b[f], bool), f'{b["id"]}: {f} must be true or false'
        # hr FN-c (§7.1.5): poof false = no poof particle at death_finish (the record then carries poof:0b)
        assert 'poof' not in b or isinstance(b['poof'], bool), f'{b["id"]}: poof must be true or false'
        # combat overhaul lane B: the balance-gauge flag (BAL_HOOKS)
        assert 'bal' not in b or isinstance(b['bal'], bool), f'{b["id"]}: bal must be true or false'
        # combat overhaul (review B-03): the warning glint point [up, forward] in blocks from the body anchor; never at or
        # under the floor (up >= 1) and on the body (|forward| <= 8)
        if 'glint' in b:
            gl = b['glint']
            assert (isinstance(gl, list) and len(gl) == 2 and all(isinstance(v, (int, float)) for v in gl)
                    and 1.0 <= gl[0] <= 12.0 and -8.0 <= gl[1] <= 8.0), f'{b["id"]}: glint must be [up 1..12, forward -8..8]'
        assert 'hit' in b, f'{b["id"]}: missing hit {{w,h}} (the click shield)'
        assert sum(b.get('phases', [100])) <= 100 and all(1 <= p <= 100 for p in b.get('phases', [100])), b['id']
        for ph, m in b.get('music', {}).items():
            assert ph in {str(k) for k in range(1, 10)} and m['ev'].startswith('minecraft:') and int(m['len']) >= 0, b['id']
            tr = MUSIC_TRACKS.get(m['ev'], [])
            assert not (len(tr) > 1 and 1 <= int(m['len']) < max(tr)), \
                (f'{b["id"]}: music {ph} {m["ev"]} is a pool of {len(tr)} tracks (up to {max(tr or [0])} t): len {m["len"]} would cut '
                 f'the picked track; use 0 (play once) or a re-pick period >= {max(tr or [0])} (mboss_lib.music_len)')
        for k in ('name', 'sub', 'color', 'hp', 'atk', 'atkMul', 'dmgMul', 'intro', 'death'):
            assert k in b, f'{b["id"]}: missing {k}'
        assert int(b['hp']) >= 1 and int(b['atk']) >= 0 and 1 <= int(b['atkMul']) <= 10000 and int(b['dmgMul']) >= 0, b['id']
    roots = {}
    for b in data['boss']:
        r = fn_root(b)
        if 'fn' in b:
            assert r in (f'mboss/{b["id"]}', f'boss/{b["id"]}'), f'{b["id"]}: fn must be mboss/<id> or boss/<id>, not {r}'
        assert r not in FN_ROOT_RESERVED, f'{b["id"]}: fn {r} is reserved'
        assert r not in roots, f'{b["id"]}: fn {r} is also the root of {roots.get(r)}'
        roots[r] = b['id']
    return data


# Function roots of the boss modules (F:<root>/<hook>). A registry entry may name its own root with "fn" (boss/<id>); without
# it the module lives at mboss/<id>. Only the function root moves: entity tags, scoreboards, storage and resource-pack paths
# keep their mboss names, so saved worlds keep working.
FN_ROOT_RESERVED = {'boss/test'}   # the test aliases rlk:boss/test/<cmd>


def fn_root(b):
    """The function root of registry entry b, relative to F: (no slashes at the ends): b.fn or mboss/<id>."""
    return b.get('fn') or f'mboss/{b["id"]}'


def fn_root_of(bid, reg=None):
    """The function root of the registry entry with id bid (mboss/<bid> when the registry has no such entry: a module
    generator that runs before its registry entry exists keeps the default root)."""
    try:
        data = reg or json.loads(REGISTRY.read_text(encoding='utf-8'))
    except FileNotFoundError:
        return f'mboss/{bid}'
    for b in data.get('boss', []):
        if b['id'] == bid:
            return fn_root(b)
    return f'mboss/{bid}'


def glint_of(b):
    """(up, forward) of registry entry b's warning-glint point, blocks from the body anchor (F:mboss/d/np_at): its "glint"
    field, else 3/4 of the husk height for a husk-sized rig (scale >= 0.5; the husk is 1.95 b x scale) and 2 b up when the
    husk is only a small anchor under a rig that is not husk-shaped (give those a "glint")."""
    if 'glint' in b:
        return float(b['glint'][0]), float(b['glint'][1])
    sc = float(b.get('scale', 1.0))
    return (round(1.95 * sc * 0.75, 2) if sc >= 0.5 else 2.0), 0.0


def np_warn():
    """The warning glint of an unparriable attack that can be dodged, from the pattern's tell tick (>= NP_LEAD t before the
    strike, >= NP_LEAD_BIG where the tell allows; never for a no-dodge mechanic or a lingering field). Any executor: it is
    drawn at the running boss's glint point (F:mboss/np_glint)."""
    return 'function rlk:mboss/np_glint'


def enabled_bosses(reg=None):
    """Every enabled entry (hook dispatchers, uninstall)."""
    reg = reg or load_registry()
    return [b for b in reg['boss'] if b.get('enabled', True)]


def special_bosses(reg=None):
    """Enabled special-boss entries (kind "special", F:mboss/sp)."""
    return [b for b in enabled_bosses(reg) if b.get('kind', 'special') == 'special']


def special_hook_line(b, flag):
    """hr FN-b: the literal F:mboss/sp/reward line that runs special entry b's optional hook SPECIAL_OPT_HOOKS[flag] as
    the player (not positioned) while cur is b (written by the core only for an enabled entry with the flag true)."""
    return (f'execute if data storage rlk:mboss cur{{id:{snbt_str(b["id"])}}} as @a[tag=player,limit=1] '
            f'run function rlk:{fn_root(b)}/{SPECIAL_OPT_HOOKS[flag]}')


def arena_of(b, reg=None):
    """The arena dict of boss b (arenas[b.arena]) with 'aid' added."""
    reg = reg or load_registry()
    a = dict(reg['arenas'][b['arena']])
    a.update(aid=b['arena'])
    return a


def arenas(reg=None):
    """[(aid, arena dict)] of arenas{} by n (each dict as arena_of returns it)."""
    reg = reg or load_registry()
    return [(aid, arena_of({'arena': aid}, reg)) for aid in sorted(reg['arenas'], key=lambda k: reg['arenas'][k]['n'])]


def arena_oob(a):
    """(y0, y1) out-of-bounds band of an arena: its 'oob' entry or cy-3 .. cy+16."""
    o = a.get('oob')
    return (o['y0'], o['y1']) if o else (a['cy'] - 3, a['cy'] + 16)


def theme_module(theme):
    """The arena theme module tools/mboss_arena_<theme>.py (imported; tools/ on sys.path), or None when the file is
    missing (the arena generator then writes stub functions)."""
    tools = str(ROOT / 'tools')
    if not (ROOT / 'tools' / f'mboss_arena_{theme}.py').exists():
        return None
    if tools not in sys.path:
        sys.path.insert(0, tools)
    return importlib.import_module('mboss_arena_' + theme)


class Out:
    """Writes .mcfunction files under F: and remembers them, so a generator can delete stale
    files inside the directories it owns (and only there)."""

    def __init__(self, owned_dirs=(), owned_files=()):
        self.written = set()
        self.owned_dirs = [FN / d for d in owned_dirs]
        self.owned_files = [FN / (f + '.mcfunction') for f in owned_files]

    def write(self, name, lines):
        p = FN / (name + '.mcfunction')
        p.parent.mkdir(parents=True, exist_ok=True)
        if isinstance(lines, str):
            text = lines.strip('\n')
        else:
            text = '\n'.join(lines)
        for i, line in enumerate(text.split('\n'), 1):
            s = line.lstrip()
            if s.startswith('$'):
                assert '$(' in s, f'{name}:{i} macro line without $(var): {s[:80]}'
            elif '$(' in s and not s.startswith('#'):
                raise AssertionError(f'{name}:{i} $(var) in a non-macro line: {s[:80]}')
        p.write_text(text + '\n', encoding='utf-8')
        self.written.add(p.resolve())
        return p

    def clean(self):
        removed = 0
        for d in self.owned_dirs:
            if not d.exists():
                continue
            for p in sorted(d.rglob('*.mcfunction')):
                if p.resolve() not in self.written:
                    p.unlink()
                    removed += 1
            for p in sorted(d.rglob('*'), reverse=True) + [d]:
                if p.is_dir() and not any(p.iterdir()):
                    p.rmdir()
        for p in self.owned_files:
            if p.exists() and p.resolve() not in self.written:
                p.unlink()
                removed += 1
        return removed


def num(v, nd=4):
    if isinstance(v, int):
        return str(v)
    s = f'{v:.{nd}f}'.rstrip('0').rstrip('.')
    return s if s not in ('-0', '') else '0'


def snbt_str(s):
    return '"' + s.replace('\\', '\\\\').replace('"', '\\"') + '"'


def min_volume(vol):
    """minVolume of a playsound layer (what a listener beyond its 16 x max(1, vol) b range still hears), scaled with
    the layer: quiet layers (<= 0.25) fade out completely, the rest keep a third of their volume,
    at most 0.4. A fixed floor made every layer equally loud past 16 b and main hits quieter at 12-16 b than at 17 b."""
    if vol <= 0.25:
        return 0.0
    return round(min(0.4, vol / 3), 2)


def sound(event, vol=1.0, pitch=1.0, target='@a[tag=player]', source='hostile', min_vol=None):
    """One vanilla playsound line at the execution position (vanilla sounds only). min_vol None = min_volume(vol)."""
    mv = min_volume(vol) if min_vol is None else min_vol
    return f'playsound minecraft:{event} {source} {target} ~ ~ ~ {num(vol)} {num(pitch)} {num(float(mv), 2)}'


# ---------------------------------------------------------------------------------------------
# Call builders for boss modules. Distances are in blocks here and converted to the runtime's
# tenths of a block; every option that is not given keeps its framework default.

def _tenths(v):
    return int(round(v * 10))


def hz_opts(act=None, el=None, kb=None, kbdir=None, y0=None, y1=None, r0=None, back=None,
            linger=None, grp=False, nododge=None, noparry=None, glint=True, strong=None):
    """Lines that set the one-shot options of the next hazard (reset after each create).
    grp=True: the hazard joins the current volley group #mbGrp (grp_new): one hit per group.
    nododge=1: no dodge and no i-frames help (#hzNoDodge). noparry=1 / 0 (combat overhaul C, #hzNoParry): unparriable /
    parryable regardless of the default rule (framework hz/np_def: only no-dodge and full-arena hazards are unparriable;
    a module names its few big hits with noparry=1 - every hazard of one strike the same). An
    unparriable hazard that can be dodged flashes the warning glint at its creation when its wind-up is >= NP_LEAD
    (hz/np_auto); glint=False (with noparry=1; #hzNoParry 2): the module calls np_warn() itself at the tell tick, the
    framework draws none for this hazard.
    strong=N (0..2): 플레이어를 넘어뜨리는 세기(#hzStr): 0 보통, 1 강함, 2 강력함(슈퍼아머도 깬다). 맞는 틱에 player/hit_in 이 #hitStr sk 로
    읽는다."""
    out = []
    if grp:
        out.append('scoreboard players operation #hzGrp mb = #mbGrp mb')
    if noparry is not None:
        assert int(noparry) in (0, 1)
    assert glint or (noparry is not None and int(noparry) == 1), 'glint=False goes with noparry=1'
    if strong is not None:
        assert int(strong) in (0, 1, 2)
    if not glint:
        noparry = 2
    pairs = [('#hzAct', act), ('#hzEl', el), ('#hzKB', kb), ('#hzKBDir', kbdir), ('#hzLinger', linger),
             ('#hzNoDodge', nododge), ('#hzNoParry', noparry), ('#hzStr', strong)]
    for k, v in pairs:
        if v is not None:
            out.append(f'scoreboard players set {k} mb {int(v)}')
    for k, v in (('#hzY0', y0), ('#hzY1', y1), ('#hzR0', r0), ('#hzBack', back)):
        if v is not None:
            out.append(f'scoreboard players set {k} mb {_tenths(v)}')
    return out


def hz_disc(r, tell, dmg):
    return f'function rlk:mboss/hz/disc {{r:{_tenths(r)},tell:{int(tell)},dmg:{int(dmg)}}}'


def hz_sector(r, half_angle, tell, dmg):
    return f'function rlk:mboss/hz/sector {{r:{_tenths(r)},a:{int(round(half_angle))},tell:{int(tell)},dmg:{int(dmg)}}}'


def hz_line(length, width, tell, dmg):
    return f'function rlk:mboss/hz/line {{len:{_tenths(length)},w:{_tenths(width)},tell:{int(tell)},dmg:{int(dmg)}}}'


def hz_full(tell, dmg):
    return f'function rlk:mboss/hz/full {{tell:{int(tell)},dmg:{int(dmg)}}}'


def hz_aim():
    """As a live hazard marker, positioned at its new origin, rotated = its new aim: re-aim it (framework hz/aim)."""
    return 'function rlk:mboss/hz/aim'


GRP_NEW = 'function rlk:mboss/grp_new'


def local():
    """As the anchor: #mbLf / #mbLs mb = the player body in the anchor frame (milliblocks, f forward, s left)."""
    return 'function rlk:mboss/mv/local'


def pl_dot(pm, el, lethal=0):
    """Lines of one player DoT tick: pm per mille of the player's max HP, el = #elem for the shield efficiency."""
    assert 1 <= int(pm) <= 1000 and 0 <= int(el) <= 8 and int(lethal) in (0, 1)
    return [f'scoreboard players set #mbDotPct mb {int(pm)}', f'scoreboard players set #mbDotEl mb {int(el)}',
            f'scoreboard players set #mbDotLethal mb {int(lethal)}', 'function rlk:mboss/pl_dot']


def push_ring(r_blocks, kb, to_blocks=None):
    """Push-only ring at the execution position: players within r are moved out to `to` (default r + 0.5) over kb ticks."""
    to = r_blocks + 0.5 if to_blocks is None else to_blocks
    assert 0 < r_blocks <= 40 and r_blocks <= to <= 48 and 1 <= int(kb) <= 10
    return f'function rlk:mboss/push/ring {{r:{_tenths(r_blocks)},to:{_tenths(to)},kb:{int(kb)}}}'


def cine(on):
    """Cine on / off: boss hits on the player (mboss/hurt, pl_dot) are refused while on."""
    return 'function rlk:mboss/cine/' + ('start' if on else 'end')


# hr FN-f (S1 of the 홍련 plan; PLAN FE-6, hr/contract.md §3.1): a module hides the boss bars mid-fight (a cutscene) and
# shows them again later. mboss/bars_off sets #mbBarOff mb 1 (mboss/world then skips mboss/bars, the only re-show) and
# runs mboss/bars_hide; mboss/bars_on sets it 0 and runs mboss/bars_show. fight_vars and cleanup_fight zero the flag, so
# it never outlives a fight; mboss/bars_hide / bars_show themselves (death_start, pause_tick, cleanup_fight, ...) never
# touch it, so every other boss's bars behave as before.
BARS_FNS = ('function rlk:mboss/bars_off', 'function rlk:mboss/bars_on')


def bars(on):
    """The one line that hides the boss bars until bars(1) (on 0) or shows them again (on 1), mid-fight."""
    assert int(on) in (0, 1)
    return BARS_FNS[int(on)]


# FN-cam (홍련 rebuild, lane H2; round V lane VC: tools/dev/plan/combat/v_brief.md §3 "VC", review/v/client_facts.md): the
# cinematic lock. A module asks for it every tick of a locked sequence with cam_req(live): #mbCam mb 1 (mboss/main zeroes
# it at its top, so a paused fight, a missing player or body and every exit path drop the request by themselves) and
# #mbCamId mb = the live camera (1 = rlk_mb_cam1, 2 = rlk_mb_cam2). rlk:tick reads the request right after mboss/main:
# 1 -> mboss/cam/hold (the player in spectator mode on the live camera), else mboss/cam/release for a player still
# carrying the hold tag.
# 12-24e: 요청이 있는 동안 hold 는 플레이어를 놓지 않는다(개발자 모드와 전투가 끝난 때만 푼다). 아바타가 없어졌으면 mboss/cam/av 가 다시 만들고, 두 카메라
# 가운데 없는 것은 플레이어가 있는 자리에 다시 만들고(#mbCamN mb 1 로 알린다; cam('kill') 로 지운 것은 만들지 않는다: #mbCamS mb), 잡혀 있는 동안 바뀐 게임 모드는 관전으로 되돌린다. 요청이 한두 틱 끊겨 풀렸다면 모듈이 다시 요청하는 틱에 다시 잡는다: 그때 release 가 걷어 간
# 화면 효과 · 달 · 배우를 되돌리는 것은 모듈의 몫이다(홍련: tools/mboss_scarlet/seq.py 의 seq/<이름>/again · actor).
#
# The camera (26.3 client and server bytecode; every statement is in vc_progress.md "Verified"):
# - a camera is an EMPTY item_display (a display draws only its content: nothing, also to a spectator; an armour stand or
#   any other living entity is drawn as a 15 % ghost to a spectator). The game is played in F5 (third person back): a
#   non-living camera entity is then seen from CAM_BACK = 4 blocks behind it along its own view direction, shortened by
#   the first block in the way. So the entity stands at V + 4 * forward for the wanted viewpoint V: a module places the
#   camera AT the viewpoint V, aims it, and calls cam('fix') as the camera (mboss/cam/fix: the rotation onto the grid, then
#   4 blocks forward). First person and F5-front are not supported during a cutscene.
# - rotation reaches the client as bytes (CAM_GRID = 360 / 256 degrees, floored) unless a float position-sync packet goes
#   out, so every placed rotation is put on that grid (fix): the byte is then exact and the entity's place (V + 4 forward
#   of the SAME rotation) agrees with it. fix also flips OnGround on every other placement, which makes the server send
#   the float sync packet (ServerEntity: wasOnGround != onGround); nothing depends on it.
# - a display interpolates position and rotation linearly over teleport_duration (<= CAM_SEG_MAX) client ticks from where
#   it is when the move arrives; the duration that applies is the one the client had BEFORE that move (entity data is
#   sent after the move packet of the same tick). So a shot is a list of keyframes: cam_dur(n) one tick ahead, then one
#   placement per segment (not one per tick). A hard cut = the other camera made live: the idle camera gets cam_dur(0),
#   is placed (a snap: duration 0 = snapTo + cancel) and has settled ticks before it goes live.
# - the dialogue line and the hint are text_displays riding each camera (a passenger sits exactly on a display: its
#   attachment points are zero), billboard "center": their translation is in the camera's own frame (x right, y up, z
#   toward the eye, which is 4 blocks behind the entity), so they are fixed on the screen whatever the camera does:
#   CAM_TEXT_D blocks before the eye, in the lower third (cam_line / cam_hint).
# The hold: spectator mode + `spectate` every tick; the player's interaction ranges forced to 0 (a left click picks no
# entity: no camera jump), the own camera distance and scale set so that the player's own F5 picture, if the client ever
# shows it for a frame, is the shot's; the F5 seat (an armour stand: a ghost) removed and made again at the
# hand-back. Shift ends a spectate inside the game's own player tick, after every function: mboss/cam/post (the reward of
# the tick advancement rlk:mboss/cam_post, armed by the hold each tick; ServerPlayer.tick triggers it right after its own
# camera handling) spectates again in the same server tick, and re-sends the camera for real (`spectate` to the player and
# back) while cam_resend ticks are left: a client that did not have the camera entity yet ignores the first packet while
# the server already counts the camera as set, and a plain `spectate` is then a no-op (the free flight of the 11-11 test).
CAM_REQ, CAM_ID = ('#mbCam', 'mb'), ('#mbCamId', 'mb')
CAM_TAG, CAM_TAGS, CAM_HOLD_TAG = 'rlk_mb_cam', {1: 'rlk_mb_cam1', 2: 'rlk_mb_cam2'}, 'rlk_mb_camh'
CAM_PART_TAG = 'rlk_mb_camx'                                           # every entity of the camera set (cameras, texts)
CAM_LINE_TAG, CAM_HINT_TAG = 'rlk_mb_camt', 'rlk_mb_camk'              # the line / the hint text_display of each camera
CAM_GM_TAGS = {'survival': 'rlk_mb_cgS', 'creative': 'rlk_mb_cgC'}    # the game mode to give back (neither: adventure)
CAM_EYE = 0.0                                                          # a display's eye above its position (b)
CAM_BACK = 4.0                                                         # the F5 pull-back of a non-living camera entity (b)
CAM_GRID = 360.0 / 256.0                                               # the rotation step that reaches the client (1.40625)
CAM_SEG_MAX = 59                                                       # teleport_duration is clamped to 0..59
CAM_FNS = ('spawn', 'spawn_at', 'fix', 'float', 'home', 'still', 'ready', 'hold', 'release', 'kill', 'text')
CAM_NEW = ('#mbCamN', 'mb')                                            # 1: 없어진 카메라를 다시 만들었다 (mboss/cam/anew); 모듈이 보고 0 으로
CAM_RESEND = ('#mbCamRe', 'mb')                                        # ticks left in which the camera is re-sent for real
CAM_RESEND_HOLD = 3                                                    # ... at the start of every hold
CAM_MOD = 'rlk:mb_cam'                                                 # the id of the hold's attribute modifiers
# The return to play (12-24f): the last move of a scene ends in the very picture the player has in play right after it (cam('home')): their eye on
# the F5 seat (view/ride_*: the seat rides the avatar SEAT_UP over its feet, the player sits 0.9875 x the seat's size - 0.6 x their own size over the
# seat) and the lens RIDE_D behind that eye, looking CAM_HOME_PITCH down. RIDE_S / RIDE_D = rlk:view ride of load.mcfunction.
CAM_HOME_TAG = 'rlk_mb_camp'                                           # the marker of that place: the avatar's feet, turned as the picture
CAM_HOME = f'@e[type=minecraft:marker,tag={CAM_HOME_TAG},limit=1]'
CAM_HOME_PITCH = 4 * CAM_GRID                                          # 5.625 degrees, on the grid
SEAT_UP, RIDE_S, RIDE_D, OWN_S = 1.8, 0.5, 3.5, 0.0625
CAM_HOME_UP = SEAT_UP + 0.9875 * RIDE_S - 0.6 * OWN_S                  # 2.25625: the seated player over the avatar's feet. Their eye (1.62 x OWN_S
#                                                                        higher) is eased in by the client once it looks out of the player again
CAM_HOME_FWD = CAM_BACK - RIDE_D                                       # the camera entity stands this far before that eye
CAM_HOME_T = {'still': 5, 'ready': 1}                                  # ticks before the release: the hidden avatar takes the actor's place / shows
CAM_ADV = 'rlk:mboss/cam_post'                                         # the tick advancement whose reward is mboss/cam/post
CAM_IN_PRED = 'rlk:mboss_cam_in'                                       # any movement key down (a free client could fly)
# Round Y (lane YC; y_brief §2 "YC" 1): what a spectator must not see during a hold. A spectator sees every INVISIBLE living
# entity as a 15 % ghost drawn with the entity's texture (LivingEntityRenderer: colour 0x26FFFFFF; no flag turns it off). The
# pack blanks the two that exist in a hold (the boss body's husk texture, the avatar's skin: tools/build_blank_tex.py), but a
# client that does not use those two files (an older pack, another pack above ours, a file that did not load: the missing
# texture is magenta / black, purple at that alpha) draws a husk on her and a figure at the avatar's place. So the hold does
# not rely on the pack: both bodies are shrunk to the smallest scale (CAM_GHOST_SCALE: 12 cm at their feet, inside her shins
# / on the floor at the stage origin, and not drawn at all beyond ~4-10 b: Entity.shouldRenderAtSqrDistance) by a scale
# modifier that the hand-back removes, their glow is turned off, and the fight's furniture that would stand in a shot is
# taken out of view: the parry / dodge effect cards go, the avatar's rig (CAM_VEIL_TAGS: char/motion/**) gets view_range 0
# until the hand-back.
CAM_GHOST_SCALE = 0.0625                                               # the smallest value of the scale attribute
CAM_VEIL_TAG = 'rlk_mb_veil'                                           # a display the hold took out of view
CAM_VEIL_TAGS = ('rlk_pm',)                                            # displays hidden for the length of a hold (rlk_pm = the avatar's rig, char/motion)
CAM_FX_TAG = 'rlk_cb_fx'                                               # the combat effect entities (player/def/fx/**)
CAM_GHOSTS = ('@e[type=minecraft:husk,tag=rlk_mb_body]', '@e[type=minecraft:mannequin,tag=rlk_av]')   # the living entities of a hold
# The texts. On the screen (a 16 : 9 picture; a text is 0.3 b before the eye in the world, so the vertical field of view
# scales its size and its distance from the picture's middle together: x tan(45) / tan(fov / 2) of the numbers below).
# Round W: the numbers are for a field of view of 90 (the user's), 70 and 110 are the bounds they are checked at:
#   the line: its middle 60 % below the centre (70: 86 %, 110: 42 %), glyphs 36 px at 1080p (70: 51, 110: 25);
#   the hint: top right, its middle 62 % up and 98 % of the half HEIGHT to the right (70: 89 % / 140 %,
#   the picture's half width being 178 %), glyphs 20 px (70: 29, 110: 14) - out of the line's way at every field of view.
# Only the LIVE camera carries the texts (round W: the idle camera stands somewhere in the world - prepared for the next
# cut, or left at the last shot's place - and a billboard text riding it showed "small and far away" in the picture):
# cam_line / cam_hint write the component to storage rlk:mboss camtx, mboss/cam/text puts it on the live camera's texts
# and blanks the others'. No scene of this pack shows one: her lines are the dialogue's (view/talk), the skip prompt is rlk:view/skip's.
CAM_TEXT_D = 0.3                 # blocks before the eye (nothing of a shot comes nearer to the lens)
CAM_FOV_REF = 90.0
CAM_FOVS = (70.0, 90.0, 110.0)   # the fields of view every text and every two-figure shot is checked at
CAM_LINE = {'k': 0.1, 'x': 0.0, 'y': -0.60, 'bg': 0xB8000000, 'width': 400}    # scale, the block's middle (x, y in half picture heights)
CAM_HINT = {'k': 0.0556, 'x': 0.98, 'y': 0.62, 'bg': 0xB8000000, 'width': 400}
CAM_TXT_STORE = 'rlk:mboss camtx'                                      # {line: {text, background}, hint: {text, background}}
CAM_TEXT_OF = {1: 'rlk_mb_camx1', 2: 'rlk_mb_camx2'}                   # the texts riding camera 1 / 2


def cam_sel(i):
    """The selector of camera i (1 = A, 2 = B)."""
    return f'@e[type=minecraft:item_display,tag={CAM_TAGS[int(i)]},limit=1]'


def cam_req(live=None):
    """The lock request lines of one tick: #mbCam mb 1 and, when given, the live camera (#mbCamId mb 1 | 2)."""
    out = [f'scoreboard players set {CAM_REQ[0]} {CAM_REQ[1]} 1']
    if live is not None:
        assert int(live) in CAM_TAGS, live
        out.append(f'scoreboard players set {CAM_ID[0]} {CAM_ID[1]} {int(live)}')
    return out


def cam(call, **macro):
    """function rlk:mboss/cam/<spawn | spawn_at {id} | fix | float | home | still {s} | ready | kill | release> (hold is rlk:tick's; release: @s = a player,
    idempotent; spawn_at {id:1|2}: camera id for the viewpoint at the execution position looking along the execution
    rotation; fix: @s = a camera placed AT a viewpoint and aimed: the rotation onto the grid, then CAM_BACK forward; float: @s = a camera just
    teleported to its own place: its rotation reaches the client as it is, not on the grid; home, still, ready: the
    scene's way back into play, at the actor's feet, turned as the actor (home: @s = the live camera; still {s}: 1 = the sword on the back))."""
    assert call in CAM_FNS and call != 'hold', call
    if call == 'spawn_at':
        assert set(macro) == {'id'} and int(macro['id']) in CAM_TAGS, macro
        return f'function rlk:mboss/cam/spawn_at {{id:{int(macro["id"])}}}'
    if call == 'still':
        assert set(macro) == {'s'} and macro['s'] in (0, 1), macro
        return f'function rlk:mboss/cam/still {{s:{macro["s"]}}}'
    assert not macro, macro
    return f'function rlk:mboss/cam/{call}'


def cam_dur(i, n):
    """The line that sets camera i's interpolation length for the moves that reach the client after this tick (0 = snap)."""
    assert 0 <= int(n) <= CAM_SEG_MAX, n
    return f'data merge entity {cam_sel(i)} {{teleport_duration:{int(n)}}}'


def cam_resend(n):
    """The line that makes the hold re-send the camera for real during the next n held ticks (a sequence that starts while
    the client may still be loading the place: the arrival)."""
    assert 1 <= int(n) <= 200, n
    return (f'execute unless score {CAM_RESEND[0]} {CAM_RESEND[1]} matches {int(n)}.. run '
            f'scoreboard players set {CAM_RESEND[0]} {CAM_RESEND[1]} {int(n)}')


def _argb(v):
    v &= 0xFFFFFFFF
    return v - (1 << 32) if v >= (1 << 31) else v


def cam_text_geom(spec):
    """(translation y, translation z, scale) of a camera text (CAM_LINE / CAM_HINT): the block's middle at spec['y'] of the
    half picture height (at CAM_FOV_REF), CAM_TEXT_D before the eye; the text block's bottom edge is the display's origin
    and one line is 9 font px of 0.025 * scale blocks (TextDisplayRenderer). The x translation: cam_text_tx."""
    import math
    half = CAM_TEXT_D * math.tan(math.radians(CAM_FOV_REF / 2))
    return (spec['y'] * half - 0.025 * spec['k'] * 4.5, CAM_BACK - CAM_TEXT_D, spec['k'])


def cam_text_tx(spec):
    """The translation x (to the picture's right) of a camera text: its middle at spec['x'] half picture heights."""
    import math
    return spec['x'] * CAM_TEXT_D * math.tan(math.radians(CAM_FOV_REF / 2))


def cam_text_px(spec, fov=CAM_FOV_REF, screen_h=1080):
    """Screen pixels per font pixel of a camera text at a vertical field of view (a glyph is 8 font px tall)."""
    import math
    return 0.025 * spec['k'] / (CAM_TEXT_D * math.tan(math.radians(fov / 2))) * screen_h / 2


def cam_text_box(spec, width, fov=CAM_FOV_REF):
    """(x0, x1, y0, y1) of a camera text's backdrop in the picture at a vertical field of view, in half picture HEIGHTS
    from the middle (x to the right, y up; a 16 : 9 picture reaches x = +-16 / 9): a block of one line `width` font px wide
    (TextDisplayRenderer: the backdrop is 1 font px wider on every side; a line is 9 px, 10 with its gap)."""
    import math
    half = CAM_TEXT_D * math.tan(math.radians(fov / 2))
    px = 0.025 * spec['k']
    ty, _tz, _k = cam_text_geom(spec)
    tx = cam_text_tx(spec)
    return ((tx - (width / 2 + 1) * px) / half, (tx + (width / 2 + 1) * px) / half, (ty - px) / half, (ty + 10 * px) / half)


def _cam_text(key, spec, component):
    val = '{text:"",background:0}' if component is None else f'{{text:{component},background:{_argb(spec["bg"])}}}'
    return [f'data modify storage {CAM_TXT_STORE}.{key} set value {val}', cam('text')]


def cam_line(component=None):
    """The two lines that show a text component (SNBT, e.g. '{text:"...",color:"#F2D0E8"}') as the dialogue line (lower
    third, dark backdrop) on the LIVE camera, or clear it (None): the value goes to storage, mboss/cam/text applies it
    (and again at every cut). No effect while no camera exists."""
    return _cam_text('line', CAM_LINE, component)


def cam_hint(component=None):
    """The same for the small hint in the picture's top right."""
    return _cam_text('hint', CAM_HINT, component)


def repool(pct):
    """Pool split: the body's max HP = #mbTot x pct / 100, full, the bar refills over 30 t."""
    assert 1 <= int(pct) <= 100
    return f'function rlk:mboss/repool {{pct:{int(pct)}}}'


def title(text, sub, color):
    """Rename the fight title (boss bar name, gate texts read cur.title / cur.sub); '' while there is no name to show."""
    for t in (text, sub, color):
        assert '"' not in t and '\\' not in t
    if not (text or sub):
        return ''
    return f'function rlk:mboss/title {{title:"{text}",sub:"{sub}",color:"{color}"}}'


def music(ph):
    """Play the registry music of phase ph (1..9; 0 stops)."""
    assert 0 <= int(ph) <= 9
    return f'function rlk:mboss/music/set {{ph:{int(ph)}}}'
