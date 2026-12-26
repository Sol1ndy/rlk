#!/usr/bin/env python3
"""test_seq.py: 홍련's sequences on the new combat (tools/mboss_scarlet/seq.py + cam.py, lane H2; hr_design §3 / §6.2): CS0
`intro`, CS1 `cs1`, the lead-ins, the repel counter, the scene before the ending (`last`) and the ending, with their cameras, lock, lines, effects,
signals, skips and hand-backs.

    python3 test_seq.py <datapack root> [section ...] [--frames <dir with frames.json of hr/h2/sheets.py>]

A section of a single scene, so that parts can run side by side: run:<scene>, stages:<scene>[:<places>], skip:<scene> (run:intro, stages:cs1:ne, skip:last).
Run it from a copy outside the datapack (tools/dev/sim/README.md §1). World: hr/h2/seqsim.py (the sequences driven as the
core contract says, the core parked; the F5 view and the lock of hr/h2/camsim.py; the kit stubbed and logged).

  static  CONTRACT = 2; one service per api.SEQS; every entry file (start / tick / cancel, skip of api.SEQ_EXTRA, lock /
          again / actor / recam / fin / cam of the locked ones); the lock request only in lock; no core / framework-private call, no
          game-mode or spectate command, no chat line, no tip text; vanilla sound ids; every function reference exists;
          no negative literal; the shot tables = the design's cut ticks and cameras, alternating A / B; the lock spans
  run     per sequence at the centre stage: its length; the request on every tick of its lock span, the player held from
          tick 1, released at the span's end, nothing left; the live camera of every tick; at every cut tick the stand
          where the table puts it (stage / her frame) looking at its look point; each line id at its tick (verbatim text,
          span; a line without a text: nothing is typed or sent); overlays, signals, music, the title, the look request;
          her marks and the distances of the design
  stages  cs1 / repel on a stage at the centre and at radius 24 on four bearings (there the stage's forward is the arena
          centre), the intro and the ending on their own spot: every lens inside the walk disc, 0.2 b or more over the
          floor, in an air cell of the real arena; her feet and head in free cells inside the arena floor at every tick
  skip    (12-24h) 등장 · cs1 · 엔딩: 점프 키를 20틱 누르고 있으면 그다음 틱에 마지막 부분의 바로 앞(api.SKIP_TO 의 한 틱 앞)에 서고, 거기서부터 끝까지 모든 틱이
          다 본 실행과 같다. 누른 채로 들어온 키, 중간에 놓은 키, 늦은 키, Shift 는 아무 일도 하지 않는다. 반격 장면(repel, last)은 건너뛸 수 없고 표시도 없다
  life    every exit path of every locked sequence: the end, cancel at any tick, pause and resume (death, Ronova's revive),
          /reload, relog, the live and the idle stand killed, the framework's cleanup, uninstall: the player released,
          no stand, stage, prop or flag left; 멈춤이 끝나 장면이 이어지면 바로 다시 잡히고, 신호는 제 틱에 온다; the developer mode (never locked);
          the real core: the intro from the rift to the fight, the kill through the ending to its end
  lost    (12-24e) 장면마다 방해받지 않은 실행 하나와, 처음부터 끝까지 잠금을 번갈아 빼앗는 실행 하나를 견준다: 통째로 풀기, 요청 한 틱 끊기, 한 틱 멈춤,
          게임 모드 바꾸기, 아바타 · 비추던 카메라 · 두 카메라 · 배우 지우기, 몸 표식이 플레이어에게 넘어옴. 그다음 틱에 이미 다시 잡혀 있고 모든 틱의
          잠금 · 카메라 · 화면 효과 · 달 · HUD 가 방해받지 않은 실행과 같으며, 배우가 제자리에 서 있고, 끝에 남는 것도 같다
  actor   a dry build with the actor lines on (api.actor_ready): spawn as the player at the stage in the first tick, the
          clip of each sequence, #cavT cine = #sq and tick every locked tick, on ST2 from the ending's cut at 378, stop at
          the end / cancel; 풀렸다가 다시 잡히면 배우도 다시 선다
  frames  the shot sheets' report (hr/h2/sheets.py: the real arena, stand-in figures): no lens in a block or a plant, no
          shot that never shows its subject; computed here when --frames is not given
"""
import json
import math
import re
import shutil
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE / 'lib'))
sys.path.insert(0, str(HERE.parent / 'h2'))
import hrsim as H  # noqa: E402
import camsim as CS  # noqa: E402
import seqsim as Q  # noqa: E402
from mcsim import Ctx, split  # noqa: E402

ARGS = list(sys.argv[1:])
FRAMES = None
if '--frames' in ARGS:
    i = ARGS.index('--frames')
    FRAMES = Path(ARGS[i + 1])
    del ARGS[i:i + 2]
DP = Path(ARGS[0]).resolve()
SECT = ARGS[1:]


def only(section, names, k=1):
    """The names this call asks for in a section, `<section>:<scene>[:<places>]` (k: 1 the scene, 2 the places); all of them without one."""
    ask = [x.split(':')[k] for x in SECT if x.startswith(f'{section}:') and x.count(':') >= k]
    return tuple(n for n in names if not ask or any(n in a if k == 2 else n == a for a in ask))


F = DP / 'data/rlk/function'
SQ = F / 'boss/scarlet/seq'
sys.path.insert(0, str(DP / 'tools'))
from mboss_scarlet import api, seq as SEQ, cam as CAM, post as PF, s3lib as S3  # noqa: E402
import mboss_lib as L  # noqa: E402

sys.path.insert(0, str(DP / 'tools/post_fx'))
from lens import EFFECTS as LENSES  # noqa: E402

LAST_CK = ['']


def ck(name, ok, info=''):
    LAST_CK[0] = name
    return H.ck(name, ok, info)


C0 = H.C0
TR = SEQ.tracks()
LOCKED = ('intro', 'cs1', 'repel', 'last', 'ending')


def want(n):
    return not SECT or any(x.split(':')[0] == n for x in SECT)


# ---- the design's tables (hr_design §3, written out: the test must not read them back from the code under test) -----------
# (HF-B, HB-06) every line on a shot close on her: CS0 (16 shots) I10b (994), I11 to 1133 (the silhouette I12 1134-1180 has no line),
# I13 from 1181, I14 from 1355 (she stands in the picture while line 8 runs), I15 from 1462 in one shot to the leap; CS1 S4b (110), S10 close on her to 675, the field from 675; the ending E9b (420), E14
# (908), E15 from 936. (12-24h: the gaps between the lines after the film)
CUTS = {
    'intro': [(0, 2), (150, 1), (240, 2), (449, 1), (527, 2), (705, 1), (786, 2), (944, 1), (994, 2), (1060, 1), (1134, 2),
              (1181, 1), (1355, 2), (1462, 1), (1694, 2), (1758, 1)],
    # (12-24b, after the user's film) cs1: S9 and the drink in one take 415-534, the shot under the brim 535-674, the sweep and the red wave from 675
    'cs1': [(0, 1), (9, 2), (84, 1), (110, 2), (180, 1), (255, 2), (311, 1), (375, 2), (415, 1), (535, 2), (675, 1)],
    # (12-24b) repel: the lock 0-65, back to back and the throw in one take 66-101, the landing 102, the kick 132
    'repel': [(0, 1), (66, 2), (102, 1), (132, 2)],
    # `last` (the counter at 5 %): his shoulder and the ring 0-29, the lotus from above 30, she before the lens 53, he near 64, the thrust and the cut 72, the throw from behind her 103, the draw 125
    'last': [(0, 2), (30, 1), (53, 2), (64, 1), (72, 2), (103, 1), (125, 2)],
    # (12-24b) the ending: the run-in 169, the clash 190, the exchange in short shots 206-305, the landing 306
    # the charge: both 122, her 132, the actor 145, she comes at the lens 158, both 169
    'ending': [(0, 1), (54, 2), (94, 1), (122, 2), (132, 1), (145, 2), (158, 1), (169, 2), (190, 1), (206, 2), (222, 1), (240, 2), (256, 1), (274, 2), (292, 1), (306, 2), (378, 1),
               (420, 2), (470, 1), (571, 2), (631, 1), (715, 2), (872, 1), (908, 2), (936, 1), (1118, 2), (1258, 1), (1450, 2)],
}
LEN = {'intro': 1930, 'cs1': 755, 'lead60': 56, 'repel': 148, 'lead5': 116, 'lead_re': 60, 'ending': 1418, 'last': 140}
LOCK = {'intro': (0, 1930), 'cs1': (0, 755), 'repel': (0, 148), 'ending': (0, 1452)}      # the ending: the core ends it at 1418, its lock runs on until the black is over the picture
LOCK['last'] = (0, 141)                                         # its last tick (140) is the ending's first: held in it too
END = {n: LOCK[n][1] for n in ('intro', 'cs1', 'repel', 'ending')} | {'last': 140}      # the tick a scene ends in
HOLD = 20                                                       # ticks the jump key is held for a skip (rlk:view/skip/tick)
SKIP = {'intro': 1758, 'cs1': 601, 'ending': 1258}              # a skip goes on from here: she stands before the player (line 11), the hat put on (line 15), the hat tip (line 23)
ASK = 20                                                        # ... and is asked for until so many ticks before
LINE_T = {'intro': {1: 460, 2: 553, 3: 690, 4: 786, 5: 995, 6: 1182, 7: 1265, 8: 1365, 9: 1466, 10: 1567, 11: 1764},
          'cs1': {13: 110, 14: 267, 15: 621, 16: 669},
          'ending': {17: 420, 18: 494, 19: 643, 20: 731, 21: 936, 22: 1128, 23: 1276}}
LINE_SPAN = {1: 56, 2: 67, 3: 65, 4: 92, 5: 138, 6: 73, 7: 45, 8: 40, 9: 98, 10: 72, 11: 67, 13: 52, 14: 40, 15: 36, 16: 36,
             17: 58, 18: 66, 19: 42, 20: 118, 21: 128, 22: 128, 23: 88}
# (12-24h, the user: 「대사 간의 간격이 너무 짧은 구간이 몇 개 있어. 원본 영상을 보고 간격을 조절해줘」) from the end of one line to the start of the next in the film, seconds
FILM_GAP = {(1, 2): 1.85, (2, 3): 3.5, (3, 4): 1.5, (4, 5): 5.9, (5, 6): 2.45, (6, 7): .5, (7, 8): 2.75, (8, 9): 3.05, (9, 10): .15, (10, 11): 6.25, (13, 14): 5.25, (15, 16): .5,
            (17, 18): .8, (18, 19): 4.15, (19, 20): 2.25, (20, 21): 4.4, (21, 22): 3.2, (22, 23): .95}      # (14 to 15, the drink: 19.7 s there, 15.7 s here)
# lines on a close shot that does not hold her whole face: the cup before the moon with her own eyes (3), her hands on the sword with her
# mouth at the upper edge (5), her mouth under the brim (11). There the lens is within NEAR_D of her head
NEAR, NEAR_D = {'intro': ('I6', 'I8', 'I11', 'I18')}, 1.1
GONE = {'intro': (1692, 1693, *range(1718, 1728)),              # she has leapt out of I15's picture: the moon alone before the cut; I16: up in the fog, she drops into the picture
        'last': (53,)}                                          # the tick of the cut: the field and the moon, she comes in past the lens from the next one on
COMES = {'intro': range(944, 967)}                              # I10: the guest walks into the picture past the lens, whole in it from 967 on
COMES70 = {'ending': (169, 170, 171)}                           # the charge, both the second time: at 70 the two run in from the edges (171: his feet only); at 90 and 110 whole on every tick
WIDE = {'cs1': range(675, 705)}                                 # line 16 (669-704) runs on over the petal and the field
SOFT = set()                                                    # (scene, shot): one of its figures stands out of focus on purpose (F6)
# (12-24f, the user: no fade where a scene hands back: the lens goes home into the player's own view, S12. 12-24g, the user: only the ending closes in black)
OVL = {'intro': [(0, 'black', 0, 34, 8)], 'cs1': [(0, 'white', 0, 2, 2)],
       'repel': [(0, 'white', 0, 1, 2)],
       'ending': [(0, 'white', 0, 2, 1), (1410, 'black', 30, 50, 36)],
       'lead60': [], 'lead5': [], 'lead_re': []}
OVL['last'] = [(0, 'white', 0, 1, 2), (37, 'white', 0, 2, 0)]
SIGS = {'last': [(97, 5)], 'repel': [(49, 1), (101, 2), (129, 3)], 'lead5': [(60, 4)], 'lead_re': [(10, 4)], 'lead60': [], 'intro': [], 'cs1': [],
        'ending': []}
# her mark on the stage axis at a tick (f, tolerance) and the distance her <-> the actor the design names
HER_F = {'intro': [(0, 20.73), (1478, 20.73), (1598, 13.5), (1689, 13.5), (1730, 6.5), (1930, 6.5)],
         'cs1': [(0, 9.0), (10, 2.25), (30, 2.25), (50, 9.0), (755, 9.0)],
         'repel': [(6, 1.95), (36, 1.1), (64, 1.2), (101, 3.0), (135, 8.0), (140, 9.0)],
         'ending': [(0, 4.7), (22, 2.9), (32, 4.1), (54, 3.5), (90, 7.2), (174, 11.0), (187, 4.75), (300, 4.75), (334, 10.5)]}
HER_F['last'] = [(0, 11.95), (4, 11.95), (58, 4.7), (71, 4.7), (80, 2.54), (84, 2.54), (88, 2.04), (110, 4.7), (140, 4.7)]
HER_F2 = {'ending': [(378, 9.0), (908, 3.0), (936, 4.9), (1118, 9.0), (1200, 4.5), (1418, 4.5)]}
DIST = {'intro': [(1, 26.7), (149, 19.35), (151, 25.6), (250, 20.7), (1598, 13.5), (1930, 6.5)],
        'cs1': [(0, 9.0), (20, 2.25), (58, 10.2), (80, 9.0), (755, 9.0)],
        'repel': [(20, 1.95), (44, 0.6), (72, 0.6), (110, 2.05), (140, 9.0)],
        'ending': [(0, 4.4), (24, 1.6), (60, 2.2), (174, 11.0), (190, 2.25), (228, 2.2), (338, 12.0), (378, 9.0), (1418, 4.5)]}


DIST['last'] = [(0, 1.95), (58, 5.3), (70, 4.6), (80, 2.5), (88, 2.0), (110, 4.65), (140, 4.4)]


def actor_shift(name, t):
    """The actor's root in its stage frame at a tick (its built clip: tools/player_motion/cine/manifest.json)."""
    sh = SEQ.actor_man()['clips'][{'intro': 'cs0'}.get(name, name)]['tick']['shift']
    return sh[min(t, len(sh) - 1)]


def lens_reach(name):
    """How far (blocks) the lens lens_<name> is sharp: FOCUS of tools/post_fx/lens.py."""
    return float(LENSES[f'lens_{name}']['define']['FOCUS'])


def fn_lines(p):
    return [l for l in p.read_text(encoding='utf-8').split('\n') if l.strip() and not l.startswith('#')]


def all_seq_files():
    return sorted(SQ.rglob('*.mcfunction'))


def tick_files(name, kind='k'):
    """{tick: lines} of a sequence's leaf files (a shared leaf <a>_<b> counts for each of its ticks)."""
    out = {}
    for p in sorted((SQ / name / kind).glob('*.mcfunction')):
        a, _, b = p.stem.partition('_')
        for t in range(int(a), int(b or a) + 1):
            out[t] = fn_lines(p)
    return out


