# 흰 방 (@s = 플레이어, at @s; 매 틱). 자리를 벗어났으면(밖에서 옮김) 옮겨진 곳에서 끝낸다
execute in minecraft:overworld positioned 120.5 195 3.5 unless entity @s[distance=..2.5] run return run function rlk:settings/room/finish
gamemode adventure @s[gamemode=!adventure]
function rlk:settings/room/seat
execute unless score @s hudHold matches 2.. run scoreboard players set @s hudHold 2
# 6틱에 하얀 화면이 걷히기 시작해(12틱에 걸쳐) 18틱에 다 걷힌다
execute if score @s dthT matches ..17 run scoreboard players set @s vBig 3
execute if score @s dthT matches 6 run title @s times 0 0 12
# 놓인 것이 없어졌으면(밖에서 지움) 다시 놓는다
execute unless entity @e[type=minecraft:item_display,tag=rlk_wd_bg,limit=1] run function rlk:settings/room/ui_draw
execute unless entity @e[type=minecraft:text_display,tag=rlk_ptr,limit=1] run function rlk:settings/room/ui_draw
# 누르고 있기: 손의 아이템이 틱마다 달라져야 한다(settings/room/hold). 스킬 설명에는 잡고 돌릴 것이 없다: 누른 것 하나하나만 읽는다
execute unless score #wdM tmp matches 2 if score #wdFb tmp matches 0 run function rlk:settings/room/beat
execute unless score #wdM tmp matches 2 if score #wdFb tmp matches 1 run function rlk:settings/room/fb
execute unless score #wdM tmp matches 2 run function rlk:settings/room/hold
execute if score #wdM tmp matches 2 run function rlk:settings/room/sk/click
# 다 걷히기 전에 누른 것은 버린다
execute if score @s dthT matches ..11 run scoreboard players set #wdCk tmp 0
execute if score @s dthT matches 6.. unless score #wdM tmp matches 2 run function rlk:settings/room/act
execute if score @s dthT matches 6.. if score #wdM tmp matches 2 run function rlk:settings/room/sk/act
execute if score #wdM tmp matches 2 run function rlk:settings/room/sk/after
execute if score @s dthP matches 6 if score @s dthT matches ..99999 run scoreboard players add @s dthT 1
