# 패턴 32 다섯 손으로 일곱 번: 58틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t59] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t59] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t58] run data modify entity @s {} merge from entity @s data.a
function rlk:boss/raiden/ally/guard/al_b2
execute if score #alG rdm matches 1 at @e[type=minecraft:marker,tag=rlk_rd_tv_a6,limit=1] positioned ^ ^ ^3.722 positioned ~ 203.2 ~ rotated ~180 16 run function rlk:boss/raiden/rig3/arm/t2s
function rlk:boss/raiden/rig3/volt/v_h/high
