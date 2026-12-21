# 흐름 훅: 홍련 처치 (실행자 없음; mboss/sp/won_kill 이 처치 제목 「홍련 도전 성공」(72틱) 다음에 부른다. 플레이어는 경기장 안).
# 단계 7, 걸린 시간을 재고, 처치 제목이 끝난 뒤(80틱) 클리어 화면(flow/clear/show)을 띄운다. 경기장 틈을 열어 골짜기로 걸어 나갈 수 있다.
# 아이템 · 버프는 주지 않는다.
scoreboard players set #flSt fl 7
scoreboard players set #flCl fl 80
data remove storage rlk:flow pk
execute store result score #flDt fl run time query gametime
scoreboard players operation #flDa fl = #flDt fl
scoreboard players operation #flDt fl -= #flT0 fl
scoreboard players operation #flDa fl -= #flJ0 fl
function rlk:flow/gate/set {n:5,v:0}
data modify storage rlk:flow cp set from storage rlk:field map.arena.respawn
