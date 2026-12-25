# player/dodge/speed: 공격을 피한 닷지의 걸음(누른 쪽 · 뒤로), 남은 이동 틱 4 → 1
scoreboard players set #dgSp tmp 240
execute if score @s dashMoveT matches 4 run return run scoreboard players set #dgSp tmp 540
execute if score @s dashMoveT matches 3 run return run scoreboard players set #dgSp tmp 480
execute if score @s dashMoveT matches 2 run scoreboard players set #dgSp tmp 360
