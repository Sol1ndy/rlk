# 패턴 55 사라지는 박자 5: 56 ~ 63틱
execute if score #pt rdm matches 57 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 57 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_fade5/met/1
execute if score #pt rdm matches 57 if score #res rdm matches 2..3 run return run function rlk:boss/raiden/fade/last
execute if score #pt rdm matches 57 run scoreboard players set #parF cb 0
execute at @s if score #pt rdm matches 56 run function rlk:boss/raiden/p/p3_fade5/k/56
execute at @s if score #pt rdm matches 57 run function rlk:boss/raiden/p/p3_fade5/k/57
execute if score #pt rdm matches 59 run function rlk:boss/raiden/rig3/volt/v_b/low
execute if score #pt rdm matches 62 run function rlk:boss/raiden/rig3/volt/v_b/off
