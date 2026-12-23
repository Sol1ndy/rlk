# 숫자부터 누르는 (나)임을 알아낸다 (player/sk/in/moved): 앞의 칸이 #inAf 틱 안에 저절로(누른 키의 신호 없이) 고른 것이었으면 그 칸의 숫자(9번 = 1, 8번 = 2)를 누른 것으로 되살린다
scoreboard players operation #tmD sk = #gtm sk
scoreboard players operation #tmD sk -= #tmB sk
execute unless score #tmD sk matches 1.. run return 0
execute if score #tmD sk > #inAf sk run return 0
scoreboard players set #lay sk 2
execute if score #ixP sk matches 9 run scoreboard players set #nL sk 1
execute if score #ixP sk matches 8 run scoreboard players set #nL sk 2
scoreboard players operation #nT sk = #tmD sk
