# 플레이어가 죽었거나 나갔다, 또는 /reload(@s = 몸): 하던 바퀴를 버리고 시계를 다시 세운다. 막아 낸 바퀴는 그대로다
function rlk:boss/raiden/core/pat/cut
tag @s add rlk_mb_inv
scoreboard players set #opn rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #stg rdm 0
scoreboard players set #rok rdm 0
function rlk:boss/raiden/clock/wipe
scoreboard players set #ckN rdm 1
