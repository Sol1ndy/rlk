# Test 39: 넉다운(다시 넘어지지 않는 틱은 없던 것으로 한다).
execute if score #mbSt mb matches 0 run function rlk:boss/scarlet/core/intro/done
execute if entity @s[tag=rlk_mb_inv] run return 0
execute if score @s grgT matches 1.. run return 0
execute if score #kd hr matches 1.. run return 0
scoreboard players set #kdRe hr 0
scoreboard players set #skc hr 1
scoreboard players set #skd hr 1