# ============================================================================================================ static
def static():
    src = (DP / 'tools/mboss_scarlet/seq.py').read_text(encoding='utf-8')
    ck('S1 seq.py declares CONTRACT = 2 (api.SEQ_CONTRACT)', re.search(r'^CONTRACT\s*=\s*2\b', src, re.M) and api.SEQ_CONTRACT == 2)
    ck('S1 one service per api.SEQS', [s.name for s in SEQ.SERVICES] == list(api.SEQS) == list(LEN) and api.SEQ_LEN == LEN)
    miss = []
    for n in api.SEQS:
        for f in ('start', 'tick', 'cancel') + tuple(api.SEQ_EXTRA.get(n, ())) + (('lock', 'again', 'actor', 'recam', 'cam') + (() if n == 'last' else ('fin',)) if n in LOCKED else ()):      # (`last`: the kill in its last tick ends it)
            if not (SQ / n / f'{f}.mcfunction').exists():
                miss.append(f'{n}/{f}')
    ck('S1 every entry file exists (start / tick / cancel, skip, lock / again / actor / recam / fin / cam)', not miss, str(miss))
    ck('S1 the lock spans of hr_design §3.0', SEQ.LOCK == LOCK, str(SEQ.LOCK))
    # the shot tables
    for n, cuts in CUTS.items():
        got = [(t, c) for t, c, _nm in TR[n].cuts()]
        ck(f'S2 {n}: the cut ticks and cameras of the design ({len(cuts)} shots)', got == cuts, str([x for x in got if x not in cuts]))
        ck(f'S2 {n}: consecutive shots alternate A / B', all(a[1] != b[1] for a, b in zip(got, got[1:])))
    ck('S2 CS0 has 16 shots, I18 at 1758 on camera A',
       len(CUTS['intro']) == 16 and api.INTRO_END_T == 1758 and TR['intro'].shot_at(1758).t == 1758 and TR['intro'].shot_at(1758).cam == 1)
    # (HF-B, HB-03) every locked start makes its stands at their first shots (mboss/cam/spawn_at, the rotation in the NBT),
    # never with the plain spawn at the stage marker
    sp = {n: fn_lines(SQ / n / 'start.mcfunction') for n in ('intro', 'cs1', 'repel', 'last', 'ending')}
    ck('S2 the ending makes cameras of its own only when none stand (after `last` they do)',
       [ln for ln in sp['ending'] if 'm/cams' in ln] == [f'execute if score {SEQ.SEAM_FP} hr matches 0 run function {SEQ.SEQ}/ending/m/cams'] and not any('mboss/cam/' in ln for ln in sp['ending']),
       str([ln for ln in sp['ending'] if 'cam' in ln]))
    sp['ending'] = fn_lines(SQ / 'ending/m/cams.mcfunction')
    ck('S2 each locked start makes both stands with mboss/cam/spawn_at {id:1} / {id:2} (not cam/spawn)',
       all(sum('mboss/cam/spawn_at {id:1}' in ln for ln in ls) == 1 and sum('mboss/cam/spawn_at {id:2}' in ln for ln in ls) == 1
           and not any(ln.endswith('rlk:mboss/cam/spawn') for ln in ls) for ls in sp.values()), str({n: [ln for ln in ls if 'cam/' in ln] for n, ls in sp.items()}))
    reveal()
    # (12-24b) the ending's lenses are laid out for every stage by hand (the close shots stand nearer than the walk disc's edge): not clamped
    ck('S2 cs1 and repel clamp their eyes into the walk disc; the intro (fixed), `last` and the ending (one spot of the field) do not',
       all(s.clamp for n in ('cs1', 'repel') for s in TR[n].shots) and not any(s.clamp for n in ('intro', 'last', 'ending') for s in TR[n].shots))
    # rules over the generated files
    files = all_seq_files()
    snd_ids = set((HERE.parent.parent / 'rd/tests/sound_ids.txt').read_text(encoding='utf-8').split()) \
        if (HERE.parent.parent / 'rd/tests/sound_ids.txt').exists() else None
    bad = {k: [] for k in ('negative literal', 'request outside lock', 'core call', 'gamemode / spectate', 'chat', 'sound',
                           'missing function', 'macro', 'upper case id', 'execute subcommand after run')}
    for p in files:
        rel = p.relative_to(SQ).as_posix()[:-11]
        for ln in fn_lines(p):
            body = ln[1:] if ln.startswith('$') else ln
            if re.search(r'scoreboard players (add|remove) \S+ \S+ -', body):
                bad['negative literal'].append((rel, ln))
            if ('#mbCam mb 1' in body and not rel.endswith('/lock')) or ('#mbCam mb' in body and not rel.endswith(('/lock', '/cancel'))):
                bad['request outside lock'].append((rel, ln))
            if re.search(r'function rlk:boss/scarlet/(core|ai|shield|ult|hud|ev|test|p|g)/', body) and 'ev/apply' not in body and 'ev/title' not in body:
                bad['core call'].append((rel, ln))
            if re.search(r'(^| run )(gamemode|spectate) ', body):
                bad['gamemode / spectate'].append((rel, ln))
            if re.search(r'(^| run )(tellraw|say|msg|tell) ', body):
                bad['chat'].append((rel, ln))
            for m in re.finditer(r'playsound (\S+)', body):
                if snd_ids is not None and m.group(1) not in snd_ids:
                    bad['sound'].append((rel, m.group(1)))
            for ref in re.findall(r'function (rlk:[A-Za-z0-9_/.-]+)', body):
                if not (F / (ref.split(':', 1)[1] + '.mcfunction')).exists() and not ref.startswith('rlk:char/cine/'):
                    bad['missing function'].append((rel, ref))
                if ref != ref.lower():
                    bad['upper case id'].append((rel, ref))
            if ln.startswith('$') != ('$(' in ln):
                bad['macro'].append((rel, ln))
            # (round V: the real server refused `... run as @a ... run playsound`; the simulators ignore an unknown command)
            if re.search(r' run (as|at|if|unless|positioned|rotated|facing|store|in|anchored|align|on) ', body):
                bad['execute subcommand after run'].append((rel, ln))
    for k, v in bad.items():
        ck((f'S3 seq/**: no {k}' if k != 'request outside lock' else 'S3 seq/**: the lock request is set only in lock files (a cancel takes it back)') if k not in ('sound', 'macro') else f'S3 seq/**: {"vanilla sound ids only" if k == "sound" else "a macro line has $(...) and only a macro line"}',
           not v, str(v[:4]))
    ck('S3 the sound list of the vanilla jar was there to check against', snd_ids is not None)
    titles = [(p.relative_to(SQ).as_posix(), ln) for p in files for ln in fn_lines(p) if re.search(r'(^| run )title ', ln)]
    ck('S3 the only title command of seq/** is the blank actionbar at a start', all('actionbar ""' in ln for _r, ln in titles), str([x for x in titles if 'actionbar ""' not in x[1]][:3]))
    ck('S3 the hudHold of every locked sequence, each tick', all(SEQ.HUD_HOLD in fn_lines(SQ / n / 'tick.mcfunction') for n in LOCKED)
       and not any(SEQ.HUD_HOLD in fn_lines(SQ / n / 'tick.mcfunction') for n in ('lead60', 'lead5', 'lead_re')))
    # lines: at their ticks, once: the kit's fx/hud/line {id} (the block with her name, tools/build_dialogue.py: what it shows and for
    # how long is tested in tools/dev/sim/sk/test_talk.py)
    kit = json.loads((DP / 'tools/mboss_hr_fx_manifest.json').read_text(encoding='utf-8'))
    why = []
    for n, tab in LINE_T.items():
        k = tick_files(n)
        allc = [(t, int(m.group(1)), ln) for t, ls in k.items() for ln in ls for m in [re.search(r'fx/hud/line \{id:(\d+)\}', ln)] if m]
        if sorted(c[:2] for c in allc) != sorted((t, i) for i, t in tab.items() if api.LINES[i]) or any(ln != f'function rlk:boss/scarlet/fx/hud/line {{id:{i}}}' for _t, i, ln in allc):
            why.append((n, allc))
    ck('S4 each line id with a text at its tick, once (1-11 intro, 13-16 cs1, 17-23 ending), by the kit\'s fx/hud/line; one without a '
       'text is not sent at all', not why, str(why[:2]))
    cam = [(p.relative_to(SQ).as_posix(), ln) for p in files for ln in fn_lines(p) if 'camtx' in ln or 'mboss/cam/text' in ln]
    ck('S4 seq/** never writes or draws a text of the camera', not cam, str(cam[:3]))
    ck('S4 the lines are api.LINES verbatim, their spans the design\'s',
       all(api.LINE_AT[i][2] == sp for i, sp in LINE_SPAN.items()) and set(api.LINES) >= set(LINE_SPAN)
       and all(kit['lines'][str(i)]['text'] == api.LINES[i] and kit['lines'][str(i)]['on_screen'] == sp for i, sp in LINE_SPAN.items())
       and all(' '.join(api.LINE_PAGES.get(i) or (api.LINES[i],)) == api.LINES[i] for i in api.LINES))
    at = {i: t for tab in LINE_T.values() for i, t in tab.items()}
    gap = {(a, b): (at[b] - at[a] - LINE_SPAN[a]) / 20 for a, b in FILM_GAP}
    ck('S4 the gaps between the lines are those of the film (within 0.2 s)', all(-.11 <= gap[k] - g <= .2 for k, g in FILM_GAP.items()), str({k: (round(gap[k], 2), g) for k, g in FILM_GAP.items() if not -.11 <= gap[k] - g <= .2}))
    # round V (v_brief VC 1-3, 5, 8): the camera rules in the tables and the generated files
    for n in LOCKED:
        tr = TR[n]
        segs = tr.segments()
        ck(f'S6 {n}: every segment lasts 1..{CAM.SEG_MAX} ticks ({len(segs)} placements after the first keyframes)',
           all(1 <= at - t <= CAM.SEG_MAX and 0 < dur <= CAM.SEG_MAX for _nm, _c, t, at, dur, _k in segs), str([x for x in segs if not 1 <= x[3] - x[2] <= 59][:3]))
        ck(f'S6 {n}: every shot lasts at least {CAM.PRE} ticks (the idle camera settles) and its last move ends before the next cut',
           all(b.t - a.t >= CAM.PRE and a.last_motion() < b.t for a, b in zip(tr.shots, tr.shots[1:])))
        cl = tr.lines()
        dur_err = []
        for sh in tr.shots:
            cur = 0
            if sh.t > 0 and not (any('teleport_duration:0}' in x for x in cl.get(sh.t - 3, [])) and any(f'mboss/cam/{"float" if sh.way else "fix"}' in x for x in cl.get(sh.t - 2, []))):
                dur_err.append((sh.name, 'no preparation'))
            for kf in sh.keys:
                if kf.dur != cur:
                    if not any(f'rlk_mb_cam{sh.cam},limit=1] {{teleport_duration:{kf.dur}}}' in x for x in cl.get(kf.t - 1, [])):
                        dur_err.append((sh.name, kf.t, kf.dur))
                    cur = kf.dur
                if sum(f'mboss/cam/{"home" if kf.home else "fix"}' in x and f'rlk_mb_cam{sh.cam}' in x for x in cl.get(kf.t, [])) < 1:
                    dur_err.append((sh.name, kf.t, 'no placement'))
        ck(f'S6 {n}: each cut prepared (duration 0 three ticks ahead, the placement two ticks ahead), each segment\'s duration set '
           'the tick before its placement', not dur_err, str(dur_err[:4]))
        chase = {t for sh in tr.shots for t0, t1, *_r, kind in sh.moves if kind in ('chase', 'home') for t in range(t0, t1)}
        placed = sorted(t for t, ls in cl.items() if any('mboss/cam/fix' in x for x in ls))
        runs = [t for t in placed if t not in chase and t - 1 in placed and t + 1 in placed and (t - 1) not in chase]
        ck(f'S6 {n}: no placement on three ticks running outside a chase and the way home ({len(placed)} placement ticks, {len(chase)} of a chase)',
           not runs, str(runs[:6]))
        ways(n)
    # 건너뛰기 (12-24h): 장면은 키를 보지 않는다. 마지막 부분의 20틱 앞까지 틱마다 rlk:view/skip/tick 을 부르고, 1 이 온 다음 틱에 마지막 부분의 바로 앞에 선다
    lib = {f: fn_lines(SQ / f'lib/{f}.mcfunction') for f in ('skipin', 'skipgo', 'land', 'landed')}
    ck('S7 the scenes that can be skipped, and where they go on (the user: the last part of the scene; not the scenes at the end of the parry patterns)', api.SKIP_TO == SKIP and api.SKIP_LAST == ASK, str(api.SKIP_TO))
    ck('S7 lib/skipin: rlk:view/skip/tick decides, or the tick a test has set (#skp hr)', lib['skipin'][-1] == 'return run function rlk:view/skip/tick' and len(lib['skipin']) == 2 and '#skp hr = #sq hr run return 1' in lib['skipin'][0],
       str(lib['skipin']))
    ck('S7 lib/skipgo: a tick ahead of the landing the parts of both models stop sliding', sum('{teleport_duration:0}' in x for x in lib['skipgo']) == 2 and 'scoreboard players set #sq_skd hr 1' in lib['skipgo'], str(lib['skipgo']))
    for n, to in SKIP.items():
        tk, last = fn_lines(SQ / n / 'tick.mcfunction'), to - ASK
        go = [f'execute if score #sq_skd hr matches 1 run return run function {SEQ.SEQ}/{n}/skip',
              f'execute if score #sq_skd hr matches 2 run function {SEQ.SEQ}/lib/landed',
              f'execute if score #sq_skd hr matches 0 if score #sq hr matches ..{last} if function {SEQ.SEQ}/lib/skipin run return run function {SEQ.SEQ}/lib/skipgo']
        i = tk.index(go[0]) if go[0] in tk else -1
        ck(f'S7 {n}: the tick asks up to {last}, behind the lock and before the timeline, and a tick that skips plays nothing of the timeline',
           i > next(i for i, x in enumerate(tk) if x.endswith(f'{n}/lock')) and tk[i:i + 3] == go and i + 2 < next(i for i, x in enumerate(tk) if '/k/' in x or '/kb/' in x), str(tk[:6]))
        ls, off = fn_lines(SQ / n / 'skip.mcfunction'), 'function rlk:view/skip/off'
        ck(f'S7 {n}: the landing stands on the tick before {to}, lets the parts slide again and leaves the prompt alone',
           f'scoreboard players set #sq hr {to - 1}' in ls and ls[0].endswith('seq/lib/land') and sum('{teleport_duration:1}' in x for x in ls[-2:]) == 2 and off not in ls)
        ck(f'S7 {n}: ... under a short black, laid once', [x for x in ls if 'fx/hud/ovl' in x] == ['function rlk:boss/scarlet/fx/hud/ovl {g:"black",in:0,hold:6,out:8}'])
        ck(f'S7 {n}: the prompt goes off at the end and at a cancel, and #sq_skd with it',
           all(off in fn_lines(SQ / n / f'{f}.mcfunction') and 'scoreboard players set #sq_skd hr 0' in fn_lines(SQ / n / f'{f}.mcfunction') for f in ('fin', 'cancel')))
        lens = [x for x in ls if 'posteffect add' in x and 'rlk:lens_' in x]
        ck(f'S7 {n}: the landing lays the lens of the tick before {to} on the picture', [x.split('rlk:lens_')[1] for x in lens] == [x for x in [[v for t0, v in PF.LENS[n] if t0 < to][-1]] if x], str(lens))
        part = [x for x in ls if x.startswith('data merge entity ') and 'transformation' in x]
        ck(f'S7 {n}: the landing sets every part of her model once, at once', len(part) == len({x.split()[3] for x in part}) == len(api.rig_manifest()['parts']) and all('interpolation_duration:0' in x for x in part), str(len(part)))
    free = [n for n in api.SEQS if n not in SKIP]
    ck(f'S7 the others ({", ".join(free)}) cannot be skipped: no file, no question, no prompt', not any((SQ / n / 'skip.mcfunction').exists() for n in free)
       and not [ln for n in free for p in sorted((SQ / n).rglob('*.mcfunction')) for ln in fn_lines(p) if 'skip' in ln or '#sq_skd' in ln])
    ck('S7 seq/** reads no key itself', not [ln for p in files for ln in fn_lines(p) if 'predicate rlk:in_' in ln])
    now = 'execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now'
    for rel in ('intro/skip', 'cs1/skip', 'ending/skip', 'cs1/start', 'repel/start', 'last/start', 'ending/start'):
        ls = fn_lines(SQ / f'{rel}.mcfunction')
        tp_i = [i for i, x in enumerate(ls) if re.search(r'(seq/[a-z0-9]+/m/(mark|drop|lie|lay|end)$)|( run tp @s ~ ~ ~$)', x)]
        ck(f'S8 {rel}: her model follows an instant move of her body in the same tick (rig/follow_now at the body after it and '
           'after her turn)', tp_i and now in ls and ls.index(now) > tp_i[-1]
           and not any('rotate @s' in x for x in ls[ls.index(now):ls.index(now) + 1]), str(tp_i))
    # the lens (12-24e; the user: the blur of the scenes comes and goes): on every tick of a scene one lens lies on the picture, the one post.LENS names for
    # the shot, and it is the first effect of all, so that the colours, the lights and the tilts lie over it
    for n in LOCKED:
        ks, on, bad = {0: fn_lines(SQ / n / 'start.mcfunction'), **{t: x for t, x in tick_files(n).items() if t}}, [], []
        for t in range(LOCK[n][1]):
            for ln in ks.get(t, []):
                m = re.search(rf'function rlk:boss/scarlet/seq/{n}/(m/\w+)$', ln)
                for x in fn_lines(SQ / n / f'{m[1]}.mcfunction') if m else [ln]:
                    e = re.search(r'posteffect (add|remove) @\S+ rlk:(\w+)$', x)
                    if e and e[1] == 'remove' and e[2] in on:
                        on.remove(e[2])
                    elif e and e[1] == 'add' and e[2] not in on:
                        on.append(e[2])
            want_ = [x for t0, x in PF.LENS[n] if t0 <= t][-1]
            own, home = [x for x in on if x.startswith('lens_') or x in PF.OWN], not want_ and t >= PF.LENS[n][-1][0]      # (home: at the end nothing is out of focus, as in play)
            if t > 1 and (own != ([] if home else on[:1]) or (want_ and on[:1] != [f'lens_{want_}'])):
                bad.append((t, list(on)))
        ck(f'S9 {n}: one lens on every tick, the one of post.LENS, under every other effect', not bad, str(bad[:4]))
        # S12 (12-24f, the user: no fade between a scene and play): the scene ends in the player's own view, in the colours of play
        end = LOCK[n][1]
        if n != 'last':                                             # (`last` ends in the ending)
            t1, frame, back = SEQ.TRACKS[n].back
            at = {k: [t for t, ls in sorted((SEQ.TRACKS[n].lines() if k == 'home' else tick_files(n)).items()) if any(f'mboss/cam/{k}' in x for x in ls)] for k in ('home', 'still', 'ready')}
            sh, K = SEQ.TRACKS[n].shots[-1], SEQ.TRACKS[n].shots[-1].keys
            ck(f'S12 {n}: the lens goes home before the release (its last step from {at["home"]}, the end {end}), the hidden avatar takes the place '
               f'{at["still"]}, the rig shows a tick before', at['home'] == [t1] and t1 <= end - 2 and at['still'] == [end - 5] and at['ready'] == [end - 1]
               and (sh.way or (K[-1].home == frame and K[-1].at == end)), str(at))
            # its last step only rises, as fast as the client's own rise after the release begins (cam.HOME_RISE)
            d = [b - a for a, b in zip(*((sh.way.at(t1)[0], sh.way.at(end)[0]) if sh.way else ((K[-2] if len(K) > 1 else sh).eye[1:], K[-1].eye[1:])))]; v = d[1] / (end - t1)
            ck(f'S12 {n}: the last step of the lens is a rise of {v:.3f} b a tick and nothing else', max(abs(d[0]), abs(d[2])) < 1e-6 and .03 <= v <= .0507, str(d))
            ck(f'S12 {n}: the colours of play lie on the picture in its last tick, no lens and no tilt', on == [{'intro': 'cs0'}.get(n, 'air_red')], str(on))
            ov = [(t, *(int(v) for v in m)) for t, ls in sorted(tick_files(n).items()) if t for x in ls for m in re.findall(r'fx/hud/ovl \{g:"black",in:(\d+),hold:(\d+),out:(\d+)\}', x)]
            keep = [t for t, ls in sorted(tick_files(n).items()) if api.OVL_KEEP.join(('scoreboard players set ', ' 1')) in ls]
            if n == 'ending':                                       # (the user, 12-25: the black at the very end of the ending may stay)
                t0, i_, h_, _o = ov[-1]
                ck(f'S12 {n}: it closes in black: opaque from {t0 + i_} to {t0 + i_ + h_}, over the cut home {t1}, the release {end} and the end of the fight, which it outlives',
                   len(ov) == 1 and t0 + i_ + 2 <= t1 and t0 + i_ + h_ >= end + 6 and keep == [end] and len(K) == 1 and SEQ.TRACKS[n].shots[-1].t == t1, f'{ov} {keep}')
            else:
                ck(f'S12 {n}: nothing falls over the picture where it hands back', not [x for x in ov if x[0] > 40] and not keep, f'{ov} {keep}')
    # S10: the cards of the intro's set that are made a tick before their shot are unseen until its cut
    ks, bad = {}, []
    for t, lines in tick_files('intro').items():                # (the set's lines of a tick stand in m/set_<t>)
        ks[t] = [x for ln in lines for x in (fn_lines(SQ / 'intro' / 'm' / f'set_{t}.mcfunction') if ln.endswith(f'/seq/intro/m/set_{t}') else [ln])]
    for t, lines in ks.items():
        for ln in lines:
            m = re.search(r'^summon minecraft:text_display .*"rlk_hr_in_s(\d+)"', ln)
            if m and ('view_range:0f' not in ln or int(m[1]) <= t or not any(f'tag=rlk_hr_in_s{m[1]}] run data merge entity @s {{view_range:3f}}' in x for x in ks.get(int(m[1]), []))):
                bad.append((t, m[1]))
    n = sum('"rlk_hr_in_s' in ln for lines in ks.values() for ln in lines)
    ck(f'S10 the {n} cards of the intro made before their shot are shown at its cut, not before', n > 60 and not bad, str(bad[:4]))
    # S11: the game puts an absolute x / z that is written without a decimal point half a block farther (summon, tp, positioned, facing); this suite does not
    whole = re.compile(r'(?:summon [a-z_:]+|\btp \S+|positioned|facing) (?:(-?\d+) \S+ (?:-?[\d.]+)|-?[\d.]+ \S+ (-?\d+))(?= |$)')
    bad = [f'{f.relative_to(SQ)}: {m[0]}' for f in sorted(SQ.rglob('*.mcfunction')) for m in whole.finditer(f.read_text(encoding='utf-8'))]
    # (12-24h) a new size of a card is drawn only after the client's next tick, the lens changes at once: the moon of the next shot waits unseen, placed and sized two ticks ahead, and
    # comes up in the tick of the cut, in the very picture in which the lens changes (before: a tick of the wrong moon at the end of six shots)
    sets = {int(p.stem[4:]): fn_lines(p) for p in (SQ / 'intro/m').glob('set_*.mcfunction')}
    ready = lambda t: [x for x in sets.get(t, []) if 'view/moon/ready' in x or re.search(r'tag=rlk_fc_(moon|halo)2\]', x)]      # noqa: E731
    swap = sorted(t for t, ls in sets.items() if 'function rlk:view/moon/swap' in ls)
    ck(f'S13 intro: the moon changes at {len(swap)} cuts, placed and sized two ticks ahead on the cards that wait unseen', len(swap) >= 10 and set(swap) <= {t for t, _c in CUTS['intro']}
       and all(ready(t) and ready(t) == ready(t - 2) for t in swap) and not [t for t, ls in sets.items() if t and any('view/moon/set' in x or 'view/moon/home' in x for x in ls)], str(swap))
    ck('S11 every absolute x / z in the scenes is written with a decimal point', not bad, str(bad[:4]))
    # music, the title, the look request, the rig looks at their ticks
    def has(n, t, frag):
        return any(frag in ln for ln in tick_files(n).get(t, []))
    ck('S5 music 1 at intro 1890, music 2 at cs1 741 (silence from 10), music 3 at ending 631 (silence from 334)',
       has('intro', 1890, 'music/set {ph:1}') and has('cs1', 10, 'music/set {ph:0}') and has('cs1', 741, 'music/set {ph:2}')
       and has('ending', 334, 'music/set {ph:0}') and has('ending', 631, 'music/set {ph:3}'))
    if api.NAME or api.SUB:
        ck('S5 the title (the registry\'s name / sub) at the draw (intro 1826)', has('intro', 1826, f'mboss/title {{title:"{api.NAME}",sub:"{api.SUB}"'))
    else:
        ttl = [(p.relative_to(SQ).as_posix(), ln) for p in files for ln in fn_lines(p) if 'mboss/title' in ln]
        ck('S5 she has no name in the registry: no title is shown', not ttl, str(ttl[:3]))
    ck('S5 the crimson look request and the rig\'s P2 accents at cs1 661', has('cs1', 661, '#hrLook hr 2') and has('cs1', 661, 'rig/look/phase/p2'))
    ck('S5 intro_end starts at 1758; the rock and the props go at 1478',
       has('intro', 1758, 'rig/play/intro_end') and has('intro', 1478, 'rig/look/props/none'))


