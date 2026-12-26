# 채팅의 글을 눌렀다 (@s = 플레이어, at @s; rlk:tick 의 한 줄이 rlkSet 1.. 일 때만): 10 스킨 설정, 20 스킬 설명, 1 ~ 5 쉬움 · 보통 · 어려움 · 극한 · 간고등어
scoreboard players operation #set tmp = @s rlkSet
scoreboard players set @s rlkSet 0
scoreboard players enable @s rlkSet
# 흰 방에서는 두 줄이 보이지 않아도 자리는 눌린다(채팅창이 열려 있다): 듣지 않는다
execute if score @s dthP matches 5.. run return 0
function rlk:settings/hush
execute if score #set tmp matches 10 run return run function rlk:settings/room/start
execute if score #set tmp matches 20 run return run function rlk:settings/room/start_sk
execute unless score #set tmp matches 1..5 run return 0
# 이 세계에서 난이도를 골랐다: 이야기의 처음(flow/op/ask)이 다시 묻지 않는다
scoreboard players set #opLv opt 1
scoreboard players set #opW fl 0
execute if score #set tmp matches 1 run function rlk:diff/set {n:0}
execute if score #set tmp matches 2 run function rlk:diff/set {n:1}
execute if score #set tmp matches 3 run function rlk:diff/set {n:2}
execute if score #set tmp matches 4 run function rlk:diff/set {n:3}
execute if score #set tmp matches 5 run function rlk:diff/set {n:4}
execute unless score #k16 snd matches 1 run function rlk:snd/f413
function rlk:settings/may
# 이야기의 처음(flow/op/ask)에서 고르는 중이면, 첫 장면의 검은 화면이 이미 시작된 뒤에 다시 누른 것도: 장면 a 에서 셰이더가 지우는 색으로(settings/lv)
execute if score #flSy fl matches 1..2 run scoreboard players set #wdMay tmp 1
function rlk:settings/lv
# 그 검은 화면 아래에서 이미 옮긴 뒤라면(flow/op/black/move 가 글을 이미 밀어 올렸다) 이 줄도 포인터에서 밀어 올린다
execute if score #flSy fl matches 1 if score #opP fl matches 3.. run tellraw @s {text:" \n \n "}
execute if score #flSy fl matches 2 run tellraw @s {text:" \n \n "}
