# 패턴 5 지나가며 베기 세 번: 1 ~ 7틱
execute if score #pt rdm matches 1 run scoreboard players set #to rdm 0
execute if score #pt rdm matches 1 run scoreboard players set #left rdm 7
function rlk:mboss/mv/turn {max:18}
function rlk:boss/raiden/p/pass/in
execute at @s if score #pt rdm matches 2 run function rlk:boss/raiden/p/pass/k/2
execute if score #pt rdm matches 5 at @s rotated as @s rotated ~ 0 positioned ^-0.25 ^0 ^-0.41 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 7 at @s rotated as @s rotated ~ 0 positioned ^0.15 ^0 ^0.33 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
