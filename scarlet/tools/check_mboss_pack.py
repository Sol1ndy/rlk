#!/usr/bin/env python3
"""Static checks for the boss framework and its boss module (the 홍련 pack; run after the generators).

    python3 tools/check_mboss_pack.py

- every enabled registry entry has a module F:<fn root>/ (mboss_lib.fn_root: mboss/<id>, or boss/<id> for a chapter
  boss with "fn") with every contract hook (mboss_lib.HOOKS + HELP_HOOKS);
  macro hooks are macro functions, the others are not
- every generated dispatcher F:mboss/d/<hook> calls existing module functions
- every literal "function rlk:..." reference in F:mboss/**, the chapter-boss roots F:boss/<id>/** and the test aliases
  F:boss/test/** resolves; $(...) suffixed references
  (hz/p/c|r|b, pj/h) have their whole numeric family present
- '$' lines carry $(...) and $(...) appears only in '$' lines
- registry ids/numbers are unique and the arena constants agree with the generated arena
- chapter mode (AZ-CM, scratchpad az/contract/cm.md 15.4): every enabled chapter boss has the 17 hooks + prep (not a
  macro); the creg / cbyid lines of F:mboss/register match the registry's enabled chapter entries; every arenas{}
  entry has F:mboss/arena/<aid>/ensure with its stamp string ("<aid>@<ver>:<looks[0]>", or the stub "<aid>@0:stub" when
  its theme module is missing) and the full F:mboss/ar/<aid>/* set; no $(var) inside a function path (dynamic
  references only as a numeric suffix family, which must be contiguous); every proxy key file
  F:mboss/px/<id>/k/<clip>/<t> is reached by its clip's dispatch tree (no orphan from an older manifest); every
  function path under F:mboss, the boss/<id> roots, F:boss/test and F:room/cboss is a valid lower-case resource location
- special bosses (the only kind in this pack): every enabled special has the 17 hooks + test/help (+
  mboss_lib.SPECIAL_HOOKS), the sreg / sbyid lines of F:mboss/register and #spN match the enabled special entries, each
  one has its F:mboss/cb/inc/<id> (incoming through the floor) and every dispatcher F:mboss/d/<hook> names it; the runtime
  names of the start / end path and of the test aliases exist; F:mboss/sp/won_kill runs the reward (sp/reward) and then
  F:flow/on_clear; no reference into a system this pack removed (REMOVED_NS) from the framework or the module
- the FN-1 Bond-of-Life option (mboss_lib.hz_opts / pj_opts take bol; the branch lines of mboss/hurt, hz/init, pj/launch,
  hz/hurt_pm and the hurt_bol / hz/hurt_pm_bol / hz/init_bol / pj/init_bol bodies; the objective mbBol; cleanup_fight's
  reset; no FN-1 name is ever set outright in F:mboss)
- 홍련 S1 (scratchpad hr/contract.md 3.1): an enabled special that sets an optional hook flag
  (mboss_lib.SPECIAL_OPT_HOOKS: rwHook -> reward) has that hook (not a macro), and F:mboss/sp/reward holds exactly those
  entries' literal hook lines (mboss_lib.special_hook_line) after its "# hr FN-b" comment, at its end (FN-b); the clear
  title (sp/win_title) exists and is called exactly while an enabled special has a winWord (FN-a); death_finish's poof only unless
  cur{poof:0b} (FN-c); the records carry winWord / poof:0b exactly where the registry sets them; FN-f: the wrappers
  mboss/bars_off / bars_on are exactly "flag + bars_hide / bars_show", world skips mboss/bars while #mbBarOff is 1,
  fight_vars and cleanup_fight clear it, start_go's closing bars_show is skipped while it is 1 (홍련 F-I, f2-8: a spawn
  hook's bars(0) holds), no other F:mboss file touches it (bars_hide / bars_show stay flag-free), and
  mboss_lib.bars(on) returns the one wrapper line
- balance gauge (combat overhaul lane B): an enabled entry with "bal" true has mboss_lib.BAL_HOOKS (not macros), and
  mboss/d/bal_has + mboss/d/<BAL_HOOKS> dispatch exactly the flagged entries
- no message of the framework in play: outside the test commands (mboss/test, mboss/ar/<aid>/test, mboss/d/test_help) no
  function of F:mboss runs tellraw, and none sends a title / subtitle / action bar but sp/win_title and the typed line
  mboss/line/** (both only show what the registry / a module gives them) and the empty texts that blank an older one
Exit code 1 on any problem.
"""
import re
import sys
import mboss_lib as L

