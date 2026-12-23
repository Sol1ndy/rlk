# 먼저 누르고 우클릭을 기다리는 숫자(#slot sk: 1~4, 0 = 없음)의 밝은 테
scoreboard players operation #hSl sk = #slot sk
scoreboard players set #hS sk 1
execute store result storage rlk:hud a.n int 1 run scoreboard players get #slot sk
function rlk:player/hud/sel_set with storage rlk:hud a