def ways(n):
    """(12-24h, the user: the intro's camera moves like a careless hand, not like a film's) a shot on a Way (cam.Track.take): the camera is sent on along it on every
    tick, with the full rotation, and its motion is even: no start, stop or corner that jerks. The landing of her leap shakes the ground (Way.jolt): only there."""
    tr, by = TR[n], {}
    if not any(sh.way for sh in tr.shots):
        return
    tick = fn_lines(SQ / n / 'cam.mcfunction')
    for p in sorted((SQ / n / 'rail').glob('*.mcfunction')):
        a, b = map(int, p.stem.split('_'))
        ls, call = fn_lines(p), [x for x in tick if x.endswith(f'/seq/{n}/rail/{p.stem}')]
        got = {int(m[1]): m[2] for x in ls for m in [re.fullmatch(r'execute if score #sq hr matches (\d+) run tp @s (.+)', x)] if m}
        ck(f'S6 {n} rail/{p.stem}: called on its ticks as the camera of its shot, one place for each of them, sent with the full rotation', len(call) == 1 and f'matches {a}..{b} ' in call[0]
           and f'tag=rlk_mb_cam{tr.shot_at(a).cam},' in call[0] and sorted(got) == list(range(a, b + 1)) and len(ls) == len(got) + 1 and ls[-1].endswith('mboss/cam/float'), f'{call} {len(got)} {len(ls)}')
        by |= {t: (tr.shot_at(a), x) for t, x in got.items()}
    miss = [t for sh in tr.shots if sh.way for t in range(sh.t or 2, tr.back[0] if tr.back and sh is tr.shots[-1] else sh.end) if by.get(t) != (sh, tr.onto(sh, t + CAM.FLOW_DUR))]
    ck(f'S6 {n}: on every tick of a shot on a way the camera is sent to where the way is {CAM.FLOW_DUR} ticks later', not miss and len(by) >= LOCK[n][1] - 5, str(miss[:6]))
    for sh in tr.shots:
        if not sh.way:
            continue
        shake = range(sh.way.jolt[0][0] - 1, sh.way.jolt[-1][0] + 2) if sh.way.jolt else ()
        P = [sh.way.at(t) for t in range(sh.t, sh.end + 1)]
        v = [(*((b - a) * 20 for a, b in zip(p[0], q[0])), (q[1] - p[1]) * 20, (q[2] - p[2]) * 20) for p, q in zip(P, P[1:])]      # per second
        acc = [(sh.t + i + 1, math.dist(a[:3], b[:3]), math.dist(a[3:], b[3:])) for i, (a, b) in enumerate(zip(v, v[1:])) if sh.t + i + 1 not in shake]
        a_, w_ = max(x[1] for x in acc), max(x[2] for x in acc)
        ck(f'S6 {n} {sh.name}: an even motion: its speed changes by at most {a_:.2f} b/s and its turn by {w_:.2f} deg/s from tick to tick', a_ <= .3 and w_ <= (6 if sh.name.startswith('I16') else 1.6), str(max(acc, key=lambda x: x[1])))


