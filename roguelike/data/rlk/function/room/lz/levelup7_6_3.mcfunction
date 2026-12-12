# 구역 건설 (levelup7_6, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 40 58 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 41 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 50 200 51 54 200 53 minecraft:gravel
execute if score #zs room matches 2 run fill 40 201 40 40 201 43 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 207 56 40 209 57 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 210 47 59 210 49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 202 51 59 204 51 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 207 45 59 209 47 minecraft:andesite
execute if score #zs room matches 2 run fill 59 210 42 59 210 47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 51 201 40 51 202 40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 49 209 40 53 210 40 minecraft:tuff
execute if score #zs room matches 2 run fill 50 210 40 53 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 41 203 40 42 203 40 minecraft:andesite
execute if score #zs room matches 2 run fill 51 209 40 51 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 45 210 59 49 210 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 52 201 59 57 202 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 53 207 59 53 209 59 minecraft:andesite
execute if score #zs room matches 2 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 41 58 210 58 minecraft:air
execute if score #zs room matches 2 run fill 55 201 41 57 201 42 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 42 54 201 43 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 42 58 201 43 minecraft:podzol
execute if score #zs room matches 2 run fill 52 201 43 52 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 44 53 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 45 51 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 45 54 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 46 57 201 46 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 47 58 201 53 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 54 57 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 55 58 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 43 57 201 45 minecraft:dirt
execute if score #zs room matches 2 run fill 55 202 43 57 202 45 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 44 54 201 44 minecraft:dirt
execute if score #zs room matches 2 run fill 54 202 44 54 202 44 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 44 58 201 46 minecraft:dirt
execute if score #zs room matches 2 run fill 58 202 44 58 202 46 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 54 58 201 54 minecraft:dirt
execute if score #zs room matches 2 run fill 58 202 54 58 202 54 minecraft:podzol
execute if score #zs room matches 2 positioned 43 201 58 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned 46 201 55 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned 50 201 54 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 41 201 50 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 41 201 50 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 53 201 57 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 45 201 54 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 45 201 42 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 54 201 54 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 41 201 54 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 56 201 56 run function rlk:room/prop/p_wildflower
return 3
