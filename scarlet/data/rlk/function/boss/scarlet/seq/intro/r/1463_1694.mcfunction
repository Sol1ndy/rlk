# intro: 풀렸던 화면 되돌리기 at #sq 1463..1694 (@s = the body).
posteffect add @a[tag=player] rlk:lens_near
posteffect add @a[tag=player] rlk:cs0
function rlk:view/moon/set {x:885.928d,y:210.001d,z:-20.236d,s:2.4444}
execute positioned 885.928 210.001 -20.236 rotated 1.52 8.63 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 885.928 210.001 -20.236 rotated 1.52 8.63 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
