# 패턴 44 봉인이 풀린 뒤의 한 번: 13틱
execute as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/p3/fly {d:0.075}
execute as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] at @s run function rlk:boss/raiden/ally/pushed {d:0.0625}
execute at @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] positioned ~ ~1.3 ~ run function rlk:boss/raiden/fx/snd/zap
execute at @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] positioned ~ ~1.3 ~ run function rlk:boss/raiden/fx/p/arc {r:7}
