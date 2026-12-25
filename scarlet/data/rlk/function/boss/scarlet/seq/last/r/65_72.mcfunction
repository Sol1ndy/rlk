# last: 풀렸던 화면 되돌리기 at #sq 65..72 (@s = the body).
posteffect add @a[tag=player,limit=1] rlk:lens_half
posteffect add @a[tag=player,limit=1] rlk:air_red
function rlk:view/moon/set {x:846.89d,y:213.38d,z:1.96d,s:3.492}
execute positioned 846.89 213.38 1.96 rotated -66.06 10.66 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 846.89 213.38 1.96 rotated -66.06 10.66 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
