# ending: 풀렸던 화면 되돌리기 at #sq 301..306 (@s = the body).
posteffect add @a[tag=player,limit=1] rlk:air_moon
posteffect add @a[tag=player,limit=1] rlk:clash_c
posteffect add @a[tag=player,limit=1] rlk:clash_lock
function rlk:view/moon/set {x:875.79d,y:221.67d,z:-8.47d,s:0.296}
execute positioned 875.79 221.67 -8.47 rotated 12.00 -1.64 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 875.79 221.67 -8.47 rotated 12.00 -1.64 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
