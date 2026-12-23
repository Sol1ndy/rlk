# 버스트 스킬 #qb(1 ~ 4)의 소모량 → #cst (player/sk/in/pre · ask_b · try_b)
scoreboard players operation #cst sk = #cb1 sk
execute if score #qb sk matches 2 run scoreboard players operation #cst sk = #cb2 sk
execute if score #qb sk matches 3 run scoreboard players operation #cst sk = #cb3 sk
execute if score #qb sk matches 4 run scoreboard players operation #cst sk = #cb4 sk
