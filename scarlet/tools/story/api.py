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
BOSS = '@e[type=minecraft:husk,tag=rlk_mb_body,limit=1]'      # 라이덴's body in scene e: the boss's own, already standing (her rig is ticked by boss/raiden/intro_tick)
TAGS = '"rlk_room","rlk_pet"'                                 # on every entity of a scene, beside its own rlk_st_ tag; never rlk_mb_aux, rlk_mb_body, rlk_hr_deco, rlk_mob

# scene: (length in ticks, the tick a skip lands on). None: a skip of a goes on to scene b's landing; g, the few steps into the vortex, has no skip
SCENES = {'a': (832, None), 'b': (1930, 1870), 'd': (290, 200), 'g': (50, None), 'e': (260, 140), 'c': (670, 590)}
IN_FIGHT = ('e', 'c')                                         # the scenes with the boss herself: her fight stands behind them (boss/raiden waits while #stOn st is 1)
SPLIT_C, ARMOR_C, LAND_C = 200, 500, SCENES['c'][1]           # scene c is written by four files on one clock: scene_c1 the fight (from 0), scene_c2 the change (from 200), scene_c3 the armour (from 500), scene_c4 into play (from 590, where a skip lands)
SPLIT_B = 900                                                 # scene b is written by two files (scene_b1: 0 .. 899, scene_b2: 900 .. 1929) on one clock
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
GATE = (890.5, 201.0, 102.5)                                  # the gate's middle on the floor; the vortex stands in its opening, z 102.5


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
