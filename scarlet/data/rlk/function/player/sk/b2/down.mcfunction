# 땅에 닿은 틱 (@s = 플레이어; player/sk/b2/air): 클립과 시계를 33틱에 맞춘다. 바로 뒤의 char/motion/tick 과 player/sk/tick 이 한 틱을 더해 34틱(충격)이 된다
scoreboard players set @s pmTick 33
scoreboard players set @s pmHs 0
scoreboard players set #t sk 33
