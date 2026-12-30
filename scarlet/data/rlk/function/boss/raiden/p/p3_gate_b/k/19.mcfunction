# 패턴 49 소용돌이로 던진 칼 (반대로): 19틱
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] positioned ^ ^ ^3.4 positioned ~ 202.5 ~ rotated ~180 0 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_p","rlk_rd_fl","rlk_room","rlk_mb_aux"]}
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] positioned ^ ^ ^3.4 positioned ~ 202.5 ~ rotated ~180 0 run tp @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] positioned ^ ^ ^3.4 positioned ~ 202.5 ~ rotated ~180 0 run function rlk:boss/raiden/fx/p3/thrown
data merge entity @e[type=minecraft:item_display,tag=rlk_rd_tb,limit=1] {transformation:{scale:[0.3f,0.3f,0.3f]}}
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] positioned ^ ^ ^3.4 positioned ~ 202.5 ~ rotated ~180 0 run function rlk:boss/raiden/fx/snd/p3/fly
