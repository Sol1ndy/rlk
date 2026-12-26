# (매크로 n) 맵의 공터 n(rlk:field map.zones[n])을 흐름이 쓰는 모양으로: rlk:flow zc = {n, cx cy cz 중심, bx by bz 중심이 든 블록(정수: 블록 좌표
# 인자 if loaded 는 소수를 받지 않음), r 반지름, ro 감시 반지름(r + 12),
# tp 입구 {x y z yaw pitch}(trig: 길이 공터 원에 들어오는 곳 — 원 안, 걷는 방향 yaw), mc 몹 자리 블록 [{x y z} 정수](flow/zone/ready), ld 말이 시작되는 거리(flow/ls/near)}
$data modify storage rlk:flow zc set value {n:$(n),tp:{pitch:0d}}
$data modify storage rlk:flow zc.cx set from storage rlk:field map.zones[$(n)].c[0]
$data modify storage rlk:flow zc.cy set from storage rlk:field map.zones[$(n)].c[1]
$data modify storage rlk:flow zc.cz set from storage rlk:field map.zones[$(n)].c[2]
$execute store result storage rlk:flow zc.bx int 1 run data get storage rlk:field map.zones[$(n)].c[0]
$execute store result storage rlk:flow zc.by int 1 run data get storage rlk:field map.zones[$(n)].c[1]
$execute store result storage rlk:flow zc.bz int 1 run data get storage rlk:field map.zones[$(n)].c[2]
$data modify storage rlk:flow zc.r set from storage rlk:field map.zones[$(n)].r
$execute store result score #r fl run data get storage rlk:field map.zones[$(n)].r
scoreboard players add #r fl 12
execute store result storage rlk:flow zc.ro int 1 run scoreboard players get #r fl
$data modify storage rlk:flow zc.tp.x set from storage rlk:field map.zones[$(n)].trig[0]
$data modify storage rlk:flow zc.tp.y set from storage rlk:field map.zones[$(n)].trig[1]
$data modify storage rlk:flow zc.tp.z set from storage rlk:field map.zones[$(n)].trig[2]
$data modify storage rlk:flow zc.tp.yaw set from storage rlk:field map.zones[$(n)].yaw
# 그 공터에서 홍련이 하는 말(flow/ls/table 의 lz): 줄의 처음과 끝 · 가운데에서 몇 칸 앞부터(ld)
$execute store result score #lsA fl run data get storage rlk:flow lz[$(n)].a
$execute store result score #lsG fl run data get storage rlk:flow lz[$(n)].g
$data modify storage rlk:flow zc.ld set from storage rlk:flow lz[$(n)].d
data modify storage rlk:flow zc.mc set value []
$data modify storage rlk:flow mq set from storage rlk:field map.zones[$(n)].mobs
function rlk:flow/zone/mc_loop
