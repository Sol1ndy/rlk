# 공중에서 넘어진 적의 자리를 바닥까지 내린다 (@s = 자리 디스플레이, at @s): 0.25칸씩, 4칸까지
execute positioned ~ ~-0.25 ~ unless block ~ ~-0.12 ~ #rlk:dash_pass run return 0
tp @s ~ ~-0.25 ~
scoreboard players add @s skL 1
execute if score @s skL matches 16.. run return 0
execute at @s run function rlk:mob/kd/drop
