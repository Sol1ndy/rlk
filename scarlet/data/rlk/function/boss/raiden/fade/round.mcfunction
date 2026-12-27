# 다음 판(@s = 몸): 떨어진 손의 수가 판을 정한다. 너무 멀면 앞으로 순간이동해서 시작한다
scoreboard players set #hng rdm 0
scoreboard players set #rok rdm 0
scoreboard players set #fs rdm 0
tag @s add rlk_mb_inv
scoreboard players set #nx rdm 51
scoreboard players operation #nx rdm += #hnd rdm
function rlk:boss/raiden/ai3/go
