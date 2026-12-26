# 번개로 물러난다(@s = 몸): 몸이 보인 뒤 3 ~ 6틱이면 다음 패턴이다. 빈틈에서 막 일어나는 중이면(#stg) 낮은 허물을 남긴다
scoreboard players set #ow rdm 1
scoreboard players set #nx rdm 0
execute store result score #rec rdm run random value 3..6
execute if score #stg rdm matches 1.. run return run function rlk:boss/raiden/ai/out_low
scoreboard players set #bs rdm 3
scoreboard players set #bkI rdm 0
scoreboard players set #bkP rdm 1
scoreboard players set #bkE rdm 0
scoreboard players set #bkL rdm 5
scoreboard players set #inv rdm 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost/out/guard
function rlk:boss/raiden/core/blink/go
