# 다섯째 북 뒤의 한 틱(@s = 몸)
scoreboard players add #clk rdm 1
scoreboard players add #at rdm 1
scoreboard players set #mbFloorHit mb 0
execute if score #hitn rdm matches 1.. run function rlk:boss/raiden/p2/hits
execute if score #at rdm matches ..39 run function rlk:boss/raiden/p2/opn/on
execute if score #at rdm matches 40 run function rlk:boss/raiden/out/down
execute if score #at rdm matches 52 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/thud {r:13}
execute if score #at rdm matches 52 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 run function rlk:boss/raiden/fx/snd/thud
execute if score #at rdm matches ..40 run return run function rlk:boss/raiden/rig2/tick
execute if score #at rdm matches ..61 run return run function rlk:boss/raiden/out/low
execute if score #at rdm matches 62 run function rlk:boss/raiden/out/bare
function rlk:boss/raiden/out/kneel
