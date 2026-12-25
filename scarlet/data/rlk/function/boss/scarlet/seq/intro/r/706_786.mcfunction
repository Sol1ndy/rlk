# intro: 풀렸던 화면 되돌리기 at #sq 706..786 (@s = the body).
posteffect add @a[tag=player] rlk:lens_near
posteffect add @a[tag=player] rlk:cs0
function rlk:view/moon/set {x:897.176d,y:214.001d,z:-9.462d,s:0.7444}
execute positioned 897.176 214.001 -9.462 rotated 20.59 21.81 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 897.176 214.001 -9.462 rotated 20.59 21.81 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
