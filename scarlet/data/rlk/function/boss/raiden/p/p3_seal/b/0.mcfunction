# 패턴 44 봉인이 풀린 뒤의 한 번: 1 ~ 7틱
function rlk:boss/raiden/p/p3_seal/press
execute if score #pt rdm matches 2 at @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] run function rlk:boss/raiden/fx/snd/p3/wave_run
execute at @s if score #pt rdm matches 6 run function rlk:boss/raiden/p/p3_seal/k/6
