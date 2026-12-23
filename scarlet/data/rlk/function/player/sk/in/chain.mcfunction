# 추가타 (@s = 플레이어; player/sk/input, 유예 #gr 가 열려 있고 같은 명령이 한 번 더 온(#fq) 매 틱): 나갈 수 있는 첫 틱에 나간다
execute if score #rq sk matches 1..4 run return 0
execute if score #rq sk matches 11..14 run return 0
execute unless function rlk:player/sk/can run return 0
scoreboard players operation #id sk = #n0 sk
scoreboard players set #st sk 1
function rlk:player/sk/begin
