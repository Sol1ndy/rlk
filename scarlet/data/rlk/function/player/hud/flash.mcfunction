# 발동 섬광이 바뀜
scoreboard players operation #hFl sk = #fl sk
scoreboard players set #hS sk 1
execute if score #fl sk matches 0 run return run data modify storage rlk:hud v.extra[17].text set value ""
scoreboard players operation #n sk = #fl sk
scoreboard players operation #n sk %= #10 tmp
execute store result storage rlk:hud a.k int 1 run scoreboard players get #n sk
scoreboard players operation #fl sk /= #10 tmp
scoreboard players remove #fl sk 1
execute store result storage rlk:hud a.n int 1 run scoreboard players get #fl sk
function rlk:player/hud/flash_set with storage rlk:hud a
