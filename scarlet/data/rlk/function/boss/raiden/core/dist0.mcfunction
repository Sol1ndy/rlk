# 앞 틱에 재지 않았다: 처음부터 셈한다 (#t2 = 거리의 제곱)
scoreboard players set #d rdm 1000
scoreboard players operation #t rdm = #t2 rdm
scoreboard players operation #t rdm /= #d rdm
scoreboard players operation #d rdm += #t rdm
scoreboard players operation #d rdm /= #c2 rdm
scoreboard players operation #t rdm = #t2 rdm
scoreboard players operation #t rdm /= #d rdm
scoreboard players operation #d rdm += #t rdm
scoreboard players operation #d rdm /= #c2 rdm
scoreboard players operation #t rdm = #t2 rdm
scoreboard players operation #t rdm /= #d rdm
scoreboard players operation #d rdm += #t rdm
scoreboard players operation #d rdm /= #c2 rdm
scoreboard players operation #t rdm = #t2 rdm
scoreboard players operation #t rdm /= #d rdm
scoreboard players operation #d rdm += #t rdm
scoreboard players operation #d rdm /= #c2 rdm
scoreboard players operation #t rdm = #t2 rdm
scoreboard players operation #t rdm /= #d rdm
scoreboard players operation #d rdm += #t rdm
scoreboard players operation #d rdm /= #c2 rdm
scoreboard players operation #t rdm = #t2 rdm
scoreboard players operation #t rdm /= #d rdm
scoreboard players operation #d rdm += #t rdm
scoreboard players operation #d rdm /= #c2 rdm
execute if score #d rdm matches ..0 run scoreboard players set #d rdm 1
