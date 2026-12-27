# 들어오는 피해(@s = 몸, on_hit 다음, 바닥보다 먼저): 흘려낸 타는 들어가지 않는다
execute if score #tu rdm matches 1 run scoreboard players set #dmg tmp 0
execute if score #ph rdm matches 6..9 run function rlk:boss/raiden/p3/incoming
