# (@s = 플레이어, at @s) 떠 있는 대사의 한 틱: rlk:tick 이 #tkA sk 가 1 인 동안 부른다(mboss/main 뒤). #tkT 틱 · #tkE 사라지기 시작하는 틱 · #tkF 진하기 0..4 · #tkR 보낸 뒤의 틱
# 쓰러짐 · 사망 공간, 전투 중의 대사가 떠 있는데 컷신이 시작됨: 바로 지운다
execute if score @s dead matches 1 run return run function rlk:view/talk/off
execute if score @s dthP matches 2.. run return run function rlk:view/talk/off
execute if score #tkP sk matches 1 if score @s hudHold matches 1.. run return run function rlk:view/talk/off
# 컷신이 먼저 끝남: 그때부터 사라진다
execute if score #tkP sk matches 0 unless score @s hudHold matches 1.. if score #tkE sk > #tkT sk run scoreboard players operation #tkE sk = #tkT sk
scoreboard players set #tkS sk 0
execute if score #tkT sk = #tkN sk run function rlk:view/talk/next
execute if data storage rlk:talk l.q[0] run function rlk:view/talk/type
execute if data storage rlk:talk l.m[0] run function rlk:view/talk/lips
execute if score #tkT sk < #tkE sk if score #tkF sk matches ..3 run function rlk:view/talk/up
execute if score #tkT sk >= #tkE sk run scoreboard players remove #tkF sk 1
execute if score #tkF sk matches ..0 run return run function rlk:view/talk/off
execute if score #tkT sk >= #tkE sk run function rlk:view/talk/frame
scoreboard players add #tkT sk 1
scoreboard players add #tkR sk 1
# 액션바는 60틱 뒤에 흐려진다: 바뀐 틱과 10틱마다 보낸다
execute if score #tkS sk matches 0 if score #tkR sk matches ..9 run return 0
function rlk:view/talk/send
