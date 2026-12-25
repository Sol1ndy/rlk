# 포인터 · 누르기 · 돌리기 · 넘기기 (@s = 플레이어; settings/room/p2, 화면이 걷히기 시작하는 틱부터 매 틱)
scoreboard players operation #wdP0 tmp = #ptPit tmp
function rlk:player/ptr/tick
function rlk:settings/room/zone
execute if score #wdCk tmp matches 1.. run function rlk:settings/room/press
execute unless score @s dthP matches 6 run return 0
execute if score #wdSl tmp matches 0 run function rlk:settings/room/turn
execute if score #wdSl tmp matches 1.. run function rlk:settings/room/slide
function rlk:settings/room/say
# 포인터는 누를 것 위에서, 그리고 스킨을 잡고 있는 동안 켜진다
scoreboard players set #ptOn tmp 0
execute if score #wdHz tmp matches 1..4 run scoreboard players set #ptOn tmp 1
execute if score #wdG tmp matches 1 run scoreboard players set #ptOn tmp 1
function rlk:player/ptr/show
