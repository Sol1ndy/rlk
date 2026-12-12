# 구역 건설 (levelup1_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -39 38 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -39 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -1 39 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -20 39 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -20 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 25 200 -15 27 200 -13 minecraft:moss_block
execute if score #zs room matches 4 run fill 34 200 -13 38 200 -10 minecraft:moss_block
execute if score #zs room matches 4 run fill 31 200 -24 33 200 -21 minecraft:gravel
execute if score #zs room matches 4 run fill 44 200 -4 48 200 -3 minecraft:moss_block
execute if score #zs room matches 4 run fill 37 200 -19 41 200 -16 minecraft:moss_block
execute if score #zs room matches 4 run fill 22 200 -18 23 200 -17 minecraft:gravel
execute if score #zs room matches 4 run fill 32 200 -25 36 200 -23 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 20 210 -33 20 210 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 201 -21 20 203 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 208 -39 20 208 -35 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 209 -37 39 210 -37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -27 39 210 -22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -31 39 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -39 39 210 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill 28 210 -40 33 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 35 202 -40 39 203 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 38 207 -40 38 208 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 28 201 -40 31 202 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 203 -9 20 205 -8 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 203 -16 20 205 -13 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 201 -15 20 202 -11 minecraft:granite
execute if score #zs room matches 4 run fill 20 201 -13 20 203 -9 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 29 210 -1 33 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 33 207 -1 34 208 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 22 202 -1 25 204 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 23 204 -1 23 206 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 21 202 -1 24 202 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 26 207 -1 26 209 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 59 205 -18 59 207 -17 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 209 -7 59 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 -19 59 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 43 204 -20 45 207 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 49 205 -20 50 208 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 43 201 -20 43 201 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 49 210 -1 50 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 53 210 -1 56 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 47 207 -1 51 208 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 41 210 -1 46 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -39 38 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -20 39 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 26 201 -39 26 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -39 36 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -38 27 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -38 36 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -36 28 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -33 35 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -32 34 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -31 33 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -30 32 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -9 37 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -8 36 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -8 40 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -7 35 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -7 41 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -6 36 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -6 41 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -5 41 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -4 58 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -3 50 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -2 40 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -39 28 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -39 28 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -39 34 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -39 34 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -38 28 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 -38 28 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -38 35 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -38 35 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -37 35 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 -37 35 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -36 29 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 -36 29 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -34 33 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -34 33 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -33 32 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -33 32 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -33 34 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 -33 34 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -32 31 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -32 31 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -7 38 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -7 38 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -6 39 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 -6 39 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -5 40 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 -5 40 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -3 58 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill 51 202 -3 58 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -2 52 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 51 202 -2 52 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -2 58 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 58 202 -2 58 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -39 31 202 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 29 203 -39 31 203 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -38 32 202 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 32 203 -38 32 203 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -37 33 202 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 33 203 -37 33 203 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -36 31 202 -33 minecraft:dirt
execute if score #zs room matches 5 run fill 30 203 -36 31 203 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -2 57 202 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 53 203 -2 57 203 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -18 35 206 -17 minecraft:andesite
execute if score #zs room matches 5 run fill 34 207 -18 35 207 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -39 38 206 -37 minecraft:stone
execute if score #zs room matches 5 run fill 38 207 -39 38 207 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -30 34 207 -29 minecraft:andesite
execute if score #zs room matches 5 run fill 33 208 -30 34 208 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -15 23 207 -15 minecraft:andesite
execute if score #zs room matches 5 run fill 21 208 -15 23 208 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -12 23 207 -10 minecraft:andesite
execute if score #zs room matches 5 run fill 21 208 -12 23 208 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -14 23 207 -13 minecraft:stone
execute if score #zs room matches 5 run fill 21 208 -14 23 208 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 43 186 -20 47 199 -8 minecraft:stone
execute if score #zs room matches 6 run fill 39 186 -18 44 199 -12 minecraft:stone
execute if score #zs room matches 6 run fill 46 186 -18 48 199 -12 minecraft:stone
execute if score #zs room matches 6 run fill 50 186 -18 59 199 -12 minecraft:stone
execute if score #zs room matches 7 run fill 50 186 -13 57 199 -6 minecraft:stone
execute if score #zs room matches 8 run fill 43 186 -6 47 199 -1 minecraft:stone
execute if score #zs room matches 8 run fill 44 186 -19 46 186 -9 minecraft:dirt
execute if score #zs room matches 8 run fill 44 187 -19 46 188 -9 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 44 189 -19 46 201 -9 minecraft:air
execute if score #zs room matches 9 run fill 40 186 -17 43 186 -13 minecraft:dirt
execute if score #zs room matches 9 run fill 40 187 -17 43 188 -13 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill 40 189 -17 43 201 -13 minecraft:air
execute if score #zs room matches 9 run fill 47 186 -17 47 186 -13 minecraft:dirt
execute if score #zs room matches 9 run fill 47 187 -17 47 188 -13 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill 47 189 -17 47 201 -13 minecraft:air
execute if score #zs room matches 9 run fill 51 186 -17 58 186 -13 minecraft:dirt
execute if score #zs room matches 9 run fill 51 187 -17 58 188 -13 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill 51 189 -17 58 201 -13 minecraft:air
execute if score #zs room matches 10 run fill 51 186 -12 56 186 -7 minecraft:dirt
execute if score #zs room matches 10 run fill 51 187 -12 56 188 -7 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill 51 189 -12 56 201 -7 minecraft:air
execute if score #zs room matches 10 run fill 44 186 -5 46 186 -2 minecraft:dirt
execute if score #zs room matches 10 run fill 44 187 -5 46 188 -2 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill 44 189 -5 46 201 -2 minecraft:air
execute if score #zs room matches 10 positioned 25 201 -21 run function rlk:room/prop/p_lantern
execute if score #zs room matches 10 positioned 55 201 -6 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 10 positioned 31 201 -22 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 10 positioned 28 201 -28 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 10 positioned 29 201 -20 run function rlk:room/prop/p_boulder
execute if score #zs room matches 10 positioned 39 201 -18 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 10 positioned 42 201 -8 run function rlk:room/prop/p_crates
execute if score #zs room matches 10 positioned 27 201 -16 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 10 positioned 34 203 -39 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 54 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 38 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 21 201 -22 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 48 201 -15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 24 201 -21 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 51 201 -18 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 54 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 21 201 -8 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 21 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 26 201 -38 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 25 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 28 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 22 201 -18 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 45 201 -14 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 50 201 -13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 29 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 37 201 -19 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 28 202 -33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 35 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 27 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 27 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 45 201 -18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 56 201 -13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 run setblock 21 209 -14 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 21 209 -13 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 21 209 -12 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 21 209 -11 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 22 209 -15 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 22 209 -13 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 22 209 -12 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 23 209 -15 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 23 209 -11 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 33 209 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 34 209 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 34 208 -18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 34 208 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 35 208 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 38 208 -37 minecraft:short_grass keep
execute if score #zs room matches 11 positioned 36 201 -24 run function rlk:room/prop/p_oak
return 11
