# 번개로 물러난다(@s = 몸): 몸이 보인 뒤 3 ~ 6틱이면 다음 패턴이다
scoreboard players set #ow rdm 1
scoreboard players set #nx rdm 0
scoreboard players set #stg rdm 0
execute store result score #rec rdm run random value 3..6
scoreboard players set #bs rdm 3
scoreboard players set #bkI rdm 0
scoreboard players set #bkP rdm -2
scoreboard players set #bkE rdm 0
scoreboard players set #bkL rdm 5
scoreboard players set #inv rdm 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost3/out
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^2.6 ^-0.45 run function rlk:boss/raiden/fx/p/burst {r:12}
function rlk:boss/raiden/core/blink/go
