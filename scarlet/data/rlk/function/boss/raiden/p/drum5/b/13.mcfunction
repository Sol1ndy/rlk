# 패턴 15 북 5: 104 ~ 111틱
execute if score #pt rdm matches ..108 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..108 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 109.. run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 104 as @e[type=minecraft:text_display,tag=rlk_rd_t104] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 105 run function rlk:boss/raiden/rig2/volt/v_g/off
execute at @s if score #pt rdm matches 106 run function rlk:boss/raiden/p/drum5/k/106
execute if score #pt rdm matches 109 at @s rotated as @s rotated ~ 0 positioned ^2.84 ^2.84 ^1.82 run function rlk:boss/raiden/fx/snd/p2/swing_h
execute at @s if score #pt rdm matches 110 run function rlk:boss/raiden/p/drum5/k/110
execute at @s if score #pt rdm matches 111 run function rlk:boss/raiden/p/drum5/k/111
