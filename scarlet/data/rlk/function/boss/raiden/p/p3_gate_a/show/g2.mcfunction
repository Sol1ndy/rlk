# 소용돌이가 열린다(@s = 몸)
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_g2,limit=1] positioned ^ ^ ^2.4 positioned ~ 202.5 ~ rotated ~180 0 rotated ~-38 ~ run function rlk:boss/raiden/fx/p3/vortex {t:18}
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_g2,limit=1] positioned ^ ^ ^2.4 positioned ~ 202.5 ~ rotated ~180 0 rotated ~-38 ~ run tag @e[type=minecraft:item_display,tag=rlk_rd_vx,distance=..0.2] add rlk_rd_tv_g2
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_g2,limit=1] positioned ^ ^ ^2.4 positioned ~ 202.5 ~ rotated ~180 0 rotated ~-38 ~ run function rlk:boss/raiden/fx/snd/p3/vortex_open
