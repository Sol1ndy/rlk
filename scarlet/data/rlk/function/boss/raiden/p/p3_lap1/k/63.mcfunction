# 패턴 51 시계 1바퀴: 63틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~276.8 0 positioned ^ ^ ^2.95 positioned ~ 203.817 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~255 0 positioned ^ ^ ^3.4 positioned ~ 204.081 ~ rotated ~180 30 positioned ^ ^ ^1.9 run function rlk:boss/raiden/fx/p3/ally_block
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~255 0 positioned ^ ^ ^3.4 positioned ~ 204.081 ~ rotated ~180 30 positioned ^ ^ ^1.9 run function rlk:boss/raiden/fx/snd/p3/ally_block
function rlk:boss/raiden/rig3/volt/v_h/off
