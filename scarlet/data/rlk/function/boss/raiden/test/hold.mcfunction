# 다음 패턴을 고르지 않는다 / 다시 고른다
execute if score #lock rdm matches 1 run return run scoreboard players set #lock rdm 0
scoreboard players set #lock rdm 1
