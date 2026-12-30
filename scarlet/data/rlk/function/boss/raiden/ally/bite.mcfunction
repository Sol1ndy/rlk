# 최대 체력의 1%(@s = 라이덴의 몸, at 그 자리). 바닥에는 닿지 않는다: 그 한 칸은 플레이어의 몫이다
scoreboard players set #t rdm 10
function rlk:boss/raiden/p3/level
scoreboard players operation #t rdm = @s mhpC
scoreboard players operation #t rdm -= #mbFloor mb
scoreboard players remove #t rdm 1
scoreboard players operation #t2 rdm < #t rdm
execute if score #t2 rdm matches ..0 run return 0
scoreboard players operation #mbTrue mb = #t2 rdm
function rlk:mboss/true_hit
