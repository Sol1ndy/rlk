# 관문(맵 레인의 rlk:field/gate/<n>/close|open) 매 틱. 맵을 짓는 동안은 손대지 않는다. 바뀐 관문(#flGd<n> 1)은 바로 맞추고(청크가 없으면
# 그 청크를 고정해 두고 기다림 — 경기장 틈은 경기장 상자 청크 안이라 고정하지 않고 읽힐 때까지 기다림), 1초에 한 번은 청크가 읽혀 있는 관문을
# 모두 원하는 상태로 다시 쓴다(다시 짓기 · 경기장 짓기 · 겉모습 작업이 칸을 되돌려도). 경기장 작업(#mbArBuild) 중에는 틈을 건드리지 않는다.
execute if score #fieldPhase field matches 1..2 run return 0
execute if score #flGd1 fl matches 1 run function rlk:flow/gate/d1
execute if score #flGd2 fl matches 1 run function rlk:flow/gate/d2
execute if score #flGd3 fl matches 1 run function rlk:flow/gate/d3
execute if score #flGd4 fl matches 1 run function rlk:flow/gate/d4
execute if score #flGd5 fl matches 1 unless score #mbArBuild mb matches 1.. run function rlk:flow/gate/d5
execute unless score #flTk fl matches 7 run return 0
function rlk:flow/gate/g1
function rlk:flow/gate/g2
function rlk:flow/gate/g3
function rlk:flow/gate/g4
execute unless score #mbArBuild mb matches 1.. run function rlk:flow/gate/g5
# 바위와 나무의 턱을 막는 배리어(12-24 앞의 판으로 지은 월드에는 없다)
function rlk:field/gate/ledge
