# 켠다: 나타난다. 누른 채로 들어왔으면 놓았다가 다시 눌러야 한다(#spA 0)
execute unless data storage rlk:skip hex run function rlk:view/skip/load
scoreboard players set #spS sk 1
scoreboard players set #spT sk 0
scoreboard players set #spC sk 0
scoreboard players set #spA sk 0
scoreboard players set #spB sk 96
function rlk:view/skip/paint
bossbar set rlk:skip players @a[tag=player]
bossbar set rlk:skip visible true
