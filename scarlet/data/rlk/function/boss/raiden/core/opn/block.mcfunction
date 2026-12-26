# 막고 한 번씩의 빈틈 25틱(@s = 몸, 타격 다음 틱): 패턴을 놓고 block_open 을 튼다. #opn = 빈틈의 남은 틱
function rlk:boss/raiden/core/pat/off
scoreboard players set #opn rdm 27
scoreboard players set #stg rdm 36
scoreboard players set #ok rdm 26
scoreboard players set #ot rdm 0
scoreboard players set #mv rdm -1
function rlk:boss/raiden/rig/play/block_open
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^1.4 ^1.2 run function rlk:boss/raiden/fx/snd/ring
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^1.4 ^1.2 run function rlk:boss/raiden/fx/p/sparks {n:14}
