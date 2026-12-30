# 패턴 52 시계 2바퀴: 16틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~153 0 positioned ^ ^ ^2.95 positioned ~ 204.524 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~135 0 positioned ^ ^ ^3.4 positioned ~ 204.395 ~ rotated ~180 34 run function rlk:boss/raiden/fx/snd/p3/thrust
