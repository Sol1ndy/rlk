# 패턴 44 봉인이 풀린 뒤의 한 번: 39틱
execute at @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] run function rlk:boss/raiden/fx/snd/p3/wave_split
execute at @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] run function rlk:boss/raiden/fx/p3/wave_split
kill @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1]
