# intro: 풀렸던 화면 되돌리기 at #sq 528..705 (@s = the body).
posteffect add @a[tag=player] rlk:lens_near
posteffect add @a[tag=player] rlk:cs0_close
function rlk:view/moon/set {x:901.587d,y:213.198d,z:16.884d,s:0.7222}
execute positioned 901.587 213.198 16.884 rotated 148.36 9.59 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 901.587 213.198 16.884 rotated 148.36 9.59 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
