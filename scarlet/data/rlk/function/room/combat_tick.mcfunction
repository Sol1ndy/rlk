# 전투 중 매 틱: 소환 대기 → 적이 모두 죽으면 정리
execute if score #spawnT room matches 1.. run return run function rlk:room/combat_wait
# round Z: 소환이 아직 남았으면(room/mob_batch) 이어서 한 묶음. 소환 효과음은 첫 묶음의 틱에 한 번만(예전과 같게): 이 틱에는 이미 낸 것으로 표시
execute if score #mobLeft room matches 1.. run return run function rlk:room/combat_more
execute unless entity @e[tag=rlk_zmob,limit=1] as @e[tag=rlk_zone] if score @s zid = #combat room at @s run function rlk:room/combat_clear
