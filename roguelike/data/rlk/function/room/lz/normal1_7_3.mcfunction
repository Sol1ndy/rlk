# 구역 건설 (normal1_7, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 39 210 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 21 39 210 39 minecraft:air
execute if score #zs room matches 3 run fill 21 209 21 39 209 39 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 40 39 210 59 minecraft:stone
execute if score #zs room matches 6 run fill 21 201 40 39 210 58 minecraft:air
execute if score #zs room matches 7 run fill 21 209 40 39 209 58 minecraft:light[level=15]
execute if score #zs room matches 8 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 9 run fill 40 201 20 59 210 39 minecraft:stone
execute if score #zs room matches 10 run fill 40 201 21 58 210 39 minecraft:air
execute if score #zs room matches 11 run fill 40 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 12 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 13 run fill 40 201 40 59 210 59 minecraft:stone
execute if score #zs room matches 14 run fill 40 201 40 58 210 58 minecraft:air
execute if score #zs room matches 15 run fill 40 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 16 run fill 43 200 55 45 200 56 minecraft:rooted_dirt
execute if score #zs room matches 17 run fill 21 200 47 23 200 50 minecraft:gravel
execute if score #zs room matches 18 run fill 22 200 48 24 200 51 minecraft:moss_block
execute if score #zs room matches 19 run fill 34 200 45 35 200 46 minecraft:moss_block
execute if score #zs room matches 20 run fill 21 200 51 23 200 53 minecraft:coarse_dirt
execute if score #zs room matches 21 run fill 28 200 55 29 200 57 minecraft:coarse_dirt
execute if score #zs room matches 22 run fill 43 200 39 47 200 41 minecraft:coarse_dirt
execute if score #zs room matches 23 run fill 22 200 37 25 200 40 minecraft:moss_block
execute if score #zs room matches 24 run fill 20 208 36 20 208 38 minecraft:mossy_cobblestone
execute if score #zs room matches 25 run fill 20 203 29 20 203 30 minecraft:andesite
execute if score #zs room matches 26 run fill 20 207 24 20 207 29 minecraft:tuff
execute if score #zs room matches 27 run fill 20 207 33 20 209 33 minecraft:granite
execute if score #zs room matches 28 run fill 22 208 20 24 208 20 minecraft:andesite
execute if score #zs room matches 29 run fill 39 209 20 39 209 20 minecraft:moss_block
execute if score #zs room matches 29 run fill 29 207 20 31 208 20 minecraft:andesite
execute if score #zs room matches 29 run fill 20 202 20 23 204 20 minecraft:andesite
execute if score #zs room matches 29 run fill 27 208 20 29 210 20 minecraft:cobblestone
execute if score #zs room matches 29 run fill 29 206 20 30 208 20 minecraft:moss_block
execute if score #zs room matches 29 run fill 20 203 41 20 206 46 minecraft:cobblestone
execute if score #zs room matches 29 run fill 20 201 45 20 203 48 minecraft:cobblestone
execute if score #zs room matches 29 run fill 20 208 49 20 208 53 minecraft:tuff
execute if score #zs room matches 29 run fill 24 210 59 26 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 29 run fill 27 205 59 30 207 59 minecraft:moss_block
execute if score #zs room matches 29 run fill 30 209 59 32 209 59 minecraft:moss_block
execute if score #zs room matches 29 run fill 33 210 59 33 210 59 minecraft:moss_block
execute if score #zs room matches 29 run fill 33 206 59 33 209 59 minecraft:granite
execute if score #zs room matches 29 run fill 59 206 31 59 207 34 minecraft:mossy_cobblestone
execute if score #zs room matches 29 run fill 59 205 28 59 207 32 minecraft:mossy_cobblestone
execute if score #zs room matches 29 run fill 59 201 33 59 204 33 minecraft:cobblestone
execute if score #zs room matches 29 run fill 59 209 36 59 210 37 minecraft:moss_block
execute if score #zs room matches 29 run fill 59 210 20 59 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 29 run fill 59 206 25 59 208 28 minecraft:andesite
execute if score #zs room matches 29 run fill 46 210 20 47 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 29 run fill 49 203 20 54 204 20 minecraft:mossy_cobblestone
execute if score #zs room matches 29 run fill 50 209 20 52 209 20 minecraft:moss_block
execute if score #zs room matches 29 run fill 50 209 20 52 209 20 minecraft:cobblestone
execute if score #zs room matches 29 run fill 59 201 56 59 201 58 minecraft:mossy_cobblestone
execute if score #zs room matches 29 run fill 59 208 47 59 210 52 minecraft:mossy_cobblestone
execute if score #zs room matches 29 run fill 59 208 54 59 210 57 minecraft:cobblestone
execute if score #zs room matches 29 run fill 59 209 40 59 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 29 run fill 59 208 57 59 210 58 minecraft:cobblestone
execute if score #zs room matches 29 run fill 43 206 59 45 208 59 minecraft:moss_block
execute if score #zs room matches 29 run fill 55 203 59 58 203 59 minecraft:moss_block
execute if score #zs room matches 29 run fill 43 210 59 47 210 59 minecraft:moss_block
execute if score #zs room matches 29 run fill 47 202 59 50 205 59 minecraft:andesite
execute if score #zs room matches 29 run fill 57 209 59 57 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 29 run fill 41 210 59 45 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 29 run fill 37 201 22 41 201 23 minecraft:podzol
execute if score #zs room matches 29 run fill 36 201 23 36 201 25 minecraft:podzol
execute if score #zs room matches 29 run fill 42 201 23 42 201 25 minecraft:podzol
execute if score #zs room matches 29 run fill 35 201 24 35 201 26 minecraft:podzol
execute if score #zs room matches 29 run fill 37 201 24 37 201 24 minecraft:podzol
execute if score #zs room matches 29 run fill 41 201 24 41 201 24 minecraft:podzol
execute if score #zs room matches 29 run fill 43 201 24 43 201 30 minecraft:podzol
execute if score #zs room matches 29 run fill 34 201 25 34 201 27 minecraft:podzol
execute if score #zs room matches 29 run fill 44 201 28 44 201 33 minecraft:podzol
execute if score #zs room matches 29 run fill 32 201 29 32 201 32 minecraft:podzol
execute if score #zs room matches 29 run fill 33 201 30 33 201 30 minecraft:podzol
execute if score #zs room matches 29 run fill 51 201 30 55 201 31 minecraft:podzol
execute if score #zs room matches 29 run fill 49 201 31 50 201 32 minecraft:podzol
execute if score #zs room matches 29 run fill 56 201 31 57 201 32 minecraft:podzol
execute if score #zs room matches 29 run fill 33 201 32 34 201 32 minecraft:podzol
execute if score #zs room matches 29 run fill 43 201 32 43 201 34 minecraft:podzol
execute if score #zs room matches 29 run fill 48 201 32 48 201 32 minecraft:podzol
execute if score #zs room matches 29 run fill 51 201 32 51 201 32 minecraft:podzol
execute if score #zs room matches 29 run fill 55 201 32 55 201 32 minecraft:podzol
execute if score #zs room matches 29 run fill 35 201 33 35 201 34 minecraft:podzol
execute if score #zs room matches 29 run fill 57 201 33 57 201 34 minecraft:podzol
execute if score #zs room matches 29 run fill 36 201 34 42 201 34 minecraft:podzol
execute if score #zs room matches 29 run fill 47 201 34 47 201 38 minecraft:podzol
execute if score #zs room matches 29 run fill 48 201 35 48 201 39 minecraft:podzol
execute if score #zs room matches 29 run fill 58 201 35 58 201 40 minecraft:podzol
execute if score #zs room matches 29 run fill 49 201 38 49 201 39 minecraft:podzol
execute if score #zs room matches 29 run fill 57 201 38 57 201 41 minecraft:podzol
execute if score #zs room matches 29 run fill 50 201 39 54 201 39 minecraft:podzol
execute if score #zs room matches 29 run fill 55 201 40 56 201 41 minecraft:podzol
execute if score #zs room matches 29 run fill 55 201 42 55 201 42 minecraft:podzol
execute if score #zs room matches 29 run fill 26 201 45 28 201 45 minecraft:podzol
execute if score #zs room matches 29 run fill 26 201 46 26 201 55 minecraft:podzol
execute if score #zs room matches 29 run fill 28 201 46 29 201 46 minecraft:podzol
execute if score #zs room matches 29 run fill 30 201 47 30 201 48 minecraft:podzol
execute if score #zs room matches 29 run fill 31 201 48 31 201 51 minecraft:podzol
execute if score #zs room matches 29 run fill 27 201 51 30 201 51 minecraft:podzol
execute if score #zs room matches 29 run fill 51 201 51 51 201 51 minecraft:podzol
execute if score #zs room matches 29 run fill 49 201 52 50 201 52 minecraft:podzol
execute if score #zs room matches 29 run fill 54 201 52 56 201 52 minecraft:podzol
execute if score #zs room matches 29 run fill 47 201 53 49 201 53 minecraft:podzol
execute if score #zs room matches 29 run fill 56 201 53 57 201 53 minecraft:podzol
execute if score #zs room matches 29 run fill 47 201 54 48 201 54 minecraft:podzol
execute if score #zs room matches 29 run fill 57 201 54 57 201 55 minecraft:podzol
execute if score #zs room matches 29 run fill 46 201 55 47 201 55 minecraft:podzol
execute if score #zs room matches 29 run fill 58 201 55 58 201 58 minecraft:podzol
execute if score #zs room matches 29 run fill 46 201 56 46 201 58 minecraft:podzol
execute if score #zs room matches 29 run fill 45 201 57 45 201 58 minecraft:podzol
execute if score #zs room matches 29 run fill 38 201 24 40 201 27 minecraft:dirt
execute if score #zs room matches 29 run fill 38 202 24 40 202 27 minecraft:podzol
execute if score #zs room matches 29 run fill 37 201 25 37 201 27 minecraft:dirt
execute if score #zs room matches 29 run fill 37 202 25 37 202 27 minecraft:podzol
execute if score #zs room matches 29 run fill 41 201 25 41 201 29 minecraft:dirt
execute if score #zs room matches 29 run fill 41 202 25 41 202 29 minecraft:podzol
execute if score #zs room matches 29 run fill 36 201 26 36 201 28 minecraft:dirt
execute if score #zs room matches 29 run fill 36 202 26 36 202 28 minecraft:podzol
execute if score #zs room matches 29 run fill 42 201 26 42 201 33 minecraft:dirt
execute if score #zs room matches 29 run fill 42 202 26 42 202 33 minecraft:podzol
execute if score #zs room matches 30 run fill 35 201 27 35 201 29 minecraft:dirt
execute if score #zs room matches 30 run fill 35 202 27 35 202 29 minecraft:podzol
execute if score #zs room matches 30 run fill 40 201 28 40 201 28 minecraft:dirt
execute if score #zs room matches 30 run fill 40 202 28 40 202 28 minecraft:podzol
execute if score #zs room matches 30 run fill 34 201 30 34 201 31 minecraft:dirt
execute if score #zs room matches 30 run fill 34 202 30 34 202 31 minecraft:podzol
execute if score #zs room matches 30 run fill 33 201 31 33 201 31 minecraft:dirt
execute if score #zs room matches 30 run fill 33 202 31 33 202 31 minecraft:podzol
execute if score #zs room matches 30 run fill 43 201 31 43 201 31 minecraft:dirt
execute if score #zs room matches 30 run fill 43 202 31 43 202 31 minecraft:podzol
execute if score #zs room matches 30 run fill 35 201 32 35 201 32 minecraft:dirt
execute if score #zs room matches 30 run fill 35 202 32 35 202 32 minecraft:podzol
execute if score #zs room matches 30 run fill 52 201 32 54 201 38 minecraft:dirt
execute if score #zs room matches 30 run fill 52 202 32 54 202 38 minecraft:podzol
execute if score #zs room matches 30 run fill 36 201 33 41 201 33 minecraft:dirt
execute if score #zs room matches 30 run fill 36 202 33 41 202 33 minecraft:podzol
execute if score #zs room matches 30 run fill 50 201 33 51 201 38 minecraft:dirt
execute if score #zs room matches 30 run fill 50 202 33 51 202 38 minecraft:podzol
execute if score #zs room matches 30 run fill 55 201 33 56 201 39 minecraft:dirt
execute if score #zs room matches 30 run fill 55 202 33 56 202 39 minecraft:podzol
execute if score #zs room matches 30 run fill 49 201 35 49 201 37 minecraft:dirt
execute if score #zs room matches 30 run fill 49 202 35 49 202 37 minecraft:podzol
execute if score #zs room matches 30 run fill 57 201 35 57 201 37 minecraft:dirt
execute if score #zs room matches 30 run fill 57 202 35 57 202 37 minecraft:podzol
execute if score #zs room matches 30 run fill 27 201 46 27 201 48 minecraft:dirt
execute if score #zs room matches 30 run fill 27 202 46 27 202 48 minecraft:podzol
execute if score #zs room matches 30 run fill 28 201 47 29 201 48 minecraft:dirt
execute if score #zs room matches 30 run fill 28 202 47 29 202 48 minecraft:podzol
execute if score #zs room matches 30 run fill 29 201 49 30 201 50 minecraft:dirt
execute if score #zs room matches 30 run fill 29 202 49 30 202 50 minecraft:podzol
execute if score #zs room matches 30 run fill 50 201 53 50 201 54 minecraft:dirt
execute if score #zs room matches 30 run fill 50 202 53 50 202 54 minecraft:podzol
execute if score #zs room matches 30 run fill 53 201 53 55 201 54 minecraft:dirt
execute if score #zs room matches 30 run fill 53 202 53 55 202 54 minecraft:podzol
execute if score #zs room matches 30 run fill 49 201 54 49 201 55 minecraft:dirt
execute if score #zs room matches 30 run fill 49 202 54 49 202 55 minecraft:podzol
execute if score #zs room matches 30 run fill 51 201 54 52 201 54 minecraft:dirt
execute if score #zs room matches 30 run fill 51 202 54 52 202 54 minecraft:podzol
execute if score #zs room matches 30 run fill 56 201 54 56 201 58 minecraft:dirt
execute if score #zs room matches 30 run fill 56 202 54 56 202 58 minecraft:podzol
execute if score #zs room matches 30 run fill 48 201 55 48 201 58 minecraft:dirt
execute if score #zs room matches 30 run fill 48 202 55 48 202 58 minecraft:podzol
execute if score #zs room matches 30 run fill 55 201 55 55 201 55 minecraft:dirt
execute if score #zs room matches 30 run fill 55 202 55 55 202 55 minecraft:podzol
execute if score #zs room matches 30 run fill 47 201 56 47 201 58 minecraft:dirt
execute if score #zs room matches 30 run fill 47 202 56 47 202 58 minecraft:podzol
execute if score #zs room matches 30 run fill 57 201 56 57 201 58 minecraft:dirt
execute if score #zs room matches 30 run fill 57 202 56 57 202 58 minecraft:podzol
execute if score #zs room matches 30 run fill 37 201 28 39 202 32 minecraft:dirt
execute if score #zs room matches 30 run fill 37 203 28 39 203 32 minecraft:podzol
execute if score #zs room matches 30 run fill 36 201 29 36 202 32 minecraft:dirt
execute if score #zs room matches 30 run fill 36 203 29 36 203 32 minecraft:podzol
execute if score #zs room matches 30 run fill 40 201 29 40 202 32 minecraft:dirt
execute if score #zs room matches 30 run fill 40 203 29 40 203 32 minecraft:podzol
execute if score #zs room matches 30 run fill 35 201 30 35 202 31 minecraft:dirt
execute if score #zs room matches 30 run fill 35 203 30 35 203 31 minecraft:podzol
execute if score #zs room matches 30 run fill 41 201 30 41 202 32 minecraft:dirt
execute if score #zs room matches 30 run fill 41 203 30 41 203 32 minecraft:podzol
execute if score #zs room matches 30 run fill 50 201 55 54 202 58 minecraft:dirt
execute if score #zs room matches 30 run fill 50 203 55 54 203 58 minecraft:podzol
execute if score #zs room matches 30 run fill 49 201 56 49 202 58 minecraft:dirt
execute if score #zs room matches 30 run fill 49 203 56 49 203 58 minecraft:podzol
execute if score #zs room matches 30 run fill 55 201 56 55 202 58 minecraft:dirt
execute if score #zs room matches 30 run fill 55 203 56 55 203 58 minecraft:podzol
execute if score #zs room matches 30 run fill 27 201 21 29 206 22 minecraft:stone
execute if score #zs room matches 30 run fill 27 207 21 29 207 22 minecraft:podzol
execute if score #zs room matches 30 run fill 48 201 34 49 207 34 minecraft:andesite
execute if score #zs room matches 30 run fill 48 208 34 49 208 34 minecraft:podzol
execute if score #zs room matches 30 run fill 52 201 51 53 207 51 minecraft:andesite
execute if score #zs room matches 30 run fill 52 208 51 53 208 51 minecraft:podzol
execute if score #zs room matches 30 run fill 33 201 28 34 207 29 minecraft:stone
execute if score #zs room matches 30 run fill 33 208 28 34 208 29 minecraft:podzol
execute if score #zs room matches 30 run fill 58 201 29 58 207 34 minecraft:stone
execute if score #zs room matches 30 run fill 58 208 29 58 208 34 minecraft:podzol
execute if score #zs room matches 30 run fill 48 201 33 49 207 33 minecraft:stone
execute if score #zs room matches 30 run fill 48 208 33 49 208 33 minecraft:podzol
execute if score #zs room matches 30 run fill 27 201 49 28 207 50 minecraft:stone
execute if score #zs room matches 30 run fill 27 208 49 28 208 50 minecraft:podzol
execute if score #zs room matches 30 run fill 51 201 52 53 207 52 minecraft:stone
execute if score #zs room matches 30 run fill 51 208 52 53 208 52 minecraft:podzol
execute if score #zs room matches 30 run fill 51 201 53 52 207 53 minecraft:stone
execute if score #zs room matches 30 run fill 51 208 53 52 208 53 minecraft:podzol
execute if score #zs room matches 30 positioned 34 201 35 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 30 positioned 53 201 21 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 30 positioned 24 201 25 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 30 positioned 29 201 27 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 30 positioned 30 201 57 run function rlk:room/prop/p_boulder
execute if score #zs room matches 30 positioned 27 201 41 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 30 positioned 51 201 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 30 positioned 21 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 30 positioned 52 202 30 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 30 positioned 39 201 56 run function rlk:room/prop/p_grass
execute if score #zs room matches 30 positioned 56 201 48 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 30 positioned 56 201 44 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 30 positioned 38 201 41 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 30 positioned 26 202 51 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 30 positioned 42 201 41 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 30 positioned 51 203 35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 30 positioned 41 201 38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 30 positioned 39 202 22 run function rlk:room/prop/p_grass
execute if score #zs room matches 30 positioned 50 201 46 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 30 positioned 47 201 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 30 positioned 40 201 37 run function rlk:room/prop/p_grass
execute if score #zs room matches 30 positioned 38 201 49 run function rlk:room/prop/p_grass
execute if score #zs room matches 30 positioned 53 203 38 run function rlk:room/prop/p_litter
execute if score #zs room matches 30 positioned 43 201 35 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 30 positioned 48 201 47 run function rlk:room/prop/p_litter
execute if score #zs room matches 30 positioned 45 201 49 run function rlk:room/prop/p_litter
execute if score #zs room matches 30 positioned 36 201 42 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 30 positioned 37 202 24 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 30 positioned 50 201 47 run function rlk:room/prop/p_grass
execute if score #zs room matches 30 positioned 52 201 50 run function rlk:room/prop/p_litter
execute if score #zs room matches 30 positioned 42 203 30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 30 positioned 38 201 50 run function rlk:room/prop/p_grass
execute if score #zs room matches 30 positioned 33 201 51 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 30 positioned 24 201 40 run function rlk:room/prop/p_litter
execute if score #zs room matches 30 positioned 41 203 29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 30 positioned 31 202 48 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 30 run setblock 27 208 21 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 27 209 50 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 58 209 30 minecraft:short_grass keep
execute if score #zs room matches 30 run setblock 52 209 52 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 48 209 33 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 53 209 52 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 33 209 28 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 28 208 21 minecraft:short_grass keep
execute if score #zs room matches 30 run setblock 28 209 50 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 29 208 21 minecraft:short_grass keep
execute if score #zs room matches 30 run setblock 58 209 34 minecraft:short_grass keep
execute if score #zs room matches 30 run setblock 48 209 34 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 27 208 22 minecraft:short_grass keep
execute if score #zs room matches 30 run setblock 52 209 53 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 34 209 29 minecraft:short_grass keep
execute if score #zs room matches 30 run setblock 52 209 51 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 28 208 22 minecraft:short_grass keep
execute if score #zs room matches 30 run setblock 58 209 29 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 51 209 52 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 28 209 49 minecraft:short_grass keep
execute if score #zs room matches 31 positioned 54 201 47 run function rlk:room/prop/p_birch
execute if score #zs room matches 31 positioned 40 201 55 run function rlk:room/prop/p_oak
return 31
