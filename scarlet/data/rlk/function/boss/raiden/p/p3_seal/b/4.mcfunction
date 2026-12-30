# 패턴 44 봉인이 풀린 뒤의 한 번: 32 ~ 39틱
execute if score #pt rdm matches ..33 as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/p3/fly {d:0.45}
execute at @s if score #pt rdm matches 33 run function rlk:boss/raiden/p/p3_seal/k/33
execute at @s if score #pt rdm matches 39 run function rlk:boss/raiden/p/p3_seal/k/39
