# (매크로 x y z; 실행자 없음) 흐름이 잠깐 고정하는 청크(한 칸, rlk:flow fc)를 이 자리의 청크로: 앞의 것은 풀고 이것을 고정, 풀기 시계 60틱
# (flow/fc_tick). 쓰는 곳: 먼 이동(flow/go) · 사망 연출 동안 돌아갈 자리(flow/tick) · flow/on_death(홍련전 정리가 경기장 상자의 고정을
# 막 풀었어도 경기장 입구 청크를 다시 잡음)
execute if score #flFc fl matches 1 run function rlk:flow/fc_off
$data modify storage rlk:flow fc set value {x:$(x),y:$(y),z:$(z)}
$execute in minecraft:overworld positioned $(x) $(y) $(z) run forceload add ~ ~
scoreboard players set #flFc fl 1
scoreboard players set #flFcT fl 60
