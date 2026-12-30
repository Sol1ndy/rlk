# 검기에 눌려 발이 무겁다(player/def/slow): 걸어서 검기의 폭을 벗어나 버리면 둘이 함께 가르지 못한다. 닷지는 그대로 나간다
scoreboard players set #gdA view 1
scoreboard players operation #rootT view = #now cb
scoreboard players add #rootT view 2
