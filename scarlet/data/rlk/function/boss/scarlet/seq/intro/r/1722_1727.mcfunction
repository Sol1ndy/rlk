# intro: 풀렸던 화면 되돌리기 at #sq 1722..1727 (@s = the body).
posteffect add @a[tag=player] rlk:lens_full
posteffect add @a[tag=player] rlk:cs0
function rlk:view/moon/set {x:890.516d,y:210.001d,z:-18.317d,s:1.3333}
execute positioned 890.516 210.001 -18.317 rotated -13.56 12.31 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 890.516 210.001 -18.317 rotated -13.56 12.31 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
