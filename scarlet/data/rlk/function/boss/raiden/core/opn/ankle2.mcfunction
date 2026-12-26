# 발목 쓸기 (두 번)의 빈틈 18틱(@s = 몸, 타격 다음 틱): 패턴과 이미 친 판정을 놓고 ankle_open 을 튼다. #opn = 빈틈의 남은 틱
function rlk:boss/raiden/core/pat/off
kill @e[type=minecraft:marker,tag=rlk_rd_p]
scoreboard players set #opn rdm 20
scoreboard players set #stg rdm 40
scoreboard players set #ok rdm 23
scoreboard players set #ot rdm 0
scoreboard players set #mv rdm -1
function rlk:boss/raiden/rig/play/ankle_open
