# 패턴 44 봉인이 풀린 뒤의 한 번: 24 ~ 31틱
execute if score #pt rdm matches 31 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 31 if score #res rdm matches 1..2 run function rlk:boss/raiden/p/p3_seal/met/1
execute if score #pt rdm matches 31 if score #res rdm matches 2..3 run return run function rlk:boss/raiden/p/p3_seal/split
execute if score #pt rdm matches 31 run function rlk:boss/raiden/p/p3_seal/late
execute if score #pt rdm matches ..29 run function rlk:boss/raiden/p/p3_seal/press
execute if score #pt rdm matches 31 as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/p3/fly {d:0.45}
execute at @s if score #pt rdm matches 24 run function rlk:boss/raiden/p/p3_seal/k/24
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/p3_seal/k/29
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/p3_seal/k/30
