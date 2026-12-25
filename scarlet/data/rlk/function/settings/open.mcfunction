# 설정을 채팅에 띄운다 (@s = 플레이어, at @s; rlk:settings, 갈 수 없을 때 누른 스킨 설정 settings/room/start)
execute if score @s dthP matches 6 run return run function rlk:settings/room/back
execute if score @s dthP matches 5.. run return 0
scoreboard players set @s rlkSet 0
scoreboard players enable @s rlkSet
function rlk:settings/hush
# 두 줄의 색 넷은 이 글에만 쓴다: 흰 방에서는 셰이더가 이 색의 글을 그리지 않는다(core/text.vsh: tools/build_player_hud.py). 지금 갈 수 없을 때의 글은 눈으로는 같은
# 다른 색 넷이다(settings/lv): 사망 화면은 흰 방과 같은 자리라서, 같은 색이면 거기서도 보이지 않는다
# 지금 갈 수 없으면(싸움 · 컷신 · 쓰러짐 …) 스킨 설정은 어둡고 눌리지 않는다
function rlk:settings/may
execute if score #wdMay tmp matches 1 run tellraw @s {text:"스킨 설정",color:"#F0F1F3",font:"minecraft:default",click_event:{action:"run_command",command:"/trigger rlkSet set 10"}}
execute unless score #wdMay tmp matches 1 run tellraw @s {text:"스킨 설정",color:"#55565C",font:"minecraft:default"}
function rlk:settings/lv
