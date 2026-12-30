# 시계를 새로 세운다(@s = 몸, #lap = 이 바퀴부터): 가운데를 정하고 라이덴이 앞 제자리로 간다. 소용돌이는 번개가 꽂히는 틱부터 열린다(clock/land)
scoreboard players set #ckN rdm 0
scoreboard players set #stg rdm 0
scoreboard players set #opn rdm 0
function rlk:boss/raiden/clock/wipe
function rlk:boss/raiden/clock/set
function rlk:boss/raiden/ally/ring/out
scoreboard players set #bs rdm 16
scoreboard players set #bkI rdm 0
scoreboard players set #bkP rdm -2
scoreboard players set #bkE rdm 0
scoreboard players set #bkL rdm 5
scoreboard players set #inv rdm 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost3/out
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^2.6 ^-0.45 run function rlk:boss/raiden/fx/p/burst {r:12}
function rlk:boss/raiden/core/blink/go
