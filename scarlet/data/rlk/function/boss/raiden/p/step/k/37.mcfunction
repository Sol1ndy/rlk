# 패턴 1 큰 걸음 베기: 37틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t38] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t38] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t37] run data modify entity @s {} merge from entity @s data.a
