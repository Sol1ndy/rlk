# (매크로 cx cy cz r; @s = 플레이어) 몸이 공터 원 안이고 그 공터의 청크가 다 읽혀 있으면(flow/zone/ready) 그 공터의 싸움을 시작
$execute in minecraft:overworld positioned $(cx) $(cy) $(cz) unless entity @e[tag=rlk_body,distance=..$(r),limit=1] run return 0
function rlk:flow/zone/ready
execute if score #ok fl matches 1 run function rlk:flow/zone/start
