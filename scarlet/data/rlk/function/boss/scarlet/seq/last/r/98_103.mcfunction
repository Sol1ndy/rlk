# last: 풀렸던 화면 되돌리기 at #sq 98..103 (@s = the body).
posteffect add @a[tag=player,limit=1] rlk:lens_half
posteffect add @a[tag=player,limit=1] rlk:air_red
posteffect add @a[tag=player,limit=1] rlk:last_ink
function rlk:view/moon/set {x:926.89d,y:212.84d,z:-14.74d,s:1.264}
execute positioned 926.89 212.84 -14.74 rotated 12.00 4.40 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 926.89 212.84 -14.74 rotated 12.00 4.40 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