def reveal():
    """(HF-B, HB-07) I18 under the brim, from her own points (her_tracks.json: intro_end head, brim) and the built shot: her
    eyes behind the brim from 1758 until the brim lift (intro_end 44-60 = #sq 1802-1818), seen once it has lifted; the mouth
    under the brim edge while she speaks; the lens >= 0.2 b from the brim (the near plane is 0.05). The lens is under the hat: the front of the brim is a
    card of the set right before it (intro_set.dress, glyph `brim`), which hides what the brim itself would."""
    T = json.loads((DP / 'tools/dev/sim/hr/cine/her_tracks.json').read_text())
    c, BR = T['clips']['intro_end'], T['brim_r']

    def v(op, a, b):
        return [op(x, y) for x, y in zip(a, b)]

    def dot(a, b):
        return sum(x * y for x, y in zip(a, b))

    def unit(a):
        n = math.sqrt(dot(a, a))
        return [x / n for x in a]

    def staged(p):
        (ox, oy, oz), (f, lf) = SEQ.P0, CAM.basis(SEQ.YAW0)
        return [-(p[1] - ox) * lf[0] - (p[3] - oz) * lf[1], p[2] - oy, (p[1] - ox) * f[0] + (p[3] - oz) * f[1]]
    tr = TR['intro']
    band = [x for x in SEQ.SETS['intro'].cards if x.g == 'brim']
    eyes, mouth, near_b = {}, {}, []
    for t in range(api.INTRO_END_T, api.INTRO_END_T + 60):
        ct = t - api.INTRO_END_T
        root, head, (ctr, n) = c['root'][ct], c['head'][ct], c['brim'][ct]
        eye_pt = tr.shot_at(t).at(t)[0]
        a = math.radians(root[3])
        fw, rt = (math.sin(a), math.cos(a)), (math.cos(a), -math.sin(a))
        # (a point of a way is one of the world: brought into the stage's frame; a point of the stage as it is, one of her frame through her root)
        L = staged(eye_pt) if eye_pt[0] == 'W' else [*eye_pt[1:]] if eye_pt[0] == 'ST' else [root[0] + eye_pt[1] * rt[0] + eye_pt[3] * fw[0], root[1] + eye_pt[2], root[2] + eye_pt[1] * rt[1] + eye_pt[3] * fw[1]]

        def carded(P, t=t, L=L):
            """P is behind the card of the brim's front (its dark part: from the top down to its lower edge, 0.80-0.87 of its height)"""
            st = {'ST': (SEQ.P0, SEQ.YAW0)}
            e, q = CAM.to_world(('ST', *L), st), CAM.to_world(('ST', *P), st)
            for x in band:
                if x.t0 < t < x.t1:
                    tl, bl, br, _tr = x.corners(t)
                    ex, ey = v(lambda x, y: x - y, br, bl), v(lambda x, y: x - y, bl, tl)
                    nn = [ex[1] * ey[2] - ex[2] * ey[1], ex[2] * ey[0] - ex[0] * ey[2], ex[0] * ey[1] - ex[1] * ey[0]]
                    d = v(lambda x, y: x - y, q, e)
                    k = dot(v(lambda x, y: x - y, tl, e), nn) / dot(d, nn)
                    h = v(lambda x, y: x - y, [i + k * j for i, j in zip(e, d)], tl)
                    a, b = dot(h, ex) / dot(ex, ex), dot(h, ey) / dot(ey, ey)
                    if 0 < k < 1 and 0 < a < 1 and 0 < b < .80 + .07 * (2 * a - 1) ** 2:
                        return True
            return False
        up = unit(n)
        F = [fw[0], 0.0, fw[1]]
        fwd = unit(v(lambda x, y: x - y, F, [u * dot(F, up) for u in up]))

        def hidden(P):
            d = v(lambda x, y: x - y, P, L)
            den = dot(d, up)
            if abs(den) < 1e-9:
                return False
            k = dot(v(lambda x, y: x - y, ctr, L), up) / den
            return 0 < k < 1 and math.dist([l + x * k for l, x in zip(L, d)], ctr) < BR or carded(P)
        # the face of the skin (8 x 8 px, 1 px = 1/16 b): the eyes rows 4-5 (the head's centre to 0.125 b under it), the mouth
        # rows 6-7: hidden = the lowest eye row behind the brim; seen = the eyes' middle in sight
        eyes[t] = (hidden([h + 0.25 * f - 0.125 * u for h, f, u in zip(head, fwd, up)]),
                   hidden([h + 0.25 * f - 0.06 * u for h, f, u in zip(head, fwd, up)]))
        mouth[t] = hidden([h + 0.25 * f - 0.19 * u for h, f, u in zip(head, fwd, up)])
        w = v(lambda x, y: x - y, L, ctr)
        hh = dot(w, up)
        near_b.append(math.hypot(hh, max(0.0, math.dist(w, [u * hh for u in up]) - BR)))
    lift0, lift1 = api.INTRO_END_T + api.ev('intro_end', 'brim'), api.INTRO_END_T + api.ev('intro_end', 'brim') + 16
    ck(f'F3 I18 (HB-07): her eyes behind her brim from {api.INTRO_END_T} until the brim lifts ({lift0})',
       all(eyes[t][0] for t in range(api.INTRO_END_T, lift0)), str([t for t in range(api.INTRO_END_T, lift0) if not eyes[t][0]][:6]))
    ck(f'F3 ... and seen once it has lifted ({lift1})', not any(eyes[t][1] for t in eyes if t >= lift1), str([t for t in eyes if t >= lift1 and eyes[t][1]]))
    said = LINE_T['intro'][11]
    ck(f'F3 ... her mouth under the brim edge while she speaks before the lift (>= 20 ticks of {said}-{lift0 - 1})',
       sum(not mouth[t] for t in range(said, lift0)) >= 20, str(sum(not mouth[t] for t in range(said, lift0))))
    ck('F3 ... the lens >= 0.2 b from the brim over the whole shot', min(near_b) >= 0.2, f'{min(near_b):.3f}')


# ============================================================================================================ helpers
def world(name, stage='c'):
    """A parked fight with the avatar and her placed for `name` (sheets.STAGES; the intro: the core's spawn state)."""
    import sheets
    s, pl = Q.setup(DP)
    assert Q.fight(s), 'the fight did not start'
    s.call('rlk:view/skip/off', C0)            # (the fight is parked in the entrance scene without its cancel: the prompt goes with it)
    if name == 'intro':
        b = H.body_of(s)
        b.pos = list(api.SEAT_POS)
        mp = api.MOON_POS
        b.rot = [math.degrees(math.atan2(-(mp[0] - b.pos[0]), mp[2] - b.pos[2])), 0.0]
        st = api.ARENA['start']
        s.avatar().pos = [st['x'], st['y'], st['z']]
    else:
        Q.place(s, *sheets.STAGES[stage])
    return s, pl


ARGS_OF = {'lead_re': {'g': 'a13'}}


def seq_of(key):
    return key


def end_last(s, name):
    """`last` has no end of its own: its last tick is the tick of the kill, whose core/stop_all cancels it (section `actor`, A7: the ending takes the actor and the
    cameras over). Here nothing takes them over."""
    if name == 'last':
        s.setsc('#sq_keep', 'hr', 0)
        s.call(f'{H.ROOT_SC}seq/last/cancel', C0)


def frames_of(rec):
    """The frames dict of cam.to_world at a recorded tick."""
    fr = {'ENT': {}}
    if rec['stage']:
        fr['ST'] = rec['stage']
    if rec['stage2']:
        fr['ST2'] = rec['stage2']
    if rec['body']:
        fr['HR'] = rec['body']
        fr['ENT'][SEQ.BODY] = (rec['body'][0][0], rec['body'][0][1] + Q.HUSK_EYE, rec['body'][0][2])
    return fr


def near(a, b, tol):
    return all(abs(x - y) <= tol for x, y in zip(a, b))


def ang(a, b):
    return abs((a - b + 180) % 360 - 180)


def stage_f(rec, frame='stage'):
    """Her (r, f) in the stage frame of a recorded tick."""
    (ox, _oy, oz), yaw = rec[frame]
    (x, _y, z), _ = rec['body']
    f, lf = CAM.basis(yaw)
    dx, dz = x - ox, z - oz
    return -(dx * lf[0] + dz * lf[1]), dx * f[0] + dz * f[1]


