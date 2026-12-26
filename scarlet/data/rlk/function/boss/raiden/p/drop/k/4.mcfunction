# 패턴 6 머리 위에서 내려꽂기: 4틱
scoreboard players set #free rdm 24
scoreboard players set #bs rdm 7
scoreboard players set #bkI rdm 0
scoreboard players set #bkP rdm 3
scoreboard players set #bkE rdm 1
scoreboard players set #bkL rdm 10
scoreboard players set #inv rdm 14
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost/out/guard
function rlk:boss/raiden/core/blink/go
