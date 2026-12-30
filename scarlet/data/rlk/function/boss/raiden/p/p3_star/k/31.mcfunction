# 패턴 45 다섯 줄의 별: 31틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t31] run data modify entity @s {} merge from entity @s data.a
scoreboard players set #bs rdm 14
scoreboard players set #bkI rdm 1
scoreboard players set #bkP rdm -2
scoreboard players set #bkE rdm 0
scoreboard players set #bkL rdm 3
scoreboard players set #inv rdm 0
scoreboard players set #bkS rdm 1
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost3/out
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^2.6 ^-0.45 run function rlk:boss/raiden/fx/p/burst {r:12}
function rlk:boss/raiden/core/blink/go
