# 패턴 43 물레 (셋째 뒤에 쉼): 80 ~ 87틱
execute if score #pt rdm matches 85 run scoreboard players set #left rdm 8
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 85.. run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 80 at @s rotated as @s rotated ~ 0 positioned ^-0.33 ^1.4 ^0.05 run function rlk:boss/raiden/fx/snd/turn
execute if score #pt rdm matches 84 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 87 run function rlk:boss/raiden/p/wheel_c/k/87
