# (매크로 cx cy cz ld) → 1: 몸이 공터의 가운데에서 ld 칸 안이다(flow/ls/due)
$execute in minecraft:overworld positioned $(cx) $(cy) $(cz) if entity @e[tag=rlk_body,distance=..$(ld),limit=1] run return 1
return fail
