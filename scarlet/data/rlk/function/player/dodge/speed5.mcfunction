# player/dodge/speed: 퍼펙트 닷지의 도약(실제 틱 0 · 1 · 2), 남은 이동 틱 3 → 1
scoreboard players set #dgSp tmp 500
execute if score @s dashMoveT matches 3 run return run scoreboard players set #dgSp tmp 400
execute if score @s dashMoveT matches 2 run scoreboard players set #dgSp tmp 700
