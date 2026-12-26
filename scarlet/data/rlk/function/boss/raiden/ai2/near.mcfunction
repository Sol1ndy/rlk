# 고른 패턴을 시작할 자리로 순간이동한다(@s = 몸): ai2/blink 가 번개가 꽂히는 틱에 시작한다
scoreboard players set #stg rdm 0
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
