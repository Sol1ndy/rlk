# 들어가는 중 (@s = 플레이어, at @s; 매 틱). 화면이 다 하얘지면(12틱) 방으로. 그때까지 아바타와 시점은 그대로다(player/death/view)
scoreboard players set @s vBig 3
execute if score @s dthT matches 12.. run return run function rlk:settings/room/enter
scoreboard players add @s dthT 1
