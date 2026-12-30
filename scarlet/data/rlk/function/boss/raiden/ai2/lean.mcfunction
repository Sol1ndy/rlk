# 미끄러지는 쪽으로 기우는 클립(@s = 몸). 이미 돌고 있으면 그대로
execute if score #gv rdm matches 8.. unless score @s rdRigC matches 43 run function rlk:boss/raiden/rig2/play/p2_fwd
execute if score #gv rdm matches ..-8 unless score @s rdRigC matches 44 run function rlk:boss/raiden/rig2/play/p2_back
execute if score #gv rdm matches -7..7 unless score @s rdRigC matches 42 run function rlk:boss/raiden/rig2/play/p2_idle
