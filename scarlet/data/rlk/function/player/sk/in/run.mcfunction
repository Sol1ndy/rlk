# 스킬이 도는 중의 입력 (@s = 플레이어; player/sk/input)
# 우클릭만으로 나간 스킬은 처음 몇 틱 안에 온 숫자로 바꾼다. 에너지는 이미 냈다
execute if score #q sk matches 1..4 unless score #q sk = #id sk if score #imp sk matches 1 if score #st sk matches 0 if score #t sk <= #inSw sk run return run function rlk:player/sk/in/swap
# 그냥 우클릭: 고른 칸이 도는 스킬과 다르면 그 스킬
execute if score #q sk matches 5 if score #slot sk matches 1.. run scoreboard players operation #q sk = #slot sk
execute if score #q sk = #id sk run scoreboard players set #q sk 5
# 추가타가 있는 스킬(1 · 2 · 4)의 본 동작: 추가타를 기억한다. 스킬을 부른 그 우클릭(처음 두 틱)은 아니다
execute if score #q sk matches 5 if score #st sk matches 0 unless score #id sk matches 3 run return run execute if score #t sk matches 3.. run function rlk:player/sk/in/fq
# 그 밖: 풀리는 틱에 나가게 기억한다. 우클릭을 누른 채 고른 스킬은 누르고 있는 동안 잊지 않는다
execute if score #q sk matches 1.. run scoreboard players operation #rq sk = #q sk
execute if score #q sk matches 1.. run scoreboard players operation #rqT sk = #inBf sk
execute if score #rq sk matches 1..4 if score #rcG sk matches 2.. run scoreboard players operation #rqT sk = #inBf sk
