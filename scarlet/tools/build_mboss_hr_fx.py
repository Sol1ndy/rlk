#!/usr/bin/env python3
"""FX / audio / HUD kit of the special boss 홍련 (Scarlet; module boss/scarlet, PLAN scratchpad hr/PLAN.md §9.2).

The Arlecchino kit's card engine (tools/build_mboss_kn_fx.py: the fg kit engine with its first-tick fix, the
self-rescheduling ager, no shared-file hooks) copied and renamed, with the call list frozen in tools/mboss_scarlet/api.py
§8 (KIT_PRESETS, KIT_PROPS, KIT_SOUND_RECIPES, KIT_HUD, OVERLAYS, VIG, KIT_FIXED, KIT_SPRITES; contract §3.3). The module
(S3 core / phase 1, S4 ghost patterns, S2b sequences, the §7 event coda) calls it only through api.K; nothing here
decides gameplay (hits, hazards, projectiles, timings stay in the module). Parts, all regenerated on every run:

  1. The tinted card engine: painted sprites on short-lived item_display cards (planes face, flat, cross, lance, lancex).
     Three pools, each capped, the ager killing the OLDEST cards of a pool over its cap (a spawn serial, hrFxQ): fx
     (CAP_FX 96), ambient (CAP_AMB 48: the drifting petals / leaves / motes) and the afterimages (CAP_AI 4: one lilac
     silhouette card per frame, fading over 6 t). Nothing is ever skipped: new effects always show.
  2. Presets fx/p/<name> (macro args in tenths of a block / degrees / ticks; c 1 lilac, 2 pink-magenta, 3 yellow,
     4 crimson, 5 white; every pitch > 0 = up, yaw > 0 = to the executor's right), props fx/prop/<name> (@s = the
     item_display the caller summoned and rotated: dressed in place, exactly one card; seat_rock also keeps its bottle
     / cup as kit followers), sound recipes fx/snd/<name> (api.KIT_SOUND_RECIPES: vanilla events only, the mboss_lib.sound
     min-volume rule).
  3. The HUD: font rlk:mboss_hr (U+EC00-ECFF): the six full-screen overlay glyphs U+EC10-EC15 (api.OVERLAYS, 144 x 81,
     sized as Apep's) and `vig` U+EC16 (api.VIG, the edge vignette SR's item code titles); fx/hud/line {id} (api.LINES,
     Raiden's letter reveal, held api.LINE_AT[id][2] t, overlay-aware), fx/hud/ovl {g,in,hold,out}, fx/hud/warn {on}
     (bossbar rlk:hr_warn = api.WARN_TEXT), fx/hud/skip {s} (the intro's actionbar prompt), fx/hud/clear. Glyph roots
     are empty and unstyled, every text component names its font, the font ends with a reference to minecraft:default.
     line, warn and skip are written only while api.py holds a text for them (api.HUD_TEXT).
  4. In-game demos fx/test/<preset>, fx/test/prop/<name> on a vanilla stand-in (an armour stand with an iron sword),
     fx/test/{stage,stop,sounds,hud,kinds}.

Outputs (owned; stale files in these places are removed):
  resource pack  assets/rlk/textures/mboss/hr_kit/<sprite>.png       painted sprites (stdlib painter, api.KIT_SPRITES)
                 assets/rlk/models/item/mboss/hr_kit/<kind>.json      card models (tintindex 0)
                 assets/rlk/items/mboss/hr_kit/<kind>.json            item definitions, custom_model_data tint
                 assets/minecraft/atlases/items.json                  adds rlk:mboss/hr_kit/* (filter-then-push by id)
                 assets/rlk/font/mboss_hr.json + textures/font/mboss_hr/*.png
  datapack       data/rlk/function/boss/scarlet/fx/{card,cardx,look,clear,uninstall}
                 data/rlk/function/boss/scarlet/fx/{e,p,prop,snd,hud,test}/**
  manifest       tools/mboss_hr_fx_manifest.json   (its presence switches api.K on)

Cards carry rlk_hr_fx + rlk_room + rlk_mb_aux. Objectives hrFx (fake players) and hrFxS hrFxG hrFxH hrFxK hrFxD (the
card stage clock), hrFxL (prop follower links), hrFxQ (the spawn serial of the cull); storage rlk:hr fx.*; bossbar
rlk:hr_warn. The module wires cleanup -> fx/clear + fx/hud/clear, pause / death_start -> fx/clear, uninstall ->
fx/uninstall (contract §3.3).

Run: python3 tools/build_mboss_hr_fx.py --resourcepack <unpacked RP>   (or --skip-rp: the datapack + manifest only)
"""
from pathlib import Path
# VP beat (round V; lane VP's request, applied at the integration): the CARD clock is the game time minus the ticks the perfect
# parry / dodge beat held the world (#btLag cb, player/def/beat/clock), as in the other six kits: while her fight is frozen the
# cards (the cue star, the flashes, every preset) stand still - fx/e/world only re-schedules itself on a held tick - and a
# timed card stays in step with the hit it announces. The HUD clocks (the typed line #lnE, the overlay #ovS..#ovE, #now2)
# stay on the raw game time on purpose: they mirror `title` timers that run on the client in real time, which no beat holds.
import argparse
import json
import math
import random
import re
import struct
import sys
import zlib

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))
import mboss_hr_fx_light as LT  # noqa: E402
import mboss_hr_fx_paint as P  # noqa: E402
import mboss_lib as L  # noqa: E402
from mboss_scarlet import api  # noqa: E402

ROOT = api.ROOT                        # boss/scarlet
FN = f'rlk:{ROOT}/fx/'
FDIR = f'data/rlk/function/{ROOT}/fx'
NS_TEX = api.RP_KIT                    # rlk:mboss/hr_kit/
TEXDIR = 'mboss/hr_kit'
FONT = api.FONT                        # rlk:mboss_hr
FONT_NAME = 'mboss_hr'
STO = api.STORAGE                      # rlk:hr; kit keys fx.* (contract §2)
CAP_FX, CAP_AMB, CAP_AI = api.FX_CARD_CAP, api.AMBIENT_CARD_CAP, api.AFTERIMAGE_MAX     # 96 / 48 / 4
AI_FADE = api.AFTERIMAGE_FADE          # 6
OWNED_DIRS = ('e', 'p', 'prop', 'snd', 'hud', 'test')
OWNED_FILES = tuple(api.KIT_FIXED)     # card cardx look clear uninstall
OBJ = 'hrFx'                           # the kit's fake players
# F2: hrFxY a following card's height over its lead; 12-22f: hrFxX / hrFxZ its place beside the lead (hundredths)
OBJECTIVES = ('hrFxS', 'hrFxG', 'hrFxH', 'hrFxK', 'hrFxD', 'hrFxL', 'hrFxQ', 'hrFxY', 'hrFxX', 'hrFxZ')
assert OBJ.startswith(api.KIT_OBJ_PREFIX) and all(o.startswith(api.KIT_OBJ_PREFIX) for o in OBJECTIVES)
TAG = api.TAGS['fx']                   # rlk_hr_fx
DEMO = f'{TAG}_demo'
ANIM = f'{TAG}a'                       # props the anim chain turns (rlk_hr_fxa + _d disc / _p petal)
FOLLOW = f'{TAG}f'                     # follower displays (the seat rock's bottle and cup)
LEAD = f'{TAG}l'                       # the entities followers stay with
BEAM = f'{TAG}_bm'                     # the ev_beam column markers (aged by the ager)
KEEP = api.KIT_KEEP_TAG                # F2 (HR-17): cards fx/clear leaves alone (rlk_hr_fx_keep)
FCARD = f'{TAG}_fc'                    # F2 (HR-23): cards following a lead (fx/follow_on .. follow_off)
WARN_BAR = api.WARN_BOSSBAR            # rlk:hr_warn
FLOOR = api.CY                         # the arena floor top (hr_field: y 201); demos store their own in fx.fl
MANIFEST = HERE / 'mboss_hr_fx_manifest.json'
assert MANIFEST == api.KIT_MANIFEST


def rgb(h):
    return int(h[1:], 16)


# ----------------------------------------------------------------------------- colours (RGB ints for tints)
WHITE = 0xFFFFFF
LILAC = rgb('#C97EDD')
LILAC_PALE = rgb('#E8C2F6')
LILAC_DEEP = rgb('#7A4AA8')
MAGENTA = rgb('#E040A0')
YELLOW = rgb('#FFE14A')
CRIMSON = rgb('#E0203E')
CRIMSON_DEEP = rgb('#801028')
GOLD = rgb('#FFC84A')
ORANGE = rgb('#FF9A3A')
PINKW = rgb('#FFD6E6')
LEAF_RED = rgb('#7A1426')
LEAF_BLACK = rgb('#2A1018')
WARM = rgb('#EAC5AF')
RIFT_RIM = rgb('#C9C0FF')
C_ALL = (api.C_LILAC, api.C_MAGENTA, api.C_YELLOW, api.C_CRIMSON, api.C_WHITE)     # 1..5
TINT = {1: LILAC, 2: MAGENTA, 3: YELLOW, 4: CRIMSON, 5: WHITE}          # neutral (white / grey) sprites x this
QTINT = {1: WHITE, 2: rgb('#FF94E0'), 3: rgb('#FFF070'), 4: rgb('#FF6A80'), 5: WHITE}   # the lilac sword-qi sprites x this
QFADE = {1: rgb('#A890B8'), 2: rgb('#C07098'), 3: rgb('#C0B060'), 4: rgb('#B05060'), 5: rgb('#C0C0C8')}
DUSTC = {1: (0.79, 0.49, 0.87), 2: (0.88, 0.25, 0.63), 3: (1.0, 0.88, 0.29), 4: (0.88, 0.13, 0.24), 5: (1.0, 0.95, 0.98)}
DUST_PETAL = (0.84, 0.36, 0.53)        # #D55D87 (arena.md §4)
DUST_SILVER = (0.87, 0.90, 1.0)
DUST_LILAC_EV = (0.79, 0.63, 1.0)

# ----------------------------------------------------------------------------- sprites (the items atlas; = api.KIT_SPRITES)
# sprite -> [(texture stem, (w, h), painter box (a0, a1, b0, b1), painter, supersampling)]
ARC_BOX = (-1, 1, 0, 1)
UNIT = (-1, 1, -1, 1)
STRIP = (-1, 1, -0.25, 0.25)
TRAIL = (0, 1, -0.125, 0.125)
TALL = (-0.125, 0.125, 0, 1)
SPARK = (-0.125, 0.125, -0.5, 0.5)
SW_BOX = (-0.5, 0.5, 0, 1)
SW_OUT = (-0.5, 0.5, P.SW_IN0, 1)            # the outer part of a swept piece: nearer the hilt there is nothing to draw (P.SW_IN)
SW_RIM = (-0.5, 0.5, 0.8, 1)            # ... of the thin line of the tip
SPRITES = {
    'qi_arc': [(f'qi_arc_{k}', (128, 64), ARC_BOX, P.make_arc(k), 2) for k in range(4)],
    'qi_ring': [('qi_ring_0', (128, 128), UNIT, P.paint_ring, 2), ('qi_ring_1', (128, 128), UNIT, P.paint_ring_rim, 2)],
    'qi_band': [('qi_band_0', (128, 32), STRIP, P.paint_band, 2), ('qi_band_1', (128, 32), STRIP, P.paint_band_edge, 2)],
    'qi_ribbon': [(f'qi_ribbon_{k}', (128, 32), STRIP, P.make_ribbon(k), 2) for k in range(2)],
    'ghost_trail': [('ghost_trail_0', (128, 32), TRAIL, P.paint_trail, 2), ('ghost_trail_1', (128, 32), TRAIL, P.paint_speedlines, 2)],
    'qi_dome': [('qi_dome', (128, 64), ARC_BOX, P.paint_dome, 2)],
    'qi_wedge': [('qi_wedge', (64, 128), (-0.25, 0.25, 0, 1), P.paint_wedge, 2)],
    'glint': [('glint_0', (32, 32), UNIT, P.paint_glint, 3), ('glint_1', (32, 32), UNIT, P.paint_star4, 3)],
    # HA-07 (review H-A): the parry cue's own sparkle (api.KIT_SPRITES_HR 'cue'; 4 096 px), white-gold, rays to the edge
    'cue': [('cue_0', (64, 64), UNIT, P.paint_cue, 3)],
    'shards': [(f'shards_{k}', (32, 32), UNIT, P.make_shard(k), 3) for k in range(2)],
    'lotus': [('lotus_0', (32, 32), UNIT, P.paint_lotus_bud, 3), ('lotus_1', (32, 32), UNIT, P.paint_lotus_bloom, 3)],
    'yellow_tell': [('yellow_tell_0', (64, 64), UNIT, P.paint_tell_sphere, 2),
                    ('yellow_tell_1', (128, 16), (-1, 1, -0.125, 0.125), P.paint_tell_flare, 2)],
    'ghost_burst': [(f'ghost_burst_{k}', (64, 64), UNIT, P.make_ghost(k), 2) for k in (1, 2)],
    # 12-22f (api.KIT_SPRITES_HR; in the place of ghost_burst_0): the mist and the dust, dissolving frame by frame
    'puff': [(f'puff_{k}', (32, 32), UNIT, P.make_puff(k), 3) for k in range(P.PUFF_N)],
    'hit_cut': [('hit_cut', (64, 16), STRIP, P.paint_hit_cut, 3)],
    'ghost_flash': [('ghost_flash', (64, 64), UNIT, P.paint_ghost_flash, 2)],
    'blink_bubble': [('blink_bubble', (64, 64), UNIT, P.paint_bubble, 2)],
    'afterimage': [(f'afterimage_{k}', (32, 64), (-0.25, 0.25, 0, 1), P.make_afterimage(k), 3) for k in range(P.AI_N)],
    'dive_impact': [('dive_impact', (128, 128), UNIT, P.paint_impact, 2)],
    'light_column': [('light_column', (32, 128), TALL, P.paint_column, 2)],
    'light_core': [('light_core', (32, 64), TALL, P.paint_core, 2)],
    'claw_streaks': [('claw_streaks', (32, 128), TALL, P.paint_claw, 2)],
    'deco_bolt': [('deco_bolt', (32, 128), TALL, P.paint_bolt, 2)],
    'clash_gold': [(f'clash_gold_{k}', (64, 64), UNIT, P.make_clash(k), 2) for k in range(2)],
    'clash_spark': [(f'clash_spark_{k}', (32, 128), SPARK, P.make_spark(k), 2) for k in range(2)],
    'scarlet_line': [('scarlet_line', (256, 16), (-1, 1, -0.0625, 0.0625), P.paint_scarlet_line, 2)],
    'petal_big': [(f'petal_big_{k}', (64, 64), UNIT, P.make_petal_big(k), 2) for k in range(3)],
    'petals_small': [(f'petals_small_{k}', (16, 16), UNIT, P.make_small(k), 4) for k in range(8)],
    'moon_halo': [(f'moon_halo_{k}', (96, 96), UNIT, P.make_halo(k), 2) for k in range(2)],
    'disc': [(f'disc_{k}', (64, 64), UNIT, P.make_disc(k), 2) for k in range(2)],
    'seat_rock': [],                    # vanilla tuff, her rig's bottle and cup: 0 px
    # round V (lane VB) / round W (lane WB) / 12-22f (repainted: light instead of ink; mboss_hr_fx_paint "the blade's trail";
    # api.KIT_SPRITES_HR): the blade's trail: the swept sector per colour and frame (sw_arc), the strip (sw_quad), the rim wall
    # (sw_wall), the ribbon behind her (sw_rib) and the struck line (sw_wave) as sheets of the four colours, the thin line of a blade
    # that is only being moved (sw_tip, sw_tipq), the light on the blade (sw_band); sw_head is the star of the flashes.
    # tools/mboss_scarlet/blade.py summons the trail's cards from the rig's blade track.
    'sw_head': [('sw_head', (64, 64), UNIT, P.paint_sw_head, 3)],
    'sw_arc': [(f'sw_arc_{c}{k}', P.SW_PX, SW_OUT, P.make_sw_arc(c, k), 3) for c in P.SW_COLS for k in range(P.SW_N)],
    'sw_quad': [(f'sw_quad_{k}', (16, 48), SW_OUT, P.make_sw_quad(k), 2) for k in range(P.SW_N)],
    'sw_wall': [(f'sw_wall_{k}', (16, 16), SW_BOX, P.make_sw_wall(k), 2) for k in range(P.SW_N)],
    'sw_tip': [(f'sw_tip_{k}', (16, 16), SW_RIM, P.make_sw_tip(k), 3) for k in range(3)],
    'sw_tipq': [('sw_tipq', (16, 16), SW_RIM, P.paint_sw_tipq, 2)],
    'sw_band': [(f'sw_band_{c or "n"}', (16, 32), SW_BOX, P.make_sw_band(c), 3) for c in (*P.SW_COLS, None)],
    'sw_rib': [(f'sw_rib_{k}', (32, 64), SW_BOX, P.make_sw_rib(k), 3) for k in range(3)],
    'sw_wave': [(f'sw_wave_{k}', (32, 64), SW_BOX, P.make_sw_wave(k), 3) for k in range(3)],
}
GATE_ICON = ('gate_icon', (64, 64), UNIT, P.paint_gate_icon, 2)      # rlk:mboss/hr_kit/gate_icon (api.GATE_ICON_MODEL)
TEXTURES = {stem: (wh, box, fn, ss) for rows in SPRITES.values() for stem, wh, box, fn, ss in rows}
TEXTURES[GATE_ICON[0]] = GATE_ICON[1:]


def sprite_table():
    """{sprite: ((frames, w, h), ...)} of SPRITES, grouped as api.KIT_SPRITES writes it"""
    out = {}
    for name, rows in SPRITES.items():
        groups = []
        for _stem, (w, h), *_ in rows:
            if groups and groups[-1][1:] == (w, h):
                groups[-1] = (groups[-1][0] + 1, w, h)
            else:
                groups.append((1, w, h))
        out[name] = tuple(groups)
    return out


assert sprite_table() == api.KIT_SPRITES, {k: (v, api.KIT_SPRITES.get(k)) for k, v in sprite_table().items()
                                           if api.KIT_SPRITES.get(k) != v}
SPRITE_PX = sum(w * h for rows in SPRITES.values() for _s, (w, h), *_ in rows)
assert SPRITE_PX == api.KIT_SPRITE_PX <= api.KIT_SPRITE_CAP, SPRITE_PX
GATE_PX = GATE_ICON[1][0] * GATE_ICON[1][1]
assert GATE_PX <= api.GATE_ICON_PX_CAP, GATE_PX

# ----------------------------------------------------------------------------- card kinds (item models)
# kind -> (plane, texture stem, card extent in blocks at scale 1 (a0, a1, b0, b1), neutral (tinted)?, description).
# Planes: face (an x-y quad facing +z), flat (an x-z quad, +b forward), lance (a flat and a
# vertical quad along local +z: beams seen from any side), lancex (a flat and a face quad along local x: long strips
# whose texture width is their length; the kit yaws them -90 so +a points along the aim).
SQ = (-0.5, 0.5, -0.5, 0.5)
# round W (lane WB): the trail's band starts at the guard (the blade's base) of the sword part, whose pivot it shares: bladeLo / tip
# from the rig's blade track (tools/build_scarlet_rig.mjs writes it first: README 0-4's order); the swept sector's corners' chord
_BL = json.loads((HERE / 'scarlet_blade_track.json').read_text(encoding='utf-8')).get('blade', [0.165, 1.6])
BAND_B0 = round(_BL[0] / _BL[1], 4)
FAN_CHORD = 1.0                       # the wedge's rim wall: the chord b = 1 between its corners (blade.FAN_CHORD)
KINDS = {
    **{f'qi_arc_{k}': ('flat', f'qi_arc_{k}', ARC_BOX, False, f'sword-qi crescent sweep frame {k} (rim at r 0.8)') for k in range(4)},
    'qi_ring_0': ('flat', 'qi_ring_0', UNIT, False, 'flat lilac sword-qi ring (unit radius)'),
    'qi_ring_1': ('flat', 'qi_ring_1', UNIT, False, 'thin white-pink rim ring with swirls'),
    'qi_band_0': ('face', 'qi_band_0', (-0.5, 0.5, -0.125, 0.125), False, 'broad sword-qi band (length 1 along a)'),
    'qi_band_1': ('face', 'qi_band_1', (-0.5, 0.5, -0.125, 0.125), False, 'the band\'s leading streak'),
    'qi_ribbon_0': ('flat', 'qi_ribbon_0', STRIP, False, 'sword-qi ribbon strip (centred)'),
    'qi_ribbon_1': ('flat', 'qi_ribbon_1', STRIP, False, 'fading ribbon strip'),
    'ghost_trail_0': ('lancex', 'ghost_trail_0', TRAIL, False, 'lilac flame trail (from the executor along +a)'),
    'ghost_trail_1': ('lancex', 'ghost_trail_1', TRAIL, False, 'white speed lines'),
    'qi_dome': ('face', 'qi_dome', ARC_BOX, False, 'translucent dome silhouette (base at b 0)'),
    'qi_wedge': ('flat', 'qi_wedge', (-0.25, 0.25, 0, 1), False, 'sword-qi wedge, the point at b 1'),
    'glint_0': ('face', 'glint_0', SQ, True, 'four-ray glint (tinted)'),
    'glint_1': ('face', 'glint_1', SQ, True, 'four-point star in a circle (tinted)'),
    'cue_0': ('face', 'cue_0', SQ, False, 'the parry cue: a white-gold sparkle, rays to the edge (HA-07)'),
    'shards_0': ('face', 'shards_0', SQ, True, 'crystal shard (tinted)'),
    'shards_1': ('face', 'shards_1', SQ, True, 'broken shard splinter (tinted)'),
    'lotus_0': ('face', 'lotus_0', (-0.5, 0.5, 0, 1), False, 'lotus bud on its pads, base at b 0'),
    'lotus_1': ('face', 'lotus_1', (-0.5, 0.5, 0, 1), False, 'open crimson lotus, base at b 0'),
    'yellow_tell_0': ('face', 'yellow_tell_0', SQ, False, 'yellow tell sphere'),
    'yellow_tell_1': ('face', 'yellow_tell_1', (-1, 1, -0.125, 0.125), False, 'yellow tell flare line (2 b at scale 1)'),
    'ghost_burst_1': ('face', 'ghost_burst_1', SQ, False, 'ghost ribbons'),
    'ghost_burst_2': ('face', 'ghost_burst_2', SQ, False, 'ghost sparkles'),
    **{f'puff_{k}': ('face', f'puff_{k}', SQ, True, f'a puff of mist or ground dust, dissolving, frame {k} (tinted; fx/e/age_out)') for k in range(P.PUFF_N)},
    'hit_cut': ('face', 'hit_cut', (-0.5, 0.5, -0.125, 0.125), False, 'the cut her blade leaves across the player (length 1 along a)'),
    'ghost_flash': ('face', 'ghost_flash', SQ, False, 'white-violet electric flash'),
    'blink_bubble': ('face', 'blink_bubble', SQ, False, 'pale blue-white bubble'),
    'afterimage': ('face', 'afterimage_0', (-0.25, 0.25, 0, 1), False, 'her silhouette in soft light, feet at b 0'),
    **{f'afterimage_{k}': ('face', f'afterimage_{k}', (-0.25, 0.25, 0, 1), False, f'the same, dissolving, frame {k} (fx/e/age_ai)') for k in (1, 2)},
    'dive_impact': ('flat', 'dive_impact', UNIT, False, 'shock ring with radial spikes (unit radius)'),
    'col_face': ('face', 'light_column', TALL, True, 'one light-column quad (vertical billboard; tinted)'),
    'qline': ('lance', 'light_column', (-0.5, 0.5, 0, 1), True, 'thin light beam along +z (tinted)'),
    'qcore': ('lance', 'light_core', (-0.5, 0.5, 0, 1), False, 'the white heart of qbeam (no card of its own)'),
    'qbeam': ('lance', 'light_column', (-0.5, 0.5, 0, 1), True, 'light beam along +z: a tinted glow with a white heart (qline + qcore on the same quads)'),
    # the same three for a beam that comes down steeply (45 deg and more): what looks up on it is its near end, not its top side (LANCE_BACK)
    'qlined': ('lance', 'light_column', (-0.5, 0.5, 0, 1), True, 'qline, coming down steeply (no card of its own)'),
    'qcored': ('lance', 'light_core', (-0.5, 0.5, 0, 1), False, 'qcore, coming down steeply (no card of its own)'),
    'qbeamd': ('lance', 'light_column', (-0.5, 0.5, 0, 1), True, 'qbeam, coming down steeply: +z is 45 deg or more below level'),
    'claw_streaks': ('face', 'claw_streaks', TALL, False, 'claw streak, its point at b 0'),
    'deco_bolt': ('face', 'deco_bolt', TALL, False, 'thin yellow bolt, base at b 0'),
    'clash_gold_0': ('face', 'clash_gold_0', SQ, False, 'gold starburst'),
    'clash_gold_1': ('face', 'clash_gold_1', SQ, False, 'cyan-gold kick flash'),
    'clash_spark_0': ('face', 'clash_spark_0', SPARK, True, 'spark streak (tinted)'),
    'clash_spark_1': ('face', 'clash_spark_1', SPARK, True, 'lightning arc (tinted)'),
    'scarlet_line': ('lancex', 'scarlet_line', (-0.5, 0.5, -0.03125, 0.03125), False, 'the red slash line (centred, length 1)'),
    **{f'petal_big_{k}': ('face', f'petal_big_{k}', SQ, False, f'big red petal ({("whole", "cut", "split")[k]})') for k in range(3)},
    **{f'petal_{k}': ('face', f'petals_small_{k}', SQ, k >= 4, ('cherry petal', 'cherry petal', 'cherry petal', 'heart petal',
                                                                  'leaf (tinted)', 'leaf (tinted)', 'leaf (tinted)', 'mote (tinted)')[k])
       for k in range(8)},
    **{f'moon_halo_{k}': ('face', f'moon_halo_{k}', SQ, False, ('white-blue halo (P1)', 'red halo (P2)')[k]) for k in range(2)},
    **{f'disc_{k}': ('flat', f'disc_{k}', UNIT, False, f'moon disc spin frame {k} (unit radius)') for k in range(2)},
    'gate_icon': ('face', 'gate_icon', SQ, False, 'gate label icon: a red lotus over a long blade'),
    # F2 (HR-12): the slanted crescents / wedge stand across the aim (the screen plane of a viewer behind the target) and
    # are rolled in it: the same sprites on a face quad (no new px)
    **{f'qi_arcf_{k}': ('face', f'qi_arc_{k}', ARC_BOX, False, f'sword-qi crescent frame {k} standing across the aim '
                        '(a slanted slash, rolled in the screen plane)') for k in range(4)},
    'qi_wedgef': ('face', 'qi_wedge', (-0.25, 0.25, 0, 1), False, 'sword-qi wedge standing across the aim, the point at b 1'),
    # round W (lane WB) / 12-22f: the cards of tools/mboss_scarlet/blade.py (literal summons on pattern ticks; never through
    # fx/card). <c> = the colour letter of mboss_hr_fx_paint.SW_COLS, <k> = the frame
    'sw_head': ('face', 'sw_head', SQ, True, 'a four-ray star with a soft halo (the flashes; tinted)'),
    'sw_band': ('lance', 'sw_band_n', (-0.5, 0.5, BAND_B0, 1), True, 'the light on her blade between two cuts (not before an unparriable one): a lance along +z from the '
                'guard (BAND_B0 of the tip\'s distance from the sword\'s pivot) to the tip at 1 (faint; tinted)'),
    **{f'sw_band_{c}': ('lance', f'sw_band_{c}', (-0.5, 0.5, BAND_B0, 1), False, f'the light on her blade in a cut (from the wind-up on where it is unparriable), colour {c}') for c in P.SW_COLS},
    **{f'sw_rib{w}_{c}{k}': ('lance', f'sw_rib_{k}', (-0.5, 0.5, 0, 1), False, f'the ribbon behind her along +z, colour {c}, fading frame {k}{how}')
       for w, how in (('', ' (its item shows one of the next two where the ribbon is steep)'), ('d', ', coming down by 45 deg or more (no card of its own)'),
                      ('u', ', going up by 45 deg or more (no card of its own)')) for c in P.SW_COLS for k in range(3)},
    **{f'sw_wave_{c}{k}': ('lance', f'sw_wave_{k}', (-0.5, 0.5, 0, 1), False, f'a struck line along +z, colour {c}, fading frame {k}')
       for c in P.SW_COLS for k in range(3)},
    # (<l> = the side of the piece that looks up, api.TRAIL_SIDES: which way its light is turned, TRAIL_LIGHT)
    **{f'sw_fan{l}_{c}{k}': ('fanw', f'sw_arc_{c}{k}', SW_OUT, False, f'a swept sector of a cut (apex at b 0, the way of the tip '
                             f'at 1) with its rim wall on the corners\' chord, colour {c}, frame {k}, lit {api.TRAIL_SIDES[l]}')
       for l in api.TRAIL_SIDES for c in P.SW_COLS for k in range(P.SW_N)},
    **{f'sw_quad{l}_{c}{k}': ('stripw', f'sw_quad_{k}', SW_OUT, False, f'a swept strip of a cut (the blade\'s base at b 0, its tip '
                              f'at 1) with its rim wall at the tip, colour {c}, frame {k}, lit {api.TRAIL_SIDES[l]}')
       for l in api.TRAIL_SIDES for c in P.SW_COLS for k in range(P.SW_N)},
    **{f'sw_tip_{k}': ('flat', f'sw_tip_{k}', SW_RIM, True, f'the line the tip leaves when the blade is only being moved: '
                       f'a sector, frame {k} (tinted)') for k in range(3)},
    **{f'sw_tipq_{k}': ('flat', 'sw_tipq', SW_RIM, True, f'the same for a strip, frame {k} (tinted)') for k in range(3)},
}
# The arrival tear: the dungeon rift's item models (tools/build_rift.py), referenced (no px of ours); without them in the
# pack the item definitions fall back to the ghost flash card.
RIFT = {'rift_void': 'void', 'rift_rim': 'rim', **{f'rift_arc{k}': f'arc_{k}' for k in range(4)}}
RIFT_MODEL = 'rlk:item/rift/'
RIFT_FALLBACK = 'ghost_flash'
ALL_KINDS = list(KINDS) + list(RIFT)
SPIN_Y = ('flat',)                     # planes that spin about local y; face / lance / lancex spin about z
# 12-22f: LIGHT is drawn at its full colour from every side (mboss_hr_fx_light.py: why the client darkens a card that stands, and how
# a quad is made to count as facing p). Plane -> {the side of the quad: (p, k)} in model axes (m = (8 - 16 px, 8 + 16 py, 8 - 16 pz)
# of the display's p: model +z = behind the card's +z); None = the side's own light is right. k: how far p leads the quad's own
# direction (1 half way, 3 leaning 19 deg out of the quad, LT.FLAT wholly p).
_UP = (0.0, 1.0, 0.0)
FACE_UP = {'south': (_UP, 3.0), 'north': (_UP, 3.0)}           # a standing card, a card turned to the camera (it looks up or down at it)
FACE_FLY = {'south': (_UP, 1.0), 'north': (_UP, 1.0)}          # a card flung out along its own +y (fly()): from lying flat to standing
LANCE_UP = {'up': None, **{side: (_UP, LT.FLAT) for side in ('down', 'east', 'west')}}      # a beam within ~50 deg of level (there is no upright one)
LANCE_BACK = {side: ((0.0, 0.0, 1.0), LT.FLAT) for side in ('up', 'down', 'east', 'west')}      # a beam 45 .. 90 deg down: its near end looks up
LANCE_FWD = {side: ((0.0, 0.0, -1.0), LT.FLAT) for side in LANCE_BACK}                                 # ... 45 .. 90 deg up: its far end does
STEEP = {'qlined': LANCE_BACK, 'qcored': LANCE_BACK, 'qbeamd': LANCE_BACK,
         **{k: LANCE_BACK if k.startswith('sw_ribd_') else LANCE_FWD for k in KINDS if k.startswith(('sw_ribd_', 'sw_ribu_'))}}
LANCEX = {'up': None, 'down': (_UP, LT.FLAT), **FACE_UP}
FLY_KINDS = ('clash_spark_', 'claw_streaks')
# a piece of the blade's trail stands at any angle, but at a known one: blade.side_of() names the axis of the card that looks up, and all
# its sides (the sheet's two, the rim wall's two) are lit as if they did. Model axes: the card's local +x = -x, +z = -z.
_TR = 60.0                             # (its scales differ along its axes: p has to win by far)
_AXIS = {'u': (0.0, 1.0, 0.0), 'r': (-1.0, 0.0, 0.0), 't': (0.0, 0.0, -1.0), 'b': (0.0, 0.0, 1.0)}
TRAIL_LIGHT = {l: {side: None if LT.FACES[side] == p else (p, _TR) for side in ('up', 'down', 'south', 'north')} for l, p in _AXIS.items()}
assert set(_AXIS) == set(api.TRAIL_SIDES)
# what has a light side and a dark one and keeps them: petals, shards, the lotus, the halo (its tint is tuned to the moon), the
# gate's label and everything that lies flat (its top side is the lit one)
SHADED = ('shards_', 'lotus_', 'petal_', 'moon_halo_', 'gate_icon')


def light_of(kind):
    """{side: (p, k) or None} of a kind that shines, None of one that keeps the client's light"""
    plane = KINDS[kind][0]
    if kind.startswith(SHADED) or plane == 'flat':
        return None
    if plane in ('fanw', 'stripw'):
        return TRAIL_LIGHT[kind.split('_')[1][-1]]
    if plane == 'face':
        return FACE_FLY if kind.startswith(FLY_KINDS) else FACE_UP
    if kind in STEEP:
        return STEEP[kind]
    return {'lance': None if kind.startswith('sw_band') else LANCE_UP, 'lancex': LANCEX}[plane]


# the planes made of two quads that cross: each is cut where they meet (LT.halves), across this model axis
CUT_AXIS = {'lance': {'flat': 0, 'side': 1}, 'lancex': {'flat': 2, 'face': 1}}
assert all(k == k.lower() and re.fullmatch(r'[a-z0-9_]+', k) for k in ALL_KINDS)


def kind_info(kind):
    """(plane, (w, h), extent, neutral, texture id, description) of a kind (rift kinds: their fallback look)"""
    if kind in RIFT:
        plane, stem, ext, neu, _d = KINDS[RIFT_FALLBACK]
        return 'face', TEXTURES[stem][0], (-0.5, 0.5, -0.5, 0.5), False, NS_TEX + stem, \
            f'arrival tear part (rift/{RIFT[kind]}; fallback {RIFT_FALLBACK})'
    plane, stem, ext, neu, desc = KINDS[kind]
    return plane, TEXTURES[stem][0], ext, neu, NS_TEX + stem, desc


# ----------------------------------------------------------------------------- textures


def render(stem):
    (w, h), (a0, a1, b0, b1), fn, ss = TEXTURES[stem]
    px = bytearray()
    for j in range(h):
        px.append(0)
        for i in range(w):
            ar = ag = ab = aa = 0.0
            for sj in range(ss):
                bb = b1 - (j + (sj + 0.5) / ss) / h * (b1 - b0)
                for si in range(ss):
                    r, g, bl, al = fn(a0 + (i + (si + 0.5) / ss) / w * (a1 - a0), bb)
                    ar += r * al
                    ag += g * al
                    ab += bl * al
                    aa += al
            alpha = aa / (ss * ss)
            if alpha < 0.1:                     # vanilla item shaders discard < 0.1
                px += b'\x00\x00\x00\x00'
                continue
            px += bytes((round(255 * P.clamp01(ar / aa)), round(255 * P.clamp01(ag / aa)),
                         round(255 * P.clamp01(ab / aa)), round(255 * P.clamp01(alpha))))
    return w, h, bytes(px)


