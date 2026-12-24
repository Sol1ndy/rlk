# 숫자를 먼저 누르고 네 틱 안에 버스트 키를 누른 것도 버스트 스킬이다 (@s = 플레이어; player/def/input 이 버스트 키를 누른 틱에 · in/tap). 에너지가 모자라면 게이지만 깜빡인다(in/ask_b).
# 우클릭과 함께 쓴 숫자는 남아 있지 않다(in/used 가 #nT 를 넘긴다)
execute if score #nT sk matches 4.. if score #lay sk matches -1..1 if score #ix sk matches 8..9 run function rlk:player/sk/in/pre_n
execute unless score #nT sk matches ..3 run return 0
scoreboard players operation #qb sk = #nL sk
execute if score #qb sk matches 1..4 run function rlk:player/sk/in/ask_b
