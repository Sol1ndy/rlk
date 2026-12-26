# 쪽을 넘긴다 (@s = 플레이어; settings/room/sk/press): 화살표는 여덟 쪽을 돌고, 마름모는 그 쪽으로. 글과 표지는 바로 바뀌기 시작하고(settings/room/sk/act), 아바타는 하던 것을 장막 뒤에서
# 그만두고 새 쪽의 첫 스킬을 처음부터 한다(settings/room/sk/rest)
scoreboard players set #wdCk tmp 0
scoreboard players operation #wkTo tmp = #wkP tmp
execute if score #wdHz tmp matches 3 run scoreboard players remove #wkTo tmp 1
execute if score #wdHz tmp matches 4 run scoreboard players add #wkTo tmp 1
execute if score #wdHz tmp matches 11.. run scoreboard players operation #wkTo tmp = #wdHz tmp
execute if score #wdHz tmp matches 11.. run scoreboard players remove #wkTo tmp 10
execute if score #wkTo tmp matches 9.. run scoreboard players set #wkTo tmp 1
execute if score #wkTo tmp matches ..0 run scoreboard players set #wkTo tmp 8
execute if score #wkTo tmp = #wkP tmp run return 0
scoreboard players operation #wkQ tmp = #wkP tmp
scoreboard players operation #wkP tmp = #wkTo tmp
scoreboard players set #wkX tmp 0
scoreboard players set #wkA tmp 0
scoreboard players set #wkS tmp 3
scoreboard players set #wkT tmp 10
scoreboard players set #wkV tmp 1
scoreboard players set #wkC tmp 0
execute at @s run playsound minecraft:item.armor.equip_leather master @s ~ ~ ~ 0.35 1.3
