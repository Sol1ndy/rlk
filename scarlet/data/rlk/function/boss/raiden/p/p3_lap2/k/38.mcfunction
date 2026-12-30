# 패턴 52 시계 2바퀴: 38틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~219 0 positioned ^ ^ ^2.95 positioned ~ 204.444 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~195 0 positioned ^ ^ ^3.4 positioned ~ 204.576 ~ rotated ~180 36 positioned ^ ^ ^1.9 run function rlk:boss/raiden/fx/p3/ally_block
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~195 0 positioned ^ ^ ^3.4 positioned ~ 204.576 ~ rotated ~180 36 positioned ^ ^ ^1.9 run function rlk:boss/raiden/fx/snd/p3/ally_block
function rlk:boss/raiden/rig3/volt/v_h/off
