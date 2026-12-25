# intro: 풀렸던 화면 되돌리기 at #sq 1135..1181 (@s = the body).
posteffect add @a[tag=player] rlk:lens_half
posteffect add @a[tag=player] rlk:cs0
function rlk:view/moon/set {x:890.025d,y:213.600d,z:-20.702d,s:1.2056}
execute positioned 890.025 213.600 -20.702 rotated 11.67 14.25 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 890.025 213.600 -20.702 rotated 11.67 14.25 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
