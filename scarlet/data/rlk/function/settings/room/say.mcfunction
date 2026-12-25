# 표지(이름 · ✓ · 화살표 · ×)의 지금 모습을 안감의 색 하나에 적는다 (settings/room/act). 셰이더가 읽는다(rlk studio.glsl 의 rlk_signs): 붉은 값 = 이름의 번호 0 ~ 2 + 4 × 판의
# 켜짐 + 16 × 입고 있는 스킨 + 32 × 이름의 진하기 0 ~ 7, 푸른 값의 앞(초록) = × 의 켜짐 + 4 × 왼쪽 화살표 + 16 × 오른쪽 화살표
scoreboard players operation #wdSay tmp = #wdNm tmp
scoreboard players operation #wdSay tmp *= #2 tmp
execute if score #wdNs tmp = #skin opt run scoreboard players add #wdSay tmp 1
scoreboard players operation #wdSay tmp *= #4 tmp
scoreboard players operation #wdSay tmp += #wdHn tmp
scoreboard players operation #wdSay tmp *= #4 tmp
scoreboard players operation #wdSay tmp += #wdNs tmp
scoreboard players remove #wdSay tmp 1
scoreboard players operation #wdSay tmp *= #4 tmp
scoreboard players operation #wdSay tmp *= #4 tmp
scoreboard players operation #wdSay tmp += #wdHr tmp
scoreboard players operation #wdSay tmp *= #4 tmp
scoreboard players operation #wdSay tmp += #wdHl tmp
scoreboard players operation #wdSay tmp *= #4 tmp
scoreboard players operation #wdSay tmp += #wdHx tmp
scoreboard players operation #wdSay tmp *= #256 tmp
execute if score #wdSay tmp = #wdSayW tmp run return 0
scoreboard players operation #wdSayW tmp = #wdSay tmp
execute store result storage rlk:skin v.c int 1 run scoreboard players get #wdSay tmp
function rlk:settings/room/say_to with storage rlk:skin v
