# 흰 방에서 나간다 (@s = 플레이어; settings/room/press · sk/press(×) · pick · settings/open · start_sk(방 안에서 rlk:settings · rlk:skills)): 화면이 하얘지고(10틱) 그 아래에서 돌아간다(settings/room/finish)
execute unless score @s dthP matches 6 run return 0
# 이 세계에서 스킨을 골랐다: 이야기의 처음(flow/op/ask)이 다시 묻지 않는다
execute unless score #wdM tmp matches 2 run scoreboard players set #opSk opt 1
scoreboard players set @s dthP 7
scoreboard players set @s dthT 1
scoreboard players set #wdCk tmp 0
scoreboard players set #wdG tmp 0
scoreboard players set #ptOn tmp 0
function rlk:player/ptr/show
function rlk:settings/room/white {in:10,stay:40,out:0}
execute unless score #k347 snd matches 1 run function rlk:snd/f412
scoreboard players set @s vBig 3
