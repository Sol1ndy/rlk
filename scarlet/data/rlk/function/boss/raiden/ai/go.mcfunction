# 쉼이 끝났다(@s = 몸): 다음 패턴을 고르고, 시작할 수 있는 거리면 바로, 아니면 그 자리로 순간이동하면서 시작한다
function rlk:boss/raiden/core/dist
execute if score #nx rdm matches ..0 run function rlk:boss/raiden/ai/pick
execute if score #nx rdm matches 1 unless score #d rdm matches ..380 run return run function rlk:boss/raiden/ai/to/front
execute if score #nx rdm matches 2 unless score #d rdm matches ..380 run return run function rlk:boss/raiden/ai/to/front_1
execute if score #nx rdm matches 3 unless score #d rdm matches ..440 run return run function rlk:boss/raiden/ai/to/front
execute if score #nx rdm matches 4 run return run function rlk:boss/raiden/ai/to/front_low
execute if score #nx rdm matches 5 unless score #d rdm matches 600..900 run return run function rlk:boss/raiden/ai/to/mid
execute if score #nx rdm matches 7 unless score #d rdm matches 850..1250 run return run function rlk:boss/raiden/ai/to/far
execute if score #nx rdm matches 8 unless score #d rdm matches 550..1000 run return run function rlk:boss/raiden/ai/to/mid
execute if score #nx rdm matches 9 unless score #d rdm matches ..380 run return run function rlk:boss/raiden/ai/to/front_2
execute if score #nx rdm matches 62 unless score #d rdm matches ..380 run return run function rlk:boss/raiden/ai/to/front_2
function rlk:boss/raiden/ai/start
