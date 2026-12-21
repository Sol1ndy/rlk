# 관문 1: 바꿔야 함(#flGd1 fl 1): 지금 맞추고, 못 맞추면(청크 없음 · 칸에 생물) 그 청크를 고정해 두고 다음 틱에 다시.
# 맞추면 표시를 지우고 이 함수가 건 고정(#flGf1)을 푼다.
scoreboard players set #ok fl 0
execute store success score #ok fl run function rlk:flow/gate/g1
execute if score #ok fl matches 1 run scoreboard players set #flGd1 fl 0
execute if score #ok fl matches 1 if score #flGf1 fl matches 1 in minecraft:overworld run forceload remove 864 487 872 492
execute if score #ok fl matches 1 run return run scoreboard players set #flGf1 fl 0
execute unless score #flGf1 fl matches 1 in minecraft:overworld run forceload add 864 487 872 492
scoreboard players set #flGf1 fl 1
