# 경기장 겉모습을 기본(달)으로 (실행자 없음; 홍련전 2페이즈의 진홍 · 검정이 남아 있으면). 엔진의 restore(겉모습 작업, 도장이 틀리면 다시 짓기)를
# 경기장 상자 청크를 고정하고 건다. 작업이 끝나면 flow/arena/look_done 이 고정을 푼다. 다른 경기장 작업 중이면 하지 않는다(다음 홍련전 시작의
# 경기장 확인 ar/ensure 가 어차피 같은 일을 한다).
execute if score #mbArBuild mb matches 1.. run return 0
execute if data storage rlk:mboss {built_hr_field:"hr_field@2:moon"} run return 0
function rlk:mboss/ar/hr_field/fl_on
execute in minecraft:overworld run function rlk:mboss/arena/hr_field/restore
scoreboard players set #flLk fl 1
