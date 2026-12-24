# intro: 풀렸던 화면 되돌리기 at #sq 1041..1226 (@s = the body).
posteffect add @a[tag=player] rlk:lens_near
posteffect add @a[tag=player] rlk:cs0
function rlk:view/moon/set {x:885.928d,y:210.001d,z:-20.236d,s:2.4444}
execute positioned 885.928 210.001 -20.236 rotated 0 4.22 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 885.928 210.001 -20.236 rotated 0 4.22 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
