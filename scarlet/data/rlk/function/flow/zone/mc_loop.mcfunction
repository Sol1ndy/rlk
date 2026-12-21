# (flow/zone/load) 남은 몹 자리 rlk:flow mq(맵 zones[n].mobs 의 [x, y, z] 소수 목록)를 하나씩 블록 좌표(정수) {x, y, z} 로 바꿔 zc.mc 에 붙인다
execute unless data storage rlk:flow mq[0] run return 0
data modify storage rlk:flow mt set value {}
execute store result storage rlk:flow mt.x int 1 run data get storage rlk:flow mq[0][0]
execute store result storage rlk:flow mt.y int 1 run data get storage rlk:flow mq[0][1]
execute store result storage rlk:flow mt.z int 1 run data get storage rlk:flow mq[0][2]
data modify storage rlk:flow zc.mc append from storage rlk:flow mt
data remove storage rlk:flow mq[0]
function rlk:flow/zone/mc_loop