problems = []
REG = L.load_registry()
FN = L.FN
funcs = {p.relative_to(FN).with_suffix('').as_posix() for p in FN.rglob('*.mcfunction')}


def is_macro(rel):
    return any(l.lstrip().startswith('$') for l in (FN / (rel + '.mcfunction')).read_text(encoding='utf-8').split('\n'))


for b in L.enabled_bosses(REG):
    hooks = L.HOOKS + L.HELP_HOOKS + (L.CHAPTER_HOOKS if b.get('kind', 'mid') == 'chapter' else []) \
        + (L.SPECIAL_HOOKS if b.get('kind', 'mid') == 'special' else [])
    # hr FN-b: an optional special hook is required once the entry sets its flag (rwHook -> reward)
    if b.get('kind', 'mid') == 'special':
        hooks = hooks + [h for f, h in L.SPECIAL_OPT_HOOKS.items() if b.get(f)]
    # combat overhaul lane B: the balance hooks are required once the entry sets "bal"
    if b.get('bal'):
        hooks = hooks + L.BAL_HOOKS
    for h in hooks:
        rel = f'{L.fn_root(b)}/{h}'
        if rel not in funcs:
            problems.append(f'{b["id"]}: missing hook {rel}')
            continue
        want_macro = h in L.MACRO_HOOKS
        if want_macro != is_macro(rel):
            problems.append(f'{rel}: should {"" if want_macro else "not "}be a macro function')
for h in L.HOOKS + [h.replace('/', '_') for h in L.HELP_HOOKS]:
    rel = f'mboss/d/{h}'
    if rel not in funcs:
        problems.append(f'missing dispatcher {rel}')
# combat overhaul lane B: the balance dispatchers name exactly the flagged entries
_bal = sorted(b['n'] for b in L.enabled_bosses(REG) if b.get('bal'))
for h in ['bal_has'] + L.BAL_HOOKS:
    rel = f'mboss/d/{h}'
    if rel not in funcs:
        problems.append(f'missing dispatcher {rel}')
        continue
    got = sorted(int(m) for m in re.findall(r'#mbId mb matches (\d+) ', (FN / (rel + '.mcfunction')).read_text(encoding='utf-8')))
    if got != _bal:
        problems.append(f'{rel}: dispatches {got}, the registry flags bal on {_bal}')
# every tree the framework and its modules generate: F:mboss/**, each module root outside it (boss/<id>), the aliases
ROOTS = ['mboss'] + sorted({L.fn_root(b) for b in REG['boss'] if not L.fn_root(b).startswith('mboss/')}) + ['boss/test']
SCAN = [p for r in ROOTS if (FN / r).exists() for p in sorted((FN / r).rglob('*.mcfunction'))]
for p in SCAN:
    rel = p.relative_to(FN).with_suffix('').as_posix()
    for i, line in enumerate(p.read_text(encoding='utf-8').split('\n'), 1):
        s = line.strip()
        if not s or s.startswith('#'):
            continue
        if s.startswith('$') and '$(' not in s:
            problems.append(f'{rel}:{i} $ line without $(...)')
        if not s.startswith('$') and '$(' in s:
            problems.append(f'{rel}:{i} $(...) in a non-macro line')
        for m in re.finditer(r'function (rlk:[a-z0-9_./-]+)(\$\(\w+\))?', s):
            ref = m.group(1)[4:]
            if m.group(2):
                fam = [f for f in funcs if f.startswith(ref) and f[len(ref):].isdigit()]
                if not fam:
                    problems.append(f'{rel}:{i} no functions for dynamic reference {m.group(0)}')
                else:
                    nums = sorted(int(f[len(ref):]) for f in fam)
                    if nums != list(range(nums[0], nums[-1] + 1)):
                        problems.append(f'{rel}:{i} gaps in {ref}<n>: {nums[0]}..{nums[-1]}')
            elif ref not in funcs:
                problems.append(f'{rel}:{i} missing function rlk:{ref}')
