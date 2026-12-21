#!/usr/bin/env python3
"""ident_hr.py: identity of the merged 홍련 (Scarlet) tree against the 11-03 handover tree 35b82e5 (I1; scratchpad
hr/i1_brief.md I1a step 7, hr/contract.md §5 "the I1 ident.py allow-list").

    python3 ident_hr.py <datapack root> [--base 35b82e5] [-v]

Read only: the tree's files are hashed as git blobs and compared with `git ls-tree -r <base>` of the tree's own
repository (the worktree; the objects live in /home/user/rlk). Scope = every file under data/ (F: and the rest of the
datapack), every generated manifest of tools/ (tools/**/*manifest*.json, tools/player_motion/compiled_audio.json),
items.md and pack.mcmeta. A file of the scope that is new, changed or gone must be on the allow-list:

  contract §5   D0's arena lines: F:mboss/ar/{box_absorb,clamp,clamp_step,clampw,clampw_step,ensure,fl_off,fl_on,full_rim,
                leash,loaded,marker,ok,oob,sweep,test,tp_in}, F:mboss/arena/clear_all, F:mboss/cb/remove, F:mboss/cleanup,
                F:mboss/fight_vars, F:mboss/uninstall; the new trees F:mboss/ar/hr_field/**, F:mboss/arena/hr_field/**;
                the FN outputs (S1): F:mboss/{sp/reward,test/swon,test/swon_msg_w,death_finish,register,world,fight_vars,
                cleanup_fight,bars_off,bars_on}; what enabling her adds (n 21 / hr_field lines): F:mboss/d/*,
                F:mboss/{register,sp/gate,sp/prep,sp/pp/scarlet,sp/g/scarlet,cb/inc/scarlet}, F:mboss/test/{help_special,
                help_pattern,help_rift_id,help_special_ch}, the arena dispatchers F:mboss/arena/{job_tick,abort} (S1K's
                theme lines, I1b); the module tree F:boss/scarlet/**
  contract §1   SR's hand files: F:items/{register,build_rarbuckets,enh_add}, F:items/tune/b10,
                F:items/hook/{on_hit,stat_buffs,tick_player,on_cast_burst}, F:items/mythic/sword_hwamu/**, F:items/proc/hw_*,
                F:player/{take_damage,dash_iframe,reset_one,update_item,update_item_macro}, F:player/hr_moon/apply,
                F:codex/labels, F:snd/f422..f429, F:load, F:uninstall, items.md
  this boss     its own generated manifests: tools/scarlet_rig_manifest.json (S2a / S2b), tools/mboss_hr_fx_manifest.json
                (S1K, I1b), tools/mboss_scarlet/stub_rig_manifest.json (D0, api.py --write-stub)
  F3 (review)   the pack-wide lines of the lead's decisions: F:view/{tick,ride_tick,sel_xhair} (HR-08: vBig counted down in
                every view), F:lvup/tick (HR-34: no F5 sneak-tap during a boss intro), F:items/hook/on_dash (HR-09: the
                sword's dash window)
  release       pack.mcmeta: the build stamp at the end of its description (README 0-5 step 3; V-I, 11-06)
  lane R        the combat overhaul's removals (11-10, wip/combat-rm): 요이미야 / the bow (char/yoimiya/**, char/bow/**,
                the migration char/migrate_yoi*, the hand files that called them, mboss/px/db), the first-person mode and the
                shoulder view (view/**, lobby/** settings and tutorial texts, char/{ronova,nefer}/def texts), the pick subtitle
                (lvup/pick_sub)
  lane C        the combat overhaul's parry / dodge (11-10, wip/combat-core): player/def/**, the dash files (its charges, gauge
                and i-frame files gone), cm hit context, the boss framework's no-parry / near re-test / glint lines, Raiden's
                hazard land, 홍련's pips and yellow-flag marks, the item / engraving / character texts, the guard clips
  combat P      the late-game lag fixes (11-10): F:player/{tick,hotbar/place,hotbar/wrap,inv/sync,inv/manage,
                inv/order_count2}, F:items/{equip_scan,scan_*,scan_s/*}, F:engravings/info_{build,bucket*,pass*}
  combat B      the balance gauge / groggy (11-10, wip/combat-bal): F:bal/**, the bosses' bal_{ok,on,tick,off} hooks and their
                own groggies' refill lines, the mob / cm / combat / burst hook lines, the cm rig ticks, Raiden's balance stun
  fix A         review A (player side) and B-05 (11-11, wip/combat-fix-a): F:combat/rclick_off (F and a right-click in one
                tick); the rest of its changes are files of lane C / F3 (view/tick: the crosshair after an overlay)
  lane H2       the 홍련 rebuild's cinematic lock FN-cam (11-11, wip/combat-hr2): F:mboss/cam/**, the request lines of
                F:mboss/{main,cleanup_fight,init,uninstall}, F:tick, F:view/tick, F:lvup/tick
  fix lane FB   the enemy side after review B (11-11, wip/combat-fix-b): the framework's np / grp files, the patterns of the
                seven bosses that hold an unparriable hit (the glint call, noparry), cm/ar/shoot, cm/cc/flock, cm/ci/r_hit(_own),
                boss/tachy/{bal_on,core/ground}

  round D seq   the death sequence (12-13, wip/d-seq): F:player/death/** (but the two contract files of lane DM), F:player/{die,
                health_tick,hook_respawn}, F:run/fail and the single guard lines (the list is at LANE_DS)

Prints every allow-listed file that changed (grouped) and fails on anything else (FAIL lines name the files). A gone
file passes only in a group named in ALLOW_GONE.
"""
import hashlib
import re
import subprocess
import sys
from pathlib import Path

ARGS = [a for a in sys.argv[1:] if a != '-v']
VERBOSE = '-v' in sys.argv[1:]
BASE = '35b82e5'
if '--base' in ARGS:
    i = ARGS.index('--base')
    BASE = ARGS[i + 1]
    del ARGS[i:i + 2]
DP = Path(ARGS[0]).resolve()
REPO = DP.parent
F = 'data/rlk/function/'

