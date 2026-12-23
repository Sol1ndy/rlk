# Shift 를 누른 채 9 · 8번 칸으로 옮긴 키는 (나)의 숫자 1 · 2 다 (player/sk/in/num_s)
scoreboard players set #lay sk 2
scoreboard players set #new sk 1
execute if score #ix sk matches 8 run scoreboard players set #new sk 2
