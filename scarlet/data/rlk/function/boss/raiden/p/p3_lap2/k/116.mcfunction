# 패턴 52 시계 2바퀴: 116틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~93 0 positioned ^ ^ ^2.95 positioned ~ 203.937 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~75 0 positioned ^ ^ ^3.4 positioned ~ 203.719 ~ rotated ~180 25 run function rlk:boss/raiden/fx/snd/p3/thrust
