# 느린 세계의 세계 틱 바로 다음 실제 틱(1 · 5 · 9 · 11 · 13): st/out 이 고른 먼지를 제자리(0.01칸 옆)로 다시 보낸다. 12틱 뒤의 것은 제 길이도 되돌린다
execute as @e[type=minecraft:item_display,tag=rlk_bt_pf] at @s run tp @s ~ ~0.01 ~
execute if score #btA cb matches 13 as @e[type=minecraft:item_display,tag=rlk_bt_pf] store result entity @s teleport_duration int 1 run scoreboard players get @s btTp
execute if score #btA cb matches 13 run scoreboard players reset * btTp
tag @e[type=minecraft:item_display,tag=rlk_bt_pf] remove rlk_bt_pf
