# 소용돌이와 그 안의 팔(@s = 몸)
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h1,limit=1] positioned ^ ^ ^3.1 positioned ~ 203.4 ~ rotated ~180 23 run function rlk:boss/raiden/fx/p3/vortex {t:18}
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h1,limit=1] positioned ^ ^ ^3.1 positioned ~ 203.4 ~ rotated ~180 23 run tag @e[type=minecraft:item_display,tag=rlk_rd_vx,distance=..0.2] add rlk_rd_rf_h1
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h1,limit=1] positioned ^ ^ ^3.1 positioned ~ 203.4 ~ rotated ~180 23 run function rlk:boss/raiden/rig3/arm/h1