# ============================================================================================================ run
def run():
    for key in only('run', ('intro', 'cs1', 'lead60', 'repel', 'lead5', 'lead_re', 'last', 'ending')):
        name = seq_of(key)
        s, pl = world(key if key == 'intro' else name)
        if name.startswith('lead'):
            s.setsc('#warn', 'hr', 1)
        then = None
        rec = Q.play(s, name, args=ARGS_OF.get(key), then=then)
        end_last(s, name)
        parts = {}
        for r in rec:
            parts.setdefault(r['seq'], {})[r['sq']] = r
        for sn, by in parts.items():
            tag = f'{key}{"" if sn == name else " -> " + sn}'
            ln = LOCK[sn][1] if sn in LOCK and sn != 'last' else LEN[sn]      # (the ending runs on to the end of its lock; the last tick of `last` is locked too)
            ck(f'R1 {tag}: #sqdone at {ln}', (sn, ln) in s.done and max(by) == ln, f'{s.done} {max(by)}')
            # the lock
            if sn in LOCK:
                t0, t1 = LOCK[sn]
                last = min(t1 - 1, max(by))
                req = [t for t in by if by[t]['req'] != (1 if t <= last and t < t1 else 0)]
                ck(f'R2 {tag}: the request on every tick of {t0}..{t1 - 1} and on no other', not req, str(req[:6]))
                first_held = 1 if sn == name else 0
                held = [t for t in by if first_held <= t <= last and not (by[t]['held'] and by[t]['gm'] == 'spectator')]
                ck(f'R2 {tag}: the player held (spectator) from tick {first_held} on', not held, str(held[:6]))
                live = [t for t in sorted(by) if t <= last and (CUTS[sn][0][0] <= t) and by[t]['live'] != TR[sn].shot_at(t).cam]
                ck(f'R3 {tag}: the live camera of every tick = the table', not live, str(live[:6]))
                # the first keyframe of every shot: two ticks before its cut the camera (as the CLIENT has it) looks from the
                # table's eye along the grid rotation nearest its look point, and stands still there until the cut
                bad, unset = [], []
                for shot in TR[sn].shots:
                    if shot.t - 1 > max(by):
                        continue
                    r = by.get(shot.t - 1) if shot.t > 0 else by.get(1)
                    if r is None or not r.get('cam') or r['cam'].get(shot.cam) is None:
                        unset.append(shot.name)
                        continue
                    pos, rot = r['cam'][shot.cam]
                    fr = frames_of(by.get(max(shot.t - 2, 0), r))
                    we, wl = CAM.to_world(shot.eye, fr), CAM.to_world(shot.look, fr)
                    lifted = shot.clamp and shot.eye[0] in ('ST', 'ST2') and shot.eye[2] < CAM.LOW and abs(pos[1] - (201.0 + SEQ.LIFT_TO)) < 0.2
                    if lifted:
                        we = (we[0], 201.0 + SEQ.LIFT_TO, we[2])
                    y, p = CAM.yaw_pitch(we, wl)
                    lead = TR[sn].lead(shot.t - 2, shot.t) if shot.t > 0 else None
                    tol_p, tol_r = (0.35, 8.0) if lead else (0.03, CAM.GRID if shot.t == 0 else 0.02) if shot.way else (0.03, CAM.GRID / 2 + 0.05)      # (a way sends the full rotation; the first picture is still the summon's)
                    if not near(pos, we, tol_p) or not (shot.way or CS.on_grid(rot)) or (math.dist(we, wl) > 0.2 and abs(p) < 88
                                                                         and (ang(rot[0], y) > tol_r or abs(rot[1] - p) > tol_r)):
                        bad.append((shot.t, shot.name, [round(v, 2) for v in pos], [round(v, 2) for v in we], [round(v, 2) for v in rot], round(y, 1), round(p, 1)))
                ck(f'R3 {tag}: before every cut the camera\'s viewpoint is the table\'s eye, its rotation the grid step nearest the '
                   'look point', not bad and not unset, f'{bad[:3]} {unset[:3]}')
            else:
                ck(f'R2 {tag}: never locked', not any(r['req'] or r['held'] for r in by.values()))
            # overlays / signals
            ov = [(t, a['g'], int(a['in']), int(a['hold']), int(a['out'])) for t in sorted(by) for c, a in by[t]['kit'] if c == 'hud/ovl']
            ck(f'R4 {tag}: the overlays of the design at their ticks', ov == OVL[sn], str(ov))
            sg = [(t, by[t]['sig']) for t in sorted(by) if by[t]['sig']]
            ck(f'R4 {tag}: the signals {SIGS[sn]}', sg == SIGS[sn], str(sg))
            ls = [(t, int(a['id'])) for t in sorted(by) for c, a in by[t]['kit'] if c == 'hud/line']
            ck(f'R4 {tag}: the lines at their ticks', sorted(ls) == sorted((t, i) for i, t in LINE_T.get(sn, {}).items() if api.LINES[i]), str(ls))
            ck(f'R4 {tag}: no text of the camera', not any(by[t]['text'] or by[t]['hint'] for t in by))
            # her marks and the distances
            miss = [(t, f, round(stage_f(by[t])[1], 2)) for t, f in HER_F.get(sn, []) if t in by and by[t]['stage']
                    and (abs(stage_f(by[t])[1] - f) > 0.06 or abs(stage_f(by[t])[0]) > (0.21 if sn == 'last' else 0.06))]      # (`last`: a step beside the axis, her clip's ROOTS)
            miss += [(t, f, round(stage_f(by[t], 'stage2')[1], 2)) for t, f in HER_F2.get(sn, []) if t in by and by[t]['stage2']
                     and abs(stage_f(by[t], 'stage2')[1] - f) > 0.06]
            ck(f'R5 {tag}: her marks on the stage axis {[f for _t, f in HER_F.get(sn, []) + HER_F2.get(sn, [])]}', not miss, str(miss))
            dd = []
            for t, d in DIST.get(sn, []):
                if t not in by:
                    continue
                r = by[t]
                st = r['stage2'] if (sn == 'ending' and t >= 378 and r['stage2']) else r['stage']
                if st is None:                        # the last tick: the stage is gone, the avatar is its origin
                    st = (r['avatar'], 0.0)
                sh = actor_shift(sn, t) if st is not r['avatar'] else (0, 0, 0)
                fr = {'ST': st}
                ap = CAM.to_world(('ST',) + tuple(sh), fr) if r['stage'] else r['avatar']
                got = math.hypot(r['body'][0][0] - ap[0], r['body'][0][2] - ap[2])
                if abs(got - d) > 0.12:
                    dd.append((t, d, round(got, 2)))
            ck(f'R5 {tag}: the distances her <-> the actor of the design {[d for _t, d in DIST.get(sn, [])]}', not dd, str(dd))
            if sn in LOCK:
                t0, t1 = LOCK[sn]
                last = min(t1 - 1, max(by))
                # round V (VC 3): cuts between settled cameras. The idle camera has stood still at the shot's first keyframe
                # for 2 ticks (the client's interpolated pose = the server's, no step left) when it goes live; the first
                # frame of the new shot is that place (a move that starts at the cut has made at most its first step)
                glide, margins = [], []
                for sh in TR[sn].shots:
                    if sh.t == 0 or sh.t - 1 not in by or sh.t > last:
                        continue
                    a, b, c = by.get(sh.t - 2), by[sh.t - 1], by[sh.t]
                    st = b['cl'][sh.cam]
                    m = 0
                    for k in range(1, 12):
                        q = by.get(sh.t - k)
                        if q is None or q['cl'][sh.cam] is None or q['cl'][sh.cam][2] != 0 or q['cl'][sh.cam][:2] != st[:2]:
                            break
                        m += 1
                    margins.append(m)
                    first = [kf for kf in sh.keys if kf.t == sh.t]
                    step = 1.0 / first[0].dur if first else 1.0 / CAM.FLOW_DUR if sh.way else 0.0
                    moved = math.dist(c['cl'][sh.cam][0], st[0])
                    reach = math.dist(c['ent'][sh.cam][0], st[0]) * step + 1e-6
                    if (st[2] != 0 or m < 2 or st[:2] != (b['ent'][sh.cam][0], b['ent'][sh.cam][1]) or c['con'] != sh.cam or moved > reach
                            or (a is not None and a['con'] == sh.cam)):
                        glide.append((sh.t, sh.name, st[2], m, round(moved, 3), round(reach, 3), c['con']))
                ck(f'R9 {tag} (VC 3): every cut goes to a camera that has stood settled at its first keyframe for 2 ticks or more; '
                   f'the first frame is that place (settle margins {sorted(set(margins))} t)', not glide, str(glide[:4]))
                # (12-24h) a shot on a way: the picture the client draws is on the way in every tick, place and angles
                off, most = [], 0
                for sh in TR[sn].shots:
                    for t in range(max(sh.t, 1), min(sh.end, last + 1)) if sh.way else ():
                        (e_, y_, p_), v_, w_ = sh.way.at(t + 1), by[t]['view'], CAM.GRID * (2 / 3) ** t if sh.t == 0 else 0      # (at the end of tick t the client is where the way is at t + 1; w_: what is left of the summon's grid)
                        turn = 1.2 if sh.way.jolt else .4      # (its three-tick glide rounds a change of speed: the most in the leap, where the lens swings up and down and the ground shakes)
                        most = max(most, 0 if v_ is None or w_ > .01 else max(ang(v_[1][0], y_), abs(v_[1][1] - p_)))
                        if v_ is None or math.dist(v_[0], e_) > (.08 if sh.way.jolt else .04) + w_ * .07 or ang(v_[1][0], y_) > turn + w_ or abs(v_[1][1] - p_) > turn + w_:
                            off.append((t, sh.name, v_ and round(math.dist(v_[0], e_), 3), v_ and round(ang(v_[1][0], y_), 2), v_ and round(v_[1][1] - p_, 2)))
                if any(sh.way for sh in TR[sn].shots):
                    ck(f'R10 {tag}: the picture of every tick is where the way of its shot is (at most {most:.2f} degrees off)', not off, f'{len(off)} {off[:5]}')
                free = [t for t in sorted(by) if 1 <= t <= last and by[t]['held'] and by[t]['con'] != by[t]['live']]
                ck(f'R11 {tag} (VC 6): the client looks through the live camera on every held tick', not free, str(free[:8]))
                # round V (VC 7): a spectator sees every invisible LIVING entity as a ghost. In a locked tick the only living
                # entities are her body (a husk: its texture is blank in the pack, tools/build_blank_tex.py) and the avatar (a
                # mannequin: its skin is blank while the actor stands in for it, char/cine/blank); never an armour stand
                import importlib
                BT = importlib.import_module('build_blank_tex')
                blank = {'husk': any(f.endswith('zombie/husk.png') for f in BT.FILES),
                         'mannequin': any(f.endswith('skin/blank.png') for f in BT.FILES)
                         and any('profile.texture set value "rlk:skin/blank"' in x for x in fn_lines(F / 'char/cine/blank.mcfunction'))
                         and any('rlk:char/cine/blank' in x for x in fn_lines(F / 'char/cine/hide.mcfunction'))}
                ghosts = sorted({x for t in by if 1 <= t <= last and by[t]['held'] for x in by[t].get('living', []) if not blank.get(x[0])})
                kinds = sorted({x[0] for t in by if 1 <= t <= last and by[t]['held'] for x in by[t].get('living', [])})
                ck(f'R14 {tag} (VC 7): no living entity a spectator could see a ghost of on any held tick (living types present: '
                   f'{kinds}, each with a blank texture)', not ghosts, str(ghosts))
                # round Y (YC 1): ... and not relying on the pack's textures: from the first held tick on (the hold's first
                # tick is under the sequence's opening mask) every living entity of a held tick is one of the two bodies, at
                # the smallest scale and not glowing; no display of the fight is in view (the sequence's own: her rig, the
                # actor, the cameras, the decor, its props and the kit's cards)
                first_h = min((t for t in by if by[t]['held']), default=None)
                big = sorted({(t, x) for t in by if first_h is not None and first_h <= t <= last and by[t]['held']
                              for x in by[t].get('ghosts', []) if x[2] > L.CAM_GHOST_SCALE + 1e-9 or x[3]
                              or x[:2] not in (('husk', ('rlk_mb_body',)), ('mannequin', ('rlk_av',)))})
                # (12-24f: from the tick the last camera stands still, mboss/cam/still, the avatar has its own size again: a client learns a size up to a tick after a passenger, and the rig sits on it four ticks later)
                big = [b_ for b_ in big if not (b_[0] >= LOCK[sn][1] - L.CAM_HOME_T['still'] and b_[1] == ('mannequin', ('rlk_av',), 1.0, False))]
                furn = sorted({x for t in by if first_h is not None and first_h <= t <= last and by[t]['held'] for x in by[t].get('furniture', [])})
                ck(f'R15 {tag} (YC 1): on every held tick the living entities are the boss body and the avatar only, both at scale '
                   f'{L.CAM_GHOST_SCALE} and not glowing (whatever the client\'s textures are: 12 cm at their feet); no display of the fight in view',
                   first_h is not None and not big and not furn, str((big[:3], furn[:4])))
                rg = [t for t in sorted(by) if t <= last and by[t].get('rig') and by[t].get('body1') and math.dist(by[t]['rig'], by[t]['body1'][0]) > 1e-6]
                ck(f'R13 {tag} (VC 8): her model stands where her body stands when every tick is over', not rg, str(rg[:8]))
            cm = [r['cmds'] for r in by.values()]
            print(f'   {tag}: {len(by)} ticks, commands per tick avg {sum(cm) / len(cm):.0f} / max {max(cm)} (the sequence\'s own files)')
            # (round V: a start that places her instantly also runs the rig's follow, 36 commands, inside the sequence's own
            # call now - before it ran later in the same tick from rig/tick, in the wrong place)
            ck(f'R6 {tag}: at most 440 commands of its own in a tick', max(cm) <= 440, str(max(cm)))
        if key in ('intro', 'cs1', 'repel', 'last', 'ending'):
            # round V (VC 1): what reached the client. Every rotation ever sent for a camera is on the 360 / 256 grid (the
            # byte packet is then exact and agrees with the entity's place); every interpolation it ran lasted <= 59 ticks
            off = [x for x in s.all_sent if not CS.on_grid(x[1])] if not any(sh.way for sh in TR[key].shots) else []      # (a way sends the full rotation: mboss/cam/float)
            long_ = [x for x in s.all_segs if x[1] > CAM.SEG_MAX]
            n_seg = len(s.all_segs)
            ck(f'R12 {key} (VC 1): every rotation sent for a camera lies on the 1.40625-degree grid; no interpolation longer than '
               f'{CAM.SEG_MAX} t ({len(s.all_sent)} rotations sent, {n_seg} moves interpolated by the client)', not off and not long_ and n_seg > 0 and len(s.all_sent) > 10,
               f'{off[:3]} {long_[:3]}')
        if key in ('intro', 'cs1', 'repel', 'last', 'ending'):
            # (HF-B, HB-04 / HB-06) the framing of every held tick through the built cameras (hr/h2/framing.py: her rig's
            # points from her_tracks.json on her body, the actor's head from lane H3's manifest)
            import framing as FR
            rows = FR.analyse(DP, key, recs=parts)
            emp = FR.spans([r for r in FR.empty_ticks(rows) if r['sq'] not in GONE.get(key, ())])
            ck(f'F1 {key} (HB-04): no tick of a shot with a figure subject shows none of its subjects', not emp, str(emp[:4]))
            far = FR.spans([r for r in FR.far_lines(rows) if r['sq'] not in WIDE.get(key, ()) and not ((r['shot'] or '-').split()[0] in NEAR.get(key, ()) and r['d'] is not None and r['d'] <= NEAR_D)])
            ck(f'F2 {key} (HB-06): every tick of every line on a shot close on her (her head in the frame\'s middle, the lens <= '
               f'{FR.CLOSE} b from it)', not far, str(far[:4]))
            over = FR.spans(FR.face_under_text(rows, L))
            ck(f'F4 {key} (VC 10): on no tick of a line does the text box lie over her face', not over, str(over[:6]))
            # (round W, WC 3) a shot of both figures: both heads whole inside the 16 : 9 picture at a field of view of 70, 90
            # and 110 on every tick, never under the line box; a wide one (Shot.full) head to foot
            tf = [x for x in FR.two_figure_bad(rows, L) if x[0]['sq'] not in COMES.get(key, ()) and not (x[1] == 70 and x[0]['sq'] in COMES70.get(key, ()))]
            n2 = sorted({(r['seq'], r['shot']) for r in rows if 'her' in r['sub'] and 'actor' in r['sub']})
            ck(f'F5 {key} (WC 3): both figures inside the picture at 70 / 90 / 110 on every tick of its {len(n2)} two-figure shots',
               not tf and (n2 or key in ('intro',)), str([(r['seq'], r['shot'], r['sq'], fov, w) for r, fov, w in tf[:6]]))
            # (12-24e) the lens of the shot reaches the figures the shot is about: they are sharp (tools/post_fx/lens.py: out of focus = 1 - FOCUS / depth)
            sn_, soft = {'repel60': 'repel', 'repel5': 'repel'}.get(key, key), []
            for r in [r for r in rows if r['seq'] == sn_]:
                lens = [x for t_, x in PF.LENS[sn_] if t_ <= r['sq']][-1]
                if lens and (sn_, (r['shot'] or '-').split()[0]) not in SOFT:
                    d = max([r[w][2] for w in ('her', 'actor') if w in r['sub'] and r.get(w) and r[w][0] is not None and max(abs(r[w][0]) * 9 / 16, abs(r[w][1])) < r[w][2]], default=0)
                    if d > 1.06 * lens_reach(lens):
                        soft.append((r['sq'], r['shot'], lens, round(d, 1)))
            ck(f'F6 {key}: the figures a shot is about stand inside the reach of its lens (post.LENS)', not soft, str(soft[:6]))
            # (round W, WC 7) on every held tick every text display that shows something rides the LIVE camera (the idle one stands
            # somewhere in the world, its billboard text in the live picture)
            stray = []
            for sn_, by_ in parts.items():
                stray += [(sn_, t, by_[t]['live'], by_[t].get('texts')) for t in sorted(by_) if by_[t]['held']
                          and any(c != by_[t]['live'] for c, _tg, _x in by_[t].get('texts', []))]
            ck(f'X1 {key} (WC 7): no text on any camera but the live one on any held tick', not stray, str(stray[:3]))
            if key == 'ending':
                n_line = sum(1 for r in rows if r['line'])
                ck('F2 ... the ending\'s lines 17-23 were measured', n_line >= 600, str(n_line))
        Q.go(s, 2)
        if key in ('intro', 'cs1', 'repel', 'last', 'ending'):
            bad = [k for k, v in CS.clean(s).items() if not v]
            ck(f'R7 {key}: after it the player is released and nothing is left', not bad and not Q.leftovers(s), f'{bad} {Q.leftovers(s)}')
        if key == 'intro':
            b, av = H.body_of(s), s.avatar()
            ck('R8 CS0 hand-back: the avatar at P0, she 6.5 b ahead facing it',
               near(av.pos, api.CS0_P0, 0.02) and abs(math.dist(b.pos[::2], av.pos[::2]) - 6.5) < 0.05
               and ang(b.rot[0], math.degrees(math.atan2(-(av.pos[0] - b.pos[0]), av.pos[2] - b.pos[2]))) < 0.5, f'{av.pos} {b.pos} {b.rot}')
        if key in ('cs1', 'repel'):
            b, av = H.body_of(s), s.avatar()
            ck(f'R8 {key} hand-back: the avatar where it stood, she 9.0 b ahead facing it',
               abs(math.dist(b.pos[::2], av.pos[::2]) - 9.0) < 0.05
               and ang(b.rot[0], math.degrees(math.atan2(-(av.pos[0] - b.pos[0]), av.pos[2] - b.pos[2]))) < 0.5, f'{av.pos} {b.pos} {b.rot}')


# ============================================================================================================ stages
def stages():
    import sheets
    import shots as SH
    arenas = {lk: SH.Arena(DP, lk) for lk in ('moon', 'crimson')}
    for key in only('stages', ('intro', 'cs1', 'repel', 'last', 'ending')):
        for st in only('stages', ('c',) if key in ('intro', 'last', 'ending') else ('c', 'n', 'e', 's', 'w'), 2):      # (these three: always the same spot)
            s, by = sheets.run(DP, key, st)
            eye_bad, her_bad, f5_bad, fwd = [], [], [], None
            n = 0
            for sn, recs in by.items():
                for t, r in recs.items():
                    look = 'crimson' if (sn in ('repel', 'last', 'ending') or (sn == 'cs1' and t >= 661)) else 'moon'
                    ar = arenas[look]
                    if r['stage'] and fwd is None:
                        (ox, _y, oz), yaw = r['stage']
                        f, _l = CAM.basis(yaw)
                        to_c = math.degrees(math.atan2(-(880.0 - ox), 8.0 - oz))
                        fwd = 'centre' if ang(yaw, to_c) < 0.5 and math.hypot(ox - 880, oz - 8) > 1 else 'her'
                    if r['req'] and r['live'] in (1, 2) and r['cam'][r['live']]:
                        pos = r['cam'][r['live']][0]
                        n += 1
                        cell, cls = ar.cell(pos)
                        rad = math.hypot(pos[0] - 880.0, pos[2] - 8.0)
                        if cls != SH.AIR or rad > 25.0 or pos[1] < 201.2:
                            eye_bad.append((sn, t, [round(v, 2) for v in pos], cell, round(rad, 2)))
                        # round V (VC 2): the camera ENTITY (as the client has it this tick) is in air and the client's 4-b
                        # pull-back behind it meets no block - the picture is taken from the viewpoint, not from a wall
                        ep, er = r['cl'][r['live']][:2]
                        hit = SH.f5_clear(ar, ep, er)
                        if hit:
                            f5_bad.append((sn, t, TR[sn].shot_at(t).name, [round(v, 2) for v in ep], hit))
                    (bx, byy, bz), _yaw = r['body']
                    rad = math.hypot(bx - 880.0, bz - 8.0)
                    c1, c2 = ar.cell((bx, byy + 0.01, bz)), ar.cell((bx, byy + 1.5, bz))
                    if rad > 25.0 + 1e-6 or byy < 201.0 - 1e-6 or c1[1] == SH.SOLID or c2[1] == SH.SOLID or 'barrier' in c1[0] + c2[0]:
                        her_bad.append((sn, t, [round(v, 2) for v in (bx, byy, bz)], round(rad, 2), c1[0]))
            want_fwd = 'her' if st == 'c' else 'centre'
            if key == 'intro':
                fwd = want_fwd                         # CS0's stage is fixed (api.CS0_P0, toward her seat)
            shots_bad = sorted({(x[0], x[2]) for x in f5_bad})
            ck(f'G5 {key} stage {st} (VC 2): on every locked tick the camera entity is in air and the 4-block line back to the '
               f'viewpoint is free of blocks', not f5_bad, f'{len(f5_bad)} ticks, shots {shots_bad[:6]}, first {f5_bad[:2]}')
            ck(f'G1 {key} stage {st}: the stage faces {"her" if st == "c" else "the arena centre (ST(0, 0, FMAX) fails mv/ok)"}',
               fwd == want_fwd or (st == 'c' and fwd == 'centre'), str(fwd))
            ck(f'G2 {key} stage {st}: every lens in the walk disc, >= 0.2 b over the floor, in an air cell ({n} locked ticks)',
               not eye_bad, str(eye_bad[:4]))
            ck(f'G3 {key} stage {st}: her feet and head in free cells on the arena floor at every tick', not her_bad, str(her_bad[:4]))
            end_last(s, key)
            Q.go(s, 2)
            bad = [k for k, v in CS.clean(s).items() if not v]
            ck(f'G4 {key} stage {st}: released, nothing left', not bad and not Q.leftovers(s), f'{bad} {Q.leftovers(s)}')


