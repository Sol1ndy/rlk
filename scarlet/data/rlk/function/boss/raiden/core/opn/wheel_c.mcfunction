# 물레 (셋째 뒤에 쉼)의 빈틈 30틱(@s = 몸, 타격 다음 틱): 패턴을 놓고 wheel_open 을 튼다. #opn = 빈틈의 남은 틱
function rlk:boss/raiden/core/pat/off
scoreboard players set #opn rdm 32
scoreboard players set #stg rdm 42
scoreboard players set #ok rdm 17
scoreboard players set #ot rdm 0
scoreboard players set #mv rdm -1
function rlk:boss/raiden/rig/play/wheel_open
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^1.4 ^1.2 run function rlk:boss/raiden/fx/snd/ring
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^1.4 ^1.2 run function rlk:boss/raiden/fx/p/sparks {n:14}
