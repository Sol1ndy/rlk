# 구역 건설 (levelup4_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 20 38 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 21 38 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 21 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 210 20 20 210 25 minecraft:andesite
execute if score #zs room matches 2 run fill 20 201 27 20 201 32 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 34 20 210 38 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 201 27 39 202 28 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 201 23 39 204 27 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 206 27 39 207 28 minecraft:andesite
execute if score #zs room matches 2 run fill 39 209 27 39 210 27 minecraft:moss_block
execute if score #zs room matches 2 run fill 31 207 20 36 209 20 minecraft:andesite
execute if score #zs room matches 2 run fill 20 206 20 25 209 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 36 205 39 39 205 39 minecraft:andesite
execute if score #zs room matches 2 run fill 33 210 39 34 210 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 32 204 39 32 206 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 22 210 39 22 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 23 201 39 26 204 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 21 38 210 38 minecraft:air
execute if score #zs room matches 2 run fill 33 201 35 33 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 36 32 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 37 34 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 38 38 201 38 minecraft:podzol
execute if score #zs room matches 2 positioned 25 201 23 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 2 positioned 37 201 21 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned 28 201 23 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 2 positioned 26 201 37 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned 29 201 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 35 201 36 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 33 201 25 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 32 201 32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 35 201 24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 34 202 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 25 201 31 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 32 201 30 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 25 201 32 run function rlk:room/prop/p_grass
return 3
