# 손의 아이템의 구성 요소를 틱마다 바꾼다 (@s = 플레이어; settings/room/p2): n 0 ~ 7. 매크로가 실패하면(그새 데이터팩이 바뀜) 클릭만 받는 쪽으로
scoreboard players add #wdI tmp 1
execute if score #wdI tmp matches 8.. run scoreboard players set #wdI tmp 0
execute store result storage rlk:skin v.n int 1 run scoreboard players get #wdI tmp
scoreboard players set #wdOk tmp 0
execute store success score #wdOk tmp run function rlk:settings/room/item with storage rlk:skin v
execute if score #wdOk tmp matches 0 run scoreboard players set #wdFb tmp 1
execute if score #wdOk tmp matches 0 run function rlk:settings/room/ui_draw
