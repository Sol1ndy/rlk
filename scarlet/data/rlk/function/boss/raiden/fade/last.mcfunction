# 마지막 한 번을 막았다(@s = 몸): 칼이 손을 떠나 원판의 틈에 꽂힌다(소리와 조각은 p3/opn/k/p3_last)
function rlk:boss/raiden/core/pat/off
kill @e[type=minecraft:marker,tag=rlk_rd_p]
scoreboard players set #stg rdm 40
scoreboard players set #ok rdm 94
scoreboard players set #ot rdm 0
function rlk:boss/raiden/rig3/play/p3_last
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^1.6 ^0.8 run function rlk:boss/raiden/fx/snd/p3/away
