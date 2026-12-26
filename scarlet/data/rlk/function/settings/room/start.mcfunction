# 스킨 설정을 눌렀다 (@s = 플레이어, at @s; settings/click): 흰 방으로 간다(settings/room/in). 갈 수 없는 때에는 설정을 다시 띄운다
execute if score @s dthP matches 1.. run return 0
function rlk:settings/may
execute unless score #wdMay tmp matches 1 run return run function rlk:settings/open
scoreboard players set #wdM tmp 1
function rlk:settings/room/in
