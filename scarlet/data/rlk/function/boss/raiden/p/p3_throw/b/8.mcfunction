# 패턴 34 던지고 따라가기: 64 ~ 71틱
execute if score #pt rdm matches 64 as @e[type=minecraft:text_display,tag=rlk_rd_t64] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 65 run function rlk:boss/raiden/rig3/volt/v_b/off
