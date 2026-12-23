# 스킬이 돌지 않을 때의 요청 (@s = 플레이어; player/sk/input). 숫자가 있으면 그 스킬, 없으면 준비 자세(기억하는 요청 5)
scoreboard players operation #rq sk = #q sk
scoreboard players operation #rqT sk = #inBf sk
execute if score #q sk matches 1..4 run scoreboard players set #rdy sk 0
scoreboard players set #imp sk 0
# 유예가 남아 있어도 다른 스킬을 고른 것이다
scoreboard players set #gr sk 0
scoreboard players set #fq sk 0
