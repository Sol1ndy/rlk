# 넉다운의 한 틱(@s = 몸): 떨어짐 26틱, 누움, 남은 20틱에 일어남. 누워 있는 동안에도 맞는다
scoreboard players remove #kd rdm 1
execute if score #kdm rdm matches 1.. run function rlk:boss/raiden/core/kd/path
execute if score #kd rdm matches 68 unless score @s rdRigC matches 62.. run function rlk:boss/raiden/rig/play/down
execute if score #kd rdm matches 68 if score @s rdRigC matches 62.. run function rlk:boss/raiden/rig3/play/p3_down
execute if score #kd rdm matches 20 unless score @s rdRigC matches 62.. run function rlk:boss/raiden/rig/play/rise
execute if score #kd rdm matches 20 if score @s rdRigC matches 62.. run function rlk:boss/raiden/rig3/play/p3_rise
execute if score #kd rdm matches 10 at @s rotated as @s rotated ~ 0 positioned ^-0.18 ^0 ^-0.36 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #kd rdm matches 1 at @s rotated as @s rotated ~ 0 positioned ^-0.18 ^0 ^-0.28 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #kd rdm matches ..0 run function rlk:boss/raiden/core/kd/end
