# 고른 칸(#slot sk: 핫바 1~4 = 1~4, 그 밖 = 0)의 밝은 테
scoreboard players operation #hSl sk = #slot sk
scoreboard players set #hS sk 1
execute store result storage rlk:hud a.n int 1 run scoreboard players get #slot sk
function rlk:player/hud/sel_set with storage rlk:hud a
