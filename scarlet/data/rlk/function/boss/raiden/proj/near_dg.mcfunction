# @s = 닷지를 시작한 자리 가까이 온 것: 다음 틱에도 퍼펙트 닷지의 창이 열려 있을 때만 부른다. 그 자리를 플레이어의 자리로 읽게 하고, 끝나면 되돌린다
execute store result score #mbPX mb run data get entity @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] Pos[0] 1000
execute store result score #mbPZ mb run data get entity @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] Pos[2] 1000
execute store result score #mbPlG mb run time query gametime
execute if function rlk:boss/raiden/proj/in at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:boss/raiden/proj/strike
scoreboard players set #mbPlG mb -1
