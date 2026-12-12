# 구역 건설 (normal2_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 20 39 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 21 39 208 38 minecraft:air
execute if score #zs room matches 2 run fill 20 209 21 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 21 58 208 38 minecraft:air
execute if score #zs room matches 4 run fill 40 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 18 200 30 21 200 33 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 12 200 32 13 200 35 minecraft:gravel
execute if score #zs room matches 4 run fill 6 200 25 7 200 28 minecraft:gravel
execute if score #zs room matches 4 run fill 56 200 26 58 200 29 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 32 200 26 33 200 27 minecraft:gravel
execute if score #zs room matches 4 run fill 0 203 27 0 206 30 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 206 26 0 209 29 minecraft:andesite
execute if score #zs room matches 4 run fill 0 202 28 0 202 28 minecraft:andesite
execute if score #zs room matches 4 run fill 0 210 33 0 210 37 minecraft:cobblestone
execute if score #zs room matches 4 run fill 5 206 20 9 209 20 minecraft:andesite
execute if score #zs room matches 4 run fill 7 210 20 11 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 1 208 20 4 210 20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 209 39 19 210 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 11 209 39 14 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 2 202 39 5 205 39 minecraft:andesite
execute if score #zs room matches 4 run fill 37 206 20 37 207 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 27 210 20 29 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 31 210 20 35 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 32 208 20 33 209 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 38 209 20 39 210 20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 38 202 39 38 203 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 21 204 39 23 206 39 minecraft:andesite
execute if score #zs room matches 4 run fill 21 209 39 24 210 39 minecraft:andesite
execute if score #zs room matches 4 run fill 32 205 39 37 205 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 59 210 30 59 210 31 minecraft:andesite
execute if score #zs room matches 4 run fill 59 201 34 59 203 39 minecraft:andesite
execute if score #zs room matches 4 run fill 59 209 27 59 210 29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 205 30 59 208 30 minecraft:andesite
execute if score #zs room matches 4 run fill 59 201 27 59 204 30 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 44 209 20 44 210 20 minecraft:andesite
execute if score #zs room matches 4 run fill 47 207 20 51 210 20 minecraft:andesite
execute if score #zs room matches 4 run fill 40 208 20 41 210 20 minecraft:andesite
execute if score #zs room matches 4 run fill 54 202 20 56 204 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 206 20 59 207 20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 42 210 39 47 210 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 57 210 39 57 210 39 minecraft:andesite
execute if score #zs room matches 4 run fill 43 205 39 48 207 39 minecraft:andesite
execute if score #zs room matches 4 run fill 41 210 39 45 210 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 4 run fill 20 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 21 39 210 38 minecraft:air
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 21 58 210 38 minecraft:air
execute if score #zs room matches 5 run fill 16 201 21 16 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 21 22 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 21 39 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 22 39 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 23 35 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 24 21 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 24 34 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 25 20 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 25 33 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 26 15 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 26 19 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 26 35 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 27 53 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 29 45 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 30 36 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 31 39 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 32 44 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 33 43 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 21 20 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 21 20 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 22 38 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 22 38 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 23 36 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 23 36 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 24 35 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 24 35 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 24 38 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 24 38 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 25 19 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 25 19 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 26 36 201 29 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 26 36 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 28 52 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill 52 202 28 52 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 29 37 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 29 37 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 29 39 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 29 39 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 28 51 201 28 minecraft:stone
execute if score #zs room matches 5 run fill 51 202 28 51 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 28 53 201 28 minecraft:stone
execute if score #zs room matches 5 run fill 53 202 28 53 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 29 50 202 29 minecraft:andesite
execute if score #zs room matches 5 run fill 50 203 29 50 203 29 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 29 54 202 29 minecraft:andesite
execute if score #zs room matches 5 run fill 54 203 29 54 203 29 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 32 54 202 34 minecraft:andesite
execute if score #zs room matches 5 run fill 54 203 32 54 203 34 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 34 53 202 34 minecraft:andesite
execute if score #zs room matches 5 run fill 50 203 34 53 203 34 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 24 37 202 28 minecraft:dirt
execute if score #zs room matches 5 run fill 37 203 24 37 203 28 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 25 36 202 25 minecraft:dirt
execute if score #zs room matches 5 run fill 36 203 25 36 203 25 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 29 53 202 33 minecraft:stone
execute if score #zs room matches 5 run fill 51 203 29 53 203 33 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 30 50 202 33 minecraft:stone
execute if score #zs room matches 5 run fill 50 203 30 50 203 33 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 30 54 202 31 minecraft:stone
execute if score #zs room matches 5 run fill 54 203 30 54 203 31 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 31 2 205 33 minecraft:andesite
execute if score #zs room matches 5 run fill 1 206 31 2 206 33 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 34 2 205 36 minecraft:stone
execute if score #zs room matches 5 run fill 1 206 34 2 206 36 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 21 36 206 22 minecraft:andesite
execute if score #zs room matches 5 run fill 36 207 21 36 207 22 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 21 35 206 22 minecraft:stone
execute if score #zs room matches 5 run fill 31 207 21 35 207 22 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 23 53 206 24 minecraft:stone
execute if score #zs room matches 5 run fill 52 207 23 53 207 24 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 24 51 206 25 minecraft:stone
execute if score #zs room matches 5 run fill 51 207 24 51 207 25 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 25 52 206 25 minecraft:stone
execute if score #zs room matches 5 run fill 52 207 25 52 207 25 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 32 7 207 33 minecraft:andesite
execute if score #zs room matches 5 run fill 6 208 32 7 208 33 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 24 23 207 25 minecraft:stone
execute if score #zs room matches 5 run fill 22 208 24 23 208 25 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 29 23 207 31 minecraft:stone
execute if score #zs room matches 5 run fill 23 208 29 23 208 31 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 30 22 207 30 minecraft:stone
execute if score #zs room matches 5 run fill 22 208 30 22 208 30 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 30 24 207 30 minecraft:stone
execute if score #zs room matches 5 run fill 24 208 30 24 208 30 minecraft:podzol
execute if score #zs room matches 5 positioned 8 201 26 run function rlk:room/prop/p_crates
execute if score #zs room matches 5 positioned 32 201 35 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 5 positioned 57 201 31 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 5 positioned 10 201 28 run function rlk:room/prop/p_hay
execute if score #zs room matches 5 positioned 11 201 34 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 5 positioned 50 201 35 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned 40 201 38 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 5 positioned 27 201 21 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 5 positioned 42 201 27 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 5 positioned 18 201 28 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 5 positioned 33 201 37 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 51 201 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 49 201 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 49 201 32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 58 201 30 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 6 201 34 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 21 201 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 13 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 42 202 30 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 12 201 22 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 22 201 38 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 30 201 30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 37 203 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 37 201 36 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 46 201 34 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 29 201 33 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 27 201 36 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 22 201 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 30 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 55 201 36 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 18 203 21 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 49 201 32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 run setblock 1 207 32 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 1 207 33 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 1 207 35 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 1 207 36 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 2 207 31 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 2 207 32 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 2 207 33 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 2 207 34 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 2 207 35 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 2 207 36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 6 209 32 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 6 209 33 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 7 209 32 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 22 209 24 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 22 209 25 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 22 209 30 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 23 209 24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 23 209 30 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 23 209 31 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 31 208 21 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 31 208 22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 32 208 22 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 33 208 22 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 34 208 21 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 34 208 22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 35 208 21 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 36 208 21 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 36 208 22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 51 208 24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 52 208 25 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 53 208 24 minecraft:short_grass keep
execute if score #zs room matches 6 positioned 44 201 36 run function rlk:room/prop/p_birch
return 6
