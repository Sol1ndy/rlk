# 수업의 한 틱 (@s = 살아 있는 플레이어, at @s; flow/tick, 표에 줄이 하나라도 있고 이야기 4). 자리 #lsP: 0 길 · 1 ~ 4 싸우는 공터. 자리가 바뀌면 하던 수업은 버리고 그 자리의 첫 수업으로
# #lsN 지금 수업(0 없음) · #lsD 익힌 마지막 수업 · #lsT 줄을 띄운 뒤의 틱
scoreboard players set #lsQ fl 0
execute if score #flZs fl matches 1 run scoreboard players operation #lsQ fl = #flSt fl
execute unless score #lsQ fl = #lsP fl run function rlk:flow/ls/place
execute if score #lsN fl matches 1.. run function rlk:flow/ls/watch
