# 유예 고리가 바뀜
scoreboard players operation #hAr sk = #ar sk
scoreboard players set #hS sk 1
execute if score #ar sk matches 0 run return run data modify storage rlk:hud v.extra[19].text set value ""
scoreboard players operation #n sk = #ar sk
scoreboard players operation #n sk %= #10 tmp
execute store result storage rlk:hud a.k int 1 run scoreboard players get #n sk
scoreboard players operation #ar sk /= #10 tmp
scoreboard players remove #ar sk 1
execute store result storage rlk:hud a.n int 1 run scoreboard players get #ar sk
function rlk:player/hud/arc_set with storage rlk:hud a
