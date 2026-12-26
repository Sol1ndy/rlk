# (매크로 z i k h d) 자리 표시 몹 하나를 맵의 zones[z].mobs[i] 바닥 칸에: k = ch 맨손의 좀비 · sw 검객 · el 우두머리, h 체력, d 타격의 원피해(flow/zone/new)
$data modify storage rlk:flow sp set value {zn:$(z),k:"$(k)",h:$(h),d:$(d)}
$data modify storage rlk:flow sp.x set from storage rlk:field map.zones[$(z)].mobs[$(i)][0]
$data modify storage rlk:flow sp.y set from storage rlk:field map.zones[$(z)].mobs[$(i)][1]
$data modify storage rlk:flow sp.z set from storage rlk:field map.zones[$(z)].mobs[$(i)][2]
execute unless data storage rlk:flow sp.z run return fail
execute if data storage rlk:flow sp{k:"ch"} in minecraft:overworld run function rlk:flow/zone/k/ch with storage rlk:flow sp
execute if data storage rlk:flow sp{k:"sw"} in minecraft:overworld run function rlk:flow/zone/k/sw with storage rlk:flow sp
execute if data storage rlk:flow sp{k:"el"} in minecraft:overworld run function rlk:flow/zone/k/el with storage rlk:flow sp
execute as @e[tag=rlk_fl_new] at @s run function rlk:flow/zone/new