AR_DISP = ('box_absorb', 'clamp', 'clamp_step', 'clampw', 'clampw_step', 'ensure', 'fl_off', 'fl_on', 'full_rim', 'leash',
           'loaded', 'marker', 'ok', 'oob', 'sweep', 'test', 'tp_in')
ALLOW = {
    'contract §5 D0 arena lines': [F + f'mboss/ar/{n}.mcfunction' for n in AR_DISP]
    + [F + 'mboss/arena/clear_all.mcfunction', F + 'mboss/cb/remove.mcfunction', F + 'mboss/cleanup.mcfunction',
       F + 'mboss/fight_vars.mcfunction', F + 'mboss/uninstall.mcfunction', F + r'mboss/ar/hr_field/.+',
       F + r'mboss/arena/hr_field/.+'],
    'contract §5 FN outputs (S1)': [F + f'mboss/{n}.mcfunction' for n in (
        'sp/reward', 'test/swon', 'test/swon_msg_w', 'death_finish', 'register', 'world', 'fight_vars', 'cleanup_fight',
        'bars_off', 'bars_on')],
    'contract §5 enabling her (n 21 / hr_field lines)': [F + r'mboss/d/[^/]+\.mcfunction']
    + [F + f'mboss/{n}.mcfunction' for n in ('register', 'sp/gate', 'sp/prep', 'sp/pp/scarlet', 'sp/g/scarlet',
                                              'cb/inc/scarlet', 'test/help_special', 'test/help_pattern', 'test/help_rift_id',
                                              'test/help_special_ch', 'arena/job_tick', 'arena/abort')],
    'contract §5 the module tree F:boss/scarlet/**': [F + r'boss/scarlet/.+'],
    'contract §1 SR hand files': [F + f'items/{n}.mcfunction' for n in ('register', 'build_rarbuckets', 'enh_add', 'tune/b10')]
    + [F + f'items/hook/{n}.mcfunction' for n in ('on_hit', 'stat_buffs', 'tick_player', 'on_cast_burst')]
    + [F + r'items/mythic/sword_hwamu/.+', F + r'items/proc/hw_[a-z_]+\.mcfunction']
    + [F + f'player/{n}.mcfunction' for n in ('take_damage', 'dash_iframe', 'reset_one', 'update_item', 'update_item_macro',
                                               'hr_moon/apply')]
    + [F + 'codex/labels.mcfunction', F + r'snd/f42[2-9]\.mcfunction', F + 'load.mcfunction', F + 'uninstall.mcfunction',
       'items.md'],
    'this boss\'s generated manifests': ['tools/scarlet_rig_manifest.json', 'tools/mboss_hr_fx_manifest.json',
                                         'tools/mboss_scarlet/stub_rig_manifest.json'],
    'F3 review fixes (pack-wide lines)': [F + f'view/{n}.mcfunction' for n in ('tick', 'ride_tick', 'sel_xhair')]
    + [F + 'lvup/tick.mcfunction', F + 'items/hook/on_dash.mcfunction'],
    # F-I (f2-8, V2R-02): start_go shows the bars only while the spawn hook left them on (#mbBarOff; build_mboss_core.py)
    'F-I review fixes (pack-wide lines)': [F + 'mboss/start_go.mcfunction'],
    # V-I (11-06): every release re-stamps the datapack's pack.mcmeta description (README 0-5 step 3)
    'release build stamp (README 0-5 step 3)': ['pack.mcmeta'],
    # combat lane P (11-10, wip/combat-perf; plan/combat/research_misc.md §4): the late-game lag fixes — rebuilt hotbar items
    # finished inside player/tick, the F-swap event, the inventory sync / equipment scan / engraving sort fast paths;
    # order_count2's temporaries no longer overwrite load's constant #c2 tmp
    # (items/enh_add, load, uninstall are already on the SR list)
    'combat P late-game lag (11-10)': [F + f'player/{n}.mcfunction' for n in ('tick', 'hotbar/place', 'hotbar/wrap', 'inv/sync',
                                                                               'inv/manage', 'inv/order_count2')]
    + [F + 'items/equip_scan.mcfunction', F + r'items/scan_[a-z_]+\.mcfunction', F + r'items/scan_s/[a-z_]+\.mcfunction']
    + [F + r'engravings/info_(build|bucket|bucket_loop|bucket_put|pass|pass_one)\.mcfunction'],
}
# 11-10 combat overhaul, lane R (wip/combat-rm; tools/dev/plan/combat/r_progress.md): the files it changes, adds and removes
# on purpose (요이미야 and the bow, the first-person mode and the shoulder view, the pick subtitle in combat). Its removals
# are the only allowed `gone` files.
LANE_R = 'combat overhaul R (11-10): 요이미야 / bow, first person / shoulder view, pick subtitle'
VIEW_GONE = 'mode|mode_do|mode_help|on|off|ride|rot|rot_lead|cam_go|cam_step|cam_put|cam_y|cam_calc|dur_set|dur_set2|set|tune|tune_apply'
ALLOW[LANE_R] = (
    [F + r'char/yoimiya/.+', F + r'char/bow/[a-z_0-9]+\.mcfunction', F + r'char/migrate_yoi(?:_[a-z]+)?\.mcfunction',
     F + 'char/weapon_item_bow.mcfunction', F + r'char/(?:ronova|nefer)/def\.mcfunction', F + 'mboss/px/db.mcfunction',
     F + 'mboss/px/db/aurend.mcfunction', F + r'lobby/set/s2[0245]\.mcfunction', F + rf'view/(?:{VIEW_GONE})\.mcfunction']
    + [F + f'char/{n}.mcfunction' for n in ('burst_go', 'burst_wind', 'cast_skill', 'load_cur', 'player_init', 'reg_items',
                                             'setup', 'tick')]
    + [F + f'combat/{n}.mcfunction' for n in ('apply', 'apply_mods', 'on_attack', 'rclick_do')]
    + [F + f'lobby/{n}.mcfunction' for n in ('act', 'build', 'set/cam', 'set/labels', 'tick', 'tut/s1', 'tut/s11')]
    + [F + f'player/{n}.mcfunction' for n in ('f_key', 'hotbar/fix_attack', 'level/up', 'swing/jump', 'swing/tick', 'tick')]
    + [F + f'view/{n}.mcfunction' for n in ('av_unwrap', 'burst_camera_apply', 'burst_camera_tick', 'hand_wrap', 'hold', 'move',
                                             'rays', 'slow', 'spawn', 'sync', 'ttl_blank')]
    + [F + n for n in ('items/q/run.mcfunction', 'lvup/pick_sub.mcfunction', 'mob/tick.mcfunction', 'room/fall/mob_reward.mcfunction',
                       'room/fall/player.mcfunction', 'tick.mcfunction')])
