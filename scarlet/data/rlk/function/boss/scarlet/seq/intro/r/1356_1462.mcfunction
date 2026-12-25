# intro: 풀렸던 화면 되돌리기 at #sq 1356..1462 (@s = the body).
posteffect add @a[tag=player] rlk:lens_near
posteffect add @a[tag=player] rlk:cs0
function rlk:view/moon/set {x:891.350d,y:211.676d,z:-31.366d,s:0.7222}
execute positioned 891.350 211.676 -31.366 rotated 27.56 -0.52 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 891.350 211.676 -31.366 rotated 27.56 -0.52 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
