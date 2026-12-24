# intro: 풀렸던 화면 되돌리기 at #sq 537..652 (@s = the body).
posteffect add @a[tag=player] rlk:lens_near
posteffect add @a[tag=player] rlk:cs0_close
function rlk:view/moon/set {x:888.891d,y:218.500d,z:-31.949d,s:1.6667}
execute positioned 888.891 218.500 -31.949 rotated -10.21 0.39 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 888.891 218.500 -31.949 rotated -10.21 0.39 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
