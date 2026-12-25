# last: 풀렸던 화면 되돌리기 at #sq 104..125 (@s = the body).
posteffect add @a[tag=player,limit=1] rlk:lens_full
posteffect add @a[tag=player,limit=1] rlk:air_red
function rlk:view/moon/set {x:837.47d,y:213.25d,z:14.26d,s:2.528}
execute positioned 837.47 213.25 14.26 rotated -115.81 0.00 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 837.47 213.25 14.26 rotated -115.81 0.00 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
