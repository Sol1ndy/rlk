# 패턴 6 발목 베기: 16 ~ 23틱
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..20 run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 16 at @s rotated as @s rotated ~ 0 positioned ^-3.64 ^0 ^0.51 positioned ~ 201 ~ rotated ~175 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 20 at @s rotated as @s rotated ~ 0 positioned ^0.36 ^0 ^0.17 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute at @s if score #pt rdm matches 22 run function rlk:boss/raiden/p/ankle1/k/22
