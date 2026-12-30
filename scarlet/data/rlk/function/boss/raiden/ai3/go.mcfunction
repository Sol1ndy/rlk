# 쉼이 끝났다(@s = 몸): 다음 패턴을 고르고, 시작할 수 있는 거리면 바로, 아니면 그 자리로 순간이동하면서 시작한다
function rlk:boss/raiden/core/dist
execute if score #nx rdm matches ..0 run function rlk:boss/raiden/ai3/pick
execute if score #nx rdm matches 31..33 unless score #d rdm matches ..380 run return run function rlk:boss/raiden/ai3/to/front
execute if score #nx rdm matches 34 unless score #d rdm matches 600..900 run return run function rlk:boss/raiden/ai3/to/mid
execute if score #nx rdm matches 35 unless score #d rdm matches 550..750 run return run function rlk:boss/raiden/ai3/to/away
execute if score #nx rdm matches 36 unless score #d rdm matches ..380 run return run function rlk:boss/raiden/ai3/to/front
execute if score #nx rdm matches 41..43 unless score #d rdm matches ..380 run return run function rlk:boss/raiden/ai3/to/front
execute if score #nx rdm matches 45 unless score #d rdm matches 600..900 run return run function rlk:boss/raiden/ai3/to/mid
execute if score #nx rdm matches 46..47 unless score #d rdm matches ..380 run return run function rlk:boss/raiden/ai3/to/front
execute if score #nx rdm matches 48..49 unless score #d rdm matches 550..800 run return run function rlk:boss/raiden/ai3/to/away
execute if score #nx rdm matches 56 unless score #d rdm matches 550..750 run return run function rlk:boss/raiden/ai3/to/away
function rlk:boss/raiden/ai3/start
