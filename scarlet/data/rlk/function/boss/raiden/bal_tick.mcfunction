# 그로기의 한 틱(@s = 몸, grgT = 남은 틱)
scoreboard players add #clk rdm 1
execute if score #mbFloorHit mb matches 1 run return run function rlk:boss/raiden/core/yield/grog
function rlk:boss/raiden/core/ev0
scoreboard players set #skc rdm 0
scoreboard players set #skd rdm 0
execute if score #kdm rdm matches 1.. run function rlk:boss/raiden/core/kd/path
execute if score #kd rdm matches 68 run function rlk:boss/raiden/rig/play/down
execute if score #kd rdm matches 68.. run scoreboard players remove #kd rdm 1
execute if score #kd rdm matches ..0 if score @s grgT matches 21..88 unless score @s rdRigC matches 33 run function rlk:boss/raiden/rig/play/grog
execute if score @s grgT matches 20 if score #kd rdm matches ..0 run function rlk:boss/raiden/rig/play/grog_out
execute if score @s grgT matches 20 if score #kd rdm matches 1.. run function rlk:boss/raiden/rig/play/rise
# 자루로 짚고 무릎이 꺾이고 다시 일어서는 물과 소리
execute if score @s grgT matches 95 if score #kd rdm matches ..0 at @s rotated as @s rotated ~ 0 positioned ^-0.8 ^0 ^0.05 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/stamp
execute if score @s grgT matches 95 if score #kd rdm matches ..0 at @s rotated as @s rotated ~ 0 positioned ^-0.8 ^0.04 ^0.05 run function rlk:boss/raiden/fx/snd/stamp
execute if score @s grgT matches 91 if score #kd rdm matches ..0 at @s rotated as @s rotated ~ 0 positioned ^-0.66 ^0 ^0.18 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/thud {r:6}
execute if score @s grgT matches 91 if score #kd rdm matches ..0 at @s rotated as @s rotated ~ 0 positioned ^-0.66 ^0.8 ^0.18 run function rlk:boss/raiden/fx/snd/thud
execute if score @s grgT matches 94 if score #kd rdm matches ..0 at @s rotated as @s rotated ~ 0 positioned ^-0.58 ^0 ^-0.39 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score @s grgT matches 90 if score #kd rdm matches ..0 at @s rotated as @s rotated ~ 0 positioned ^-0.24 ^0 ^0.34 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score @s grgT matches 8 if score #kd rdm matches ..0 at @s rotated as @s rotated ~ 0 positioned ^0.16 ^0 ^0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score @s grgT matches 3 if score #kd rdm matches ..0 at @s rotated as @s rotated ~ 0 positioned ^-0.18 ^0 ^-0.28 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
function rlk:boss/raiden/rig/tick
