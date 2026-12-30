# 패턴 49 소용돌이로 던진 칼 (반대로): 22틱
data merge entity @e[type=minecraft:item_display,tag=rlk_rd_tb,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{scale:[3.36f,3.36f,3.36f]}}
execute as @e[type=minecraft:item_display,tag=rlk_rd_tb] if data entity @s item{count:3} run scoreboard players add @s rdm 1
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^-0.85 positioned ~ ~0.95 ~ run function rlk:boss/raiden/fx/snd/zap
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^-0.85 positioned ~ ~0.95 ~ run function rlk:boss/raiden/fx/p/arc {r:7}
execute if score #alG rdm matches 0 run function rlk:boss/raiden/p/p3_gate_b/open/h2
execute if score #alG rdm matches 0 run function rlk:boss/raiden/p/p3_gate_b/show/h2
execute if score #alG rdm matches 1 run function rlk:boss/raiden/p/p3_gate_b/open/g2
execute if score #alG rdm matches 1 run function rlk:boss/raiden/p/p3_gate_b/show/g2
