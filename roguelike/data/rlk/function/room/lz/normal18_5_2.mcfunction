# 구역 건설 (normal18_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 0 39 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 20 39 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 201 39 38 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 201 20 38 208 38 minecraft:air
execute if score #zs room matches 3 run fill 20 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 0 58 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 31 200 11 33 200 12 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 9 200 35 12 200 36 minecraft:moss_block
execute if score #zs room matches 5 run fill 10 200 31 13 200 32 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 29 200 33 30 200 35 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 26 200 14 28 200 15 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 41 200 17 44 200 18 minecraft:moss_block
execute if score #zs room matches 5 run fill 43 200 13 45 200 14 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 0 201 20 0 210 20 minecraft:oak_log
execute if score #zs room matches 5 run fill 0 204 36 0 204 38 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 201 34 0 210 34 minecraft:oak_log
execute if score #zs room matches 5 run fill 0 209 22 0 210 25 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 201 29 0 210 29 minecraft:oak_log
execute if score #zs room matches 5 run fill 4 204 20 5 205 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 10 202 20 13 204 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 6 209 20 11 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 9 210 20 11 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 18 203 20 18 204 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 2 201 39 2 210 39 minecraft:oak_log
execute if score #zs room matches 5 run fill 7 209 39 11 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 9 201 39 9 210 39 minecraft:oak_log
execute if score #zs room matches 5 run fill 5 210 39 10 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 205 4 20 205 6 minecraft:stone
execute if score #zs room matches 5 run fill 20 210 7 20 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 10 20 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 202 0 20 205 1 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 201 15 20 210 15 minecraft:oak_log
execute if score #zs room matches 5 run fill 20 201 13 20 210 13 minecraft:oak_log
execute if score #zs room matches 5 run fill 32 201 0 32 203 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 21 203 0 26 206 0 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 0 20 210 0 minecraft:oak_log
execute if score #zs room matches 5 run fill 39 208 30 39 208 34 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 39 210 35 39 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 37 39 210 37 minecraft:oak_log
execute if score #zs room matches 5 run fill 39 201 28 39 201 32 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 21 210 39 22 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 208 39 31 210 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 23 210 39 24 210 39 minecraft:stone
execute if score #zs room matches 5 run fill 59 206 4 59 209 7 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 206 4 59 208 9 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 209 1 59 210 2 minecraft:stone
execute if score #zs room matches 5 run fill 59 209 2 59 210 7 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 207 8 59 208 9 minecraft:stone
execute if score #zs room matches 5 run fill 49 209 0 52 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 52 208 0 55 209 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 45 210 0 45 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 50 210 0 53 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 41 201 0 41 210 0 minecraft:oak_log
execute if score #zs room matches 5 run fill 56 204 0 59 207 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 48 201 19 48 210 19 minecraft:oak_log
execute if score #zs room matches 5 run fill 40 209 19 43 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 19 59 210 19 minecraft:oak_log
execute if score #zs room matches 5 run fill 55 204 19 57 204 19 minecraft:stone
execute if score #zs room matches 5 run fill 44 210 19 48 210 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 5 run fill 38 201 1 42 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 4 42 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 11 37 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 12 39 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 13 22 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 13 35 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 13 39 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 14 24 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 14 40 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 15 25 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 15 34 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 16 33 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 17 27 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 17 33 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 18 29 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 18 38 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 19 37 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 20 23 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 20 27 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 21 10 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 22 5 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 22 11 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 23 4 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 24 26 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 27 3 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 28 9 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 28 24 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 29 6 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 29 9 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 33 31 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 13 38 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 13 38 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 15 35 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 15 35 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 16 24 201 23 minecraft:dirt
execute if score #zs room matches 6 run fill 24 202 16 24 202 23 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 16 34 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 16 34 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 18 23 201 19 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 18 23 202 19 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 19 27 201 19 minecraft:dirt
execute if score #zs room matches 6 run fill 25 202 19 27 202 19 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 20 26 201 23 minecraft:dirt
execute if score #zs room matches 6 run fill 25 202 20 26 202 23 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 34 32 201 34 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 34 32 202 34 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 33 32 201 33 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 32 202 33 32 202 33 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 35 32 201 35 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 32 202 35 32 202 35 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 34 38 202 35 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 36 203 34 38 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 31 38 202 33 minecraft:stone
execute if score #zs room matches 6 run fill 33 203 31 38 203 33 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 34 35 202 35 minecraft:stone
execute if score #zs room matches 6 run fill 33 203 34 35 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 11 43 205 12 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 42 206 11 43 206 12 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 30 8 207 30 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 6 208 30 8 208 30 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 31 7 207 31 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 6 208 31 7 208 31 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 14 23 207 17 minecraft:stone
execute if score #zs room matches 6 run fill 21 208 14 23 208 17 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 29 8 207 29 minecraft:stone
execute if score #zs room matches 6 run fill 7 208 29 8 208 29 minecraft:podzol
execute if score #zs room matches 6 run fill 44 186 2 49 199 7 minecraft:stone
execute if score #zs room matches 6 run fill 19 186 30 26 199 39 minecraft:stone
execute if score #zs room matches 7 run fill 45 186 3 48 186 6 minecraft:moss_block
execute if score #zs room matches 7 run fill 45 187 3 48 188 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill 45 189 3 48 201 6 minecraft:air
execute if score #zs room matches 8 run fill 20 186 31 25 186 38 minecraft:moss_block
execute if score #zs room matches 8 run fill 20 187 31 25 188 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 20 189 31 25 201 38 minecraft:air
execute if score #zs room matches 8 positioned 27 201 28 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 8 positioned 39 202 17 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 8 positioned 26 202 17 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 8 positioned 9 202 21 run function rlk:room/prop/f_stump
execute if score #zs room matches 8 positioned 20 201 30 run function rlk:room/prop/f_stump
execute if score #zs room matches 8 positioned 53 201 1 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 8 positioned 51 201 15 run function rlk:room/prop/f_log_z
execute if score #zs room matches 8 positioned 56 201 8 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 8 positioned 16 201 25 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 8 positioned 48 201 15 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 8 positioned 23 202 23 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 4 201 35 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 34 201 19 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned 44 201 16 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 34 204 35 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 56 201 17 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 39 202 14 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 30 201 35 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned 25 201 34 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 27 201 12 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 1 201 38 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 26 201 36 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 34 201 24 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 15 201 38 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 30 201 16 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned 17 201 38 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 22 201 37 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 40 201 18 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned 44 201 7 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 55 201 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 39 202 16 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 30 201 30 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 9 positioned 36 201 7 run function rlk:room/prop/f_tree_b
return 9
