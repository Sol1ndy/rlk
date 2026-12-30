# 시계 1바퀴: 1째 타가 막혔다(@s = 몸, 타격 다음 틱)
execute at @e[tag=rlk_body,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~285 0 positioned ^ ^1.3 ^0.6 run function rlk:boss/raiden/fx/snd/p3/strike
execute at @e[tag=rlk_body,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~285 0 positioned ^ ^1.3 ^0.6 run function rlk:boss/raiden/fx/p/sparks {n:5}
execute at @e[tag=rlk_body,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~285 0 positioned ^ ^1.3 ^0.6 run function rlk:boss/raiden/fx/p/burst {r:6}
