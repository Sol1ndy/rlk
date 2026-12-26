# 지금 쪽(#wkP tmp)의 이번 차례(#wkA tmp)에 할 스킬 (생성: tools/build_skill_room.py 의 PAGES; settings/room/sk/fire)
scoreboard players set #wkF tmp 0
scoreboard players set #wkH tmp 0
scoreboard players set #wkB tmp 0
scoreboard players set #wkN tmp 1
execute if score #wkP tmp matches 1 run scoreboard players set #id sk 1
execute if score #wkP tmp matches 1 run scoreboard players set #wkF tmp 1
execute if score #wkP tmp matches 2 run scoreboard players set #id sk 2
execute if score #wkP tmp matches 2 run scoreboard players set #wkF tmp 1
execute if score #wkP tmp matches 3 run scoreboard players set #wkN tmp 2
execute if score #wkP tmp matches 3 if score #wkA tmp matches 0 run scoreboard players set #id sk 3
execute if score #wkP tmp matches 3 if score #wkA tmp matches 1 run scoreboard players set #id sk 3
execute if score #wkP tmp matches 3 if score #wkA tmp matches 1 run scoreboard players set #wkH tmp 1
execute if score #wkP tmp matches 4 run scoreboard players set #id sk 4
execute if score #wkP tmp matches 4 run scoreboard players set #wkF tmp 1
execute if score #wkP tmp matches 5 run scoreboard players set #id sk 5
execute if score #wkP tmp matches 6 run scoreboard players set #id sk 6
execute if score #wkP tmp matches 7 run scoreboard players set #id sk 7
execute if score #wkP tmp matches 7 run scoreboard players set #wkB tmp 40
execute if score #wkP tmp matches 8 run scoreboard players set #id sk 8
