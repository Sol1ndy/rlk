# 구역 건설 (boss4_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 5 run fill 55 200 0 57 200 1 minecraft:moss_block
execute if score #zs room matches 5 run fill 33 200 -14 37 200 -13 minecraft:moss_block
execute if score #zs room matches 5 run fill 32 200 -17 33 200 -16 minecraft:gravel
execute if score #zs room matches 5 run fill 53 200 -1 55 200 2 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 24 200 -17 25 200 -14 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 45 200 3 46 200 5 minecraft:gravel
execute if score #zs room matches 5 run fill 22 200 -14 24 200 -13 minecraft:gravel
execute if score #zs room matches 5 run fill 30 200 16 33 200 18 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 35 200 3 37 200 6 minecraft:gravel
execute if score #zs room matches 5 run fill 20 205 -6 20 206 -5 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 209 -17 20 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -19 20 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 204 -10 20 206 -8 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 203 -19 20 203 -15 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 207 -10 20 209 -8 minecraft:andesite
execute if score #zs room matches 5 run fill 21 210 -20 26 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 24 208 -20 28 210 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 32 202 -20 33 205 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 33 205 -20 36 207 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 22 202 -20 27 203 -20 minecraft:andesite
execute if score #zs room matches 5 run fill 20 204 1 20 205 4 minecraft:granite
execute if score #zs room matches 5 run fill 20 205 9 20 207 13 minecraft:andesite
execute if score #zs room matches 5 run fill 20 209 8 20 210 12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 206 16 20 206 18 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 208 9 20 210 13 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 25 210 19 27 210 19 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 23 203 19 28 203 19 minecraft:andesite
execute if score #zs room matches 5 run fill 22 202 19 26 205 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 210 -4 59 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 208 -6 59 209 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 210 -7 59 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 206 -17 59 209 -14 minecraft:granite
execute if score #zs room matches 5 run fill 59 205 -13 59 205 -9 minecraft:andesite
execute if score #zs room matches 5 run fill 46 206 -20 46 208 -20 minecraft:granite
execute if score #zs room matches 5 run fill 44 205 -20 47 207 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 40 204 -20 43 205 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 40 209 -20 42 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 208 16 59 208 17 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 206 3 59 208 3 minecraft:granite
execute if score #zs room matches 5 run fill 59 202 16 59 204 18 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 208 10 59 210 12 minecraft:moss_block
execute if score #zs room matches 5 run fill 48 205 19 48 208 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill 41 209 19 43 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 51 203 19 51 205 19 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 48 203 19 48 206 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 57 210 19 59 210 19 minecraft:moss_block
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
execute if score #zs room matches 5 positioned 34 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 57 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 54 201 -13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 55 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 44 201 -4 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 32 201 16 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 38 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 49 201 5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 36 201 -12 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 24 201 18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 52 201 11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 43 201 6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 57 201 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 33 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 30 201 6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 51 201 8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 35 201 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 56 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 22 201 2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 52 201 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 49 201 -12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 55 201 17 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 29 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 46 201 10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 28 201 5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 21 201 2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 23 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 38 201 -13 run function rlk:room/prop/p_litter
return 6
