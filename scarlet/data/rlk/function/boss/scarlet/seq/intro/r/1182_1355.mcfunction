# intro: 풀렸던 화면 되돌리기 at #sq 1182..1355 (@s = the body).
posteffect add @a[tag=player] rlk:lens_near
posteffect add @a[tag=player] rlk:cs0_close
function rlk:view/moon/set {x:903.329d,y:211.913d,z:-18.802d,s:1.1667}
execute positioned 903.329 211.913 -18.802 rotated -10.8 9.23 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 903.329 211.913 -18.802 rotated -10.8 9.23 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
