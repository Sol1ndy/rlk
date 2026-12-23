# HUD 준비 (load 에서 호출): 글자열 조각(player/hud/def, 생성: tools/build_player_hud.py)과 '마지막에 그린 값'을 비움(다음 틱에 모두 다시 그린다)
# 예전 판(12-22g 까지)의 한 줄 HP 막대 조각
data remove storage rlk:hud hpbar
data remove storage rlk:hud hp
data remove storage rlk:hud hn
# 상수: 오버 드라이브의 줄의 걸음 수(tools/build_player_hud.py 의 OD_STEPS)
scoreboard players set #40 sk 40
function rlk:player/hud/def
function rlk:player/hud/redraw