# ranges the runtime clamps to
for fam, lo, hi in (('mboss/hz/p/c/', 1, 60), ('mboss/hz/p/r/', 1, 90), ('mboss/hz/p/b/', 1, 40), ('mboss/pj/h/', 1, 40)):
    missing = [n for n in range(lo, hi + 1) if f'{fam}{n}' not in funcs]
    if missing:
        problems.append(f'{fam}: missing {missing[:5]}...')
# chapter mode
reg_txt = (FN / 'mboss/register.mcfunction').read_text(encoding='utf-8') if (FN / 'mboss/register.mcfunction').exists() else ''
chaps = L.chapter_bosses(REG)
if chaps or L.mid_bosses(REG):
    problems.append('registry: only special bosses belong in this pack')
AR_FNS = ['marker', 'oob', 'sweep', 'ok', 'clamp', 'clamp_step', 'clampw', 'clampw_step', 'leash',
          'full_rim', 'tp_in', 'fl_on', 'fl_off', 'loaded', 'ensure', 'test']
for aid, a in L.arenas(REG):
    for f in AR_FNS:
        if f'mboss/ar/{aid}/{f}' not in funcs:
            problems.append(f'arena {aid}: missing F:mboss/ar/{aid}/{f}')
    if aid == 'plaza':
        continue
    e = FN / f'mboss/arena/{aid}/ensure.mcfunction'
    want = f'{aid}@{a["ver"]}:{a["looks"][0]}' if L.theme_module(a['theme']) else f'{aid}@0:stub'
    if not e.exists() or want not in e.read_text(encoding='utf-8'):
        problems.append(f'arena {aid}: F:mboss/arena/{aid}/ensure missing or without the stamp {want}')
for p in SCAN:
    rel = p.relative_to(FN).with_suffix('').as_posix()
    for i, line in enumerate(p.read_text(encoding='utf-8').split('\n'), 1):
        if re.search(r'function rlk:[a-z0-9_./-]*\$\(\w+\)[a-z0-9_./-]', line):
            problems.append(f'{rel}:{i} $(var) inside a function path (use literal dispatch lines)')
for p in SCAN:
    rel = p.relative_to(FN).with_suffix('').as_posix()
    if not re.fullmatch(r'[a-z0-9_./-]+', rel):
        problems.append(f'{rel}: not a valid function resource location (lower case a-z 0-9 _ . / - only)')
# special bosses (Tachy S1)
specs = L.special_bosses(REG)
m = re.search(r'^data modify storage rlk:mboss sreg set value \[(.*)\]$', reg_txt, re.M)
ids = re.findall(r'(?:^|\},)\{id:"([^"]+)"', m.group(1)) if m and m.group(1) else []
if sorted(ids) != sorted(b['id'] for b in specs):
    problems.append(f'register: sreg {ids} != enabled special entries {[b["id"] for b in specs]}')
for k, v in (('#spN', len(specs)),):
    if specs and f'scoreboard players set {k} mb {v}' not in reg_txt:
        problems.append(f'register: {k} mb {v} missing')
for b in specs:
    if f'{b["id"]}:{{id:"{b["id"]}",n:{b["n"]},' not in reg_txt:
        problems.append(f'register: sbyid.{b["id"]} missing or stale')
    for f in (f'mboss/cb/inc/{b["id"]}',):
        if f not in funcs:
            problems.append(f'special {b["id"]}: missing F:{f}')
    for h in L.HOOKS:
        d = FN / f'mboss/d/{h}.mcfunction'
        # (d/tick: a "bal" entry's line also says `unless score @s grgT matches 1..`, combat overhaul lane B)
        if d.exists() and not re.search(rf'matches {b["n"]} (unless score @s grgT matches 1\.\. )?run', d.read_text(encoding='utf-8')) \
                and h not in L.ALL_MODULE_HOOKS:
            problems.append(f'special {b["id"]}: dispatcher mboss/d/{h} does not name n {b["n"]}')
    if L.arena_of(b, REG)['aid'] == 'plaza':
        problems.append(f'special {b["id"]}: fights in the plaza (a special needs its own arena)')
