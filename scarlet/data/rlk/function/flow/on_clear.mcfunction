# 흐름 훅: 홍련 처치 (실행자 없음; mboss/sp/won_kill 이 부른다. 플레이어는 경기장 안). 단계 7, 조작이 돌아온 플레이어에게 flow/clear/show.
# 경기장 틈을 열어 골짜기로 걸어 나갈 수 있다. 아이템 · 버프는 주지 않는다.
# 라이덴이면(지금은 시험에서만: 첫 페이즈의 끝은 boss/raiden/core/over 가 바로 부른다) 문 앞으로
execute if score #flBs fl matches 1 run return run function rlk:flow/door/won
scoreboard players set #flSt fl 7
scoreboard players set #flCl fl 1
data remove storage rlk:flow pk
function rlk:flow/gate/set {n:5,v:0}
data modify storage rlk:flow cp set from storage rlk:field map.arena.respawn
