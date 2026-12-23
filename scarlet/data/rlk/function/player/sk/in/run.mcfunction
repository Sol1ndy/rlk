# 스킬이 도는 중의 입력 (@s = 플레이어; player/sk/input, 매 틱)
# 추가타가 있는 스킬(1 · 2 · 4)의 본 동작에 같은 명령을 한 번 더: 추가타를 기억한다
execute if score #q sk = #id sk if score #st sk matches 0 unless score #id sk matches 3 run return run function rlk:player/sk/in/fq
# 그 밖의 명령: 풀리는 틱에 나가게 기억한다. 먼저 기억한 추가타는 버린다
execute if score #q sk matches 1.. run scoreboard players operation #rq sk = #q sk
execute if score #q sk matches 1.. run scoreboard players operation #rqT sk = #inBf sk
execute if score #q sk matches 1.. run scoreboard players set #fq sk 0
# 우클릭을 누르고 있는 동안은 잊지 않는다
execute if score #rq sk matches 1..4 if score #rcG sk matches 2.. run scoreboard players operation #rqT sk = #inBf sk
