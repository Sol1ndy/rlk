# 새로 찬 칸의 반짝임: 마지막 두 틱은 어둡게, 끝나면 지움
scoreboard players remove #hGl sk 1
execute if score #hGl sk matches 2 run data modify storage rlk:hud v.extra[10].color set value "#FE9600"
execute if score #hGl sk matches 0 run data modify storage rlk:hud v.extra[10].text set value ""
execute if score #hGl sk matches 0..2 run scoreboard players set #hS sk 1
