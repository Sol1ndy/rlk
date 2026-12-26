# 공터 2 의 적 (flow/zone/spawn): 퍼펙트 닷지와 퍼펙트 패링을 해 보는 곳. 검을 든 셋이 하나씩 나서서(#flOne) #flBt 틱마다 같은 박자로 벤다: 한두 번 보면 때를 맞출 수 있고, 성공할 때마다 두 에너지가 차는 것이 보인다
scoreboard players set #flBt fl 50
scoreboard players set #flOne fl 1
function rlk:flow/zone/put {z:2,i:0,k:"sw",h:360,d:8}
function rlk:flow/zone/put {z:2,i:1,k:"sw",h:360,d:8}
function rlk:flow/zone/put {z:2,i:2,k:"sw",h:360,d:8}
