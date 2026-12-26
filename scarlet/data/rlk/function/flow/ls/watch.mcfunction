# 하고 있는 수업 (@s = 플레이어, at @s; flow/ls/tick)
# 그 스킬을 쓸 에너지(헛써도 다시 찬다)
execute if score #lsN fl matches 3 if score #be sk matches ..7 run scoreboard players set #be sk 8
execute if score #lsN fl matches 5 if score #be sk matches ..7 run scoreboard players set #be sk 8
execute if score #lsN fl matches 7 if score #bu sk matches ..15 run scoreboard players set #bu sk 16
# 익혔나: 모두 20틱을 걸음 · 4타가 나감 · 베타 스킬 · 퍼펙트 패링의 박자 · 추가타 · 퍼펙트 닷지의 박자 · 버스트 스킬 · 적의 그로기 · 차고 일어섬
execute if score #lsN fl matches 1 if score #vWk view matches 1 run scoreboard players add #lsC fl 1
execute if score #lsN fl matches 1 if score #lsC fl matches 20.. run return run function rlk:flow/ls/done
execute if score #lsN fl matches 2 if score @s pmClip matches 4 run return run function rlk:flow/ls/done
execute if score #lsN fl matches 3 if score #id sk matches 1..4 run return run function rlk:flow/ls/done
execute if score #lsN fl matches 4 if score #btK cb matches 1 run return run function rlk:flow/ls/done
execute if score #lsN fl matches 5 if score #id sk matches 1..4 if score #st sk matches 1 run return run function rlk:flow/ls/done
execute if score #lsN fl matches 6 if score #btK cb matches 2 run return run function rlk:flow/ls/done
execute if score #lsN fl matches 7 if score #id sk matches 5..8 run return run function rlk:flow/ls/done
execute if score #lsN fl matches 8 if entity @e[tag=rlk_bal_grog,limit=1] run return run function rlk:flow/ls/done
execute if score #lsN fl matches 9 if score #kd sk matches 4 run return run function rlk:flow/ls/done
# 빠르게 일어나기: 넘어진 동안에만 줄이 뜬다(넘어뜨리는 것은 그때만 켜지는 우두머리의 타격: flow/tr/land)
execute if score #lsN fl matches 9 unless score #kd sk matches 1..3 run return run scoreboard players set #lsT fl 299
# 익힐 때까지 15초마다 다시
scoreboard players add #lsT fl 1
execute if score #lsT fl matches 300.. run function rlk:flow/ls/say with storage rlk:flow lc
