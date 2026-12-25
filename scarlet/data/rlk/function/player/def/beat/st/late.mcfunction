# 느린 화면의 세계 틱(0 · 4 · 8 · 10 · 12)의 맨 끝: 다음 세계 틱까지의 실제 틱 수 #btF cb(4 4 2 2 1)와 그다음 세계 틱의 걸음에 걸릴
# 실제 틱 수 #btG cb(4 2 2 1 1). 12틱에는 다 되돌린다
execute unless score #btK cb matches 2 run return 0
scoreboard players set #btF cb 4
scoreboard players set #btG cb 4
execute if score #btA cb matches 4 run scoreboard players set #btG cb 2
execute if score #btA cb matches 8.. run scoreboard players set #btF cb 2
execute if score #btA cb matches 8.. run scoreboard players set #btG cb 2
execute if score #btA cb matches 10.. run scoreboard players set #btG cb 1
execute if score #btA cb matches 12.. run return run function rlk:player/def/beat/st/off
function rlk:player/def/beat/st/pass
