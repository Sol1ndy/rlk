# 패턴 48 소용돌이로 던진 칼: 64 ~ 71틱
execute if score #pt rdm matches 64 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 64 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_gate_a/met/4
execute if score #pt rdm matches 64 if score #res rdm matches 3 run return run function rlk:boss/raiden/p3/opn/throw
execute at @s if score #pt rdm matches 64 run function rlk:boss/raiden/p/p3_gate_a/k/64
execute if score #pt rdm matches 65 as @e[type=minecraft:text_display,tag=rlk_rd_t65] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 66 run function rlk:boss/raiden/rig3/volt/v_b/off