# 11-10 combat overhaul, lane C (wip/combat-core; tools/dev/plan/combat/c_progress.md): the parry on F, the dodge replacing the
# dash (its charge / gauge / i-frame files are removed on purpose), the damage context and judge (player/def/**), the boss
# framework's no-parry / near re-test / glint, Raiden's hazard land, 홍련's pips and yellow-flag marks, the readers, lores
LANE_C = 'combat overhaul C (11-10): parry, dodge, damage context, unparriable attacks'
_LANE_C_FN = (
    'boss/apep/org/pj_end', 'boss/raiden/hazard/land', 'boss/raiden/hazard/land_nd',
    'boss/raiden/hazard/new', 'boss/raiden/hazard/try', 'boss/raiden/hazard/try_near', 'boss/scarlet/core/setup',
    'boss/scarlet/fx/hud/warn', 'boss/scarlet/g/disc/throw', 'boss/scarlet/p/a10/k/21', 'boss/scarlet/p/a9/k/27',
    'boss/scarlet/shield/pip', 'char/arlecchino/def', 'char/cd_cut', 'char/clorinde/auto_tick', 'char/clorinde/def',
    'char/lumine/def', 'char/motion/guard', 'char/navia/def', 'char/nefer/def', 'char/ronova/def', 'char/skirk/def',
    'cm/hit_pl', 'cm/hit_pl2', 'cm/pj/cb_boom', 'cm/pj/ic_boom', 'cm/sh/rcontact', 'combat/atkblock_manage',
    'combat/rclick_do', 'element/on_player_hurt', 'engravings/dash/regen', 'engravings/register', 'engravings/scan',
    'engravings/scan_more', 'items/epic/crane_feather/def', 'items/epic/lifeline/def', 'items/hook/on_basic_attack',
    'items/hook/on_dash', 'items/hook/on_dash_move', 'items/hook/on_parry', 'items/hook/on_parry_press',
    'items/hook/on_pdodge', 'items/hook/tick_player', 'items/legendary/pain_despair/def',
    'items/legendary/sword_kirion/def', 'items/mythic/sword_hwamu/def', 'items/proc/hw_ctr', 'items/proc/hw_ctr_q',
    'items/proc/hw_dash', 'items/proc/hw_due', 'items/proc/hw_reset', 'items/proc/kslash_burst',
    'items/proc/lifeline_fire', 'items/rare/kinetic_scale/def', 'items/tune/b10', 'items/tune/b7', 'load',
    'lobby/tut/s1', 'mboss/cproto/test/help', 'mboss/fight_vars', 'mboss/hurt', 'mboss/hurt_bol', 'mboss/hurt_ctx',
    'mboss/hurt_dodge', 'mboss/hurt_nd', 'mboss/hz/disc', 'mboss/hz/full', 'mboss/hz/hurt', 'mboss/hz/hurt_pm',
    'mboss/hz/init', 'mboss/hz/line', 'mboss/hz/near', 'mboss/hz/np_def', 'mboss/hz/ring', 'mboss/hz/sector',
    'mboss/init', 'mboss/near_all', 'mboss/np_glint', 'mboss/opts_reset', 'mboss/pj/hit', 'mboss/pj/launch',
    'mboss/pj/near', 'mboss/pl_dot', 'mboss/uninstall', 'player/dash', 'player/dash_fail', 'player/dash_go',
    'player/dash_iframe', 'player/dash_move_tick', 'player/dash_refill', 'player/dash_regen', 'player/dash_sub',
    'player/dash_up_x', 'player/f_key', 'player/hotbar/fix_attack', 'player/hotbar/tick', 'player/hud/build',
    'player/hud/build_slot', 'player/hud/part', 'player/hud/setup', 'player/hud/tick', 'player/init',
    'player/knockback/start', 'player/nudge', 'player/step_move_tick', 'player/swing/tick', 'player/take_damage',
    'player/tick', 'tick', 'uninstall', 'view/av_tick', 'view/dash_dir', 'view/move', 'view/ride_tick')
ALLOW[LANE_C] = ([F + f'{n}.mcfunction' for n in _LANE_C_FN]
                 + [F + r'player/def/.+\.mcfunction', F + r'char/motion/clips/(?:arle|skirk|navia)/guard/.+\.mcfunction',
                    F + r'char/motion/(?:arle_fx|skirk_fx|navia_fx|events/arle|events/skirk|events/navia)/guard\.mcfunction',
                    'items.md'])
