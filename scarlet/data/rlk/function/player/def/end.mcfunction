# 판정 끝(player/def/judge): 한 번 쓰는 피해 문맥을 지우고 공격자 표시를 뗀다(맞음 · 피함 모두). 막지도 피하지도 못했으면 그 틱을 적는다(#htAt: 늦게 누른 F 를 알아본다, player/def/press)
execute if score #dodged tmp matches 0 if score #parT tmp matches 0 run scoreboard players operation #htAt cb = #now cb
# 쿨타임 안에 누른 F 는 이 타를 막으려던 것이다: 쿨타임이 끝나도 받지 않는다(player/def/early)
scoreboard players set #parB cb 0
scoreboard players set #hcK tmp 0
scoreboard players set #hcC tmp 0
scoreboard players set #hcNP tmp 0
scoreboard players set #hcND tmp 0
tag @e[tag=rlk_hc_atk] remove rlk_hc_atk
