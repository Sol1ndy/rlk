# 일심정토의 땅을 놓아준다 (실행자 없음). 전투가 쓰고 있으면 그 전투의 정리가 놓는다
scoreboard players set #opF fl 0
execute if score #spOn mb matches 1 run return 0
execute if score #mbLive mb matches 1 run return 0
function rlk:mboss/ar/rd_plane/fl_off
