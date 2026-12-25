# FN-cam, every held tick (round Y): the avatar's rig (rlk_pm) is taken out of view until the hand-back
# (view/tick rests in a hold: it would stand frozen at the avatar's place for the whole sequence).
execute as @e[tag=rlk_pm,tag=!rlk_mb_veil] run function rlk:mboss/cam/veil_one
