# 패턴 49 소용돌이로 던진 칼 (반대로): 16틱
kill @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1]
kill @e[type=minecraft:item_display,tag=rlk_rd_tb]
execute at @s rotated as @s rotated ~ 0 positioned ^-1.5 ^2.4 ^1.7 run function rlk:boss/raiden/fx/snd/p3/vortex_shut
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] positioned ^ ^ ^-3.4 positioned ~ 202.5 ~ rotated ~ 0 run function rlk:boss/raiden/fx/p3/vortex {t:9}
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] positioned ^ ^ ^-3.4 positioned ~ 202.5 ~ rotated ~ 0 run function rlk:boss/raiden/fx/snd/p3/vortex_open
