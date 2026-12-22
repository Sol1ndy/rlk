# 칼바람 소리 (@s = 플레이어, at 몸; combat/request 가 누른 틱에): 타마다 높이가 다르다. 3타는 한 바퀴라 두 겹, 4타는 낮고 무겁게
execute if score @s atkStep matches 0 run playsound minecraft:entity.player.attack.sweep player @a[tag=player] ~ ~1 ~ 0.45 1.55
execute if score @s atkStep matches 1 run playsound minecraft:entity.player.attack.sweep player @a[tag=player] ~ ~1 ~ 0.45 1.75
execute if score @s atkStep matches 2 run playsound minecraft:entity.player.attack.sweep player @a[tag=player] ~ ~1 ~ 0.5 1.35
execute if score @s atkStep matches 2 run playsound minecraft:entity.breeze.shoot player @a[tag=player] ~ ~1 ~ 0.16 1.9
execute if score @s atkStep matches 3 run playsound minecraft:entity.player.attack.sweep player @a[tag=player] ~ ~1 ~ 0.55 1.0
execute if score @s atkStep matches 3 run playsound minecraft:item.trident.throw player @a[tag=player] ~ ~1 ~ 0.35 0.8