# ============================================================================================================ skip
def state(s):
    """What a skip must reproduce (v_brief VC 8): her place and yaw, where her MODEL stands (the rig's follow), the live camera
    and the picture the client has through it, the props and the seat rock, the stage, the lock."""
    b = H.body_of(s)
    live = s.sc('#mbCamId', 'mb')
    v = CS.client_view(s)
    return dict(body=[round(v_, 2) for v_ in b.pos], yaw=round(b.rot[0] % 360, 1), live=live,
                rig=None if s.rig_pos is None else [round(v_, 2) for v_ in s.rig_pos],
                view=None if v is None else ([round(x, 2) for x in v[0]], [round(x, 2) for x in v[1]]),
                on=CS.client_on(s) is not None and f'rlk_mb_cam{live}' in CS.client_on(s), sq=s.sc('#sq', 'hr'),
                stage=sorted((sorted(e.tags)[0], [round(x, 2) for x in e.pos], round(e.rot[0], 1)) for e in s.ents
                             if e.alive and e.etype == 'marker' and ('rlk_hr_stage' in e.tags or 'rlk_hr_stage2' in e.tags)),
                props=sorted(sorted(e.tags) for e in s.ents if e.alive and ('rlk_hr_sqp' in e.tags or 'rlk_hr_deco_seat_rock' in e.tags)),
                held=CS.held(s))


