# 패턴 7 번개 창 세 자루, 파고들기: 35틱
scoreboard players set #bs rdm 1
scoreboard players set #bkI rdm 0
scoreboard players set #bkP rdm 1
scoreboard players set #bkE rdm 0
scoreboard players set #bkL rdm 5
scoreboard players set #inv rdm 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost/out/guard
function rlk:boss/raiden/core/blink/go
function rlk:boss/raiden/rig/volt/off
