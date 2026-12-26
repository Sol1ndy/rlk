# 돌아가는 중 (@s = 플레이어, at @s; 매 틱). 다 하얘지고(12틱) 돌아갈 자리의 청크(settings/room/enter 가 고정해 두었다)가 읽혀 있으면 돌아간다. 아니면 하얀 화면을 붙들고 기다린다(길어야 3초)
scoreboard players set @s vBig 3
execute unless score @s hudHold matches 2.. run scoreboard players set @s hudHold 2
execute in minecraft:overworld positioned 120.5 195 3.5 if entity @s[distance=..2.5] run function rlk:settings/room/seat
function rlk:player/ptr/tick
function rlk:player/ptr/show
execute if score #wdM tmp matches 2 run function rlk:settings/room/sk/after
scoreboard players set #wdOk tmp 1
execute if score @s dthT matches 12..71 if data storage rlk:skin ret.x run function rlk:settings/room/wait with storage rlk:skin ret
execute if score @s dthT matches 12.. if score #wdOk tmp matches 1 run return run function rlk:settings/room/finish
scoreboard players add @s dthT 1
