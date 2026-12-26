# 발목 베기 (두 번)의 빈틈 20틱(@s = 몸, 타격 다음 틱): 패턴을 놓고 ankle_open 을 튼다. #opn = 빈틈의 남은 틱
function rlk:boss/raiden/core/pat/off
scoreboard players set #opn rdm 22
scoreboard players set #stg rdm 44
scoreboard players set #ok rdm 22
scoreboard players set #ot rdm 0
scoreboard players set #mv rdm -1
function rlk:boss/raiden/rig/play/ankle_open
