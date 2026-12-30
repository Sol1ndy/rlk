# 패턴 52 시계 2바퀴: 26틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~183 0 positioned ^ ^ ^2.95 positioned ~ 204.599 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~165 0 positioned ^ ^ ^3.4 positioned ~ 204.576 ~ rotated ~180 36 run function rlk:boss/raiden/fx/snd/p3/thrust
