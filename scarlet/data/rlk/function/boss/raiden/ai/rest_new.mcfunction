# 이어 치는 패턴 뒤의 쉼을 시작한다(@s = 몸): 24 ~ 30틱. 욕심의 대답이 기다리면 4틱
execute store result score #rec rdm run random value 24..30
execute if score #gq rdm matches 1 run scoreboard players set #rec rdm 4
scoreboard players set #stg rdm 0
scoreboard players set #mv rdm -1
