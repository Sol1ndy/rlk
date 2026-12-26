# 쉼이 끝났다(@s = 몸): 다음 패턴을 고르고, 시작할 수 있는 거리면 바로, 멀면 달려가서, 너무 가까우면 물러 뛴 뒤에 시작한다
function rlk:boss/raiden/core/dist
execute if score #nx rdm matches ..0 run function rlk:boss/raiden/ai/pick
execute if score #d rdm matches ..169 run return run function rlk:boss/raiden/ai/hop0
execute if score #nx rdm matches 7 run return run function rlk:boss/raiden/ai/come
execute if score #d rdm matches ..360 run return run function rlk:boss/raiden/ai/start
execute unless score #mv rdm matches 4 run function rlk:boss/raiden/ai/run0
scoreboard players remove #wt rdm 1
execute if score #wt rdm matches ..0 run return run function rlk:boss/raiden/ai/start
function rlk:mboss/mv/turn {max:13}
scoreboard players set #v rdm 42
function rlk:boss/raiden/core/go/to
function rlk:boss/raiden/ai/f/4
