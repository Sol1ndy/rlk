# 패턴 51 시계 1바퀴: 66틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~285 0 positioned ^ ^ ^2.95 positioned ~ 203.719 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
function rlk:boss/raiden/clock/free
function rlk:boss/raiden/fx/p3/ring_flare {i:9}
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~285 0 positioned ^ ^ ^3.4 positioned ~ 203.719 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 25 run function rlk:boss/raiden/rig3/arm/t1
function rlk:boss/raiden/rig3/volt/v_h/high
