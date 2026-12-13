# 구역 건설 (normal9_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 18 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 59 19 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 40 19 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 40 19 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 40 38 209 40 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 41 38 208 58 minecraft:air
execute if score #zs room matches 4 run fill 20 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 1 200 34 2 200 36 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 14 200 55 16 200 56 minecraft:gravel
execute if score #zs room matches 4 run fill 20 200 41 22 200 44 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 200 22 12 200 24 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 7 200 34 9 200 36 minecraft:gravel
execute if score #zs room matches 4 run fill 9 200 32 12 200 34 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 0 209 35 0 210 35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 33 0 210 33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 20 0 210 24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 202 33 0 204 35 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 205 28 19 206 32 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 209 30 19 210 32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 210 20 17 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 6 207 20 10 208 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 5 203 20 6 205 20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 3 203 20 7 206 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 6 210 20 11 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 206 44 0 209 49 minecraft:andesite
execute if score #zs room matches 4 run fill 0 201 43 0 204 48 minecraft:granite
execute if score #zs room matches 4 run fill 0 208 55 0 208 56 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 205 49 0 208 52 minecraft:andesite
execute if score #zs room matches 4 run fill 11 201 59 14 201 59 minecraft:granite
execute if score #zs room matches 4 run fill 9 205 59 13 207 59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 12 209 59 13 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 41 39 210 43 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 203 46 39 203 51 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 201 48 39 201 50 minecraft:tuff
execute if score #zs room matches 4 run fill 39 207 43 39 208 45 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 206 47 39 209 47 minecraft:granite
execute if score #zs room matches 4 run fill 26 201 40 29 203 40 minecraft:moss_block
execute if score #zs room matches 4 run fill 31 210 40 33 210 40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 26 210 40 31 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 32 208 40 32 210 40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 24 204 59 27 206 59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 30 205 59 35 206 59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 30 206 59 30 207 59 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 21 18 210 39 minecraft:air
execute if score #zs room matches 4 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 59 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 40 19 210 58 minecraft:air
execute if score #zs room matches 4 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 41 38 210 58 minecraft:air
execute if score #zs room matches 4 run fill 6 201 21 6 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 23 4 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 24 5 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 41 13 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 42 8 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 42 14 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 45 13 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 46 27 201 46 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 47 31 201 47 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 48 31 201 57 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 49 22 201 49 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 50 20 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 51 19 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 52 18 201 56 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 52 29 201 56 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 55 35 201 55 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 56 34 201 56 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 57 19 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 57 27 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 57 29 201 57 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 57 33 201 57 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 58 20 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 58 26 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 47 27 201 47 minecraft:andesite
execute if score #zs room matches 5 run fill 27 202 47 27 202 47 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 21 5 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 21 5 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 22 3 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 22 3 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 23 5 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 23 5 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 42 13 201 42 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 42 13 202 42 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 43 9 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 43 9 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 44 11 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 44 11 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 47 26 201 47 minecraft:dirt
execute if score #zs room matches 5 run fill 26 202 47 26 202 47 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 50 22 201 51 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 50 22 202 51 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 51 20 201 57 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 51 20 202 57 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 52 19 201 56 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 52 19 202 56 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 52 27 201 56 minecraft:dirt
execute if score #zs room matches 5 run fill 26 202 52 27 202 56 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 57 26 201 57 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 57 26 202 57 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 58 25 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 58 25 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 47 25 201 47 minecraft:stone
execute if score #zs room matches 5 run fill 25 202 47 25 202 47 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 50 23 202 51 minecraft:andesite
execute if score #zs room matches 5 run fill 23 203 50 23 203 51 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 21 3 202 21 minecraft:dirt
execute if score #zs room matches 5 run fill 1 203 21 3 203 21 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 43 11 202 43 minecraft:dirt
execute if score #zs room matches 5 run fill 10 203 43 11 203 43 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 52 25 202 56 minecraft:dirt
execute if score #zs room matches 5 run fill 21 203 52 25 203 56 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 48 29 202 49 minecraft:stone
execute if score #zs room matches 5 run fill 23 203 48 29 203 49 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 50 29 202 51 minecraft:stone
execute if score #zs room matches 5 run fill 24 203 50 29 203 51 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 32 18 205 33 minecraft:andesite
execute if score #zs room matches 5 run fill 18 206 32 18 206 33 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 31 18 205 31 minecraft:stone
execute if score #zs room matches 5 run fill 18 206 31 18 206 31 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 34 18 205 35 minecraft:stone
execute if score #zs room matches 5 run fill 18 206 34 18 206 35 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 58 17 207 58 minecraft:andesite
execute if score #zs room matches 5 run fill 15 208 58 17 208 58 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 43 13 207 44 minecraft:stone
execute if score #zs room matches 5 run fill 12 208 43 13 208 44 minecraft:podzol
execute if score #zs room matches 5 run fill 10 186 20 19 199 26 minecraft:stone
execute if score #zs room matches 6 run fill 8 186 27 13 199 32 minecraft:stone
execute if score #zs room matches 6 run fill 11 186 21 18 186 25 minecraft:dirt
execute if score #zs room matches 6 run fill 11 187 21 18 188 25 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill 11 189 21 18 201 25 minecraft:air
execute if score #zs room matches 7 run fill 9 186 28 12 186 31 minecraft:dirt
execute if score #zs room matches 7 run fill 9 187 28 12 188 31 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill 9 189 28 12 201 31 minecraft:air
execute if score #zs room matches 7 positioned 4 201 44 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned 3 201 39 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 7 positioned 12 201 56 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 7 positioned 35 201 47 run function rlk:room/prop/p_boulder
execute if score #zs room matches 7 positioned 14 201 26 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 7 positioned 18 201 44 run function rlk:room/prop/p_lantern
execute if score #zs room matches 7 positioned 15 201 52 run function rlk:room/prop/p_boulder
execute if score #zs room matches 7 positioned 20 201 43 run function rlk:room/prop/p_lantern
execute if score #zs room matches 7 positioned 6 201 25 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 7 positioned 19 201 46 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned 16 201 37 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 7 positioned 13 201 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 2 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 3 201 40 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 33 201 48 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 8 201 23 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 11 201 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 5 203 22 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 1 201 37 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 32 202 56 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 1 202 23 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 34 201 49 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 27 201 41 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 21 202 49 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 6 201 46 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 4 201 51 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 23 201 47 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 14 201 35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 22 204 55 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 11 204 43 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 33 202 56 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 7 201 51 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 run setblock 12 209 43 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 13 209 43 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 13 209 44 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 15 209 58 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 16 209 58 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 17 209 58 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 18 207 32 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 18 207 33 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 18 207 34 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 18 207 35 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned 8 201 35 run function rlk:room/prop/p_oak
execute if score #zs room matches 8 positioned 7 201 38 run function rlk:room/prop/p_oak
return 8
