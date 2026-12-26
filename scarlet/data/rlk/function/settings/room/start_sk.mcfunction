# 스킬 설명을 눌렀다 (@s = 플레이어, at @s; settings/click · rlk:skills): 스킨 설정과 같은 길로 흰 방에 간다(settings/room/in). 갈 수 없는 때(settings/may)에는 아무것도 열지 않고
# 작고 둔한 소리로만 답한다. 방 안에서 부르면 나간다
execute if score @s dthP matches 6 run return run function rlk:settings/room/back
execute if score @s dthP matches 5.. run return 0
scoreboard players set #wdMay tmp 0
execute unless score @s dthP matches 1.. run function rlk:settings/may
execute unless score #wdMay tmp matches 1 run return run playsound minecraft:block.note_block.basedrum master @s ~ ~ ~ 0.3 0.7
scoreboard players set #wdM tmp 2
function rlk:settings/room/in
