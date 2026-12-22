# 홍련전 시작 (@s = 플레이어). 단계 6(다시 들어와도 다시 시작하지 않음), 시도 +1, 시작 시각, 체력 가득(첫 도전도 사망 뒤 재도전과 같게). 경기장 시작 자리(레지스트리 start
# 880.5 201 31.5, yaw 180)에 세우고(flow/go: 입구에서 걸어 들어왔으면 바로, 시험으로 멀리서 왔으면 엔진의 tp_in 이 옮김) 틈을 닫는다
# (뒤의 길을 막음; 틈 칸에 생물이 없을 때 flow/gate/tick 이). 그다음 엔진의 특수 보스 시작(mboss/sp/start: 경기장 준비를 기다린 뒤 CS0 부터 —
# 점프를 길게 누르면 건너뜀). 엔진이 받지 않으면(#spOk mb 0) 입구로 되돌린다.
scoreboard players set #flSt fl 6
scoreboard players set #flGo fl 0
scoreboard players set #flW fl 0
scoreboard players set #flLk fl 0
scoreboard players add #flTry fl 1
scoreboard players operation @s curHealth = @s maxHealth
data remove storage rlk:flow pk
execute store result score #flT0 fl run time query gametime
function rlk:flow/go with storage rlk:mboss sbyid.scarlet.start
function rlk:flow/gate/set {n:5,v:1}
function rlk:mboss/sp/start {id:"scarlet"}
execute unless score #spOk mb matches 1 run function rlk:flow/arena/back
