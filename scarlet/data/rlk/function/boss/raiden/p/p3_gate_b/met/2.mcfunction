# 소용돌이로 던진 칼 (반대로): 2째 타가 막혔다(@s = 몸, 타격 다음 틱)
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h2,limit=1] positioned ~ ~1.5 ~ run function rlk:boss/raiden/fx/snd/p3/strike
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h2,limit=1] positioned ~ ~1.5 ~ run function rlk:boss/raiden/fx/p/sparks {n:5}
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h2,limit=1] positioned ~ ~1.5 ~ run function rlk:boss/raiden/fx/p/burst {r:6}
