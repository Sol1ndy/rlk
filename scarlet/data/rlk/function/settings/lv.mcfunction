# 난이도 설정의 줄 (@s = 플레이어; settings/open · click, settings/may 뒤). 흰 방으로 갈 수 있을 때의 색 넷은 그 방의 셰이더가 지우는 색이고(settings/open),
# 갈 수 없을 때(#wdMay tmp 0)의 넷은 지우지 않는 색이다
execute if score #wdMay tmp matches 1 run return run function rlk:settings/lv_say {w:"#F0F1F3",r:"#E0483D",g:"#AAABAD",d:"#555658"}
function rlk:settings/lv_say {w:"#F0F1F4",r:"#E04840",g:"#AAABB0",d:"#55565C"}
