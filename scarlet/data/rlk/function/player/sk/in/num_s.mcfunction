# Shift 를 누르고 있는 동안(우클릭은 그 뒤에 누르지 않음) 칸이 바뀐 틱 → 숫자 #new (@s = 플레이어; player/sk/in/moved)
# 우클릭의 칸((가) 9번 · (나) 1번)으로 신호와 함께 왔으면 우클릭을 새로 누른 것이다
execute if score #ix sk matches 9 if score #sig sk matches 1 if score #lay sk matches ..1 run return run scoreboard players set #prs sk 1
execute if score #ix sk matches 1 if score #sig sk matches 1 if score #lay sk matches -1.. run return run scoreboard players set #prs sk 1
execute if score #ix sk matches 3..4 run return run scoreboard players operation #new sk = #ix sk
# 1번 칸: (나)면 우클릭의 칸(신호가 한 틱 늦게 올 수 있다), 아니면 숫자 1
execute if score #ix sk matches 1 if score #lay sk matches ..1 run scoreboard players set #new sk 1
# 9번 칸: (나)면 숫자 1, (가)면 우클릭의 칸. 모르면 좌클릭이 옮긴 것이 아닐 때 숫자 1 이고 (나)임을 안다
execute if score #ix sk matches 9 if score #lay sk matches ..-2 run scoreboard players add #lay sk 1
execute if score #ix sk matches 9 if score #lay sk matches 2.. run scoreboard players set #new sk 1
execute if score #ix sk matches 9 if score #lay sk matches -1..1 if score #lcN sk matches 0 run return run function rlk:player/sk/in/num_n
# 8번 칸: (나)면 숫자 2, (가)면 Shift 의 칸. 모르면 Shift 를 누른 지 세 틱이 지나서 온 것만 숫자 2 이고 (나)임을 안다
execute if score #ix sk matches 8 if score #lay sk matches 2.. run scoreboard players set #new sk 2
execute if score #ix sk matches 8 if score #lay sk matches -1..1 if score #sT sk matches 3.. run function rlk:player/sk/in/num_n
# 그보다 이른 8번 칸(#s8): 1 = 누른 지 한두 틱째, (가)의 Shift 로 보인다 · 2 = 누른 바로 그 틱, (나)의 숫자 2 를 조금 먼저 누른 것일 수도 있다
execute if score #ix sk matches 8 if score #sT sk matches 1..2 run scoreboard players set #s8 sk 1
execute if score #ix sk matches 8 if score #sT sk matches 0 run scoreboard players set #s8 sk 2
execute if score #ix sk matches 2 run function rlk:player/sk/in/num_2
