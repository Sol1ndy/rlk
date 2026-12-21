# 경기장 틈을 바꿔야 함(#flGd5 fl 1): 지금 맞추고, 못 맞추면 다음 틱에 다시. 틈의 청크는 경기장 상자(엔진의 fl_on / fl_off) 안이라
# 고정하지 않는다(풀면 싸움 중인 상자의 청크를 풀게 됨): 틈이 중요한 때는 플레이어가 그 곁에 있다.
scoreboard players set #ok fl 0
execute store success score #ok fl run function rlk:flow/gate/g5
execute if score #ok fl matches 1 run scoreboard players set #flGd5 fl 0
