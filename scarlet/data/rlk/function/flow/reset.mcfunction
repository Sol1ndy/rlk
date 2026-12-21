# 진행을 처음으로 (실행자 없음; flow/intro · flow/restart · 시험). 단계 1(Z1 을 기다림), 자리 표시 몹은 모두 지우고(세대를 올려 읽히지 않은
# 청크에 남은 것도), 관문 1 ~ 4 는 열고 경기장 틈은 닫는다. 체크포인트 = 맵의 스폰. 플레이어는 옮기지 않는다(부른 쪽이 옮김).
scoreboard players set #flSt fl 1
scoreboard players set #flZs fl 0
scoreboard players set #flN fl 0
scoreboard players set #flTry fl 0
scoreboard players set #flCl fl 0
scoreboard players set #flTx fl 0
scoreboard players add #flGen fl 1
scoreboard players add #flDg fl 1
kill @e[tag=rlk_fl_placeholder]
data remove storage rlk:flow pk
function rlk:flow/gate/set {n:1,v:0}
function rlk:flow/gate/set {n:2,v:0}
function rlk:flow/gate/set {n:3,v:0}
function rlk:flow/gate/set {n:4,v:0}
function rlk:flow/gate/set {n:5,v:1}
function rlk:flow/zone/load {n:1}
data modify storage rlk:flow cp set from storage rlk:field map.spawn
