# 패턴 35 소용돌이의 손: 54틱
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h4r,limit=1] positioned ~ ~0.95 ~ run function rlk:boss/raiden/fx/snd/zap_big
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h4r,limit=1] positioned ~ ~0.95 ~ run function rlk:boss/raiden/fx/p/arc {r:7}
scoreboard players set #btRun tmp 0
