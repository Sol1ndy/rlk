# HP 네모 수가 바뀜(#n sk). 4분의 1 아래면 붉게
scoreboard players operation #hHp sk = #n sk
scoreboard players set #hS sk 1
execute store result storage rlk:hud a.n int 1 run scoreboard players get #n sk
function rlk:player/hud/hp_set with storage rlk:hud a
execute if score #n sk matches 31.. run data modify storage rlk:hud v.extra[9].color set value "#FEFF00"
execute if score #n sk matches ..30 run data modify storage rlk:hud v.extra[9].color set value "#FEFF01"
