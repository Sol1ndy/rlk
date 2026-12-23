# 닷지 키(왼쪽 Shift)를 새로 누른 틱 (player/sk/input). #sS = 누른 뒤에 칸이 바뀌었거나 이 누름을 이미 버스트로 썼다(in/pre) · #s8 = 이 누름에서 8번 칸이 왔다(in/num_s)
scoreboard players set #sT sk 0
scoreboard players set #md sk 2
scoreboard players set #sS sk 0
scoreboard players set #s8 sk 0
execute if score #rq sk matches 11..14 run scoreboard players set #sS sk 1
