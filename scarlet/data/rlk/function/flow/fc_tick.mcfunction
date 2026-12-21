# 잠깐 고정한 청크(flow/fc_set)의 풀기 시계 (실행자 없음, flow/tick). 사망 연출 중 · 먼 이동을 기다리는 동안은 멈춘다. 다 되면 풀되, 경기장
# 단계(#flSt 5 ~)에서 엔진의 경기장 작업(전투 · 대기 · 짓기 · 겉모습)이 경기장 상자를 고정하고 있는 동안은 기다린다(입구 청크가 그 상자 안:
# 같이 쓰는 청크를 먼저 풀지 않게. 작업이 끝나면 엔진의 fl_off 가 상자를 풀고, 이 풀기는 아무 일도 하지 않는다)
execute if entity @a[tag=player,scores={dthP=1..},limit=1] run return 0
execute if score #flGo fl matches 1 run return 0
execute if score #flFcT fl matches 1.. run return run scoreboard players remove #flFcT fl 1
execute if score #flSt fl matches 5.. if score #spOn mb matches 1 run return 0
execute if score #flSt fl matches 5.. if score #spWait mb matches 1 run return 0
execute if score #flSt fl matches 5.. if score #mbOn mb matches 1 run return 0
execute if score #flSt fl matches 5.. if score #mbArBuild mb matches 1.. run return 0
execute if score #flSt fl matches 5.. if score #flLk fl matches 1 run return 0
function rlk:flow/fc_off
