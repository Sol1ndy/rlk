# 패턴 51 시계 1바퀴: 50틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~241.4 0 positioned ^ ^ ^2.95 positioned ~ 204.235 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~225 0 positioned ^ ^ ^3.4 positioned ~ 204.395 ~ rotated ~180 34 run function rlk:boss/raiden/fx/snd/p3/thrust
