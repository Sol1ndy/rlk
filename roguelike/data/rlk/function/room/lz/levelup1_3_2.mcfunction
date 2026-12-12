# 구역 건설 (levelup1_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 -40 39 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -40 38 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -39 38 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -39 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -20 20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 -1 39 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 -20 39 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -20 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 -1 58 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 29 200 -13 31 200 -11 minecraft:moss_block
execute if score #zs room matches 4 run fill 55 200 -17 58 200 -16 minecraft:moss_block
execute if score #zs room matches 4 run fill 28 200 -21 29 200 -19 minecraft:moss_block
execute if score #zs room matches 4 run fill 27 200 -22 28 200 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 28 200 -18 30 200 -16 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 42 200 -13 44 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 20 209 -25 20 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 209 -38 20 210 -36 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 20 206 -31 20 208 -28 minecraft:stone
execute if score #zs room matches 4 run fill 39 206 -30 39 209 -29 minecraft:stone
execute if score #zs room matches 4 run fill 39 206 -38 39 209 -35 minecraft:stone
execute if score #zs room matches 4 run fill 39 201 -35 39 210 -35 minecraft:oak_log
execute if score #zs room matches 4 run fill 39 208 -22 39 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 39 206 -33 39 206 -33 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 201 -25 39 201 -23 minecraft:cobblestone
execute if score #zs room matches 4 run fill 34 209 -40 36 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 21 201 -40 21 210 -40 minecraft:oak_log
execute if score #zs room matches 4 run fill 38 208 -40 38 208 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 20 208 -19 20 209 -16 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 201 -6 20 201 -2 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 210 -17 20 210 -13 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 210 -19 20 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 204 -20 20 206 -16 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 201 -8 20 202 -5 minecraft:stone
execute if score #zs room matches 4 run fill 29 207 -1 30 208 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 201 -1 20 210 -1 minecraft:oak_log
execute if score #zs room matches 4 run fill 33 201 -1 33 210 -1 minecraft:oak_log
execute if score #zs room matches 4 run fill 59 210 -11 59 210 -10 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 201 -6 59 202 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 210 -6 59 210 -1 minecraft:stone
execute if score #zs room matches 4 run fill 59 201 -17 59 203 -15 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 59 210 -8 59 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 208 -9 59 210 -6 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 53 203 -20 57 204 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 49 204 -20 52 207 -20 minecraft:stone
execute if score #zs room matches 4 run fill 51 201 -20 51 210 -20 minecraft:oak_log
execute if score #zs room matches 4 run fill 55 209 -20 57 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 53 210 -20 57 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 48 201 -20 53 201 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 56 205 -1 57 208 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 55 210 -1 55 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 54 209 -1 56 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 43 203 -1 45 204 -1 minecraft:stone
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -39 38 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -20 39 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 26 201 -39 26 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -39 36 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -38 27 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -38 36 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -36 28 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -33 35 201 -32 minecraft:podzol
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
execute if score #zs room matches 5 run fill 34 201 -18 35 206 -17 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 34 207 -18 35 207 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -39 38 206 -37 minecraft:stone
execute if score #zs room matches 5 run fill 38 207 -39 38 207 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -30 34 207 -29 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 33 208 -30 34 208 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -15 23 207 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 21 208 -15 23 208 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -12 23 207 -10 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 21 208 -12 23 208 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -14 23 207 -13 minecraft:stone
execute if score #zs room matches 5 run fill 21 208 -14 23 208 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 43 186 -20 47 199 -8 minecraft:stone
execute if score #zs room matches 6 run fill 39 186 -18 44 199 -12 minecraft:stone
execute if score #zs room matches 6 run fill 46 186 -18 48 199 -12 minecraft:stone
execute if score #zs room matches 6 run fill 50 186 -18 59 199 -12 minecraft:stone
execute if score #zs room matches 7 run fill 50 186 -13 57 199 -6 minecraft:stone
execute if score #zs room matches 8 run fill 43 186 -6 47 199 -1 minecraft:stone
execute if score #zs room matches 8 run fill 44 186 -19 46 186 -9 minecraft:moss_block
execute if score #zs room matches 8 run fill 44 187 -19 46 188 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 44 189 -19 46 201 -9 minecraft:air
execute if score #zs room matches 9 run fill 40 186 -17 43 186 -13 minecraft:moss_block
execute if score #zs room matches 9 run fill 40 187 -17 43 188 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 40 189 -17 43 201 -13 minecraft:air
execute if score #zs room matches 9 run fill 47 186 -17 47 186 -13 minecraft:moss_block
execute if score #zs room matches 9 run fill 47 187 -17 47 188 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 47 189 -17 47 201 -13 minecraft:air
execute if score #zs room matches 9 run fill 51 186 -17 58 186 -13 minecraft:moss_block
execute if score #zs room matches 9 run fill 51 187 -17 58 188 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 51 189 -17 58 201 -13 minecraft:air
execute if score #zs room matches 10 run fill 51 186 -12 56 186 -7 minecraft:moss_block
execute if score #zs room matches 10 run fill 51 187 -12 56 188 -7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 51 189 -12 56 201 -7 minecraft:air
execute if score #zs room matches 10 run fill 44 186 -5 46 186 -2 minecraft:moss_block
execute if score #zs room matches 10 run fill 44 187 -5 46 188 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 44 189 -5 46 201 -2 minecraft:air
execute if score #zs room matches 10 positioned 21 201 -7 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 10 positioned 37 201 -31 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 10 positioned 29 201 -26 run function rlk:room/prop/f_log_x
execute if score #zs room matches 10 positioned 40 201 -10 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 10 positioned 28 201 -29 run function rlk:room/prop/f_stump
execute if score #zs room matches 10 positioned 30 204 -39 run function rlk:room/prop/f_stump
execute if score #zs room matches 10 positioned 52 202 -4 run function rlk:room/prop/f_log_x
execute if score #zs room matches 10 positioned 25 201 -21 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 10 positioned 29 203 -36 run function rlk:room/prop/f_log_z
execute if score #zs room matches 10 positioned 27 201 -18 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 10 positioned 38 202 -8 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned 27 201 -2 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 22 201 -2 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 39 201 -19 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned 41 202 -5 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 26 201 -33 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned 42 201 -7 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 38 201 -11 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned 37 201 -22 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned 32 203 -31 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned 24 201 -14 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 23 201 -21 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 40 201 -13 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 49 201 -14 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned 37 201 -14 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 11 positioned 23 201 -19 run function rlk:room/prop/f_tree_a
return 11
