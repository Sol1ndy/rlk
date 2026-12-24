# ending: 풀렸던 화면 되돌리기 at #sq 911..1072 (@s = the body).
posteffect add @a[tag=player,limit=1] rlk:lens_near
function rlk:view/moon/set {x:892.80d,y:210.49d,z:-0.86d,s:1.106}
execute positioned 892.80 210.49 -0.86 rotated 33.02 13.09 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 892.80 210.49 -0.86 rotated 33.02 13.09 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
