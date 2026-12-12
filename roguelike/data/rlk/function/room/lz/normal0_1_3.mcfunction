# 구역 건설 (normal0_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 15 200 10 16 200 12 minecraft:moss_block
execute if score #zs room matches 2 run fill 7 200 4 9 200 7 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 6 200 2 8 200 4 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 209 8 0 210 10 minecraft:andesite
execute if score #zs room matches 2 run fill 0 210 17 0 210 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 13 0 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 4 0 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 208 8 0 208 11 minecraft:andesite
execute if score #zs room matches 2 run fill 0 201 18 0 204 19 minecraft:andesite
execute if score #zs room matches 2 run fill 19 210 0 19 210 4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 204 8 19 207 12 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 208 14 19 209 16 minecraft:andesite
execute if score #zs room matches 2 run fill 10 205 0 12 205 0 minecraft:andesite
execute if score #zs room matches 2 run fill 11 210 0 16 210 0 minecraft:andesite
execute if score #zs room matches 2 run fill 7 205 0 8 206 0 minecraft:andesite
execute if score #zs room matches 2 run fill 16 201 0 17 204 0 minecraft:andesite
execute if score #zs room matches 2 run fill 9 205 0 12 206 0 minecraft:andesite
execute if score #zs room matches 2 run fill 14 210 0 16 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 8 202 19 8 202 19 minecraft:andesite
execute if score #zs room matches 2 run fill 12 206 19 12 206 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 13 210 19 14 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 202 19 2 204 19 minecraft:andesite
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 16 201 1 16 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 5 17 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 6 18 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 1 18 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 1 18 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 5 18 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill 18 202 5 18 202 5 minecraft:podzol
execute if score #zs room matches 2 positioned 15 201 13 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 2 positioned 17 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 5 201 18 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 12 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 1 201 17 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 5 201 11 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 8 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 17 201 12 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 10 201 4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 12 201 18 run function rlk:room/prop/p_wildflower
return 3