def png_bytes(w, h, raw):
    def chunk(kind, data):
        return struct.pack('>I', len(data)) + kind + data + struct.pack('>I', zlib.crc32(kind + data) & 0xffffffff)
    return (b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0)) +
            chunk(b'IDAT', zlib.compress(raw, 9)) + chunk(b'IEND', b''))


def png_size(path):
    data = Path(path).read_bytes()[:24]
    assert data[:8] == b'\x89PNG\r\n\x1a\n', path
    return struct.unpack('>II', data[16:24])


def r4(v):
    return round(v, 4)


# the sheets: kind -> its column (index, columns) of the texture (12-22f)
SHEET = {**{f'sw_{fam}_{c}{k}': (i, 4) for i, c in enumerate(P.SW_COLS)
            for fam, n in (('rib', 3), ('ribd', 3), ('ribu', 3), ('wave', 3), *((f'quad{l}', P.SW_N) for l in api.TRAIL_SIDES)) for k in range(n)},
         **{f'sw_tipq_{k}': (k, 4) for k in range(3)}}


def quads(kind):
    """The zero-thickness double-sided quads of a kind with tintindex 0 (fg kit convention: display-local p is written at model
    m = (8 - 16 px, 8 + 16 py, 8 - 16 pz); card +a = local -x), {name: element}. The lance's vertical quad maps the texture rows along z
    (face rotation), so a beam texture runs along the beam on both quads; the lancex quads share the a axis (local x)."""
    plane, _wh, (a0, a1, b0, b1), _n, _tex, _d = kind_info(kind)
    x0, x1 = 8 + 16 * a0, 8 + 16 * a1
    col, cols = SHEET.get(kind, (0, 1))
    U0, U1 = 16 * col / cols + (0.02 if cols > 1 else 0), 16 * (col + 1) / cols - (0.02 if cols > 1 else 0)     # (its columns of the texture)

    def q(frm, to, faces):
        return {'from': [r4(v) for v in frm], 'to': [r4(v) for v in to], 'shade': False, 'faces': faces}

    def f(uv, rot=0):
        d = {'uv': [r4({0: U0, 16: U1}[uv[0]]), uv[1], r4({0: U0, 16: U1}[uv[2]]), uv[3]], 'texture': '#0', 'tintindex': 0}
        if rot:
            d['rotation'] = rot
        return d
    face = q([x0, 8 + 16 * b0, 8], [x1, 8 + 16 * b1, 8], {'south': f([0, 0, 16, 16]), 'north': f([16, 0, 0, 16])})
    flat = q([x0, 8, 8 - 16 * b1], [x1, 8, 8 - 16 * b0], {'up': f([0, 0, 16, 16]), 'down': f([0, 16, 16, 0])})
    if plane == 'face':
        els = {'face': face}
    elif plane == 'flat':
        els = {'flat': flat}
    elif plane == 'lance':
        els = {'flat': flat, 'side': q([8, 8 + 16 * a0, 8 - 16 * b1], [8, 8 + 16 * a1, 8 - 16 * b0],
                                       {'east': f([0, 0, 16, 16], 90), 'west': f([0, 0, 16, 16], 270)})}
    elif plane == 'lancex':
        els = {'flat': flat, 'face': face}
    elif plane in ('fanw', 'stripw'):
        # round W: the swept piece + its rim wall (texture #1: sw_wall of the same frame, its column the colour's): on the chord of
        # the sector's corners (b = FAN_CHORD, a = +-ARC_TAN b) / across the strip's tip (b 1). Its length scales with the card's
        # width, its height with the card's y scale (the wall height).
        bw = FAN_CHORD if plane == 'fanw' else 1.0
        aw = P.SW_ARC_TAN * bw if plane == 'fanw' else 0.5
        zz = 8 - 16 * bw
        ci = P.SW_COLS.index(kind[-2])
        u0, u1 = 4 * ci + 1, 4 * ci + 3

        def f1(uv):
            return {'uv': uv, 'texture': '#1', 'tintindex': 0}
        els = {'flat': flat, 'wall': q([8 - 16 * aw, 0, zz], [8 + 16 * aw, 16, zz], {'south': f1([u0, 0, u1, 16]), 'north': f1([u1, 0, u0, 16])})}
    else:
        raise ValueError(plane)
    for e in els.values():
        for v in e['from'] + e['to']:
            assert -16 <= v <= 32, (kind, e)
    return els


# a kind laid over another one on the very same quads (12-22f): equal corners give equal depths, so the later one always shows. As two cards
# they fought for the pixels (on one plane) or hid half of each other (turned against each other).
OVER = {'qbeam': ('qline', 'qcore'), 'qbeamd': ('qlined', 'qcored')}


def layers(kind):
    """[(name, the elements of one model, the transformation its layer of the item definition carries or None)]: a kind that shines has
    one layer per side of a quad (LT.bright_layer), the others one plain model; two quads that cross are cut where they meet. The kinds
    of one trail piece differ only in their light and share their models."""
    if kind in OVER:
        return [row for rows in zip(*(layers(k) for k in OVER[kind])) for row in rows]
    plane, els = KINDS[kind][0], quads(kind)
    light, cut = light_of(kind), CUT_AXIS.get(plane, {})
    base, tail = kind, ''
    if plane in ('fanw', 'stripw'):
        head, rest = kind.split('_')[1:]
        base, tail = f'sw_{head[:-1]}_{rest}', head[-1]
    plain, out = {}, []
    for name, el in els.items():
        for side in el['faces']:
            one = {**el, 'faces': {side: el['faces'][side]}}
            parts = LT.halves(one, side, cut[name]) if name in cut else [one]
            if light and light[side]:
                out.append((f'{base}_{side}{tail}', *LT.bright_layer(parts, side, *light[side])))
            else:
                plain.setdefault(name, []).extend(parts)
    if plain:
        # (the two sides of one quad are one element again where nothing sets them apart)
        merged = {}
        for e in [e for v in plain.values() for e in v]:
            merged.setdefault((tuple(e['from']), tuple(e['to'])), {**e, 'faces': {}})['faces'].update(e['faces'])
        out.insert(0, ('_'.join([base, *dict.fromkeys(side for e in merged.values() for side in e['faces'])]) if out else kind, list(merged.values()), None))
    return out


def model_jsons(kind):
    """{model name: model} of a kind (layers())"""
    if kind in OVER:
        return {n: m for k in OVER[kind] for n, m in model_jsons(k).items()}
    plane, _wh, _ext, _n, tex, _d = kind_info(kind)
    texs = {'0': tex, 'particle': tex}
    if plane in ('fanw', 'stripw'):
        texs['1'] = NS_TEX + 'sw_wall_' + kind[-1]
    return {n: {'ambientocclusion': False, 'textures': texs, 'elements': els} for n, els, _t in layers(kind)}


MODELS = {}
for _k in KINDS:
    for _n, _m in model_jsons(_k).items():
        assert MODELS.setdefault(_n, _m) == _m, ('two kinds write different models under one name', _n, _k)


def item_json(kind, model=None):
    """The item definition: one model, or a minecraft:composite of the kind's layers (model: a given model instead, the dungeon's tear)."""
    tints = [{'type': 'minecraft:custom_model_data', 'index': 0, 'default': WHITE}]

    def one(name, tr=None):
        d = {'type': 'minecraft:model', 'model': name}
        if '/qcore' not in name:                           # (the white heart of a tinted beam)
            d['tints'] = tints
        if tr:
            d['transformation'] = tr
        return d
    rows = [one(model)] if model else [one(f'rlk:item/{TEXDIR}/{n}', tr) for n, _e, tr in layers(kind)]
    look = rows[0] if len(rows) == 1 else {'type': 'minecraft:composite', 'models': rows}
    if model is None and kind.startswith('sw_rib_'):
        # the ribbon learns its way while it grows (core/sw/rib1 of blade.py): the number it is given picks the look that is lit for it
        look = {'type': 'minecraft:range_dispatch', 'property': 'minecraft:custom_model_data', 'index': 0, 'fallback': look,
                'entries': [{'threshold': float(i), 'model': item_json(kind.replace('sw_rib_', f'sw_rib{w}_'))['model']} for i, w in ((1, 'd'), (2, 'u'))]}
    return {'model': look}


def atlas_px():
    """new px this kit adds to the items atlas: the sprites (api.KIT_SPRITES) + the gate icon"""
    return SPRITE_PX + GATE_PX


def rift_models_present(rp):
    rp = Path(rp)
    return all((rp / f'assets/rlk/models/item/rift/{v}.json').exists() for v in RIFT.values())


# ----------------------------------------------------------------------------- HUD font
CP_LO, CP_HI = api.FONT_RANGE
SP_NEG1 = 0xEC1F                       # a -1 advance space after a full-screen glyph (keeps it centred)
OVL_PX = api.OVERLAY_GLYPH             # (144, 81) texture px of the full-screen glyphs (16:9)
OVL_H, OVL_ASC = 144, 69               # glyph height / ascent (Apep's full-screen flashes)
GLYPHS = {
    # name -> (codepoint, painter (x right, y up, -1..1 over the 16:9 screen), texture px (w, h), height, ascent)
    'black': (api.OVERLAYS['black'], P.glyph_flat('#000000', 1.0), OVL_PX, OVL_H, OVL_ASC),
    'negative': (api.OVERLAYS['negative'], P.glyph_negative, OVL_PX, OVL_H, OVL_ASC),
    'pinkwhite': (api.OVERLAYS['pinkwhite'], P.glyph_pinkwhite, OVL_PX, OVL_H, OVL_ASC),
    'red_tint': (api.OVERLAYS['red_tint'], P.glyph_red_tint, OVL_PX, OVL_H, OVL_ASC),
    'magenta': (api.OVERLAYS['magenta'], P.glyph_flat('#E040A0', 0.55), OVL_PX, OVL_H, OVL_ASC),
    'white': (api.OVERLAYS['white'], P.glyph_flat('#FFFFFF', 0.92), OVL_PX, OVL_H, OVL_ASC),
    'vig': (api.VIG, P.glyph_vignette, OVL_PX, OVL_H, OVL_ASC),
}
# ===== H1 block, part 1 of 2 (lane H1c; hr_design §2.2 U, §5.1): the `web` screen overlay ============================
# U's "shattered glass" (video 152.85-153.5, ref/ult_space_cut.jpg): long straight pink-white cut lines across the whole
# screen, each with a cyan and a red fringe, the facets between them tinted a little differently; mostly clear, so the
# fight stays visible under it. 256 x 144 texture px at the same on-screen size as the 144 x 81 glyphs (height 144): the
# lines stay thin. Font glyphs are not in the items atlas (0 px of the sprite budget).
WEB_PX = (256, 144)
WEB_HUBS = ((-0.62, 0.20), (0.74, -0.24), (0.10, 0.58))    # the points the cuts pass near (x in screen heights)


def _web_cuts():
    rnd = random.Random(1146)
    out = []
    for k in range(15):
        hx, hy = WEB_HUBS[k % 3]
        ang = math.radians(12 * k + rnd.uniform(-5, 5))
        out.append((hx + rnd.uniform(-0.16, 0.16), hy + rnd.uniform(-0.16, 0.16), -math.sin(ang), math.cos(ang),
                    rnd.uniform(0.7, 1.0)))
    return out


WEB_CUTS = _web_cuts()
_WEB_MEMO = {}


def glyph_web(x, y):
    """the `web` overlay: x / y -1..1 over the 16:9 screen"""
    key = (round(x, 6), round(y, 6))
    if key in _WEB_MEMO:
        return _WEB_MEMO[key]
    xs = x * 16 / 9
    ds = [((xs - ox) * nx + (y - oy) * ny, br) for ox, oy, nx, ny, br in WEB_CUTS]
    # the facets: one pale tint per region of the first eight cuts
    h = sum(1 << k for k, (d, _b) in enumerate(ds[:8]) if d > 0)
    f = ((h * 2654435761) >> 7 & 255) / 255
    out = P.mix('#FFD9F1', '#CFF1FF', f) + (0.03 + 0.10 * f * f,)
    for d, br in ds:
        a = abs(d)
        if a > 0.07:
            continue
        cy, rd = P.glow(abs(d - 0.017), 0.013, 0.55 * br), P.glow(abs(d + 0.017), 0.013, 0.55 * br)
        if cy > 0:
            out = P.over(P.hexc('#6FE8FF') + (cy,), out)
        if rd > 0:
            out = P.over(P.hexc('#FF4F7C') + (rd,), out)
        g = P.glow(a, 0.055, 0.5 * br)
        if g > 0:
            out = P.over(P.hexc('#FF8FDC') + (g,), out)
        c = P.glow(a, 0.014, 0.98 * br)
        if c > 0:
            out = P.over(P.hexc('#FFF4FB') + (c,), out)
    _WEB_MEMO[key] = out
    return out


GLYPHS['web'] = (api.OVERLAYS['web'], glyph_web, WEB_PX, OVL_H, OVL_ASC)
# ===== end of the H1 block, part 1 ==========================================================================================


# ---- H2c block (11-11): the `gold` overlay ------------------------------------------------------------------------------------
# hr_design.md §3.0 (the repel's cut mask `gold` 0 / 4 / 3 = the deflect's wash; the clash flashes of CS1 S2 and the ending E2 /
# E5 / E6) and §5.1 (api.OVERLAYS + gold 0xEC17, its opacity steps U+EC38-EC3B: the step loop below gives the 7th overlay exactly
# those). The video's deflect frame (v 215.60, 290.00: ref/hr_repel_5fps.jpg): a white-hot core on a gold field, a bright level
# flare across the middle, the corners a deeper amber. The block is inert until api.py (H1's) lists the overlay.
GOLD_CP = 0xEC17


def glyph_gold(x, y):
    """the gold wash: white-hot at the centre, gold toward the edges, a level flare through the middle; nearly opaque."""
    e = math.hypot(x * 0.8, y)
    col = P.mix(P.hexc('#FFF9E2'), P.hexc('#FFC93C'), P.smooth(0.05, 0.95, e))
    col = P.mix(col, P.hexc('#E08A12'), P.smooth(0.85, 1.45, e) * 0.7)
    flare = P.glow(abs(y), 0.10, 1.0) * (1.0 - 0.35 * P.smooth(0.3, 1.0, abs(x)))
    col = P.mix(col, P.hexc('#FFFFFF'), flare * 0.8)
    return col + (0.93,)


if 'gold' in api.OVERLAYS:
    assert api.OVERLAYS['gold'] == GOLD_CP, 'the gold overlay is U+EC17 (hr_design.md §5.1)'
    _vig = GLYPHS.pop('vig')
    GLYPHS['gold'] = (GOLD_CP, glyph_gold, OVL_PX, OVL_H, OVL_ASC)
    GLYPHS['vig'] = _vig
# ---- end of the H2c block -----------------------------------------------------------------------------------------------------
assert {k: v[0] for k, v in GLYPHS.items() if k != 'vig'} == api.OVERLAYS and GLYPHS['vig'][0] == api.VIG
# F2 (HR-30): each overlay at OVL_STEPS - 1 lower opacities (20 / 40 / 60 / 80 %), U+EC20.. . While her line is up, an
# overlay's fade-in / fade-out is shown as these glyphs re-sent every tick at full title alpha (the title and the subtitle
# share one alpha in the vanilla Gui: a title fade would dim the line, and its end would drop it).
OVL_STEPS = 5
STEP_CP0 = 0xEC20


def _faded(painter, f):
    def paint(x, y):
        r, g, b, a = painter(x, y)
        return r, g, b, a * f
    return paint


for _i, _g in enumerate(api.OVERLAYS):
    for _k in range(1, OVL_STEPS):
        _cp, _pt, _wh, _hh, _asc = GLYPHS[_g]
        GLYPHS[f'{_g}_{_k}'] = (STEP_CP0 + _i * (OVL_STEPS - 1) + _k - 1, _faded(_pt, _k / OVL_STEPS), _wh, _hh, _asc)
assert all(api.FONT_RANGE[0] <= v[0] <= api.FONT_RANGE[1] for v in GLYPHS.values())
assert len({v[0] for v in GLYPHS.values()}) == len(GLYPHS)
LINE_COL = api.LINE_COLOR              # #F2D0E8
LINE_GAP = 2                           # ticks per typing step (two syllables per step, Raiden)
LINE_FADE = 6                          # the last step fades over these ticks after its hold
SKIP_COLS = ('#A8A8B0', '#BEBEC5', '#D3D3D9', '#E9E9EC', '#FFFFFF')     # the prompt brightening in api.SKIP_STEPS steps
assert len(SKIP_COLS) == api.SKIP_STEPS + 1 and SKIP_COLS[0] == api.SKIP_COLOR
WARN_SPLIT = api.WARN_TEXT.index(api.WARN_HL[0])


def glyph(name):
    return chr(GLYPHS[name][0])


def _jstr(s):
    return s.replace('\\', '\\\\').replace('"', '\\"')


def glyph_title(ch):
    """the SNBT title component of a full-screen glyph (string ch, may be a macro placeholder): an empty unstyled root,
    the glyph and the -1 space each naming the kit font, no text shadow"""
    return (f'{{text:"",extra:[{{text:"{ch}",font:"{FONT}",color:"white",shadow_color:0}},'
            f'{{text:"{chr(SP_NEG1)}",font:"{FONT}"}}]}}')


def warn_component():
    """api.WARN_TEXT in white, its word api.WARN_HL in crimson; an empty unstyled root, every part naming its font"""
    a = api.WARN_TEXT[:WARN_SPLIT]
    hl, col = api.WARN_HL
    b = api.WARN_TEXT[WARN_SPLIT + len(hl):]
    return (f'{{text:"",extra:[{{text:"{_jstr(a)}",color:"white",font:"minecraft:default"}},'
            f'{{text:"{_jstr(hl)}",color:"{col}",bold:true,font:"minecraft:default"}},'
            f'{{text:"{_jstr(b)}",color:"white",font:"minecraft:default"}}]}}')


def skip_component(s):
    """the intro's actionbar prompt at brightness step s: api.SKIP_TEXT brightening, the hint with the jump key
    (api.skip_hint_c) grey"""
    return (f'{{text:"",extra:[{{text:"{_jstr(api.SKIP_TEXT)}",color:"{SKIP_COLS[s]}",font:"minecraft:default"}},'
            f'{api.skip_hint_c(api.SKIP_COLOR, "minecraft:default")}]}}')


def paint_glyph(fn, w, h, ss=3):
    """screen-proportion painter: x and y both -1..1 over the w x h texture"""
    px = bytearray()
    for j in range(h):
        for i in range(w):
            ar = ag = ab = aa = 0.0
            for sj in range(ss):
                y = 1 - 2 * (j + (sj + 0.5) / ss) / h
                for si in range(ss):
                    x = -1 + 2 * (i + (si + 0.5) / ss) / w
                    r, g, b, a = fn(x, y)
                    ar, ag, ab, aa = ar + r * a, ag + g * a, ab + b * a, aa + a
            al = aa / (ss * ss)
            if aa <= 0 or al < 0.004:
                px += b'\x00\x00\x00\x00'
            else:
                px += bytes((round(255 * P.clamp01(ar / aa)), round(255 * P.clamp01(ag / aa)),
                             round(255 * P.clamp01(ab / aa)), round(255 * P.clamp01(al))))
    return px


def font_used_elsewhere(rp, own):
    used = {}
    assets = Path(rp) / 'assets'
    if not assets.exists():
        return used
    for f in sorted(assets.glob('*/font/*.json')):
        if f.resolve() == Path(own).resolve():
            continue
        data = json.loads(f.read_text(encoding='utf-8'))
        for p in data.get('providers', []):
            for row in p.get('chars', []):
                for ch in row:
                    used[ord(ch)] = f'{f.parts[-3]}:{f.stem}'
            for ch in p.get('advances', {}):
                used[ord(ch)] = f'{f.parts[-3]}:{f.stem}'
    return used


def font_json():
    providers = [{'type': 'bitmap', 'file': f'rlk:font/{FONT_NAME}/{name}.png', 'ascent': asc, 'height': hgt,
                  'chars': [chr(cp)]} for name, (cp, _p, _wh, hgt, asc) in GLYPHS.items()]
    providers.append({'type': 'space', 'advances': {chr(SP_NEG1): -1}})
    # every char the kit does not draw falls back to the default font (a component that inherits this font by mistake
    # still shows its text)
    providers.append({'type': 'reference', 'id': 'minecraft:default'})
    return {'providers': providers}


def build_font(rp):
    rp = Path(rp)
    tex = rp / f'assets/rlk/textures/font/{FONT_NAME}'
    font_path = rp / f'assets/rlk/font/{FONT_NAME}.json'
    ours = [g[0] for g in GLYPHS.values()] + [SP_NEG1]
    assert all(CP_LO <= c <= CP_HI for c in ours) and len(set(ours)) == len(ours)
    clash = font_used_elsewhere(rp, font_path)
    hit = [c for c in ours if c in clash]
    if hit:
        raise SystemExit(f'{FONT} glyphs collide with ' + ', '.join(f'U+{c:04X} ({clash[c]})' for c in hit))
    tex.mkdir(parents=True, exist_ok=True)
    for old in tex.glob('*'):
        if old.stem not in GLYPHS or old.suffix != '.png':
            old.unlink()
    for name, (cp, painter, (w, h), _height, _ascent) in GLYPHS.items():
        raw = paint_glyph(painter, w, h)
        rows = b''.join(b'\x00' + bytes(raw[y * w * 4:(y + 1) * w * 4]) for y in range(h))
        data = png_bytes(w, h, rows)
        p = tex / f'{name}.png'
        if not p.exists() or p.read_bytes() != data:
            p.write_bytes(data)
    text = json.dumps(font_json(), ensure_ascii=False, indent=1) + '\n'
    font_path.parent.mkdir(parents=True, exist_ok=True)
    if not font_path.exists() or font_path.read_text(encoding='utf-8') != text:
        font_path.write_text(text, encoding='utf-8')
    return len(GLYPHS)


def build_resourcepack(rp):
    rp = Path(rp)
    px = atlas_px()
    for stem, ((w, h), _b, _f, _s) in TEXTURES.items():
        assert w <= 256 and h <= 256 and w % 16 == 0 and h % 16 == 0, (stem, w, h)
        assert re.fullmatch(r'[a-z0-9_]+', stem), stem
    s1 = rift_models_present(rp)
    n_glyphs = build_font(rp)
    root = rp / 'assets/rlk'
    tex_dir = root / f'textures/{TEXDIR}'
    dirs = {tex_dir: (TEXTURES, '.png'), root / f'models/item/{TEXDIR}': (MODELS, '.json'),
            root / f'items/{TEXDIR}': (ALL_KINDS, '.json')}
    for d, (keep, suf) in dirs.items():
        d.mkdir(parents=True, exist_ok=True)
        for old in d.glob('*'):
            if old.stem not in keep or old.suffix != suf:
                old.unlink()
    for stem in TEXTURES:
        w, h, raw = render(stem)
        data = png_bytes(w, h, raw)
        p = tex_dir / f'{stem}.png'
        if not p.exists() or p.read_bytes() != data:
            p.write_bytes(data)

    def put(p, obj):
        text = json.dumps(obj, separators=(',', ':')) + '\n'
        if not p.exists() or p.read_text(encoding='utf-8') != text:
            p.write_text(text, encoding='utf-8')
    for name, model in MODELS.items():
        put(root / f'models/item/{TEXDIR}' / f'{name}.json', model)
    for kind in KINDS:
        put(root / f'items/{TEXDIR}' / f'{kind}.json', item_json(kind))
    for kind, name in RIFT.items():
        put(root / f'items/{TEXDIR}' / f'{kind}.json', item_json(kind, RIFT_MODEL + name) if s1 else item_json(RIFT_FALLBACK))
    atlaspath = rp / 'assets/minecraft/atlases/items.json'
    atlas = json.loads(atlaspath.read_text(encoding='utf-8')) if atlaspath.exists() else {'sources': []}
    atlas['sources'] = [s for s in atlas['sources'] if not str(s.get('resource', '')).startswith(NS_TEX)
                        or s['resource'][len(NS_TEX):] in TEXTURES]
    have = {s.get('sprite', s.get('resource')) for s in atlas['sources']}
    for stem in TEXTURES:
        if NS_TEX + stem not in have:
            atlas['sources'].append({'type': 'minecraft:single', 'resource': NS_TEX + stem})
    text = json.dumps(atlas, indent=2) + '\n'
    if not atlaspath.exists() or atlaspath.read_text(encoding='utf-8') != text:
        atlaspath.parent.mkdir(parents=True, exist_ok=True)
        atlaspath.write_text(text, encoding='utf-8')
    return len(TEXTURES), px, n_glyphs, s1


# ----------------------------------------------------------------------------- call builders


def num(v, nd=4):
    if isinstance(v, int):
        return str(v)
    s = f'{v:.{nd}f}'.rstrip('0').rstrip('.')
    return s if s not in ('-0', '') else '0'


def _f(v):
    """a float field; a str is a macro placeholder such as '$(r)' (written as is)"""
    return v if isinstance(v, str) else num(float(v))


def _i(v):
    return v if isinstance(v, str) else str(int(v))


def vec(v):
    if isinstance(v, (int, float, str)):
        v = (v, v, v)
    return ','.join(_f(x) + 'f' for x in v)


# pool -> (index, tag): fx (CAP_FX), ambient (CAP_AMB), afterimage (CAP_AI)
POOLS = {'fx': (0, f'{TAG}_c'), 'am': (1, f'{TAG}_a'), 'ai': (2, f'{TAG}_i')}
CAPS = {'fx': CAP_FX, 'am': CAP_AMB, 'ai': CAP_AI}
POOL_FP = {'fx': '#n', 'am': '#na', 'ai': '#ni'}


def new_model(sel, kind):
    """The command that gives the cards `sel` another picture. Through the item slot and not by `data modify`: every NBT edit of a display
    makes the client start its interpolation again from where it stands, over its full length, so a card that was still growing or gliding
    slowed down each time its picture or its colour changed (12-22f)."""
    return (f'item modify entity {sel} contents {{type:"minecraft:set_components",components:{{"minecraft:item_model":"{NS_TEX}{kind}"}}}}')


def card(kind, pos='~ ~ ~', rot='~ ~', bb='fixed', roll=0, spin=0, s0=0.0, s1=1.0, move=(0, 0, 0), life=8, fade=0,
         col=WHITE, dly=0, dur=0, hit=-1, col2=-1, off=None, pool='fx'):
    """The function line that spawns one card (fx/card, or fx/cardx when an extended option is used): pos / rot of the
    card (relative to the executor; rot may be absolute), billboard, roll (left_rotation about local z), spin over the
    main interpolation, s0 -> s1 (float or (x, y, z)), off (static start translation) + move (its end translation: off
    + move), life / fade ticks, col tint, dly hidden ticks, dur main-interpolation ticks (0 = to the fade), hit / col2 the
    second tint, pool 'fx' / 'am' (ambient) / 'ai' (afterimage). Any value may be a macro placeholder such as '$(r)'
    (kind too: F2, the crescent frames' flat / face kinds chosen at run time)."""
    assert kind in ALL_KINDS or re.fullmatch(r'\$\(\w+\)', kind), kind
    assert bb in ('fixed', 'center', 'vertical', 'horizontal'), bb
    assert pool in POOLS, pool
    if kind in KINDS and KINDS[kind][0] == 'face':
        # its z scale stretches nothing, but it turns the light the layers were built for (a covector: divided by the scales): as y
        s0, s1 = ((v[0], v[1], v[1]) if isinstance(v, tuple) else v for v in (s0, s1))
    if all(isinstance(v, int) for v in (life, fade, dur)) and dur > life - fade - 1:
        life = dur + fade + 1              # the main interpolation always completes before the fade starts
    uni = (int, float, str)
    simple = (isinstance(s0, uni) and isinstance(s1, uni) and not dly and not dur and hit == -1 and off is None
              and pool == 'fx')
    if off is not None and all(isinstance(x, (int, float)) for x in tuple(off) + tuple(move)):
        end = tuple(a + b for a, b in zip(off, move))
    else:
        end = tuple(move)
    mv = vec(end)
    if simple:
        return (f'function {FN}card {{kind:"{kind}",pos:"{pos}",rot:"{rot}",bb:"{bb}",roll:{_i(roll)},'
                f'spin:{_i(spin)},s0:{_f(s0)},s1:{_f(s1)},move:"{mv}",life:{_i(life)},'
                f'fade:{_i(fade)},col:{_i(col)}}}')
    pl, tg = POOLS[pool]
    return (f'function {FN}cardx {{kind:"{kind}",pos:"{pos}",rot:"{rot}",bb:"{bb}",roll:{_i(roll)},'
            f'spin:{_i(spin)},s0:"{vec(s0)}",s1:"{vec(s1)}",off:"{vec(off if off is not None else (0, 0, 0))}",'
            f'move:"{mv}",life:{_i(life)},fade:{_i(fade)},col:{_i(col)},dly:{_i(dly)},dur:{_i(dur)},hit:{_i(hit)},'
            f'col2:{_i(col2)},pl:{pl},tg:"{tg}"}}')


# ----------------------------------------------------------------------------- particles (vanilla; 26.3 ids)


def colour_list(c):
    if isinstance(c, int):
        c = ((c >> 16 & 255) / 255, (c >> 8 & 255) / 255, (c & 255) / 255)
    return '[' + ','.join(num(float(x), 3) + 'f' for x in c) + ']'


def _d(v):
    return v if isinstance(v, str) else num(float(v), 3)


def part(name, pos='~ ~ ~', delta=(0, 0, 0), speed=0.0, n=1):
    d = ' '.join(_d(v) for v in delta)
    return f'particle minecraft:{name} {pos} {d} {num(float(speed), 3)} {_i(n)} force @a[tag=player]'


DUST_MAX = 0.8                         # 12-22f: a bigger grain is an 8 x 8 px square of 0.3 b: a cluster of them read as broken pixels


def dust(c, scale=1.0, pos='~ ~ ~', delta=(0, 0, 0), n=1, speed=0.0):
    return part(f'dust{{color:{colour_list(c)},scale:{num(min(float(scale), DUST_MAX), 2)}}}', pos, delta, speed, n)


def blockp(block, pos='~ ~ ~', delta=(0, 0, 0), speed=0.0, n=1):
    return part(f'block{{block_state:"minecraft:{block}"}}', pos, delta, speed, n)


