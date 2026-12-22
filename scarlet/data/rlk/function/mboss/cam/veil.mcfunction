# FN-cam, every held tick (round Y): the dodge's ghost (a glowing invisible mannequin: player/def/fx/pd_ghost) is taken
# away as its own end does (fx/ghost_out: no death animation); the displays that stand at the avatar or ride a body
# (rlk_shfx, rlk_armk, rlk_hb_er, rlk_frz_ice, rlk_krd, rlk_pm) are taken out of view until the hand-back (view/tick rests in a hold: the
# shield shell would stay frozen round the avatar's place for the whole sequence).
execute as @e[type=minecraft:mannequin,tag=rlk_cb_ghost] run function rlk:player/def/fx/ghost_out
execute as @e[tag=rlk_shfx,tag=!rlk_mb_veil] run function rlk:mboss/cam/veil_one
execute as @e[tag=rlk_armk,tag=!rlk_mb_veil] run function rlk:mboss/cam/veil_one
execute as @e[tag=rlk_hb_er,tag=!rlk_mb_veil] run function rlk:mboss/cam/veil_one
execute as @e[tag=rlk_frz_ice,tag=!rlk_mb_veil] run function rlk:mboss/cam/veil_one
execute as @e[tag=rlk_krd,tag=!rlk_mb_veil] run function rlk:mboss/cam/veil_one
execute as @e[tag=rlk_pm,tag=!rlk_mb_veil] run function rlk:mboss/cam/veil_one
