# 잡고 있지 않은 틱 (settings/room/turn) → #wdDy · #wdDp tmp: 놓을 때의 빠르기가 틱마다 3/4 으로
execute if score #wdVy tmp matches -20..20 run scoreboard players set #wdVy tmp 0
execute if score #wdVp tmp matches -20..20 run scoreboard players set #wdVp tmp 0
scoreboard players operation #wdVy tmp *= #st3 tmp
scoreboard players operation #wdVy tmp /= #4 tmp
scoreboard players operation #wdVp tmp *= #st3 tmp
scoreboard players operation #wdVp tmp /= #4 tmp
scoreboard players operation #wdDy tmp = #wdVy tmp
scoreboard players operation #wdDp tmp = #wdVp tmp