# the start / end path and the test aliases (README "흐름 연결")
for f in ['mboss/sp/' + n for n in ('start', 'try', 'wait', 'wait_arm', 'retry', 'won', 'won_kill', 'won_cancel', 'reward',
                                     'forget')] \
        + ['mboss/test/' + n for n in ('special', 'help_special', 'won', 'kill', 'abort', 'pattern', 'lock', 'stop')] \
        + ['mboss/bars_off', 'mboss/bars_on'] \
        + ['boss/test/' + n for n in ('special', 'pattern', 'lock', 'kill', 'abort', 'stop')]:
    if f not in funcs:
        problems.append(f'missing runtime name F:{f}')
_wk = [x for x in (FN / 'mboss/sp/won_kill.mcfunction').read_text(encoding='utf-8').split('\n') if x and not x.startswith('#')] \
    if 'mboss/sp/won_kill' in funcs else []
if 'function rlk:mboss/sp/reward' not in _wk or 'function rlk:flow/on_clear' not in _wk \
        or _wk.index('function rlk:mboss/sp/reward') > _wk.index('function rlk:flow/on_clear'):
    problems.append('F:mboss/sp/won_kill: must run function rlk:mboss/sp/reward, then function rlk:flow/on_clear')
# nothing generated may call into a system the split removed (scarlet/README.md "지운 것")
REMOVED_NS = ('element', 'codex', 'lobby', 'cm', 'root', 'invd', 'items', 'shop', 'run', 'ench', 'minimap', 'engravings',
              'lvup', 'ditem', 'room', 'fx/nv', 'boss/raiden', 'boss/apep', 'boss/azhdaha', 'boss/tachy', 'boss/arlecchino')
for p in SCAN:
    rel = p.relative_to(FN).with_suffix('').as_posix()
    for i, line in enumerate(p.read_text(encoding='utf-8').split('\n'), 1):
        if line.startswith('#'):
            continue
        for ref in re.findall(r'function #?rlk:([a-z0-9_./-]+)', line):
            if any(ref == n or ref.startswith(n + '/') for n in REMOVED_NS):
                problems.append(f'{rel}:{i} calls into a removed system: rlk:{ref}')
# 아를레키노 S1: FN-1 (the Bond-of-Life hazard option) and the chapter-4 entry
import inspect  # noqa: E402
for h in ('hz_opts', 'pj_opts'):
    if 'bol' not in inspect.signature(getattr(L, h)).parameters:
        problems.append(f'mboss_lib.{h}: no bol option (FN-1)')
FN1_LINES = {
    'mboss/hurt': 'execute if score @s mbBol matches 1.. run return run function rlk:mboss/hurt_bol',
    'mboss/hz/init': 'execute if score #hzBol mb matches 1.. run function rlk:mboss/hz/init_bol',
    'mboss/pj/launch': 'execute if score #pjBol mb matches 1.. run function rlk:mboss/pj/init_bol',
    'mboss/hz/hurt_pm': 'execute if score @s mbBol matches 1.. run return run function rlk:mboss/hz/hurt_pm_bol',
    'mboss/hurt_bol': 'execute if score #dodged tmp matches 0 run scoreboard players operation #mbHitBol mb = #mbBolIn mb',
    'mboss/hz/hurt_pm_bol': 'scoreboard players operation #mbHitBol mb = #mbBolIn mb',
    'mboss/hz/init_bol': 'scoreboard players reset #hzBol mb',
    'mboss/pj/init_bol': 'scoreboard players reset #pjBol mb',
    'mboss/cleanup_fight': 'execute if score #mbBolRe mb matches -2147483648.. run scoreboard players set #mbBolRe mb 100',
    'mboss/init': 'scoreboard objectives add mbBol dummy',
}
for rel, line in FN1_LINES.items():
    if rel not in funcs or line not in (FN / (rel + '.mcfunction')).read_text(encoding='utf-8').split('\n'):
        problems.append(f'F:{rel}: FN-1 line missing: {line}')
