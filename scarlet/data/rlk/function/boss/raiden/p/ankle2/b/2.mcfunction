# 패턴 62 발목 베기 (두 번): 16 ~ 23틱
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..20 run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 16 at @s rotated as @s rotated ~ 0 positioned ^3.41 ^0 ^0.82 positioned ~ 201 ~ rotated ~-162 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 18 at @s rotated as @s rotated ~ 0 positioned ^3.46 ^0 ^0.3 positioned ~ 201 ~ rotated ~177 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 20 at @s rotated as @s rotated ~ 0 positioned ^-0.37 ^0 ^0.17 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:6}
execute if score #pt rdm matches 22 at @s rotated as @s rotated ~ 0 positioned ^3.37 ^0.12 ^-0.52 run function rlk:boss/raiden/fx/snd/lay