# 11-11 combat overhaul, fix lane A (wip/combat-fix-a; tools/dev/plan/combat/fa_progress.md): review A (player side) and B-05.
# Its other files are lane C's (player/def/**, player/dash*, f_key, the lores, load, tick ...) and F3's view/tick; new here:
ALLOW['combat fix A (11-11): review A (player side), B-05'] = [F + 'combat/rclick_off.mcfunction']
# ... and its hand-off A-10 (f), done on wip/combat for the 11-11 release (be0016710): the comment of Azhdaha's brand cleanse
# names the new rule (tools/mboss_azhdaha/brand.py)
ALLOW['11-11 release (be0016710): Azhdaha brand cleanse comment'] = [F + 'boss/azhdaha/brand/dodge.mcfunction']
# round V (11-11, lane VB; v_brief.md §3 VB 5): the boss bar's under bar can show segment dividers (#buSubSeg bu; 홍련's 5-segment
# gauge): one gated line more in bossui/sub, the option's reset in bossui/draw (tools/build_bossbar.py); no other boss sets it
ALLOW['round V lane VB (11-11): the under bar\'s segment dividers'] = [F + 'bossui/draw.mcfunction', F + 'bossui/sub.mcfunction']
# 11-10 combat overhaul, lane B (wip/combat-bal; tools/dev/plan/combat/b_progress.md): the balance gauge and groggy —
# the generated rlk:bal/** (tools/build_balance.py), the boss modules' balance hooks (mboss_lib.BAL_HOOKS) and the lines that
# call / refill it (their own groggies), the mob / cm / combat hook lines, the cm rig ticks' groggy branch, Raiden's
# balance stun, the boss bars' pip row. It removes nothing.
LANE_B = 'combat overhaul B (11-10): balance gauge / groggy'
ALLOW[LANE_B] = (
    [F + r'bal/.+', F + r'(?:mboss|boss)/[a-z]+/bal_(?:ok|on|tick|off)\.mcfunction', F + r'cm/[a-z]{2}/rig/tick\.mcfunction']
    + [F + f'{n}.mcfunction' for n in (
        'mob/setup', 'mob/tick', 'mob/hb_cleanup', 'cm/tick', 'cm/sb/tick', 'combat/apply', 'combat/apply_mods',
        'combat/clear_atkflags', 'char/after_hit', 'char/lumine/jav_spawn', 'char/lumine/jav_hit', 'items/hook/burst_dmg',
        'element/frz_end', 'mboss/bars', 'mboss/guardian/groggy/begin', 'mboss/butterfly/groggy/begin',
        'mboss/fieldgen/groggy/begin', 'boss/arlecchino/core/stun_start', 'boss/arlecchino/hud/bar_stun',
        'boss/tachy/el/backfire', 'boss/tachy/mantle/break', 'boss/raiden/bars', 'boss/raiden/tick',
        'boss/raiden/exhausted_start', 'boss/raiden/sg/stun_begin', 'boss/raiden/sg/stun_tick')])
# 11-11 홍련 rebuild, lane H2 (wip/combat-hr2; tools/dev/plan/combat/hr2_progress.md): the cinematic lock FN-cam — the generated
# F:mboss/cam/** and its request lines in the framework's shared files (tools/build_mboss_core.py), rlk:tick's hold / release
# lines, view/tick's guard, lvup/tick's held-sneak line; the RIGLIB look target changes only her own rig (F:boss/scarlet/**)
LANE_H2 = '홍련 rebuild H2 (11-11): the cinematic lock FN-cam'
ALLOW[LANE_H2] = ([F + r'mboss/cam/.+\.mcfunction']
                  + [F + f'{n}.mcfunction' for n in ('mboss/main', 'mboss/cleanup_fight', 'mboss/init', 'mboss/uninstall', 'tick',
                                                     'view/tick', 'lvup/tick')])
# round V, lane VC (wip/v-cam; tools/dev/plan/combat/vc_progress.md): FN-cam on display cameras - beyond LANE_H2's files the
# tick advancement of mboss/cam/post, the sapphire chat line held back during a lock and the mob lure's blank skin
LANE_VC = 'round V lane VC (11-11): the display camera, the lock\'s loot line and blank skins'
ALLOW[LANE_VC] = [r'data/rlk/advancement/mboss/cam_post\.json', F + r'combat/sap_absorb\.mcfunction', F + r'cm/lure_new\.mcfunction']
# 11-11 홍련 rebuild, lane H3 (wip/combat-hr3; tools/dev/plan/combat/h3_progress.md): the cutscene actor — the generated
# rlk:char/cine/** and its manifest (tools/build_player_cine.mjs, run by build_player_rig.mjs). It changes and removes nothing.
LANE_H3 = 'scarlet rebuild H3 (11-11): the cutscene actor'
ALLOW[LANE_H3] = [F + r'char/cine/.+', r'tools/player_motion/cine/manifest\.json']
# 11-11 combat overhaul, fix lane FB (wip/combat-fix-b; tools/dev/plan/combat/fb_progress.md, review/rulings_B.md): the
# unparriable rule without size thresholds and its warning glint at the tell (the framework's np / grp files, the seven boss
# modules' patterns that hold an unparriable hit), one volley = one answer, the archer's arrow / the conjurer's cicins, the
# Tachy groggy on the floor. It removes nothing. (bal/boss/may and boss/raiden/hazard/new are in the B / C groups.)
LANE_FB = 'combat overhaul fix B (11-11): unparriable rule, warning glint, volley answer, mob / groggy fixes'
ALLOW[LANE_FB] = (
    [F + f'mboss/{n}.mcfunction' for n in (
        'grp_hit', 'grp_mark', 'grp_new', 'd/np_at', 'np_gate', 'np_glint_here', 'hz/np_auto', 'hz/hurt_pm_dodge')]
    + [F + r'mboss/guardian/p/(?:flyslam|fail)/.+', F + r'mboss/butterfly/p/release/.+', F + r'mboss/fieldgen/p/burst/.+',
       F + r'boss/azhdaha/p/(?:frost|burrow3|meteor)/.+', F + r'boss/apep/p/(?:tail|glow|wither)/.+',
       F + r'boss/tachy/(?:bal_on|core/ground|p/l/.+|p/mantle/nova/.+)\.mcfunction',
       F + r'boss/arlecchino/(?:core/np|p/(?:f1|g1|q4|q5a|q5b|q6)/.+)\.mcfunction',
       F + r'cm/(?:ar/shoot|cc/flock|ci/r_hit|ci/r_hit_own)\.mcfunction'])
