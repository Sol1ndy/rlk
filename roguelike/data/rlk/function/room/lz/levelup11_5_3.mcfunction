# 구역 건설 (levelup11_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 40 39 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 59 39 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 41 39 208 58 minecraft:air
execute if score #zs room matches 1 run fill 21 209 41 39 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 40 201 20 40 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 21 58 208 39 minecraft:air
execute if score #zs room matches 2 run fill 41 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 40 58 208 58 minecraft:air
execute if score #zs room matches 3 run fill 40 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 46 200 41 47 200 44 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 46 200 51 49 200 52 minecraft:moss_block
execute if score #zs room matches 4 run fill 54 200 35 55 200 37 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 45 200 24 46 200 26 minecraft:gravel
execute if score #zs room matches 4 run fill 49 200 33 50 200 35 minecraft:gravel
execute if score #zs room matches 4 run fill 44 200 26 47 200 28 minecraft:moss_block
execute if score #zs room matches 4 run fill 38 200 48 42 200 50 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 210 45 20 210 48 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 208 55 20 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 210 52 20 210 56 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 26 201 40 31 201 40 minecraft:andesite
execute if score #zs room matches 4 run fill 35 208 40 37 210 40 minecraft:tuff
execute if score #zs room matches 4 run fill 33 209 40 35 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 28 201 40 28 201 40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 30 201 40 34 202 40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 28 210 59 29 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 28 205 59 33 205 59 minecraft:andesite
execute if score #zs room matches 4 run fill 34 206 59 34 208 59 minecraft:andesite
execute if score #zs room matches 4 run fill 23 207 59 25 207 59 minecraft:moss_block
execute if score #zs room matches 4 run fill 27 204 59 32 205 59 minecraft:granite
execute if score #zs room matches 4 run fill 40 209 27 40 210 28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 205 33 40 207 36 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 205 30 40 208 33 minecraft:granite
execute if score #zs room matches 4 run fill 59 205 20 59 208 24 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 201 28 59 201 30 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 59 209 24 59 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 44 210 20 44 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 45 210 20 50 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 46 206 20 51 206 20 minecraft:andesite
execute if score #zs room matches 4 run fill 45 208 20 46 210 20 minecraft:andesite
execute if score #zs room matches 4 run fill 47 210 20 51 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 54 202 20 55 205 20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 59 202 40 59 205 43 minecraft:andesite
execute if score #zs room matches 4 run fill 59 206 48 59 208 49 minecraft:moss_block
execute if score #zs room matches 4 run fill 52 204 59 56 204 59 minecraft:moss_block
execute if score #zs room matches 4 run fill 50 209 59 50 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 50 206 59 53 208 59 minecraft:andesite
execute if score #zs room matches 4 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 40 39 210 40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 59 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 41 39 210 58 minecraft:air
execute if score #zs room matches 4 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 21 58 210 39 minecraft:air
execute if score #zs room matches 4 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 40 58 210 58 minecraft:air
execute if score #zs room matches 4 run fill 43 201 21 43 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 25 42 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 34 46 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 35 42 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 35 46 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 38 43 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 38 56 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 39 45 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 39 47 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 39 54 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 39 58 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 40 45 201 40 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 40 52 201 40 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 40 56 201 40 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 41 51 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 42 50 201 42 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 42 58 201 42 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 43 23 201 43 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 43 49 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 44 23 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 45 54 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 46 27 201 46 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 46 55 201 54 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 46 58 201 49 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 47 26 201 50 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 47 57 201 49 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 48 56 201 52 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 49 28 201 50 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 50 25 201 50 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 51 57 201 53 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 52 58 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 55 54 201 55 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 56 50 201 56 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 57 51 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 57 57 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 58 52 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 58 56 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 21 42 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 42 202 21 42 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 24 41 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 41 202 24 41 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 35 45 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill 45 202 35 45 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 37 44 201 37 minecraft:dirt
execute if score #zs room matches 4 run fill 43 202 37 44 202 37 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 38 44 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill 44 202 38 44 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 40 55 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill 53 202 40 55 202 44 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 41 52 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill 52 202 41 52 202 44 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 41 56 201 47 minecraft:dirt
execute if score #zs room matches 4 run fill 56 202 41 56 202 47 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 42 51 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill 51 202 42 51 202 44 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 42 57 201 46 minecraft:dirt
execute if score #zs room matches 4 run fill 57 202 42 57 202 46 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 43 50 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill 50 202 43 50 202 44 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 43 58 201 45 minecraft:dirt
execute if score #zs room matches 4 run fill 58 202 43 58 202 45 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 44 22 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 44 22 202 44 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 45 22 201 45 minecraft:dirt
execute if score #zs room matches 4 run fill 22 202 45 22 202 45 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 45 55 201 45 minecraft:dirt
execute if score #zs room matches 4 run fill 55 202 45 55 202 45 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 46 23 201 46 minecraft:dirt
execute if score #zs room matches 4 run fill 23 202 46 23 202 46 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 47 25 201 47 minecraft:dirt
execute if score #zs room matches 4 run fill 24 202 47 25 202 47 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 48 25 201 49 minecraft:dirt
execute if score #zs room matches 4 run fill 25 202 48 25 202 49 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 49 24 201 49 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 49 24 202 49 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 53 56 201 57 minecraft:dirt
execute if score #zs room matches 4 run fill 56 202 53 56 202 57 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 54 57 201 56 minecraft:dirt
execute if score #zs room matches 5 run fill 57 202 54 57 202 56 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 55 55 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 55 202 55 55 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 56 54 201 56 minecraft:dirt
execute if score #zs room matches 5 run fill 51 202 56 54 202 56 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 57 54 201 57 minecraft:dirt
execute if score #zs room matches 5 run fill 52 202 57 54 202 57 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 58 54 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 53 202 58 54 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 21 41 202 23 minecraft:dirt
execute if score #zs room matches 5 run fill 41 203 21 41 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 45 21 202 45 minecraft:dirt
execute if score #zs room matches 5 run fill 21 203 45 21 203 45 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 46 22 202 48 minecraft:dirt
execute if score #zs room matches 5 run fill 22 203 46 22 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 47 23 202 48 minecraft:dirt
execute if score #zs room matches 5 run fill 23 203 47 23 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 48 24 202 48 minecraft:dirt
execute if score #zs room matches 5 run fill 24 203 48 24 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 40 42 205 42 minecraft:andesite
execute if score #zs room matches 5 run fill 40 206 40 42 206 42 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 43 43 205 43 minecraft:andesite
execute if score #zs room matches 5 run fill 42 206 43 43 206 43 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 44 43 205 44 minecraft:stone
execute if score #zs room matches 5 run fill 42 206 44 43 206 44 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 35 44 207 35 minecraft:andesite
execute if score #zs room matches 5 run fill 43 208 35 44 208 35 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 46 21 207 47 minecraft:andesite
execute if score #zs room matches 5 run fill 21 208 46 21 208 47 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 47 28 207 47 minecraft:andesite
execute if score #zs room matches 5 run fill 27 208 47 28 208 47 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 36 44 207 36 minecraft:stone
execute if score #zs room matches 5 run fill 41 208 36 44 208 36 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 37 42 207 39 minecraft:stone
execute if score #zs room matches 5 run fill 41 208 37 42 208 39 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 48 21 207 48 minecraft:stone
execute if score #zs room matches 5 run fill 21 208 48 21 208 48 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 48 28 207 48 minecraft:stone
execute if score #zs room matches 5 run fill 27 208 48 28 208 48 minecraft:podzol
execute if score #zs room matches 5 run fill 48 186 29 53 199 37 minecraft:stone
execute if score #zs room matches 5 run fill 32 186 48 38 199 56 minecraft:stone
execute if score #zs room matches 6 run fill 20 186 52 29 199 56 minecraft:stone
execute if score #zs room matches 7 run fill 31 186 52 33 199 56 minecraft:stone
execute if score #zs room matches 7 run fill 37 186 52 40 199 56 minecraft:stone
execute if score #zs room matches 7 run fill 49 186 30 52 186 36 minecraft:dirt
execute if score #zs room matches 7 run fill 49 187 30 52 188 36 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill 49 189 30 52 201 36 minecraft:air
execute if score #zs room matches 7 run fill 33 186 49 37 186 55 minecraft:dirt
execute if score #zs room matches 7 run fill 33 187 49 37 188 55 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill 33 189 49 37 201 55 minecraft:air
execute if score #zs room matches 8 run fill 21 186 53 28 186 55 minecraft:dirt
execute if score #zs room matches 8 run fill 21 187 53 28 188 55 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 21 189 53 28 201 55 minecraft:air
execute if score #zs room matches 8 run fill 32 186 53 32 186 55 minecraft:dirt
execute if score #zs room matches 8 run fill 32 187 53 32 188 55 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 32 189 53 32 201 55 minecraft:air
execute if score #zs room matches 8 run fill 38 186 53 39 186 55 minecraft:dirt
execute if score #zs room matches 8 run fill 38 187 53 39 188 55 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 38 189 53 39 201 55 minecraft:air
execute if score #zs room matches 8 positioned 51 202 39 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned 55 203 44 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned 37 201 58 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned 52 202 55 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 8 positioned 40 201 49 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 8 positioned 21 201 52 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 8 positioned 48 201 27 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 8 positioned 43 202 24 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned 31 201 46 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 8 positioned 52 201 26 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 8 positioned 44 201 28 run function rlk:room/prop/p_boulder
execute if score #zs room matches 8 positioned 55 201 31 run function rlk:room/prop/p_hay
execute if score #zs room matches 8 positioned 40 201 56 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned 48 202 42 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 38 201 49 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 52 201 34 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 52 201 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 25 201 43 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 28 201 46 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 50 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 53 201 31 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 29 201 58 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 54 203 44 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 52 201 30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 40 201 49 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 39 201 44 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 54 203 44 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 49 201 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 31 201 43 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 58 202 56 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 57 201 24 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned 35 201 48 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 48 201 46 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 43 201 45 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 55 202 51 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 run setblock 21 209 46 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 27 209 48 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 28 209 47 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 40 207 42 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 41 209 36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 41 209 39 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 41 207 40 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 42 209 36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 42 209 38 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 42 207 40 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 42 207 41 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 42 207 42 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 42 207 43 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 42 207 44 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 43 209 36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 43 207 43 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 43 207 44 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 44 209 35 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 44 209 36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 positioned 43 201 48 run function rlk:room/prop/p_oak_big
execute if score #zs room matches 9 positioned 36 201 44 run function rlk:room/prop/p_birch
return 9
