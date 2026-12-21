# 관문 2: 바꿔야 함(#flGd2 fl 1): 지금 맞추고, 못 맞추면(청크 없음 · 칸에 생물) 그 청크를 고정해 두고 다음 틱에 다시.
# 맞추면 표시를 지우고 이 함수가 건 고정(#flGf2)을 푼다.
scoreboard players set #ok fl 0
execute store success score #ok fl run function rlk:flow/gate/g2
execute if score #ok fl matches 1 run scoreboard players set #flGd2 fl 0
execute if score #ok fl matches 1 if score #flGf2 fl matches 1 in minecraft:overworld run forceload remove 850 377 857 383
execute if score #ok fl matches 1 run return run scoreboard players set #flGf2 fl 0
execute unless score #flGf2 fl matches 1 in minecraft:overworld run forceload add 850 377 857 383
scoreboard players set #flGf2 fl 1
