# 기억한 요청 #rq (@s = 플레이어; player/sk/input): 나갈 수 있으면 지금 나간다. 아니면 #rqT 틱 동안 기다린다(공중에서는 줄지 않는다: 땅에 닿는 틱에 나간다)
execute if score #id sk matches 1.. run return run function rlk:player/sk/in/wait
execute unless function rlk:player/sk/can run return run function rlk:player/sk/in/wait
scoreboard players operation #go sk = #rq sk
scoreboard players set #rq sk 0
# 에너지가 모자라면 아무것도 나가지 않는다
execute if score #be sk < #cost sk run return run function rlk:player/sk/in/deny
execute if score #go sk matches 5 run return run function rlk:player/sk/in/stance
scoreboard players operation #be sk -= #cost sk
scoreboard players operation #id sk = #go sk
scoreboard players set #st sk 0
function rlk:player/sk/begin
