# 난이도의 줄을 채팅에 (@s = 플레이어, at @s; flow/op/ask): 20틱 뒤, 고를 때까지 10초마다(채팅은 10초쯤 뒤 흐려진다). 눌림은 settings/click 이 받는다(#opLv opt 1).
# 고르는 동안 첫 장면의 땅(일심정토)을 읽혀 둔다: 고른 뒤의 검은 화면이 짧다
execute if score #opT fl matches 220.. run scoreboard players set #opT fl 20
execute unless score #opT fl matches 20 run return 0
scoreboard players set @s rlkSet 0
scoreboard players enable @s rlkSet
function rlk:settings/hush
function rlk:settings/may
function rlk:settings/lv
function rlk:flow/op/plane_on
