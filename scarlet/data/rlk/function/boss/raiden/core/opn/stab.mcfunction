# 연속 찌르기의 빈틈 32틱(@s = 몸, 타격 다음 틱): 패턴과 이미 친 판정을 놓고 stab_open 을 튼다. #opn = 빈틈의 남은 틱
function rlk:boss/raiden/core/pat/off
kill @e[type=minecraft:marker,tag=rlk_rd_p]
scoreboard players set #opn rdm 34
scoreboard players set #stg rdm 44
scoreboard players set #ok rdm 12
scoreboard players set #ot rdm 0
scoreboard players set #mv rdm -1
function rlk:boss/raiden/rig/play/stab_open
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^1.4 ^1.2 run function rlk:boss/raiden/fx/snd/ring
