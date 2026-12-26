# 맞힘 (@s = 베는 적): 피해 문맥(근접 1, 등급 0 · 우두머리 1) → 플레이어로 player/hit_in(패링 · 닷지 판정 → 방어 → 체력). 길의 적의 타격은 모두 패링할 수 있고, 넉백이 없고, 넘어뜨리지 않는다.
# 원피해는 그 적의 flDm(flow/zone/z1 ~ z4). 퍼펙트 패링이면 이 적의 균형치 한 칸
# (player/def/par3_go 가 rlk_hc_atk 에서 깎는다)
tag @e[tag=rlk_hc_atk] remove rlk_hc_atk
tag @s add rlk_hc_atk
scoreboard players set #hcK tmp 1
scoreboard players set #hcC tmp 0
execute if entity @s[tag=rlk_fl_el] run scoreboard players set #hcC tmp 1
scoreboard players set #hcNP tmp 0
scoreboard players set #hcND tmp 0
scoreboard players operation #cmDmg tmp = @s flDm
scoreboard players set #cmKB tmp 0
# 플레이어를 넘어뜨리지 않는다(player/hit_in 이 읽는 세기)
scoreboard players set #hitStr sk 0
execute as @a[tag=player,scores={dead=0},limit=1] run function rlk:player/hit_in
tag @s remove rlk_hc_atk
