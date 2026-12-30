# 바퀴가 시작된다(@s = 몸)
execute if score #lap rdm matches 0 run scoreboard players set #lap rdm 1
scoreboard players set #rok rdm 0
scoreboard players set #fs rdm 0
tag @s add rlk_mb_inv
function rlk:boss/raiden/p3/floor
scoreboard players set #mbFloorHit mb 0
scoreboard players set #nx rdm 50
scoreboard players operation #nx rdm += #lap rdm
function rlk:boss/raiden/ai3/start
