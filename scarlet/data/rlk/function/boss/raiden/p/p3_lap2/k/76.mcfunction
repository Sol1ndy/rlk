# 패턴 52 시계 2바퀴: 76틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~333 0 positioned ^ ^ ^2.95 positioned ~ 203.276 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~315 0 positioned ^ ^ ^3.4 positioned ~ 203.405 ~ rotated ~180 21 run function rlk:boss/raiden/fx/snd/p3/thrust