# Round V, lane VP (11-11, wip/v-player; tools/dev/plan/combat/vp_progress.md): the perfect parry / perfect dodge beat and its
# presentation - the hand files of player/def/** (fx, beat), the beat's gates and clock users (rlk:tick, mob/tick, cm worlds,
# player/tick, hurt_elem, the three core hooks + the three beat dispatchers, the six effect kits' clocks, 야타용왕 / 역장 stamps),
# the avatar's clips and stand-in rig, load / uninstall lines. Gone: the old glyph titles, the jolt and the ground arc.
LANE_VP = 'round V lane VP (11-11): the perfect parry / dodge beat, tiers, the avatar clips and the weapon glow'
ALLOW[LANE_VP] = (
    [F + r'player/def/.+', F + r'(?:tick|load|uninstall)\.mcfunction', F + r'mob/tick\.mcfunction', F + r'cm/(?:pj/)?world\.mcfunction',
     F + r'player/(?:tick|hurt_elem|dash_go)\.mcfunction', F + r'combat/(?:do_swing|on_skill)\.mcfunction',
     F + r'mboss/(?:main|np_gate|pl_dot2|d/beat_parried|d/beat_release|d/beat_rock)\.mcfunction',
     F + r'char/motion/(?:beat|lite)/.+', F + r'char/motion/clips/(?:arle|skirk|navia)/p(?:parry|dodge)(?:_i)?/.+',
     F + r'char/motion/(?:(?:arle|skirk|navia)_fx|events/(?:arle|skirk|navia))/p(?:parry|dodge)(?:_i)?\.mcfunction',
     F + r'(?:boss/(?:apep|azhdaha|tachy|arlecchino)|mboss/(?:butterfly|fieldgen))/fx/.+',
     F + r'boss/azhdaha/(?:ai/sample4|on_hit)\.mcfunction', F + r'mboss/fieldgen/(?:on_hit|field/banner|hud/banner_cut)\.mcfunction',
     r'data/rlk/tags/entity_type/beat_disp\.json'])
# Round W, lane WP (11-12, wip/w-player; tools/dev/plan/combat/wp_progress.md): the dash is gone - the reference game's dodge
# set (player/dash*, player/dodge/**, combat/rc_hold's held-repeat flag), the dodge clips dash / dash_l / dash_b / dash2 of every
# character (char/motion/{dash*,clips/*/dash*,*_fx/dash*,events/*/dash*}; 나비아's old dash fx / audio gone), the parry sounds
# and the faster perfect dodge (player/def/**, char/motion/beat|lite: group VP), the audio manifest; the whiff ladder's lines of
# player/f_key (w_brief §6; listed here by the integration: test_cam D1 reads the round V / W groups)
LANE_WP = 'round W lane WP (11-12): the dodge set replaces the dash, parry sounds, the faster perfect dodge'
ALLOW[LANE_WP] = (
    [F + r'player/(?:dash[a-z_]*|dodge/.+|f_key)\.mcfunction', F + r'combat/rc_hold\.mcfunction',
     F + r'char/motion/dash(?:2|_l|_b|_face)?\.mcfunction', F + r'char/motion/clips/(?:arle|skirk|navia)/dash(?:2|_l|_b)?/.+',
     F + r'char/motion/(?:(?:arle|skirk|navia)_fx|events/(?:arle|skirk|navia))/dash(?:2|_l|_b)?\.mcfunction',
     F + r'char/motion/navia_fx/dash/.+', F + r'char/motion/audio/navia/dash\.mcfunction',
     r'tools/player_motion/compiled_audio\.json'])
# Round V, the integration (11-12, wip/v-int; tools/dev/plan/combat/vi_progress.md): the developer fallback mob of room/mob_summon
# (`#mobTmp room 1`) is a zombie (lane VC's blank husk texture hides a husk)
ALLOW['round V integration (11-12): the developer fallback mob is a zombie'] = [F + r'room/mob_summon\.mcfunction']
# Round W, the integration (11-12, wip/w-int; tools/dev/plan/combat/wi_progress.md): 홍련's damage numbers smaller and beside her
# (review w T3-09: combat/apply's two number lines skip her body, combat/text_normal_side + _n / text_crit_side), a dodge in flight
# ends when a locked sequence holds the player (player/tick -> player/dodge/cut), the cartwheel's stand-in rig ticks without a
# beat (rlk:tick)
LANE_WI = 'round W integration (11-12): her damage numbers beside her, the dodge cut by a lock, the stand-in rig without a beat'
ALLOW[LANE_WI] = [F + r'combat/(?:apply|text_normal_side(?:_n)?|text_crit_side)\.mcfunction', F + r'player/(?:tick|dodge/cut)\.mcfunction',
                  F + r'tick\.mcfunction']
# round W follow-up (11-16, the user): the F5 seat no longer prints its chat hint (view/seat_new); the out-of-combat sprint
# multiplier lives in view/move (listed here too: test_cam D1 reads only the round V / W groups) and load
LANE_W1116 = 'round W follow-up (11-16): no F5 chat hint, the out-of-combat sprint'
ALLOW[LANE_W1116] = [F + r'view/(?:seat_new|move)\.mcfunction']
# Round X, lane XB (11-16, wip/x-body; tools/dev/plan/combat/xb_progress.md): the body rule of 홍련's fight on the player's side (the
# walk, the dodge set, 클로린드's nudge, 아를레키노's E stop short of her / a boss body) and the framework's knockback mode 2 (away
# from the boss body: mboss/kb_src, hz/init, hurt's comment; build_mboss_core.py)
LANE_XB = 'round X lane XB (11-16): the body rule on the player\'s side, the knockback away from the boss body'
ALLOW[LANE_XB] = [F + r'view/(?:move|body_rule|body_sqrt)\.mcfunction',
                  F + r'player/(?:dash_move_tick|step_move_tick|step_body|body_next|dodge/body)\.mcfunction',
                  F + r'char/arlecchino/skill_dash\.mcfunction', F + r'mboss/(?:kb_src|hurt|hz/init)\.mcfunction']
