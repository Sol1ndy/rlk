# 그로기의 한 틱(@s = 몸, grgT = 남은 틱)
scoreboard players add #clk rdm 1
# 1페이즈의 끝은 바닥에 닿으면 바로 온다. 3페이즈의 35 % 와 10 % 는 그로기가 끝난 뒤에 본다(p3/tick)
execute if score #ph rdm matches 1 if score #mbFloorHit mb matches 1 run return run function rlk:boss/raiden/core/yield/grog
function rlk:boss/raiden/core/ev0
scoreboard players set #skc rdm 0
scoreboard players set #skd rdm 0
execute if score #kdm rdm matches 1.. run function rlk:boss/raiden/core/kd/path
execute if score #kd rdm matches 68 unless score @s rdRigC matches 62.. run function rlk:boss/raiden/rig/play/down
execute if score #kd rdm matches 68 if score @s rdRigC matches 62.. run function rlk:boss/raiden/rig3/play/p3_down
execute if score #kd rdm matches 68.. run scoreboard players remove #kd rdm 1
execute if score #kd rdm matches ..0 if score @s grgT matches 21..88 unless score @s rdRigC matches 32 unless score @s rdRigC matches 104 unless score @s rdRigC matches 62.. run function rlk:boss/raiden/rig/play/grog
execute if score #kd rdm matches ..0 if score @s grgT matches 21..88 unless score @s rdRigC matches 32 unless score @s rdRigC matches 104 if score @s rdRigC matches 62.. run function rlk:boss/raiden/rig3/play/p3_grog
execute if score @s grgT matches 20 if score #kd rdm matches ..0 unless score @s rdRigC matches 62.. run function rlk:boss/raiden/rig/play/grog_out
execute if score @s grgT matches 20 if score #kd rdm matches ..0 if score @s rdRigC matches 62.. run function rlk:boss/raiden/rig3/play/p3_grog_out
execute if score @s grgT matches 20 if score #kd rdm matches 1.. unless score @s rdRigC matches 62.. run function rlk:boss/raiden/rig/play/rise
execute if score @s grgT matches 20 if score #kd rdm matches 1.. if score @s rdRigC matches 62.. run function rlk:boss/raiden/rig3/play/p3_rise
# 자루로 짚고 무릎이 꺾이고 다시 일어서는 물과 소리
execute if score @s grgT matches 95 if score #kd rdm matches ..0 unless score @s rdRigC matches 62.. at @s rotated as @s rotated ~ 0 positioned ^-0.8 ^0 ^0.05 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/stamp
execute if score @s grgT matches 95 if score #kd rdm matches ..0 unless score @s rdRigC matches 62.. at @s rotated as @s rotated ~ 0 positioned ^-0.8 ^0.04 ^0.05 run function rlk:boss/raiden/fx/snd/stamp
execute if score @s grgT matches 91 if score #kd rdm matches ..0 unless score @s rdRigC matches 62.. at @s rotated as @s rotated ~ 0 positioned ^-0.66 ^0 ^0.18 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/thud {r:6}
execute if score @s grgT matches 91 if score #kd rdm matches ..0 unless score @s rdRigC matches 62.. at @s rotated as @s rotated ~ 0 positioned ^-0.66 ^0.8 ^0.18 run function rlk:boss/raiden/fx/snd/thud
execute if score @s grgT matches 94 if score #kd rdm matches ..0 unless score @s rdRigC matches 62.. at @s rotated as @s rotated ~ 0 positioned ^-0.58 ^0 ^-0.39 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score @s grgT matches 90 if score #kd rdm matches ..0 unless score @s rdRigC matches 62.. at @s rotated as @s rotated ~ 0 positioned ^-0.24 ^0 ^0.34 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score @s grgT matches 8 if score #kd rdm matches ..0 unless score @s rdRigC matches 62.. at @s rotated as @s rotated ~ 0 positioned ^0.16 ^0 ^0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score @s grgT matches 3 if score #kd rdm matches ..0 unless score @s rdRigC matches 62.. at @s rotated as @s rotated ~ 0 positioned ^-0.18 ^0 ^-0.28 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score @s grgT matches 91 if score #kd rdm matches ..0 if score @s rdRigC matches 62.. at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0.3 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/thud {r:6}
execute if score @s grgT matches 91 if score #kd rdm matches ..0 if score @s rdRigC matches 62.. at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0.3 run function rlk:boss/raiden/fx/snd/thud
execute if score @s grgT matches 94 if score #kd rdm matches ..0 if score @s rdRigC matches 62.. at @s rotated as @s rotated ~ 0 positioned ^-4.29 ^0 ^0.41 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/stuck
execute if score @s grgT matches 94 if score #kd rdm matches ..0 if score @s rdRigC matches 62.. at @s rotated as @s rotated ~ 0 positioned ^-4.29 ^-0.27 ^0.41 run function rlk:boss/raiden/fx/snd/stuck
execute if score @s grgT matches 10 if score #kd rdm matches ..0 if score @s rdRigC matches 62.. at @s rotated as @s rotated ~ 0 positioned ^-4.8 ^0 ^-0.86 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score @s grgT matches 10 if score #kd rdm matches ..0 if score @s rdRigC matches 62.. at @s rotated as @s rotated ~ 0 positioned ^-4.8 ^0.71 ^-0.86 run function rlk:boss/raiden/fx/snd/pull
execute if score #sld rdm matches 1 run function rlk:boss/raiden/ally/with
execute unless score @s rdRigC matches 62.. run function rlk:boss/raiden/rig/tick
execute if score @s rdRigC matches 62.. run function rlk:boss/raiden/rig3/tick
