# last: 풀렸던 화면 되돌리기 at #sq 54..64 (@s = the body).
posteffect add @a[tag=player,limit=1] rlk:lens_full
posteffect add @a[tag=player,limit=1] rlk:air_red
function rlk:view/moon/set {x:849.36d,y:208.95d,z:2.77d,s:2.821}
execute positioned 849.36 208.95 2.77 rotated -70.77 0.00 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 849.36 208.95 2.77 rotated -70.77 0.00 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
