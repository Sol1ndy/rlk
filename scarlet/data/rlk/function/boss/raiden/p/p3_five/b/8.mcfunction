# 패턴 44 오프닝의 검기: 64 ~ 71틱
execute if score #pt rdm matches ..66 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 67.. as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/p/p3_five/run
execute at @s if score #pt rdm matches 64 run function rlk:boss/raiden/p/p3_five/k/64
execute at @s if score #pt rdm matches 65 run function rlk:boss/raiden/p/p3_five/k/65
execute at @s if score #pt rdm matches 66 run function rlk:boss/raiden/p/p3_five/k/66
execute at @s if score #pt rdm matches 67 run function rlk:boss/raiden/p/p3_five/k/67
execute at @s if score #pt rdm matches 68 run function rlk:boss/raiden/p/p3_five/k/68
execute at @s if score #pt rdm matches 69 run function rlk:boss/raiden/p/p3_five/k/69
execute if score #pt rdm matches 71 run function rlk:boss/raiden/rig3/volt/v_b/off
