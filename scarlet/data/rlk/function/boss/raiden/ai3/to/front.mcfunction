# 고른 패턴을 시작할 자리(front)로 순간이동한다(@s = 몸): ai3/blink 가 번개가 꽂히는 틱에 시작한다
scoreboard players set #stg rdm 0
scoreboard players set #bs rdm 1
scoreboard players set #bkI rdm 0
scoreboard players set #bkP rdm -2
scoreboard players set #bkE rdm 0
scoreboard players set #bkL rdm 5
scoreboard players set #inv rdm 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost3/out
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^2.6 ^-0.45 run function rlk:boss/raiden/fx/p/burst {r:12}
function rlk:boss/raiden/core/blink/go
