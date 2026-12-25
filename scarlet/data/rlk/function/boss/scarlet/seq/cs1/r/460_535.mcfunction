# cs1: 풀렸던 화면 되돌리기 at #sq 460..535 (@s = the body).
posteffect add @a[tag=player,limit=1] rlk:lens_near
posteffect add @a[tag=player,limit=1] rlk:cs0_close
function rlk:view/moon/set {x:916.0d,y:225.7d,z:-21.9d,s:1.4}
execute positioned 916.00 225.70 -21.90 rotated 71.50 -1.80 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 916.00 225.70 -21.90 rotated 71.50 -1.80 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
