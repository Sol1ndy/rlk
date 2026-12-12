# 구역 건설 (first0_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 20 38 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 21 38 208 39 minecraft:air
execute if score #zs room matches 2 run fill 20 209 21 38 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 59 39 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 40 39 208 58 minecraft:air
execute if score #zs room matches 3 run fill 21 209 40 39 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 40 58 209 40 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 41 58 208 58 minecraft:air
execute if score #zs room matches 5 run fill 40 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 26 200 37 27 200 39 minecraft:gravel
execute if score #zs room matches 5 run fill 46 200 49 50 200 51 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 37 200 44 41 200 45 minecraft:moss_block
execute if score #zs room matches 5 run fill 49 200 50 52 200 51 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 33 200 29 34 200 31 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 12 200 32 14 200 33 minecraft:gravel
execute if score #zs room matches 5 run fill 7 200 22 10 200 24 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 0 210 26 0 210 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 205 26 0 206 27 minecraft:tuff
execute if score #zs room matches 5 run fill 0 204 20 0 204 23 minecraft:cobblestone
execute if score #zs room matches 5 run fill 15 209 20 18 210 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 9 206 20 11 206 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 12 209 20 17 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 14 201 20 16 203 20 minecraft:tuff
execute if score #zs room matches 5 run fill 2 210 20 6 210 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 7 210 20 9 210 20 minecraft:andesite
execute if score #zs room matches 5 run fill 15 209 39 19 210 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 1 208 39 3 209 39 minecraft:andesite
execute if score #zs room matches 5 run fill 14 204 39 19 204 39 minecraft:granite
execute if score #zs room matches 5 run fill 1 206 39 2 208 39 minecraft:tuff
execute if score #zs room matches 5 run fill 7 203 39 8 204 39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 39 204 28 39 205 28 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 208 30 39 208 34 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 39 209 32 39 210 32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 206 25 39 208 28 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 31 206 20 36 207 20 minecraft:andesite
execute if score #zs room matches 5 run fill 30 201 20 35 202 20 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 36 209 20 37 210 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 209 40 20 210 41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 204 51 20 206 52 minecraft:andesite
execute if score #zs room matches 5 run fill 20 210 54 20 210 58 minecraft:tuff
execute if score #zs room matches 5 run fill 25 210 59 28 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 26 202 59 29 204 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 30 210 59 34 210 59 minecraft:andesite
execute if score #zs room matches 5 run fill 59 209 46 59 210 49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 208 42 59 210 42 minecraft:andesite
execute if score #zs room matches 5 run fill 59 201 48 59 201 52 minecraft:moss_block
execute if score #zs room matches 5 run fill 48 206 40 49 208 40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 54 203 40 54 205 40 minecraft:moss_block
execute if score #zs room matches 5 run fill 54 206 40 55 209 40 minecraft:andesite
execute if score #zs room matches 5 run fill 52 205 40 57 207 40 minecraft:moss_block
execute if score #zs room matches 5 run fill 48 204 40 52 204 40 minecraft:tuff
execute if score #zs room matches 5 run fill 56 205 40 56 207 40 minecraft:moss_block
execute if score #zs room matches 5 run fill 51 207 59 54 210 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 44 209 59 47 210 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 44 209 59 45 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 21 38 210 39 minecraft:air
execute if score #zs room matches 5 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 59 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 40 39 210 58 minecraft:air
execute if score #zs room matches 5 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 41 58 210 58 minecraft:air
execute if score #zs room matches 5 run fill 16 201 21 16 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 21 23 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 23 3 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 25 2 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 26 15 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 26 25 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 27 12 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 27 24 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 28 13 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 28 23 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 29 11 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 29 21 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 30 22 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 41 49 201 44 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 41 55 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 42 54 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 43 51 201 47 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 44 50 201 44 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 48 32 201 48 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 49 27 201 49 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 49 32 201 54 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 50 26 201 54 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 55 39 201 56 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 56 32 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 57 38 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 21 18 201 22 minecraft:dirt
execute if score #zs room matches 6 run fill 17 202 21 18 202 22 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 21 22 201 29 minecraft:dirt
execute if score #zs room matches 6 run fill 22 202 21 22 202 29 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 23 17 201 25 minecraft:dirt
execute if score #zs room matches 6 run fill 17 202 23 17 202 25 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 26 3 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 26 3 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 26 16 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill 16 202 26 16 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 26 23 201 27 minecraft:dirt
execute if score #zs room matches 6 run fill 23 202 26 23 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 27 11 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 27 11 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 27 15 201 27 minecraft:dirt
execute if score #zs room matches 6 run fill 13 202 27 15 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 28 21 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill 14 202 28 21 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 41 50 201 43 minecraft:dirt
execute if score #zs room matches 6 run fill 50 202 41 50 202 43 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 41 54 201 41 minecraft:dirt
execute if score #zs room matches 6 run fill 52 202 41 54 202 41 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 42 51 201 42 minecraft:dirt
execute if score #zs room matches 6 run fill 51 202 42 51 202 42 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 49 31 201 49 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 49 31 202 49 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 50 28 201 50 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 50 28 202 50 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 50 31 201 55 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 50 31 202 55 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 51 27 201 53 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 51 27 202 53 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 54 28 201 54 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 54 28 202 54 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 55 30 201 55 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 55 30 202 55 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 55 32 201 55 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 55 32 202 55 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 21 21 202 27 minecraft:dirt
execute if score #zs room matches 6 run fill 19 203 21 21 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 23 18 202 27 minecraft:dirt
execute if score #zs room matches 6 run fill 18 203 23 18 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 26 17 202 27 minecraft:dirt
execute if score #zs room matches 6 run fill 17 203 26 17 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 27 16 202 27 minecraft:dirt
execute if score #zs room matches 6 run fill 16 203 27 16 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 41 51 202 41 minecraft:dirt
execute if score #zs room matches 6 run fill 51 203 41 51 203 41 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 50 30 202 54 minecraft:dirt
execute if score #zs room matches 6 run fill 29 203 50 30 203 54 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 51 28 202 53 minecraft:dirt
execute if score #zs room matches 6 run fill 28 203 51 28 203 53 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 34 38 205 35 minecraft:andesite
execute if score #zs room matches 6 run fill 38 206 34 38 206 35 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 36 38 205 36 minecraft:stone
execute if score #zs room matches 6 run fill 38 206 36 38 206 36 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 54 27 207 55 minecraft:andesite
execute if score #zs room matches 6 run fill 27 208 54 27 208 55 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 55 28 207 55 minecraft:andesite
execute if score #zs room matches 6 run fill 28 208 55 28 208 55 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 55 26 207 55 minecraft:stone
execute if score #zs room matches 6 run fill 26 208 55 26 208 55 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 56 27 207 56 minecraft:stone
execute if score #zs room matches 6 run fill 27 208 56 27 208 56 minecraft:podzol
execute if score #zs room matches 6 run fill 0 186 31 6 199 37 minecraft:stone
execute if score #zs room matches 7 run fill 8 186 31 20 199 37 minecraft:stone
execute if score #zs room matches 8 run fill 43 186 40 47 199 52 minecraft:stone
execute if score #zs room matches 8 run fill 41 186 46 44 199 52 minecraft:stone
execute if score #zs room matches 9 run fill 46 186 46 49 199 52 minecraft:stone
execute if score #zs room matches 9 run fill 43 186 53 47 199 59 minecraft:stone
execute if score #zs room matches 9 run fill 1 186 32 5 186 36 minecraft:dirt
execute if score #zs room matches 9 run fill 1 187 32 5 188 36 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill 1 189 32 5 201 36 minecraft:air
execute if score #zs room matches 10 run fill 9 186 32 19 186 36 minecraft:dirt
execute if score #zs room matches 10 run fill 9 187 32 19 188 36 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill 9 189 32 19 201 36 minecraft:air
execute if score #zs room matches 10 run fill 44 186 41 46 186 51 minecraft:dirt
execute if score #zs room matches 10 run fill 44 187 41 46 188 51 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill 44 189 41 46 201 51 minecraft:air
execute if score #zs room matches 11 run fill 42 186 47 43 186 51 minecraft:dirt
execute if score #zs room matches 11 run fill 42 187 47 43 188 51 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 11 run fill 42 189 47 43 201 51 minecraft:air
execute if score #zs room matches 11 run fill 47 186 47 48 186 51 minecraft:dirt
execute if score #zs room matches 11 run fill 47 187 47 48 188 51 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 11 run fill 47 189 47 48 201 51 minecraft:air
execute if score #zs room matches 11 run fill 44 186 54 46 186 58 minecraft:dirt
execute if score #zs room matches 11 run fill 44 187 54 46 188 58 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 11 run fill 44 189 54 46 201 58 minecraft:air
execute if score #zs room matches 11 positioned 20 201 34 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 11 positioned 29 201 42 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 11 positioned 12 201 31 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 11 positioned 23 201 48 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 11 positioned 26 201 41 run function rlk:room/prop/p_crates
execute if score #zs room matches 11 positioned 50 201 52 run function rlk:room/prop/p_lantern
execute if score #zs room matches 11 positioned 38 201 43 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 11 positioned 35 201 35 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 11 positioned 23 201 33 run function rlk:room/prop/p_boulder
execute if score #zs room matches 11 positioned 37 201 54 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 11 positioned 36 201 46 run function rlk:room/prop/p_hay
execute if score #zs room matches 11 positioned 32 201 38 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 11 positioned 28 204 51 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 11 positioned 54 201 45 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 33 201 32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 10 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 21 201 51 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 39 201 42 run function rlk:room/prop/p_litter
execute if score #zs room matches 11 positioned 33 201 42 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 28 204 52 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 11 positioned 40 201 51 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 43 201 57 run function rlk:room/prop/p_litter
execute if score #zs room matches 11 positioned 11 203 27 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 11 positioned 3 201 35 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 11 positioned 25 202 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 10 203 27 run function rlk:room/prop/p_litter
execute if score #zs room matches 11 positioned 55 201 54 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 43 201 46 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 37 201 26 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 32 201 26 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 11 positioned 2 202 25 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 27 201 58 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 42 201 58 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 14 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 46 201 41 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 23 201 52 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 34 201 33 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 11 positioned 1 201 29 run function rlk:room/prop/p_litter
execute if score #zs room matches 11 positioned 42 201 57 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 11 run setblock 27 209 54 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 27 209 55 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 27 209 56 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 38 207 34 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 12 positioned 53 201 51 run function rlk:room/prop/p_oak_big
execute if score #zs room matches 12 positioned 27 201 44 run function rlk:room/prop/p_oak
execute if score #zs room matches 12 positioned 55 201 55 run function rlk:room/prop/p_oak
execute if score #zs room matches 12 positioned 29 201 38 run function rlk:room/prop/p_oak
return 12
