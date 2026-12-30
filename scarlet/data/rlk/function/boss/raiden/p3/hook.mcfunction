# 3페이즈의 한 틱(@s = 몸, tick)
execute if score #ph rdm matches 9 run return run function rlk:boss/raiden/end/scene
execute if score #ph rdm matches 8 run return run function rlk:boss/raiden/seal/scene
function rlk:boss/raiden/p3/tick
execute if score #ph rdm matches 6..7 if score #sld rdm matches 1 run function rlk:boss/raiden/ally/with
execute if score #ph rdm matches 7 run function rlk:boss/raiden/clock/stay
# 순간이동하는 동안에는 몸이 지금 있는 자리에서: 부른 자리는 옮기기 전의 것이라, 옮긴 틱에 조금이라도 돌면 리그만 옛 자리로 돌아가 거기 남는다
execute if score #bk rdm matches 1.. at @s run function rlk:boss/raiden/rig3/tick
execute unless score #bk rdm matches 1.. run function rlk:boss/raiden/rig3/tick
execute if score #pat rdm matches 1.. run scoreboard players set #mbQk mb 1
execute if score #bk rdm matches 1.. if score #mbQk mb matches 1 run scoreboard players set #mbQk mb 2
