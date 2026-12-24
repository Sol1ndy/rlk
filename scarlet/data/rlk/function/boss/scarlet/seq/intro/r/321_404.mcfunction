# intro: 풀렸던 화면 되돌리기 at #sq 321..404 (@s = the body).
posteffect add @a[tag=player] rlk:lens_near
posteffect add @a[tag=player] rlk:cs0_close
function rlk:view/moon/set {x:902.333d,y:213.299d,z:15.732d,s:0.7222}
execute positioned 902.333 213.299 15.732 rotated 144.84 9.84 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 902.333 213.299 15.732 rotated 144.84 9.84 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
