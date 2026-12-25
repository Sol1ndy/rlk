# last: 풀렸던 화면 되돌리기 at #sq 38..53 (@s = the body).
posteffect add @a[tag=player,limit=1] rlk:lens_wide
posteffect add @a[tag=player,limit=1] rlk:air_red
posteffect add @a[tag=player,limit=1] rlk:last_bloom
function rlk:view/moon/set {x:933.86d,y:214.98d,z:5.78d,s:1.343}
execute positioned 933.86 214.98 5.78 rotated 118.19 -5.31 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 933.86 214.98 5.78 rotated 118.19 -5.31 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
