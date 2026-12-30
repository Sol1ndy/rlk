# 스킬에 맞았다(@s = 몸): 북의 마디가 아닌 패턴이나 쉬는 동안이면 끊기고 휘청인다(넘어지지는 않는다). 북의 마디는 그대로 이어지고, 빈틈과 휘청이는 동안에는 그것이 끝까지 간다
scoreboard players set #skc rdm 0
execute unless score #ph rdm matches 4 run return 0
execute if score #pat rdm matches 11..15 run return 0
execute if score #opn rdm matches 1.. run return 0
execute if score #stg rdm matches 1.. if score #ok rdm matches 59 run return 0
execute if score #pat rdm matches 1.. at @s run function rlk:player/sk/fx/cancel
function rlk:boss/raiden/p2/halt
scoreboard players set #rec rdm 32
scoreboard players set #stg rdm 32
scoreboard players set #ok rdm 59
scoreboard players set #ot rdm 0
function rlk:boss/raiden/rig2/play/p2_reel
execute at @s run function rlk:boss/raiden/fx/snd/p2/reel
