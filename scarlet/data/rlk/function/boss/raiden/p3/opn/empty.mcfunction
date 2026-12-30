# 칼과 빈손의 빈틈 34틱(@s = 몸, 타격 다음 틱): 패턴과 이미 친 판정을 놓고 p3_empty_open 을 튼다. #opn = 빈틈의 남은 틱
function rlk:boss/raiden/core/pat/off
kill @e[type=minecraft:marker,tag=rlk_rd_p]
scoreboard players set #opn rdm 36
scoreboard players set #stg rdm 46
scoreboard players set #ok rdm 73
scoreboard players set #ot rdm 0
scoreboard players set #mv rdm -1
function rlk:boss/raiden/rig3/play/p3_empty_open
execute if score #sld rdm matches 1 run function rlk:boss/raiden/ally/dash
