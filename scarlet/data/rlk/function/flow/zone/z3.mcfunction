# 공터 3 의 적 (flow/zone/spawn): 균형치를 다 깎아 그로기를 보는 곳. 검을 든 둘이 하나씩 나서서(#flOne) #flBt 틱마다 벤다. 퍼펙트 패링 세 번이면 그로기다(균형치의 칸: bal/load). 체력(h)은 그 세 번을 다 해낼 때까지,
# 그리고 그로기 동안의 강한 타격을 맛볼 만큼 버틴다
scoreboard players set #flBt fl 40
scoreboard players set #flOne fl 1
function rlk:flow/zone/put {z:3,i:0,k:"sw",h:1000,d:9}
function rlk:flow/zone/put {z:3,i:1,k:"sw",h:1000,d:9}
