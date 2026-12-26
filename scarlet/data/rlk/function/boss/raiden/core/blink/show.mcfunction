# 몸이 다시 보인다(@s = 몸): 이 틱부터 맞는다. #inv 가 남았으면 그 뒤부터 맞고, 몸의 규칙이 쉬는 동안(#free)이면 아바타는 그 뒤부터 비켜 간다
function rlk:boss/raiden/rig/unhide
tag @s remove rlk_bal_hid
scoreboard players set #gone rdm 0
scoreboard players set #bk rdm 0
scoreboard players set #bkL rdm 0
execute if score #inv rdm matches ..0 run tag @s remove rlk_mb_inv
execute if score #free rdm matches ..0 run tag @s add rlk_bodyr
