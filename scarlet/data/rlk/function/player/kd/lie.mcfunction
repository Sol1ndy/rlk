# 누워 있는 매 틱 (@s = 플레이어): 누운 지 #kdUp 틱부터 스페이스바 = 빠르게 일어나기(그 전에 누른 것도: player/kd/fall), #kdLie 틱이 지나면 천천히
execute if score #kdB sk matches 1.. run scoreboard players remove #kdB sk 1
execute if score #kS view matches 1 run scoreboard players set #kdB sk 10
execute if score #kdT sk >= #kdUp sk if score #kdB sk matches 1.. run return run function rlk:player/kd/kip
execute if score #kdT sk >= #kdLie sk run function rlk:player/kd/slow
