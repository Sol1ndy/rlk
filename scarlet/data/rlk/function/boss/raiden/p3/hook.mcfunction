# 3페이즈의 한 틱(@s = 몸, tick)
execute if score #ph rdm matches 9 run return run function rlk:boss/raiden/end/tick
execute if score #wt rdm matches 1.. run scoreboard players remove #wt rdm 1
function rlk:boss/raiden/p3/tick
# 빈손에 닿은 마지막 한 칼: 이 틱에 첫 리그로 바뀌었다
execute if score #ph rdm matches 9 run return run function rlk:boss/raiden/rig/tick
# 순간이동하는 동안에는 몸이 지금 있는 자리에서: 부른 자리는 옮기기 전의 것이라, 옮긴 틱에 조금이라도 돌면 리그만 옛 자리로 돌아가 거기 남는다
# 박자가 멎어 있는 틱에는 리그도 선다
execute if score #wt rdm matches 1..5 run return run scoreboard players set #mbQk mb 3
execute if score #bk rdm matches 1.. at @s run function rlk:boss/raiden/rig3/tick
execute unless score #bk rdm matches 1.. run function rlk:boss/raiden/rig3/tick
execute if score #pat rdm matches 1.. run scoreboard players set #mbQk mb 1
execute if score #bk rdm matches 1.. if score #mbQk mb matches 1 run scoreboard players set #mbQk mb 2
execute if score #wt rdm matches 6 run scoreboard players set #mbQk mb 2
