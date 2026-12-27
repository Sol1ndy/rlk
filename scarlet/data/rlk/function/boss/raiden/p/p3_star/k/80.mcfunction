# 패턴 45 다섯 줄의 별: 80틱
scoreboard players set #btRun tmp 0
execute at @e[type=minecraft:marker,tag=rlk_rd_lock,limit=1] run function rlk:boss/raiden/fx/p3/star
execute at @e[type=minecraft:marker,tag=rlk_rd_lock,limit=1] run function rlk:boss/raiden/fx/snd/p3/star
