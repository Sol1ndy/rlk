# 지금 있는 쪽으로, 카메라의 줄에서 적어도 44도 비켜선다. 바로 그 줄(±3도)에 있었으면 아무 쪽으로나
execute if score #bkA rdm matches -3..3 store result score #bkA rdm run random value 0..1
execute if score #bkA rdm matches 1..43 run scoreboard players set #bkA rdm 44
execute if score #bkA rdm matches -43..0 run scoreboard players set #bkA rdm -44
