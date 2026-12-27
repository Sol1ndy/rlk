# 소용돌이와 그 안의 팔(@s = 몸)
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h3,limit=1] positioned ^ ^ ^1.6 positioned ~ 204.2 ~ rotated ~180 53 run function rlk:boss/raiden/fx/p3/vortex {t:18}
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h3,limit=1] positioned ^ ^ ^1.6 positioned ~ 204.2 ~ rotated ~180 53 run tag @e[type=minecraft:item_display,tag=rlk_rd_vx,distance=..0.2] add rlk_rd_rf_h3
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h3,limit=1] positioned ^ ^ ^1.6 positioned ~ 204.2 ~ rotated ~180 53 run function rlk:boss/raiden/rig3/arm/h3
