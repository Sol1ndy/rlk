# 패턴 37 칼 잡는 손: 37틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t38] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t38] rdm 6
execute as @e[type=minecraft:text_display,tag=rlk_rd_t37] run data modify entity @s {} merge from entity @s data.a
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzNoParry mb 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:46,w:20,tell:1,dmg:70}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/p3_catch
