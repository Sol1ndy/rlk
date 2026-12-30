# 패턴 51 시계 1바퀴: 61틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~271.4 0 positioned ^ ^ ^2.95 positioned ~ 203.883 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~255 0 positioned ^ ^ ^3.4 positioned ~ 204.081 ~ rotated ~180 30 run function rlk:boss/raiden/fx/snd/p3/thrust
