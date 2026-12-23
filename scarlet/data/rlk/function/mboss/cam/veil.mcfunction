# FN-cam, every held tick (round Y): the dodge's ghost (a glowing invisible mannequin: player/def/fx/pd_ghost) is taken
# away as its own end does (fx/ghost_out: no death animation); the avatar's rig (rlk_pm) is taken out of view
# until the hand-back (view/tick rests in a hold: it would stand frozen at the avatar's place for the whole sequence).
execute as @e[type=minecraft:mannequin,tag=rlk_cb_ghost] run function rlk:player/def/fx/ghost_out
execute as @e[tag=rlk_pm,tag=!rlk_mb_veil] run function rlk:mboss/cam/veil_one
