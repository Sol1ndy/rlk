# 패턴 51 시계 1바퀴: 105틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~31.4 0 positioned ^ ^ ^2.95 positioned ~ 203.302 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~15 0 positioned ^ ^ ^3.4 positioned ~ 203.224 ~ rotated ~180 18 run function rlk:boss/raiden/fx/snd/p3/thrust
