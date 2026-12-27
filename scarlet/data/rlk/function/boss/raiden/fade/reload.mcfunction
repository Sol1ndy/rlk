# /reload 뒤(@s = 몸): 새로 선 리그가 하던 판을 처음부터. 마지막 칼 뒤였으면 바로 빈손으로
execute if score #ph rdm matches 8 run return run function rlk:boss/raiden/fade/bare_now
execute if score #stg rdm matches 1.. if score #ok rdm matches 94 run return run function rlk:boss/raiden/fade/bare_now
function rlk:boss/raiden/core/pat/cut
tag @s add rlk_mb_inv
scoreboard players set #hng rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #stg rdm 0
function rlk:boss/raiden/fade/in
