# 적 소환 (@s = 구역 표식, at @s). 수 = 구역 크기별 범위 + (챕터 - 1)
# rift (build_rift.py)
execute if entity @s[tag=rlk_riftz] if score #spOn mb matches 1 run return run function rlk:mboss/sp/start_zone
execute if score @s zkind matches 9 run return run function rlk:room/boss_spawn
# 중간보스 구역: 몹 대신 원형 경기장의 중간보스(mboss/start, 실패하면 #spawnT 로 다시 시도)
execute if score @s zkind matches 15 run return run function rlk:mboss/start
function rlk:room/mob_count with entity @s data
scoreboard players operation #mobN tmp += #chapter room
scoreboard players remove #mobN tmp 1
execute if score #chapter room matches 2 unless score #mobTmp room matches 1 run function rlk:cm/c2/plan
execute if score #chapter room matches 3 unless score #mobTmp room matches 1 run function rlk:cm/c3/plan
# round Z: 한 틱에 다 소환하지 않는다 — 이 틱에 첫 묶음, 남은 수(#mobLeft room)는 다음 틱들에 room/mob_batch 가 이어서(room/combat_tick)
scoreboard players operation #mobLeft room = #mobN tmp
function rlk:room/mob_batch
