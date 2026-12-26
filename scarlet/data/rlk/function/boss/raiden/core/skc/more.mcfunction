# 여러 번 맞히는 스킬의 다음 타(@s = 몸): 클립은 그대로 두고 시계만 다시 센다
execute if score #rec rdm matches ..25 run scoreboard players set #rec rdm 26
scoreboard players set #stg rdm 14
