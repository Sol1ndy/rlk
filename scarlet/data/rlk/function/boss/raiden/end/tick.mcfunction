# 마지막 한 칼 뒤의 한 틱(@s = 몸, p3/hook): 무릎을 꿇고, 올려다본다
scoreboard players add #clk rdm 1
scoreboard players add #at rdm 1
execute if score #at rdm matches 10 at @s rotated as @s rotated ~ 0 positioned ^-0.6 ^0 ^-0.41 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #at rdm matches 17 at @s rotated as @s rotated ~ 0 positioned ^-0.24 ^0 ^0.34 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #at rdm matches 22 at @s rotated as @s rotated ~ 0 positioned ^-0.56 ^0 ^0.18 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/thud {r:8}
execute if score #at rdm matches 22 at @s rotated as @s rotated ~ 0 positioned ^-0.56 ^0.81 ^0.18 run function rlk:boss/raiden/fx/snd/thud
execute if score #at rdm matches 50 if score #flBs fl matches 1 run function rlk:flow/door/fade
execute if score #at rdm matches 66..67 unless score #flBs fl matches 1 run function rlk:boss/raiden/end/leave
execute if score #at rdm matches 78 run schedule function rlk:boss/raiden/core/over 1t replace
function rlk:boss/raiden/rig/tick
