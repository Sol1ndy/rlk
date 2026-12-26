# 표지의 지금 모습을 그 판의 색 하나에 적는다 (settings/room/sk/after). 셰이더가 읽는다(rlk show.glsl 의 rlk_show_signs): 붉은 값 = 쪽 0 ~ 7 + 8 × 앞 쪽 + 64 × 글쇠의 깊이, 초록 = 지금 쪽의
# 진하기 0 ~ 7 + 8 × 가리킨 마름모 + 64 × 그 켜짐, 푸른 값 = × 의 켜짐 + 4 × 왼쪽 화살표 + 16 × 오른쪽 화살표
scoreboard players operation #wdSay tmp = #wkK tmp
scoreboard players operation #wdSay tmp *= #wk8 tmp
scoreboard players operation #wdSay tmp += #wkQ tmp
scoreboard players remove #wdSay tmp 1
scoreboard players operation #wdSay tmp *= #wk8 tmp
scoreboard players operation #wdSay tmp += #wkP tmp
scoreboard players remove #wdSay tmp 1
scoreboard players operation #wdSay tmp *= #4 tmp
scoreboard players operation #wdSay tmp += #wkHe tmp
scoreboard players operation #wdSay tmp *= #wk8 tmp
scoreboard players operation #wdSay tmp += #wkHd tmp
scoreboard players operation #wdSay tmp *= #wk8 tmp
scoreboard players operation #wdSay tmp += #wkX tmp
scoreboard players operation #wdSay tmp *= #4 tmp
scoreboard players operation #wdSay tmp *= #4 tmp
scoreboard players operation #wdSay tmp += #wdHr tmp
scoreboard players operation #wdSay tmp *= #4 tmp
scoreboard players operation #wdSay tmp += #wdHl tmp
scoreboard players operation #wdSay tmp *= #4 tmp
scoreboard players operation #wdSay tmp += #wdHx tmp
execute if score #wdSay tmp = #wdSayW tmp run return 0
scoreboard players operation #wdSayW tmp = #wdSay tmp
execute store result storage rlk:skin v.c int 1 run scoreboard players get #wdSay tmp
function rlk:settings/room/say_to with storage rlk:skin v
