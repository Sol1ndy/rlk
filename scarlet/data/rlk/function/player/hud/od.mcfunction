# 오버 드라이브의 줄이 바뀜(#ob sk: 40걸음, 0 = 없음)
scoreboard players operation #hOb sk = #ob sk
scoreboard players set #hS sk 1
data modify storage rlk:hud v.extra[23].text set value ""
execute if score #ob sk matches 1.. run data modify storage rlk:hud v.extra[23].text set from storage rlk:hud def.od.e
execute store result storage rlk:hud a.n int 1 run scoreboard players get #ob sk
function rlk:player/hud/od_set with storage rlk:hud a
