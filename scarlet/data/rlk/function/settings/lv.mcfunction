# 난이도 설정의 줄 (@s = 플레이어; settings/open · click · flow/op/ask_lv, settings/may 뒤): w 제목 · r 지금의 난이도 · d 사이의 점 · n0 ~ n4 난이도 다섯의 색(번호는 #lv opt).
# 흰 방으로 갈 수 있을 때의 색 넷은 그 방의 셰이더가 지우는 색이고(settings/open), 갈 수 없을 때(#wdMay tmp 0)의 넷은 지우지 않는 색이다
data modify storage rlk:skin lv set value {w:"#F0F1F3",r:"#E0483D",d:"#555658",n0:"#AAABAD",n1:"#AAABAD",n2:"#AAABAD",n3:"#AAABAD",n4:"#AAABAD"}
execute unless score #wdMay tmp matches 1 run data modify storage rlk:skin lv set value {w:"#F0F1F4",r:"#E04840",d:"#55565C",n0:"#AAABB0",n1:"#AAABB0",n2:"#AAABB0",n3:"#AAABB0",n4:"#AAABB0"}
execute if score #lv opt matches 0 run data modify storage rlk:skin lv.n0 set from storage rlk:skin lv.r
execute if score #lv opt matches 1 run data modify storage rlk:skin lv.n1 set from storage rlk:skin lv.r
execute if score #lv opt matches 2 run data modify storage rlk:skin lv.n2 set from storage rlk:skin lv.r
execute if score #lv opt matches 3 run data modify storage rlk:skin lv.n3 set from storage rlk:skin lv.r
execute if score #lv opt matches 4 run data modify storage rlk:skin lv.n4 set from storage rlk:skin lv.r
function rlk:settings/lv_say with storage rlk:skin lv
