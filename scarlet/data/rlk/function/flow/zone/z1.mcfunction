# 공터 1 의 적 (flow/zone/spawn): 닷지와 막기를 해 보는 곳. 맨손의 좀비 셋이 하나씩 나서서(#flOne) #flBt 틱마다 한 번 벤다: 피하거나 막아 보고, 다음 타격까지 몇 번 칠 틈이 있다.
# 한 대의 세기(d)는 한 번도 막지 않아도 쓰러지지 않을 만큼이다. 싸움의 길이와 잃는 체력을 잰 값은 README 11.3
scoreboard players set #flBt fl 60
scoreboard players set #flOne fl 1
function rlk:flow/zone/put {z:1,i:0,k:"ch",h:330,d:8}
function rlk:flow/zone/put {z:1,i:1,k:"ch",h:330,d:8}
function rlk:flow/zone/put {z:1,i:2,k:"ch",h:330,d:8}
