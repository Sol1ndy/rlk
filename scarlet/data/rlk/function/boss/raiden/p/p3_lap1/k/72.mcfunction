# 패턴 51 시계 1바퀴: 72틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~301.4 0 positioned ^ ^ ^2.95 positioned ~ 203.536 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~285 0 positioned ^ ^ ^3.4 positioned ~ 203.719 ~ rotated ~180 25 run function rlk:boss/raiden/fx/snd/p3/thrust
