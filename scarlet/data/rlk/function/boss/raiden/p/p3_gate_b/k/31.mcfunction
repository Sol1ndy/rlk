# 패턴 49 소용돌이로 던진 칼 (반대로): 31틱
execute if score #alG rdm matches 0 at @e[type=minecraft:marker,tag=rlk_rd_tv_h2,limit=1] positioned ^ ^ ^3 positioned ~ 202.5 ~ rotated ~180 0 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_p","rlk_rd_fl","rlk_room","rlk_mb_aux"]}
execute if score #alG rdm matches 0 at @e[type=minecraft:marker,tag=rlk_rd_tv_h2,limit=1] positioned ^ ^ ^3 positioned ~ 202.5 ~ rotated ~180 0 run tp @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] ~ ~ ~ ~ ~
execute if score #alG rdm matches 0 at @e[type=minecraft:marker,tag=rlk_rd_tv_h2,limit=1] positioned ^ ^ ^3 positioned ~ 202.5 ~ rotated ~180 0 run function rlk:boss/raiden/fx/p3/thrown
execute if score #alG rdm matches 0 run data merge entity @e[type=minecraft:item_display,tag=rlk_rd_tb,limit=1] {transformation:{scale:[0.3f,0.3f,0.3f]}}
execute if score #alG rdm matches 0 at @e[type=minecraft:marker,tag=rlk_rd_tv_h2,limit=1] positioned ^ ^ ^3 positioned ~ 202.5 ~ rotated ~180 0 run function rlk:boss/raiden/fx/snd/p3/fly
execute if score #alG rdm matches 1 at @e[type=minecraft:marker,tag=rlk_rd_tv_g2,limit=1] positioned ^ ^ ^2.4 positioned ~ 202.5 ~ rotated ~180 0 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_p","rlk_rd_fl","rlk_room","rlk_mb_aux"]}
execute if score #alG rdm matches 1 at @e[type=minecraft:marker,tag=rlk_rd_tv_g2,limit=1] positioned ^ ^ ^2.4 positioned ~ 202.5 ~ rotated ~180 0 run tp @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] ~ ~ ~ ~ ~
execute if score #alG rdm matches 1 at @e[type=minecraft:marker,tag=rlk_rd_tv_g2,limit=1] positioned ^ ^ ^2.4 positioned ~ 202.5 ~ rotated ~180 0 run function rlk:boss/raiden/fx/p3/thrown
execute if score #alG rdm matches 1 run data merge entity @e[type=minecraft:item_display,tag=rlk_rd_tb,limit=1] {transformation:{scale:[0.3f,0.3f,0.3f]}}
execute if score #alG rdm matches 1 at @e[type=minecraft:marker,tag=rlk_rd_tv_g2,limit=1] positioned ^ ^ ^2.4 positioned ~ 202.5 ~ rotated ~180 0 run function rlk:boss/raiden/fx/snd/p3/fly
