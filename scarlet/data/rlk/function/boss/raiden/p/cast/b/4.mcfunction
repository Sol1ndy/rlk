# 패턴 7 번개 창 세 자루, 파고들기: 32 ~ 39틱
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 37 run function rlk:boss/raiden/proj/lance/throw/2
execute if score #pt rdm matches 38 at @s rotated as @s rotated ~ 0 positioned ^-0.54 ^0 ^0.27 positioned ~ 201 ~ rotated ~-35 ~ run function rlk:boss/raiden/fx/p/scrape
