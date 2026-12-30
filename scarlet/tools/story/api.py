"""What the scenes of the story share: names, places, lengths, the clips and who stands where. No files are written here."""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
TOOLS = HERE.parent
if str(TOOLS) not in sys.path:
    sys.path.insert(0, str(TOOLS))

NS, DIR = 'rlk:story', 'data/rlk/function/story'
OBJ, CLK = 'st', '#stT st'                                    # the scenes' scoreboard and the running scene's clock
PL = '@a[tag=player,limit=1]'
STAGE = '@e[type=minecraft:marker,tag=rlk_st_stage,limit=1]'  # where the actor (the player's figure) stands: its feet, turned as it faces
HELP = '@e[type=minecraft:marker,tag=rlk_st_help,limit=1]'
HR = '@e[type=minecraft:marker,tag=rlk_st_hr,limit=1]'        # 홍련's body in a scene
RD = '@e[type=minecraft:marker,tag=rlk_st_rd,limit=1]'        # 라이덴's body in scene a
BOSS = '@e[type=minecraft:husk,tag=rlk_mb_body,limit=1]'      # 라이덴's body in a scene of the fight: the boss's own, already standing
TAGS = '"rlk_room","rlk_pet"'                                 # on every entity of a scene, beside its own rlk_st_ tag; never rlk_mb_aux, rlk_mb_body, rlk_hr_deco, rlk_mob

# scene: (length in ticks, the tick a skip lands on). None: a skip of a goes on to scene b's landing; g, the few steps into the vortex, has no skip
SCENES = {'a': (832, None), 'b': (1930, 1870), 'd': (290, 200), 'g': (50, None), 'e': (960, 880), 'c': (1180, 1100), 'f': (1290, 1211), 'h': (1985, 1790), 'i': (1440, 1335), 'j': (290, 240)}
IN_FIGHT = ('e', 'c', 'f', 'h', 'j')                          # the scenes with the boss herself: her fight stands behind them (boss/raiden waits while #stOn st is 1)
CUT_IN = ('d', 'g', 'c', 'f', 'h', 'j')                       # the scenes cut out of play, not out of the black
TO_BLACK = ('g', 'h')                                         # the scenes that end in the black: what comes next is far away
FORM = {'f': 2, 'h': 3, 'j': 3}                               # the rig of 라이덴 that stands there when a scene of the fight begins (the others: 1). 1 the spear, 2 the armour, 3 the five hands
# Scenes c, f, h, b are written by several files on one clock; every file counts its ticks from its own first one
SPLIT_C, WORDS_C, ARMOR_C, LAND_C = 200, 442, 1010, SCENES['c'][1]      # scene_c1 the fight (from 0), scene_c2 the change (from 200), scene_c5 her words and the spear to the sky (from 442), scene_c3 the armour (from 1010), scene_c4 into play (from 1100, where a skip lands)
OUT_EV = (16, 26, 36, 44, 51, 52, 78, 108, 114, 126, 150)      # the ticks of the clip p2_out with water, splinters and sounds of the fight's own: boss/raiden/out/ev/<tick> (mboss_raiden/strip.py), called by the engine
SPLIT_F, LAND_F = 200, SCENES['f'][1]                         # scene_f1 the fight (from 0), scene_f2 the words, the armour goes, into play (from 200)
SPLIT_H, LAND_H = 250, SCENES['h'][1]                         # scene_h1 the last fight (from 0), scene_h2 the words, the rift, her last look (from 250)
LAND_J = SCENES['j'][1]                                       # scene j: 홍련 breaks the seal on her wrist in the great wave, in the middle of the third phase
SPLIT_B = 900                                                 # scene_b1 (from 0), scene_b2 (from 900)
SKIP_LAST = 20                                                # the prompt goes this many ticks before the landing

# places: (x, y, z), yaw (0 = south +z, 90 = west -x, 180 = north -z)
PLANE_C = (280.5, 201.0, 440.5)                               # the middle of 일심정토: 라이덴 in scene a, her body in scene e
A_RD = (PLANE_C, 0.0)                                         # she faces south, the vortex is on the north horizon behind her
A_AV = ((280.5, 201.0, 454.5), 0.0)                           # the player, back to her, 14 b away
A_AV_FAR = ((280.5, 201.0, 484.5), 0.0)                       # the same, moved while out of the picture: 44 b for the flight of the wave
B_AV = ((901.5, 201.0, 602.5), 176.5)                         # the clearing where the map begins
B_AV_END = ((901.0, 201.0, 593.0), 177.0)                     # where play begins
D_AV, D_HR = ((889.7, 201.0, 112.5), 177.0), ((892.2, 201.0, 111.8), 177.0)      # before the gate
E_AV = ((280.5, 201.0, 463.5), 180.0)                         # the arrival spot of the fight
C_AV, C_HR = ((280.5, 201.0, 449.5), 180.0), ((282.4, 201.0, 449.7), 180.0)      # scene c from the stand-off on: 9 b before 라이덴, who is at PLANE_C with yaw 0; there the second phase begins
F_AV = C_AV                                                   # scene f from its words on: the player where the second phase began, 라이덴 at PLANE_C with yaw 0; there the third phase begins
H_AV, H_HR = ((280.5, 201.0, 447.0), 180.0), ((282.3, 201.0, 447.4), 180.0)      # scene h from its words on: 라이덴 at PLANE_C with yaw 0, 6.5 b before the two
J_AV, J_HR, J_RD = ((280.5, 201.0, 449.5), 180.0), ((281.9, 201.0, 447.4), 180.0), ((280.5, 201.0, 435.5), 0.0)      # scene j at its end: 홍련 holds the wave (J_WAVE) before the player, 라이덴 14 b away; there the pattern `seal` goes on
J_WAVE = (280.5, 201.0, 446.6)
GATE = (890.5, 201.0, 102.5)                                  # the gate's middle on the floor; the vortex stands in its opening, z 102.5
I_AV, I_HR = ((889.7, 201.0, 108.5), 0.0), ((892.0, 201.0, 108.2), 0.0)          # scene i: the two have come out of the vortex, their backs to it (south, the way they came)
I_AV_END = ((890.5, 201.0, 111.7), 180.0)                     # where play goes on: before the gate, the vortex goes and the way north opens


def clips():
    """{'hr' | 'av' | 'rd': {clip: (length, loop or None, {event: tick})}} of tools/story/clips/*.json"""
    out = {'hr': {}, 'av': {}, 'rd': {}}
    for p in sorted((HERE / 'clips').glob('*.json')):
        for who, d in json.loads(p.read_text(encoding='utf-8')).items():
            for name, (n, loop, ev) in d.items():
                assert name not in out[who], (p.name, name)
                out[who][name] = (n, tuple(loop) if loop else None, ev)
    return out


CLIPS = clips()


def num(v, n=3):
    s = f'{float(v):.{n}f}'.rstrip('0').rstrip('.')
    return '0' if s in ('', '-0') else s


def xyz(p):
    """an absolute point as the game takes it as it is (x and z keep a decimal point, or the game adds half a block)"""
    def exact(v):
        s = num(v)
        return s if '.' in s else s + '.0'
    return f'{exact(p[0])} {num(p[1])} {exact(p[2])}'
