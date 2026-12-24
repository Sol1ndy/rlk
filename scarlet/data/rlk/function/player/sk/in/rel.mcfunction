# 버스트 키를 막 뗀 뒤의 숫자 (player/sk/input): 버스트 에너지가 넉넉하면 버스트 스킬이고, 모자라면 보통의 숫자다(버스트 쪽 안내를 보다가 떼고 바로 누른 「숫자 + 우클릭」)
scoreboard players operation #qb sk = #new sk
function rlk:player/sk/in/cost_b
execute if score #bu sk < #cst sk run scoreboard players set #qb sk 0
