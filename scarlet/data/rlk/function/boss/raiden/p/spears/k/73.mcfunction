# 패턴 18 번개 창 다섯, 내려찍기: 73틱
scoreboard players set #gv rdm 0
scoreboard players set #bs rdm 8
scoreboard players set #bkI rdm 0
scoreboard players set #bkP rdm -1
scoreboard players set #bkE rdm 0
scoreboard players set #bkL rdm 5
scoreboard players set #inv rdm 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost2/out
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0.85 ^0 run function rlk:boss/raiden/ghost/out/guard
function rlk:boss/raiden/core/blink/go