for p in sorted((FN / 'mboss').rglob('*.mcfunction')):
    for i, line in enumerate(p.read_text(encoding='utf-8').split('\n'), 1):
        if re.search(r'scoreboard players (set|add|remove) (#hzBol|#pjBol|#mbBolIn|#mbHitBol) ', line):
            problems.append(f'{p.relative_to(FN).with_suffix("").as_posix()}:{i} sets an FN-1 one-shot name outright (mid-boss fights '
                            'must carry none; only the bol branches copy / reset them)')
# hr S1 (scratchpad hr/contract.md 3.1): FN-a the reward word, FN-b the optional reward hook, FN-c no poof, FN-f the
# module's bars-off flag
def _fn_lines(rel):
    p = FN / (rel + '.mcfunction')
    return p.read_text(encoding='utf-8').split('\n') if p.exists() else []


def _record(txt, b):
    """The SNBT record of entry b in F:mboss/register (balanced braces from '{id:"<id>",n:<n>,'), or ''."""
    i = txt.find(f'{{id:"{b["id"]}",n:{b["n"]},')
    if i < 0:
        return ''
    depth, q = 0, False
    for j in range(i, len(txt)):
        c = txt[j]
        if q:
            q = not (c == '"' and txt[j - 1] != '\\')
        elif c == '"':
            q = True
        elif c == '{':
            depth += 1
        elif c == '}':
            depth -= 1
            if depth == 0:
                return txt[i:j + 1]
    return ''


HR_FN_LINES = {
    'mboss/death_finish': ['execute unless data storage rlk:mboss cur{poof:0b} at @s run particle minecraft:poof ~ ~1 ~ 0.6 1 0.6 0.02 30 force @a[tag=player]',
                           'execute if data storage rlk:mboss cur{poof:0b} at @s run tp @s ~ -250 ~', 'kill @s'],
    'mboss/world': ['execute if score #mbSt mb matches 0..1 unless score #mbBarOff mb matches 1 as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:mboss/bars'],
    'mboss/fight_vars': ['scoreboard players set #mbBarOff mb 0'],
    'mboss/cleanup_fight': ['scoreboard players set #mbBarOff mb 0'],
    'mboss/bars_off': ['scoreboard players set #mbBarOff mb 1', 'function rlk:mboss/bars_hide'],
    'mboss/bars_on': ['scoreboard players set #mbBarOff mb 0', 'function rlk:mboss/bars_show'],
    # 홍련 F-I (f2-8): the framework's start shows the bars only while the spawn hook left them on (her spawn hook's bars(0))
    'mboss/start_go': ['execute unless score #mbBarOff mb matches 1 run function rlk:mboss/bars_show'],
}
# FN-a: the clear title, only while the registry gives one a word
WIN = ['execute if data storage rlk:mboss cur.winWord run function rlk:mboss/sp/win_title']
if any(b.get('winWord') for b in specs):
    HR_FN_LINES['mboss/sp/reward'] = WIN
    HR_FN_LINES['mboss/sp/win_title'] = [
        'title @a[tag=player] title [{nbt:"cur.title",storage:"rlk:mboss",interpret:true},{text:" "},{nbt:"cur.winWord",storage:"rlk:mboss",interpret:true,color:"#FFE08A",bold:true}]']
elif 'mboss/sp/win_title' in funcs or WIN[0] in _fn_lines('mboss/sp/reward'):
    problems.append('F:mboss/sp/reward: a clear title although no enabled special has a winWord (hr FN-a)')
for rel, want in HR_FN_LINES.items():
    have = _fn_lines(rel)
    for line in want:
        if have.count(line) != 1:
            problems.append(f'F:{rel}: hr FN line missing or doubled: {line[:110]}')
for rel in ('mboss/bars_off', 'mboss/bars_on'):
    cmds = [x for x in _fn_lines(rel) if x.strip() and not x.startswith('#')]
    if cmds != HR_FN_LINES[rel]:
        problems.append(f'F:{rel}: must be exactly {HR_FN_LINES[rel]} (hr FN-f)')
