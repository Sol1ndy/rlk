# 구역 건설 (normal28_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -40 39 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -39 39 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -39 39 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -1 39 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -20 39 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -20 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 31 200 -24 35 200 -22 minecraft:gravel
execute if score #zs room matches 5 run fill 36 200 -7 37 200 -5 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 29 200 -5 31 200 -4 minecraft:gravel
execute if score #zs room matches 5 run fill 33 200 -25 35 200 -22 minecraft:gravel
execute if score #zs room matches 5 run fill 42 200 -16 45 200 -15 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 53 200 -32 54 200 -29 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 47 200 -39 51 200 -37 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 55 200 -39 56 200 -37 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 21 200 -22 24 200 -21 minecraft:gravel
execute if score #zs room matches 5 run fill 20 201 -21 20 203 -21 minecraft:andesite
execute if score #zs room matches 5 run fill 20 205 -27 20 207 -22 minecraft:andesite
execute if score #zs room matches 5 run fill 20 210 -27 20 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 -28 20 202 -26 minecraft:andesite
execute if score #zs room matches 5 run fill 27 207 -40 31 207 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 27 210 -40 31 210 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 20 204 -2 20 204 -2 minecraft:andesite
execute if score #zs room matches 5 run fill 20 209 -7 20 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 -20 20 202 -17 minecraft:tuff
execute if score #zs room matches 5 run fill 20 209 -13 20 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 204 -1 20 207 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 210 -1 21 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 35 206 -1 37 208 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 27 208 -1 29 209 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 209 -35 59 210 -35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 -35 59 210 -33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 -28 59 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 208 -21 59 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 44 210 -40 44 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 52 206 -40 53 209 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -40 51 204 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 53 205 -40 56 207 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 41 210 -40 46 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 202 -19 59 203 -15 minecraft:andesite
execute if score #zs room matches 5 run fill 59 210 -10 59 210 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 59 209 -4 59 210 -4 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 59 209 -3 59 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 -5 59 202 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 47 202 -1 51 202 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 59 207 -1 59 210 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 48 201 -1 52 201 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -40 39 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -39 39 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 31 201 -39 36 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -39 44 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -38 35 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -38 45 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -37 34 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -37 45 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -35 39 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -34 32 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -34 40 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -34 43 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -33 27 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -33 42 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -33 45 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -32 32 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -32 41 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -32 48 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -31 32 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -31 48 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -30 49 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -29 50 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -26 39 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -25 44 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -25 47 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -24 46 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -19 31 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -18 30 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -18 34 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -17 29 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -17 35 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -16 28 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -15 27 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -14 26 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -14 36 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -12 28 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -12 34 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -11 29 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -10 31 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -10 33 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -9 31 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -7 26 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -4 23 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -2 58 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -32 27 201 -32 minecraft:andesite
execute if score #zs room matches 6 run fill 27 202 -32 27 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 -39 41 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill 37 202 -39 41 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -38 36 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 -38 36 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -38 42 201 -34 minecraft:dirt
execute if score #zs room matches 6 run fill 42 202 -38 42 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -37 35 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 -37 35 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -37 43 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill 43 202 -37 43 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -35 41 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill 40 202 -35 41 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 -34 41 201 -33 minecraft:dirt
execute if score #zs room matches 6 run fill 41 202 -34 41 202 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -32 26 201 -32 minecraft:dirt
execute if score #zs room matches 6 run fill 26 202 -32 26 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -31 46 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill 42 202 -31 46 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 -30 41 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill 41 202 -30 41 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -30 47 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill 47 202 -30 47 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -28 49 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill 48 202 -28 49 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -25 46 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill 45 202 -25 46 202 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -17 31 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 -17 31 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -16 29 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 -16 29 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -16 33 201 -13 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 -16 33 202 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -15 28 201 -13 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 -15 28 202 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -15 34 201 -13 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 -15 34 202 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -12 33 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -12 33 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -11 30 201 -11 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 -11 30 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -32 25 201 -32 minecraft:stone
execute if score #zs room matches 6 run fill 25 202 -32 25 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 -28 50 201 -28 minecraft:stone
execute if score #zs room matches 6 run fill 50 202 -28 50 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -31 23 202 -29 minecraft:andesite
execute if score #zs room matches 6 run fill 23 203 -31 23 203 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -31 28 202 -29 minecraft:andesite
execute if score #zs room matches 6 run fill 27 203 -31 28 203 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -27 53 202 -27 minecraft:andesite
execute if score #zs room matches 6 run fill 51 203 -27 53 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -31 26 202 -27 minecraft:stone
execute if score #zs room matches 6 run fill 24 203 -31 26 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -28 23 202 -27 minecraft:stone
execute if score #zs room matches 6 run fill 23 203 -28 23 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -28 28 202 -27 minecraft:stone
execute if score #zs room matches 6 run fill 27 203 -28 28 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -27 50 202 -24 minecraft:stone
execute if score #zs room matches 6 run fill 48 203 -27 50 203 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -26 53 202 -24 minecraft:stone
execute if score #zs room matches 6 run fill 51 203 -26 53 203 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -14 47 205 -13 minecraft:andesite
execute if score #zs room matches 6 run fill 47 206 -14 47 206 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -13 46 205 -13 minecraft:andesite
execute if score #zs room matches 6 run fill 46 206 -13 46 206 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -13 48 205 -13 minecraft:stone
execute if score #zs room matches 6 run fill 48 206 -13 48 206 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -12 47 205 -12 minecraft:stone
execute if score #zs room matches 6 run fill 47 206 -12 47 206 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -18 33 207 -17 minecraft:andesite
execute if score #zs room matches 6 run fill 33 208 -18 33 208 -17 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -12 32 207 -11 minecraft:andesite
execute if score #zs room matches 6 run fill 32 208 -12 32 208 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -11 31 207 -11 minecraft:andesite
execute if score #zs room matches 6 run fill 31 208 -11 31 208 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -11 33 207 -11 minecraft:andesite
execute if score #zs room matches 6 run fill 33 208 -11 33 208 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -36 24 207 -35 minecraft:stone
execute if score #zs room matches 6 run fill 23 208 -36 24 208 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -33 44 207 -32 minecraft:stone
execute if score #zs room matches 6 run fill 43 208 -33 44 208 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -18 32 207 -17 minecraft:stone
execute if score #zs room matches 6 run fill 32 208 -18 32 208 -17 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -10 32 207 -10 minecraft:stone
execute if score #zs room matches 6 run fill 32 208 -10 32 208 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 51 186 -18 57 199 -10 minecraft:stone
execute if score #zs room matches 7 run fill 43 186 -9 48 199 -1 minecraft:stone
execute if score #zs room matches 8 run fill 39 186 -8 44 199 -4 minecraft:stone
execute if score #zs room matches 8 run fill 47 186 -8 51 199 -4 minecraft:stone
execute if score #zs room matches 8 run fill 53 186 -8 59 199 -4 minecraft:stone
execute if score #zs room matches 9 run fill 52 186 -17 56 186 -11 minecraft:dirt
execute if score #zs room matches 9 run fill 52 187 -17 56 188 -11 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill 52 189 -17 56 201 -11 minecraft:air
execute if score #zs room matches 9 run fill 44 186 -8 47 186 -2 minecraft:dirt
execute if score #zs room matches 9 run fill 44 187 -8 47 188 -2 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill 44 189 -8 47 201 -2 minecraft:air
execute if score #zs room matches 10 run fill 40 186 -7 43 186 -5 minecraft:dirt
execute if score #zs room matches 10 run fill 40 187 -7 43 188 -5 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill 40 189 -7 43 201 -5 minecraft:air
execute if score #zs room matches 10 run fill 48 186 -7 50 186 -5 minecraft:dirt
execute if score #zs room matches 10 run fill 48 187 -7 50 188 -5 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill 48 189 -7 50 201 -5 minecraft:air
execute if score #zs room matches 10 run fill 54 186 -7 58 186 -5 minecraft:dirt
execute if score #zs room matches 10 run fill 54 187 -7 58 188 -5 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill 54 189 -7 58 201 -5 minecraft:air
execute if score #zs room matches 10 positioned 23 201 -22 run function rlk:room/prop/p_boulder
execute if score #zs room matches 10 positioned 41 203 -26 run function rlk:room/prop/p_crates
execute if score #zs room matches 10 positioned 32 201 -29 run function rlk:room/prop/p_boulder
execute if score #zs room matches 10 positioned 56 201 -31 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 10 positioned 21 201 -24 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 10 positioned 48 201 -37 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 10 positioned 39 203 -36 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 10 positioned 29 201 -22 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 10 positioned 51 201 -9 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 10 positioned 29 203 -14 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 10 positioned 31 202 -39 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 10 positioned 45 201 -17 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 10 positioned 56 201 -23 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 10 positioned 52 201 -20 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 10 positioned 41 201 -13 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 10 positioned 54 201 -8 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 10 positioned 21 201 -20 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 10 positioned 56 201 -29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 26 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 54 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 32 201 -24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 37 201 -22 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 22 201 -20 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 57 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 53 201 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 56 201 -4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 53 201 -28 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 43 202 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 38 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 34 202 -17 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 22 202 -4 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 51 204 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 37 203 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 25 201 -21 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 53 201 -33 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 45 202 -37 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 41 203 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 25 201 -21 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 29 201 -27 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 30 203 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 29 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 37 201 -11 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 51 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 40 201 -21 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 41 203 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 run setblock 23 209 -35 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 24 209 -36 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 32 209 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 32 209 -12 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 32 209 -11 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 33 209 -11 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 43 209 -32 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 47 207 -14 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 47 207 -13 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 47 207 -12 minecraft:azalea_leaves[persistent=true] keep
return 11
