# 패턴 49 소용돌이로 던진 칼 (반대로): 28틱
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] positioned ^ ^ ^3.4 positioned ~ 202.5 ~ rotated ~180 0 run function rlk:boss/raiden/fx/snd/p3/vortex_shut
execute if score #alG rdm matches 0 at @e[type=minecraft:marker,tag=rlk_rd_tv_h2,limit=1] positioned ^ ^ ^-3 positioned ~ 202.5 ~ rotated ~ 0 run function rlk:boss/raiden/fx/p3/vortex {t:9}
execute if score #alG rdm matches 0 at @e[type=minecraft:marker,tag=rlk_rd_tv_h2,limit=1] positioned ^ ^ ^-3 positioned ~ 202.5 ~ rotated ~ 0 run function rlk:boss/raiden/fx/snd/p3/vortex_open