# FN-f: only the two wrappers set the flag on / off mid-fight (fight_vars / cleanup_fight clear it; world and start_go read it,
# their pinned lines above); bars_hide / bars_show, which every death / pause / cleanup path calls, never touch it
for p in sorted((FN / 'mboss').rglob('*.mcfunction')):
    rel = p.relative_to(FN).with_suffix('').as_posix()
    for i, line in enumerate(p.read_text(encoding='utf-8').split('\n'), 1):
        if re.search(r'#mbBarOff mb', line) and not line.startswith('#') and rel not in (
                'mboss/bars_off', 'mboss/bars_on', 'mboss/fight_vars', 'mboss/cleanup_fight', 'mboss/world', 'mboss/start_go'):
            problems.append(f'{rel}:{i} touches #mbBarOff (only bars_off / bars_on / fight_vars / cleanup_fight / world / '
                            'start_go may)')
        elif rel == 'mboss/start_go' and re.search(r'#mbBarOff mb', line) and not line.startswith('#') \
                and line != HR_FN_LINES['mboss/start_go'][0]:
            problems.append(f'{rel}:{i} touches #mbBarOff other than its pinned guard line (hr FN-f, F-I f2-8)')
if tuple(L.bars(i) for i in (0, 1)) != ('function rlk:mboss/bars_off', 'function rlk:mboss/bars_on'):
    problems.append('mboss_lib.bars(on) must return the one line function rlk:mboss/bars_off / bars_on (hr FN-f)')
# FN-b: the reward hook lines of mboss/sp/reward = exactly the enabled specials with a flag, after its comment, at its end
rl = _fn_lines('mboss/sp/reward')
want = [L.special_hook_line(b, f) for b in specs for f in L.SPECIAL_OPT_HOOKS if b.get(f)]
try:
    i_c = rl.index('# hr FN-b: per-special reward hooks (registry rwHook)')
    if [x for x in rl[i_c + 1:] if x] != want:
        problems.append(f'F:mboss/sp/reward: the hook lines after its FN-b comment are {rl[i_c + 1:]}, want {want}')
except ValueError:
    problems.append('F:mboss/sp/reward: the "# hr FN-b" comment is missing')
# FN-a / FN-c: the record fields exactly where the registry sets them
for b in L.enabled_bosses(REG):
    rec = _record(reg_txt, b)
    if not rec:
        continue
    ww = b.get('winWord') or None
    if ('winWord:' in rec) != (ww is not None) or (ww is not None and f'winWord:{L.snbt_str(ww)}' not in rec):
        problems.append(f'register: {b["id"]} record winWord does not match the registry ({ww!r})')
    if ('poof:0b' in rec) != (b.get('poof') is False):
        problems.append(f'register: {b["id"]} record poof:0b does not match the registry (poof {b.get("poof")!r})')
# no message of the framework in play (the module's texts: tools/mboss_scarlet/api.py LINES / SKIP_TEXT / WARN_TEXT)
for p in sorted((FN / 'mboss').rglob('*.mcfunction')):
    rel = p.relative_to(FN).with_suffix('').as_posix()
    if rel.startswith('mboss/test/') or rel == 'mboss/d/test_help' or re.fullmatch(r'mboss/ar/(\w+/)?test', rel):
        continue
    for i, line in enumerate(p.read_text(encoding='utf-8').split('\n'), 1):
        if line.lstrip().startswith('#'):
            continue
        if re.search(r'\btellraw ', line):
            problems.append(f'{rel}:{i} writes to the chat outside a test command')
        elif re.search(r'\btitle @\S+ (title|subtitle|actionbar) (?!""|\{text:""\}\s*$)', line) and rel != 'mboss/sp/win_title' \
                and not rel.startswith('mboss/line/'):
            problems.append(f'{rel}:{i} shows a text on the screen: {line[:110]}')
A = REG['arena']
ens = (FN / 'mboss/arena/ensure.mcfunction')
if not ens.exists() or f'{A["theme"]}@{A["ver"]}' not in ens.read_text(encoding='utf-8'):
    problems.append('arena/ensure is missing or stale: run tools/build_mboss_arena.py')
for p in problems:
    print('PROBLEM', p)
print(f'check_mboss_pack: {len(specs)} special boss module(s), {len(L.arenas(REG))} arena(s), {len(problems)} problem(s).')
sys.exit(1 if problems else 0)
