# 구역 건설 (normal7_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -1 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 1 201 -20 19 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -20 19 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -20 39 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 201 -20 38 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 201 -1 38 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 17 200 -21 18 200 -18 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 9 200 -9 10 200 -7 minecraft:moss_block
execute if score #zs room matches 4 run fill 33 200 -10 35 200 -9 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 23 200 -9 25 200 -8 minecraft:moss_block
execute if score #zs room matches 4 run fill 23 200 -15 26 200 -12 minecraft:moss_block
execute if score #zs room matches 4 run fill 14 200 -22 16 200 -19 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 -36 0 210 -35 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 0 201 -37 0 204 -34 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 0 201 -39 0 201 -34 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 19 209 -30 19 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 203 -35 19 203 -33 minecraft:stone
execute if score #zs room matches 4 run fill 19 203 -25 19 204 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 11 202 -40 14 204 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 205 -40 1 208 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 13 205 -40 18 207 -40 minecraft:stone
execute if score #zs room matches 4 run fill 15 206 -40 15 206 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 2 201 -40 2 210 -40 minecraft:oak_log
execute if score #zs room matches 4 run fill 9 208 -40 12 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -17 0 210 -17 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 209 -13 0 210 -9 minecraft:stone
execute if score #zs room matches 4 run fill 0 210 -19 0 210 -19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -10 0 210 -7 minecraft:cobblestone
execute if score #zs room matches 4 run fill 18 202 -1 19 202 -1 minecraft:stone
execute if score #zs room matches 4 run fill 18 201 -1 19 203 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 2 209 -1 2 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 8 201 -1 9 201 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 209 -5 39 209 -4 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 39 208 -18 39 210 -13 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 209 -6 39 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -12 39 210 -11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 201 -9 39 210 -9 minecraft:oak_log
execute if score #zs room matches 4 run fill 39 208 -7 39 209 -3 minecraft:moss_block
execute if score #zs room matches 5 run fill 28 209 -20 30 210 -20 minecraft:stone
execute if score #zs room matches 5 run fill 23 201 -20 23 210 -20 minecraft:oak_log
execute if score #zs room matches 5 run fill 32 201 -20 32 210 -20 minecraft:oak_log
execute if score #zs room matches 5 run fill 36 207 -20 38 208 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 32 201 -1 32 210 -1 minecraft:oak_log
execute if score #zs room matches 5 run fill 21 204 -1 22 204 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 30 210 -1 31 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 36 201 -1 38 202 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 16 201 -34 18 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -33 15 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -20 7 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -19 2 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -19 8 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -18 9 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -17 4 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -17 7 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -17 10 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -15 6 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -15 17 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -14 5 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -14 19 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -13 15 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -13 19 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -12 1 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -12 19 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -9 21 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -7 19 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -7 24 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -6 16 201 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -6 26 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -5 18 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -4 27 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -13 16 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 -13 16 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -12 18 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 -12 18 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -9 19 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 -9 19 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -5 24 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 -5 24 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -4 19 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 -4 19 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -4 25 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 -4 25 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -14 1 206 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 1 207 -14 1 207 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -3 36 206 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 31 207 -3 36 207 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -18 1 206 -15 minecraft:stone
execute if score #zs room matches 5 run fill 1 207 -18 1 207 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -17 6 206 -16 minecraft:stone
execute if score #zs room matches 5 run fill 5 207 -17 6 207 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 10 186 -28 19 199 -20 minecraft:stone
execute if score #zs room matches 6 run fill 11 186 -27 18 186 -21 minecraft:moss_block
execute if score #zs room matches 7 run fill 11 187 -27 18 188 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill 11 189 -27 18 201 -21 minecraft:air
execute if score #zs room matches 7 positioned 20 202 -7 run function rlk:room/prop/f_stump
execute if score #zs room matches 7 positioned 24 202 -6 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 7 positioned 6 201 -37 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 7 positioned 12 201 -16 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 7 positioned 29 201 -16 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 7 positioned 17 203 -7 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 21 201 -18 run function rlk:room/prop/f_moss
execute if score #zs room matches 7 positioned 15 201 -35 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 24 203 -3 run function rlk:room/prop/f_petal
execute if score #zs room matches 7 positioned 21 203 -5 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 14 201 -33 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 22 201 -9 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 4 201 -4 run function rlk:room/prop/f_moss
execute if score #zs room matches 7 positioned 26 202 -3 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 10 201 -23 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 3 202 -14 run function rlk:room/prop/f_moss
execute if score #zs room matches 7 positioned 29 201 -10 run function rlk:room/prop/f_moss
execute if score #zs room matches 7 positioned 7 201 -3 run function rlk:room/prop/f_petal
execute if score #zs room matches 7 positioned 18 201 -20 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 5 201 -38 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 18 203 -9 run function rlk:room/prop/f_moss
execute if score #zs room matches 7 positioned 6 201 -30 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 2 201 -35 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 35 201 -14 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 8 positioned 32 201 -10 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 8 positioned 34 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 34 201 -14 run function rlk:room/prop/f_grass
return 8
