# 끌고 달려오기의 빈틈 30틱(@s = 몸, 타격 다음 틱): 패턴을 놓고 drag_open 을 튼다. #opn = 빈틈의 남은 틱
function rlk:boss/raiden/core/pat/off
scoreboard players set #opn rdm 32
scoreboard players set #stg rdm 44
scoreboard players set #ok rdm 24
scoreboard players set #ot rdm 0
scoreboard players set #mv rdm -1
function rlk:boss/raiden/rig/play/drag_open
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^1.4 ^1.2 run function rlk:boss/raiden/fx/snd/ring
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^1.4 ^1.2 run function rlk:boss/raiden/fx/p/sparks {n:14}
