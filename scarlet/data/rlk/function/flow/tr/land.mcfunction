# 맞힘 (@s = 검객 · 추격 좀비): 피해 문맥(근접 1, 등급 0 · 우두머리 1, 패링 불가 검객 #hcNP 1) → 플레이어로 player/hit_in(패링 · 닷지 판정 →
# 방어 → 체력). 원피해 30 · 40(패링 불가) · 20(우두머리: 오래 버티므로 약하게) · 20(추격 좀비) → 방어 38 뒤 24 · 32 · 16 · 16(최대 체력 268). 넉백 없음.
# 퍼펙트 패링이면 이 몹의 균형치 한 칸
# (player/def/par3_go 가 rlk_hc_atk 에서 깎는다)
tag @e[tag=rlk_hc_atk] remove rlk_hc_atk
tag @s add rlk_hc_atk
scoreboard players set #hcK tmp 1
scoreboard players set #hcC tmp 0
execute if entity @s[tag=rlk_fl_el] run scoreboard players set #hcC tmp 1
scoreboard players set #hcNP tmp 0
execute if entity @s[tag=rlk_fl_np] run scoreboard players set #hcNP tmp 1
scoreboard players set #hcND tmp 0
scoreboard players set #cmDmg tmp 30
execute if entity @s[tag=rlk_fl_np] run scoreboard players set #cmDmg tmp 40
execute if entity @s[tag=rlk_fl_el] run scoreboard players set #cmDmg tmp 20
execute if entity @s[tag=rlk_fl_ch] run scoreboard players set #cmDmg tmp 20
scoreboard players set #cmKB tmp 0
# 작은 적의 타격은 플레이어를 넘어뜨리지 않는다(player/hit_in 이 읽는 세기)
scoreboard players set #hitStr sk 0
# 빠르게 일어나기를 배우는 동안(flow/ls/**)만 우두머리의 타격이 넘어뜨린다
execute if entity @s[tag=rlk_fl_el] if score #lsN fl matches 9 run scoreboard players set #hitStr sk 1
execute as @a[tag=player,scores={dead=0},limit=1] run function rlk:player/hit_in
tag @s remove rlk_hc_atk
