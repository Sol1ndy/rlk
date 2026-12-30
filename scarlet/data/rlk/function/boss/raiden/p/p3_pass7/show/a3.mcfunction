# 소용돌이가 열린다(@s = 몸)
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_a3,limit=1] positioned ^ ^ ^3.722 positioned ~ 203.2 ~ rotated ~180 16 run function rlk:boss/raiden/fx/p3/vortex {t:18}
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_a3,limit=1] positioned ^ ^ ^3.722 positioned ~ 203.2 ~ rotated ~180 16 run tag @e[type=minecraft:item_display,tag=rlk_rd_vx,distance=..0.2] add rlk_rd_tv_a3
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_a3,limit=1] positioned ^ ^ ^3.722 positioned ~ 203.2 ~ rotated ~180 16 run function rlk:boss/raiden/fx/snd/p3/vortex_open
