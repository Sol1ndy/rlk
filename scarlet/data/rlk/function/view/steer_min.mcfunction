# 걷던 중의 방향 전환에서 속도가 0 이 되는 틱 (@s = 플레이어; view/steer): 누른 방향으로 0.0032칸
scoreboard players operation #mx view = #inx view
scoreboard players operation #mz view = #inz view
scoreboard players set #lt view 32
scoreboard players operation #mx view *= #lt view
scoreboard players operation #mz view *= #lt view
scoreboard players operation #mx view /= #1000 tmp
scoreboard players operation #mz view /= #1000 tmp
