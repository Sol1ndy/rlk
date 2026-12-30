# 패턴 49 소용돌이로 던진 칼 (반대로): 45틱
execute if score #alG rdm matches 0 run data merge entity @e[type=minecraft:item_display,tag=rlk_rd_tb,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{scale:[3.36f,3.36f,3.36f]}}
execute if score #alG rdm matches 0 as @e[type=minecraft:item_display,tag=rlk_rd_tb] if data entity @s item{count:3} run scoreboard players add @s rdm 1
execute if score #alG rdm matches 0 at @e[type=minecraft:marker,tag=rlk_rd_tv_h3,limit=1] rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^-0.85 positioned ~ ~0.95 ~ run function rlk:boss/raiden/fx/snd/zap
execute if score #alG rdm matches 0 at @e[type=minecraft:marker,tag=rlk_rd_tv_h3,limit=1] rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^-0.85 positioned ~ ~0.95 ~ run function rlk:boss/raiden/fx/p/arc {r:7}
execute if score #alG rdm matches 1 run data merge entity @e[type=minecraft:item_display,tag=rlk_rd_tb,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{scale:[1.3f,1.3f,1.3f]}}
execute if score #alG rdm matches 1 at @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] run function rlk:boss/raiden/fx/p3/ally_block
execute if score #alG rdm matches 1 at @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] run function rlk:boss/raiden/fx/snd/p3/ally_block
