# 패턴 7 번개 창 세 자루, 파고들기: 32 ~ 39틱
execute if score #pt rdm matches ..34 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 39 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 32 at @s rotated as @s rotated ~ 0 positioned ^-0.53 ^0 ^0.29 positioned ~ 201 ~ rotated ~-38 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 34 at @s rotated as @s rotated ~ 0 positioned ^0.06 ^0 ^0.83 positioned ~ 201 ~ rotated ~-58 ~ run function rlk:boss/raiden/fx/p/scrape
execute at @s if score #pt rdm matches 35 run function rlk:boss/raiden/p/cast/k/35