# Round Y, lane YP (11-30, wip/y-player; tools/dev/plan/combat/yp_progress.md): the double dodge is removed (the user: 「더블 닷지는
# 없애」) - player/dash, dash_go, dash_dir, dash_move_tick, dodge/{away,body,cut,len,speed,stop}, def/dodge_stamp, player/tick,
# combat/rc_hold, rlk:tick, load and the generated char/motion/{dash,dash_b,beat/dodge,beat/parry,lite/tick} change; gone:
# player/dodge/{again,side,clear,clear2,snd_flip,speed2}, char/motion/dash2, every clip / fx / event file dash2, the stand-in rig's
# lite/{f/**,start_f,face}, and the pose files round W left behind past the shortened dash (6 t) / pdodge (13 t) clips. The
# out-of-combat sprint: x 2 (load) and eased (view/move, the new view/sprint_ramp). Most of these paths already belong to the
# round V / W / X groups above (the first group that allows a path names it); this group is the round's own list.
LANE_YP = 'round Y lane YP (11-30): the double dodge removed, the out-of-combat sprint x 2 and eased'
ALLOW[LANE_YP] = [F + r'view/(?:move|sprint_ramp)\.mcfunction',
                  F + r'player/(?:dash[a-z_]*|dodge/.+|tick|def/dodge_stamp)\.mcfunction', F + r'combat/rc_hold\.mcfunction',
                  F + r'(?:tick|load)\.mcfunction', F + r'char/motion/dash(?:2|_l|_b)?\.mcfunction',
                  F + r'char/motion/clips/(?:arle|skirk|navia)/(?:dash2?|pdodge(?:_i)?)/.+',
                  F + r'char/motion/(?:(?:arle|skirk|navia)_fx|events/(?:arle|skirk|navia))/dash2\.mcfunction',
                  F + r'char/motion/(?:beat|lite)/.+']
# Round Z, lane ZE (12-12, wip/z-engine; tools/dev/plan/combat/ze_progress.md): the engine's every-tick path made cheaper with the
# same result - rlk:tick's mob lines bounded to the pack's own space (mob/outside lets go of a pack mob that left it), one pass in
# mob/shield_ensure (shield_sync / shield_new / shield_new_end), the health bar written only on change (mob/tick, hb_w, hb_txt,
# hb_spawn), the player's NBT reads replaced by criteria (player/tick, hunger(_nbt), health_tick, health_calm, dash_prev; the
# objectives in load), the lobby's aim ray skipping empty space (lobby/obj/aim_step, aim_skip), a stale comment (healorb_absorb).
LANE_ZE = 'round Z ZE (12-12): the every-tick path - the mob box, one-pass shield, bars on change, player NBT reads'
ALLOW[LANE_ZE] = [F + r'(?:tick|load)\.mcfunction',
                  F + r'mob/(?:tick|outside|hb_spawn|hb_w|hb_txt|shield_ensure|shield_sync|shield_new|shield_new_end)\.mcfunction',
                  F + r'player/(?:tick|hunger|hunger_nbt|health_tick|health_calm|dash_prev)\.mcfunction',
                  F + r'lobby/obj/(?:aim_step|aim_skip)\.mcfunction', F + r'combat/healorb_absorb\.mcfunction',
                  # the avatar's place read through a marker (util/pos_at): view/move's #ax / #az, the minimap's cell
                  F + r'util/pos_at\.mcfunction', F + r'view/move\.mcfunction', F + r'minimap/signature\.mcfunction']
# Round Z, lane ZV (12-12, wip/z-view; tools/dev/plan/combat/zv_progress.md): the walk stutter (the user: 「그냥 걸어다닐 때 캐릭터가
# 시점을 뒤늦게 따라오면서 뚝뚝 끊기는 현상이 있어.」) - the player rig (rlk_pm) and the stand-in rig (rlk_pl) ride the avatar instead
# of being teleported to it every tick: every generated file of char/motion/** changes (the rider height 1.8 leaves each pose's
# translation, the displays are summoned at the rider point with the tag rlk_prd and no cull box, the follow lines turn the
# displays with `rotate`), the new char/motion/ride/{on,held,late}
LANE_ZV = 'round Z ZV (12-12): the player rig rides the avatar (the walk stutter)'
ALLOW[LANE_ZV] = [F + r'char/motion/.+']
# Round Z, lane ZI (12-12, wip/z-items; tools/dev/plan/combat/zi_progress.md): the item pass. The item tick sleeps while no item
# timer runs (items/hook/tick_player = the gate and the idle path, the new items/hook/tick_full = the old body, the wake line
# before every timer start in items/hook/** and items/proc/**, items/equip_scan, items/register, items/tune/apply), the world
# hook returns when no item entity exists (tag rlk_ie on every summon of items/proc/**, items/hook/ie_adopt), and the effect
# fixes (the shot trail of five items, the demonomicon's item-damage mark, the talisman's trigger).
LANE_ZI = 'round Z ZI (12-12): the item tick sleeps without a running timer, the item effect fixes'
ALLOW[LANE_ZI] = [F + r'items/(?:hook|proc)/.+\.mcfunction', F + r'items/(?:equip_scan|register)\.mcfunction',
                  F + r'items/tune/apply\.mcfunction']
# Round D, lane DS (12-13, d_brief.md 4): the death sequence. The player is not killed any more: player/die starts
# player/death/** (the state machine dthP / dthT: kneeling in place, the fade to black, the death room with its two buttons,
# the way back through player/on_respawn), player/health_tick hands the new state to player/death/hp_hold, player/hook_respawn
# gets the "none of these -> lobby" line of the 돌아가기 path, run/fail drops its big title on that path. Single guard lines
# (keyed on dthP / #dthOn): rlk:tick, view/tick, combat/on_attack, combat/rclick_do, lvup/toggle, player/take_damage,
# player/hurt_elem, player/heal, room/fall/player, cm/world, combat/healorb_tick, combat/gold_tick, room/remove; the
# objectives and timeline constants in load, the removals in uninstall. (player/death/pose_on and pose_off are the contract
# files lane DM fills; the lead's base tree carries them as stubs, so this group names the whole folder.)
LANE_DS = 'round D seq (12-13): the death sequence - not killed, the fades, the death room, the way back'
ALLOW[LANE_DS] = [F + r'player/death/[a-z0-9_]+\.mcfunction',
                  F + r'player/(?:die|health_tick|hook_respawn|take_damage|hurt_elem|heal)\.mcfunction',
                  F + r'run/fail\.mcfunction', F + r'(?:tick|load|uninstall)\.mcfunction', F + r'view/tick\.mcfunction',
                  F + r'combat/(?:on_attack|rclick_do|healorb_tick|gold_tick)\.mcfunction', F + r'lvup/toggle\.mcfunction',
                  F + r'room/(?:fall/player|remove)\.mcfunction', F + r'cm/world\.mcfunction']
