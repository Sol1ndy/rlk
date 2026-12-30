# 패턴 53 시계 3바퀴: 24틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~185 0 positioned ^ ^ ^2.95 positioned ~ 204.597 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~165 0 positioned ^ ^ ^3.4 positioned ~ 204.576 ~ rotated ~180 36 run function rlk:boss/raiden/fx/snd/p3/thrust
