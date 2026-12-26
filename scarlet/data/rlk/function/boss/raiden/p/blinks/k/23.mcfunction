# 패턴 17 사라졌다가 옆에서 세 번: 23틱
scoreboard players set #gv rdm 0
execute as @e[type=minecraft:text_display,tag=rlk_rd_t23] run data modify entity @s {} merge from entity @s data.a
scoreboard players set #bs rdm 10
scoreboard players set #bkI rdm 0
scoreboard players set #bkP rdm -1
scoreboard players set #bkE rdm 0
scoreboard players set #bkL rdm 5
scoreboard players set #inv rdm 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost2/out
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0.85 ^0 run function rlk:boss/raiden/ghost/out/guard
function rlk:boss/raiden/core/blink/go
