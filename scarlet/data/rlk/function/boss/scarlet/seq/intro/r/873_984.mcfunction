# intro: 풀렸던 화면 되돌리기 at #sq 873..984 (@s = the body).
posteffect add @a[tag=player] rlk:lens_near
posteffect add @a[tag=player] rlk:cs0_close
function rlk:view/moon/set {x:901.292d,y:213.643d,z:-19.878d,s:1.1667}
execute positioned 901.292 213.643 -19.878 rotated -15.89 14.06 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 901.292 213.643 -19.878 rotated -15.89 14.06 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
