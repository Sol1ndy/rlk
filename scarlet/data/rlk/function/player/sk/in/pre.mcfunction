# 숫자를 먼저 누르고 네 틱 안에 Shift 를 누른 것도 버스트 스킬이다 (@s = 플레이어; player/def/input, 닷지 키를 누른 틱). 1 을 돌려주면 그 누름은 닷지가 아니다.
# 에너지가 모자라면 게이지만 깜빡이고 닷지는 그대로 한다. 우클릭과 함께 쓴 숫자는 남아 있지 않다(in/used 가 #nT 를 넘긴다)
execute if score #nT sk matches 4.. if score #lay sk matches -1..1 if score #ix sk matches 8..9 run function rlk:player/sk/in/pre_n
execute unless score #nT sk matches ..3 run return fail
scoreboard players operation #qb sk = #nL sk
execute unless score #qb sk matches 1..4 run return fail
function rlk:player/sk/in/cost_b
execute if score #bu sk < #cst sk run scoreboard players set #nT sk 999
execute if score #bu sk < #cst sk run function rlk:player/sk/in/deny_b
execute if score #bu sk < #cst sk run return fail
function rlk:player/sk/in/ask_b
scoreboard players set @s spkP 1
return 1
