# 패턴 51 시계 1바퀴: 55틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~255 0 positioned ^ ^ ^2.95 positioned ~ 204.081 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
function rlk:boss/raiden/clock/free
function rlk:boss/raiden/fx/p3/ring_flare {i:8}
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~255 0 positioned ^ ^ ^3.4 positioned ~ 204.081 ~ rotated ~180 30 run function rlk:boss/raiden/rig3/arm/t3s
function rlk:boss/raiden/rig3/volt/v_h/high