def c_parts(c, pos='~ ~ ~', delta=(0.3, 0.3, 0.3), n=8):
    """the colour's particle signature: dust of colour c + electric sparks (12-22f: for yellow and white too. In a fight no preset makes
    end rods or snowflakes any more: they hang in the air for three seconds after the light they belong to, as white squares over
    the next pattern; a spark is gone with it)"""
    return [dust(DUSTC[c], 1.1, pos, delta, n), part('electric_spark', pos, delta, 0.05, max(1, n // 3))]


# ----------------------------------------------------------------------------- sound recipes (api.KIT_SOUND_RECIPES)
SOUNDS = dict(api.KIT_SOUND_RECIPES)
assert tuple(SOUNDS) == tuple(api.KIT_SOUNDS)


def sound_line(event, vol, pitch):
    return L.sound(event, vol, pitch)


# ----------------------------------------------------------------------------- presets (api.KIT_PRESETS)
# name -> (doc, args, fn, conv, split_c, pre, pool). A preset with arguments is a public macro p/<name> that turns its
# arguments into storage rlk:hr fx.pa (conv: [(key, src, scale or None (int x 1), add, frac)], src = a macro arg or a
# '#score' of hrFx) and runs p/e/<name>[_<c>] with that storage; pre = lines run before the conv (floor clamps).
PRESETS = {}
PA = f'{STO} fx.pa'
AMBIENT = ('ambient_p1', 'ambient_p2', 'petals_drift', 'petals_wind', 'petals_heart', 'motes_warm', 'leaves_dark',
           'leaves_swirl')
PTCL = ('ev_trail', 'ev_petals', 'ev_leave', 'ev_beam', 'ev_wind', 'ev_palm', 'ev_take', 'ambient_p2',
        'dash_petals')


def preset(name, doc, conv=(), split_c=False, pre=()):
    args = api.KIT_PRESETS[name]

    def deco(f):
        PRESETS[name] = (doc, list(args), f, list(conv), split_c, list(pre))
        return f
    return deco


def ang(deg):
    return num(float(deg), 2)


def radial(n, start=0.0):
    return [start + 360.0 * k / n for k in range(n)]


def xz(r, yaw):
    """^x ^z offsets of the point at radius r, yaw degrees to the executor's right"""
    return -r * math.sin(math.radians(yaw)), r * math.cos(math.radians(yaw))


def fly(kind, yaw, el, dist, h=0.0, s0=0.5, s1=1.0, life=8, fade=3, col=WHITE, dly=0, roll=0, dur=0, pos=None, spin=0,
        pool='fx', bb='fixed'):
    """the fg radial trick: a fixed face card whose local +y points out along (yaw, elevation) flies dist outward
    (el 0..90: the game clamps an entity's pitch to [-90, 90])."""
    assert 0 <= el <= 90, (kind, el)
    return card(kind, pos or f'~ ~{num(h, 2)} ~', f'~{ang(yaw)} {ang(90 - el)}', roll=roll, s0=s0, s1=s1,
                move=(0, dist if isinstance(dist, str) else round(dist, 2), 0), life=life, fade=fade, col=col, dly=dly,
                dur=dur, spin=spin, pool=pool, bb=bb)


def drift(yaw, el, h=0.0, s0=0.5, s1=0.9, life=11, fade=6, dur=5, col=WHITE, dly=0, roll=0, flat=0.7):
    """12-22f: a puff that really travels: a soft card turned to the camera, sent out along (yaw, elevation) through the WORLD by #out
    tenths of a block (outward()): 7 tenths of the way in the first dur ticks, the rest over its last fade ticks (fx/e/out: a teleport
    the client glides). fly() cannot do that with a card turned to the camera: its translation is in the camera's own frame, so the
    dust of every landing climbed up the screen. It swells from s0 to s1 (flat: its height against its width) all its life and does not
    shrink: it dissolves, the frames puff_1 .. 3 (fx/e/age_out)."""
    return card('puff_0', f'~ ~{num(h, 2)} ~', f'~{ang(yaw)} {ang(-el)}', bb='center', roll=roll, s0=(s0, round(flat * s0, 3)),
                s1=(s1, round(flat * s1, 3)), life=life, fade=fade, dur=dur, col=col, dly=dly)


SPREAD = dict(life=8, dur=7)             # 12-22f: a shock ring spreads to its last tick and is gone there (it ran back to its middle over its last ticks)
PUFF_AT = {1: 7, 2: 5, 3: 3}              # puff frame -> the ticks it still has to live when it shows
assert set(PUFF_AT) == set(range(1, P.PUFF_N))


def outward(cards, r, *scale):
    """The cards of drift() going out r tenths (a number or '$(..)' of a macro argument), times scale = (a, b): a / b."""
    assert all(f'#c{v}' in FAKE for v in scale), scale
    set_ = f'scoreboard players set #out {OBJ} {_i(r)}'
    return [mac(set_) if isinstance(r, str) else set_, *[f'scoreboard players operation #out {OBJ} {op}= #c{v} {OBJ}' for op, v in zip('*/', scale)],
            *cards, f'scoreboard players set #out {OBJ} 0']


def inward(kind, yaw, r, h, dist, s0=0.5, s1=0.3, life=10, fade=3, col=WHITE, dly=0, dur=0):
    """a fixed face card at radius r (bearing yaw, height h) flying dist toward the centre"""
    x, z = xz(r, yaw)
    return card(kind, f'^{num(x, 3)} ^{num(h, 2)} ^{num(z, 3)}', f'~{ang(yaw + 180)} 90', s0=s0, s1=s1,
                move=(0, round(dist, 2), 0), life=life, fade=fade, col=col, dly=dly, dur=dur)


def mac(line):
    return '$' + line


RND = random.Random
DUST_GROUND = rgb('#E9DFD0')           # the arena's dry grass and soil in the air: a little lighter than the straw it rises from
# 12-22f: cards that lie in one plane at one place (a glow and its core, a star in its sphere) had the same depth: which one won was up to
# the rounding of every pixel. The inner one now stands this much nearer the camera (display +z of a card that is turned to it).
NEAR, NEARER = (0, 0, 0.03), (0, 0, 0.06)

# --- the floor clamp of the crescents ----------------------------------------------------------------------------------
# fx/e/hgt: #h = the executor's height over the floor (hundredths; storage fx.fl = floor y x 100, the arena's by default)
# and #pt = the executor's pitch (degrees, Minecraft: + down). The crescents: LOW[ip * 36 + ir] = the lowest point of
# the arc (bearings +-80 deg from the aim, unit radius) below the pivot, per mille, for the pitch cell ip (centre
# -90 + 10 ip, Minecraft pitch) and roll cell ir (centre -180 + 10 ir), the max over the cell; the reach is clamped to
# 100 (h - 10 + lift) / LOW (tenths) so no frame reaches below the floor.
ARC_BEAR = 80.0
ARC_LIFT = 100                         # hundredths: a low crescent rises up to 1 b before it shrinks


def arc_low(p, ro):
    pr, rr = math.radians(p), math.radians(ro)
    A = math.sin(rr) * math.cos(pr)            # the y component of the card's a axis (rolled about the aim)
    B = -math.sin(pr)                          # the aim's y component (Minecraft pitch: down = positive)
    lo = 0.0
    for k in range(0, 161):
        phi = math.radians(90 - ARC_BEAR + k * (2 * ARC_BEAR) / 160)
        lo = min(lo, A * math.cos(phi) + B * math.sin(phi))
    return -lo


def _low_table():
    out = []
    for ip in range(19):
        for ir in range(36):
            pc, rc = -90 + 10 * ip, -180 + 10 * ir
            m = 0.0
            for dp in range(-5, 6):
                for dr in range(-5, 6):
                    m = max(m, arc_low(max(-90, min(90, pc + dp)), rc + dr))
            out.append(int(math.ceil(m * 1000)))
    return out


LOW = _low_table()
SIN = [round(1000 * math.sin(math.radians(d))) for d in range(91)]
# F2 (HR-12): a slanted crescent (|roll| 20..160) stands across the aim on the face kinds qi_arcf_<k> and is rolled in that
# plane (the screen plane of a viewer on the aim): its point at bearing t from the bulge sits cos(t + roll) x cos(pitch) of
# the radius above the pivot. LOWF = the lowest point per mille for the face mode, the cells as LOW (the max over the cell).
FACE_ROLL = (20, 160)


def arc_low_face(p, ro):
    pr = math.radians(p)
    return -min(0.0, min(math.cos(math.radians(-ARC_BEAR + k * (2 * ARC_BEAR) / 160 + ro)) * math.cos(pr)
                         for k in range(0, 161)))


def _lowf_table():
    out = []
    for ip in range(19):
        for ir in range(36):
            pc, rc = -90 + 10 * ip, -180 + 10 * ir
            m = 0.0
            for dp in range(-5, 6):
                for dr in range(-5, 6):
                    m = max(m, arc_low_face(max(-90, min(90, pc + dp)), rc + dr))
            out.append(int(math.ceil(m * 1000)))
    return out


LOWF = _lowf_table()
# the crescents' pitch arg is an elevation (+ up): #p = - pitch (Minecraft) for the clamp, storage pa.p the card pitch;
# #fm 1 = the face mode (|roll| in FACE_ROLL), its four frame kinds in storage pa.k0 .. k3; F2 round 1 (V2R-01): then
# fx/e/rollv puts the burst point (#bx #by #bz, the card frame) on the crescent's rim in either mode
ARC_CLAMP = [f'$data modify storage {PA}.yaw set value $(yaw)', f'$data modify storage {PA}.roll set value $(roll)',
             '$scoreboard players set #r hrFx $(r)', '$scoreboard players set #p hrFx $(pitch)',
             'scoreboard players operation #p hrFx *= #cm1 hrFx', '$scoreboard players set #o hrFx $(roll)',
             f'execute store result storage {PA}.p int 1 run scoreboard players get #p hrFx',
             'scoreboard players set #fm hrFx 0',
             f'execute if score #o hrFx matches {FACE_ROLL[0]}..{FACE_ROLL[1]} run scoreboard players set #fm hrFx 1',
             f'execute if score #o hrFx matches -{FACE_ROLL[1]}..-{FACE_ROLL[0]} run scoreboard players set #fm hrFx 1',
             *[f'data modify storage {PA}.k{k} set value "qi_arc_{k}"' for k in range(4)],
             *[f'execute if score #fm hrFx matches 1 run data modify storage {PA}.k{k} set value "qi_arcf_{k}"' for k in range(4)],
             f'function {FN}e/clamp_arc', f'function {FN}e/rollv']
# bx / by / bz: the burst on the rim (0.8 of the reach: #r tenths x per mille x 0.00008 = 0.08 r x the unit vector)
QI_CONV = (('s', '#r', 0.1), ('s9', '#r', 0.09), ('pd', '#r', 0.025), ('ly', '#ly', 0.01), ('bx', '#bx', 0.00008),
           ('by', '#by', 0.00008), ('bz', '#bz', 0.00008))
ARC_LIFE = (2, 2, 2, 8)


def qi_frames(c, pos, rot, roll, s0, s1, flip=False, life=ARC_LIFE, fade_last=6, kinds=None):
    """the four crescent sweep frames (1 t apart; the last fades), tinted for colour c (kinds: the four frame kinds, default
    the flat qi_arc_<k>; F2: macro placeholders when the flat / face kind is chosen at run time)"""
    out = []
    for k in range(4):
        fr = 3 - k if flip else k
        kd = kinds[fr] if kinds else f'qi_arc_{fr}'
        out.append(mac(card(kd, pos, rot, roll=roll, s0=s0, s1=s1, life=life[k], fade=fade_last if k == 3 else 0,
                            dly=k, dur=2, col=QTINT[c], hit=k + 3 if k == 3 else -1, col2=QFADE[c] if k == 3 else -1,
                            off=(.012 * k,) * 3)))     # (12-22g: two frames overlap for a tick: in one plane they flickered through each other)
    return out


# --- sword-qi ---------------------------------------------------------------------------------------------------------------
@preset('qi_arc', 'A sword-qi crescent of reach {r} (tenths) about the executor (S3: the body + 1.0, rotated as the body; S4: '
        'the cut spot + h, rotated as the player; S2b: at her): {yaw} / {pitch} the aim\'s offsets from the executor rotation '
        '(yaw + = right, pitch + = up), {roll} the blade: |roll| < 20 (or > 160) a flat crescent rolled about the aim; '
        '|roll| 20..160 (a slanted slash) the crescent stands across the aim, rolled by roll in that plane (the screen plane of '
        'a viewer behind the target: F2, HR-12), centred on the executor. Four sweep frames '
        '1 t apart (the last fades over 6 t): the lilac body, the white-pink cutting rim; c tints it (1 lilac .. 5 white). '
        'A crescent that would reach below the floor rises up to 1 b, then shrinks (fx/e/clamp_arc): no frame below the floor.',
        conv=QI_CONV, split_c=True, pre=ARC_CLAMP)
def _p_qi_arc(c):
    # a uniform scale: the flat frame (x-z) and the face frame (x-y) take the same (s, s, s)
    out = qi_frames(c, '^ ^$(ly) ^', '~$(yaw) ~$(p)', '$(roll)', ('$(s9)', '$(s9)', '$(s9)'), ('$(s)', '$(s)', '$(s)'),
                    kinds=[f'$(k{k})' for k in range(4)])
    # the burst on the rim in the card frame: flat 0.8 r along the aim, face 0.8 r up the rolled screen-plane axis (V2R-01)
    front = 'positioned ^ ^$(ly) ^ rotated ~$(yaw) ~$(p) positioned ^$(bx) ^$(by) ^$(bz)'
    out += [mac(f'execute {front} run ' + l) for l in c_parts(c, '~ ~ ~', ('$(pd)', 0.2, '$(pd)'), 12)]
    return out


@preset('qi_ring', 'A flat sword-qi ring of radius {r} (tenths) about the executor (S3: the body + 0.8 / 1.55; S4: the cut '
        'spot + 0.8 / 0.1; the vanish: the body + 0.8), horizontal: the lilac ring spreading and turning, a white-pink rim ring '
        'behind it, particles round its edge; c tints it.',
        conv=(('s', 'r', 0.1), ('s3', 'r', 0.035), ('s5', 'r', 0.05), ('sr', 'r', 0.108), ('pd', 'r', 0.055)), split_c=True)
def _p_qi_ring(c):
    return [mac(card('qi_ring_0', '^ ^ ^', '~ 0', spin=150, s0=('$(s3)', 1, '$(s3)'), s1=('$(s)', 1, '$(s)'), **SPREAD, col=QTINT[c])),
            mac(card('qi_ring_1', '^ ^0.05 ^', '~45 0', spin=-130, s0=('$(s5)', 1, '$(s5)'), s1=('$(sr)', 1, '$(sr)'), **SPREAD, col=QTINT[c]))] + \
        [mac(l) for l in c_parts(c, '~ ~0.1 ~', ('$(pd)', 0.05, '$(pd)'), 16)]


@preset('qi_band', 'A broad sword-qi band of length {len} (tenths) across the aim, centred on the executor (S4 A8.2: the cut spot '
        '+ 0.3, rotated as the player; S2b CS4 E1b: her + 1.1 facing the player): an upright sheet whose long axis runs to the '
        'aim\'s left and right, rising by {pitch} degrees toward its right end, {roll} leaning its top forward; {yaw} turns '
        'the aim. It sweeps {sw} (tenths; F2, HR-32: A8.2 25, CS4 E1b her distance + 1 b) forward along the aim over 6 t (its '
        'leading streak 4 % further) and fades (lilac, the white-pink upper rim). '
        'Near the floor it rises (fx/e/clamp_band) so no part of it reaches below the floor; under a lean the sweep stays '
        'level.',
        conv=(('l', 'len', 0.1), ('hy', 'len', 0.06), ('q', 'len', 0.025), ('mq', 'len', -0.025), ('ly', '#ly', 0.01),
              ('my', '#my', 0.01), ('mz', '#mz', 0.01), ('ny', '#ny', 0.01), ('nz', '#nz', 0.01)),
        pre=['$scoreboard players set #a hrFx $(pitch)', 'scoreboard players operation #a hrFx *= #cm1 hrFx',
             f'execute store result storage {PA}.tl int 1 run scoreboard players get #a hrFx',
             f'$data modify storage {PA}.yaw set value $(yaw)', f'$data modify storage {PA}.roll set value $(roll)',
             '$scoreboard players set #l hrFx $(len)', '$scoreboard players set #p hrFx $(pitch)',
             '$scoreboard players set #o hrFx $(roll)', '$scoreboard players set #sw hrFx $(sw)',
             'execute if score #sw hrFx matches ..-1 run scoreboard players set #sw hrFx 0', f'function {FN}e/clamp_band'])
def _p_qi_band():
    return [mac(card('qi_band_0', '^ ^$(ly) ^', '~$(yaw) $(roll)', roll='$(tl)', s0=('$(l)', '$(hy)', 1),
                     s1=('$(l)', '$(hy)', 1), off=(0, 0, 0), move=(0, '$(my)', '$(mz)'), life=10, fade=4, dur=6)),
            mac(card('qi_band_1', '^ ^$(ly) ^', '~$(yaw) $(roll)', roll='$(tl)', s0=('$(l)', '$(hy)', 1),
                     s1=('$(l)', '$(hy)', 1), off=(0, 0, 0), move=(0, '$(ny)', '$(nz)'), life=6, fade=3, dur=4)),
            mac('execute rotated ~$(yaw) 0 run ' + dust(DUSTC[1], 1.1, '^$(q) ^$(ly) ^1', (0.3, 0.3, 0.3), 8)),
            mac('execute rotated ~$(yaw) 0 run ' + dust(DUSTC[1], 1.1, '^$(mq) ^$(ly) ^1', (0.3, 0.3, 0.3), 8)),
            mac('execute rotated ~$(yaw) 0 run ' + part('electric_spark', '^ ^$(ly) ^1.2', (0.5, 0.3, 0.5), 0.05, 4))]


@preset('qi_x', 'The X of two crossed sword-qi slashes of reach {r} (tenths) lying flat at the executor (S4 A8.5: the cut spot + '
        '0.1, rotated as the player: a hit effect at the contact tick, never shown before it): two flattened crescents at '
        '+-45 deg crossing on the executor, lilac.',
        conv=(('s', 'r', 0.1), ('s9', 'r', 0.085), ('sb', 'r', 0.045), ('o', 'r', -0.022), ('pd', 'r', 0.04)))
def _p_qi_x():
    out = []
    for k, y in enumerate((45, -45)):
        out.append(mac(card('qi_arc_3', '^ ^ ^', f'~{y} 0', s0=('$(s9)', 1, '$(sb)'), s1=('$(s)', 1, '$(sb)'),
                            off=(0, 0, '$(o)'), move=(0, 0, '$(o)'), life=10, fade=5, dly=k, dur=2, col=WHITE, hit=6,
                            col2=QFADE[1])))
    return out + [mac(dust(DUSTC[1], 1.2, '~ ~0.2 ~', ('$(pd)', 0.05, '$(pd)'), 20)),
                  part('electric_spark', '~ ~0.3 ~', (0.8, 0.1, 0.8), 0.05, 6)]


@preset('qi_dome', 'A8.7 the spin dome of radius {r} (tenths) at the executor (S4: the cut spot on the floor): the white-pink rim '
        'ring at waist height (+0.9 b) turning out, and a translucent lilac dome that expands from the floor to radius r, '
        'turns into a thin white outline and fades.',
        conv=(('s', 'r', 0.1), ('s4', 'r', 0.04), ('s5', 'r', 0.05), ('pd', 'r', 0.05), ('ph', 'r', 0.05)))
def _p_qi_dome():
    return [mac(card('qi_ring_1', '^ ^0.9 ^', '~ 0', spin=140, s0=('$(s4)', 1, '$(s4)'), s1=('$(s)', 1, '$(s)'), **SPREAD)),
            mac(card('qi_dome', '~ ~ ~', bb='vertical', s0=('$(s5)', '$(s5)', 1), s1=('$(s)', '$(s)', 1), life=12, fade=4,
                     dur=5, hit=6, col2=PINKW)),
            mac(dust(DUSTC[5], 1.0, '~ ~$(ph) ~', ('$(pd)', '$(ph)', '$(pd)'), 20)),
            part('electric_spark', '~ ~1 ~', (1.2, 0.8, 1.2), 0.1, 10)]


@preset('qi_vert', 'A vertical sword-qi crescent of height {h} (tenths) standing on the executor (S3 A3: the body + 0.15, '
        'ahead; S4 A8.8: beside the cut spot on the floor, rotated as the player): F2 (HR-12) the crescent stands ACROSS the '
        'aim (yaw 0 = the plane perpendicular to the executor\'s facing, its arc bulging to the executor\'s right; 180 = to its '
        'left; {yaw} turns the plane), from the executor up to h, the sweep rising (four frames), and a thin glowing upright '
        'line at its foot facing the viewer; c tints it (A8.8: 2 magenta). Level: the executor\'s pitch is ignored.',
        conv=(('hh', 'h', 0.0616), ('s', 'h', 0.0625), ('s9', 'h', 0.055), ('hl', 'h', 0.1), ('pd', 'h', 0.05)), split_c=True,
        pre=['$scoreboard players set #a hrFx $(yaw)', 'scoreboard players add #a hrFx 90',
             f'execute store result storage {PA}.yw int 1 run scoreboard players get #a hrFx'])
def _p_qi_vert(c):
    out = qi_frames(c, '^ ^$(hh) ^', '~$(yw) 0', -90, ('$(s9)', 1, '$(s9)'), ('$(s)', 1, '$(s)'))
    out.append(mac(card('col_face', '~ ~ ~', bb='vertical', s0=(2.0, '$(hl)', 2.0), s1=(3.2, '$(hl)', 3.2), life=6, fade=3,
                        dur=2, col=TINT[c] if c != 1 else LILAC_PALE)))
    out += [mac('execute rotated ~$(yw) 0 run ' + l) for l in c_parts(c, '^ ^$(hh) ^0.6', (0.15, '$(pd)', 0.15), 14)]
    return out


@preset('qi_fan', 'A rising vertical fan of sword-qi of height {h} (tenths) centred on the executor (S3 A1: h 16 at the body + 1.1, '
        '1.2 b ahead; cosmetic): F2 (HR-12) the four sweep frames stand ACROSS the executor\'s facing (the plane perpendicular to it), '
        'bulging to its left (the right of a viewer facing it), rising; c tints it (A1: 2). Level.',
        conv=(('s', 'h', 0.0625), ('s9', 'h', 0.055), ('pd', 'h', 0.04)), split_c=True)
def _p_qi_fan(c):
    out = qi_frames(c, '^ ^ ^', '~-90 0', -90, ('$(s9)', 1, '$(s9)'), ('$(s)', 1, '$(s)'), life=(2, 2, 2, 6), fade_last=4)
    out += [mac(l) for l in c_parts(c, '^ ^ ^0.5', ('$(pd)', '$(pd)', 0.1), 10)]
    return out


@preset('qi_wedge', 'A sword-qi wedge of length {r} (tenths) from the executor (S3 A3 h5: the body + 1.0; S4 A7: the body + '
        '0.85), {roll} degrees: F2 (HR-12) |roll| 20..160 = the wedge stands across the facing, its point up and rolled by roll '
        'in that plane (the rising diagonal a viewer behind the target sees broadside); else it lies along the facing, rolled '
        'about it: a lilac spearhead widening behind its point, white edges; particles at the point. Level.',
        conv=(('s', 'r', 0.1), ('s6', 'r', 0.06), ('pd', 'r', 0.03), ('bx', '#bx', 0.0001), ('by', '#by', 0.0001),
              ('bz', '#bz', 0.0001)),
        pre=[f'$data modify storage {PA}.roll set value $(roll)', '$scoreboard players set #o hrFx $(roll)',
             '$scoreboard players set #r hrFx $(r)', 'scoreboard players set #fm hrFx 0',
             f'execute if score #o hrFx matches {FACE_ROLL[0]}..{FACE_ROLL[1]} run scoreboard players set #fm hrFx 1',
             f'execute if score #o hrFx matches -{FACE_ROLL[1]}..-{FACE_ROLL[0]} run scoreboard players set #fm hrFx 1',
             f'data modify storage {PA}.kw set value "qi_wedge"',
             f'execute if score #fm hrFx matches 1 run data modify storage {PA}.kw set value "qi_wedgef"',
             f'function {FN}e/rollv'])
def _p_qi_wedge():
    # the particles at the point in the card frame: flat r along the facing, face r up the rolled axis (V2R-01)
    pt = '^$(bx) ^$(by) ^$(bz)'
    return [mac(card('$(kw)', '^ ^ ^', '~ 0', roll='$(roll)', s0=('$(s6)', '$(s6)', '$(s6)'), s1=('$(s)', '$(s)', '$(s)'), life=8,
                     fade=4, dur=2, hit=5, col2=QFADE[1])),
            mac(dust(DUSTC[1], 1.2, pt, ('$(pd)', '$(pd)', '$(pd)'), 10)),
            mac(part('electric_spark', pt, (0.2, 0.2, 0.2), 0.05, 4))]


@preset('qi_ribbon', 'A4 the sword-qi ribbon wrapping round her (S3: the body + 1.0): three lilac ribbon strips tilted at '
        'different angles turning round her (one fading), lilac motes swirling.')
def _p_qi_ribbon():
    out = []
    for k, (y, p, ro, sp, kd) in enumerate(((0, -18, 25, 170, 'qi_ribbon_0'), (120, 14, -30, -160, 'qi_ribbon_1'),
                                           (240, -6, 12, 150, 'qi_ribbon_0'))):
        out.append(card(kd, '^ ^ ^', f'~{y} {p}', roll=ro, spin=sp, s0=1.2, s1=1.5, life=9, fade=4, dly=k, dur=5))
    return out + [dust(DUSTC[1], 1.0, '~ ~ ~', (0.9, 0.7, 0.9), 16), part('electric_spark', '~ ~ ~', (0.7, 0.6, 0.7), 0.05, 5)]


QLINE_CLAMP = [f'function {FN}e/hgt', '$scoreboard players set #r hrFx $(len)', f'function {FN}e/clamp_line']
QLINE_LOW = 32                         # F2: hundredths; the qi_line glow is 0.6 b wide (0.3 b + a margin under it)
# F2 (HR-44): the scarlet line's low end (its centre line) stays this far over the floor (hundredths): its strip is 0.19 b
# wide on each side of that line at full size (the corner then 0.07 b over the floor under its 13 deg roll)
SLINE_LOW = 25


@preset('qi_line', 'A thin straight sword-qi line of length {len} (tenths) from the executor, F2 (HR-12) ACROSS its facing: the '
        'facing turned 90 deg to its right, its pitch kept (S3 A5: from her left, the body + 0.95, 1.5 b ahead, level: a '
        'horizontal slash across the view; S4 A8.9 the dive line: her + 0.8, rotated ~ 90 = straight down, unchanged): a '
        'white core inside a lilac glow; a line pointing down is clamped to end above the floor.',
        conv=(('l', '#r', 0.1),), pre=QLINE_CLAMP)
def _p_qi_line():
    return [mac(card('qbeam', '^ ^ ^', '~90 ~', s0=(0.25, 0.25, '$(l)'), s1=(0.6, 0.6, '$(l)'), life=4, fade=2, dur=1, col=LILAC)),
            'execute rotated ~90 ~ run ' + dust(DUSTC[5], 0.8, '^ ^ ^0.3', (0.05, 0.05, 0.05), 3)]


@preset('qi_cut', 'A9 the iai cut along the dash: a long pink-magenta slash line of length {len} (tenths) from the executor along '
        'its yaw (S3: the dash start + 0.8, rotated along the dash), a white-hot core, magenta sparks along it.',
        conv=(('l', 'len', 0.1), ('p1', 'len', 0.033), ('p2', 'len', 0.066), ('p3', 'len', 0.095)))
def _p_qi_cut():
    return [mac(card('qbeam', '^ ^ ^', '~ 0', s0=(0.4, 0.4, '$(l)'), s1=(0.9, 0.9, '$(l)'), life=7, fade=4, dur=1,
                     col=MAGENTA)),
            mac(dust(DUSTC[2], 1.3, '^ ^ ^$(p1)', (0.3, 0.2, 0.3), 8)), mac(dust(DUSTC[2], 1.3, '^ ^ ^$(p2)', (0.3, 0.2, 0.3), 8)),
            mac(dust(DUSTC[2], 1.3, '^ ^ ^$(p3)', (0.3, 0.2, 0.3), 8)),
            mac(part('electric_spark', '^ ^ ^$(p2)', (0.4, 0.1, 0.4), 0.4, 6))]


# --- glints, the yellow tell ------------------------------------------------------------------------------------------------
@preset('glint', 'A blade glint at the executor (the blade_tip / hat_crown / chest anchors): a four-ray sparkle flaring and '
        'turning, a smaller one crossing it; c tints it (1 lilac, 2 pink-magenta, 3 yellow, 4 crimson, 5 white). HR rebuild: '
        'c 2 is the parry cue at blade_mid (api.CUE_KIT): the white-gold cue sparkle (rays to 2.3 b) with a smaller one crossing '
        'it, for 7 t.',
        split_c=True)
def _p_glint(c):
    if c == api.CUE_KIT[1]['c']:
        # H1c (hr_design §2.1, api.CUE_KIT): c 2 is the parry cue (on her blade 7 t before every parryable hit). HA-07 (review
        # H-A): glint_0 shows only its central third, so the 1.8-b card read as a 0.5-b pink dot, pink on the crimson P2 field.
        # Now its own sprite cue_0 (a white-gold core, four rays to the card's edge, painted in colour) at full size from its
        # first tick (1.5 -> 1.9 b, turning: >= 1.0 b on the F5 screen at once), a smaller white one crossing it at 45 deg and a
        # pink glint inside (the cue's old colour as an accent); end-rod motes. Unlike the flashes: no ring (yellow, purple),
        # no horizontal flare (yellow), no sphere (blue), and at her blade, not on her chest.
        # Round V (lane VB, v_brief §3 VB 2; review v C2: the white-gold star was lost on her white hat over the pale straw grass
        # of the P1 field): cue_0 now carries a dark rim round its core and rays (mboss_hr_fx_paint.paint_cue) and is larger
        # (1.9 -> 2.3 b): it reads on white, on straw and on crimson alike.
        # 12-22f: light instead of ink (paint_cue: the crimson glow round it does what the black rim did), the second star
        # white-gold too (no pink glint inside any more), and no motes that outlive it: the end rods and the magenta dust of six cues stood over her head as white and pink squares for seconds;
        # electric sparks are gone with the star.
        # (a star is lit as if it looked up along its upper ray: it turns through the upright, never further than 45 deg from it)
        return [card('cue_0', '~ ~ ~', bb='center', roll=-30, spin=60, s0=1.9, s1=2.3, life=7, fade=2, col=WHITE),
                card('cue_0', '~ ~ ~', bb='center', roll=45, spin=-40, s0=0.8, s1=1.2, off=NEAR, life=6, fade=2, col=WHITE)] + \
            [part('electric_spark', '~ ~ ~', (0.12, 0.12, 0.12), 0.5, 8)]
    return [card('glint_0', '~ ~ ~', bb='center', roll=-45, spin=90, s0=0.2, s1=1.1, life=6, fade=3, col=TINT[c]),
            card('glint_0', '~ ~ ~', bb='center', roll=45, spin=-60, s0=0.15, s1=0.6, off=NEAR, life=5, fade=2, col=WHITE)] + \
        ([part('electric_spark', '~ ~ ~', (0.08, 0.08, 0.08), 0.05, 1)] if c == api.C_WHITE else c_parts(c, '~ ~ ~', (0.08, 0.08, 0.08), 4))
        # (12-23: the white glint has no dust: four coloured grains outlived the star and lay on her hand and sleeve like broken pixels)


TELL_Z = -1.0                          # 12-22f: the flashes round her stand a block behind her as the camera sees her (a card turned to
#                                        the camera has it on its +z): further than the brim of her hat reaches, so none cuts through her


@preset('star4', 'The purple flash (the head anchor, facing the viewer, a block behind her as the camera sees her: 12-22f): the four-ray '
        'star in a thin circle (2.8 b) and a bold star crossing it, lilac, for 8 t.')
def _p_star4():
    # round V (v_brief §3 VB 2: the chest flashes large enough to see past the avatar; review v C5: none could be found in the
    # footage): the star in its circle 1.3 -> 2.4 b, and a bold purple star (sw_head) inside it.
    # 12-22f: behind her (TELL_Z), as the yellow tell: it used to stand in her middle, one of its rays across her face, the others
    # cut off at her hat and her chest. What her body hides of it is made up by its size (2.4 -> 2.8 b, the bold one 1.5 -> 2.2 b);
    # the small white glint in its middle, never to be seen there, is gone.
    # It opens within 3 t, as the yellow one, and stands at its full size for 3 t before it fades (it used to grow all its 6 t: seen
    # whole for one tick; from 9 b away that was too short for what her body leaves of it).
    return [card('glint_1', '~ ~ ~', bb='center', spin=30, s0=1.4, s1=2.8, off=(0, 0, TELL_Z), life=8, fade=2, dur=3, col=FLASH_PURPLE),
            card('sw_head', '~ ~ ~', bb='center', roll=45, s0=1.2, s1=2.2, off=(0, 0, TELL_Z + NEAR[2]), life=8, fade=2, dur=3, col=FLASH_PURPLE),
            dust(DUSTC[1], 0.7, '~ ~ ~', (0.3, 0.3, 0.3), 5)]


# H1c (hr_design §2.2 kcut "big: yellow_tell at diameter 2.0"): the size rides on {t} so the contract's one argument and every
# existing call stay as they are: t >= 100 = the big tell for t - 100 ticks (the sphere 2.0 b, the flare 5 b).
YELLOW_BIG = 100
YELLOW_D = (24, 30)                    # the sphere's diameter (tenths): the tell / the big tell (round V: 16 / 20 -> 24 / 30,
#                                        v_brief §3 VB 2: seen past the avatar's head from the F5 camera)
FLASH_PURPLE = rgb('#D68BFF')          # round V: the purple flash's colour (= blade.COL['purple'], the path of its hit)


@preset('yellow_tell', 'The yellow tell for {t} ticks at the executor (S3 A9 / A10: the body + 1.0, in the air for A10; S4 A7: '
        'her), a block behind it as the camera sees it (12-22f: a halo she stands before): the yellow sphere (2.4 b), the horizontal flare '
        'line through it (6 b) and a star, yellow motes. HR rebuild (kcut): '
        f't >= {YELLOW_BIG} is the big tell for t - {YELLOW_BIG} ticks (the sphere {YELLOW_D[1] / 10:.1f} b, the flare '
        f'{YELLOW_D[1] / 4:.0f} b), e.g. {{t:{YELLOW_BIG + 6}}}.',
        conv=(('s0', '#r', 0.025), ('s', '#r', 0.1), ('f0', '#r', 0.0375), ('f1', '#r', 0.125)),
        pre=['$scoreboard players set #a hrFx $(t)', f'scoreboard players set #r hrFx {YELLOW_D[0]}',
             f'execute if score #a hrFx matches {YELLOW_BIG}.. run scoreboard players set #r hrFx {YELLOW_D[1]}',
             f'execute if score #a hrFx matches {YELLOW_BIG}.. run scoreboard players remove #a hrFx {YELLOW_BIG}',
             f'execute store result storage {PA}.t int 1 run scoreboard players get #a hrFx'])
def _p_yellow_tell():
    # 12-22f: behind her as the camera sees her (TELL_Z: further than her brim reaches): a halo she stands before. The disc used to stand in
    # her middle and cut through her head and her hat, its flat edge across her face
    return [mac(card('yellow_tell_0', '~ ~ ~', bb='center', s0='$(s0)', s1='$(s)', off=(0, 0, TELL_Z), life='$(t)', fade=2, dur=3)),
            mac(card('yellow_tell_1', '~ ~ ~', bb='center', s0=('$(f0)', 1.0, 1.0), s1=('$(f1)', 1.4, 1.0), off=(0, 0, TELL_Z + NEAR[2]), life='$(t)',
                     fade=2, dur=3)),
            # round V: a bold yellow star in the sphere (yellow on the straw grass of P1 has no contrast); its rays reach out beside her
            mac(card('sw_head', '~ ~ ~', bb='center', s0='$(s0)', s1='$(s)', off=(0, 0, TELL_Z + NEARER[2]), life='$(t)', fade=2, dur=3, col=YELLOW)),
            dust(DUSTC[3], 0.7, '~ ~ ~', (0.5, 0.5, 0.5), 8), part('electric_spark', '~ ~ ~', (0.9, 0.05, 0.05), 0.3, 8)]


# --- the ghost ---------------------------------------------------------------------------------------------------------------
@preset('ghost_burst', 'The lilac switch / the vanish (the body + 0.8-1.1): the body bursts into lilac-white mist (five puffs '
        'driven out), white-lilac ribbons tracing the silhouette rise, sparkles linger to 12 t.')
def _p_ghost_burst():
    rnd = RND(13)
    out = outward([drift(yaw, rnd.uniform(10, 40), h=rnd.uniform(-0.4, 0.4), s0=0.8, s1=1.35, life=11, fade=6, dur=4, col=LILAC_PALE,
                         roll=rnd.randint(-30, 30), flat=0.85) for yaw in radial(5, 20)], 10)
    out += [card('ghost_burst_1', '~ ~ ~', bb='center', s0=1.0, s1=1.7, move=(0, 0.6, 0), life=9, fade=5, dur=4),
            card('ghost_burst_2', '~ ~0.2 ~', bb='center', s0=1.0, s1=1.6, life=12, fade=6, dly=2, dur=6)]
    return out + [dust(DUSTC[1], 1.2, '~ ~ ~', (0.4, 0.8, 0.4), 20), dust(DUSTC[5], 0.9, '~ ~ ~', (0.4, 0.8, 0.4), 10),
                  part('electric_spark', '~ ~ ~', (0.3, 0.7, 0.3), 0.1, 10)]


@preset('ghost_trail', 'A ghost dash / glide / run (S4: the body + 0.45-0.95, rotated toward its target, at the move\'s start): a '
        'lilac flame trail and white speed lines along the aim over {len} (tenths), drawn out over 4 t as she passes, fading '
        'after 12 t; lilac motes along it.',
        conv=(('l', 'len', 0.1), ('l1', 'len', 0.012), ('p1', 'len', 0.033), ('p2', 'len', 0.066), ('p3', 'len', 0.1)))
def _p_ghost_trail():
    return [mac(card('ghost_trail_0', '^ ^ ^', '~-90 0', s0=('$(l1)', 2.8, 2.8), s1=('$(l)', 2.8, 2.8), life=12, fade=6,
                     dur=4)),
            mac(card('ghost_trail_1', '^ ^0.2 ^', '~-90 0', s0=('$(l1)', 3.1, 3.1), s1=('$(l)', 3.1, 3.1), life=8, fade=4,
                     dur=4)),
            mac(dust(DUSTC[1], 1.1, '^ ^ ^$(p1)', (0.2, 0.3, 0.2), 6)), mac(dust(DUSTC[1], 1.1, '^ ^ ^$(p2)', (0.2, 0.3, 0.2), 6)),
            mac(dust(DUSTC[1], 1.1, '^ ^ ^$(p3)', (0.2, 0.3, 0.2), 6))]


@preset('ghost_flash', 'D3 the flash-blink (the body + 0.95): a white-violet electric flash, sparks.')
def _p_ghost_flash():
    return [card('ghost_flash', '~ ~ ~', bb='center', roll=-20, spin=40, s0=0.6, s1=1.9, life=5, fade=2, dur=2),
            part('electric_spark', '~ ~ ~', (0.4, 0.8, 0.4), 0.1, 12), dust(DUSTC[5], 1.0, '~ ~ ~', (0.3, 0.7, 0.3), 8)]


AI_CLAMP = [f'function {FN}e/hgt', 'scoreboard players set #m hrFx -120', 'scoreboard players operation #a hrFx = #h hrFx',
            'scoreboard players operation #a hrFx *= #cm1 hrFx', 'scoreboard players operation #m hrFx > #a hrFx',
            'scoreboard players operation #s hrFx = #m hrFx', 'scoreboard players add #s hrFx 120']


@preset('afterimage', 'One silhouette of her in soft light at the executor (S3: the body + 1.2; S2b: her feet: the card '
        'stands 1.2 b below the executor, never below the floor), turned to the viewer, dissolving in three frames over 6 t (12-22f; at '
        'most 4 alive: the ager removes the oldest), and a lilac streak of {len} (tenths) behind her along her facing.',
        conv=(('oy', '#m', 0.01), ('sy', '#s', 0.01), ('l', 'len', 0.1)), pre=AI_CLAMP)
def _p_afterimage():
    return [mac(card('afterimage', '~ ~$(oy) ~', bb='vertical', s0=P.AI_S, s1=P.AI_S, life=api.AFTERIMAGE_FADE, pool='ai')),
            mac(card('qline', '^ ^$(sy) ^', '~180 0', s0=(0.12, 0.12, '$(l)'), s1=(0.04, 0.04, '$(l)'), life=6, fade=3,
                     col=LILAC)),
            mac(dust(DUSTC[1], 0.7, '~ ~$(sy) ~', (0.25, 0.6, 0.25), 6))] + \
        [mac(card(f'petal_{k}', f'^{x} ^$(sy) ^{z}', bb='center', s0=0.2, s1=0.14, move=(0, my, 0), spin=sp, roll=40 * k, life=14, fade=5))
         for k, (x, z, my, sp) in enumerate(((0.35, -0.3, 0.35, 220), (-0.4, -0.7, -0.25, -260), (0.1, -1.1, 0.1, 300)))]


@preset('blink_bubble', 'A6 the back-blink (the body + 1.0): a pale blue-white translucent bubble swelling and gone, white motes.')
def _p_blink_bubble():
    return [card('blink_bubble', '~ ~ ~', bb='center', s0=1.4, s1=2.4, life=7, fade=3, dur=3),
            part('electric_spark', '~ ~ ~', (0.6, 0.8, 0.6), 0.1, 14)]


# --- the shield --------------------------------------------------------------------------------------------------------------
@preset('shield_refill', 'The lead-ins\' refill beat (at her, the body + 1.1): eight lilac crystal shards fly in to her and a '
        'flash closes them, a thin rim ring.')
def _p_shield_refill():
    out = [inward('shards_0', yaw, 1.8, 0.4 * ((k % 3) - 1), 1.6, s0=0.5, s1=0.25, life=8, fade=2, col=LILAC_PALE, dly=k % 2,
                  dur=6) for k, yaw in enumerate(radial(8, 10))]
    out += [card('glint_0', '~ ~ ~', bb='center', s0=0.4, s1=1.6, life=5, fade=2, dly=6, col=WHITE),
            card('qi_ring_1', '^ ^ ^', '~ 0', spin=120, s0=0.4, s1=1.0, life=7, fade=3, dly=6, dur=3)]
    return out + [part('electric_spark', '~ ~ ~', (0.8, 0.8, 0.8), 0.1, 10), dust(DUSTC[1], 1.0, '~ ~ ~', (0.8, 0.8, 0.8), 10)]


@preset('pip_break', 'A pip removed (at the player\'s chest): lilac shards burst out, a white flash, amethyst chips, sparks.')
def _p_pip_break():
    rnd = RND(29)
    out = [fly('shards_1', yaw, rnd.uniform(0, 50), rnd.uniform(1.0, 1.6), s0=0.35, s1=0.5, life=9, fade=4, col=LILAC_PALE,
               roll=rnd.randint(-60, 60)) for yaw in radial(8, 15)]
    out += [card('glint_0', '~ ~ ~', bb='center', s0=0.5, s1=1.4, life=4, fade=2, col=WHITE)]
    return out + [blockp('amethyst_block', '~ ~ ~', (0.3, 0.3, 0.3), 0.1, 12), part('electric_spark', '~ ~ ~', (0.3, 0.3, 0.3), 0.1, 6)]


# --- impacts, columns, streaks -----------------------------------------------------------------------------------------------
@preset('dive_impact', 'A dive landing of radius {r} (tenths) at the executor (S3 A4: the lock + 0.1; S4 the A8 fail: the '
        'impact point): a flat lilac shock ring with radial spikes spreading (a hit effect at the contact tick), the rim ring, '
        'a white flash, lilac dust and sparks; ten puffs of ground dust driven out over the floor and torn grass (12-22f; until then '
        'vanilla\'s explosion puff: a grey block of steps 4 b wide).',
        conv=(('s', 'r', 0.1), ('s2', 'r', 0.025), ('s3', 'r', 0.03), ('sr', 'r', 0.115), ('pd', 'r', 0.04), ('r', 'r', None)))
def _p_dive_impact():
    rnd = RND(67)
    return [mac(card('dive_impact', '^ ^ ^', '~ 0', spin=40, s0=('$(s2)', 1, '$(s2)'), s1=('$(s)', 1, '$(s)'), **SPREAD)),
            mac(card('qi_ring_1', '^ ^0.05 ^', '~30 0', spin=-90, s0=('$(s3)', 1, '$(s3)'), s1=('$(sr)', 1, '$(sr)'), **SPREAD)),
            card('glint_0', '~ ~0.6 ~', bb='center', s0=0.8, s1=2.4, life=4, fade=2, col=WHITE),
            mac(dust(DUSTC[1], 1.4, '~ ~0.2 ~', ('$(pd)', 0.1, '$(pd)'), 30)),
            part('electric_spark', '~ ~0.3 ~', (0.8, 0.2, 0.8), 0.1, 10), blockp('short_grass', '~ ~0.2 ~', (0.5, 0.1, 0.5), 0.2, 14)] + \
        outward([drift(yaw, 7, h=0.2, s0=0.75, s1=round(rnd.uniform(1.25, 1.5), 2), life=12, fade=7, dur=5, col=DUST_GROUND,
                       roll=rnd.randint(-12, 12)) for yaw in radial(7, 20)], '$(r)', 4, 5) + \
        outward([drift(yaw, 24, h=0.15, s0=0.5, s1=round(rnd.uniform(0.85, 1.05), 2), life=10, fade=6, dur=4, col=DUST_GROUND, roll=rnd.randint(-20, 20),
                       flat=0.85) for yaw in radial(3, 50)], '$(r)', 5, 10)


@preset('burst_radial', 'A10 the landing burst of radius {r} (tenths) at the executor (the lock + 0.1): the lilac shock ring turning '
        'the other way, six claw streaks flung out radially, motes rising.',
        conv=(('s', 'r', 0.1), ('s3', 'r', 0.03), ('d', 'r', 0.075), ('pd', 'r', 0.04)))
def _p_burst_radial():
    out = [mac(card('dive_impact', '^ ^ ^', '~ 0', spin=-60, s0=('$(s3)', 1, '$(s3)'), s1=('$(s)', 1, '$(s)'), **SPREAD))]
    out += [mac(fly('claw_streaks', yaw, 25, '$(d)', h=0.3, s0=0.6, s1=1.0, life=8, fade=3)) for yaw in radial(6, 0)]
    return out + [mac(dust(DUSTC[1], 1.3, '~ ~0.3 ~', ('$(pd)', 0.2, '$(pd)'), 24)),
                  part('electric_spark', '~ ~0.5 ~', (0.3, 1.0, 0.3), 0.2, 14)]


def column(h, *shells, life=12, fade=6, dur=2):
    """12-22f: a column of light h b tall on the executor's spot: shells of light one in another, from the outside in: (width at first, width,
    tint). Each is one card turned to the camera about the upright: a column looks the same from every side. (Until then two crossed
    quads: from the F5 camera one was seen broadside and one edge-on, two shades of grey with a seam between them.)"""
    return [card('col_face', '~ ~ ~', bb='vertical', s0=(4 * w0 if not isinstance(w0, str) else w0, round(h * 0.3, 2), 1), s1=(4 * w if not isinstance(w, str) else w, h, 1),
                 off=(0, 0, round(0.03 * i, 2)), life=life - i, fade=fade, dur=dur, col=col) for i, (w0, w, col) in enumerate(shells)]


@preset('light_column', 'A lilac light column on the executor (the player\'s spot on the floor: the deflect, the A8 fail) up 9 b: '
        'a soft lilac glow 1.3 b wide, a pale one and a white core in it (column()), sparks along it.')
def _p_light_column():
    return column(9.0, (0.5, 1.3, rgb('#D9A8FF')), (0.25, 0.7, rgb('#F0DCFF')), (0.1, 0.3, WHITE), life=14, fade=8, dur=3) + \
        [part('electric_spark', '~ ~1.5 ~', (0.2, 2.0, 0.2), 0.2, 24), dust(DUSTC[1], 1.2, '~ ~2 ~', (0.3, 2.0, 0.3), 14)]


CLAW_PTS = [(-0.45, 0.2), (0.1, -0.35), (0.5, 0.25), (-0.05, 0.55)]


@preset('claw_streaks', 'A10 the claw streaks (the lock spot + 2.0): four lilac claw-like streaks inside radius {r} (tenths) fall '
        'from 5 b above the executor onto it in 2 t (their points ending at the executor), then fade.',
        conv=tuple((f'x{k}', 'r', 0.1 * x) for k, (x, _z) in enumerate(CLAW_PTS)) +
        tuple((f'z{k}', 'r', 0.1 * z) for k, (_x, z) in enumerate(CLAW_PTS)))
def _p_claw_streaks():
    out = []
    for k in range(len(CLAW_PTS)):
        out.append(mac(card('claw_streaks', f'^$(x{k}) ^ ^$(z{k})', bb='vertical', s0=(3.2, 2.6, 3.2), s1=(3.2, 2.6, 3.2),
                            off=(0, 5.0, 0), move=(0, -5.0, 0), life=7, fade=3, dly=k % 2, dur=2)))
    return out + [dust(DUSTC[1], 1.2, '~ ~1 ~', (0.6, 1.0, 0.6), 12)]


RING8 = [xz(1.0, yaw) for yaw in radial(8)]


@preset('dust_ring', 'CS2 R6 the dust ring of radius {r} (tenths) where she lands on her back (at her feet + 0.1): ground chips '
        'in a ring of eight places, six soft puffs of pale dust pushed out over the floor (12-22f: they were cloud particles, which a '
        'cutscene camera a few blocks away shows as broken pixels), grey dust.',
        conv=tuple((f'x{k}', 'r', 0.1 * x) for k, (x, _z) in enumerate(RING8)) +
        tuple((f'z{k}', 'r', 0.1 * z) for k, (_x, z) in enumerate(RING8)) + (('pd', 'r', 0.05), ('r', 'r', None)))
def _p_dust_ring():
    rnd = RND(67)
    out = [mac(blockp('mycelium', f'^$(x{k}) ^0.1 ^$(z{k})', (0.2, 0.1, 0.2), 0.1, 3)) for k in range(len(RING8))]
    out += outward([drift(yaw, 5 + 6 * (k % 2), h=0.1, s0=0.55, s1=round(rnd.uniform(0.95, 1.2), 2), life=11 + k % 2, fade=6, dur=4, col=DUST_GROUND,
                          roll=rnd.randint(-12, 12)) for k, yaw in enumerate(radial(6, 33))], '$(r)')
    return out + [mac(dust((0.55, 0.52, 0.55), 1.4, '~ ~0.2 ~', ('$(pd)', 0.1, '$(pd)'), 12))]


@preset('kick_flash', 'CS2 / CS3 R8 the kick on her head (the head anchor): the cyan-gold impact flash (the only cyan-gold flash), '
        'a white glint, sparks.')
def _p_kick_flash():
    return [card('clash_gold_1', '~ ~ ~', bb='center', roll=-25, spin=50, s0=0.5, s1=2.2, life=5, fade=2, dur=2),
            card('glint_0', '~ ~ ~', bb='center', s0=0.4, s1=1.2, off=NEAR, life=4, fade=2, col=WHITE),
            part('electric_spark', '~ ~ ~', (0.3, 0.3, 0.3), 0.15, 10), part('crit', '~ ~ ~', (0.3, 0.3, 0.3), 0.3, 6)]


@preset('clash_gold', 'Blade on blade (the blade_mid / hat_crown anchors, the midpoint between them; the deflect at the player): the '
        'gold starburst, six gold sparks flung out, crits.')
def _p_clash_gold():
    rnd = RND(37)
    out = [card('clash_gold_0', '~ ~ ~', bb='center', roll=-30, spin=60, s0=0.6, s1=2.6, life=6, fade=3, dur=2)]
    out += [fly('clash_spark_0', yaw, rnd.uniform(10, 50), 1.2, s0=0.6, s1=0.9, life=5, fade=2, col=GOLD)
            for yaw in radial(6, 25)]
    return out + [part('crit', '~ ~ ~', (0.3, 0.3, 0.3), 0.4, 10), dust((1.0, 0.8, 0.3), 1.0, '~ ~ ~', (0.3, 0.3, 0.3), 8),
                  part('electric_spark', '~ ~ ~', (0.2, 0.2, 0.2), 0.3, 8)]


@preset('clash_spark', 'A small blade spark (the blade_mid / blade_tip anchors, every few ticks of a blade lock): four gold-white '
        'spark streaks, pink-violet embers.')
def _p_clash_spark():
    rnd = RND(41)
    out = [fly('clash_spark_0', rnd.uniform(0, 360), rnd.uniform(0, 60), rnd.uniform(0.8, 1.1), s0=0.4, s1=0.6, life=4, fade=2,
               col=rgb('#FFE8A0')) for _ in range(4)]
    return out + [dust((0.85, 0.45, 0.85), 0.8, '~ ~ ~', (0.15, 0.15, 0.15), 4), part('crit', '~ ~ ~', (0.1, 0.1, 0.1), 0.25, 4)]


@preset('clash_arc', 'CS1 C1 the orange lightning arcs between her blade and the player (the blade_mid anchor, every 2 t): two '
        'jagged arcs facing the viewer, orange dust.')
def _p_clash_arc():
    return [card('clash_spark_1', '~ ~ ~', bb='center', roll=30, s0=0.8, s1=1.2, life=3, fade=1, col=ORANGE),
            card('clash_spark_1', '~ ~ ~', bb='center', roll=-50, s0=0.7, s1=1.0, life=3, fade=1, col=rgb('#FFC070')),
            dust((1.0, 0.6, 0.2), 0.9, '~ ~ ~', (0.3, 0.3, 0.3), 6)]


@preset('deco_bolt', 'A decoration bolt (the gauntlets\' thin yellow lightning; no hit box) standing on the executor (a floor '
        'spot 3-6 b from the player) up 7 b: two flickering bolts, sparks.')
def _p_deco_bolt():
    return [card('deco_bolt', '~ ~ ~', bb='vertical', s0=(2.4, 7.0, 2.4), s1=(2.4, 7.0, 2.4), life=4),
            card('deco_bolt', '~ ~ ~', bb='vertical', spin=0, s0=(2.0, 6.4, 2.0), s1=(2.0, 6.4, 2.0), life=3, dly=2,
                 col=rgb('#FFF6C0')),
            card('glint_0', '~ ~0.2 ~', bb='center', s0=0.4, s1=1.0, life=3, fade=1, col=YELLOW),
            part('electric_spark', '~ ~2 ~', (0.1, 2.0, 0.1), 0.05, 8), dust(DUSTC[3], 1.0, '~ ~3 ~', (0.1, 3.0, 0.1), 6)]


@preset('scarlet_line', '홍련일섬\'s red slash line (CS1 C8, the 5 % instant death; S2b: the player\'s chest point, facing her): a '
        'line of length {len} (tenths) through the executor along the executor\'s yaw + {yaw} (90 = across a viewer looking '
        'along the executor\'s facing, its + end on their right), ' + api.SCARLET_LINE_ROLL.replace(' (', ': ').rstrip(')') +
        '; it opens in 2 t, darkens after 12 t, closes by 30 t. Floor-safe at any height and roll (F2, HR-44): when its low '
        'end would dip under ' + f'{SLINE_LOW / 100:.2f}' + ' b over the floor it slides along its own length toward its high '
        'end (fx/e/clamp_sline), so it still crosses the executor point and stops just above the floor.',
        conv=(('l', 'len', 0.1), ('tx', '#tx', 0.01), ('ty', '#ty', 0.01)),
        pre=['$scoreboard players set #a hrFx $(yaw)', 'scoreboard players remove #a hrFx 90',
             f'execute store result storage {PA}.yy int 1 run scoreboard players get #a hrFx',
             '$scoreboard players set #a hrFx $(roll)', 'scoreboard players operation #a hrFx *= #cm1 hrFx',
             f'execute store result storage {PA}.rr int 1 run scoreboard players get #a hrFx',
             '$scoreboard players set #l hrFx $(len)', '$scoreboard players set #o hrFx $(roll)', f'function {FN}e/clamp_sline'])
def _p_scarlet_line():
    return [mac(card('scarlet_line', '^ ^ ^', '~$(yy) 0', roll='$(rr)', s0=('$(l)', 1.5, 1.5), s1=('$(l)', 6.0, 6.0),
                     off=('$(tx)', '$(ty)', 0), move=('$(tx)', '$(ty)', 0), life=30, fade=10, dur=2, hit=12,
                     col2=rgb('#C04050'))),
            dust(DUSTC[4], 1.6, '~ ~ ~', (2.0, 0.1, 2.0), 30), part('electric_spark', '~ ~ ~', (0.6, 0.1, 0.6), 0.4, 6)]


# --- petals, leaves, motes ---------------------------------------------------------------------------------------------------
@preset('petal_burst', 'A burst of petals of radius {r} (tenths) at the executor (CS1 C8 at her, CS2 R7, the 5 % instant death at the '
        'player): eight pink petals flung out turning, cherry leaves, pink dust.',
        conv=(('d', 'r', 0.1), ('pd', 'r', 0.04)))
def _p_petal_burst():
    rnd = RND(43)
    out = [mac(fly(f'petal_{k % 4}', yaw, rnd.uniform(5, 55), '$(d)', s0=0.25, s1=0.4, life=14, fade=6, roll=rnd.randint(-80, 80),
                   spin=120)) for k, yaw in enumerate(radial(8, 10))]
    return out + [mac(part('cherry_leaves', '~ ~ ~', ('$(pd)', 0.6, '$(pd)'), 0, 20)),
                  mac(dust(DUST_PETAL, 1.2, '~ ~ ~', ('$(pd)', 0.6, '$(pd)'), 12))]


DRIFT_PTS = [(-2.6, 0.6, 1.0), (1.4, 1.4, 2.2), (2.8, 0.2, -0.6), (-1.2, 1.8, -1.8), (0.4, 0.9, 3.0), (-3.0, 1.2, -0.4)]


@preset('petals_drift', 'CS0 E8 the petals drifting across the field as she sweeps her hand (at her chest, rotated as her): six '
        'pink petals drifting slowly to her right and down, turning, for 40 t; cherry leaves (ambient pool).')
def _p_petals_drift():
    out = [card(f'petal_{k % 3}', f'^{num(x)} ^{num(y)} ^{num(z)}', bb='fixed', rot=f'~{k * 53} {k * 17 - 30}', spin=150,
                s0=0.3, s1=0.3, move=(-2.6, -0.8, 0.5), life=40, fade=8, dly=k * 2, pool='am')
           for k, (x, y, z) in enumerate(DRIFT_PTS)]
    return out + [part('cherry_leaves', '~ ~1 ~', (3.0, 1.0, 3.0), 0, 8)]


@preset('petals_wind', 'CS4 S4 thin petal streaks in the wind (at her + 0.8, rotated as her): petals and two thin pink streaks '
        'whipping across from her left to her right (ambient pool).')
def _p_petals_wind():
    out = [card(f'petal_{k % 3}', f'^{num(3.5 - 0.4 * k)} ^{num(0.3 * k - 0.4)} ^{num(1.5 - 0.7 * k)}', f'~{20 * k} 10',
                spin=170, s0=0.28, s1=0.28, move=(-8.0, 0.6, 0.4), life=10, fade=3, dly=k + 1, pool='am') for k in range(5)]
    out += [card('qline', f'^{num(3.0)} ^{num(0.6 + 0.5 * k)} ^{num(0.5 - k)}', '~-90 0', s0=(0.04, 0.04, 2.6),
                 s1=(0.02, 0.02, 3.4), move=(-7.0, 0, 0), life=8, fade=3, dly=2 * k + 1, col=PINKW, pool='am') for k in range(2)]
    return out + [part('cherry_leaves', '~ ~ ~', (2.0, 0.6, 2.0), 0.2, 10)]


@preset('petals_heart', 'CS4 big pink heart-shaped petals crossing near her (at her chest, rotated as her): three slow, turning '
        'heart petals for 30 t (ambient pool), cherry leaves.')
def _p_petals_heart():
    out = [card('petal_3', f'^{num(x)} ^{num(y)} ^{num(z)}', f'~{25 * k} 0', spin=60, s0=0.8 + 0.2 * k, s1=0.9 + 0.2 * k,
                move=(-1.6, -0.5, 0.2), life=30, fade=8, dly=4 * k, pool='am')
           for k, (x, y, z) in enumerate(((1.6, 0.8, 1.2), (-0.8, 1.4, 1.8), (0.4, 0.4, 2.4)))]
    # (12-22g: the leaves fall before her, not between the lens and her face)
    return out + [part('cherry_leaves', '^ ^ ^4', (1.0, 0.8, 1.0), 0, 6)]


MOTE_PTS = [(-2.2, 0.2, 1.4), (1.8, 0.5, 0.6), (0.6, 0.3, -2.0), (-1.0, 0.7, -1.2), (2.6, 0.4, 2.2)]


@preset('motes_warm', 'CS4 warm firefly-like motes low over the grass (at her + 0.4): five small warm motes rising slowly for 40 t '
        '(ambient pool), fireflies.')
def _p_motes_warm():
    out = [card('petal_7', f'^{num(x)} ^{num(y)} ^{num(z)}', bb='center', s0=0.14, s1=0.18, move=(0, 0.8, 0), life=40, fade=10,
                dly=3 * k, col=WARM, pool='am') for k, (x, y, z) in enumerate(MOTE_PTS)]
    return out + [part('firefly', '~ ~0.3 ~', (3.0, 0.3, 3.0), 0, 2)]


LEAF_N = 40
_LF = random.Random(59)
LEAF_PTS = [(_LF.uniform(5.0, 10.0), _LF.uniform(-1.5, 3.0), _LF.uniform(-5.0, 8.0), _LF.choice((LEAF_RED, LEAF_BLACK)), 4 + k % 3)
            for k in range(LEAF_N)]


@preset('leaves_dark', 'Dark-red / black leaves blowing across the sky (S2b CS1: her + 6, rotated as her): {n} leaves (up to 40; '
        'n < 0: the last -n of them, so {n:20} and then {n:-20} spread the 40 over two ticks) from her left across to her right '
        'over 30 t, turning (ambient pool).',
        pre=['$scoreboard players set #n2 hrFx $(n)'])
def _p_leaves_dark():
    out = []
    for k, (x, y, z, col, fr) in enumerate(LEAF_PTS):
        c = card(f'petal_{fr}', f'^{num(x, 2)} ^{num(y, 2)} ^{num(z, 2)}', f'~{(k * 37) % 360} {(k * 23) % 90 - 45}', spin=170,
                 s0=0.32, s1=0.32, move=(-14.0, -2.0, 0.5), life=30, fade=6, dly=k % 10, col=col, pool='am')
        # leaf k (0-based) comes with the first n (n >= k + 1) or the last -n (n <= k - 40), i.e. unless n is in k - 39 .. k
        # (I1b verification round 1: a CS1 burst of 40 in one tick cost 3.2 k commands; S2b's call is now split in two)
        out.append(f'execute unless score #n2 hrFx matches {k - LEAF_N + 1}..{k} run {c}')
    return out


@preset('leaves_swirl', 'Dark-red leaves swirling round her (CS1 C8 / SQ1: her + 1.1): ten leaves flung round and up, turning, '
        'dark-red dust (ambient pool).')
def _p_leaves_swirl():
    rnd = RND(61)
    out = [fly(f'petal_{4 + k % 3}', yaw, rnd.uniform(25, 70), rnd.uniform(1.2, 2.4), s0=0.3, s1=0.4, life=18, fade=6,
               col=LEAF_RED if k % 3 else LEAF_BLACK, spin=170, pool='am', roll=rnd.randint(-90, 90))
           for k, yaw in enumerate(radial(10, 7))]
    return out + [dust((0.5, 0.08, 0.15), 1.2, '~ ~ ~', (1.0, 0.8, 1.0), 16)]


@preset('ambient_p1', 'Arena ambience, P1 (the module, every ~10 t near the player; at the player): a pink petal drifting down '
        '(ambient pool), cherry leaves round a point 8 b before the player, one dark ash speck further out (arena.md §5: sparse).')
def _p_ambient_p1():
    # (12-22f: the leaves fall before the player: round the player one in ten was within 1 b of the F5 lens, a big pink block on the screen)
    return [card('petal_1', '^2.5 ^3.2 ^3', '~40 -20', spin=120, s0=0.26, s1=0.26, move=(-1.6, -2.4, 0.4), life=40, fade=8,
                 pool='am'),
            'execute rotated ~ 0 positioned ^ ^ ^8 run ' + part('cherry_leaves', '~ ~4 ~', (8.0, 2.0, 8.0), 0, 3),
            part('ash', '~ ~3 ~', (11.0, 3.0, 11.0), 0, 1)]


@preset('ambient_p2', 'Arena ambience, P2 (the module, every ~6 t near the player; at the player): crimson spores, a pink mote, '
        'a firefly low over the grass about every 20 t (particles only).')
def _p_ambient_p2():
    return [part('crimson_spore', '~ ~2 ~', (8.0, 2.0, 8.0), 0, 2), dust(DUST_PETAL, 1.2, '~ ~2 ~', (8.0, 2.0, 8.0), 1),
            'execute store result score #g hrFx run time query gametime', 'scoreboard players operation #g hrFx -= #btLag cb',
            'scoreboard players operation #g hrFx %= #c20 hrFx',
            'execute if score #g hrFx matches ..5 run ' + part('firefly', '~ ~0.4 ~', (6.0, 0.2, 6.0), 0, 1)]


# --- the arrival --------------------------------------------------------------------------------------------------------------
RIFT_POS = '^ ^1.45 ^'      # the void centre above the tear point (S1's rift: CENTRE 1.45, VOID_H 2.6)
RIFT_ARCS = [(0.75, 1.9), (-0.8, 1.6), (0.55, 0.8), (-0.6, 2.4)]


@preset('arrive_rift', 'The arrival tear (S2b CS0 E0: the floor point 1.5 b behind the player, facing the arena): the dungeon '
        'rift\'s void, rim and four lightning arcs (the rlk:rift models of tools/build_rift.py when the pack has them) shrink '
        'shut over 30 t, portal motes.')
def _p_arrive_rift():
    out = [card('rift_rim', RIFT_POS, bb='vertical', s0=2.88, s1=0.1, life=30, fade=4, dur=26, col=RIFT_RIM),
           card('rift_void', RIFT_POS, bb='vertical', s0=2.6, s1=0.1, life=30, fade=4, dur=26)]
    for k, (x, y) in enumerate(RIFT_ARCS):
        out.append(card(f'rift_arc{k}', f'^{num(x, 2)} ^{num(y, 2)} ^0.05', bb='center', s0=1.1, s1=0.4,
                        life=8 + 4 * (k % 2), fade=3, dly=4 * k, dur=6))
    return out + [part('reverse_portal', '~ ~1.4 ~', (0.5, 1.0, 0.5), 0.05, 30), part('end_rod', '~ ~1.4 ~', (0.4, 0.9, 0.4), 0.05, 8)]


# --- the event coda (PLAN §7.3.2; particles except the glint) -----------------------------------------------------------------
@preset('ev_glint', 'E12 the glint running along the scabbard (S2b: at the hand_r anchor): three small white glints along her '
        'facing 0 / 0.4 / 0.8 b, 2 t apart, end-rod motes (the fight kit\'s blade glint).')
def _p_ev_glint():
    return [card('glint_0', f'^ ^ ^{num(0.4 * k)}', bb='center', spin=60, s0=0.2, s1=0.7, life=5, fade=2, dly=2 * k, col=WHITE)
            for k in range(3)] + [part('end_rod', '^ ^ ^0.4', (0.1, 0.1, 0.3), 0.01, 3)]


@preset('ev_trail', 'The thrown sword\'s trail (each flight tick, at the sword): 2 cherry leaves + 1 lilac mote.')
def _p_ev_trail():
    return [part('cherry_leaves', '~ ~ ~', (0.1, 0.1, 0.1), 0, 2), dust(DUST_LILAC_EV, 1.0, '~ ~ ~', (0.05, 0.05, 0.05), 1)]


@preset('ev_petals', 'Petals round the point (E56-E108 round the player every 4 t): {n} cherry leaves + {n} petal motes (#D55D87).',
        conv=(('n', 'n', None),))
def _p_ev_petals():
    return [mac(part('cherry_leaves', '~ ~ ~', (0.7, 0.6, 0.7), 0, '$(n)')),
            mac(dust(DUST_PETAL, 1.0, '~ ~ ~', (0.7, 0.6, 0.7), '$(n)'))]


@preset('ev_leave', 'E34 she leaves in petals and wind (at her chest): 60 cherry leaves + 30 petal motes + a gust, spread 0.5 / '
        '0.95 / 0.5.')
def _p_ev_leave():
    return [part('cherry_leaves', '~ ~ ~', (0.5, 0.95, 0.5), 0.05, 60), dust(DUST_PETAL, 1.2, '~ ~ ~', (0.5, 0.95, 0.5), 30),
            part('gust', '~ ~ ~', (0, 0, 0), 0, 1)]


@preset('ev_beam', 'A silver moonbeam (E44 onto the sword / E42 onto the player): a column from {h} (tenths) above the executor down '
        'to it, drawn over {t} ticks by the ager (a marker the kit ages): end rods + silver dust at the falling front, silver '
        'dust along the lit column, a flash at the point when it arrives.',
        pre=[f'execute summon minecraft:marker run function {FN}e/beam_new', '$scoreboard players set #a hrFx $(h)',
             f'scoreboard players operation @e[type=minecraft:marker,tag={BEAM}_n] hrFxG = #a hrFx',
             '$scoreboard players set #a hrFx $(t)',
             f'execute if score #a hrFx matches ..0 run scoreboard players set #a hrFx 1',
             f'scoreboard players operation @e[type=minecraft:marker,tag={BEAM}_n] hrFxS = #a hrFx',
             f'scoreboard players operation @e[type=minecraft:marker,tag={BEAM}_n] hrFxD = #a hrFx',
             f'tag @e[type=minecraft:marker,tag={BEAM}_n] remove {BEAM}_n', f'schedule function {FN}e/world 1t replace'])
def _p_ev_beam():
    return []


RING16 = [xz(1.0, yaw) for yaw in radial(16)]


@preset('ev_wind', 'E42 the wind round the player: a 16-point ring of small white dust of radius {r} (tenths), a gust, 6 cherry '
        'leaves.', conv=tuple((f'x{k}', 'r', 0.1 * x) for k, (x, _z) in enumerate(RING16)) +
        tuple((f'z{k}', 'r', 0.1 * z) for k, (_x, z) in enumerate(RING16)))
def _p_ev_wind():
    out = [mac(dust((1.0, 1.0, 1.0), 0.6, f'^$(x{k}) ^0.6 ^$(z{k})', (0, 0, 0), 1)) for k in range(16)]
    return out + [part('gust', '~ ~0.6 ~', (0, 0, 0), 0, 1), part('cherry_leaves', '~ ~1 ~', (1.0, 0.6, 1.0), 0, 6)]


@preset('ev_palm', 'The moonlight "cup" in her palm / the orb (every tick): 2 end rods + 3 silver motes at the point.')
def _p_ev_palm():
    return [part('end_rod', '~ ~ ~', (0.05, 0.05, 0.05), 0.0, 2), dust(DUST_SILVER, 0.8, '~ ~ ~', (0.08, 0.08, 0.08), 3)]


@preset('ev_take', 'E56 the grant (at the player\'s chest): 20 end rods (speed 0.15) and a 16-point ring (r 1.2) of lilac (c 1, the '
        'item) or silver (c 2, the buff) dust.', split_c=True)
def _p_ev_take(c):
    col = DUST_LILAC_EV if c == 1 else DUST_SILVER
    out = [part('end_rod', '~ ~ ~', (0.2, 0.2, 0.2), 0.15, 20)]
    out += [dust(col, 1.0, f'^{num(1.2 * x, 3)} ^ ^{num(1.2 * z, 3)}', (0, 0, 0), 1) for x, z in RING16]
    return out


# ===== H1 block, part 2 of 2 (lane H1c; hr_design §2.1-§2.2, §5.1): the presets of the rebuilt fight ======================
# flash_blue, ult_web, ult_burst, sky_mark, sky_pillar, qi_beam (api.KIT_PRESETS_HR). No new sprite: the blue sphere is the
# back-blink's bubble tinted blue, the lines / beams / columns are the neutral light_column sprite tinted (qline, col_face,
# light_column kinds), so the items atlas does not grow. Their demos: _demos() ("H1 block"); the sounds parry_cue,
# flash_blue, ult_cut1, ult_cut2, sky_pillar are api.KIT_SOUND_RECIPES (fx/snd/<name>).
BLUE = rgb('#3A86FF')
BLUE_MID = rgb('#62A8FF')
BLUE_PALE = rgb('#A9D6FF')
PINK_HOT = rgb('#FFE2F3')
PINK_GLOW = rgb('#FF7FD2')
FLASH_YELLOW_T = 4                     # the yellow ring's ticks before it turns blue (hr_design §2.1)


@preset('flash_blue', 'The blue unparriable flash (P-blue; at the head anchor, between follow_on / follow_off so it stays on her; a block '
        f'behind her as the camera sees her: 12-22f): the yellow tell\'s sphere and flare for {FLASH_YELLOW_T} t, then a translucent blue sphere '
        '(2.6 b, two rims laid together) with a bold star in it for {t} ticks that swells once more over its last 5 t (the lunge follows); '
        'blue motes.',
        pre=['$scoreboard players set #a hrFx $(t)', 'execute if score #a hrFx matches ..7 run scoreboard players set #a hrFx 8',
             f'execute store result storage {PA}.t int 1 run scoreboard players get #a hrFx',
             'scoreboard players remove #a hrFx 1',
             f'execute store result storage {PA}.d2 int 1 run scoreboard players get #a hrFx'])
def _p_flash_blue():
    # 12-22f: behind her (TELL_Z), as the yellow tell: the discs used to stand in her middle, the yellow one's edge across her chin, the
    # blue one tinting one half of her face and body and not the other, the ends of the star's rays sticking out of her cheek and hat
    y, z = FLASH_YELLOW_T, TELL_Z
    back = dict(bb='center', off=(0, 0, z))
    near = dict(bb='center', off=(0, 0, z + NEAR[2]))
    return [card('yellow_tell_0', '~ ~ ~', s0=0.6, s1=2.2, life=y + 1, fade=1, dur=3, **back),      # (12-22f: 1.5 -> 2.2 b, seen round her hat)
            card('yellow_tell_1', '~ ~ ~', s0=(0.6, 1.0, 1.0), s1=(1.8, 1.3, 1.0), life=y + 1, fade=1, dur=3, **near),
            # round V (v_brief §3 VB 2; review v C5: a 25-30 px orb half hidden by the avatar's head): the sphere 1.8 -> 2.6 b and
            # a bold blue star inside it (12-22f: 1.3 -> 2.2 b, its rays reach out beside her)
            mac(card('blink_bubble', '~ ~ ~', s0=1.8, s1=2.6, life='$(t)', fade=2, dly=y, dur=3, col=BLUE, **back)),
            mac(card('blink_bubble', '~ ~ ~', s0=1.9, s1=2.7, life='$(t)', fade=2, dly=y, dur=3, col=BLUE_MID, **near)),
            mac(card('blink_bubble', '~ ~ ~', s0=2.6, s1=3.1, life=5, fade=2, dly='$(d2)', dur=2, col=BLUE_PALE, **near)),
            mac(card('sw_head', '~ ~ ~', bb='center', off=(0, 0, z + NEARER[2]), s0=1.2, s1=2.2, life='$(t)', fade=2, dly=y, dur=3, col=BLUE_MID)),
            dust((0.23, 0.53, 1.0), 0.7, '~ ~ ~', (0.6, 0.7, 0.6), 10), part('electric_spark', '~ ~ ~', (0.5, 0.6, 0.5), 0.3, 8)]


@preset('hit_cut', '12-22f: her blade has cut the player (at the avatar\'s chest, before it on the camera\'s side): a white-hot, crimson-edged '
        'cut {roll} degrees off the horizontal across the body, wide for 2 t, then drawn out into a hair within 4; a small star where it '
        'crosses, crimson motes.',
        # (the star has four rays: a quarter turn less is the same star, and keeps its upper ray up: its light)
        pre=[f'$data modify storage {PA}.roll set value $(roll)', '$scoreboard players set #a hrFx $(roll)',
             'execute if score #a hrFx matches 46.. run scoreboard players remove #a hrFx 90',
             'execute if score #a hrFx matches ..-46 run scoreboard players add #a hrFx 90',
             f'execute store result storage {PA}.star int 1 run scoreboard players get #a hrFx'])
def _p_hit_cut():
    # #hold: its first state stands for two ticks. Between two of its own ticks the client keeps only the newest state of a display, and
    # the tick of a hit is a long one: read together with the next server tick, a card that thins from its first tick on was a hair from
    # its birth (seen in the real client: a1, a3)
    return [f'scoreboard players set #hold {OBJ} 1',
            mac(card('hit_cut', '~ ~ ~', bb='center', roll='$(roll)', s0=(1.25, 1.15), s1=(1.95, 0.06), life=6, dur=4)),
            f'scoreboard players set #hold {OBJ} 0',
            mac(card('sw_head', '~ ~ ~', bb='center', roll='$(star)', s0=0.4, s1=0.95, off=NEAR, life=4, fade=2, dur=1, col=rgb('#FF9AA8'))),
            dust(DUSTC[4], 0.7, '~ ~ ~', (0.22, 0.3, 0.22), 8), part('electric_spark', '~ ~ ~', (0.2, 0.25, 0.2), 0.6, 6)]


KICK_YAW = radial(4, 57)


@preset('kick_dust', '12-22f: the ground answers her weight (a leap\'s take-off, a dash\'s first step, a landing; at her feet on the '
        'floor): four low puffs of pale dust pushed out {r} (tenths) over the floor, a few chips of grass; gone after 11 t.',
        conv=(('r', 'r', None),))
def _p_kick_dust():
    rnd = RND(61)
    return outward([drift(yaw, 6 + 6 * (k % 2), h=0.17, s0=0.5, s1=round(rnd.uniform(0.85, 1.05), 2), life=10 + k % 2, fade=6, dur=4, col=DUST_GROUND,
                          roll=rnd.randint(-12, 12)) for k, yaw in enumerate(KICK_YAW)], '$(r)') + \
        [blockp('short_grass', '~ ~0.1 ~', (0.3, 0.05, 0.3), 0.12, 8)]


@preset('dash_petals', '12-22f: a dash stirs up the petals that lie on the field (at its start on the floor, rotated along it): cherry leaves '
        'at five places over its {len} tenths, a few chips of grass between them; particles only.',
        conv=tuple((f'p{k}', 'len', round(0.1 * (k + 0.5) / 5, 3)) for k in range(5)))
def _p_dash_petals():
    return [mac(part('cherry_leaves', f'^ ^0.35 ^$(p{k})', (0.35, 0.25, 0.35), 0.03, 3)) for k in range(5)] + \
        [mac(blockp('short_grass', f'^ ^0.1 ^$(p{k})', (0.25, 0.05, 0.25), 0.1, 3)) for k in (1, 3)]


def _web_lines():
    """the 12 cut lines of U (executor frame): (start x, start height, start z, heading deg, pitch up deg, length, side)
    - every line starts >= 0.5 b over the executor's level and climbs, so none dips under the floor; `side` = the side of
    the executor it passes (+1 its right), the way ult_burst throws it"""
    rnd = RND(57)
    out = []
    for k in range(12):
        yaw = 15 + 30 * k + rnd.uniform(-10, 10)
        off = rnd.uniform(1.5, 6.5) * (1 if k % 2 else -1)
        ln = rnd.uniform(30, 40)
        # low and nearly level: where they pass the executor they are 0.5-2.4 b up, under the F5 camera (3.4 b), so no line
        # crosses the lens as a screen-wide band
        h0, up = rnd.uniform(0.5, 1.4), rnd.uniform(0, 3)
        dx, dz = xz(1.0, yaw)
        px, pz = xz(1.0, yaw + 90)
        out.append((off * px - ln / 2 * dx, h0, off * pz - ln / 2 * dz, yaw, up, ln, 1 if off > 0 else -1))
    return out


WEB_LINES = _web_lines()
WEB_OVL = (2, 16, 2)                   # the screen overlay `web` beside ult_web {t:22}: in / hold / out (the module's K.ovl call;
#                                        the presets draw the world only, like every other preset)
# the web lies over the floor whatever the caller's height (lane H1 calls it at her body, 1.2 b up): fx/e/hgt gives the
# executor's height #h, the cards are made at the floor point under it
WEB_FLOOR = [f'function {FN}e/hgt', f'execute store result storage {PA}.dy double -0.01 run scoreboard players get #h {OBJ}']


def _on_floor(line):
    return '$execute positioned ~ ~$(dy) ~ run ' + (line[1:] if line.startswith('$') else line)


def _web_card(i, w, col, **kw):
    x, h, z, yaw, up, ln, _sd = WEB_LINES[i]
    return dict(kind='qline', pos=f'^{num(x, 2)} ^{num(h, 2)} ^{num(z, 2)}', rot=f'~{ang(yaw)} {ang(-up)}', col=col, **kw), w, ln


@preset('ult_web', 'U cut1, the "shattered glass" (at her body or the spot the cuts cross, at any height: the web is laid '
        'over the floor under the executor): 12 long pink-white cut lines (30-40 b, 0.16 b wide, four in a magenta glow) shoot '
        'through the arena round the executor in 2 t, low and nearly level (0.5-2.4 b over the floor where they pass it: under '
        'the F5 camera; none dips under the floor), and stay {t} ticks (to cut2, where ult_burst takes them over). The screen '
        'overlay `web` is the caller\'s (fx/hud/ovl).',
        pre=WEB_FLOOR + ['$scoreboard players set #a hrFx $(t)', 'execute if score #a hrFx matches ..4 run scoreboard players set #a hrFx 5',
             # the lines crack in over three ticks (dly 0 / 1 / 2) and all end at t: lives t0 = t, t1 = t - 1, t2 = t - 2
             f'execute store result storage {PA}.t0 int 1 run scoreboard players get #a hrFx',
             f'execute store result storage {PA}.t1 int 1 run scoreboard players remove #a hrFx 1',
             f'execute store result storage {PA}.t2 int 1 run scoreboard players remove #a hrFx 1'])
def _p_ult_web():
    out = []
    for i in range(len(WEB_LINES)):
        kw, w, ln = _web_card(i, 0.45, PINK_GLOW, life='$(t0)', dur=2, dly=0) if i % 3 == 0 else \
            _web_card(i, 0.16, PINK_HOT, life=f'$(t{i % 3})', dur=2, dly=i % 3)
        out.append(mac(card(s0=(w, w, round(ln * 0.12, 2)), s1=(w, w, round(ln, 2)), **{**kw, 'kind': 'qline' if i % 3 else 'qbeam'})))
    out += [dust(DUSTC[2], 1.4, '~ ~1.5 ~', (4.0, 1.5, 4.0), 30), part('electric_spark', '~ ~2 ~', (5.0, 2.0, 5.0), 0.1, 30)]
    return [_on_floor(x) for x in out]


@preset('ult_burst', 'U cut2 (the same executor as ult_web, as its {t} ends; laid over the floor like it): the 12 cut lines '
        'fly apart, each thrown 7-10 b sideways off the executor and upward while it thins and fades (8 t), twelve glass shards '
        'flung out, a white glint; the white overlay and burst_radial are the caller\'s.', pre=WEB_FLOOR)
def _p_ult_burst():
    rnd = RND(61)
    out = []
    for i, (_x, _h, _z, _yaw, _up, ln, sd) in enumerate(WEB_LINES):
        kw, w, ln = _web_card(i, 0.22, PINK_HOT if i % 3 else PINK_GLOW, life=9, fade=4, dur=7)
        # the card frame: +x = the line's left, +y up
        out.append(card(s0=(w, w, round(ln, 2)), s1=(0.1, 0.1, round(ln * 1.08, 2)), off=(0, 0, 0),
                        move=(round(-sd * rnd.uniform(7, 10), 2), round(rnd.uniform(0.5, 2.0), 2), 0),
                        **{**kw, 'kind': 'qline' if i % 3 else 'qbeam'}))
    out += [fly(f'shards_{k % 2}', yaw, rnd.uniform(10, 50), rnd.uniform(5.0, 8.0), h=1.4, s0=0.7, s1=1.1, life=10, fade=4,
                col=PINK_HOT, roll=rnd.randint(-60, 60)) for k, yaw in enumerate(radial(12, 10))]
    out.append(card('glint_0', '~ ~1.4 ~', bb='center', s0=1.0, s1=3.6, life=5, fade=2, col=WHITE))
    out += [dust(DUSTC[2], 1.6, '~ ~1.5 ~', (5.0, 2.0, 5.0), 40), part('electric_spark', '~ ~2 ~', (4.0, 2.0, 4.0), 0.5, 50),
            blockp('amethyst_block', '~ ~1.5 ~', (3.0, 1.5, 3.0), 0.2, 20)]
    return [_on_floor(x) for x in out]


SKY_MARK_T, SKY_MARK_H, SKY_MARK_W = 7, 12.0, 2.0


@preset('sky_mark', 'P-q the sky mark (video 257.00, the one ground mark of the footage; at the lock point on the floor, '
        f'rotated as the aim): a thin vertical light line from {SKY_MARK_H:.0f} b up down to the point (a white core in a pink '
        f'glow) and a {SKY_MARK_W:.0f}-b pink flash line across the aim at the feet (0.15 b over the floor), {SKY_MARK_T} t. '
        'Lines only: never an area on the floor (hr_design §8.6).')
def _p_sky_mark():
    h, w, t = SKY_MARK_H, SKY_MARK_W, SKY_MARK_T
    # (the mark stands on the player: 3.5 b before the F5 lens, so the line is kept thin: a 0.1-b core in a 0.35-b glow)
    return [card('col_face', '~ ~ ~', bb='vertical', s0=(0.16, h, 0.16), s1=(0.4, h, 0.4), off=NEAR, life=t, fade=2, dur=2, col=WHITE),
            card('col_face', '~ ~ ~', bb='vertical', s0=(0.5, h, 0.5), s1=(1.4, h, 1.4), life=t, fade=2, dur=2, col=PINK_GLOW),
            card('qbeam', f'^{num(w / 2)} ^0.15 ^', '~90 0', s0=(0.1, 0.1, w), s1=(0.26, 0.26, w), life=t, fade=2, dur=2,
                 col=PINK_GLOW),
            card('glint_0', '~ ~0.15 ~', bb='center', s0=0.3, s1=0.9, life=4, fade=2, col=PINK_HOT),
            dust(DUSTC[2], 1.0, '~ ~0.2 ~', (0.6, 0.05, 0.6), 8), part('electric_spark', '~ ~4 ~', (0.05, 2.5, 0.05), 0.0, 12)]


SKY_PILLAR_H = 16.0


@preset('sky_pillar', 'P-q the sky pillar of radius {r} (tenths; at the lock point on the floor, the hit tick): a pink-white '
        f'light column {SKY_PILLAR_H:.0f} b tall (a glow of 0.8 r, a pale one of 0.4 r and a white core of 0.15 r in it, column(): it lands '
        'on the player, 3.5 b before the F5 lens), a pink shock ring of radius r on the floor (a hit effect at the contact tick), a white glint, sparks along it.',
        conv=(('sn', 'r', 0.1), ('s3', 'r', 0.03), ('pd', 'r', 0.04), *((f'{n}{i}', 'r', round(0.4 * w * f, 4)) for i, w in enumerate((0.8, 0.4, 0.15))
                                                                    for n, f in (('v', 0.35), ('w', 1.0)))))
def _p_sky_pillar():
    h = SKY_PILLAR_H
    return [*map(mac, column(h, *((f'$(v{i})', f'$(w{i})', c) for i, c in enumerate((rgb('#FF9ADA'), rgb('#FFD6EE'), WHITE))))),
            mac(card('dive_impact', '^ ^0.05 ^', '~ 0', spin=50, s0=('$(s3)', 1, '$(s3)'), s1=('$(sn)', 1, '$(sn)'), life=9, fade=4,
                     dur=3, col=PINKW)),
            card('glint_0', '~ ~1.0 ~', bb='center', s0=1.0, s1=3.2, life=4, fade=2, col=WHITE),
            mac(dust(DUSTC[2], 1.5, '~ ~0.3 ~', ('$(pd)', 0.2, '$(pd)'), 30)),
            part('electric_spark', '~ ~4 ~', (0.4, 3.0, 0.4), 0.3, 40)]


BEAM_PITCH = 35                        # degrees down: the design's beam, used when the caller's rotation is level
BEAM_MIN_H = 250                       # hundredths: ... and the executor is at least this far over the floor (she is in the air)
BEAM_LOW = 105                         # hundredths more than qi_line's margin (0.32): the beam's centre line ends 1.37 b up, its
#                                        2.6-b body over the floor at any pitch
BEAM_W = 26                            # tenths: the body's width; narrower where the executor is lower than half of it
BAND_Y = 135                           # hundredths: the ground band's centre line over the floor (half of BEAM_W + 0.05)


@preset('qi_beam', 'P-q / P-n the sword-qi beam of length {len} (tenths): a broad magenta beam (2.6 b) with a white '
        'heart (one card, 12-22f; 0.4 of its length at the call, all of it 2 t later), fades by 9 t; sparks along it. Three '
        'forms by the call. (1) Aimed (P-q: at her blade or chest in the air, `facing` the lock, looking down 10 deg or more): '
        f'from the executor along its facing. (2) Level from {BEAM_MIN_H / 100:.1f} b or more over the floor: from the '
        f'executor, drawn {BEAM_PITCH} deg down. In both the length is cut where the body would reach the floor '
        f'(fx/e/clamp_line). (3) Level from lower (P-n: at the lock point, turned along the band): the band on the ground, '
        f'CENTRED on the executor ({{len}} / 2 each way: a line hazard through the lock), laid {BAND_Y / 100:.2f} b over the '
        'floor at full width whatever the call\'s height, shot from its near end to its far end.',
        conv=(('l', '#r', 0.1), ('l1', '#r', 0.04), ('p1', '#r', 0.033), ('p2', '#r', 0.066), ('p3', '#r', 0.095)),
        pre=[f'function {FN}e/hgt',
             # form 3, the ground band: #b = len / 2 back (twentieths below), the executor's height taken as BAND_Y (dy lifts
             # / lowers the cards there; the width rule below then gives the full BEAM_W)
             '$scoreboard players set #b hrFx $(len)', f'scoreboard players set #a hrFx {BAND_Y}',
             'scoreboard players operation #a hrFx -= #h hrFx',
             f'execute unless score #pt hrFx matches ..9 run scoreboard players set #b hrFx 0',
             f'execute if score #h hrFx matches {BEAM_MIN_H}.. run scoreboard players set #b hrFx 0',
             'execute if score #b hrFx matches 0 run scoreboard players set #a hrFx 0',
             f'execute unless score #b hrFx matches 0 run scoreboard players set #h hrFx {BAND_Y}',
             f'execute store result storage {PA}.dy double 0.01 run scoreboard players get #a hrFx',
             f'execute store result storage {PA}.bk double 0.05 run scoreboard players get #b hrFx',
             # #m = the body's width (tenths): 2 (h - 0.05), at most BEAM_W (a level beam called low keeps over the floor)
             'scoreboard players operation #m hrFx = #h hrFx', 'scoreboard players remove #m hrFx 5',
             'scoreboard players operation #m hrFx *= #c2 hrFx', 'scoreboard players operation #m hrFx /= #c10 hrFx',
             f'execute if score #m hrFx matches {BEAM_W + 1}.. run scoreboard players set #m hrFx {BEAM_W}',
             'execute if score #m hrFx matches ..5 run scoreboard players set #m hrFx 6',
             # (written here: fx/e/clamp_line below works in #m)
             *[f'execute store result storage {PA}.{k} float {num(sc, 7)} run scoreboard players get #m hrFx'
               for k, sc in (('w', 0.1), ('w0', 0.046))],
             f'execute if score #pt hrFx matches ..9 if score #h hrFx matches {BEAM_MIN_H}.. run scoreboard players set #pt hrFx '
             f'{BEAM_PITCH}',
             'execute if score #pt hrFx matches ..-1 run scoreboard players set #pt hrFx 0',
             f'execute store result storage {PA}.pt int 1 run scoreboard players get #pt hrFx',
             # (45 deg and more down: the kind that is lit from its near end)
             f'data modify storage {PA}.kd set value "qbeam"', f'execute if score #pt hrFx matches 45.. run data modify storage {PA}.kd set value "qbeamd"',
             '$scoreboard players set #r hrFx $(len)', f'scoreboard players remove #h hrFx {BEAM_LOW}',
             f'function {FN}e/clamp_line'])
def _p_qi_beam():
    rot = '~ $(pt)'
    org = 'execute positioned ~ ~$(dy) ~ positioned ^ ^ ^-$(bk) '       # (the context is levelled: the band's near end)
    aim = org + 'rotated ~ $(pt) run '

    def at(line):
        return org + 'run ' + line
    return [mac(at(card('$(kd)', '^ ^ ^', rot, s0=('$(w0)', '$(w0)', '$(l1)'), s1=('$(w)', '$(w)', '$(l)'), life=9, fade=4, dur=1,
                        col=MAGENTA))),
            mac(aim + dust(DUSTC[2], 1.5, '^ ^ ^$(p1)', (0.5, 0.5, 0.5), 10)),
            mac(aim + dust(DUSTC[2], 1.5, '^ ^ ^$(p2)', (0.5, 0.5, 0.5), 10)),
            mac(aim + dust(DUSTC[1], 1.5, '^ ^ ^$(p3)', (0.6, 0.6, 0.6), 12)),
            mac(aim + part('electric_spark', '^ ^ ^$(p2)', (0.8, 0.8, 0.8), 0.1, 10)),
            mac(aim + part('electric_spark', '^ ^ ^$(p3)', (0.5, 0.3, 0.5), 0.4, 6))]
# ===== end of the H1 block, part 2 ==========================================================================================


assert set(PRESETS) == set(api.KIT_PRESETS), set(PRESETS) ^ set(api.KIT_PRESETS)
PRESETS = {k: PRESETS[k] for k in api.KIT_PRESETS}   # api order
SPLIT_CS = {'ev_take': (1, 2)}         # the c variants a split preset has (default: all five)

# ----------------------------------------------------------------------------- props (api.KIT_PROPS)
FOLLOW_STAY = f'{TAG}fs'               # followers that keep their own spot and go with their lead (the seat rock's items)
STAY_EVERY = 10                        # V2 (HR-52): their check's period (e/stay_t; not in the per-tick prop chain)
DISC_SCALE = api.DISC['hr']            # the flat unit-radius disc card x 1.4 = the hazard's half width
# I1b (requests s1k-3 / s2b-4): the halo's bright looks p1b / p2b are the same sprites HALO_BRIGHT x brighter than p1 / p2.
# A custom_model_data tint only multiplies (white = the sprite as painted), so p1 / p2 carry the tint 1 / HALO_BRIGHT
# (212 = 0xD4D4D4) and p1b / p2b the white one.
HALO_BRIGHT = 1.2
HALO_TINT = round(255 / HALO_BRIGHT) * 0x010101
PROPS = {
    # name -> (doc, {look: (kind or None (hidden), scale[, tint])}, billboard, anim ('d' disc spin / 'p' petal rock / None))
    'disc': ('A7 moon disc (R2, A13): one flat lilac disc card on the projectile display (radius 1.4 = the hazard\'s half '
             'width), horizontal, spinning 30 deg per tick (quarter turns over 3 t), facing its flight (the display\'s yaw).',
             {None: ('disc_0', DISC_SCALE)}, 'fixed', 'd'),
    'petal_big': ('CS1 the big red petal (0.8 b, the caller turns it to face the player each tick; it rocks slowly): {look} '
                  'whole / cut (a glowing line across) / split (the halves apart).',
                  {'whole': ('petal_big_0', 0.8), 'cut': ('petal_big_1', 0.8), 'split': ('petal_big_2', 0.8)}, 'fixed', 'p'),
    'moon_halo': ('The halo card 1 b in front of the block moon (12.4 b, facing the arena as the caller turned it; its centre '
                  'clear, the block disc shows through): {look} p1 white-blue / p2 red / off (hidden) / p1b, p2b = p1, p2 about '
                  '20 % brighter (CS0 E3, the CS4 moon gaze).',
                  {'p1': ('moon_halo_0', 12.4, HALO_TINT), 'p2': ('moon_halo_1', 12.4, HALO_TINT), 'off': (None, 0.0),
                   'p1b': ('moon_halo_0', 12.4), 'p2b': ('moon_halo_1', 12.4)}, 'fixed', None),
    'lotus': ('A lotus flower on the pond (the water surface; 0.9 b, standing, turning to the viewer): {look} bud (closed, pale '
              'pink, P1) / bloom (open crimson, P2).', {'bud': ('lotus_0', 0.9), 'bloom': ('lotus_1', 0.9)}, 'vertical', None),
    'seat_rock': ('CS0 her seat: a low flat stone (vanilla tuff, 1.2 x 0.24 x 0.64 b, its top 0.24 b over the display (under her '
                  'thighs, behind her heels): no collision) and on it {look}: bottle = the rice-wine bottle on her left, bare = the stone alone, set = the bottle '
                  'and the cup on her right (item displays the kit keeps with the stone: bare drops them at once, a killed stone\'s '
                  f'go within {STAY_EVERY} t; the module re-looks it bare before it kills it).',
                  {'bottle': ('rock', 1.0), 'bare': ('rock', 1.0), 'set': ('rock', 1.0)}, 'fixed', None),
}
assert set(PROPS) == set(api.KIT_PROPS) and all(set(v[1]) == set(api.KIT_PROPS[k].get('look', (None,))) or k == 'disc'
                                                for k, v in PROPS.items())
# S2d (request s2d-2): the stone under her thighs (top 0.24 b = their underside, hip 0.385 b), its front face 0.135 b in front
# of her anchor (clear of her shins), its back 0.505 b behind; the bottle 0.30 b tall, the cup 0.15 b wide
SEAT = {'rock': ('minecraft:tuff', (0.0, 0.12, -0.185), (1.2, 0.24, 0.64)),
        # 12-22f: the very bottle and cup she takes up (her rig's models, pivot = the base's centre): a potion bottle of blue glass and a
        # wooden bowl stood there and turned into white porcelain in her hand
        'bottle': ('rlk:mboss/scarlet/bottle', (0.42, 0.24, -0.15)),
        'cup': ('rlk:mboss/scarlet/cup', (-0.42, 0.24, -0.15))}
DISC_Q = ['[0f,0f,0f,1f]', '[0f,0.7071068f,0f,0.7071068f]', '[0f,1f,0f,0f]', '[0f,0.7071068f,0f,-0.7071068f]']

# ----------------------------------------------------------------------------- writer
HEADER = '# Generated by tools/build_mboss_hr_fx.py (홍련 fx kit) - edit the generator, not this file.\n'
E = FN + 'e/'
SEL = f'@e[type=minecraft:item_display,tag={TAG}'
FAKE = ('#n', '#na', '#ni', '#ser', '#now', '#now2', '#wd', '#c2', '#col', '#roll', '#spin', '#life', '#fade', '#dly', '#dur', '#hit',
        '#pool', '#a', '#b', '#c', '#k', '#t', '#it', '#f', '#h', '#pt', '#fl', '#m', '#r', '#p', '#o', '#i', '#j', '#ly',
        '#n2', '#g', '#on', '#sk', '#l', '#lid', '#at', '#af', '#lnW', '#lnA', '#lnE', '#ovH', '#ovE', '#oi', '#oh', '#oo',
        '#demo', '#dt', '#s', '#d', '#my', '#mz', '#ny', '#nz', '#cm1', '#c3', '#c4', '#c26', '#c90', '#c10', '#c20', '#c36', '#c100', '#c115', '#c360', '#c1000',
        '#c104', '#c5', '#fm', '#sw', '#tx', '#ty', '#keep', '#fol', '#fx', '#fy', '#fz', '#ovS', '#ovI',   # F2
        '#rx', '#ry', '#rz', '#ra', '#rb', '#bx', '#by', '#bz',                                    # F2 round 1 (e/rollv)
        '#out', '#hold', '#t2')                                              # 12-22f (e/out, e/born, e/age_ai)
# F2: the init version (2: the face-mode crescent table, the overlay fade steps, the keep / follow switches, #c104): a world
# whose storage holds an older kit's init runs e/init again at the first call (the tables are rewritten, the objectives exist);
# 3 (12-22f): the objectives hrFxX / hrFxZ; 4: no text any more, the warning bar an older kit left on goes (hud/warn makes it anew)
INIT_V = 4
INIT = f'execute unless data storage {STO} fx{{init:{INIT_V}b}} run function {E}init'
NEG_LIT = re.compile(r'scoreboard players (add|remove) \S+ \S+ -')


class Writer:
    def __init__(self, dp):
        self.root = Path(dp) / FDIR
        self.files = {}

    def w(self, rel, lines):
        text = '\n'.join(lines) if not isinstance(lines, str) else lines.strip('\n')
        for i, line in enumerate(text.split('\n'), 1):
            s = line.lstrip()
            if s.startswith('$'):
                assert '$(' in s, f'{rel}:{i} macro line without $(var): {s[:90]}'
            elif '$(' in s and not s.startswith('#'):
                raise AssertionError(f'{rel}:{i} $(var) in a non-macro line: {s[:90]}')
            assert not NEG_LIT.search(s), f'{rel}:{i} negative add/remove literal: {s[:90]}'
        assert rel not in self.files, rel
        self.files[rel] = HEADER + text + '\n'

    def flush(self):
        removed = 0
        for d in OWNED_DIRS:
            p = self.root / d
            if p.exists():
                for f in sorted(p.rglob('*.mcfunction')):
                    if f.relative_to(self.root).with_suffix('').as_posix() not in self.files:
                        f.unlink()
                        removed += 1
                for f in sorted(p.rglob('*'), reverse=True):
                    if f.is_dir() and not any(f.iterdir()):
                        f.rmdir()
                if p.is_dir() and not any(p.iterdir()):
                    p.rmdir()
        for name in OWNED_FILES:
            f = self.root / f'{name}.mcfunction'
            if f.exists() and name not in self.files:
                f.unlink()
                removed += 1
        for rel, text in self.files.items():
            top = rel.split('/')[0]
            assert top in OWNED_DIRS or rel in OWNED_FILES, rel
            p = self.root / f'{rel}.mcfunction'
            p.parent.mkdir(parents=True, exist_ok=True)
            if not p.exists() or p.read_text(encoding='utf-8') != text:
                p.write_text(text, encoding='utf-8')
        return removed


def engine(W):
    W.w('card', [
        '# Spawn one painted fx card at pos, rotated rot (relative to the executing context), into the fx pool.',
        '# {kind, pos:"^x ^y ^z", rot:"~ ~", bb:fixed|center|vertical|horizontal, roll:<deg, about local z>,',
        '#  spin:<deg over the main interpolation, -170..170, about the card normal (y for flat / cross)>,',
        '#  s0:<start size>, s1:<end size>, move:"dx,dy,dz" (end offset, display frame: +x left, +y up, +z forward),',
        '#  life:<ticks>, fade:<shrink-out ticks>, col:<RGB int tint, 16777215 = the painted colours>}.',
        f'# Never skipped: the ager keeps the newest {CAP_FX} fx cards (the oldest go).', INIT,
        f'$data modify storage {STO} fx.a set value {{kind:"$(kind)",pos:"$(pos)",rot:"$(rot)",bb:"$(bb)",'
        's0:"$(s0)f,$(s0)f,$(s0)f",s1:"$(s1)f,$(s1)f,$(s1)f",off:"0f,0f,0f",move:"$(move)",col:$(col),col2:-1,'
        f'ax:"0f,0f,1f",tg:"{TAG}_c",tpd:0}}',
        f'$data modify storage {STO} fx.a.ax set from storage {STO} fx.ax.$(kind)',
        f'$scoreboard players set #roll {OBJ} $(roll)',
        f'$scoreboard players set #spin {OBJ} $(spin)',
        f'$scoreboard players set #life {OBJ} $(life)',
        f'$scoreboard players set #fade {OBJ} $(fade)',
        f'scoreboard players set #dly {OBJ} 0',
        f'scoreboard players set #dur {OBJ} 0',
        f'scoreboard players set #hit {OBJ} -1',
        f'scoreboard players set #pool {OBJ} 0',
        f'function {E}make',
    ])
    W.w('cardx', [
        '# card with every option: s0 / s1 as "xf,yf,zf" vectors, off:"xf,yf,zf" (static start translation), move',
        '# (the END translation), dly:<ticks hidden before it shows>, dur:<ticks of the main interpolation, 0 = up to',
        '# the fade>, hit:<ticks after the call when the tint becomes col2, -1 = never>, col2:<RGB int>, pl:<pool: 0 fx',
        f'# (cap {CAP_FX}), 1 ambient (cap {CAP_AMB}), 2 afterimage (cap {CAP_AI})>, tg:<the pool tag {TAG}_c / _a / _i>.',
        INIT, f'$scoreboard players set #pool {OBJ} $(pl)',
        f'$data modify storage {STO} fx.a set value {{kind:"$(kind)",pos:"$(pos)",rot:"$(rot)",bb:"$(bb)",'
        's0:"$(s0)",s1:"$(s1)",off:"$(off)",move:"$(move)",col:$(col),col2:$(col2),ax:"0f,0f,1f",tg:"$(tg)",tpd:0}',
        f'$data modify storage {STO} fx.a.ax set from storage {STO} fx.ax.$(kind)',
        f'$scoreboard players set #roll {OBJ} $(roll)',
        f'$scoreboard players set #spin {OBJ} $(spin)',
        f'$scoreboard players set #life {OBJ} $(life)',
        f'$scoreboard players set #fade {OBJ} $(fade)',
        f'$scoreboard players set #dly {OBJ} $(dly)',
        f'$scoreboard players set #dur {OBJ} $(dur)',
        f'$scoreboard players set #hit {OBJ} $(hit)',
        f'function {E}make',
    ])
    W.w('e/make', [
        f'# Internal: storage {STO} fx.a (kind pos rot bb s0 s1 off move col col2 ax tg tpd) + #roll #spin #life #fade',
        '# #dly #dur #hit #pool (0 fx, 1 ambient, 2 afterimage) -> one card with the next spawn serial (hrFxQ). The stage',
        '# clock is gametime + 1 (the fg kit\'s first-tick fix): the ager (fx/e/world, a 1t schedule) runs at the END of',
        '# this server tick with gametime already + 1, so the main interpolation starts in the next server tick and the',
        '# client animates it. Stages: shows at clock + dly, interpolates from clock + dly + 1 over dur ticks, recolours',
        '# at clock + hit, shrinks over the last fade ticks, removed at clock + dly + life.',
        f'scoreboard players add #ser {OBJ} 1',
        f'execute if score #pool {OBJ} matches 0 run scoreboard players add #n {OBJ} 1',
        f'execute if score #pool {OBJ} matches 1 run scoreboard players add #na {OBJ} 1',
        f'execute if score #pool {OBJ} matches 2 run scoreboard players add #ni {OBJ} 1',
        f'execute if score #life {OBJ} matches ..1 run scoreboard players set #life {OBJ} 2',
        f'execute if score #fade {OBJ} matches ..-1 run scoreboard players set #fade {OBJ} 0',
        f'execute if score #dly {OBJ} matches ..-1 run scoreboard players set #dly {OBJ} 0',
        f'scoreboard players operation #wd {OBJ} = #life {OBJ}',
        f'scoreboard players remove #wd {OBJ} 2',
        f'scoreboard players operation #fade {OBJ} < #wd {OBJ}',
        f'scoreboard players operation #wd {OBJ} = #life {OBJ}',
        f'scoreboard players operation #wd {OBJ} -= #fade {OBJ}',
        f'scoreboard players remove #wd {OBJ} 1',
        f'execute if score #dur {OBJ} matches 1.. run scoreboard players operation #wd {OBJ} = #dur {OBJ}',
        f'execute if score #wd {OBJ} matches ..0 run scoreboard players set #wd {OBJ} 1',
        f'execute if score #spin {OBJ} matches 171.. run scoreboard players set #spin {OBJ} 170',
        f'execute if score #spin {OBJ} matches ..-171 run scoreboard players set #spin {OBJ} -170',
        f'execute store result storage {STO} fx.a.rr float 0.017453292 run scoreboard players get #roll {OBJ}',
        f'execute store result storage {STO} fx.a.sr float 0.017453292 run scoreboard players get #spin {OBJ}',
        f'execute store result storage {STO} fx.a.d int 1 run scoreboard players get #wd {OBJ}',
        f'execute store result storage {STO} fx.a.f int 1 run scoreboard players get #fade {OBJ}',
        f'execute store result score #col {OBJ} run data get storage {STO} fx.a.col2',
        f'data modify storage {STO} fx.a.z set from storage {STO} fx.a.s0',
        f'execute if score #dly {OBJ} matches 1.. run data modify storage {STO} fx.a.z set value "0f,0f,0f"',
        f'execute if score #fol {OBJ} matches 1.. run data modify storage {STO} fx.a.tpd set value 1',
        f'execute if score #out {OBJ} matches 1.. store result storage {STO} fx.a.tpd int 1 run scoreboard players get #wd {OBJ}',
        f'execute if score #out {OBJ} matches 1.. store result storage {STO} fx.a.d int 1 run scoreboard players get #life {OBJ}',      # (a puff swells all its life)
        f'function {E}spawn with storage {STO} fx.a',
        'execute store result score #now ' + OBJ + ' run time query gametime', 'scoreboard players operation #now ' + OBJ + ' -= #btLag cb',
        f'scoreboard players add #now {OBJ} 1',
        f'execute as {SEL}_new,limit=1] run function {E}born',
        f'tag {SEL}_new] remove {TAG}_new',
        f'schedule function {E}world 1t replace',
    ])
    end_tr = ('translation:[$(move)],left_rotation:{angle:$(rr)f,axis:[0f,0f,1f]},scale:[$(s1)],'
              'right_rotation:{angle:$(sr)f,axis:[$(ax)]}')
    W.w('e/spawn', [
        f'# Internal (macro, storage {STO} fx.a): the item_display; the stage snapshots ride on its item.',
        f'$summon minecraft:item_display $(pos) {{Tags:["{TAG}","{TAG}_new","rlk_room","rlk_mb_aux","$(tg)"],'
        'billboard:"$(bb)",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,'
        'teleport_duration:$(tpd),interpolation_duration:0,transformation:{translation:[$(off)],'
        'left_rotation:{angle:$(rr)f,axis:[0f,0f,1f]},scale:[$(z)],right_rotation:[0f,0f,0f,1f]},'
        f'item:{{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"{NS_TEX}$(kind)",'
        '"minecraft:custom_model_data":{colors:[$(col)]},"minecraft:custom_data":{'
        'hrS:{start_interpolation:0,interpolation_duration:0,transformation:{scale:[$(s0)]}},'
        'hrG:{start_interpolation:0,interpolation_duration:$(d),transformation:{' + end_tr + '}},'
        'hrF:{start_interpolation:0,interpolation_duration:$(f),transformation:{scale:[0f,0f,0f]}},'
        'hrC:$(col2)}}}}',
        f'$execute positioned $(pos) rotated $(rot) run tp {SEL}_new,limit=1] ~ ~ ~ ~ ~',
    ])
    W.w('e/born', [
        '# Internal, as the new card: stage clock values (gametime + 1 based) in hrFxS hrFxG hrFxH hrFxK hrFxD, the serial.',
        f'scoreboard players operation @s hrFxQ = #ser {OBJ}',
        f'scoreboard players operation @s hrFxS = #now {OBJ}',
        f'scoreboard players operation @s hrFxS += #dly {OBJ}',
        'scoreboard players operation @s hrFxG = @s hrFxS',
        'scoreboard players add @s hrFxG 1',
        f'execute if score #hold {OBJ} matches 1 run scoreboard players add @s hrFxG 1',
        'scoreboard players operation @s hrFxD = @s hrFxS',
        f'scoreboard players operation @s hrFxD += #life {OBJ}',
        'scoreboard players operation @s hrFxK = @s hrFxD',
        f'scoreboard players operation @s hrFxK -= #fade {OBJ}',
        f'scoreboard players operation @s hrFxH = #now {OBJ}',
        f'scoreboard players operation @s hrFxH += #hit {OBJ}',
        f'tag @s add {TAG}_go',
        f'execute if score #dly {OBJ} matches 1.. run tag @s add {TAG}_sh',
        f'execute if score #fade {OBJ} matches 1.. run tag @s add {TAG}_fd',
        f'execute if score #hit {OBJ} matches 0.. if score #col {OBJ} matches 0.. run tag @s add {TAG}_hit',
        f'execute if score #keep {OBJ} matches 1 run tag @s add {KEEP}',
        f'execute if score #fol {OBJ} matches 1.. run function {E}born_f',
        f'execute if score #out {OBJ} matches 1.. run function {E}born_o',
    ])
    W.w('e/born_o', ['# Internal (12-22f), as a new puff that travels (drift()): its way in tenths of a block.', f'tag @s add {TAG}_out',
                     f'scoreboard players operation @s hrFxX = #out {OBJ}'])
    W.w('e/out', ['# Internal (12-22f, macro {s} = the share of its way in hundredths of a block per tenth), as a travelling puff: on along its own',
                  '# rotation (it is turned to the camera whatever its rotation is); the client glides it over its teleport_duration.',
                  f'$execute store result storage {STO} fx.o.d double $(s) run scoreboard players get @s hrFxX',
                  f'execute at @s run function {E}outf with storage {STO} fx.o'])
    W.w('e/outf', ['# Internal (12-22f), as a travelling puff at itself, args {d} blocks.', '$tp @s ^ ^ ^$(d)'])
    # 12-22f: the card keeps its place beside the lead too, not only its height: it used to jump to her axis on its first tick, so
    # the parry star made on a blade held out wide stood before her face (seen in the real client) and a flash left her chest
    W.w('e/born_f', ['# Internal (F2, HR-23), as a new card made between fx/follow_on and follow_off: it follows the lead #fol',
                     '# (hrFxL) at its own place beside it (hrFxX, hrFxY, hrFxZ: blocks x 100, world axes).',
                     f'tag @s add {FCARD}', f'scoreboard players operation @s hrFxL = #fol {OBJ}',
                     *[f'execute store result score @s hrFx{a} run data get entity @s Pos[{i}] 100' for i, a in enumerate('XYZ')],
                     *[f'scoreboard players operation @s hrFx{a} -= #f{a.lower()} {OBJ}' for a in 'XYZ']])
    W.w('e/fcard', ['# Internal (F2, HR-23), as a following card (each ager tick): to its own place beside its lead; a lead that',
                    '# is gone leaves the card where it is.',
                    f'scoreboard players operation #l {OBJ} = @s hrFxL',
                    f'execute as @e[tag={LEAD}] if score @s hrFxL = #l {OBJ} run tag @s add {TAG}_t',
                    f'execute unless entity @e[tag={TAG}_t,limit=1] run return 0',
                    *[f'execute store result storage {STO} fx.o.{a.lower()} double 0.01 run scoreboard players get @s hrFx{a}' for a in 'XYZ'],
                    f'execute at @e[tag={TAG}_t,limit=1] run function {E}fput with storage {STO} fx.o',
                    f'tag @e[tag={TAG}_t] remove {TAG}_t'])
    W.w('e/fput', ['# Internal (12-22f), as a following card at its lead, args {x, y, z}: to its place beside it.', '$tp @s ~$(x) ~$(y) ~$(z)'])
    W.w('e/world', [
        '# Ages the kit\'s cards and moonbeams once per tick while any is alive (scheduled from e/make and itself, so it runs',
        '# at the end of the server tick; no hook in rlk:tick), then keeps every pool at its cap (the oldest go). A dead',
        '# player clears every card (fx/clear) but the kept ones (F2, HR-17: the instant death\'s line and petals);',
        '# the following cards (F2, HR-23) go to their lead first.',
        f'execute unless entity @e[tag={TAG},limit=1] run return run function {E}zero',
        # VP beat: a tick the beat holds - nothing ages (the pools' counters too), the loop stays scheduled
        f'execute if score #btHold cb matches 1 run return run schedule function {E}world 1t replace',
        f'execute if entity @a[tag=player,scores={{dead=1}}] run function {FN}clear',
        f'execute as @e[type=minecraft:item_display,tag={FCARD}] run function {E}fcard',
        f'execute store result score #now {OBJ} run time query gametime', f'scoreboard players operation #now {OBJ} -= #btLag cb',
        f'execute as {SEL}] run function {E}age',
        f'execute as @e[type=minecraft:marker,tag={BEAM}] at @s run function {E}beam',
        f'execute store result score #n {OBJ} if entity {SEL}_c]',
        f'execute store result score #na {OBJ} if entity {SEL}_a]',
        f'execute store result score #ni {OBJ} if entity {SEL}_i]',
        f'execute if score #n {OBJ} matches {CAP_FX + 1}.. run function {E}cull_fx',
        f'execute if score #na {OBJ} matches {CAP_AMB + 1}.. run function {E}cull_am',
        f'execute if score #ni {OBJ} matches {CAP_AI + 1}.. run function {E}cull_ai',
        f'execute if entity @e[tag={TAG},limit=1] run schedule function {E}world 1t replace',
    ])
    W.w('e/zero', [f'scoreboard players set #n {OBJ} 0', f'scoreboard players set #na {OBJ} 0',
                   f'scoreboard players set #ni {OBJ} 0'])
    for pool, (_ix, ptag) in POOLS.items():
        cap = CAPS[pool]
        W.w(f'e/cull_{pool}', [
            f'# The {pool} pool is over its cap {cap}: the oldest cards go (the newest {cap} spawn serials stay). #k = the cards',
            '# to remove; the serial threshold #t starts at #ser - cap and steps down by the surplus while cards in the',
            '# window above it already expired (exact: #b = the cards at or below #t equals #k), at most 24 steps.',
            f'scoreboard players operation #k {OBJ} = {POOL_FP[pool]} {OBJ}', f'scoreboard players remove #k {OBJ} {cap}',
            f'scoreboard players operation #t {OBJ} = #ser {OBJ}', f'scoreboard players remove #t {OBJ} {cap}',
            f'scoreboard players set #it {OBJ} 0', f'function {E}cull_{pool}_i'])
        W.w(f'e/cull_{pool}_i', [
            f'# Internal: one threshold step of e/cull_{pool}.',
            f'execute store result storage {STO} fx.cu.t int 1 run scoreboard players get #t {OBJ}',
            f'function {E}cull_{pool}_n with storage {STO} fx.cu',
            f'scoreboard players add #it {OBJ} 1',
            f'execute if score #b {OBJ} <= #k {OBJ} run return run function {E}cull_{pool}_k with storage {STO} fx.cu',
            f'execute if score #it {OBJ} matches 24.. run return run function {E}cull_{pool}_k with storage {STO} fx.cu',
            f'scoreboard players operation #b {OBJ} -= #k {OBJ}',
            f'scoreboard players operation #t {OBJ} -= #b {OBJ}',
            f'function {E}cull_{pool}_i'])
        W.w(f'e/cull_{pool}_n', [f'# Internal (macro {{t}}): #b = the {pool} cards with a serial <= t.',
                                 f'$execute store result score #b {OBJ} if entity {SEL}_{ptag[len(TAG) + 1:]},'
                                 'scores={hrFxQ=..$(t)}]'])
        W.w(f'e/cull_{pool}_k', [f'# Internal (macro {{t}}): remove the {pool} cards with a serial <= t, recount.',
                                 f'$kill {SEL}_{ptag[len(TAG) + 1:]},scores={{hrFxQ=..$(t)}}]',
                                 f'execute store result score {POOL_FP[pool]} {OBJ} if entity {SEL}_{ptag[len(TAG) + 1:]}]'])
    W.w('e/age', [
        '# As one card (the stage clock in #now).',
        'execute unless score @s hrFxD = @s hrFxD run return run kill @s',
        f'execute if score #now {OBJ} >= @s hrFxD run return run kill @s',
        f'execute if entity @s[tag={TAG}_sh] if score #now {OBJ} >= @s hrFxS run function {E}show',
        f'execute if entity @s[tag={TAG}_go] if score #now {OBJ} >= @s hrFxG run function {E}go',
        f'execute if entity @s[tag={TAG}_hit] if score #now {OBJ} >= @s hrFxH run function {E}hit',
        f'execute if entity @s[tag={TAG}_fd] if score #now {OBJ} >= @s hrFxK run function {E}fade',
        f'execute if entity @s[tag={POOLS["ai"][1]}] run function {E}age_ai',
        f'execute if entity @s[tag={TAG}_out] run function {E}age_out',
    ])
    W.w('e/age_out', ['# As a travelling puff (drift()): it dissolves on its way, a frame every two ticks at the end of its life (12-22f; a puff that shrank',
                      '# looked like a pebble).',
                      f'scoreboard players operation #t2 {OBJ} = @s hrFxD', f'scoreboard players operation #t2 {OBJ} -= #now {OBJ}',
                      *[f'execute if score #t2 {OBJ} matches {t} run {new_model("@s", f"puff_{k}")}' for k, t in PUFF_AT.items()]])
    W.w('e/age_ai', ['# As an afterimage: it dissolves in place, a frame every two ticks (12-22f; a silhouette that shrank toward its feet looked',
                     '# like something being sucked into the floor).',
                     f'scoreboard players operation #t2 {OBJ} = #now {OBJ}', f'scoreboard players operation #t2 {OBJ} -= @s hrFxS',
                     *[f'execute if score #t2 {OBJ} matches {t} run {new_model("@s", f"afterimage_{k}")}' for k, t in ((1, 2), (2, 4))]])
    W.w('e/show', ['# a delayed card appears at its start size',
                   'data modify entity @s {} merge from entity @s item.components."minecraft:custom_data".hrS',
                   f'tag @s remove {TAG}_sh'])
    W.w('e/go', ['# start -> end transformation over dur ticks (client interpolation)',
                 'data modify entity @s {} merge from entity @s item.components."minecraft:custom_data".hrG',
                 f'execute if entity @s[tag={TAG}_out] run function {E}out {{s:0.07}}',
                 f'tag @s remove {TAG}_go'])
    W.w('e/hit', ['# the tint changes (the second colour: a dimming fade, a white-hot close). Through the item slot (new_model): an edit of its',
                  '# data would start its glide again from here.',
                  f'data modify storage {STO} fx.o.c set from entity @s item.components."minecraft:custom_data".hrC',
                  f'function {E}hit_c with storage {STO} fx.o', f'tag @s remove {TAG}_hit'])
    W.w('e/hit_c', ['# Internal, args {c} = the second colour.',
                    '$item modify entity @s contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[$(c)]}}}'])
    W.w('e/fade', ['# shrink to nothing over the last fade ticks (a travelling puff dissolves instead: it goes the rest of its way)',
                   f'execute unless entity @s[tag={TAG}_out] run data modify entity @s {{}} merge from entity @s item.components."minecraft:custom_data".hrF',
                   f'execute if entity @s[tag={TAG}_out] run function {E}out {{s:0.03}}',
                   f'tag @s remove {TAG}_fd'])
    spin_y = ','.join(f'{k}:"0f,1f,0f"' for k in ALL_KINDS if kind_info(k)[0] in SPIN_Y)
    gl = ','.join(f'{k}:"{glyph(k)}"' for k in GLYPHS)
    # F2 (HR-30): per overlay its glyphs from the faintest step to the full one (fx/hud/e/ov_tick picks [level - 1])
    gs = ','.join(f'{g}:[' + ','.join(f'"{glyph(f"{g}_{k}")}"' for k in range(1, OVL_STEPS)) + f',"{glyph(g)}"]'
                  for g in api.OVERLAYS)
    W.w('e/init', ['# Objectives, constants and tables of the kit (made by the first call; removed by fx/uninstall).',
                   f'scoreboard objectives add {OBJ} dummy', *[f'scoreboard objectives add {o} dummy' for o in OBJECTIVES],
                   *[f'scoreboard players set {fp} {OBJ} 0' for fp in ('#n', '#na', '#ni', '#lnA', '#ovH', '#ovE', '#keep', '#fol', '#out', '#hold')],
                   f'execute unless score #ser {OBJ} matches 1.. run scoreboard players set #ser {OBJ} 0',
                   *[f'scoreboard players set #c{v} {OBJ} {v}' for v in (2, 5, 10, 20, 36, 100, 104, 115, 360, 1000)],
                   f'scoreboard players set #cm1 {OBJ} -1', f'scoreboard players set #c3 {OBJ} 3',
                   f'scoreboard players set #c4 {OBJ} 4', f'scoreboard players set #c26 {OBJ} 26',
                   f'scoreboard players set #c90 {OBJ} 90',
                   '# spin axes (= the card normal) of the flat and cross kinds; face / lance kinds keep z (storage a default)',
                   f'data modify storage {STO} fx.ax set value {{{spin_y}}}',
                   f'# the floor (y x 100) the clamps measure from: the arena\'s ({FLOOR}); test/stage sets the demo floor',
                   f'data modify storage {STO} fx.fl set value {FLOOR * 100}',
                   '# the crescent floor clamp: the lowest point per mille per (pitch cell, roll cell), fx/e/clamp_arc',
                   f'data modify storage {STO} fx.low set value [I;{",".join(str(v) for v in LOW)}]',
                   '# the same for a slanted crescent standing across the aim (the face mode, F2 HR-12)',
                   f'data modify storage {STO} fx.lowf set value [I;{",".join(str(v) for v in LOWF)}]',
                   '# sin(0..90 deg) per mille (fx/e/sinf: the band clamp and its level sweep, the scarlet line clamp)',
                   f'data modify storage {STO} fx.sin set value [I;{",".join(str(v) for v in SIN)}]',
                   '# the full-screen glyphs of fx/hud/ovl (font rlk:mboss_hr) and their fade steps (F2, HR-30)',
                   f'data modify storage {STO} fx.gl set value {{{gl}}}',
                   f'data modify storage {STO} fx.gs set value {{{gs}}}',
                   f'data modify storage {STO} fx.hud set value {{warn:0b,skip:0b}}', f'bossbar remove {WARN_BAR}',
                   f'data modify storage {STO} fx.init set value {INIT_V}b'])
    W.w('e/hgt', ['# #h = the executor\'s height over the floor in hundredths (storage fx.fl = the floor y x 100), #pt = its',
                  '# pitch (degrees, + down).',
                  f'execute summon minecraft:marker run function {E}hgt_m',
                  f'execute store result score #fl {OBJ} run data get storage {STO} fx.fl',
                  f'scoreboard players operation #h {OBJ} -= #fl {OBJ}'])
    W.w('e/hgt_m', ['# Internal: as a marker summoned at the executor (summon takes no rotation: tp gives it the context\'s):',
                    'tp @s ~ ~ ~ ~ ~',
                    f'execute store result score #h {OBJ} run data get entity @s Pos[1] 100',
                    f'execute store result score #pt {OBJ} run data get entity @s Rotation[1]', 'kill @s'])
    W.w('e/clamp_arc', [
        '# Crescent floor clamp: #r reach (tenths), #p pitch (Minecraft), #o roll (degrees), #fm the face mode -> #ly the lift',
        '# (hundredths, <= ARC_LIFT) and #r = min(#r, 100 (h - 10 + ly) / LOW) so the crescent (bearings +-80 deg from the',
        '# aim, unit radius x reach) stays above the floor; LOW per mille from the table (fx.lowf in the face mode).',
        f'scoreboard players operation #i {OBJ} = #p {OBJ}', f'scoreboard players add #i {OBJ} 95',
        f'scoreboard players operation #i {OBJ} /= #c10 {OBJ}',
        f'execute if score #i {OBJ} matches ..-1 run scoreboard players set #i {OBJ} 0',
        f'execute if score #i {OBJ} matches 19.. run scoreboard players set #i {OBJ} 18',
        f'scoreboard players operation #j {OBJ} = #o {OBJ}', f'scoreboard players add #j {OBJ} 3785',
        f'execute if score #j {OBJ} matches ..-1 run scoreboard players set #j {OBJ} 0',
        f'scoreboard players operation #j {OBJ} %= #c360 {OBJ}', f'scoreboard players operation #j {OBJ} /= #c10 {OBJ}',
        f'scoreboard players operation #i {OBJ} *= #c36 {OBJ}', f'scoreboard players operation #i {OBJ} += #j {OBJ}',
        f'execute store result storage {STO} fx.q.i int 1 run scoreboard players get #i {OBJ}',
        f'execute unless score #fm {OBJ} matches 1 run function {E}lowf with storage {STO} fx.q',
        f'execute if score #fm {OBJ} matches 1 run function {E}lowg with storage {STO} fx.q',
        f'scoreboard players set #ly {OBJ} 0',
        f'execute if score #f {OBJ} matches ..0 run return 0',
        f'function {E}hgt', f'scoreboard players remove #h {OBJ} 10',
        f'execute if score #h {OBJ} matches ..0 run scoreboard players set #h {OBJ} 1',
        '# the lift: the crescent rises (up to ARC_LIFT hundredths) by what it would reach below the floor, the rest shrinks it',
        f'scoreboard players operation #ly {OBJ} = #r {OBJ}', f'scoreboard players operation #ly {OBJ} *= #f {OBJ}',
        f'scoreboard players operation #ly {OBJ} /= #c100 {OBJ}', f'scoreboard players operation #ly {OBJ} -= #h {OBJ}',
        f'execute if score #ly {OBJ} matches ..-1 run scoreboard players set #ly {OBJ} 0',
        f'execute if score #ly {OBJ} matches {ARC_LIFT + 1}.. run scoreboard players set #ly {OBJ} {ARC_LIFT}',
        f'scoreboard players operation #h {OBJ} += #ly {OBJ}',
        f'scoreboard players operation #m {OBJ} = #h {OBJ}', f'scoreboard players operation #m {OBJ} *= #c100 {OBJ}',
        f'scoreboard players operation #m {OBJ} /= #f {OBJ}', f'scoreboard players operation #r {OBJ} < #m {OBJ}',
        f'execute if score #r {OBJ} matches ..4 run scoreboard players set #r {OBJ} 5'])
    W.w('e/sinf', ['# Internal (macro {i}): #f = sin(i deg) per mille, i 0..90.',
                   f'$execute store result score #f {OBJ} run data get storage {STO} fx.sin[$(i)]'])
    W.w('e/clamp_band', [
        '# qi_band clamp: #l len (tenths), #p pitch (the in-plane rise, degrees), #o roll (the lean, degrees), #sw the sweep',
        '# (tenths) -> #ly the lift (hundredths) so the band\'s lowest point (half its length x sin |pitch| + its half height)',
        '# stays 0.05 b over the floor; #my #mz / #ny #nz = the sweep / its leading streak (x 1.04) in the leaning display',
        '# frame (level in the world; F2, HR-32: was a fixed 2.5 / 2.6 b).',
        f'scoreboard players operation #i {OBJ} = #p {OBJ}',
        f'execute if score #i {OBJ} matches ..-1 run scoreboard players operation #i {OBJ} *= #cm1 {OBJ}',
        f'execute if score #i {OBJ} matches 91.. run scoreboard players set #i {OBJ} 90',
        f'execute store result storage {STO} fx.q.i int 1 run scoreboard players get #i {OBJ}',
        f'function {E}sinf with storage {STO} fx.q',
        f'scoreboard players operation #d {OBJ} = #l {OBJ}', f'scoreboard players operation #d {OBJ} *= #f {OBJ}',
        f'scoreboard players operation #d {OBJ} /= #c100 {OBJ}', f'scoreboard players operation #d {OBJ} /= #c2 {OBJ}',
        f'scoreboard players operation #a {OBJ} = #l {OBJ}', f'scoreboard players operation #a {OBJ} *= #c3 {OBJ}',
        f'scoreboard players operation #a {OBJ} /= #c4 {OBJ}', f'scoreboard players operation #d {OBJ} += #a {OBJ}',
        f'scoreboard players add #d {OBJ} 5',
        f'function {E}hgt',
        f'scoreboard players operation #ly {OBJ} = #d {OBJ}', f'scoreboard players operation #ly {OBJ} -= #h {OBJ}',
        f'execute if score #ly {OBJ} matches ..-1 run scoreboard players set #ly {OBJ} 0',
        '# the level sweep: sin / cos of the lean',
        f'scoreboard players operation #i {OBJ} = #o {OBJ}',
        f'execute if score #i {OBJ} matches ..-1 run scoreboard players operation #i {OBJ} *= #cm1 {OBJ}',
        f'execute if score #i {OBJ} matches 91.. run scoreboard players set #i {OBJ} 90',
        f'execute store result storage {STO} fx.q.i int 1 run scoreboard players get #i {OBJ}',
        f'function {E}sinf with storage {STO} fx.q',
        f'scoreboard players operation #my {OBJ} = #f {OBJ}',
        f'execute if score #o {OBJ} matches ..-1 run scoreboard players operation #my {OBJ} *= #cm1 {OBJ}',
        f'scoreboard players operation #my {OBJ} *= #sw {OBJ}', f'scoreboard players operation #my {OBJ} /= #c100 {OBJ}',
        f'scoreboard players operation #ny {OBJ} = #my {OBJ}', f'scoreboard players operation #ny {OBJ} *= #c104 {OBJ}',
        f'scoreboard players operation #ny {OBJ} /= #c100 {OBJ}',
        f'scoreboard players operation #j {OBJ} = #i {OBJ}', f'scoreboard players operation #i {OBJ} = #c90 {OBJ}',
        f'scoreboard players operation #i {OBJ} -= #j {OBJ}',
        f'execute store result storage {STO} fx.q.i int 1 run scoreboard players get #i {OBJ}',
        f'function {E}sinf with storage {STO} fx.q',
        f'scoreboard players operation #mz {OBJ} = #f {OBJ}', f'scoreboard players operation #mz {OBJ} *= #sw {OBJ}',
        f'scoreboard players operation #mz {OBJ} /= #c100 {OBJ}', f'scoreboard players operation #nz {OBJ} = #mz {OBJ}',
        f'scoreboard players operation #nz {OBJ} *= #c104 {OBJ}', f'scoreboard players operation #nz {OBJ} /= #c100 {OBJ}'])
    W.w('e/lowf', ['# Internal (macro {i}): #f = the floor-clamp table entry i.',
                   f'$execute store result score #f {OBJ} run data get storage {STO} fx.low[$(i)]'])
    W.w('e/lowg', ['# Internal (macro {i}): #f = the face-mode crescent\'s floor-clamp table entry i (F2, HR-12).',
                   f'$execute store result score #f {OBJ} run data get storage {STO} fx.lowf[$(i)]'])
    W.w('e/rollv', [
        '# Internal (F2 round 1, V2R-01): the burst point of a crescent / wedge in its card frame (+x left, +y up, +z the aim),',
        '# #r (tenths) x the unit vector per mille -> #bx #by #bz. #fm 0 (flat: the shape lies along the aim) -> (0, 0, #r);',
        '# #fm 1 (face: the shape stands across the aim, rolled by #o about it, left_rotation about +z) -> #r (-sin o, cos o, 0).',
        f'scoreboard players set #rx {OBJ} 0', f'scoreboard players set #ry {OBJ} 0', f'scoreboard players set #rz {OBJ} 1000',
        f'execute if score #fm {OBJ} matches 1 run function {E}rollf',
        f'scoreboard players operation #bx {OBJ} = #r {OBJ}', f'scoreboard players operation #bx {OBJ} *= #rx {OBJ}',
        f'scoreboard players operation #by {OBJ} = #r {OBJ}', f'scoreboard players operation #by {OBJ} *= #ry {OBJ}',
        f'scoreboard players operation #bz {OBJ} = #r {OBJ}', f'scoreboard players operation #bz {OBJ} *= #rz {OBJ}'])
    W.w('e/rollf', [
        '# Internal (e/rollv, the face mode): #rx = -sin(#o), #ry = cos(#o) per mille (#o degrees, -180..180), #rz 0.',
        f'scoreboard players set #rz {OBJ} 0',
        f'scoreboard players operation #ra {OBJ} = #o {OBJ}',
        f'execute if score #ra {OBJ} matches ..-1 run scoreboard players operation #ra {OBJ} *= #cm1 {OBJ}',
        f'execute if score #ra {OBJ} matches 181.. run scoreboard players set #ra {OBJ} 180',
        '# sin |o| = sin min(|o|, 180 - |o|)',
        f'scoreboard players set #rb {OBJ} 180', f'scoreboard players operation #rb {OBJ} -= #ra {OBJ}',
        f'scoreboard players operation #rb {OBJ} < #ra {OBJ}',
        f'execute store result storage {STO} fx.q.i int 1 run scoreboard players get #rb {OBJ}',
        f'function {E}sinf with storage {STO} fx.q', f'scoreboard players operation #rx {OBJ} = #f {OBJ}',
        f'execute if score #o {OBJ} matches 1.. run scoreboard players operation #rx {OBJ} *= #cm1 {OBJ}',
        '# cos |o| = sin |90 - |o||, negative past 90',
        f'scoreboard players set #rb {OBJ} 90', f'scoreboard players operation #rb {OBJ} -= #ra {OBJ}',
        f'execute if score #rb {OBJ} matches ..-1 run scoreboard players operation #rb {OBJ} *= #cm1 {OBJ}',
        f'execute store result storage {STO} fx.q.i int 1 run scoreboard players get #rb {OBJ}',
        f'function {E}sinf with storage {STO} fx.q', f'scoreboard players operation #ry {OBJ} = #f {OBJ}',
        f'execute if score #ra {OBJ} matches 91.. run scoreboard players operation #ry {OBJ} *= #cm1 {OBJ}'])
    W.w('e/clamp_sline', [
        '# scarlet_line floor clamp (F2, HR-44): #l len (tenths), #o roll (degrees) -> #tx #ty (hundredths, the card frame):',
        f'# when the line\'s low end would sit under {SLINE_LOW / 100:.2f} b over the floor, the card slides along its own length',
        '# toward its high end (it still crosses the executor point) until the low end is there.',
        f'scoreboard players set #tx {OBJ} 0', f'scoreboard players set #ty {OBJ} 0',
        f'scoreboard players operation #i {OBJ} = #o {OBJ}',
        f'execute if score #i {OBJ} matches ..-1 run scoreboard players operation #i {OBJ} *= #cm1 {OBJ}',
        f'execute if score #i {OBJ} matches 91.. run scoreboard players set #i {OBJ} 90',
        f'execute store result storage {STO} fx.q.i int 1 run scoreboard players get #i {OBJ}',
        f'function {E}sinf with storage {STO} fx.q', f'scoreboard players operation #s {OBJ} = #f {OBJ}',
        f'execute if score #s {OBJ} matches ..0 run return 0',
        f'scoreboard players operation #j {OBJ} = #c90 {OBJ}', f'scoreboard players operation #j {OBJ} -= #i {OBJ}',
        f'execute store result storage {STO} fx.q.i int 1 run scoreboard players get #j {OBJ}',
        f'function {E}sinf with storage {STO} fx.q', f'scoreboard players operation #k {OBJ} = #f {OBJ}',
        f'function {E}hgt',
        '# #m = half the length (hundredths); #a = the low end\'s height over the floor',
        f'scoreboard players operation #m {OBJ} = #l {OBJ}', f'scoreboard players operation #m {OBJ} *= #c10 {OBJ}',
        f'scoreboard players operation #m {OBJ} /= #c2 {OBJ}',
        f'scoreboard players operation #d {OBJ} = #m {OBJ}', f'scoreboard players operation #d {OBJ} *= #s {OBJ}',
        f'scoreboard players operation #d {OBJ} /= #c1000 {OBJ}',
        f'scoreboard players operation #a {OBJ} = #h {OBJ}', f'scoreboard players operation #a {OBJ} -= #d {OBJ}',
        f'execute if score #a {OBJ} matches {SLINE_LOW}.. run return 0',
        '# the slide #a = #m - (#h - low) / sin (hundredths along the line), then its x (toward the high end) and y',
        f'scoreboard players operation #d {OBJ} = #h {OBJ}', f'scoreboard players remove #d {OBJ} {SLINE_LOW}',
        f'scoreboard players operation #d {OBJ} *= #c1000 {OBJ}', f'scoreboard players operation #d {OBJ} /= #s {OBJ}',
        f'scoreboard players operation #a {OBJ} = #m {OBJ}', f'scoreboard players operation #a {OBJ} -= #d {OBJ}',
        f'scoreboard players operation #tx {OBJ} = #a {OBJ}', f'scoreboard players operation #tx {OBJ} *= #k {OBJ}',
        f'scoreboard players operation #tx {OBJ} /= #c1000 {OBJ}',
        f'execute if score #o {OBJ} matches 1.. run scoreboard players operation #tx {OBJ} *= #cm1 {OBJ}',
        f'scoreboard players operation #ty {OBJ} = #a {OBJ}', f'scoreboard players operation #ty {OBJ} *= #s {OBJ}',
        f'scoreboard players operation #ty {OBJ} /= #c1000 {OBJ}'])
    W.w('e/clamp_line', [
        f'# qi_line clamp (after e/hgt): a line pointing down ends {QLINE_LOW / 100:.2f} b above the floor (its glow\'s half width',
        '# under its pitch): #r (tenths) <= (the height over the floor - that) / sin(pitch), sin from fx.sin (F2: exact at every',
        '# pitch; the old 30 / 60 / 80 bands took their low edge and sent lines at 31-59 / 61-79 deg into the floor).',
        f'execute if score #pt {OBJ} matches ..0 run return 0',
        f'scoreboard players operation #i {OBJ} = #pt {OBJ}',
        f'execute if score #i {OBJ} matches 91.. run scoreboard players set #i {OBJ} 90',
        f'execute store result storage {STO} fx.q.i int 1 run scoreboard players get #i {OBJ}',
        f'function {E}sinf with storage {STO} fx.q',
        f'execute if score #f {OBJ} matches ..0 run return 0',
        f'scoreboard players operation #m {OBJ} = #h {OBJ}', f'scoreboard players remove #m {OBJ} {QLINE_LOW}',
        f'execute if score #m {OBJ} matches ..9 run scoreboard players set #m {OBJ} 10',
        f'scoreboard players operation #m {OBJ} *= #c100 {OBJ}', f'scoreboard players operation #m {OBJ} /= #f {OBJ}',
        f'scoreboard players operation #r {OBJ} < #m {OBJ}',
        f'execute if score #r {OBJ} matches ..0 run scoreboard players set #r {OBJ} 1'])
    W.w('e/beam_new', ['# Internal: as the new moonbeam marker (summoned at the beam\'s foot).', f'tag @s add {TAG}',
                       f'tag @s add {BEAM}', f'tag @s add {BEAM}_n', 'tag @s add rlk_room', 'tag @s add rlk_mb_aux'])
    W.w('e/beam', [
        '# As / at a moonbeam marker (each ager tick): the front at h x D / S (tenths over the foot) falls from h to 0;',
        '# particles at the front and along the lit column above it; a flash at the foot when it arrives; then gone.',
        f'scoreboard players operation #f {OBJ} = @s hrFxG', f'scoreboard players operation #f {OBJ} *= @s hrFxD',
        f'scoreboard players operation #f {OBJ} /= @s hrFxS',
        f'execute store result storage {STO} fx.bm.f float 0.1 run scoreboard players get #f {OBJ}',
        f'scoreboard players operation #c {OBJ} = @s hrFxG', f'scoreboard players operation #c {OBJ} += #f {OBJ}',
        f'execute store result storage {STO} fx.bm.c float 0.05 run scoreboard players get #c {OBJ}',
        f'scoreboard players operation #c {OBJ} = @s hrFxG', f'scoreboard players operation #c {OBJ} -= #f {OBJ}',
        f'execute store result storage {STO} fx.bm.d float 0.05 run scoreboard players get #c {OBJ}',
        f'function {E}beam_d with storage {STO} fx.bm',
        'execute if score @s hrFxD matches ..0 run ' + part('end_rod', '~ ~0.2 ~', (0.3, 0.3, 0.3), 0.05, 8),
        'scoreboard players remove @s hrFxD 1',
        'execute if score @s hrFxD matches ..-1 run kill @s'])
    W.w('e/beam_d', ['# Internal (macro {f c d}): one moonbeam frame.',
                     mac(part('end_rod', '~ ~$(f) ~', (0.05, 0.05, 0.05), 0.0, 2)),
                     mac(dust(DUST_SILVER, 1.4, '~ ~$(f) ~', (0.08, 0.08, 0.08), 3)),
                     mac(dust(DUST_SILVER, 1.0, '~ ~$(c) ~', (0.06, '$(d)', 0.06), 4))])
    W.w('clear', ['# Remove every kit card (all pools) and moonbeam. Safe to call any time (pause, death_start, cleanup).',
                  '# Props (the module\'s displays and the seat rock\'s items) are not cards: they stay. F2 (HR-17): kept cards',
                  f'# ({KEEP}, fx/keep_on) stay and finish their life (the module\'s cleanup and fx/uninstall remove them).',
                  f'kill {SEL},tag=!{KEEP}]', f'kill @e[type=minecraft:marker,tag={BEAM}]', INIT,
                  f'scoreboard players set #n {OBJ} 0', f'scoreboard players set #na {OBJ} 0', f'scoreboard players set #ni {OBJ} 0',
                  f'scoreboard players set #keep {OBJ} 0', f'scoreboard players set #fol {OBJ} 0'])
    W.w('keep_on', ['# F2 (HR-17): the cards made from now until fx/keep_off carry ' + KEEP + ' and survive fx/clear (the pause /',
                    '# death_start clears, the ager\'s dead / revive clear): the 5 % instant death\'s 홍련일섬 line, its petals and',
                    '# bolts, CS3\'s kick flash. The module\'s cleanup and fx/uninstall still remove them.', INIT,
                    f'scoreboard players set #keep {OBJ} 1'])
    W.w('keep_off', ['# F2 (HR-17): the cards made from now on are cleared by fx/clear again.', INIT,
                     f'scoreboard players set #keep {OBJ} 0'])
    W.w('follow_on', ['# F2 (HR-23), @s = the lead (her body): the cards made from now until fx/follow_off follow it every tick (each',
                      '# card keeps its own place beside it): the parry star, the tells, the blink bubble, the ribbon travel with her.',
                      INIT, f'execute unless score @s hrFxL matches 1.. run scoreboard players add #lid {OBJ} 1',
                      f'execute unless score @s hrFxL matches 1.. run scoreboard players operation @s hrFxL = #lid {OBJ}',
                      f'tag @s add {LEAD}', f'scoreboard players operation #fol {OBJ} = @s hrFxL',
                      *[f'execute store result score #f{a} {OBJ} run data get entity @s Pos[{i}] 100' for i, a in enumerate('xyz')]])
    W.w('follow_off', ['# F2 (HR-23): the cards made from now on stay where they are made again.', INIT,
                       f'scoreboard players set #fol {OBJ} 0'])
    W.w('uninstall', ['# Remove the kit\'s cards, moonbeams, followers, demo stand-ins, the HUD lines, the warn bossbar, the',
                      '# objectives, storage rlk:hr fx (other keys kept) and the schedules (the module\'s uninstall hook).',
                      f'execute if data storage {STO} fx.init run function {FN}hud/clear',
                      f'kill {SEL}]', f'kill @e[type=minecraft:marker,tag={BEAM}]',
                      f'kill @e[type=minecraft:item_display,tag={FOLLOW}]', f'kill @e[type=minecraft:item_display,tag={FOLLOW_STAY}]',
                      f'kill @e[tag={DEMO}]', f'tag @e[tag={LEAD}] remove {LEAD}',
                      *[f'tag @e[tag={t}] remove {t}' for t in (f'{ANIM}_d', f'{ANIM}_p', ANIM)],
                      f'bossbar remove {WARN_BAR}',
                      f'scoreboard objectives remove {OBJ}', *[f'scoreboard objectives remove {o}' for o in OBJECTIVES],
                      f'data remove storage {STO} fx',
                      f'schedule clear {E}world', f'schedule clear {E}anim', f'schedule clear {E}stay_t',
                      *([f'schedule clear {FN}hud/e/ln'] if api.HUD_TEXT['line'] else []),
                      f'schedule clear {FN}test/e/tick', f'schedule clear {FN}test/e/hud2', f'schedule clear {FN}test/e/hud3'])
    W.w('look', [
        '# Dress @s (an item_display the module owns) as a kit sprite: {kind, col:<RGB int>}. Full bright; the caller',
        '# keeps its own transformation / billboard.',
        '$data merge entity @s {item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":'
        f'"{NS_TEX}$(kind)","minecraft:custom_model_data":{{colors:[$(col)]}}}}}},brightness:{{sky:15,block:15}}}}',
    ])
    # --- the prop chain: followers, the disc spin, the petal rock
    spin = []
    for k, q in enumerate(DISC_Q):
        spin.append(f'execute if score #af {OBJ} matches {k} as @e[type=minecraft:item_display,tag={ANIM}_d] run data merge '
                    f'entity @s {{start_interpolation:0,interpolation_duration:3,transformation:{{left_rotation:{q}}}}}')
        spin.append(f'execute if score #af {OBJ} matches {k} run '
                    + new_model(f'@e[type=minecraft:item_display,tag={ANIM}_d]', f'disc_{k % 2}'))
    rock = [f'execute if score #af {OBJ} matches {t} as @e[type=minecraft:item_display,tag={ANIM}_p] run data merge entity @s '
            f'{{start_interpolation:0,interpolation_duration:20,transformation:{{left_rotation:{{angle:{a}f,axis:[0f,0f,1f]}}}}}}'
            for t, a in ((0, '0.17'), (20, '-0.17'))]
    # V2 (HR-52, D6-03): the staying followers (the seat stone's bottle / cup, motionless) left this per-tick chain (~39 commands /
    # t through CS0 only to see whether their stone still stood): their own check e/stay_t every STAY_EVERY t, and the module
    # re-looks the stone `bare` (its items go at once) before it kills it
    W.w('e/anim', [
        '# The prop chain (scheduled every tick while a kit-animated prop or a follower exists; no hook in rlk:tick):',
        '# followers stay on their lead and go with it, the discs turn a quarter every 3 t (30 deg / t) swapping their two',
        '# frames, the big petals rock slowly. (The seat stone\'s staying items: e/stay_t.)',
        f'execute unless entity @e[type=minecraft:item_display,tag={ANIM},limit=1] unless entity @e[type=minecraft:item_display,'
        f'tag={FOLLOW},limit=1] run return 0',
        f'scoreboard players add #at {OBJ} 1',
        f'execute as @e[type=minecraft:item_display,tag={FOLLOW}] run function {E}follow',
        f'function {E}anim_d',
        *spin,
        f'function {E}anim_p',
        *rock,
        f'execute if entity @e[type=minecraft:item_display,tag={ANIM},limit=1] run schedule function {E}anim 1t replace',
        f'execute if entity @e[type=minecraft:item_display,tag={FOLLOW},limit=1] run schedule function {E}anim 1t replace'])
    W.w('e/anim_d', [
        '# Internal: #af = the disc quarter turn (#at / 3) % 4 on the ticks with #at % 3 = 0, else -1 (no change).',
        f'scoreboard players operation #g {OBJ} = #at {OBJ}', f'scoreboard players set #k {OBJ} 3',
        f'scoreboard players operation #g {OBJ} %= #k {OBJ}',
        f'execute unless score #g {OBJ} matches 0 run return run scoreboard players set #af {OBJ} -1',
        f'scoreboard players operation #af {OBJ} = #at {OBJ}', f'scoreboard players operation #af {OBJ} /= #k {OBJ}',
        f'scoreboard players set #k {OBJ} 4', f'scoreboard players operation #af {OBJ} %= #k {OBJ}'])
    W.w('e/anim_p', [
        '# Internal: #af = #at % 40 when it is 0 or 20 (the petal rock\'s turns), else -1.',
        f'scoreboard players operation #af {OBJ} = #at {OBJ}', f'scoreboard players set #k {OBJ} 40',
        f'scoreboard players operation #af {OBJ} %= #k {OBJ}',
        f'execute unless score #af {OBJ} matches 0 unless score #af {OBJ} matches 20 run scoreboard players set #af {OBJ} -1'])
    W.w('e/follow', [
        '# As a follower display: on its lead (the same hrFxL), or gone with it.',
        f'scoreboard players operation #l {OBJ} = @s hrFxL',
        f'execute as @e[tag={LEAD}] if score @s hrFxL = #l {OBJ} run tag @s add {TAG}_t',
        f'execute unless entity @e[tag={TAG}_t,limit=1] run return run kill @s',
        f'execute at @e[tag={TAG}_t,limit=1] run tp @s ~ ~ ~',
        f'tag @e[tag={TAG}_t] remove {TAG}_t'])
    W.w('e/stay_t', [
        f'# The staying followers\' check (scheduled every {STAY_EVERY} t while one exists; V2, HR-52): each keeps its spot and goes',
        f'# within {STAY_EVERY} t of its lead (the module re-looks the seat stone `bare` before it kills it: the items go at once).',
        f'execute unless entity @e[type=minecraft:item_display,tag={FOLLOW_STAY},limit=1] run return 0',
        f'execute as @e[type=minecraft:item_display,tag={FOLLOW_STAY}] run function {E}stay',
        f'execute if entity @e[type=minecraft:item_display,tag={FOLLOW_STAY},limit=1] run schedule function {E}stay_t '
        f'{STAY_EVERY}t replace'])
    W.w('e/stay', [
        '# As a staying follower (the seat rock\'s bottle / cup): it keeps its spot and goes when its lead is gone.',
        f'scoreboard players operation #l {OBJ} = @s hrFxL',
        f'execute as @e[tag={LEAD}] if score @s hrFxL = #l {OBJ} run tag @s add {TAG}_t',
        f'execute unless entity @e[tag={TAG}_t,limit=1] run return run kill @s',
        f'tag @e[tag={TAG}_t] remove {TAG}_t'])


def _dress(kind, sc, bb, anim=None, item='minecraft:paper', bright=True, trans=(0, 0, 0), extra='', tint=WHITE):
    """the data merge that dresses @s as a kit card (tinted: white = as painted) / a vanilla item display"""
    sx, sy, sz = sc if isinstance(sc, tuple) else (sc, sc, sc)
    tr = (f'transformation:{{translation:[{num(trans[0])}f,{num(trans[1])}f,{num(trans[2])}f],left_rotation:[0f,0f,0f,1f],'
          f'scale:[{num(sx)}f,{num(sy)}f,{num(sz)}f],right_rotation:[0f,0f,0f,1f]}}')
    if kind:
        it = (f'item:{{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"{NS_TEX}{kind}",'
              f'"minecraft:custom_model_data":{{colors:[{tint}]}}}}}}')
    else:
        it = f'item:{{id:"{item}",count:1{extra}}}'
    br = ',brightness:{sky:15,block:15}' if bright else ''
    out = [f'data merge entity @s {{{it},item_display:"none",billboard:"{bb}"{br},view_range:2f,shadow_radius:0f,{tr}}}']
    if anim:
        out += [f'tag @s add {ANIM}', f'tag @s add {ANIM}_{anim}', f'schedule function {E}anim 1t replace']
    return out


def props(W):
    P_ = FN + 'prop/'
    sel_new = f'@e[type=minecraft:item_display,tag={TAG}_nf]'
    W.w('prop/e/link', ['# Internal: @s (the lead) gets a link id (once) and the lead tag; its old followers go (#l = the id).',
                        f'execute unless score @s hrFxL matches 1.. run scoreboard players add #lid {OBJ} 1',
                        f'execute unless score @s hrFxL matches 1.. run scoreboard players operation @s hrFxL = #lid {OBJ}',
                        f'scoreboard players operation #l {OBJ} = @s hrFxL', f'tag @s add {LEAD}',
                        f'execute as @e[type=minecraft:item_display,tag={FOLLOW}] if score @s hrFxL = #l {OBJ} run kill @s',
                        f'execute as @e[type=minecraft:item_display,tag={FOLLOW_STAY}] if score @s hrFxL = #l {OBJ} run kill @s'])
    for name, (doc, looks, bb, anim) in PROPS.items():
        head = [f'# {doc}', '# @s = the item_display the caller summoned and rotated (dressed in place, idempotent; calling it',
                '# again with another look re-looks it); any other entity (a marker) gets one follower display the kit keeps',
                '# on it and removes with it.', INIT]
        if name == 'seat_rock':
            continue
        if None in looks:                     # no look arg (the disc)
            kind, sc = looks[None]
            W.w(f'prop/e/{name}_d', [f'# Internal: dress @s as {name}.'] + _dress(kind, sc, bb, anim))
            W.w(f'prop/{name}', head + [
                f'execute if entity @s[type=minecraft:item_display] run return run function {P_}e/{name}_d',
                f'function {P_}e/link',
                f'execute at @s run summon minecraft:item_display ~ ~ ~ {{Tags:["{FOLLOW}","{TAG}_nf","rlk_room","rlk_mb_aux"],'
                'teleport_duration:1}',
                f'execute as {sel_new} at @s rotated as @s run function {P_}e/{name}_f'])
            W.w(f'prop/e/{name}_f', ['# Internal: as the new follower display: linked to the lead (#l), dressed.',
                                     f'tag @s remove {TAG}_nf', f'scoreboard players operation @s hrFxL = #l {OBJ}',
                                     f'function {P_}e/{name}_d', f'schedule function {E}anim 1t replace'])
            continue
        disp = []
        for lk, (kind, sc, *tint) in looks.items():
            if kind is None:
                body = [f'data merge entity @s {{transformation:{{scale:[0f,0f,0f]}}}}']
            else:
                body = _dress(kind, sc, bb, anim, tint=tint[0] if tint else WHITE)
            W.w(f'prop/e/{name}_{lk}', [f'# Internal: dress @s as {name}, look {lk}.'] + body)
            disp.append(f'execute if data storage {STO} fx{{lk:"{lk}"}} run return run function {P_}e/{name}_{lk}')
        W.w(f'prop/e/{name}_x', [f'# Internal: dress @s as {name} in the look of storage fx.lk.'] + disp)
        W.w(f'prop/{name}', head + [
            f'$data modify storage {STO} fx.lk set value "$(look)"',
            f'execute if entity @s[type=minecraft:item_display] run return run function {P_}e/{name}_x',
            f'function {P_}e/link',
            f'execute at @s run summon minecraft:item_display ~ ~ ~ {{Tags:["{FOLLOW}","{TAG}_nf","rlk_room","rlk_mb_aux"],'
            'teleport_duration:1}',
            f'execute as {sel_new} at @s run function {P_}e/{name}_f'])
        W.w(f'prop/e/{name}_f', ['# Internal: as the new follower display: linked to the lead (#l), dressed.',
                                 f'tag @s remove {TAG}_nf', f'scoreboard players operation @s hrFxL = #l {OBJ}',
                                 f'function {P_}e/{name}_x', f'schedule function {E}anim 1t replace'])
    # the seat rock: the stone (vanilla tuff) on @s, the bottle / cup as staying followers
    rk, rtr, rsc = SEAT['rock']
    W.w('prop/e/seat_rock_d', ['# Internal: dress @s as the seat stone (vanilla tuff, natural light), then its items for fx.lk.']
        + _dress(None, rsc, 'fixed', item=rk, bright=False, trans=rtr)
        + [f'function {P_}e/link',
           f'execute if data storage {STO} fx{{lk:"bottle"}} at @s rotated as @s rotated ~ 0 run function {P_}e/seat_bottle',
           f'execute if data storage {STO} fx{{lk:"set"}} at @s rotated as @s rotated ~ 0 run function {P_}e/seat_bottle',
           f'execute if data storage {STO} fx{{lk:"set"}} at @s rotated as @s rotated ~ 0 run function {P_}e/seat_cup',
           f'schedule function {E}stay_t {STAY_EVERY}t replace'])
    for part_, (it, (x, y, z)) in (('bottle', SEAT['bottle']), ('cup', SEAT['cup'])):
        W.w(f'prop/e/seat_{part_}', [
            f'# Internal (at / rotated as the stone, #l = its link): the {part_} on the stone\'s top ({"her left" if part_ == "bottle" else "her right"}),',
            '# her rig\'s own model in the rig\'s light, standing on the top.',
            f'summon minecraft:item_display ^{num(x)} ^{num(y)} ^{num(z)} {{Tags:["{FOLLOW_STAY}","{TAG}_nf","{api.TAGS["deco"]}",'
            f'"rlk_room","rlk_mb_aux"],item:{{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"{it}"}}}},item_display:"none",'
            'brightness:{sky:15,block:13},view_range:2f,shadow_radius:0f'
            # (12-23: the bottle stands turned as the stone and as her rig holds it, so its pattern does not jump 153 degrees when she takes it)
            + (',transformation:{translation:[0f,0f,0f],left_rotation:[0f,-0.167f,0f,0.986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}' if part_ == 'bottle' else '') + '}',
            *([f'rotate {sel_new[:-1]},limit=1] ~ 0'] if part_ == 'bottle' else []),
            f'scoreboard players operation {sel_new} hrFxL = #l {OBJ}', f'tag {sel_new} remove {TAG}_nf'])
    W.w('prop/seat_rock', [f'# {PROPS["seat_rock"][0]}',
                           '# @s = the item_display the caller summoned at the floor point and rotated toward the moon (dressed',
                           '# in place; calling it again re-looks it: the old items go). Any other entity: nothing.', INIT,
                           f'$data modify storage {STO} fx.lk set value "$(look)"',
                           f'execute if entity @s[type=minecraft:item_display] run function {P_}e/seat_rock_d'])


def sounds(W):
    for name, layers in SOUNDS.items():
        W.w(f'snd/{name}', ['# Layers: event volume pitch minVolume (mboss_lib.sound rule; api.KIT_SOUND_RECIPES).'] +
            [sound_line(*l) for l in layers])


# ----------------------------------------------------------------------------- HUD
def typed(text):
    """Raiden's typewriter steps (tools/raiden_enc/lines.py): each word grows at most two syllables at a time;
    punctuation stays on its syllable, except the closing punctuation, which lands as the last step."""
    PUNCT = '.,!?…'
    body = text.rstrip(PUNCT)
    tail = text[len(body):]
    steps, done = [], ''
    for word in body.split(' '):
        sylls = []
        for ch in word:
            if ch in PUNCT and sylls:
                sylls[-1] += ch
            else:
                sylls.append(ch)
        for k in range(0, len(sylls), 2):
            steps.append(done + ''.join(sylls[:k + 2]))
        done = steps[-1] + ' '
    if tail:
        steps.append(text)
    return steps


# F2 (HR-16): the default font's advances of every character of her lines (26.3 client: Hangul syllables 8 (unifont,
# size override left 1 right 15), the space 4, ascii.png ',' '.' '!' 2, '?' 6); a subtitle is drawn at 2x and never wraps.
# The rest of ASCII is 6; the single Hangul letters and the CJK marks and brackets (U+3001 .. U+318F) are 9
ADVANCE = {' ': 4, **dict.fromkeys("!',.:;i|·", 2), **dict.fromkeys('`l‘’', 3), **dict.fromkeys('"()*I[]t{}', 4),
           **dict.fromkeys('<>fk“”', 5), **dict.fromkeys('♪♥', 6), **dict.fromkeys('@~–', 7), **dict.fromkeys('…★☆', 8), '—': 9}


def text_width(s):
    """the subtitle width in font px (scale 1) of s in the default font"""
    w = 0
    for ch in s:
        if 0xAC00 <= ord(ch) <= 0xD7AF:
            w += 8
        elif ch in ADVANCE:
            w += ADVANCE[ch]
        elif 0x3001 <= ord(ch) <= 0x318F:
            w += 9
        else:
            assert '!' <= ch <= '~', (s, ch)
            w += 6
    return w


def line_pages(lid):
    """[(page text, first tick, end tick)] of line lid: api.LINE_PAGES[lid] typed one after the other, the hold split by
    their widths (each page's last step held >= 10 t), else the whole line"""
    hold = api.LINE_AT[lid][2]
    pages = api.LINE_PAGES.get(lid, (api.LINES[lid],))
    ws = [text_width(p) for p in pages]
    starts, acc = [], 0
    for w in ws:
        starts.append(round(hold * acc / sum(ws)))
        acc += w
    ends = starts[1:] + [hold]
    out = list(zip(pages, starts, ends))
    for p, a, b in out:
        assert b - (a + LINE_GAP * (len(typed(p)) - 1)) >= 10, (lid, p, a, b)
    return out


def line_steps(lid):
    """[(text, stay, fade, ttl, gap)] of api.LINES[lid]: two syllables per LINE_GAP t; the full line holds until
    api.LINE_AT[lid][2] t after the line started (its ticks on screen), then fades over LINE_FADE t. F2 (HR-16): a line of
    api.LINE_PAGES is typed page by page, each page replacing the last at its first tick (no gap, no fade between).
    [] = a line without a text."""
    if not api.LINES[lid]:
        return []
    hold = api.LINE_AT[lid][2]
    out = []
    pages = line_pages(lid)
    for pi, (page, p0, p1) in enumerate(pages):
        steps = typed(page)
        for k, text in enumerate(steps):
            last = k == len(steps) - 1
            final = last and pi == len(pages) - 1
            if final:
                stay, fade, gap = hold - p0 - LINE_GAP * k, LINE_FADE, LINE_GAP
            elif last:
                gap = p1 - p0 - LINE_GAP * k
                stay, fade = gap + 6, 0
            else:
                stay, fade, gap = LINE_GAP + 6, 0, LINE_GAP
            assert not final or stay >= 10, (lid, stay)
            assert text_width(text) <= api.LINE_MAX_PX, (lid, text)
            out.append((text, stay, fade, stay + fade, gap))
    return out


def line_funcs(W):
    """her typed line on the subtitle and the overlay under it (hud_funcs: only while a line of api.LINES has a text)"""
    H = FN + 'hud/'
    sub = '{text:"$(t)",color:"' + LINE_COL + '",font:"minecraft:default"}'
    W.w('hud/line', [f'# {{id}}: her line api.LINES[id] (ids {min(api.LINES)}..{max(api.LINES)}) on the subtitle slot, Raiden\'s letter',
                     f'# reveal (two syllables per {LINE_GAP} t, block.note_block.hat 0.3 each), colour {LINE_COL}, held until',
                     '# api.LINE_AT[id][2] t after it started, then gone; a new line replaces a running one. Overlay-aware: while',
                     '# a full-screen overlay (fx/hud/ovl) is up the line sits on the overlay glyph, re-sent every tick at full title',
                     '# alpha with its fade-in / fade-out as opacity steps (F2, HR-30: the title and the subtitle share one alpha, so',
                     '# a title fade would dim the line and its end drop it); when the overlay ends the line goes on a blank title.',
                     f'# A line of api.LINE_PAGES shows as consecutive subtitles (F2, HR-16).',
                     f'$function {H}l/$(id)'])
    for lid in (i for i, v in api.LINES.items() if v):
        steps = line_steps(lid)
        q = []
        for text, stay, fade, ttl, gap in steps:
            assert '"' not in text and '\\' not in text, text
            q.append(f'{{t:"{text}",s:{stay},f:{fade},n:{ttl},g:{gap}}}')
        pg = api.LINE_PAGES.get(lid)
        W.w(f'hud/l/{lid}', [f'# Line {lid}: 「{api.LINES[lid]}」 ({len(steps)} steps, {api.LINE_AT[lid][2]} t on screen'
                             + (f'; {len(pg)} subtitles: ' + ' / '.join(f'「{p}」' for p in pg) if pg else '') + ').', INIT,
                             f'data modify storage {STO} fx.ln set value {{q:[{",".join(q)}]}}',
                             f'scoreboard players set #lnW {OBJ} 0', f'scoreboard players set #lnA {OBJ} 1',
                             f'execute store result score #lnE {OBJ} run time query gametime',
                             f'scoreboard players add #lnE {OBJ} {api.LINE_AT[lid][2]}',
                             f'function {H}e/ln'])
    W.w('hud/e/ln', ['# Internal: the running line (a 1 t chain to the line\'s end): the next step when its gap is over; when an',
                     '# overlay ends while the line is still up, the line again on a blank title.',
                     f'execute unless score #lnA {OBJ} matches 1 run return 0',
                     f'execute if entity @a[tag=player,scores={{dead=1}}] run return run function {H}e/ln_stop',
                     f'execute store result score #now2 {OBJ} run time query gametime',
                     f'execute if score #ovE {OBJ} = #now2 {OBJ} if score #lnE {OBJ} > #now2 {OBJ} run function {H}e/ln_again',
                     f'execute if data storage {STO} fx.ln.q[0] run scoreboard players remove #lnW {OBJ} 1',
                     f'execute if data storage {STO} fx.ln.q[0] if score #lnW {OBJ} matches ..0 run function {H}e/ln_step',
                     f'execute if score #lnE {OBJ} <= #now2 {OBJ} run return run function {H}e/ln_end',
                     f'execute if score #ovE {OBJ} > #now2 {OBJ} run function {H}e/ov_tick',
                     f'schedule function {H}e/ln 1t replace'])
    W.w('hud/e/ln_end', ['# Internal: the line\'s time is over; an overlay still up goes back to its own title fade (F2, HR-30).',
                         f'scoreboard players set #lnA {OBJ} 0',
                         f'execute if score #ovE {OBJ} > #now2 {OBJ} run function {H}e/ov_hand'])
    W.w('hud/e/ln_step', ['# Internal: show the first queued step and drop it.',
                          f'execute store result score #lnW {OBJ} run data get storage {STO} fx.ln.q[0].g',
                          f'data modify storage {STO} fx.ln.cur set from storage {STO} fx.ln.q[0].t',
                          f'function {H}e/ln_show with storage {STO} fx.ln.q[0]',
                          f'data remove storage {STO} fx.ln.q[0]'])
    W.w('hud/e/ln_show', ['# Internal (macro: t text, s stay, f fade, n ttlT): one typing step on the subtitle line.',
                          f'$title @a[tag=player] subtitle {sub}',
                          'execute as @a[tag=player] at @s run playsound minecraft:block.note_block.hat voice @s ~ ~ ~ 0.3 1 0',
                          f'execute store result score #now2 {OBJ} run time query gametime',
                          '# under an overlay only the subtitle: e/ln re-sends the overlay title right after (e/ov_tick)',
                          f'execute if score #ovE {OBJ} > #now2 {OBJ} run return 0',
                          '$title @a[tag=player] times 0 $(s) $(f)',
                          'execute as @a[tag=player] run function rlk:view/ttl_blank',
                          '$scoreboard players set @a[tag=player] ttlT $(n)'])
    W.w('hud/e/ov_lvl', [
        '# Internal (F2, HR-30): #a = the overlay\'s opacity step now (1..5: 20 % .. full; fade-in by ticks since #ovS over in,',
        '# fade-out by ticks left to #ovE over out, rounded up) and fx.ov.cs = its glyph (fx.ov.gs = the five glyphs of g).',
        f'scoreboard players set #a {OBJ} {OVL_STEPS}',
        f'execute if score #now2 {OBJ} < #ovI {OBJ} run function {H}e/ov_lin',
        f'execute if score #now2 {OBJ} >= #ovH {OBJ} run function {H}e/ov_lout',
        f'execute if score #a {OBJ} matches ..0 run scoreboard players set #a {OBJ} 1',
        f'execute if score #a {OBJ} matches {OVL_STEPS + 1}.. run scoreboard players set #a {OBJ} {OVL_STEPS}',
        f'scoreboard players remove #a {OBJ} 1',
        f'execute store result storage {STO} fx.ov.k int 1 run scoreboard players get #a {OBJ}',
        f'function {H}e/ov_pick with storage {STO} fx.ov'])
    W.w('hud/e/ov_lin', ['# Internal: the fade-in step ceil(5 (now - #ovS + 1) / in).',
                         f'scoreboard players operation #b {OBJ} = #now2 {OBJ}', f'scoreboard players operation #b {OBJ} -= #ovS {OBJ}',
                         f'scoreboard players add #b {OBJ} 1', f'scoreboard players operation #b {OBJ} *= #c{OVL_STEPS} {OBJ}',
                         f'scoreboard players operation #c {OBJ} = #ovI {OBJ}', f'scoreboard players operation #c {OBJ} -= #ovS {OBJ}',
                         f'execute if score #c {OBJ} matches ..0 run return 0',
                         f'scoreboard players operation #b {OBJ} += #c {OBJ}', f'scoreboard players remove #b {OBJ} 1',
                         f'scoreboard players operation #b {OBJ} /= #c {OBJ}', f'scoreboard players operation #a {OBJ} = #b {OBJ}'])
    W.w('hud/e/ov_lout', ['# Internal: the fade-out step ceil(5 (#ovE - now) / out).',
                          f'scoreboard players operation #b {OBJ} = #ovE {OBJ}', f'scoreboard players operation #b {OBJ} -= #now2 {OBJ}',
                          f'scoreboard players operation #b {OBJ} *= #c{OVL_STEPS} {OBJ}',
                          f'scoreboard players operation #c {OBJ} = #ovE {OBJ}', f'scoreboard players operation #c {OBJ} -= #ovH {OBJ}',
                          f'execute if score #c {OBJ} matches ..0 run return 0',
                          f'scoreboard players operation #b {OBJ} += #c {OBJ}', f'scoreboard players remove #b {OBJ} 1',
                          f'scoreboard players operation #b {OBJ} /= #c {OBJ}', f'scoreboard players operation #a {OBJ} = #b {OBJ}'])
    W.w('hud/e/ov_pick', ['# Internal (macro: k the step index): fx.ov.cs = the overlay\'s glyph at that step.',
                          f'$data modify storage {STO} fx.ov.cs set from storage {STO} fx.ov.gs[$(k)]'])
    W.w('hud/e/ov_tick', [
        '# Internal (F2, HR-30), every tick of a line while an overlay is up: the overlay glyph at its opacity step as the title,',
        '# times 0 2 0 re-sent each tick, so the title alpha (and the line on it) stays full through the overlay\'s fades.',
        f'function {H}e/ov_lvl', 'title @a[tag=player] times 0 2 0', f'function {H}e/ov_cs with storage {STO} fx.ov',
        f'scoreboard players operation #a {OBJ} = #ovE {OBJ}', f'scoreboard players operation #a {OBJ} -= #now2 {OBJ}',
        f'execute store result score @a[tag=player] ttlT run scoreboard players get #a {OBJ}'])
    W.w('hud/e/ov_cs', ['# Internal (macro: cs the glyph at its step).', f'$title @a[tag=player] title {glyph_title("$(cs)")}'])
    W.w('hud/e/ov_hand', ['# Internal: the line ended under an overlay: the overlay at its step with its remaining hold / fade-out as a',
                          '# vanilla title fade (the line, over, fades with it).',
                          f'function {H}e/ov_lvl',
                          f'scoreboard players operation #a {OBJ} = #ovH {OBJ}', f'scoreboard players operation #a {OBJ} -= #now2 {OBJ}',
                          f'execute if score #a {OBJ} matches ..-1 run scoreboard players set #a {OBJ} 0',
                          f'scoreboard players operation #b {OBJ} = #ovE {OBJ}', f'scoreboard players operation #b {OBJ} -= #now2 {OBJ}',
                          f'scoreboard players operation #b {OBJ} -= #a {OBJ}',
                          f'execute store result storage {STO} fx.ov.hl int 1 run scoreboard players get #a {OBJ}',
                          f'execute store result storage {STO} fx.ov.ol int 1 run scoreboard players get #b {OBJ}',
                          f'scoreboard players operation #a {OBJ} += #b {OBJ}',
                          f'execute store result score @a[tag=player] ttlT run scoreboard players get #a {OBJ}',
                          f'function {H}e/ov_re with storage {STO} fx.ov'])
    W.w('hud/e/ov_re', ['# Internal (macro: cs the glyph at its step, hl hold left, ol fade-out left).',
                        '$title @a[tag=player] times 0 $(hl) $(ol)',
                        f'$title @a[tag=player] title {glyph_title("$(cs)")}'])
    W.w('hud/e/ln_again', ['# Internal: the overlay just ended and the line is still up: show it again on a blank title for the rest.',
                           f'scoreboard players operation #a {OBJ} = #lnE {OBJ}', f'scoreboard players operation #a {OBJ} -= #now2 {OBJ}',
                           f'execute store result storage {STO} fx.ln.rs int 1 run scoreboard players get #a {OBJ}',
                           f'function {H}e/ln_again_m with storage {STO} fx.ln'])
    W.w('hud/e/ln_again_m', ['# Internal (macro: cur the line text, rs the ticks left).',
                             f'$title @a[tag=player] times 0 $(rs) {LINE_FADE}',
                             '$title @a[tag=player] subtitle {text:"$(cur)",color:"' + LINE_COL + '",font:"minecraft:default"}',
                             'execute as @a[tag=player] run function rlk:view/ttl_blank',
                             '$scoreboard players set @a[tag=player] ttlT $(rs)'])
    W.w('hud/e/ln_stop', ['# Internal: stop the running line and blank it.', f'data remove storage {STO} fx.ln',
                          f'schedule clear {H}e/ln', f'execute unless score #lnA {OBJ} matches 1 run return 0',
                          f'scoreboard players set #lnA {OBJ} 0', f'scoreboard players set #lnE {OBJ} 0',
                          'title @a[tag=player] subtitle ""',
                          'scoreboard players set @a[tag=player,scores={ttlT=1..}] ttlT 0'])


def hud_funcs(W):
    H = FN + 'hud/'
    ln, wn, sk = (api.HUD_TEXT[k] for k in ('line', 'warn', 'skip'))
    if ln:
        line_funcs(W)
    W.w('hud/ovl', [
        '# {g,in,hold,out}: a full-screen overlay glyph on the title (g = black / negative / pinkwhite / red_tint / magenta /',
        '# white; font rlk:mboss_hr, an empty unstyled root, no text shadow): fade-in in, hold, fade-out out ticks; vBig =',
        *(['# in + hold + out rests the F5 crosshair title meanwhile. A running line keeps its text on the overlay (else the',
           '# subtitle is blanked first), the overlay then fading by opacity steps (F2, HR-30). `negative` is an approximation',
           '# (titles can only paint over the screen).'] if ln else
          ['# in + hold + out rests the F5 crosshair title meanwhile; an older subtitle is blanked first. `negative` is an',
           '# approximation (titles can only paint over the screen).']), INIT,
        f'$data modify storage {STO} fx.ov set value {{g:"$(g)"}}',
        f'$data modify storage {STO} fx.ov.ch set from storage {STO} fx.gl.$(g)',
        *([f'$data modify storage {STO} fx.ov.gs set from storage {STO} fx.gs.$(g)'] if ln else []),
        f'$scoreboard players set #oi {OBJ} $(in)', f'$scoreboard players set #oh {OBJ} $(hold)',
        f'$scoreboard players set #oo {OBJ} $(out)',
        f'execute store result score #ovS {OBJ} run time query gametime',
        f'scoreboard players operation #ovI {OBJ} = #ovS {OBJ}', f'scoreboard players operation #ovI {OBJ} += #oi {OBJ}',
        f'scoreboard players operation #ovH {OBJ} = #ovI {OBJ}', f'scoreboard players operation #ovH {OBJ} += #oh {OBJ}',
        f'scoreboard players operation #ovE {OBJ} = #ovH {OBJ}', f'scoreboard players operation #ovE {OBJ} += #oo {OBJ}',
        f'scoreboard players operation #a {OBJ} = #oi {OBJ}', f'scoreboard players operation #a {OBJ} += #oh {OBJ}',
        f'scoreboard players operation #a {OBJ} += #oo {OBJ}',
        f'execute store result score @a[tag=player] vBig run scoreboard players get #a {OBJ}',
        *([f'execute unless score #lnA {OBJ} matches 1 run title @a[tag=player] subtitle ""',
           '# a line running: the ln chain (later this tick) sends the overlay as opacity steps at full title alpha (F2, HR-30)',
           f'execute if score #lnA {OBJ} matches 1 run return run schedule function {H}e/ln 1t replace'] if ln else
          ['title @a[tag=player] subtitle ""']),
        '$title @a[tag=player] times $(in) $(hold) $(out)',
        f'function {H}e/ov_t with storage {STO} fx.ov'])
    W.w('hud/e/ov_t', ['# Internal (macro: ch the glyph).', f'$title @a[tag=player] title {glyph_title("$(ch)")}'])
    W.w('hud/e/ov_off', ['# Internal: an overlay still up goes at once (cleanup).',
                         f'execute store result score #now2 {OBJ} run time query gametime',
                         f'execute unless score #ovE {OBJ} > #now2 {OBJ} run return run scoreboard players set #ovE {OBJ} 0',
                         f'scoreboard players set #ovE {OBJ} 0', f'scoreboard players set #ovH {OBJ} 0', f'scoreboard players set #ovI {OBJ} 0',
                         'scoreboard players set @a[tag=player] vBig 0', 'title @a[tag=player] clear'])
    if wn:
        warn_funcs(W)
    if sk:
        skip_funcs(W)
    W.w('hud/clear', ['# An overlay still up off, and with it the line, the warning and the skip prompt while they have a text (cleanup, uninstall).', INIT,
                      *([f'function {H}e/ln_stop'] if ln else []), f'function {H}e/ov_off',
                      *([f'function {H}e/warn_off'] if wn else []),
                      *([f'execute if data storage {STO} fx.hud{{skip:1b}} run function {H}e/skip_off'] if sk else [])])


def warn_funcs(W):
    H = FN + 'hud/'
    W.w('hud/warn', [
        f'# {{on}}: the instant-death warning (PLAN §5.5) on its own line under the boss bars: bossbar {WAR_BAR_DOC} named',
        f'# api.WARN_TEXT, white with its word api.WARN_HL in {api.WARN_HL[1]} (no bar: the pack\'s white progress is invisible); 0 = off.',
        '# Only while a gauntlet whose fail is lethal runs (the callers check the switch).', INIT,
        f'$scoreboard players set #on {OBJ} $(on)',
        f'execute unless score #on {OBJ} matches 1 run return run function {H}e/warn_off',
        f'bossbar add {WARN_BAR} {{text:""}}', f'bossbar set {WARN_BAR} name {warn_component()}',
        f'bossbar set {WARN_BAR} color white', f'bossbar set {WARN_BAR} style progress', f'bossbar set {WARN_BAR} max 1',
        f'bossbar set {WARN_BAR} value 0', f'bossbar set {WARN_BAR} players @a[tag=player]',
        f'bossbar set {WARN_BAR} visible true', f'data modify storage {STO} fx.hud.warn set value 1b'])
    W.w('hud/e/warn_off', ['# Internal: the warning off (no error when it was never made).',
                           f'execute unless data storage {STO} fx.hud{{warn:1b}} run return 0',
                           f'bossbar set {WARN_BAR} visible false', f'bossbar set {WARN_BAR} players',
                           f'data modify storage {STO} fx.hud.warn set value 0b'])


def skip_funcs(W):
    H = FN + 'hud/'
    skip = ['# {s}: the intro\'s skip prompt on the actionbar (PLAN §3.1): api.SKIP_TEXT at',
            f'# brightness step s 0..{api.SKIP_STEPS} (grey {api.SKIP_COLOR} -> white while the jump key is held) and the hint with the jump key',
            '# (grey); hudHold 2 (the caller sends it every tick, so the regular actionbar HUD rests); s 5 clears it.', INIT,
            f'$scoreboard players set #sk {OBJ} $(s)',
            f'execute if score #sk {OBJ} matches 5.. run return run function {H}e/skip_off']
    for k in range(api.SKIP_STEPS + 1):
        rng = '..0' if k == 0 else str(k)
        skip.append(f'execute if score #sk {OBJ} matches {rng} run title @a[tag=player] actionbar {skip_component(k)}')
    skip += ['scoreboard players set @a[tag=player] hudHold 2', f'data modify storage {STO} fx.hud.skip set value 1b']
    W.w('hud/skip', skip)
    W.w('hud/e/skip_off', ['# Internal: the skip prompt off (F2, HR-29: hudHold is left to run out: the intro holds the HUD itself every',
                           '# tick until its end, and no tick of the actionbar HUD shows between the prompt and that hold).',
                           'title @a[tag=player] actionbar ""', f'data modify storage {STO} fx.hud.skip set value 0b'])


WAR_BAR_DOC = api.WARN_BOSSBAR


# ----------------------------------------------------------------------------- presets -> datapack
# F2 (HR-41 / HR-42): every preset is level, the executor's pitch ignored (a caller at the player takes the camera's pitch,
# at the avatar its aim pitch): each card line and each line with local ^ coordinates runs `rotated ~ 0`; qi_arc's {pitch}
# is then its absolute elevation (the floor clamp counts only it). Not qi_line (along its facing, pitch included: the A8.9
# dive line points straight down; clamped at every pitch).
PITCHED = ('qi_line',)


def level_line(line):
    if not ('^' in line or f'{FN}card' in line):
        return line
    mac_ = line.startswith('$')
    body = line[1:] if mac_ else line
    if body.startswith('execute '):
        body = 'execute rotated ~ 0 ' + body[8:]
    else:
        body = 'execute rotated ~ 0 run ' + body
    return ('$' if mac_ else '') + body


def preset_variants(name):
    _d, _a, f, _c, split, _p = PRESETS[name]
    lv = (lambda ls: ls) if name in PITCHED else (lambda ls: [level_line(x) for x in ls])
    if not split:
        return {None: lv(f())}
    return {c: lv(f(c)) for c in SPLIT_CS.get(name, C_ALL)}


def presets_dp(W):
    for name, (doc, args, f, conv, split, pre) in PRESETS.items():
        head = [f'# {doc}']
        if args:
            head.append('# {' + ', '.join(args) + '} (macro: tenths of a block, degrees, ticks; c 1 lilac 2 pink-magenta 3 yellow '
                        '4 crimson 5 white)')
        if name in AMBIENT:
            head.append(f'# Ambient: its cards go to the ambient pool (cap {CAP_AMB}; the ager removes the oldest).')
        variants = preset_variants(name)
        if name in PTCL and name != 'ev_beam':
            assert not any(f'{FN}card' in l for b in variants.values() for l in b), name
        if not args and not pre and not conv:
            body = variants[None]
            assert not any(l.startswith('$') for l in body), name
            W.w(f'p/{name}', head + [INIT] + body)
            continue
        pub = list(head) + [INIT]
        if 'c' in args:
            pub.append(f'$scoreboard players set #c {OBJ} $(c)')
        pub.append(f'data modify storage {PA} set value {{}}')
        pub += pre
        for cv in conv:
            key, src, scale = cv[0], cv[1], cv[2]
            add = cv[3] if len(cv) > 3 else 0
            frac = cv[4] if len(cv) > 4 else None
            if src.startswith('#'):
                pub.append(f'execute store result storage {PA}.{key} float {num(scale, 7)} run scoreboard players get {src} {OBJ}')
            elif frac is not None:
                pub.append(f'$execute store result storage {PA}.{key} int {num(frac, 5)} run scoreboard players set #a {OBJ} $({src})')
            elif scale is None:
                if add:
                    pub.append(f'$scoreboard players set #a {OBJ} $({src})')
                    pub.append(f'execute store result storage {PA}.{key} int 1 run scoreboard players add #a {OBJ} {add}')
                else:
                    pub.append(f'$data modify storage {PA}.{key} set value $({src})')
            else:
                pub.append(f'$execute store result storage {PA}.{key} float {num(scale, 7)} run scoreboard players set #a '
                           f'{OBJ} $({src})')
        if split:
            cs = list(variants)
            for c in cs[1:]:
                body = variants[c]
                w = f' with storage {PA}' if any(l.startswith('$') for l in body) else ''
                pub.append(f'execute if score #c {OBJ} matches {c} run return run function {FN}p/e/{name}_{c}{w}')
            body1 = variants[cs[0]]
            w1 = f' with storage {PA}' if any(l.startswith('$') for l in body1) else ''
            pub.append(f'function {FN}p/e/{name}_{cs[0]}{w1}')
            for c, body in variants.items():
                W.w(f'p/e/{name}_{c}', [f'# Internal of p/{name}, c {c}' + (f' (macro, storage {PA}).' if
                                                                              any(l.startswith('$') for l in body) else '.')] + body)
        else:
            body = variants[None]
            if any(l.startswith('$') for l in body):
                pub.append(f'function {FN}p/e/{name} with storage {PA}')
                W.w(f'p/e/{name}', [f'# Internal (macro, storage {PA}) of p/{name}.'] + body)
            else:
                pub += body
        W.w(f'p/{name}', pub)


def preset_cards(name):
    """fx cards one call spawns at most (the larger c variant)"""
    return max(sum(1 for l in b if f'{FN}card' in l) for b in preset_variants(name).values())


# ----------------------------------------------------------------------------- tests and demos
TEST_ARGS = {'r': 36, 'yaw': 0, 'pitch': 0, 'roll': 0, 'c': 1, 'len': 70, 't': 20, 'h': 34, 'n': 12, 'sw': 25}


def fx(name, **args):
    """A preset call line (fx/p/<name>), args as api.KIT_PRESETS (ints)."""
    assert name in PRESETS, name
    need = PRESETS[name][1]
    assert sorted(args) == sorted(need), (name, sorted(args), need)
    if not need:
        return f'function {FN}p/{name}'
    return f'function {FN}p/{name} {{' + ','.join(f'{k}:{int(args[k])}' for k in need) + '}'


def snd(name):
    assert name in SOUNDS, name
    return f'function {FN}snd/{name}'


def hud(name, **args):
    assert name in api.KIT_HUD and sorted(args) == sorted(api.KIT_HUD[name]), name
    if not args:
        return f'function {FN}hud/{name}'
    return f'function {FN}hud/{name} {{' + ','.join(f'{k}:{(chr(34) + v + chr(34)) if isinstance(v, str) else int(v)}'
                                                     for k, v in args.items()) + '}'


def _ev(t, where, *lines):
    return [(t, where, l) for l in lines]


def _demos():
    f = fx
    D = {}
    D['qi_arc'] = sum([_ev(5 + 12 * i, 'chest', f('qi_arc', r=r, yaw=0, pitch=p, roll=ro, c=c), snd(s))
                       for i, (r, p, ro, c, s) in enumerate(((40, 0, 0, 1, 'a1_hit'), (36, 0, 35, 1, 'a2_hit'),
                                                             (40, 0, -35, 1, 'a3_h2'), (45, 0, -40, 1, 'g_leap_cut'),
                                                             (40, 0, 15, 4, 'g_wrap'), (18, 0, 0, 2, 'draw')))], [])
    D['qi_ring'] = _ev(5, 'waist', f('qi_ring', r=30, c=1), snd('a5_spin')) + _ev(25, 'low', f('qi_ring', r=40, c=2), snd('a9_cut'))
    D['qi_band'] = _ev(5, 'chest1', f('qi_band', len=120, yaw=0, pitch=0, roll=0, sw=45), snd('band_sweep')) + \
        _ev(30, 'spot3', f('qi_band', len=70, yaw=0, pitch=35, roll=0, sw=25), snd('g_rise'))
    D['qi_x'] = _ev(5, 'spotf', f('qi_x', r=25), snd('g_x'))
    D['qi_dome'] = _ev(5, 'spot', f('qi_dome', r=35), snd('g_dome'))
    D['qi_vert'] = _ev(5, 'front', f('qi_vert', h=34, yaw=0, c=1), snd('a3_h1')) + _ev(25, 'front', f('qi_vert', h=34, yaw=0, c=2),
                                                                                         snd('g_vert'))
    D['qi_fan'] = _ev(5, 'fan', f('qi_fan', h=16, c=2), snd('a1_fan'))
    D['qi_wedge'] = _ev(5, 'chest', f('qi_wedge', r=46, roll=40), snd('a3_h5'))
    D['qi_ribbon'] = _ev(5, 'chest', f('qi_ribbon'), snd('a4_flip'))
    D['qi_line'] = _ev(5, 'line', f('qi_line', len=40)) + _ev(20, 'high', 'execute rotated ~ 90 run ' + f('qi_line', len=40))
    D['qi_cut'] = _ev(5, 'waist', f('qi_cut', len=120), snd('a9_cut'))
    D['glint'] = sum([_ev(5 + 6 * i, 'tip', f('glint', c=c)) for i, c in enumerate(C_ALL)], []) + _ev(5, 'tip', snd('glint_ring'))
    D['star4'] = _ev(5, 'chest', f('star4'), snd('a9_star'))
    D['yellow_tell'] = _ev(5, 'chest', f('yellow_tell', t=12), snd('yellow_chime'))
    D['ghost_burst'] = _ev(5, 'chest', f('ghost_burst'), snd('g_tell'))
    D['ghost_trail'] = _ev(5, 'chest', f('ghost_trail', len=125), snd('g_dash'))
    D['ghost_flash'] = _ev(5, 'chest', f('ghost_flash'), snd('g_flash'))
    D['afterimage'] = sum([_ev(5 + 2 * i, 'chest', f('afterimage', len=20)) for i in range(6)], []) + _ev(5, 'chest', snd('lunge'))
    D['blink_bubble'] = _ev(5, 'chest', f('blink_bubble'), snd('a6_blink'))
    D['shield_refill'] = _ev(5, 'chest', f('shield_refill'), snd('shield_refill'))
    D['pip_break'] = _ev(5, 'chest1', f('pip_break'), snd('pip_break'))
    D['dive_impact'] = _ev(5, 'spot', f('dive_impact', r=26), snd('a4_impact'))
    D['burst_radial'] = _ev(5, 'spot', f('burst_radial', r=35), snd('a10_impact'))
    D['light_column'] = _ev(5, 'spot', f('light_column'), snd('deflect'))
    D['claw_streaks'] = _ev(5, 'spot2', f('claw_streaks', r=15), snd('a10_dive'))
    D['dust_ring'] = _ev(5, 'low', f('dust_ring', r=15), snd('land_back'))
    D['kick_flash'] = _ev(5, 'head', f('kick_flash'), snd('kick'))
    D['clash_gold'] = _ev(5, 'chest1', f('clash_gold'), snd('clash'))
    D['clash_spark'] = sum([_ev(5 + 3 * i, 'chest1', f('clash_spark')) for i in range(5)], []) + _ev(5, 'chest1', snd('blade_tick'))
    D['clash_arc'] = sum([_ev(5 + 2 * i, 'chest1', f('clash_arc')) for i in range(5)], []) + _ev(5, 'chest1', snd('arc_crackle'))
    D['deco_bolt'] = _ev(5, 'spot', f('deco_bolt'), snd('deco_bolt'))
    D['scarlet_line'] = _ev(5, 'chest', f('scarlet_line', len=600, yaw=90, roll=13), snd('iai_slash'))
    D['petal_burst'] = _ev(5, 'chest', f('petal_burst', r=20), snd('petal_break'))
    D['petals_drift'] = _ev(5, 'chest', f('petals_drift'), snd('cs0_petals'))
    D['petals_wind'] = _ev(5, 'waist', f('petals_wind'))
    D['petals_heart'] = _ev(5, 'chest', f('petals_heart'))
    D['motes_warm'] = _ev(5, 'low', f('motes_warm'))
    D['leaves_dark'] = _ev(5, 'high', f('leaves_dark', n=24), snd('cs0_wind'))
    D['leaves_swirl'] = _ev(5, 'chest', f('leaves_swirl'))
    D['ambient_p1'] = sum([_ev(t, 'body', f('ambient_p1')) for t in range(0, 80, 10)], [])
    D['ambient_p2'] = sum([_ev(t, 'body', f('ambient_p2')) for t in range(0, 80, 6)], [])
    D['arrive_rift'] = _ev(5, 'rift', f('arrive_rift'))
    D['ev_glint'] = _ev(5, 'hand', f('ev_glint'), snd('ev_chime'))
    D['ev_trail'] = sum([_ev(5 + i, 'chest', f('ev_trail')) for i in range(10)], [])
    D['ev_petals'] = sum([_ev(5 + 4 * i, 'chest', f('ev_petals', n=2)) for i in range(8)], [])
    D['ev_leave'] = _ev(5, 'chest', f('ev_leave'), snd('ev_leave'))
    D['ev_beam'] = _ev(5, 'spot', f('ev_beam', h=80, t=10), snd('ev_beam'))
    D['ev_wind'] = _ev(5, 'spot', f('ev_wind', r=15))
    D['ev_palm'] = sum([_ev(5 + i, 'hand', f('ev_palm')) for i in range(16)], [])
    D['ev_take'] = _ev(5, 'chest1', f('ev_take', c=1), snd('ev_take_i')) + _ev(30, 'chest1', f('ev_take', c=2), snd('ev_take_b'))
    # H1 block (lane H1c): the presets of the rebuilt fight; the yellow tell's big size after the plain one
    D['yellow_tell'] += _ev(30, 'chest', f('yellow_tell', t=YELLOW_BIG + 12), snd('yellow_chime'))
    D['hit_cut'] = sum([_ev(5 + 10 * i, 'chest', f('hit_cut', roll=r)) for i, r in enumerate((52, -52, 22, -22))], [])
    D['kick_dust'] = _ev(5, 'low', f('kick_dust', r=12), snd('lunge'))
    D['dash_petals'] = _ev(5, 'low', f('dash_petals', len=90), snd('g_dash'))
    D['flash_blue'] = _ev(5, 'chest', f('flash_blue', t=15), snd('yellow_chime')) + _ev(5 + FLASH_YELLOW_T, 'chest', snd('flash_blue'))
    # (the web as the module calls it: at her body, t 22 = cut2 - web + 2, the overlay beside it; the burst at cut2)
    D['ult_web'] = (_ev(5, 'chest', f('ult_web', t=22), snd('ult_cut1'),
                        'function %shud/ovl {g:"web",in:%d,hold:%d,out:%d}' % ((FN,) + WEB_OVL))
                    + _ev(25, 'chest', f('ult_burst'), snd('ult_cut2')))
    D['ult_burst'] = _ev(5, 'chest', f('ult_burst'), snd('ult_cut2'))
    D['sky_mark'] = _ev(5, 'spotg', f('sky_mark')) + _ev(12, 'spotg', f('sky_pillar', r=24), snd('sky_pillar'))
    D['sky_pillar'] = _ev(5, 'spotg', f('sky_pillar', r=24), snd('sky_pillar'))
    # (P-q's beam from the air; P-n's band as the module calls it: at a floor point, level, 0.6 b up)
    D['qi_beam'] = (_ev(5, 'air', f('qi_beam', len=140), snd('band_sweep'))
                    + _ev(25, 'spotg', 'execute positioned ~ ~0.6 ~ run ' + f('qi_beam', len=160), snd('band_sweep')))
    assert set(D) == set(PRESETS), set(D) ^ set(PRESETS)
    return D


DEMOS = _demos()
DEMO_LEN = {k: max(t for t, _w, _l in v) + 45 for k, v in DEMOS.items()}
DEMO_WHERE = {
    'body': 'at @s rotated as @s rotated ~ 0',
    'low': 'at @s rotated as @s rotated ~ 0 positioned ~ ~0.1 ~',
    'waist': 'at @s rotated as @s rotated ~ 0 positioned ~ ~1.0 ~',
    'chest': 'at @s rotated as @s rotated ~ 0 positioned ~ ~1.3 ~',
    'chest1': 'at @s rotated as @s rotated ~ 0 positioned ^ ^1.2 ^2',
    'fan': 'at @s rotated as @s rotated ~ 0 positioned ^ ^1.1 ^1.2',
    'front': 'at @s rotated as @s rotated ~ 0 positioned ^ ^0.2 ^1.4',
    'line': 'at @s rotated as @s rotated ~ 0 positioned ^ ^1.2 ^1.5',
    'tip': 'at @s rotated as @s rotated ~ 0 positioned ^-0.4 ^1.9 ^1.0',
    'hand': 'at @s rotated as @s rotated ~ 0 positioned ^-0.4 ^1.1 ^0.4',
    'head': 'at @s rotated as @s rotated ~ 0 positioned ~ ~2.4 ~',
    'high': 'at @s rotated as @s rotated ~ 0 positioned ~ ~5 ~',
    'spot': 'at @s rotated as @s rotated ~ 0 positioned ^ ^ ^4.5',
    'spotf': 'at @s rotated as @s rotated ~ 0 positioned ^ ^0.1 ^4.5',
    'spot2': 'at @s rotated as @s rotated ~ 0 positioned ^ ^2 ^4.5',
    'spot3': 'at @s rotated as @s rotated ~ 0 positioned ^ ^0.3 ^4.5',
    'spotg': 'at @s rotated as @s rotated ~ 0 positioned ^ ^ ^3',                  # H1 block: a floor point before it
    'air': 'at @s rotated as @s rotated ~ 0 positioned ~ ~6 ~',                    # H1 block: her blade in the air
    'rift': 'at @s rotated as @s rotated ~ 0 positioned ^-3 ^ ^1',
}


def demo_lens():
    # a prop demo shows its looks 25 t apart: 90 t, longer for the halo's five looks (I1b: p1b / p2b)
    return dict(DEMO_LEN, **{f'prop/{p}': max(90, 25 * len(PROPS[p][1]) + 15) for p in PROPS})


def tests(W):
    T = FN + 'test/'
    stand = (f'summon minecraft:armor_stand ~ ~ ~ {{Tags:["{DEMO}","rlk_room","rlk_mb_aux"],NoGravity:1b,Invulnerable:1b,'
             'ShowArms:1b,NoBasePlate:1b,equipment:{mainhand:{id:"minecraft:iron_sword",count:1},'
             'head:{id:"minecraft:black_carpet",count:1},chest:{id:"minecraft:leather_chestplate",count:1}}}')
    STAND = f'@e[type=minecraft:armor_stand,tag={DEMO},limit=1]'
    W.w('test/stage', ['# The demo stand-in: an armour stand with an iron sword 6 b in front of the executor, facing it (a vanilla',
                       '# stand-in for her body; no rig calls). Its feet are the demo floor (storage fx.fl).',
                       f'# /execute as @p at @s rotated ~ 0 run function {T}stage, then {T}<preset>.',
                       f'function {T}stop',
                       f'execute positioned ^ ^ ^6 run {stand}',
                       f'execute as {STAND} at @s facing entity @p feet run tp @s ~ ~ ~ ~ 0',
                       INIT, f'execute store result storage {STO} fx.fl int 100 run data get entity {STAND} Pos[1]',
                       f'scoreboard players set #demo {OBJ} 0', f'scoreboard players set #dt {OBJ} 0',
                       f'schedule function {T}e/tick 1t replace'])
    W.w('test/stop', ['# Remove the demo stand-in and the test props; the floor back to the arena\'s.', f'kill @e[tag={DEMO}]',
                      f'schedule clear {T}e/tick', f'execute if data storage {STO} fx{{init:{INIT_V}b}} run scoreboard players set #demo {OBJ} 0',
                      f'execute if data storage {STO} fx{{init:{INIT_V}b}} run data modify storage {STO} fx.fl set value {FLOOR * 100}'])
    tick = ['# Demo ticker (scheduled): the running demo\'s events as the stand-in.',
            f'execute unless entity {STAND} run return 0',
            f'execute if score #demo {OBJ} matches 1.. run scoreboard players add #dt {OBJ} 1',
            f'execute as @e[type=minecraft:item_display,tag={DEMO}_mv] at @s run tp @s ^ ^ ^0.6']
    allk = list(DEMOS) + [f'prop/{p}' for p in PROPS]
    lens = demo_lens()
    for k, name in enumerate(allk, 1):
        tick.append(f'execute if score #demo {OBJ} matches {k} as {STAND} run function {T}e/{name}')
        tick.append(f'execute if score #demo {OBJ} matches {k} if score #dt {OBJ} matches {lens.get(name, 80)}.. run '
                    f'function {T}e/end')
    tick.append(f'schedule function {T}e/tick 1t replace')
    W.w('test/e/tick', tick)
    W.w('test/e/end', [f'scoreboard players set #demo {OBJ} 0', f'kill @e[type=minecraft:item_display,tag={DEMO}]',
                       f'kill @e[type=minecraft:marker,tag={DEMO}]'])

    def demo_entry(k, name, doc):
        return [f'# Demo of fx/{name} on the vanilla stand-in (made by test/stage when missing): {doc}',
                f'execute unless entity {STAND} run function {T}stage',
                INIT, f'scoreboard players set #demo {OBJ} {k}', f'scoreboard players set #dt {OBJ} -1',
                f'schedule function {T}e/tick 1t replace']
    for k, (name, events) in enumerate(DEMOS.items(), 1):
        W.w(f'test/{name}', demo_entry(k, f'p/{name}', 'the preset at its executor point with test values, next to the '
                                                      'calls that go with it in the fight.'))
        lines = [f'# Demo "{name}" events (as the stand-in; #dt = the demo tick).']
        for tk, where, line in sorted(events, key=lambda e: e[0]):
            lines.append(f'execute if score #dt {OBJ} matches {tk} {DEMO_WHERE[where]} run {line}')
        W.w(f'test/e/{name}', lines)
    base = len(DEMOS)
    for i, name in enumerate(PROPS):
        k = base + i + 1
        W.w(f'test/prop/{name}', demo_entry(k, f'prop/{name}', 'one display summoned in front of it and dressed, its looks in turn.'))
        looks = [lk for lk in PROPS[name][1] if lk is not None]
        mv = name == 'disc'
        tags = f'["{DEMO}","rlk_room","rlk_mb_aux"{"," + chr(34) + DEMO + "_mv" + chr(34) if mv else ""}]'
        up = {'moon_halo': '^ ^7 ^6', 'seat_rock': '^ ^ ^2', 'lotus': '^ ^ ^2'}.get(name, '^ ^1.2 ^1.5')
        lines = [f'# Demo prop "{name}" (as the stand-in).',
                 f'execute if score #dt {OBJ} matches 1 at @s rotated as @s rotated ~ 0 positioned {up} run summon '
                 f'minecraft:item_display ~ ~ ~ {{Tags:{tags},teleport_duration:1}}',
                 f'execute if score #dt {OBJ} matches 1 as @e[type=minecraft:item_display,tag={DEMO},limit=1,sort=nearest] at @s '
                 f'rotated as {STAND} run tp @s ~ ~ ~ ~ 0']
        if looks:
            for j, lk in enumerate(looks):
                lines.append(f'execute if score #dt {OBJ} matches {1 + 25 * j} as @e[type=minecraft:item_display,tag={DEMO},'
                             f'limit=1,sort=nearest] run function {FN}prop/{name} {{look:"{lk}"}}')
        else:
            lines.append(f'execute if score #dt {OBJ} matches 1 as @e[type=minecraft:item_display,tag={DEMO},limit=1,sort=nearest] '
                         f'run function {FN}prop/{name}')
        W.w(f'test/e/prop/{name}', lines)
    W.w('test/sounds', ['# Click through the sound recipes (tellraw list).',
                        'tellraw @s [{"text":"홍련 sounds: ","color":"#E8466A","font":"minecraft:default"}' +
                        ''.join(f',{{"text":"[{n}] ","color":"#E8C2F6","font":"minecraft:default","click_event":{{"action":"run_command",'
                                f'"command":"/execute at @s run function {FN}snd/{n}"}}}}' for n in SOUNDS) + ']'])
    said = [i for i, v in api.LINES.items() if v]
    W.w('test/hud', ['# The HUD: her first line, the black overlay (over her last line), the warning, the skip prompt - of these what has a text -;',
                     '# all off after 6 s.',
                     *([hud('line', id=said[0])] if said else []), f'schedule function {T}e/hud2 60t replace'])
    W.w('test/e/hud2', [hud('ovl', g='black', **{'in': 0, 'hold': 10, 'out': 3}), *([hud('line', id=said[-1])] if said else []),
                        *([hud('warn', on=1)] if api.HUD_TEXT['warn'] else []), *([hud('skip', s=2)] if api.HUD_TEXT['skip'] else []),
                        f'schedule function {T}e/hud3 60t replace'])
    W.w('test/e/hud3', [hud('clear')])
    kinds = ['# Every fx kind in rows in front of the executor (3 s each):',
             f'# /execute as @p at @s rotated ~ 0 run function {T}kinds']
    for i, kind in enumerate(ALL_KINDS):
        row, colm = divmod(i, 8)
        x = 7.0 - 2.0 * colm
        z = 5 + 2.6 * row
        plane = kind_info(kind)[0]
        if plane == 'flat':
            kinds.append(card(kind, f'^{num(x)} ^0.3 ^{num(z)}', '~ 0', s0=0.3, s1=1.0, life=60, fade=10))
        elif plane in ('lance', 'lancex'):
            kinds.append(card(kind, f'^{num(x)} ^1.2 ^{num(z)}', '~90 0', s0=0.3, s1=1.5, life=60, fade=10))
        else:
            kinds.append(card(kind, f'^{num(x)} ^1.2 ^{num(z)}', '~180 0', s0=0.3, s1=1.0, life=60, fade=10))
    W.w('test/kinds', kinds)


def build_datapack(dp):
    W = Writer(dp)
    engine(W)
    sounds(W)
    hud_funcs(W)
    presets_dp(W)
    props(W)
    tests(W)
    removed = W.flush()
    return len(W.files), removed, W


def manifest():
    return {
        'generator': 'tools/build_mboss_hr_fx.py', 'api': 'tools/mboss_scarlet/api.py §8; scratchpad hr/contract.md §3.3',
        'functions': FN, 'item_models': NS_TEX, 'font': FONT, 'font_range': [f'U+{CP_LO:04X}', f'U+{CP_HI:04X}'],
        'storage': f'{STO} fx.*', 'bossbar': WARN_BAR,
        'owned': {'dirs': [f'{FDIR}/{d}' for d in OWNED_DIRS], 'files': [f'{FDIR}/{f}.mcfunction' for f in OWNED_FILES],
                  'rp': [f'assets/rlk/textures/{TEXDIR}', f'assets/rlk/models/item/{TEXDIR}', f'assets/rlk/items/{TEXDIR}',
                         f'assets/rlk/font/{FONT_NAME}.json', f'assets/rlk/textures/font/{FONT_NAME}']},
        'caps': {'fx': CAP_FX, 'ambient': CAP_AMB, 'afterimage': CAP_AI,
                 'rule': 'never skipped: the ager keeps the newest cards of a pool over its cap (the oldest go, hrFxQ serial)'},
        'objectives': [OBJ] + list(OBJECTIVES), 'fake_players': f'{", ".join(FAKE)} (objective {OBJ})',
        'tags': [TAG, f'{TAG}_c', f'{TAG}_a', f'{TAG}_i', f'{TAG}_new', f'{TAG}_go', f'{TAG}_sh', f'{TAG}_fd', f'{TAG}_hit',
                 f'{TAG}_t', f'{TAG}_nf', BEAM, ANIM, f'{ANIM}_d', f'{ANIM}_p', FOLLOW, FOLLOW_STAY, LEAD, DEMO, f'{DEMO}_mv',
                 KEEP, FCARD],
        'switches': {'keep_on / keep_off': f'cards made between carry {KEEP}: fx/clear (pause, death_start, the ager\'s dead / '
                                           'revive clear) leaves them; the module cleanup and fx/uninstall remove them',
                     'follow_on / follow_off': '@s = the lead: cards made between follow it every tick (its x / z, their own '
                                               'height over it)'},
        'conventions': {'yaw': '+ = to the executor\'s right (offset from its rotation)', 'pitch': '+ = up (elevation)',
                        'roll': 'about the aim (qi_arc 0 flat / 90 vertical); qi_band: lean (+ = top forward); scarlet_line: '
                                '+ lifts the + (right) end', 'units': 'tenths of a block / degrees / ticks',
                        'c': {str(k): v for k, v in {1: 'lilac', 2: 'pink-magenta', 3: 'yellow', 4: 'crimson', 5: 'white'}.items()}},
        'floor': {'clamp_floor_storage': f'{STO} fx.fl (y x 100, default {FLOOR * 100})', 'arc_bearings': ARC_BEAR,
                  'arc_lift_max': ARC_LIFT / 100},
        'sprites': {k: [list(g) for g in v] for k, v in sprite_table().items()},
        'textures': {stem: list(wh) for stem, (wh, _b, _f, _s) in TEXTURES.items()},
        'kinds': {k: {'plane': kind_info(k)[0], 'px': list(kind_info(k)[1]), 'extent': [r4(v) for v in kind_info(k)[2]],
                      'tint': 'neutral' if kind_info(k)[3] else 'painted', 'texture': kind_info(k)[4],
                      'source': 'rift (the rlk:rift model or the fallback)' if k in RIFT else 'own', 'desc': kind_info(k)[5]}
                  for k in ALL_KINDS},
        'rift_models': {k: RIFT_MODEL + v for k, v in RIFT.items()},
        'atlas_px_new': atlas_px(), 'sprite_px': SPRITE_PX, 'sprite_cap': api.KIT_SPRITE_CAP, 'gate_icon_px': GATE_PX,
        'presets': {k: {'args': v[1], 'doc': v[0], 'cards': preset_cards(k), 'c_split': list(SPLIT_CS.get(k, C_ALL)) if v[4] else [],
                        'ambient': k in AMBIENT, 'particles_only': k in PTCL} for k, v in PRESETS.items()},
        'props': {k: {'doc': v[0], 'looks': {str(lk): (list(x) if isinstance(x, tuple) else x) for lk, x in v[1].items()},
                      'billboard': v[2], 'anim': v[3]} for k, v in PROPS.items()},
        'seat_items': {k: {'item': v[0], 'at': list(v[1]), 'scale': list(v[2]) if v[2:] else 1}
                       for k, v in SEAT.items()},
        'sounds': {k: [list(l) for l in v] for k, v in SOUNDS.items()},
        'hud': {k: list(v) for k, v in api.KIT_HUD.items()},
        'lines': {str(k): dict({'text': v, 'steps': len(line_steps(k)), 'on_screen': api.LINE_AT[k][2], 'colour': LINE_COL,
                                'width': text_width(v)},
                               **({'pages': [{'text': p, 'from': a, 'to': b, 'width': text_width(p)} for p, a, b in line_pages(k)]}
                                  if k in api.LINE_PAGES else {}))
                  for k, v in api.LINES.items()},
        'line_max_px': api.LINE_MAX_PX,
        'glyphs': {k: {'cp': f'U+{v[0]:04X}', 'px': list(v[2]), 'height': v[3], 'ascent': v[4]} for k, v in GLYPHS.items()},
        'space': f'U+{SP_NEG1:04X} (-1)',
        'warn': {'bossbar': WARN_BAR, 'text': api.WARN_TEXT, 'component': warn_component()},
        'skip': {'text': api.SKIP_TEXT, 'hint': list(api.SKIP_KEY), 'steps': list(SKIP_COLS)},
        'gate_icon': api.GATE_ICON_MODEL,
        'demos': demo_lens(),
    }


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--resourcepack', help='unpacked resource pack root (assets/...)')
    ap.add_argument('--datapack', default=str(HERE.parent), help='datapack root (data/...)')
    ap.add_argument('--skip-rp', action='store_true', help='only write the datapack functions and the manifest')
    a = ap.parse_args()
    n, removed, _W = build_datapack(a.datapack)
    text = json.dumps(manifest(), ensure_ascii=False, indent=1) + '\n'
    if not MANIFEST.exists() or MANIFEST.read_text(encoding='utf-8') != text:
        MANIFEST.write_text(text, encoding='utf-8')
    msg = (f'scarlet fx kit: {n} functions ({removed} stale removed), {len(PRESETS)} presets, {len(PROPS)} props, '
           f'{len(SOUNDS)} sounds, {sum(api.HUD_TEXT.get(k, True) for k in api.KIT_HUD)} hud calls, '
           f'{sum(map(bool, api.LINES.values()))} of {len(api.LINES)} lines with a text')
    if not a.skip_rp:
        if not a.resourcepack:
            ap.error('--resourcepack is required unless --skip-rp')
        k, px, g, s1 = build_resourcepack(a.resourcepack)
        msg += (f', {k} textures ({px / 1e6:.3f} M new px: sprites {SPRITE_PX} + gate icon {GATE_PX}), {g} glyphs in {FONT}, '
                f'arrival tear: {"the rift models" if s1 else "fallback"}')
    print(msg)


if __name__ == '__main__':
    main()
