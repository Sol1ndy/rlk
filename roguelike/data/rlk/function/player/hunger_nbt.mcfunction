# @s = 플레이어 (player/hunger: foodC 값이 아직 없을 때). 예전 방식: NBT 의 foodLevel
execute store result score #food tmp run data get entity @s foodLevel
execute if score #food tmp matches ..19 run effect give @s minecraft:saturation 1 20 true
