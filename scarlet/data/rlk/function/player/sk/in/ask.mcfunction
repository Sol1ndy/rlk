# 스킬이 돌지 않을 때의 명령 (@s = 플레이어; player/sk/input): 그 스킬을 요청한다
scoreboard players operation #rq sk = #q sk
scoreboard players operation #rqT sk = #inBf sk
scoreboard players set #rdy sk 0
# 유예가 남아 있어도 다른 스킬을 고른 것이다
scoreboard players set #gr sk 0
scoreboard players set #fq sk 0
