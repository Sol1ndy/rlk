# 균형이 무너졌다(@s = 몸): 패턴도 빈틈도 끊고 무릎을 꿇는다. 넘어지는 중이면 누운 채로 이어 간다. 넉다운시키는 타가 무너뜨렸으면 넘어진다
scoreboard players operation #t5 rdm = #skd rdm
scoreboard players set #skc rdm 0
scoreboard players set #skd rdm 0
function rlk:boss/raiden/core/pat/cut
scoreboard players set #opn rdm 0
scoreboard players set #stg rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #rec rdm 0
execute if score #kd rdm matches ..0 if score #t5 rdm matches 1.. run function rlk:boss/raiden/core/kd/floor
execute if score #kd rdm matches 1.. run return 0
execute unless score @s rdRigC matches 62.. run function rlk:boss/raiden/rig/play/grog_in
execute if score @s rdRigC matches 62.. run function rlk:boss/raiden/rig3/play/p3_grog_in
