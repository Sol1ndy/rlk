# 두 번, 쉼, 두 번의 빈틈 24틱(@s = 몸, 타격 다음 틱): 패턴과 이미 친 판정을 놓고 duo_open 을 튼다. #opn = 빈틈의 남은 틱
function rlk:boss/raiden/core/pat/off
kill @e[type=minecraft:marker,tag=rlk_rd_p]
scoreboard players set #opn rdm 26
scoreboard players set #stg rdm 36
scoreboard players set #ok rdm 10
scoreboard players set #ot rdm 0
scoreboard players set #mv rdm -1
function rlk:boss/raiden/rig/play/duo_open
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^1.4 ^1.2 run function rlk:boss/raiden/fx/snd/ring
