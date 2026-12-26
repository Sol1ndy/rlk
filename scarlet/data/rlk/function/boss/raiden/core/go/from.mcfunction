# 아바타 반대쪽으로 #v 만큼(@s = 몸)
scoreboard players operation #dp rdm += #v rdm
execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~180 0 run function rlk:boss/raiden/core/go/mv
