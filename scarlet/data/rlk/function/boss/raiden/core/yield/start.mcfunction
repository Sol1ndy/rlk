# 체력이 60%에 닿았다(@s = 몸): 1페이즈가 여기서 끝난다. 모든 것을 거두고, 더는 다치지 않고, 무릎을 꿇는다. 2페이즈는 나중에 이 자리에서 시작한다
scoreboard players set #mbFloorHit mb 0
function rlk:boss/raiden/core/pat/cut
kill @e[type=minecraft:marker,tag=rlk_mb_hz]
tag @s add rlk_mb_inv
tag @s remove rlk_bal_pend
scoreboard players set #mbBalOff mb 1
scoreboard players set #ph rdm 2
scoreboard players set #opn rdm 0
scoreboard players set #rec rdm 0
scoreboard players set #stg rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #kd rdm 0
scoreboard players set #kdm rdm 0
scoreboard players set #skc rdm 0
scoreboard players set #skd rdm 0
function rlk:boss/raiden/core/yield/show
