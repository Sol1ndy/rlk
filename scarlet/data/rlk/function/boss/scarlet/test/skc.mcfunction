# Test 40: 스킬로 끊기(도는 패턴을 끊고 비틀거린다).
execute if score #mbSt mb matches 0 run function rlk:boss/scarlet/core/intro/done
execute if entity @s[tag=rlk_mb_inv] run return 0
execute if score @s grgT matches 1.. run return 0
execute if score #kd hr matches 1.. run return 0
scoreboard players set #skc hr 1
