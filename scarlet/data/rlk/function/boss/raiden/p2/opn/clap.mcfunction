# 두 손으로 덮치기, 내려찍기의 빈틈 34틱(@s = 몸, 타격 다음 틱): 튕긴 언월도를 되찾는 동안이다. #opn = 빈틈의 남은 틱
function rlk:boss/raiden/core/pat/off
kill @e[type=minecraft:marker,tag=rlk_rd_p]
scoreboard players set #opn rdm 36
scoreboard players set #stg rdm 46
scoreboard players set #ok rdm 57
scoreboard players set #ot rdm 0
scoreboard players set #mv rdm -1
scoreboard players set #gv rdm 0
function rlk:boss/raiden/rig2/play/p2_top_open
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^1.4 ^2 run function rlk:boss/raiden/fx/snd/ring
