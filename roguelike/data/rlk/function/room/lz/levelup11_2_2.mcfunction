# 구역 건설 (levelup11_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 21 19 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 201 40 19 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 59 18 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 40 18 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 40 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 0 20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 39 201 0 39 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 21 201 0 38 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 21 201 1 38 208 19 minecraft:air
execute if score #zs room matches 4 run fill 21 209 1 38 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 20 39 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 201 39 38 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 201 20 38 208 38 minecraft:air
execute if score #zs room matches 5 run fill 20 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 32 200 10 34 200 13 minecraft:moss_block
execute if score #zs room matches 5 run fill 33 200 18 35 200 20 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 35 200 9 36 200 11 minecraft:moss_block
execute if score #zs room matches 5 run fill 5 200 52 9 200 54 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 14 200 23 18 200 24 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 35 200 10 38 200 12 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 33 200 31 34 200 34 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 29 200 31 33 200 34 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 1 200 54 2 200 55 minecraft:moss_block
execute if score #zs room matches 5 run fill 12 200 46 13 200 47 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 24 200 30 25 200 31 minecraft:moss_block
execute if score #zs room matches 5 run fill 36 200 6 37 200 8 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 24 200 18 27 200 20 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 32 200 14 36 200 16 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 0 201 22 0 201 27 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 0 209 23 0 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 38 0 210 38 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 11 202 20 11 204 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 12 206 20 13 209 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 7 205 20 7 206 20 minecraft:stone
execute if score #zs room matches 5 run fill 5 203 20 5 206 20 minecraft:stone
execute if score #zs room matches 5 run fill 0 210 54 0 210 57 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 205 52 0 208 55 minecraft:stone
execute if score #zs room matches 5 run fill 0 207 50 0 210 55 minecraft:stone
execute if score #zs room matches 5 run fill 0 201 41 0 210 41 minecraft:oak_log
execute if score #zs room matches 5 run fill 0 202 48 0 205 50 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 202 43 0 202 46 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 201 52 19 210 52 minecraft:oak_log
execute if score #zs room matches 5 run fill 19 204 59 19 206 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 206 52 19 206 56 minecraft:stone
execute if score #zs room matches 5 run fill 19 204 56 19 206 56 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 11 209 59 12 210 59 minecraft:stone
execute if score #zs room matches 5 run fill 6 207 59 9 207 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 12 201 59 17 202 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 5 204 59 5 206 59 minecraft:stone
execute if score #zs room matches 5 run fill 20 203 0 20 205 2 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 209 13 20 210 15 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 12 20 210 12 minecraft:oak_log
execute if score #zs room matches 5 run fill 39 201 11 39 203 16 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 39 208 8 39 209 12 minecraft:stone
execute if score #zs room matches 5 run fill 39 201 1 39 202 1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 36 201 0 39 203 0 minecraft:stone
execute if score #zs room matches 5 run fill 20 210 0 21 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 23 210 0 26 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 21 209 0 24 209 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 35 209 0 39 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 35 39 201 36 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 201 28 39 210 28 minecraft:oak_log
execute if score #zs room matches 5 run fill 39 210 35 39 210 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 207 29 39 207 31 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 205 31 39 208 35 minecraft:stone
execute if score #zs room matches 5 run fill 39 201 29 39 201 32 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 25 201 39 30 203 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 34 207 39 35 208 39 minecraft:stone
execute if score #zs room matches 5 run fill 35 205 39 35 205 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 29 208 39 34 210 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 21 19 210 39 minecraft:air
execute if score #zs room matches 6 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 40 18 210 58 minecraft:air
execute if score #zs room matches 6 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 1 38 210 19 minecraft:air
execute if score #zs room matches 6 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 20 38 210 38 minecraft:air
execute if score #zs room matches 6 run fill 25 201 1 26 201 2 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 2 27 201 4 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 3 26 201 3 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 6 26 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 7 25 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 8 24 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 9 22 201 9 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 20 32 201 24 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 21 27 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 22 26 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 22 36 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 25 29 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 25 32 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 26 28 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 27 31 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 28 5 201 34 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 28 30 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 29 4 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 29 35 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 30 2 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 30 34 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 31 1 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 34 23 201 34 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 35 9 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 35 14 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 35 20 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 35 24 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 36 2 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 36 9 201 36 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 36 13 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 36 24 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 37 4 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 37 8 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 37 12 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 38 5 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 38 9 201 42 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 39 8 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 40 18 201 40 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 41 14 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 41 18 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 42 11 201 43 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 1 24 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 1 24 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 3 25 201 3 minecraft:dirt
execute if score #zs room matches 6 run fill 25 202 3 25 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 6 23 201 6 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 6 23 202 6 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 7 21 201 7 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 7 21 202 7 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 31 2 201 35 minecraft:dirt
execute if score #zs room matches 6 run fill 2 202 31 2 202 35 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 32 4 201 34 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 32 4 202 34 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 33 1 201 33 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 33 1 202 33 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 35 3 201 36 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 35 3 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 35 5 201 37 minecraft:dirt
execute if score #zs room matches 6 run fill 5 202 35 5 202 37 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 35 18 201 35 minecraft:dirt
execute if score #zs room matches 6 run fill 15 202 35 18 202 35 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 35 21 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 35 21 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 36 4 201 36 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 36 4 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 36 7 201 36 minecraft:dirt
execute if score #zs room matches 6 run fill 6 202 36 7 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 36 14 201 39 minecraft:dirt
execute if score #zs room matches 6 run fill 14 202 36 14 202 39 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 36 20 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 18 202 36 20 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 36 23 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 22 202 36 23 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 39 19 201 39 minecraft:dirt
execute if score #zs room matches 6 run fill 15 202 39 19 202 39 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 32 3 202 34 minecraft:dirt
execute if score #zs room matches 6 run fill 3 203 32 3 203 34 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 35 4 202 35 minecraft:dirt
execute if score #zs room matches 6 run fill 4 203 35 4 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 36 17 202 38 minecraft:dirt
execute if score #zs room matches 6 run fill 15 203 36 17 203 38 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 4 26 206 5 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 25 207 4 26 207 5 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 1 38 206 3 minecraft:stone
execute if score #zs room matches 6 run fill 33 207 1 38 207 3 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 25 31 207 26 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 30 208 25 31 208 26 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 27 30 207 27 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 30 208 27 30 208 27 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 26 29 207 27 minecraft:stone
execute if score #zs room matches 6 run fill 29 208 26 29 208 27 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 30 4 207 31 minecraft:stone
execute if score #zs room matches 6 run fill 3 208 30 4 208 31 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 34 1 207 37 minecraft:stone
execute if score #zs room matches 6 run fill 1 208 34 1 208 37 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 54 11 207 55 minecraft:stone
execute if score #zs room matches 7 run fill 10 208 54 11 208 55 minecraft:podzol
execute if score #zs room matches 7 run fill 9 201 55 9 207 56 minecraft:stone
execute if score #zs room matches 7 run fill 9 208 55 9 208 56 minecraft:podzol
execute if score #zs room matches 7 run fill 10 201 56 10 207 56 minecraft:stone
execute if score #zs room matches 7 run fill 10 208 56 10 208 56 minecraft:podzol
execute if score #zs room matches 7 run fill 20 186 11 27 199 16 minecraft:stone
execute if score #zs room matches 7 run fill 29 186 11 39 199 16 minecraft:stone
execute if score #zs room matches 8 run fill 34 186 15 39 199 20 minecraft:stone
execute if score #zs room matches 8 run fill 21 186 12 26 186 15 minecraft:moss_block
execute if score #zs room matches 8 run fill 21 187 12 26 188 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 21 189 12 26 201 15 minecraft:air
execute if score #zs room matches 9 run fill 30 186 12 38 186 15 minecraft:moss_block
execute if score #zs room matches 9 run fill 30 187 12 38 188 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 30 189 12 38 201 15 minecraft:air
execute if score #zs room matches 9 run fill 35 186 16 38 186 19 minecraft:moss_block
execute if score #zs room matches 9 run fill 35 187 16 38 188 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 35 189 16 38 201 19 minecraft:air
execute if score #zs room matches 9 positioned 13 201 49 run function rlk:room/prop/f_log_z
execute if score #zs room matches 9 positioned 27 201 9 run function rlk:room/prop/f_stump
execute if score #zs room matches 9 positioned 35 201 9 run function rlk:room/prop/f_log_x
execute if score #zs room matches 9 positioned 31 201 5 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 9 positioned 31 202 29 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 9 positioned 19 201 29 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 9 positioned 5 201 40 run function rlk:room/prop/f_stump
execute if score #zs room matches 9 positioned 22 202 35 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 9 positioned 23 201 20 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 9 positioned 15 201 47 run function rlk:room/prop/f_stump
execute if score #zs room matches 9 positioned 7 201 42 run function rlk:room/prop/f_stump
execute if score #zs room matches 9 positioned 36 201 18 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 37 201 11 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 31 201 32 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 6 201 45 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 24 202 8 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 3 201 48 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 4 201 39 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 5 201 44 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 15 201 22 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 16 201 48 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned 27 201 34 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 3 201 24 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 31 201 37 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 15 201 41 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 27 201 34 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 26 202 26 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 27 202 25 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 24 201 18 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 6 201 56 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 10 positioned 10 201 48 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 10 positioned 15 201 56 run function rlk:room/prop/f_tree_b
return 10
