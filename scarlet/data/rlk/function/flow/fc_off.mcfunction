# 잠깐 고정한 청크(rlk:flow fc)를 푼다. 그 칸이 경기장 상자 안이고(사망 연출이 잡아 둔 경기장 입구) 겉모습 작업이 상자를 고정한 채 돌고 있으면
# (flow/arena/look_home) 상자를 다시 고정한다: 한 칸이라도 풀리면 작업이 기다리다 그만두고, 경기장이 다음 홍련전까지 붉은 채로 남는다
function rlk:flow/fc_rm with storage rlk:flow fc
execute if score #flLk fl matches 1 run function rlk:mboss/ar/hr_field/fl_on
scoreboard players set #flFc fl 0