def skip():
    def hold(s, pl, n):
        """점프 키를 n 틱 누르고 있는다(장면이 그 전에 건너뛰면 그 틱에 그친다)."""
        pl.data['keys'] = {'jump'}
        for k in range(1, n + 1):
            CS.world(s)
            if s.sc('#sq_skd', 'hr') == 1:
                break
        pl.data['keys'] = set()
        return k

    def close(a, b, eps=0.012):
        """자리는 1/100칸까지 같으면 된다(그녀의 걸음은 1/1000칸으로 센다)."""
        if isinstance(a, (list, tuple)) and isinstance(b, (list, tuple)):
            return len(a) == len(b) and all(close(x, y, eps) for x, y in zip(a, b))
        return abs(a - b) <= eps if isinstance(a, float) else a == b

    def sees(a, b, turn=.05):
        """같은 화면인가: 렌즈의 자리 5/100칸, 방향 turn 도까지"""
        return a == b if a is None or b is None else close(a[0], b[0], .05) and close(a[1], b[1], turn)

    def differ(a, b, but=(), turn=.05):
        return [(k, a[k], b[k]) for k in a if k not in but and not (sees(a[k], b[k], turn) if k == 'view' else close(a[k], b[k]))]

    # (건너뛰며 새로 놓은 카메라는 눈금(1.40625도) 위의 방향으로 소환되어 세 틱에 걸쳐 제 방향이 된다: 암전 아래에서다)
    SETTLE = .75
    dark = range(SEQ.SKIP_COVER[2] - 1)                               # the ticks of the last part under the whole black (its first one is the landing's)

    def row(s):
        """한 틱의 모습: state 에 화면에 걸린 효과 · 달 · 배우, 그녀의 클립과 시계, 배우의 시계, 그 틱에 시작한 자막 · 덮개, 신호, 음악, 건너뛰기 표시를 더한 것"""
        r, b = s.rec[-1], ('e', H.body_of(s).id)
        return {**state(s), **{k: r['end'][k] for k in ('gm', 'fx', 'moon', 'actor', 'hud')}, 'props': [r['props'], [x for x in state(s)['props'] if 'rlk_hr_sqp' not in x]],
                'clip': [s.sc(b, k) for k in ('hrRigC', 'hrRigT')], 'cavT': s.sc('#cavT', 'cine'), 'kit': [x for x in r['kit'] if x[0] in ('hud/line', 'hud/ovl', 'hud/clear')],
                'sig': r['sig'], 'music': s.sc('#mbMusPh', 'mb'), 'look': s.sc('#hrLook', 'hr'), 'mbT': s.sc('#mbT', 'mb') if r['seq'] == 'ending' else 0}

    def begin(s, name, until, limit=None):
        """장면을 처음부터. 사망 연출의 시계(#mbT)는 진짜 싸움에서처럼 엔딩의 시계와 함께 간다(mboss/death_start 가 같은 틱에 0 으로 둔다)."""
        Q.play(s, name, until=until, limit=limit, each=lambda s: s.sc('#sq', 'hr') == 1 and s.setsc('#mbT', 'mb', 1))

    def rows(s, to, end):
        """장면을 그 틱부터 끝까지: {틱: row}"""
        out = {}
        while s.drive is not None and (s.sc('#sq', 'hr') or 0) < end:
            CS.world(s)
            if s.rec[-1]['sq'] >= to:
                out[s.rec[-1]['sq']] = row(s)
        return out

    for name in only('skip', SKIP):
        to, end, last = SKIP[name], END[name], SKIP[name] - ASK
        s, pl = world(name)
        begin(s, name, until=lambda s: s.sc('#sq', 'hr') == to - 1)
        before = row(s)
        full = rows(s, to, end)
        Q.go(s, 2)
        ck(f'K0 {name}: played out it ends at {LEN[name]}', (name, LEN[name]) in s.done or name == 'ending', str(s.done))
        ck(f'K0 {name}: of the lines only the last part\'s come from {to} on', [int(a['id']) for t in full for c, a in full[t]['kit'] if c == 'hud/line'] == [i for i, t in LINE_T[name].items() if t >= to and api.LINES[i]])
        talk = [t + 12 for i, t in LINE_T.get(name, {}).items() if api.LINES[i]]
        ats = sorted({1, 13, last // 2, last - HOLD, *(x for x in talk[::3] if x < last - HOLD)})
        for at in ats:
            s, pl = world(name)
            begin(s, name, until=lambda s: (s.sc('#sq', 'hr') or 0) >= at)
            t0, m0 = s.sc('#sq', 'hr'), len(s.rec)
            n = hold(s, pl, HOLD + 5)
            ck(f'K1 {name} at {t0}: the jump key held {HOLD} ticks is a skip', n == HOLD and (s.sc('#sq', 'hr'), s.sc('#sq_skd', 'hr')) == (t0 + HOLD, 1), f"{n} {s.sc('#sq', 'hr')} {s.sc('#sq_skd', 'hr')}")
            CS.world(s)
            got = row(s)
            # (the camera shows the picture of the next tick already, the actor's clock and the prompt are not those of the run that was played out; what flew about in the scene is gone)
            but = ('live', 'view', 'fx', 'cavT', 'kit', 'clip', 'props', 'moon', 'music')
            ck(f'K1 {name} at {t0}: the next tick is {to - 1}, as in the run that was played out (her place, yaw and model, the actor, the stage, the rock, the field\'s look, still locked)',
               s.sc('#sq_skd', 'hr') == 2 and got['rig'] == got['body'] and got['on'] and not differ(before, got, but) and close(before['props'][1], got['props'][1]), str(differ(before, got, but)))
            step = max(abs(p - q) for p, q in zip(full[to]['view'][1], full[to + 1]['view'][1]))      # (under the black; the picture of the played run is one tick ahead: the lens's own turn in it)
            ck(f'K1 {name} at {t0}: the lens stands in the picture of {to} already, on its camera', got['live'] == full[to]['live'] and sees(got['view'], full[to]['view'], SETTLE + step), f"{got['live']} {got['view']} {full[to]['view']}")
            ck(f'K1 {name} at {t0}: the line goes, a short black comes, once', got['kit'][:1] == [('hud/clear', {})] and [x[1] for x in got['kit'] if x[0] == 'hud/ovl'] == [dict(zip(('g', 'in', 'hold', 'out'), SEQ.SKIP_COVER))]
               and not [x for x in got['kit'] if x[0] == 'hud/line'], str(got['kit']))
            run_ = rows(s, to, end)
            bad = [(t, differ(full[t], run_.get(t, {k: None for k in full[t]}))) for t in full if t not in run_ or differ(full[t], run_[t], turn=SETTLE if t - to in dark else .05)]
            ck(f'K2 {name} skipped at {t0}: from {to} to its end {end} every tick is as in the run that was played out (her clip, the actor\'s, the camera and the picture, the effects, the moon, the lines, the props, the music)',
               not bad and len(run_) == len(full), f'{len(bad)} of {len(full)}: {str(bad[:2])[:600]}')
            Q.go(s, 2)
            bad = [k for k, v in CS.clean(s).items() if not v]
            ck(f'K3 {name} at {t0}: released, nothing left', not bad and not Q.leftovers(s) and (s.sc('#sq_skd', 'hr') or 0) == 0, f'{bad} {Q.leftovers(s)}')
        # 누른 채로 들어온 키 · 놓은 키 · Shift
        s, pl = world(name)
        pl.data['keys'] = {'jump'}
        begin(s, name, until=lambda s: (s.sc('#sq', 'hr') or 0) >= 40)
        ck(f'K4 {name}: the key held down since before the scene does nothing', s.sc('#sq', 'hr') == 40 and s.sc('#sq_skd', 'hr') == 0)
        pl.data['keys'] = set()
        CS.world(s)
        hold(s, pl, HOLD - 1)
        CS.world(s)
        pl.data['sneak'] = True
        Q.go(s, HOLD + 4)
        pl.data['sneak'] = False
        ck(f'K4 {name}: neither does a key let go after {HOLD - 1} ticks, nor Shift', s.sc('#sq', 'hr') == 65 + HOLD and s.sc('#sq_skd', 'hr') == 0, f"{s.sc('#sq', 'hr')}")
        n = hold(s, pl, HOLD)
        ck(f'K4 {name}: ... and the next hold counts from its start', n == HOLD and s.sc('#sq_skd', 'hr') == 1)
        # 마지막 부분이 가까울 때
        s, pl = world(name)
        begin(s, name, until=lambda s: s.sc('#sq', 'hr') == last + 1 - HOLD)
        hold(s, pl, HOLD)
        ck(f'K5 {name}: a hold that would be full at {last + 1} comes too late, the scene goes on by itself', s.sc('#sq', 'hr') == last + 1 and s.sc('#sq_skd', 'hr') == 0)
        Q.go(s, 8)
        hold(s, pl, HOLD + 5)
        ck(f'K5 {name}: in the last part the key does nothing', s.sc('#sq', 'hr') == last + 9 + HOLD + 5 and s.sc('#sq_skd', 'hr') == 0, f"{s.sc('#sq', 'hr')}")
        # the test hook of the core (tests 35, 36, 44)
        s, pl = world(name)
        s.setsc('#skp', 'hr', 33)
        begin(s, name, until=lambda s: s.sc('#sq', 'hr') == to, limit=60)
        ck(f'K7 {name}: #skp hr 33 skips at that tick', s.sc('#sq', 'hr') == to and s.sc('#sq_skd', 'hr') == 99 and s.sc('#skp', 'hr') == 0, f"{s.sc('#sq', 'hr')}")
    # 반격 장면은 건너뛸 수 없다: 키를 처음부터 끝까지 누르고 있어도 다 본 실행과 같고, 표시도 뜨지 않는다
    free = only('skip', [n for n in LOCKED if n not in SKIP])
    for name in free:
        runs = []
        for key in (False, True):
            s, pl = world(name)
            seen = []
            Q.play(s, name, until=lambda s: s.sc('#sq', 'hr') == 3)
            pl.data['keys'] = {'jump'} if key else set()
            out = {}
            while s.drive is not None and (s.sc('#sq', 'hr') or 0) < LEN[name]:
                CS.world(s)
                seen.append(s.sc('#spS', 'sk') or 0)
                out[s.rec[-1]['sq']] = row(s)
            pl.data['keys'] = set()
            runs.append((out, seen, (s.sc('#sq_skd', 'hr') or 0)))
        bad = [t for t in runs[0][0] if differ(runs[0][0][t], runs[1][0].get(t, runs[0][0][3 + 1]))]
        ck(f'K6 {name}: the jump key held through it does nothing, no prompt is shown', len(runs[0][0]) == len(runs[1][0]) == LEN[name] - 3 and not bad and not any(runs[1][1]) and runs[1][2] == 0, f'{bad[:4]} {set(runs[1][1])} {runs[1][2]}')
    if 'last' not in free:
        return
    # 마지막 반격에서 누르고 있던 키로 엔딩을 건너뛰지는 않는다
    s, pl = world('last')
    Q.play(s, 'last', then=('ending', None), until=lambda s: s.sc('#sq', 'hr') == 30)
    pl.data['keys'] = {'jump'}
    Q.go(s, 150)
    ck('K6 the key held on from `last` into the ending does not skip the ending', s.drive is not None and s.drive['name'] == 'ending' and s.sc('#sq_skd', 'hr') == 0 and 30 < s.sc('#sq', 'hr') < 50, f"{s.sc('#sq', 'hr')}")
    pl.data['keys'] = set()
    CS.world(s)
    ck('K6 ... let go and held again it does', hold(s, pl, HOLD) == HOLD and s.sc('#sq_skd', 'hr') == 1)


# ============================================================================================================ life
def clean_now(tag, s, gm0='adventure', seat=True, req=True):
    bad = [k for k, v in CS.clean(s, gm0=gm0, seat=seat, req=req).items() if not v]
    lf = Q.leftovers(s)
    ck(tag, not bad and not lf, f'{bad} {lf}')


def life():
    mids = {'intro': 380, 'cs1': 300, 'repel': 60, 'last': 60, 'ending': 500}      # (not the tick before a stand that is gone comes back: 3 t before a cut)
    for key, mid in mids.items():
        name = seq_of(key)
        end = LOCK[name][1]

        def start(gm='adventure', upto=mid):
            s, pl = world(key if key == 'intro' else name)
            s.st(pl)['gm'] = gm
            Q.play(s, name, args=ARGS_OF.get(key), then=None, until=lambda s: (s.sc('#sq', 'hr') or 0) >= upto)
            assert CS.held(s), (key, 'not held at', upto)
            return s, pl

        def cancel(s):
            """What the core does to end a sequence early (core/stop_all, its reload hook): the driver stops, cancel."""
            Q.stop(s)
            s.call(f'{H.ROOT_SC}seq/{name}/cancel', C0)

        def player_free(s, gm0='adventure'):
            return [k for k, v in CS.clean(s, gm0=gm0, stands=True).items() if not v]

        def finish(s, tag, gm0='adventure'):
            """The sequence goes on (a core that resumes it instead of ending it: the ending, hr_design §3.6): it is held again from
            the next tick to its end (12-24e: a lock that was lost once stayed lost before), ends as usual and leaves nothing."""
            k0 = len(s.rec)
            while s.drive is not None:
                CS.world(s)
            rest = [r for r in s.rec[k0:] if r['seq'] == name and r['sq'] < end]
            ck(f'{tag}: held again at once and for the rest of its run',
               len(rest) > 10 and all(r['req'] == 1 and r['end']['held'] and r['end']['gm'] == 'spectator' for r in rest),
               str([(r['seq'], r['sq'], r['req'], r['end']['held']) for r in rest if not (r['req'] and r['end']['held'])][:4]))
            t1 = LEN[name] if name == 'last' else end                   # (the tick of the kill is the last one of its lock)
            ck(f'{tag}: it still ends at {t1}', (name, t1) in s.done, str(s.done))
            end_last(s, name)
            if name == 'repel':
                ck(f'{tag}: its HP signals still come at 49 / 101 / 129', [x[1:] for x in s.sigs if x[0] == 'repel'] == SIGS['repel'], str(s.sigs))
            Q.go(s, 2)
            clean_now(f'{tag}: at its end nothing is left', s, gm0=gm0)

        # cancel at a tick (the core's stop_all / a reload's end state)
        s, pl = start(gm='survival')
        cancel(s)
        cancel(s)
        ck(f'L1 {key} cancel at {mid} (twice): the stands, the stage and the props are gone at once', not Q.leftovers(s), str(Q.leftovers(s)))
        CS.world(s)
        clean_now(f'L1 {key} cancel: the player is released in the next tick (the request stopped)', s, gm0='survival')
        # pause by death, then alive again
        s, pl = start()
        s.setsc(('e', pl.id), 'dead', 1)
        CS.world(s)
        ck(f'L2 {key} death at {mid}: released at once (game mode back, not held)', not CS.held(s) and CS.gm(s) == 'adventure')
        s.setsc(('e', pl.id), 'dead', 0)
        CS.world(s)
        finish(s, f'L2 {key} death, alive again')
        # Ronova's revive
        s, pl = start(gm='creative')
        s.setsc(('e', pl.id), 'rnDie', 40)
        CS.world(s)
        ck(f'L3 {key} Ronova\'s revive at {mid}: released at once, back at the avatar on the seat', not player_free(s, 'creative'),
           str(player_free(s, 'creative')))
        s.setsc(('e', pl.id), 'rnDie', 0)
        finish(s, f'L3 {key} revived', gm0='creative')
        # the same pause, the core ending the sequence at the resume (hr_design §3.6: never resumed in the middle)
        s, pl = start()
        s.setsc(('e', pl.id), 'rnDie', 40)
        CS.run(s, 3)
        s.setsc(('e', pl.id), 'rnDie', 0)
        cancel(s)
        CS.world(s)
        clean_now(f'L3 {key} revived, the sequence cancelled at the resume: nothing left', s)
        # /reload: load kills the view entities, mboss/init releases the player and kills the helper entities; her module's
        # reload hook then ends the sequence (core/intro/reload, core/re/cs1, core/re/repel; the death: the framework)
        s, pl = start()
        av0 = list(s.avatar().pos)
        for e in s.ents:
            if 'rlk_view' in e.tags:
                e.alive = False
        s.ents = [e for e in s.ents if e.alive]
        s.setsc('#vFresh', 'view', 1)
        s.setsc('#ph', 'hr', api.PH['death'])           # the hook returns before the core's own states (parked here)
        Q.stop(s)
        s.call('rlk:mboss/init', C0)
        ck(f'L4 {key} /reload at {mid}: released inside mboss/init, the stands dead, the player at the stored point',
           not CS.held(s) and CS.gm(s) == 'adventure' and not s.stands() and abs(pl.pos[0] - av0[0]) < 0.02 and abs(pl.pos[2] - av0[2]) < 0.02)
        cancel(s)
        Q.park_core(s)
        CS.run(s, 3)
        clean_now(f'L4 {key} reloaded, the hook\'s cancel: nothing left, the F5 view rebuilt', s)
        # relog
        s, pl = start()
        s.ents.remove(pl)
        CS.run(s, 4)
        s.st(pl)['cam'] = s.st(pl)['ccam'] = None
        s.ents.append(pl)
        s.setsc('#vFresh', 'view', 1)
        CS.world(s)
        ck(f'L5 {key} relog at {mid}: the view is made anew and the player held in the first tick back', CS.held(s) and s.avatar() is not None
           and 'rlk_body' in s.avatar().tags and 'rlk_body' not in pl.tags)
        finish(s, f'L5 {key} relogged')
        # the live stand killed / the idle stand killed
        s, pl = start()
        live = s.sc('#mbCamId', 'mb')
        for e in s.ents:
            if f'rlk_mb_cam{live}' in e.tags:
                e.alive = False
        s.ents = [e for e in s.ents if e.alive]
        s.net_tick(pl)
        CS.world(s)
        ck(f'L6 {key} the live stand killed at {mid}: made again in the next tick, the player on it, never released', CS.held(s)
           and CS.gm(s) == 'spectator' and f'rlk_mb_cam{s.sc("#mbCamId", "mb")}' in CS.watching(s))
        finish(s, f'L6 {key} live stand killed')
        s, pl = start()
        idle = 3 - s.sc('#mbCamId', 'mb')
        for e in s.ents:
            if f'rlk_mb_cam{idle}' in e.tags:
                e.alive = False
        s.ents = [e for e in s.ents if e.alive]
        k0 = len(s.rec)
        while s.drive is not None:
            CS.world(s)
        rest = [r for r in s.rec[k0:] if r['seq'] == name and r['sq'] < LOCK[name][1]]
        ck(f'L7 {key} the idle stand killed at {mid}: it is back for the next cut, the lock holds to the end',
           all(r['held'] for r in rest) and all(r['req'] for r in rest), str([(r['sq'], r['held']) for r in rest if not r['held']][:4]))
        end_last(s, name)
        Q.go(s, 2)
        clean_now(f'L7 {key} ... and the end is clean', s)
        # the framework's cleanup (won / cancelled / defeat / map change) and uninstall
        s, pl = start(gm='survival')
        Q.stop(s)
        s.call('rlk:mboss/cleanup', C0)
        clean_now(f'L8 {key} mboss/cleanup at {mid}: released at once, nothing left', s, gm0='survival')
        s, pl = start()
        Q.stop(s)
        s.call('rlk:mboss/uninstall', C0)
        clean_now(f'L9 {key} uninstall at {mid}: released, nothing left', s)
        # sneaking through a stretch (Shift ends a spectate inside the game): held all along
        s, pl = start()
        pl.data['sneak'] = True
        k0 = len(s.rec)
        CS.run(s, 12)
        pl.data['sneak'] = False
        ck(f'L10 {key} Shift held 12 t at {mid}: still locked, the stand taken back every tick', all(r['held'] and r['req'] for r in s.rec[k0 + 1:])
           and CS.held(s))
    # the developer mode: never locked, the sequence runs to its end
    s, pl = Q.setup(DP)
    s.setsc(('e', pl.id), 'devMode', 1)
    z, a = H.rift_zone(s, 'scarlet')
    pl.pos = list(a.pos)
    H.enter(s, a)
    CS.until(s, lambda s: H.body_of(s) is not None and (s.sc('#sq', 'hr') or 0) >= 1, 1200)
    H.call_sc(s, 'core/intro/done')
    Q.park_core(s)
    pl.pos = [880.0, 201.0, 20.0]
    H.place_body(s, 880.0, 8.0)
    rec = Q.play(s, 'cs1')
    ck('L11 developer mode (the player is the body): CS1 runs to its end, the player is never held or switched',
       ('cs1', LEN['cs1']) in s.done and not any(r['held'] for r in rec) and not s.gm_log)
    Q.go(s, 2)
    ck('L11 ... and nothing is left', not Q.leftovers(s), str(Q.leftovers(s)))
    # the real core: the intro from the rift to the fight
    s, pl = Q.setup(DP)
    ok = Q.fight(s, park=False)
    held, t = [], 0
    while (H.mb(s, '#mbSt') or 0) == 0 and t < LEN['intro'] + 60:
        CS.world(s)
        t += 1
        held.append(CS.held(s))
    sqs = s.sc('#sq', 'hr')
    ck('L12 the real core: the intro runs locked from the rift to the fight, the bars off meanwhile',
       ok and (H.mb(s, '#mbSt') or 0) == 1 and sum(held) >= LEN['intro'] - 10 and (s.sc('#ph', 'hr') or 0) == api.PH['p1'], f'{sum(held)} {t} {sqs}')
    b, av = H.body_of(s), s.avatar()
    d0 = math.dist(b.pos[::2], av.pos[::2])            # at the first fight tick (her AI moves her from the next one)
    CS.world(s)
    clean_now('L12 ... control: the player released, nothing left', s)
    ck('L12 ... she stood 6.5 b before the avatar at the hand-back, the bars are back', abs(d0 - 6.5) < 0.1
       and (H.mb(s, '#mbBarOff') or 0) == 0, f'{d0:.2f} {H.mb(s, "#mbBarOff")}')
    # the real core: /reload inside the intro -> its reload hook ends it (core/intro/reload: cancel + the end state)
    s2, pl2 = Q.setup(DP)
    ok2 = Q.fight(s2, park=False)
    CS.run(s2, 400)
    held0 = CS.held(s2)
    for e in s2.ents:
        if 'rlk_view' in e.tags:
            e.alive = False
    s2.ents = [e for e in s2.ents if e.alive]
    s2.setsc('#vFresh', 'view', 1)
    s2.call('rlk:mboss/init', C0)
    ck('L14 the real core, /reload at tick ~400 of the intro: released inside mboss/init, the stands dead',
       ok2 and held0 and not CS.held(s2) and CS.gm(s2) == 'adventure' and not s2.stands())
    CS.run(s2, 3)
    clean_now('L14 ... its hook ended the intro (the fight runs, phase p1), nothing left, never locked again', s2)
    ck('L14 ... the fight state', (H.mb(s2, '#mbSt') or 0) == 1 and (s2.sc('#ph', 'hr') or 0) == api.PH['p1'] and not CS.held(s2),
       f'{H.mb(s2, "#mbSt")} {s2.sc("#ph", "hr")}')
    # the real core: the kill -> the ending -> the end of the fight (the reward function that roguelike/ calls then is not in this pack)
    s.cache.setdefault('rlk:boss/scarlet/reward', [])
    H.hold(s, True)
    H.kill(s, pl)
    held, t = [], 0
    while (H.mb(s, '#mbLive') or 0) == 1 and t < LEN['ending'] + 330:
        CS.world(s)
        t += 1
        held.append(CS.held(s))
    ck('L13 the real core: the kill -> the ending runs under one lock (its length and the tail), then the fight is over',
       (H.mb(s, '#mbLive') or 0) == 0 and abs(sum(held) - LEN['ending'] - api.END_TAIL['release']) <= 3 and all(held[:LEN['ending'] - 2]), f'{sum(held)} of {t}')
    Q.go(s, 3)
    clean_now('L13 ... afterwards the player is released and nothing is left', s)


# ============================================================================================================ lost
def kill_tag(s, *tg):
    for e in s.ents:
        if set(tg) & e.tags:
            e.alive = False
    s.ents = [e for e in s.ents if e.alive]


def take(s, pl, how):
    """장면 한가운데에서 잠금을 빼앗는 방법들: 세계 틱 사이에 한 번 일어난다."""
    if how == 'release':                            # 통째로 풀린다 (화면 효과 · 달 · 배우 · HUD 도 걷힌다)
        s.call('rlk:mboss/cam/release', Ctx(pl, tuple(pl.pos), tuple(pl.rot)))
    elif how == 'request':                          # 요청이 한 틱 오지 않는다
        s.setsc('#mbCam', 'mb', 0)
        s.run_cam_lines()
    elif how == 'pause':                            # 전투가 한 틱 멈춘다
        s.setsc(('e', pl.id), 'dead', 1)
        CS.world(s)
        s.setsc(('e', pl.id), 'dead', 0)
    elif how == 'gamemode':                         # 다른 것이 게임 모드를 바꾼다
        s.cmd(split('gamemode adventure @a[tag=player]'), C0)
    elif how == 'avatar':                           # 시점 엔티티(아바타)가 지워진다
        kill_tag(s, 'rlk_view')
    elif how == 'body':                             # 시점을 새로 만들어 몸 표식이 플레이어에게 넘어온다
        s.setsc('#vFresh', 'view', 1)
        s.call('rlk:view/fresh', Ctx(pl, tuple(pl.pos), tuple(pl.rot)))
    elif how in ('camera', 'cameras'):              # 비추던 카메라 / 두 카메라가 지워진다
        kill_tag(s, f'rlk_mb_cam{s.sc("#mbCamId", "mb")}' if how == 'camera' else 'rlk_mb_camx')
        s.net_tick(pl)
    elif how == 'actor':
        kill_tag(s, 'rlk_cine_root')


KEPT = ('avatar', 'body', 'camera', 'cameras', 'actor')              # 이 가운데 어느 것도 플레이어를 풀지 못한다
LOSS = ('release', 'request', 'pause', 'gamemode') + KEPT


def lost():
    keys = ('held', 'gm', 'on', 'fx', 'moon', 'hud')
    for key in ('intro', 'cs1', 'repel', 'last', 'ending'):
        name, end = seq_of(key), LOCK[seq_of(key)][1]
        runs = []
        for hit in (False, True):                   # 방해받지 않은 장면 하나, 장면 내내 번갈아 빼앗는 장면 하나
            s, pl = world(key if key == 'intro' else name)
            runs.append((s, pl))
            step = (end - 16) // (len(LOSS) * (3 if end > 300 else 1))      # 긴 장면은 방법마다 세 번, 짧은 장면은 한 번
            at = [(8 + k * step, LOSS[k % len(LOSS)]) for k in range((end - 16) // step)] if hit else []
            seen, k0 = [], len(s.rec)
            Q.play(s, name, args=ARGS_OF.get(key), then=None, until=lambda s: (s.sc('#sq', 'hr') or 0) >= (at[0][0] if at else end + 4))
            for i, (t, how) in enumerate(at):
                while s.drive is not None and (s.sc('#sq', 'hr') or 0) < t:
                    CS.world(s)
                av0, g0 = list(s.avatar().pos), len(s.gm_log)
                take(s, pl, how)
                CS.world(s)
                v = s.avatar()
                seen.append((t, how, s.rec[-1], len(s.gm_log) == g0, v is not None and near(v.pos, av0, 0.03) and 'rlk_body' in v.tags and 'rlk_body' not in pl.tags
                             and sum('rlk_av' in e.tags for e in s.ents) == 1 and abs(s.scale_of(v) - 0.0625) < 1e-6))
            while s.drive is not None and (s.sc('#sq', 'hr') or 0) < end + 4:
                CS.world(s)
            end_last(s, name)
            Q.go(s, 2)
            if not hit:
                ref = {r['sq']: r for r in s.rec[k0:] if r['seq'] == name}
        # 하나씩: 다음 틱에 제자리로
        for how in LOSS:
            of = [x for x in seen if x[1] == how]
            gone = [(t, r['sq'], k, r['end'][k], ref[r['sq']]['end'][k]) for t, _h, r, _g, _v in of for k in keys if r['end'][k] != ref[r['sq']]['end'][k]]
            ck(f'O1 {key}, {how} at {[x[0] for x in of]}: the next tick is held on the scene\'s camera with its effects, moon and HUD state',
               len(of) > 0 and all(r['seq'] == name and r['end']['held'] for _t, _h, r, _g, _v in of) and not gone, str(gone[:3]))
            if how in KEPT:
                ck(f'O2 {key}, {how}: the player was never released in between', all(g for *_x, g, _v in of))
            pose = [(t, r['end']['actor'], ref[r['sq']]['end']['actor']) for t, _h, r, _g, _v in of]
            ck(f'O3 {key}, {how}: the actor stands where it belongs, its clip is played on', all(a is not None and near(a[0], b_[0], 0.03) and ang(a[1], b_[1]) < 0.1 for _t, a, b_ in pose), str(pose[:2]))
            ck(f'O4 {key}, {how}: one avatar, the body, at its old place (0.02 b), shrunk', all(v for *_x, v in of), str([x[0] for x in of if not x[4]]))
        rest = [r for r in runs[1][0].rec if r['seq'] == name and r['sq'] in ref]
        same = lambda a, b_: near(a[0], b_[0], 0.05) and max(ang(a[1][0], b_[1][0]), abs(a[1][1] - b_[1][1])) <= 1.5
        poses = [(r['sq'], r['cam'][r['live']], ref[r['sq']]['cam'][r['live']], ref[r['sq']]['srv']) for r in rest if r['end']['held'] and r['cam'].get(r['live']) and ref[r['sq']]['cam'].get(r['live'])]
        off = [x for x in poses if not same(x[1], x[2])]
        # 움직이는 도중에 카메라 자체가 지워지면 새 카메라는 그 움직임의 끝(서버가 적어 둔 자리)에 서서 다음 키를 기다린다: 같은 화면이고, 길어야 한 구간(59틱)이다
        gone = [t for t, how, *_x in seen if how in ('camera', 'cameras')]
        ahead = [x for x in off if x[3] is not None and same(x[1], x[3]) and any(0 <= x[0] - t <= 60 for t in gone)]
        # 한 틱 멈춘 동안에도 클라이언트는 이미 받은 카메라 움직임을 마저 그린다: 그 움직임이 끝날 때까지 한 틱 앞선 자리에 있다
        still = [t for t, how, *_x in seen if how == 'pause']
        nxt = lambda q, live: ref[q + 1]['cam'].get(live) if q + 1 in ref else None
        ahead += [x for x in off if any(0 <= x[0] - t <= 60 for t in still) and (n_ := nxt(x[0], ref[x[0]]['live'])) is not None and same(x[1], n_)]
        off = [x for x in off if x not in ahead]
        ck(f'O5 {key}: the live camera is where the run nobody disturbed has it on every held tick ({len(poses)} ticks; {len(ahead)} of them at the end of a move in the middle of which the camera itself was deleted, or a tick ahead in a move in which the fight stood still)',
           not off and len(poses) >= end - 4, f'{len(off)} {off[:3]}')
        bad = [(r['sq'], [k for k in keys if r['end'][k] != ref[r['sq']]['end'][k]]) for r in rest if any(r['end'][k] != ref[r['sq']]['end'][k] for k in keys)]
        ck(f'O5 {key}: taken away {len(seen)} times in one scene, every one of its {len(rest)} ticks is as in the run nobody disturbed', not bad and len(rest) >= end, str(bad[:4]))
        a, b = Q.leftovers(runs[0][0]), Q.leftovers(runs[1][0])
        ck(f'O6 {key}: at its end nothing more is left than after the run nobody disturbed, the player released the same way',
           a == b and CS.held(runs[0][0]) == CS.held(runs[1][0]) and CS.clean(runs[0][0]) == CS.clean(runs[1][0]), f'{a} {b} {CS.clean(runs[1][0])}')


# ============================================================================================================ actor
def actor():
    """The actor wiring (hr_design §5.3; lane H3's functions are stubbed and logged by the sim: its own suite is
    test_actor.py). Without H3's manifest: a dry build with the actor lines on."""
    root, dry = DP, False
    if not api.actor_ready():
        root, dry = H.variant_hr(DP, lambda reg: None, label='h2actor', gens=()), True
        H.dry_build(root, patch='api.actor_ready = lambda: True')
    try:
        _actor(root)
    finally:
        if dry:
            shutil.rmtree(root, ignore_errors=True)


def _actor(root):
    import sheets
    FR = root / 'data/rlk/function'
    man = SEQ.actor_man()
    if man:
        ck('A0 lane H3\'s manifest: the four clips with the sequences\' lengths (op_*: the scenes of the story, tools/dev/sim/story); every call of the wiring exists as a function',
           {c: man['clips'][c]['len'] for c in man['clips'] if not c.startswith('op_')} == {'cs0': LEN['intro'], **{n: LEN[n] for n in ('cs1', 'repel', 'ending', 'last')}}
           and all((FR / f'char/cine/{c}.mcfunction').exists() for c in ('spawn', 'play', 'tick', 'face', 'stop')))
        ck('A0 the first and the last tick of every clip are sync ticks of the actor, and those a skip goes on from (a #cavT jump is exact there)',
           all(man['clips'][c]['len'] in man['clips'][c]['sync'] and 0 in man['clips'][c]['sync'] for c in man['clips'])
           and all(t in man['clips'][{'intro': 'cs0'}.get(n, n)]['sync'] for n, t in SKIP.items()))
        st = [t for t, ls in tick_files('intro').items() if any('grass_step' in ln and 'rlk_hr_stage' in ln for ln in ls)]
        ck('A0 CS0: the actor\'s step sounds on the manifest\'s footfalls', sorted(st) == sorted(man['clips']['cs0']['steps']), str(sorted(st)))
    clip_of = {'intro': 'cs0', 'cs1': 'cs1', 'repel': 'repel', 'last': 'last', 'ending': 'ending'}

    def stage(s, key):
        del s.actor_log[:]                           # (the setup ran the core's own intro start and its end)
        if key == 'intro':
            H.body_of(s).pos = list(api.SEAT_POS)
            st = api.ARENA['start']
            s.avatar().pos = [st['x'], st['y'], st['z']]
        else:
            Q.place(s, *sheets.STAGES['c'])

    for key in ('intro', 'cs1', 'repel', 'last', 'ending'):
        name = seq_of(key)
        s, pl = Q.setup(root)
        assert Q.fight(s)
        stage(s, key)
        t_start = s.t + 1
        rec = Q.play(s, name, args=ARGS_OF.get(key), then=None)
        log = s.actor_log
        sp = [x for x in log if x[1] == 'spawn']
        st0 = rec[0]['stage']
        ck(f'A1 {key}: spawn once, in the first tick, as the player, at the stage and rotated as it',
           len(sp) == 1 and sp[0][0] == t_start and sp[0][2] == 'player' and near(sp[0][3], st0[0], 0.01)
           and ang(sp[0][4][0], st0[1]) < 0.01, str(sp[:2]))
        pls = [x[5].get('clip') for x in log if x[1] == 'play']
        ck(f'A2 {key}: play {clip_of[name]}', pls == [clip_of[name]], str(pls))
        tk = [x for x in log if x[1] == 'tick']
        span = LOCK[name][1]
        ck(f'A3 {key}: tick as the player on every locked tick ({span}), #cavT cine = #sq',
           len(tk) == span and all(x[2] == 'player' for x in tk) and [x[6] for x in tk][:LOCK[name][1]] == list(range(LOCK[name][1])),
           f'{len(tk)} {[x[6] for x in tk][:5]}')
        end_last(s, name)
        stops = [x for x in log if x[1] == 'stop']
        ck(f'A4 {key}: stop at the end; the actor is gone', len(stops) >= 1 and not s.actor_on and stops[0][0] >= t_start + LOCK[name][1] - 1, str(stops[:2]))
        if key == 'ending':
            to2 = [ln for ln in tick_files('ending')[378] if 'rlk_cine_root' in ln and ' run tp ' in ln]
            ck('A5 ending: the actor\'s root and parts go to ST2 with the cut at 378, at once (no char/cine/face)',
               len(to2) == 2 and 'rlk_hr_stage2' in to2[0] and 'rlk_cine_part' in to2[1] and not any(x[1] == 'face' for x in log), str(to2))
        # interrupted: the actor is stopped by the framework's release and stands again as soon as the scene goes on
        s, pl = Q.setup(root)
        assert Q.fight(s)
        stage(s, key)
        Q.play(s, name, args=ARGS_OF.get(key), then=None, until=lambda s: (s.sc('#sq', 'hr') or 0) >= 40)
        s.setsc(('e', pl.id), 'rnDie', 5)
        CS.world(s)
        s.setsc(('e', pl.id), 'rnDie', 0)
        off, n0 = s.actor_on, len(s.actor_log)
        while s.drive is not None:
            CS.world(s)
        end_last(s, name)
        new = [(x[1], x[5].get('clip')) for x in s.actor_log[n0:] if x[1] in ('spawn', 'play')]
        tk = [x[6] for x in s.actor_log[n0:] if x[1] == 'tick']
        ck(f'A6 {key} interrupted at 40: the actor stopped by the release, stood up again once when the scene went on, ticked on to its end',
           not off and not s.actor_on and new == [('spawn', None), ('play', clip_of[name])] and tk == list(range(41, LOCK[name][1])), f'{off} {new} {tk[:3]}')
        Q.go(s, 2)
        ck(f'A6 {key} ... nothing left', not Q.leftovers(s), str(Q.leftovers(s)))
    # the counter at 5 % -> the ending, as the core does it: at the scene's last tick (#sqdone) core/last/end kills her, death_start in
    # the same tick (core/stop_all cancels the scene, core/seq/ending starts the ending). The actor that stands goes to the ending's spot.
    s, pl = Q.setup(root)
    assert Q.fight(s)
    stage(s, 'last')
    Q.play(s, 'last', until=lambda s: (s.sc('#sq', 'hr') or 0) >= LEN['last'])
    root_e = s.actor_root()
    ck('A7 the counter at 5 % at its last tick: locked, the actor stands, the bar was emptied at the blow', CS.held(s) and root_e is not None
       and s.sigs[-1][1:] == SIGS['last'][-1], str(s.sigs[-1:]))
    n0, cams, l0 = len(s.actor_log), s.stands(), len(s.kitl)
    eye = CAM.to_world(SEQ.E1[0], {'ST': tuple(s.rec[-1]['stage'])})
    look = CAM.to_world(SEQ.E1[1], {'ST': tuple(s.rec[-1]['stage'])})
    idle = s.rec[-1]['cam'].get(1)
    y, p = CAM.yaw_pitch(eye, look)
    ck('A7 ... the camera that is not live (A) stands still at the ending\'s first eye, looks at its first look point', s.rec[-1]['live'] == 2 and idle is not None and near(idle[0], eye, 0.03)
       and ang(idle[1][0], y) < 0.8 and abs(idle[1][1] - p) < 0.8 and s.rec[-1]['cl'][1][2] == 0, f'{idle} {eye} {y} {p}')
    s.setsc('#sqn', 'hr', S3.SEQ_ID['last'])        # the core's id of the running scene (core/stop_all cancels by it)
    b = H.body_of(s)
    s.call(f'{H.ROOT_SC}death_start', Ctx(b, tuple(b.pos), tuple(b.rot)))
    new = [(x[1], x[5].get('clip')) for x in s.actor_log[n0:]]
    ck('A7 death_start in that tick: the scene\'s cancel leaves the actor (no stop), the ending moves the same actor to its spot and plays its clip',
       new == [('spawn', None), ('play', 'ending'), ('tick', None)] and s.actor_root() is root_e and (s.sc('#sq_keep', 'hr') or 0) == 0, str(new))
    ck('A7 ... a plain cut: the same two cameras stand, A is live, no cover over the picture',
       len(cams) == 2 and [id(e) for e in s.stands()] == [id(e) for e in cams] and s.sc('#mbCamId', 'mb') == 1 and s.sc('#sq_seam', 'hr') == 1 and not [1 for _t, c, _a in s.kitl[l0:] if c == 'hud/ovl'],
       f"{len(cams)} {len(s.stands())} {s.sc('#mbCamId', 'mb')} {s.sc('#sq_seam', 'hr')} {[(c, a) for _t, c, a in s.kitl[l0:]][:4]}")
    s.drive = dict(name='ending', args=None, t=0, then=None)     # the driver takes the ending over from its tick 0
    Q.park_core(s)
    k0 = len(s.rec)
    CS.run(s, 6)
    ck('A7 ... the lock never drops over the hand-over (held every tick, the request on), the actor on the ending\'s clock from 1',
       all(r['held'] and r['req'] for r in s.rec[k0:]) and [x[6] for x in s.actor_log if x[1] == 'tick'][-6:] == [1, 2, 3, 4, 5, 6],
       str([(r['sq'], r['held'], r['req']) for r in s.rec[k0:]]))
    while s.drive is not None:
        CS.world(s)
    Q.go(s, 2)
    ck('A7 ... to the ending\'s end: no further spawn, released, nothing left',
       len([x for x in s.actor_log if x[1] == 'spawn']) == 2 and not [k for k, v in CS.clean(s).items() if not v] and not Q.leftovers(s),
       f'{[k for k, v in CS.clean(s).items() if not v]} {Q.leftovers(s)}')
    # the scene cancelled at its last tick with no ending after it: the framework's release stops the actor in the next tick
    s, pl = Q.setup(root)
    assert Q.fight(s)
    stage(s, 'last')
    Q.play(s, 'last', until=lambda s: (s.sc('#sq', 'hr') or 0) >= LEN['last'])
    Q.stop(s)
    s.call(f'{H.ROOT_SC}seq/last/cancel', C0)
    kept = s.actor_on
    CS.world(s)
    rel = (FR / 'mboss/cam/release.mcfunction').read_text(encoding='utf-8')
    left = Q.leftovers(s)
    s.call('rlk:mboss/cleanup', C0)
    ck('A8 the kept actor without an ending: the framework\'s release (which calls char/cine/stop) removes it in the next tick; the two kept cameras go with the fight',
       kept and not s.actor_on and 'function rlk:char/cine/stop' in rel and list(left) == ['entities'] and all('rlk_mb_camx' in tg for _e, tg in left['entities'])
       and not Q.leftovers(s), f'{kept} {left} {Q.leftovers(s)}')


# ============================================================================================================ frames
def frames():
    import sheets
    if FRAMES and (FRAMES / 'frames.json').exists():
        rows = json.loads((FRAMES / 'frames.json').read_text(encoding='utf-8'))
        print(f'   frames: {len(rows)} from {FRAMES / "frames.json"}')
    else:
        import shots as SH
        arenas = {lk: SH.Arena(DP, lk) for lk in ('moon', 'crimson')}
        rows = []
        for name in sheets.PLAN:
            for st in (['c'] if name == 'intro' else ['c', 'n', 'e', 's', 'w']):
                out, _p = sheets.frames_of(DP, name, st, arenas, img=False, w=160)
                rows += out
    eye_bad, never = sheets.verdict(rows)
    seqs = sorted({r['seq'] for r in rows})
    stages_ = sorted({r['stage'] for r in rows})
    ck(f'F0 the report covers intro / cs1 / repel / last / ending on the stages c n e s w ({len(rows)} frames)',
       seqs == ['cs1', 'ending', 'intro', 'last', 'repel'] and stages_ == ['c', 'e', 'n', 's', 'w'], f'{seqs} {stages_}')
    ck('F1 no lens in a block or a plant, under 0.2 b over the floor or outside the walk disc', not eye_bad,
       str([(r['seq'], r['stage'], r['sq'], r['shot'], r['cell'], r['height'], r['radius']) for r in eye_bad[:5]]))
    ck('F2 every shot shows each of its subjects (on screen, the head unhidden, half the figure or more) in a frame of it',
       not never, str([(k, [(t, v['sx'], v['sy'], v['hidden'], v['vis']) for t, v in fr][:2]) for k, fr in list(never.items())[:4]]))
    shots_n = len({(r['seq'], r['shot']) for r in rows})
    ck('F3 every shot of every table has a frame', shots_n >= sum(len(TR[n].shots) for n in ('intro', 'cs1', 'repel', 'last', 'ending')),
       str(shots_n))
    # the look point itself: nothing of the arena between the lens and it (plants included)
    blocked = [r for r in rows if r.get('look_hidden')]
    ck('F4 nothing of the arena between a lens and its look point', not blocked, str([(r['seq'], r['stage'], r['sq'], r['shot'], r['look_hidden']) for r in blocked[:5]]))


SECTIONS = [('static', static), ('run', run), ('stages', stages), ('skip', skip), ('life', life), ('lost', lost), ('actor', actor), ('frames', frames)]
for name_, f_ in SECTIONS:
    if want(name_):
        print(f'== {name_}')
        try:
            f_()
        except Exception:
            print('CRASH in', name_, '- function path:', Q.TRACE[-8:], '- the last check before it:', LAST_CK[0])
            raise
H.summary('TEST_SEQ')
