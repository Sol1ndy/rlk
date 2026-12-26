# 빈틈의 자세에서 물러난다(@s = 몸)
scoreboard players set #stg rdm 0
scoreboard players set #bs rdm 3
scoreboard players set #bkI rdm 0
scoreboard players set #bkP rdm 1
scoreboard players set #bkE rdm 0
scoreboard players set #bkL rdm 5
scoreboard players set #inv rdm 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost/out/low
function rlk:boss/raiden/core/blink/go
