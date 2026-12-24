# HCUT pattern tick 2
function rlk:boss/scarlet/fx/follow_on
function rlk:boss/scarlet/rig/anchor/head
execute at @e[type=minecraft:marker,tag=rlk_hr_anchor,limit=1] rotated as @s run function rlk:boss/scarlet/fx/p/yellow_tell {t:6}
function rlk:boss/scarlet/fx/follow_off
function rlk:boss/scarlet/rig/outline {c:16770416,t:10,s:94}
execute at @s run function rlk:boss/scarlet/fx/snd/yellow_chime
