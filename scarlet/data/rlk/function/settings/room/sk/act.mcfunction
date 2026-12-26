# 포인터 · 누르기 · 쪽 넘기기 (@s = 플레이어; settings/room/p2, 화면이 걷히기 시작하는 틱부터 매 틱)
function rlk:player/ptr/tick
function rlk:settings/room/sk/zone
execute if score #wdCk tmp matches 1.. run function rlk:settings/room/sk/press
execute unless score @s dthP matches 6 run return 0
# 앞 쪽의 글과 표지가 네 틱에 걸쳐 지금 쪽의 것으로 바뀐다
execute if score #wkX tmp matches ..6 run scoreboard players add #wkX tmp 2
execute if score #wkX tmp matches 8.. run scoreboard players set #wkX tmp 7
# 포인터는 누를 것 위에서 켜진다
scoreboard players set #ptOn tmp 0
execute if score #wdHz tmp matches 1.. run scoreboard players set #ptOn tmp 1
function rlk:player/ptr/show
