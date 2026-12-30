# 들어오는 피해(@s = 몸, p3/hit 다음, 바닥보다 먼저): 처음의 손들이 떨어지는 동안과 빈틈에서는 더 들어가고, 붙잡힌 칼과 시계의 빈틈 밖에서는 0 이다
scoreboard players set #t5 rdm 100
execute if score #rdy rdm matches 1.. run scoreboard players set #t5 rdm 130
execute if score #opn rdm matches 1.. run scoreboard players set #t5 rdm 150
execute if score #cgt rdm matches 1 run scoreboard players set #t5 rdm 0
execute if score #ph rdm matches 7 run scoreboard players set #t5 rdm 0
execute if score #ph rdm matches 7 if score #opn rdm matches 1.. run scoreboard players set #t5 rdm 300
scoreboard players operation #dmg tmp *= #t5 rdm
scoreboard players operation #dmg tmp /= #c100 rdm
