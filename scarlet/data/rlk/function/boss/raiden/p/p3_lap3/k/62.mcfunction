# 패턴 53 시계 3바퀴: 62틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~311.7 0 positioned ^ ^ ^2.95 positioned ~ 203.435 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @e[tag=rlk_body,limit=1] positioned ~ 201.95 ~ run function rlk:boss/raiden/fx/snd/zap
execute at @e[tag=rlk_body,limit=1] positioned ~ 201.95 ~ run function rlk:boss/raiden/fx/p/arc {r:7}
function rlk:boss/raiden/rig3/volt/v_h/off
