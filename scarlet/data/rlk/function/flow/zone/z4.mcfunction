# 공터 4 의 적 (flow/zone/spawn): 스킬 여덟을 써 보는 곳. 맨손의 넷은 여럿을 맞히는 스킬의, 오래 버티는 우두머리는 센 스킬의 상대다. 하나씩 나서지 않고 한꺼번에 다가오지만(#flOne 0) 베는 것은 여기서도 한 번에 하나다(flow/tr/turn).
# 두 에너지는 가득 찬 채 시작해 싸우는 동안 다시 찬다(flow/zone/start · feed)
scoreboard players set #flBt fl 44
scoreboard players set #flOne fl 0
function rlk:flow/zone/put {z:4,i:0,k:"ch",h:200,d:9}
function rlk:flow/zone/put {z:4,i:1,k:"ch",h:200,d:9}
function rlk:flow/zone/put {z:4,i:2,k:"el",h:2600,d:15}
function rlk:flow/zone/put {z:4,i:3,k:"ch",h:200,d:9}
function rlk:flow/zone/put {z:4,i:4,k:"ch",h:200,d:9}
