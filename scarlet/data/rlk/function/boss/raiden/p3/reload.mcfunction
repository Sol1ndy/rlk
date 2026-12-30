# /reload 뒤(@s = 몸): 리그를 다시 세우고 하던 것을 쉬는 데부터. 홍련도 다시 세운다
function rlk:boss/raiden/rig3/init
# 장면(j · h)은 스스로 다시 시작한다
execute if score #ph rdm matches 8.. run return 0
execute at @s run function rlk:boss/raiden/rig3/spawn
scoreboard players set #mbNpOwn mb 1
scoreboard players set #lock rdm 0
execute if score #sld rdm matches 1 run function rlk:boss/raiden/ally/spawn
execute if score #ph rdm matches 7 run return run function rlk:boss/raiden/clock/again
function rlk:boss/raiden/p3/pause
execute if score @s grgT matches 1.. run return 0
execute if score #kd rdm matches 1.. run function rlk:boss/raiden/core/kd/end
scoreboard players set #stg rdm 0
scoreboard players set #rdy rdm 0
