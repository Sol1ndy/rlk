# intro: 풀렸던 화면 되돌리기 at #sq 461..536 (@s = the body).
posteffect add @a[tag=player] rlk:lens_near
posteffect add @a[tag=player] rlk:cs0
function rlk:view/moon/set {x:897.191d,y:214.207d,z:-9.080d,s:0.7444}
execute positioned 897.191 214.207 -9.080 rotated 21.09 22.5 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 897.191 214.207 -9.080 rotated 21.09 22.5 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
