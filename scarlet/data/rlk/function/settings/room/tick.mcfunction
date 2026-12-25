# 흰 방 매 틱 (@s = 플레이어, at @s; rlk:tick 이 player/tick 다음에, #wdOn tmp 1.. 일 때만: settings/room/start 가 켜고 clean 이 끈다)
execute unless score @s dthP matches 5.. run return run scoreboard players set #wdOn tmp 0
# /reload(load 가 #wdOn 을 2 로) · 다시 접속(rlkLeave) · 밖에서 되살림(rlk:fix: dead 0): 이어 가지 않고 바로 돌아간다
execute if score #wdOn tmp matches 2.. run return run function rlk:settings/room/finish
execute if score @s rlkLeave matches 1.. run return run function rlk:settings/room/finish
execute if score @s dthP matches 6.. unless score @s dead matches 1 run return run function rlk:settings/room/finish
execute if score @s dthP matches 5 run return run function rlk:settings/room/p1
execute if score @s dthP matches 6 run return run function rlk:settings/room/p2
function rlk:settings/room/p3
