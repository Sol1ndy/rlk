# (가)의 모양을 보았다: 우클릭이 9번 칸으로 옮기고 곧 숫자가 1 ~ 4번 칸으로 (player/sk/in/moved). 모르던 것이면 (가)로, (나)로 알던 것이면 모름 쪽으로
execute if score #lay sk matches ..0 run return run scoreboard players set #lay sk -3
execute if score #lay sk matches 1..3 run return run scoreboard players set #lay sk 0
scoreboard players remove #lay sk 4
