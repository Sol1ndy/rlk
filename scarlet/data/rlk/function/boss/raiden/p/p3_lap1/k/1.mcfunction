# 패턴 51 시계 1바퀴: 1틱
execute as @e[type=minecraft:item_display,tag=rlk_rd_lt] run data modify entity @s teleport_duration set value 1
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~107.7 0 positioned ^ ^ ^2.95 positioned ~ 204.113 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
