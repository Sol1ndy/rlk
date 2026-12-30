# 봉인이 풀린 뒤의 한 번: 1째 타가 막혔다(@s = 몸, 타격 다음 틱)
execute at @e[tag=rlk_body,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] rotated ~180 0 positioned ^ ^1.2 ^0.6 run function rlk:boss/raiden/fx/snd/p3/strike
execute at @e[tag=rlk_body,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] rotated ~180 0 positioned ^ ^1.2 ^0.6 run function rlk:boss/raiden/fx/p/sparks {n:8}
execute at @e[tag=rlk_body,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] rotated ~180 0 positioned ^ ^1.2 ^0.6 run function rlk:boss/raiden/fx/p/burst {r:11}
