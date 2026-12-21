# 구역 건설 (first6_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 201 0 39 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 19 38 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 0 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 -1 58 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 43 200 -3 46 200 -2 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 44 200 -11 45 200 -8 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 41 200 -8 44 200 -7 minecraft:moss_block
execute if score #zs room matches 4 run fill 49 200 -14 51 200 -13 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 34 200 -12 35 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 34 200 -12 35 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 41 200 -7 44 200 -5 minecraft:moss_block
execute if score #zs room matches 4 run fill 32 200 -8 33 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 37 200 -11 38 200 -8 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 49 200 -11 50 200 -9 minecraft:moss_block
execute if score #zs room matches 4 run fill 24 200 1 25 200 4 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 27 200 2 29 200 3 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 208 -15 20 209 -13 minecraft:stone
execute if score #zs room matches 4 run fill 20 203 -20 20 206 -18 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 209 -19 20 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 205 -5 20 208 -5 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 201 -13 20 202 -8 minecraft:moss_block
execute if score #zs room matches 4 run fill 33 204 -20 38 204 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 22 209 -20 23 210 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 33 202 -20 35 204 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 27 209 -20 28 210 -20 minecraft:stone
execute if score #zs room matches 4 run fill 30 203 -20 35 204 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 29 205 -20 32 206 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 210 13 20 210 13 minecraft:stone
execute if score #zs room matches 4 run fill 20 202 2 20 202 6 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 201 4 20 202 6 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 20 210 9 20 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 202 10 39 204 13 minecraft:stone
execute if score #zs room matches 4 run fill 39 208 14 39 209 15 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 201 2 39 202 3 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 210 3 39 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 204 13 39 204 13 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 203 13 39 203 17 minecraft:cobblestone
execute if score #zs room matches 4 run fill 27 201 19 27 210 19 minecraft:oak_log
execute if score #zs room matches 4 run fill 35 201 19 35 210 19 minecraft:oak_log
execute if score #zs room matches 4 run fill 39 203 19 39 203 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 201 19 20 202 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 37 209 19 38 210 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 201 -10 59 210 -10 minecraft:oak_log
execute if score #zs room matches 4 run fill 59 209 -9 59 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 210 -18 59 210 -17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 56 203 -20 57 203 -20 minecraft:stone
execute if score #zs room matches 4 run fill 48 201 -20 48 210 -20 minecraft:oak_log
execute if score #zs room matches 4 run fill 48 203 -20 52 206 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 41 201 -20 44 204 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 40 204 -20 42 206 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 51 210 -20 51 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 48 207 -1 53 208 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 41 201 -1 44 201 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 51 210 -1 53 210 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 45 209 -1 48 210 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 48 201 -1 48 210 -1 minecraft:oak_log
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 38 210 18 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 53 201 -12 58 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -11 54 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -9 58 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -5 32 201 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -4 25 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -4 33 201 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -2 31 201 0 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -1 25 201 0 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 8 31 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 9 27 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 9 31 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 12 30 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 13 30 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 17 26 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -11 58 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill 55 202 -11 58 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 9 30 201 9 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 9 30 202 9 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 10 30 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 10 30 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 16 25 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 16 25 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 16 24 201 16 minecraft:stone
execute if score #zs room matches 5 run fill 24 202 16 24 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 16 26 201 16 minecraft:stone
execute if score #zs room matches 5 run fill 26 202 16 26 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 12 26 202 13 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 24 203 12 26 203 13 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 12 23 202 15 minecraft:stone
execute if score #zs room matches 5 run fill 21 203 12 23 203 15 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 14 26 202 15 minecraft:stone
execute if score #zs room matches 5 run fill 24 203 14 26 203 15 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 10 29 207 11 minecraft:stone
execute if score #zs room matches 5 run fill 28 208 10 29 208 11 minecraft:podzol
execute if score #zs room matches 5 run fill 39 186 -7 46 199 -1 minecraft:stone
execute if score #zs room matches 6 run fill 33 186 -1 37 199 12 minecraft:stone
execute if score #zs room matches 7 run fill 20 186 2 24 199 6 minecraft:stone
execute if score #zs room matches 7 run fill 26 186 2 31 199 6 minecraft:stone
execute if score #zs room matches 7 run fill 36 186 2 39 199 6 minecraft:stone
execute if score #zs room matches 7 run fill 33 186 14 37 199 19 minecraft:stone
execute if score #zs room matches 8 run fill 40 186 -6 45 186 -2 minecraft:moss_block
execute if score #zs room matches 8 run fill 40 187 -6 45 188 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 40 189 -6 45 201 -2 minecraft:air
execute if score #zs room matches 8 run fill 34 186 0 36 186 11 minecraft:moss_block
execute if score #zs room matches 8 run fill 34 187 0 36 188 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 34 189 0 36 201 11 minecraft:air
execute if score #zs room matches 9 run fill 21 186 3 23 186 5 minecraft:moss_block
execute if score #zs room matches 9 run fill 21 187 3 23 188 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 21 189 3 23 201 5 minecraft:air
execute if score #zs room matches 9 run fill 27 186 3 30 186 5 minecraft:moss_block
execute if score #zs room matches 9 run fill 27 187 3 30 188 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 27 189 3 30 201 5 minecraft:air
execute if score #zs room matches 9 run fill 37 186 3 38 186 5 minecraft:moss_block
execute if score #zs room matches 9 run fill 37 187 3 38 188 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 37 189 3 38 201 5 minecraft:air
execute if score #zs room matches 9 run fill 34 186 15 36 186 18 minecraft:moss_block
execute if score #zs room matches 9 run fill 34 187 15 36 188 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 34 189 15 36 201 18 minecraft:air
execute if score #zs room matches 9 positioned 37 201 17 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 9 positioned 48 201 -7 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 9 positioned 50 201 -8 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 9 positioned 21 201 11 run function rlk:room/prop/f_log_x
execute if score #zs room matches 9 positioned 24 201 -19 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 9 positioned 29 201 6 run function rlk:room/prop/f_stump
execute if score #zs room matches 9 positioned 25 202 -2 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 9 positioned 54 201 -6 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 9 positioned 45 201 -4 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 38 201 -9 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 28 202 -2 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 53 201 -3 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned 40 201 -2 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned 28 201 -8 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 34 201 14 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 50 201 -12 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 21 201 -13 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 26 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 24 201 3 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 31 201 6 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 33 201 9 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 35 201 2 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 54 202 -10 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 52 201 -4 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 10 positioned 35 201 -7 run function rlk:room/prop/f_tree_a
return 10
