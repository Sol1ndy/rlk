# 패턴 44 봉인이 풀린 뒤의 한 번: 30틱
execute as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/p3/fly {d:0.4}
execute at @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] positioned ~ ~1.2 ~ run function rlk:boss/raiden/fx/snd/zap_big
execute at @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] run function rlk:boss/raiden/fx/snd/p3/wave_run
