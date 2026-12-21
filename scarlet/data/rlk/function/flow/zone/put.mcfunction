# (매크로 z i k) 자리 표시 몹 하나를 맵의 zones[z].mobs[i] 바닥 칸에: k = ch 추격 허스크 · tp 수련 검객(패링 됨) · tn 수련 검객(패링 불가) · el 우두머리
$data modify storage rlk:flow sp set value {zn:$(z),k:"$(k)"}
$data modify storage rlk:flow sp.x set from storage rlk:field map.zones[$(z)].mobs[$(i)][0]
$data modify storage rlk:flow sp.y set from storage rlk:field map.zones[$(z)].mobs[$(i)][1]
$data modify storage rlk:flow sp.z set from storage rlk:field map.zones[$(z)].mobs[$(i)][2]
execute unless data storage rlk:flow sp.z run return fail
execute if data storage rlk:flow sp{k:"ch"} in minecraft:overworld run function rlk:flow/zone/k/ch with storage rlk:flow sp
execute if data storage rlk:flow sp{k:"tp"} in minecraft:overworld run function rlk:flow/zone/k/tp with storage rlk:flow sp
execute if data storage rlk:flow sp{k:"tn"} in minecraft:overworld run function rlk:flow/zone/k/tn with storage rlk:flow sp
execute if data storage rlk:flow sp{k:"el"} in minecraft:overworld run function rlk:flow/zone/k/el with storage rlk:flow sp
execute as @e[tag=rlk_fl_new] at @s run function rlk:flow/zone/new
