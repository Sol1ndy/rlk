# 공터 zc 의 싸움을 시작해도 되는지 → #ok fl 1 / 0: 중심과 몹 자리(zc.mc)의 청크가 모두 읽혀 있어야 한다(먼 순간이동 · 사망 공간에서 막 돌아온
# 틱에는 아직 안 읽혔을 수 있다: 그런 자리에 소환한 몹은 선택자에 보이지 않아 공터가 몹 없이 깨진 것으로 보였다). 안 됐으면 다음 틱에 다시
scoreboard players set #ok fl 1
function rlk:flow/zone/rd_c with storage rlk:flow zc
execute if score #ok fl matches 0 run return 0
data modify storage rlk:flow mq set from storage rlk:flow zc.mc
function rlk:flow/zone/rd_loop
