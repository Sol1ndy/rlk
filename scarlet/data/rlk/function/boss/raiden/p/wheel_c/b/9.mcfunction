# 패턴 43 물레 (셋째 뒤에 쉼): 72 ~ 79틱
function rlk:mboss/mv/turn {max:13}
function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 72 at @s rotated as @s rotated ~ 0 positioned ^-0.36 ^0 ^0.73 positioned ~ 201 ~ rotated ~168 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 79 at @s rotated as @s rotated ~ 0 positioned ^-0.17 ^0 ^-0.01 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:6}