# Round Z, lane ZR (12-12, wip/z-rooms; tools/dev/plan/combat/zr_progress.md): the room flow's long ticks - the zone build
# functions (room/lz/*, tools/flatten_zones.py's output) write each block once and are sliced, the zone behind a door is built
# ahead one slice a tick (door_near, door_pre, zone_pre, zb_*), the previous map is erased one cell a tick (zone_erase,
# erase_cells, eq_tick, eq_near, zone_clean, zone_clean_bb), a wave is summoned over a few ticks (mob_wave, mob_batch,
# combat_*), the objective zs (load, uninstall).
LANE_ZR = 'round Z ZR (12-12): the room flow - sliced zone builds ahead of the door, the erase one cell a tick, the wave over a few ticks'
ALLOW[LANE_ZR] = [F + r'room/lz/[a-z0-9_]+\.mcfunction',
                  F + r'room/(?:tick|clear|wipe|door_near|door_pre|door_reveal|zone_build|zone_pre|zone_erase|zone_clean|zone_clean_bb)\.mcfunction',
                  F + r'room/(?:zb_fn|zb_rest|zb_slice|zb_step|zb_tick|erase_cells|eq_tick|eq_near)\.mcfunction',
                  F + r'room/(?:mob_wave|mob_batch|combat_start|combat_tick|combat_wait|combat_more)\.mcfunction',
                  F + r'(?:load|uninstall)\.mcfunction']
# Round Z, lane ZC (12-12, wip/z-chars; tools/dev/plan/combat/zc_progress.md): the seven kits. The icons beside the avatar ride it
# (나비아's 결정 파편 rlk_nvsh, 로노바's 잔향 rlk_rnec: sh_build / sh_tick, ec_build / ec_tick, the new char/krd/{on,held,late}); the
# floating catalysts ride one carrier that alone is teleported (로노바 25 pieces, 네페르 87: cat_spawn / cat_tick / cat_tp and the new
# cat_mount / cat_rm / cat_turn / cat_turn_m; 로노바's na / echo_fire / cat_flash take the carrier's place; player_init removes the
# carriers); 네페르's 풀 이슬 moves only the rows that exist (dw_tick, the new dw_tp); 아를레키노's mark upkeep sleeps while no mark is
# left (tick, mk_spawn, the new mk_live); typed selectors (navia/tick, lumine/tick); one text (아를레키노's summary of the burst heal,
# 4 % / 10 % -> 30 % / 40 %) and two stale header comments (clorinde/lunge, ronova/doom).
LANE_ZC = 'round Z ZC (12-12): the kits - icons and catalysts ride, the mark upkeep sleeps, one stale text'
ALLOW[LANE_ZC] = [F + r'char/krd/(?:on|held|late)\.mcfunction',
                  F + r'char/navia/(?:sh_build|sh_tick|tick)\.mcfunction',
                  F + r'char/ronova/(?:ec_build|ec_tick|cat_spawn|cat_tick|cat_tp|cat_10|cat_mount|cat_rm|cat_turn|cat_turn_m|cat_flash|na|echo_fire|doom)'
                  r'\.mcfunction',
                  F + r'char/nefer/(?:cat_spawn|cat_tick|cat_tp|cat_10|cat_mount|cat_rm|cat_turn|cat_turn_m|dw_tick|dw_tp)\.mcfunction',
                  F + r'char/arlecchino/(?:tick|mk_spawn|mk_live|def)\.mcfunction',
                  F + r'char/(?:lumine/tick|clorinde/lunge|player_init)\.mcfunction']
# Round Z, lane ZM (12-12, wip/z-mobs; tools/dev/plan/combat/zm_progress.md): the custom mobs' every-tick path made cheaper with
# the same result - a rig looks for its parts near its brain first (rig/near; rig/far and rig/pos_far are the old whole-world
# way, taken when a part is missing or the brain was carried) and names them with bounded selectors afterwards (tools/
# cm_rig_near.mjs for chapter 1, tools/ch2mob/rig_near.py for chapters 2 and 3), cm/clean returns in a held tick of the beat
# (every rig used to play its death there) and skips its whole-world passes while nothing is orphaned, the shield bearer's
# bar is written only when its width changes (cm/sh/bar; objective cmShW in load / uninstall).
LANE_ZM = 'round Z ZM (12-12): the custom mobs - rig parts found near the brain, cm/clean idle and held ticks, shield bar on change'
ALLOW[LANE_ZM] = [F + r'cm/clean\.mcfunction', F + r'cm/sh/bar\.mcfunction', F + r'(?:load|uninstall)\.mcfunction',
                  F + r'cm/(?:sw|ar|fm|im|sh)/rig/(?:tick|frozen|near|far|pos_far|pose/.+)\.mcfunction',
                  F + r'cm/cn/rig/(?:tick|near|far)\.mcfunction',
                  F + r'cm/c2/rig_frozen\.mcfunction', F + r'cm/(?:ns|sl|ss|sp|dr|fu|em|cw)/rig/(?:tick|check|pose/.+)\.mcfunction',
                  F + r'cm/(?:kr|nj|cc|ci|cs|rv|pc)/rig/(?:tick|face|frozen|near|far|pose/.+)\.mcfunction']
# the user 12-13 "weaker and shorter swing slow": #swSlow 50 -> 75 and the new #swSlowT 6 (load), swT / swPrev counted by
# player/swing/tick (cleared by swing/release, removed by uninstall), read by view/move's two slow lines
ALLOW['12-13: the swing slow is weaker (x 0.75) and lasts the first 6 ticks of a swing'] = [
    F + r'(?:load|uninstall)\.mcfunction', F + r'player/swing/(?:tick|release)\.mcfunction', F + r'view/move\.mcfunction']
