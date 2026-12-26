# 물러 뛰는 틱(@s = 몸). 내려서면 바로 시작한다
scoreboard players add #mt rdm 1
execute if score #mt rdm matches 2..8 run function rlk:boss/raiden/ai/hop_go
execute if score #mt rdm matches 9 at @s rotated as @s rotated ~ 0 positioned ^-0.2 ^0 ^-0.28 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:10}
execute if score #mt rdm matches 10 at @s rotated as @s rotated ~ 0 positioned ^0.16 ^0 ^0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:10}
execute if score #mt rdm matches 9 at @s run function rlk:boss/raiden/fx/snd/foot
execute if score #mt rdm matches 12.. run function rlk:boss/raiden/ai/start
