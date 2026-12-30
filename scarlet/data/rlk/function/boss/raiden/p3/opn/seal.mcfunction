# 봉인이 풀린 뒤의 한 번의 빈틈 60틱(@s = 몸, 타격 다음 틱): 패턴과 이미 친 판정을 놓고 p3_seal_open 을 튼다. #opn = 빈틈의 남은 틱
function rlk:boss/raiden/core/pat/off
kill @e[type=minecraft:marker,tag=rlk_rd_p]
scoreboard players set #opn rdm 62
scoreboard players set #stg rdm 72
scoreboard players set #ok rdm 91
scoreboard players set #ot rdm 0
scoreboard players set #mv rdm -1
scoreboard players set #own rdm 0
function rlk:boss/raiden/rig3/play/p3_seal_open
