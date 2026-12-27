# 늘어진 손에 한 칼이 닿았다(@s = 몸, p3/hits): 손이 떨어지고 그 박이 빈다
scoreboard players set #hng rdm 0
tag @s add rlk_mb_inv
execute if score #hnd rdm matches 0 run function rlk:boss/raiden/fade/off/a1
execute if score #hnd rdm matches 1 run function rlk:boss/raiden/fade/off/a2
execute if score #hnd rdm matches 2 run function rlk:boss/raiden/fade/off/a3
execute if score #hnd rdm matches 3 run function rlk:boss/raiden/fade/off/l
scoreboard players add #hnd rdm 1
function rlk:boss/raiden/fade/level
