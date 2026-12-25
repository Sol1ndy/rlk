# intro: 풀렸던 화면 되돌리기 at #sq 1..12 (@s = the body).
posteffect add @a[tag=player] rlk:lens_full
posteffect add @a[tag=player] rlk:cs0_close
function rlk:view/moon/set {x:888.891d,y:228.001d,z:-31.949d,s:1.5}
execute positioned 888.891 228.001 -31.949 rotated 4.2 -2.75 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 888.891 228.001 -31.949 rotated 4.2 -2.75 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
