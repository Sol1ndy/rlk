# 아바타 반대쪽으로 #v 만큼(@s = 몸). 몸이 감춰져 있으면 그 자리에 있는다
execute if score #gone rdm matches 1 run return 0
scoreboard players operation #dpr rdm += #v rdm
execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~180 0 run function rlk:boss/raiden/core/go/mv
