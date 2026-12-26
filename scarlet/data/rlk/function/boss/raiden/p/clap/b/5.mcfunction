# 패턴 20 두 손으로 덮치기, 내려찍기: 40 ~ 47틱
execute if score #pt rdm matches 41 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 41 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/clap/met/2
execute if score #pt rdm matches 41 if score #res rdm matches 3 run return run function rlk:boss/raiden/p2/opn/clap
execute if score #pt rdm matches 40 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 41.. run function rlk:boss/raiden/p2/glide/hold
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/clap/k/40
execute if score #pt rdm matches 41 as @e[type=minecraft:text_display,tag=rlk_rd_t41] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 44 run function rlk:boss/raiden/rig2/volt/v_g/off
