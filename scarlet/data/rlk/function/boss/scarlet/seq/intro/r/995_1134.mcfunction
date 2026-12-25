# intro: 풀렸던 화면 되돌리기 at #sq 995..1134 (@s = the body).
posteffect add @a[tag=player] rlk:lens_near
posteffect add @a[tag=player] rlk:cs0_close
function rlk:view/moon/set {x:888.891d,y:220.001d,z:-31.949d,s:1.4444}
execute positioned 888.891 220.001 -31.949 rotated 9.87 0.96 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 888.891 220.001 -31.949 rotated 9.87 0.96 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
