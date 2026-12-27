# 몸이 다시 보인다(@s = 몸): 이 틱부터 맞는다. #inv 가 남았으면 그 뒤부터 맞고, 몸의 규칙이 쉬는 동안(#free)이면 아바타는 그 뒤부터 비켜 간다
execute if score #ph rdm matches ..2 run function rlk:boss/raiden/rig/unhide
execute if score #ph rdm matches 4 run function rlk:boss/raiden/rig2/unhide
execute if score #ph rdm matches 6..9 run function rlk:boss/raiden/rig3/unhide
tag @s remove rlk_bal_hid
scoreboard players set #gone rdm 0
scoreboard players set #bk rdm 0
scoreboard players set #bkL rdm 0
scoreboard players set #bkS rdm 0
# 감춰진 동안 모인 빠르기는 한 걸음만 남긴다. 두 걸음이면 보이자마자 다 쓰여 그 뒤의 타가 앞당겨진다
execute if score #mbQkN mb matches 101.. run scoreboard players set #mbQkN mb 100
execute if score #inv rdm matches ..0 run tag @s remove rlk_mb_inv
execute if score #free rdm matches ..0 run tag @s add rlk_bodyr
