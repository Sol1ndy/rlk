# 스킬이 풀린 뒤 유예가 남아 있을 때의 우클릭 (player/sk/input): 고른 칸이 그 스킬이면(또는 스킬이 없는 칸이면) 추가타, 다르면 고른 스킬
execute if score #q sk matches 5 if score #slot sk matches 1.. run scoreboard players operation #q sk = #slot sk
execute if score #q sk = #n0 sk run scoreboard players set #q sk 5
execute if score #q sk matches 5 run scoreboard players set #fq sk 1
execute if score #q sk matches 5 run scoreboard players set #q sk 0
