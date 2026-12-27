# 플레이어가 죽었거나 나갔다(@s = 몸, p3/pause): 하던 판은 버리고 손을 다시 모은다. 마지막 칼이 꽂히는 중이면 그대로 간다
execute if score #stg rdm matches 1.. if score #ok rdm matches 94 run return 0
function rlk:boss/raiden/core/pat/cut
tag @s add rlk_mb_inv
scoreboard players set #hng rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #stg rdm 0
function rlk:boss/raiden/fade/in
