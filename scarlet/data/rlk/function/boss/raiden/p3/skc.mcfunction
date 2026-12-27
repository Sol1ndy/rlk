# 이 틱에 스킬에 맞았다(@s = 몸, core/skc/hit): 1페이즈처럼 끊거나 넘어뜨린다. 처음의 손들이 떨어지는 동안과 처음 쓰는 오프닝의 검기는 끊기지 않는다. 펴진 손바닥에 들어온 베타 스킬은 그 손을 꺾는다
scoreboard players operation #t5 rdm = #skd rdm
scoreboard players set #skc rdm 0
scoreboard players set #skd rdm 0
execute unless score #ph rdm matches 6 run return 0
execute if score #rdy rdm matches 1.. run return 0
execute if score #pat rdm matches 44 if score #fvn rdm matches ..1 run return 0
execute if score #kd rdm matches 1.. run return run function rlk:boss/raiden/core/kd/again
execute if score #pat rdm matches 37 if score #pt rdm matches 11..25 if score #id sk matches 1..4 run return run function rlk:boss/raiden/p3/bend
execute if score #t5 rdm matches 2.. run return run function rlk:boss/raiden/core/kd/start
execute if score #t5 rdm matches 1 unless score #kdRe rdm matches 1.. run return run function rlk:boss/raiden/core/kd/start
execute if score #opn rdm matches 1.. run return 0
execute if score #id sk matches 8 if score #pat rdm matches 0 if score #stg rdm matches 11..14 run return run function rlk:boss/raiden/core/skc/more
execute if score #pat rdm matches 1.. at @s run function rlk:player/sk/fx/cancel
function rlk:boss/raiden/core/pat/cut
scoreboard players set #nx rdm 0
scoreboard players set #mv rdm -1
execute if score #rec rdm matches ..21 run scoreboard players set #rec rdm 22
scoreboard players set #stg rdm 14
scoreboard players set #ok rdm 97
scoreboard players set #ot rdm 0
function rlk:boss/raiden/rig3/play/p3_stagger
