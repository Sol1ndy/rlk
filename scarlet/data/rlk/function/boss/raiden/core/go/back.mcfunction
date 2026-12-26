# 너무 가깝다(@s = 몸): 2칸까지 물러선다
scoreboard players set #v rdm 200
scoreboard players operation #v rdm -= #d rdm
execute if score #v rdm matches 16.. run scoreboard players set #v rdm 15
execute if score #left rdm matches 2.. run scoreboard players remove #left rdm 1
scoreboard players operation #dp rdm += #v rdm
execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~180 0 run function rlk:boss/raiden/core/go/mv
