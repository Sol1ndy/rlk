# @s = 회복구슬, at @s. 파티클 + 근접 흡수
particle minecraft:happy_villager ~ ~0.3 ~ 0.15 0.15 0.15 0 1
particle minecraft:end_rod ~ ~0.3 ~ 0.08 0.08 0.08 0.01 1
# round D (레인 DS): 사망 연출 중에는 흡수되지 않고 그 자리에 남는다
execute if score #dthOn tmp matches 1.. run return 0
execute if entity @e[tag=rlk_body,distance=..1.6] run function rlk:combat/healorb_absorb
