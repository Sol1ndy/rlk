# 빈틈이 끝났다(@s = 몸, p3/opn/end): 셋째였으면 싸움이 끝나고, 아니면 앞 제자리로 돌아가 다음 바퀴다
tag @s add rlk_mb_inv
scoreboard players set #stg rdm 0
scoreboard players set #rec rdm 0
execute if score #lap rdm matches 3.. run return run function rlk:boss/raiden/end/start
scoreboard players add #lap rdm 1
scoreboard players set #bs rdm 16
scoreboard players set #bkI rdm 0
scoreboard players set #bkP rdm -2
scoreboard players set #bkE rdm 0
scoreboard players set #bkL rdm 5
scoreboard players set #inv rdm 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost3/out
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^2.6 ^-0.45 run function rlk:boss/raiden/fx/p/burst {r:12}
function rlk:boss/raiden/core/blink/go
