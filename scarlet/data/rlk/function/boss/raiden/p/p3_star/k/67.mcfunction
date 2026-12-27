# 패턴 45 다섯 줄의 별: 67틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t67] run data modify entity @s {} merge from entity @s data.a
scoreboard players set #bs rdm 6
scoreboard players set #bkI rdm 0
scoreboard players set #bkP rdm -2
scoreboard players set #bkE rdm 0
scoreboard players set #bkL rdm 3
scoreboard players set #inv rdm 0
scoreboard players set #bkS rdm 1
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost3/out
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^2.6 ^-0.45 run function rlk:boss/raiden/fx/p/burst {r:12}
function rlk:boss/raiden/core/blink/go
execute as @e[type=minecraft:item_display,tag=rlk_rd_st] run data modify entity @s teleport_duration set value 6
