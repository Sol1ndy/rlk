# 처음의 차례에서 다음 것. 그 사이 패턴이 방금 쓴 것이면(살아남은 북 앞에 골랐는데 거기서 북이 찢어졌다) 다른 것을 고른다
scoreboard players set #fs rdm 1
execute if score #fo rdm matches 0 run scoreboard players set #nx rdm 16
execute if score #fo rdm matches 1 run scoreboard players set #nx rdm 11
execute if score #fo rdm matches 2 run scoreboard players set #nx rdm 21
execute if score #fo rdm matches 3 run scoreboard players set #nx rdm 12
execute if score #fo rdm matches 4 run scoreboard players set #nx rdm 17
execute if score #fo rdm matches 5 run scoreboard players set #nx rdm 13
execute if score #fo rdm matches 6 run scoreboard players set #nx rdm 20
execute if score #fo rdm matches 7 run scoreboard players set #nx rdm 14
execute if score #fo rdm matches 8 run scoreboard players set #nx rdm 18
execute if score #fo rdm matches 9 run scoreboard players set #nx rdm 15
execute if score #nx rdm = #lf rdm run function rlk:boss/raiden/ai2/weigh
