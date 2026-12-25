# last: 풀렸던 화면 되돌리기 at #sq 126..140 (@s = the body).
posteffect add @a[tag=player,limit=1] rlk:lens_half
posteffect add @a[tag=player,limit=1] rlk:air_red
function rlk:view/moon/set {x:916.18d,y:218.94d,z:13.82d,s:2.054}
execute positioned 916.18 218.94 13.82 rotated 109.85 9.69 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 916.18 218.94 13.82 rotated 109.85 9.69 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
