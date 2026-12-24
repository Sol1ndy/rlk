# intro: 풀렸던 화면 되돌리기 at #sq 985..1040 (@s = the body).
posteffect add @a[tag=player] rlk:lens_near
posteffect add @a[tag=player] rlk:cs0
function rlk:view/moon/set {x:891.287d,y:211.586d,z:-31.556d,s:0.7222}
execute positioned 891.287 211.586 -31.556 rotated 27.51 -0.6 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 891.287 211.586 -31.556 rotated 27.51 -0.6 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
