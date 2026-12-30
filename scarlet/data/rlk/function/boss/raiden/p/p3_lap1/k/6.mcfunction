# 패턴 51 시계 1바퀴: 6틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~121.4 0 positioned ^ ^ ^2.95 positioned ~ 204.264 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~105 0 positioned ^ ^ ^3.4 positioned ~ 204.081 ~ rotated ~180 30 run function rlk:boss/raiden/fx/snd/p3/thrust
