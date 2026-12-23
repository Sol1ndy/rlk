# 추가타 (@s = 플레이어; player/sk/input, 유예 #gr 가 남은 매 틱): 우클릭을 새로 눌렀거나(#fq) 아직 누르고 있으면(고른 칸이 그 스킬일 때) 나간다
execute if score #rq sk matches 1..4 run return 0
execute if score #fq sk matches 0 if score #slot sk matches 1.. unless score #slot sk = #n0 sk run return 0
execute if score #fq sk matches 0 unless score #rcG sk matches 2.. run return 0
execute unless function rlk:player/sk/can run return 0
scoreboard players operation #id sk = #n0 sk
scoreboard players set #st sk 1
scoreboard players set #imp sk 0
function rlk:player/sk/begin
