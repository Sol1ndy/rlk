# 스킬이 풀린 뒤 유예가 남아 있을 때의 명령 (player/sk/input): 같은 스킬이면 추가타, 다르면 그 스킬(in/ask)
execute unless score #q sk = #n0 sk run return 0
scoreboard players set #fq sk 1
scoreboard players set #q sk 0
