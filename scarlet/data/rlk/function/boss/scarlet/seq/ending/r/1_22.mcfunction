# ending: 풀렸던 화면 되돌리기 at #sq 1..22 (@s = the body).
posteffect add @a[tag=player,limit=1] rlk:lens_full
posteffect add @a[tag=player,limit=1] rlk:talk_wide
posteffect add @a[tag=player,limit=1] rlk:tilt_open
function rlk:view/moon/set {x:930.45d,y:223.88d,z:15.94d,s:1.185}
execute positioned 930.45 223.88 15.94 rotated 138.87 -3.27 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 930.45 223.88 15.94 rotated 138.87 -3.27 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
