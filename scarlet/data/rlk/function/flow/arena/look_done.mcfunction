# flow/arena/look_home 의 작업이 끝났으면(#mbArBuild 0) 경기장 상자의 청크 고정을 푼다(홍련전이 그사이 시작했으면 그 전투의 정리가 푼다).
# 다시 짓기였으면 틈이 닫혔을 수 있으므로 틈을 다시 맞춘다.
execute if score #mbArBuild mb matches 1.. run return 0
scoreboard players set #flLk fl 0
scoreboard players set #flGd5 fl 1
execute if score #spOn mb matches 1 run return 0
execute if score #mbLive mb matches 1 run return 0
execute if score #spWait mb matches 1 run return 0
function rlk:mboss/ar/hr_field/fl_off
