# 문 앞에서 SPACE 를 기다리는 상태로 (@s = 플레이어; flow/door/back · flow/test/story): 단계 5, 이야기 6. 자리는 부른 쪽이 옮긴다
execute if score #stOn st matches 1 run function rlk:story/stop
execute if score #opP fl matches 1.. run function rlk:flow/op/black/off
execute if score #opF fl matches 1 run function rlk:flow/op/plane_off
scoreboard players set #flBs fl 0
scoreboard players set #flSt fl 5
scoreboard players set #flSy fl 6
scoreboard players set #flW fl 0
function rlk:flow/gate/set {n:5,v:1}
function rlk:flow/door/cp
scoreboard players operation @s curHealth = @s maxHealth