# Round D, lane DM (12-13, wip/d-motion; tools/dev/plan/combat/dm_progress.md): the avatar's death motion (the user: kneel, both
# knees land, then the head drops; the end pose held). One body track (tools/player_motion/beat/clips.json `death`) for all seven:
# the rig characters' clips death / death_i (char/motion/clips/<char>/death*, <char>_fx, events), the stand-in rig's frames
# (char/motion/lite/k/*), the runtime char/motion/death/* behind the two contract functions player/death/pose_on / pose_off,
# the guard line in char/motion/{tick,start,dash,dash_l,dash_b,beat/parry,beat/dodge,beat/wglow_on,beat/tint_on}, the driver's
# re-arm in char/motion/init; the objectives dmOn / dmT / dmKind / dmChar and the published ticks #dmKnee / #dmHead / #dmLen tmp
# (load, uninstall).
LANE_DM = 'round D motion (12-13): the avatar\'s death motion - kneel, the head drops, the end pose held'
ALLOW[LANE_DM] = [F + r'char/motion/.+', F + r'player/death/pose_(?:on|off)\.mcfunction', F + r'(?:load|uninstall)\.mcfunction']
# 12-13c (the user): the death room's black lining (night vision showed the concrete: player/death/room_build, enter, ui_draw),
# three texts gone - the chat line of char/select, the retry-by-command line of run/fail, the lobby's game title (lobby/build,
# built 13 in lobby/tick)
ALLOW['12-13c: the death room lining, three texts removed'] = [
    F + r'player/death/(?:room_build|enter|ui_draw)\.mcfunction', F + r'char/select\.mcfunction', F + r'run/fail\.mcfunction',
    F + r'lobby/(?:build|tick)\.mcfunction']
# 12-13d (the user: an item taken on the cursor and thrown vanished): in creative / developer mode the inventory pass makes no
# drop, so the thrown stack is turned into the pack's drop instead of being killed (cleanup_grounditems -> items/ground_stray)
ALLOW['12-13d: a thrown special item is kept as a drop in creative / developer mode'] = [
    F + r'cleanup_grounditems\.mcfunction', F + r'items/ground_stray(?:_drop)?\.mcfunction']
# groups whose files may also be gone (removed on purpose; every other gone file fails)
ALLOW_GONE = {LANE_VP,                              # lane VP: fx/g/t_streak, t_streak_s, t_wash, fx/t_arc, fx/t_jolt
              LANE_WP,                              # lane WP: the dash clips / 나비아's dash fx + audio, beat/d/a14, a21
              LANE_YP,                              # lane YP: the double dodge's files, the stale pose files of round W
              LANE_R,                               # lane R's removals
              LANE_C,                               # lane C: the dash charges / gauge / i-frames, hurt_nd, hw_dash
              'combat P late-game lag (11-10)'}     # engravings/info_pass(_one), items/scan_add: replaced by B3 / B4
PATS = [(grp, re.compile(p)) for grp, ps in ALLOW.items() for p in ps]


def in_scope(rel):
    return (rel.startswith('data/') or rel in ('items.md', 'pack.mcmeta') or rel == 'tools/player_motion/compiled_audio.json'
            or (rel.startswith('tools/') and not rel.startswith('tools/dev/') and 'manifest' in rel.rsplit('/', 1)[-1]
                and rel.endswith('.json')))


def allowed(rel, gone=False):
    """The first group that allows rel; for a gone file the first such group in ALLOW_GONE (a path several groups own, e.g.
    player/dash_iframe of SR and lane C, passes as gone when one of them may remove it)."""
    if gone:
        g = next((grp for grp, p in PATS if grp in ALLOW_GONE and p.fullmatch(rel)), None)
        if g:
            return g
    return next((grp for grp, p in PATS if p.fullmatch(rel)), None)


def blob(p):
    b = p.read_bytes()
    return hashlib.sha1(b'blob %d\0' % len(b) + b).hexdigest()


def main():
    out = subprocess.run(['git', '-C', str(REPO), 'ls-tree', '-r', '--full-tree', BASE, '--', 'roguelike'],
                         capture_output=True, text=True, check=True).stdout
    base = {}
    for ln in out.splitlines():
        meta, path = ln.split('\t', 1)
        rel = path[len('roguelike/'):]
        if in_scope(rel):
            base[rel] = meta.split()[2]
    cur = {}
    for p in DP.rglob('*'):
        if p.is_file() and '__pycache__' not in p.parts:
            rel = p.relative_to(DP).as_posix()
            if in_scope(rel):
                cur[rel] = blob(p)
    new = sorted(set(cur) - set(base))
    gone = sorted(set(base) - set(cur))
    changed = sorted(k for k in set(cur) & set(base) if cur[k] != base[k])
    print(f'ident_hr: {len(cur)} files in scope on the tree, {len(base)} at {BASE}; changed {len(changed)}, new {len(new)}, '
          f'gone {len(gone)}')
    groups, bad = {}, []
    for kind, lst in (('changed', changed), ('new', new), ('gone', gone)):
        for rel in lst:
            g = allowed(rel, gone=kind == 'gone')
            if g and (kind != 'gone' or g in ALLOW_GONE):
                groups.setdefault(g, {}).setdefault(kind, []).append(rel)
            else:
                bad.append((kind, rel))
    for g in ALLOW:
        if g in groups:
            parts = ', '.join(f'{k} {len(v)}' for k, v in groups[g].items())
            print(f'  allowed  {g}: {parts}')
            for k, v in groups[g].items():
                shown = v if (VERBOSE or len(v) <= 40) else v[:12] + [f'... (+{len(v) - 12})']
                for rel in shown:
                    print(f'           {k:7s} {rel}')
    for kind, rel in bad:
        print(f'FAIL {kind} outside the allow-list: {rel}')
    if bad:
        print(f'{len(bad)} IDENT_HR CHECK(S) FAILED')
        return 1
    print(f'ident_hr: every in-scope file outside the allow-list is byte-identical to {BASE}; ALL IDENT_HR CHECKS PASSED')
    return 0


if __name__ == '__main__':
    sys.exit(main())
