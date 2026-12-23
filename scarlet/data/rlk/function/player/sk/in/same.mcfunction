# Shift 와 같은 순간에 누른 숫자: 고른 칸이 그 숫자다 (player/sk/in/still)
execute if score #ix sk matches 3..4 run return run scoreboard players operation #qb sk = #ix sk
execute unless score #lay sk matches 2.. run return 0
execute if score #ix sk matches 9 run scoreboard players set #qb sk 1
execute if score #ix sk matches 8 run scoreboard players set #qb sk 2
