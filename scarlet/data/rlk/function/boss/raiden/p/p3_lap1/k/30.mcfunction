# 패턴 51 시계 1바퀴: 30틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~186.8 0 positioned ^ ^ ^2.95 positioned ~ 204.595 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~165 0 positioned ^ ^ ^3.4 positioned ~ 204.576 ~ rotated ~180 36 positioned ^ ^ ^1.9 run function rlk:boss/raiden/fx/p3/ally_block
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~165 0 positioned ^ ^ ^3.4 positioned ~ 204.576 ~ rotated ~180 36 positioned ^ ^ ^1.9 run function rlk:boss/raiden/fx/snd/p3/ally_block
function rlk:boss/raiden/rig3/volt/v_h/off
