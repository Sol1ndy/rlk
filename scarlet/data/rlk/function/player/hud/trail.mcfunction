# 잃은 체력의 끝(#tr sk)이 바뀜: 붉은 네모와 빈칸
scoreboard players operation #hTr sk = #tr sk
scoreboard players set #hS sk 1
execute store result storage rlk:hud a.n int 1 run scoreboard players get #tr sk
function rlk:player/hud/trail_set with storage rlk:hud a
execute if score #tr sk <= #n sk run data modify storage rlk:hud v.extra[8].text set value ""
