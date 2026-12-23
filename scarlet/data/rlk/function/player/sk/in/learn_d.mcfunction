# 우클릭의 신호 없이 1번 칸으로 왔다(player/sk/input, 두 틱 뒤): 숫자 1 이다. (나)로 알던 것을 줄인다
execute if score #lay sk matches 4.. run return run scoreboard players remove #lay sk 3
execute if score #lay sk matches 1..3 run scoreboard players set #lay sk 0
