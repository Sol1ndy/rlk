# 구역 건설 (boss7_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 19 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 39 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 39 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -19 58 208 -1 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -19 58 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 0 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 0 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 35 200 -16 36 200 -15 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 55 200 -3 58 200 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 32 200 3 33 200 4 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 52 200 -5 55 200 -2 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 45 200 3 46 200 4 minecraft:moss_block
execute if score #zs room matches 5 run fill 35 200 14 38 200 17 minecraft:moss_block
execute if score #zs room matches 5 run fill 38 200 -19 41 200 -16 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 35 200 -18 36 200 -17 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 55 200 12 57 200 13 minecraft:gravel
execute if score #zs room matches 5 run fill 28 200 2 32 200 4 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 43 200 9 46 200 10 minecraft:gravel
execute if score #zs room matches 5 run fill 53 200 -1 57 200 2 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 20 204 -4 20 207 -2 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 210 -5 20 210 -2 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 208 -8 20 210 -3 minecraft:granite
execute if score #zs room matches 5 run fill 20 205 -18 20 206 -13 minecraft:tuff
execute if score #zs room matches 5 run fill 20 204 -6 20 205 -5 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 206 -12 20 208 -12 minecraft:andesite
execute if score #zs room matches 5 run fill 29 206 -20 31 208 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 30 209 -20 30 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 22 210 -20 24 210 -20 minecraft:andesite
execute if score #zs room matches 5 run fill 20 205 9 20 206 9 minecraft:tuff
execute if score #zs room matches 5 run fill 20 206 15 20 208 18 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 209 16 20 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 202 13 20 203 16 minecraft:cobblestone
execute if score #zs room matches 5 run fill 25 207 19 25 207 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 25 209 19 30 210 19 minecraft:andesite
execute if score #zs room matches 5 run fill 37 210 19 38 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 203 -10 59 203 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 59 202 -13 59 203 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 59 209 -15 59 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 -8 59 210 -6 minecraft:andesite
execute if score #zs room matches 5 run fill 53 209 -20 58 210 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 56 202 -20 56 205 -20 minecraft:andesite
execute if score #zs room matches 5 run fill 48 210 -20 50 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 44 206 -20 49 207 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 59 207 13 59 210 18 minecraft:andesite
execute if score #zs room matches 5 run fill 59 203 6 59 203 7 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 209 15 59 210 18 minecraft:moss_block
execute if score #zs room matches 5 run fill 54 210 19 59 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 40 210 19 40 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 50 204 19 51 204 19 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 53 208 19 55 209 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 41 203 19 44 206 19 minecraft:tuff
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 18 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -19 58 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 18 minecraft:air
execute if score #zs room matches 5 positioned 52 201 -17 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 45 201 -1 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 27 201 -1 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 25 201 -13 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 57 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 31 201 -10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 41 201 7 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 21 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 35 201 -18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 24 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 51 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 40 201 -1 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 37 201 -16 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 50 201 12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 26 201 -3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 33 201 -16 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 39 201 12 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 47 201 11 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 53 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 53 201 -18 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 23 201 9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 44 201 -9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 44 201 16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 58 201 -10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 40 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 36 201 -11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 57 201 6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 45 201 -12 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 45 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 35 201 6 run function rlk:room/prop/p_litter
return 6
