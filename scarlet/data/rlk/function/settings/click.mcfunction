# 채팅의 글을 눌렀다 (@s = 플레이어, at @s; rlk:tick 의 한 줄이 rlkSet 1.. 일 때만): 10 스킨 설정, 1 ~ 4 쉬움 · 보통 · 어려움 · 극한
scoreboard players operation #set tmp = @s rlkSet
scoreboard players set @s rlkSet 0
scoreboard players enable @s rlkSet
# 흰 방에서는 두 줄이 보이지 않아도 자리는 눌린다(채팅창이 열려 있다): 듣지 않는다
execute if score @s dthP matches 5.. run return 0
function rlk:settings/hush
execute if score #set tmp matches 10 run return run function rlk:settings/room/start
execute unless score #set tmp matches 1..4 run return 0
# 이 세계에서 난이도를 골랐다: 이야기의 처음(flow/op/ask)이 다시 묻지 않는다
scoreboard players set #opLv opt 1
scoreboard players set #opW fl 0
execute if score #set tmp matches 1 run function rlk:diff/set {n:0}
execute if score #set tmp matches 2 run function rlk:diff/set {n:1}
execute if score #set tmp matches 3 run function rlk:diff/set {n:2}
execute if score #set tmp matches 4 run function rlk:diff/set {n:3}
execute unless score #k16 snd matches 1 run function rlk:snd/f413
function rlk:settings/may
function rlk:settings/lv
