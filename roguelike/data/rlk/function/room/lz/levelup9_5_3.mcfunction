# 구역 건설 (levelup9_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -1 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -2 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 40 201 -40 40 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 41 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 25 200 -12 28 200 -10 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 43 200 -33 44 200 -30 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 56 200 -14 57 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 42 200 -11 43 200 -8 minecraft:gravel
execute if score #zs room matches 4 run fill 28 200 -3 32 200 -2 minecraft:moss_block
execute if score #zs room matches 4 run fill 45 200 -24 47 200 -22 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 51 200 -24 52 200 -21 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 21 200 -6 22 200 -3 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 46 200 -8 49 200 -7 minecraft:gravel
execute if score #zs room matches 4 run fill 47 200 -14 50 200 -11 minecraft:moss_block
execute if score #zs room matches 4 run fill 53 200 -12 55 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 25 200 -11 26 200 -8 minecraft:gravel
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 201 -11 20 201 -8 minecraft:andesite
execute if score #zs room matches 4 run fill 29 203 -20 33 205 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 32 204 -20 37 207 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 34 201 -20 37 201 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 21 206 -1 23 206 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 34 207 -1 35 207 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 33 206 -1 36 208 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 26 206 -1 26 208 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 208 -37 40 210 -33 minecraft:andesite
execute if score #zs room matches 4 run fill 40 206 -23 40 209 -23 minecraft:granite
execute if score #zs room matches 4 run fill 40 203 -27 40 205 -23 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 210 -25 40 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 208 -34 59 210 -30 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 201 -37 59 201 -35 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 210 -30 59 210 -25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 201 -29 59 202 -27 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 204 -25 59 204 -23 minecraft:tuff
execute if score #zs room matches 4 run fill 43 201 -40 45 202 -40 minecraft:granite
execute if score #zs room matches 4 run fill 53 210 -40 55 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 56 202 -40 56 203 -40 minecraft:tuff
execute if score #zs room matches 4 run fill 55 202 -40 55 204 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 52 201 -40 52 201 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 205 -9 59 205 -6 minecraft:andesite
execute if score #zs room matches 4 run fill 59 204 -9 59 204 -8 minecraft:tuff
execute if score #zs room matches 4 run fill 59 210 -8 59 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 206 -9 59 208 -9 minecraft:andesite
execute if score #zs room matches 4 run fill 52 210 -1 52 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 43 202 -1 44 204 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 46 209 -1 50 210 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 45 210 -1 50 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 52 210 -1 55 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 51 201 -39 52 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -38 48 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -38 50 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -37 51 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -36 52 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -34 53 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -33 55 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 -33 58 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 -32 56 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -31 55 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 -31 57 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -19 23 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -15 22 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -14 25 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -8 58 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -6 57 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -5 54 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -4 53 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -3 54 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -3 58 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -2 57 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -37 46 201 -37 minecraft:andesite
execute if score #zs room matches 5 run fill 46 202 -37 46 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -39 58 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 53 202 -39 58 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -37 47 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 47 202 -37 47 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -37 52 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 52 202 -37 52 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -34 58 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 54 202 -34 58 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 -33 56 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill 56 202 -33 56 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -19 22 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 -19 22 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -6 58 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill 58 202 -6 58 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -5 57 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill 55 202 -5 57 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -4 54 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill 54 202 -4 54 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -37 48 201 -37 minecraft:stone
execute if score #zs room matches 5 run fill 48 202 -37 48 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -36 46 202 -36 minecraft:andesite
execute if score #zs room matches 5 run fill 46 203 -36 46 203 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -36 47 202 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 47 203 -36 47 203 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -36 48 202 -36 minecraft:stone
execute if score #zs room matches 5 run fill 48 203 -36 48 203 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -35 47 203 -35 minecraft:andesite
execute if score #zs room matches 5 run fill 46 204 -35 47 204 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -35 52 203 -33 minecraft:andesite
execute if score #zs room matches 5 run fill 51 204 -35 52 204 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -34 50 203 -33 minecraft:andesite
execute if score #zs room matches 5 run fill 48 204 -34 50 204 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -32 47 203 -29 minecraft:andesite
execute if score #zs room matches 5 run fill 46 204 -32 47 204 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -35 50 203 -35 minecraft:stone
execute if score #zs room matches 5 run fill 48 204 -35 50 204 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -34 47 203 -33 minecraft:stone
execute if score #zs room matches 5 run fill 46 204 -34 47 204 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -32 52 203 -29 minecraft:stone
execute if score #zs room matches 5 run fill 48 204 -32 52 204 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -18 43 206 -16 minecraft:stone
execute if score #zs room matches 5 run fill 43 207 -18 43 207 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -17 42 206 -17 minecraft:stone
execute if score #zs room matches 5 run fill 42 207 -17 42 207 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -17 44 206 -17 minecraft:stone
execute if score #zs room matches 5 run fill 44 207 -17 44 207 -17 minecraft:podzol
execute if score #zs room matches 5 positioned 48 205 -31 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 5 positioned 30 201 -12 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 5 positioned 36 201 -16 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 5 positioned 21 201 -5 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 5 positioned 31 201 -14 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 5 positioned 31 201 -6 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 5 positioned 51 201 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 45 201 -32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 32 201 -16 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 57 201 -11 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 51 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 28 201 -4 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 50 205 -31 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 23 201 -9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 26 201 -19 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 28 201 -12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 54 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 53 201 -15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 57 202 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 32 201 -3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 24 201 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 38 201 -10 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 33 201 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 32 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 44 201 -7 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 32 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 47 205 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 57 201 -16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 56 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 55 201 -17 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 45 201 -9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 run setblock 42 208 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 43 208 -18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 44 208 -17 minecraft:azalea_leaves[persistent=true] keep
return 6
