# 구역 건설 (normal16_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -19 38 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 38 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 0 39 208 19 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 20 20 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 39 201 20 39 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 21 201 39 38 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 21 201 20 38 208 38 minecraft:air
execute if score #zs room matches 3 run fill 21 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 0 58 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 5 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 24 200 13 26 200 15 minecraft:moss_block
execute if score #zs room matches 5 run fill 42 200 3 43 200 6 minecraft:moss_block
execute if score #zs room matches 5 run fill 29 200 35 33 200 36 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 22 200 5 26 200 6 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 43 200 8 47 200 11 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 20 201 -8 20 202 -7 minecraft:stone
execute if score #zs room matches 5 run fill 20 202 -8 20 203 -5 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 207 -20 20 208 -19 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 206 -20 20 208 -17 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 208 -5 39 210 -1 minecraft:stone
execute if score #zs room matches 5 run fill 39 203 -12 39 203 -10 minecraft:stone
execute if score #zs room matches 5 run fill 39 203 -11 39 204 -9 minecraft:cobblestone
execute if score #zs room matches 5 run fill 31 210 -20 33 210 -20 minecraft:stone
execute if score #zs room matches 5 run fill 32 201 -20 33 203 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 35 201 -20 35 210 -20 minecraft:oak_log
execute if score #zs room matches 5 run fill 24 209 -20 25 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 36 201 -20 36 210 -20 minecraft:oak_log
execute if score #zs room matches 5 run fill 25 201 -20 28 201 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 20 209 10 20 210 13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 14 20 210 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 207 0 20 210 1 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 20 201 14 20 210 14 minecraft:oak_log
execute if score #zs room matches 5 run fill 20 207 1 20 207 5 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 209 9 20 210 10 minecraft:stone
execute if score #zs room matches 5 run fill 20 209 22 20 210 22 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 20 201 35 20 204 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 203 33 20 204 34 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 201 27 20 201 29 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 202 33 20 204 34 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 209 24 39 210 26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 28 39 210 28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 203 34 39 203 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 202 30 39 204 32 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 204 31 39 205 36 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 204 22 39 206 23 minecraft:moss_block
execute if score #zs room matches 5 run fill 36 209 39 37 210 39 minecraft:stone
execute if score #zs room matches 5 run fill 24 210 39 29 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 23 201 39 27 202 39 minecraft:stone
execute if score #zs room matches 5 run fill 20 209 39 25 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 34 205 39 38 206 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 59 201 10 59 210 10 minecraft:oak_log
execute if score #zs room matches 5 run fill 59 202 9 59 202 12 minecraft:stone
execute if score #zs room matches 5 run fill 59 209 13 59 210 17 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 201 17 59 210 17 minecraft:oak_log
execute if score #zs room matches 5 run fill 47 210 0 48 210 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 44 209 0 44 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 48 207 0 50 209 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 57 201 0 58 204 0 minecraft:stone
execute if score #zs room matches 5 run fill 44 204 19 46 206 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill 47 206 19 51 207 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 48 210 19 51 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 44 207 19 48 209 19 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 19 40 202 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 38 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 20 38 210 38 minecraft:air
execute if score #zs room matches 6 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 6 run fill 26 201 -12 30 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -11 26 201 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -11 31 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -10 32 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -5 31 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -4 28 201 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -4 30 201 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 4 37 201 4 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 5 34 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 5 37 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 6 35 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 8 41 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 9 41 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 11 40 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 12 39 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 13 50 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 15 48 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 15 50 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 22 27 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 23 34 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 24 35 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 25 26 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 25 28 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 25 36 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 26 37 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 31 35 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 32 27 201 34 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -11 30 201 -11 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -11 30 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -10 27 201 -5 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -10 27 202 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -10 31 201 -10 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 -10 31 202 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -9 31 201 -6 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 -9 31 202 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -6 30 201 -6 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 -6 30 202 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 5 36 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 5 36 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 6 36 201 11 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 6 36 202 11 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 8 37 201 8 minecraft:dirt
execute if score #zs room matches 6 run fill 37 202 8 37 202 8 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 9 40 201 9 minecraft:dirt
execute if score #zs room matches 6 run fill 38 202 9 40 202 9 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 10 40 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill 39 202 10 40 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 11 39 201 11 minecraft:dirt
execute if score #zs room matches 6 run fill 37 202 11 39 202 11 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 15 49 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 49 202 15 49 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 23 28 201 24 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 23 28 202 24 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 26 28 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 26 28 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 26 34 201 27 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 26 34 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 27 33 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 27 33 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 28 27 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 28 27 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 28 35 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 28 35 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 29 32 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 29 32 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 30 33 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 30 33 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 30 35 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 30 35 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 22 28 201 22 minecraft:stone
execute if score #zs room matches 6 run fill 28 202 22 28 202 22 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -10 29 202 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 28 203 -10 29 203 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -9 30 202 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 30 203 -9 30 203 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -6 28 202 -6 minecraft:dirt
execute if score #zs room matches 6 run fill 28 203 -6 28 203 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 9 37 202 10 minecraft:dirt
execute if score #zs room matches 6 run fill 37 203 9 37 203 10 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 10 38 202 10 minecraft:dirt
execute if score #zs room matches 6 run fill 38 203 10 38 203 10 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 24 32 202 26 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 30 203 24 32 203 26 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 22 33 202 23 minecraft:stone
execute if score #zs room matches 6 run fill 29 203 22 33 203 23 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 24 29 202 26 minecraft:stone
execute if score #zs room matches 6 run fill 29 203 24 29 203 26 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 24 33 202 26 minecraft:stone
execute if score #zs room matches 6 run fill 33 203 24 33 203 26 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 16 22 206 20 minecraft:stone
execute if score #zs room matches 6 run fill 21 207 16 22 207 20 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -6 29 207 -4 minecraft:stone
execute if score #zs room matches 6 run fill 29 208 -6 29 208 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -5 28 207 -5 minecraft:stone
execute if score #zs room matches 6 run fill 28 208 -5 28 208 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -5 30 207 -5 minecraft:stone
execute if score #zs room matches 6 run fill 30 208 -5 30 208 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 28 34 207 30 minecraft:stone
execute if score #zs room matches 6 run fill 34 208 28 34 208 30 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 29 33 207 29 minecraft:stone
execute if score #zs room matches 6 run fill 33 208 29 33 208 29 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 29 35 207 29 minecraft:stone
execute if score #zs room matches 6 run fill 35 208 29 35 208 29 minecraft:podzol
execute if score #zs room matches 6 run fill 20 186 -1 27 199 5 minecraft:stone
execute if score #zs room matches 7 run fill 39 186 0 46 199 6 minecraft:stone
execute if score #zs room matches 8 run fill 52 186 0 56 199 6 minecraft:stone
execute if score #zs room matches 8 run fill 52 186 8 56 199 19 minecraft:stone
execute if score #zs room matches 9 run fill 21 186 0 26 186 4 minecraft:moss_block
execute if score #zs room matches 9 run fill 21 187 0 26 188 4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 21 189 0 26 201 4 minecraft:air
execute if score #zs room matches 9 run fill 40 186 1 45 186 5 minecraft:moss_block
execute if score #zs room matches 9 run fill 40 187 1 45 188 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 40 189 1 45 201 5 minecraft:air
execute if score #zs room matches 10 run fill 53 186 1 55 186 5 minecraft:moss_block
execute if score #zs room matches 10 run fill 53 187 1 55 188 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 53 189 1 55 201 5 minecraft:air
execute if score #zs room matches 10 run fill 53 186 9 55 186 18 minecraft:moss_block
execute if score #zs room matches 10 run fill 53 187 9 55 188 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 53 189 9 55 201 18 minecraft:air
execute if score #zs room matches 10 positioned 49 201 8 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 10 positioned 45 201 15 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 10 positioned 33 201 16 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 10 positioned 31 201 -19 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 10 positioned 44 201 6 run function rlk:room/prop/f_log_z
execute if score #zs room matches 10 positioned 40 201 14 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 10 positioned 34 201 -19 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 50 201 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 37 201 24 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 28 201 -2 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 37 204 10 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 34 201 -18 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 41 201 6 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned 24 201 22 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned 23 201 22 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 53 201 2 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 35 202 24 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned 49 203 15 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 28 201 2 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 28 203 29 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 24 201 14 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 30 204 22 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 35 201 36 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned 45 201 18 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 38 201 -6 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 45 201 1 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 33 201 34 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 37 201 37 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 33 203 30 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned 24 201 -2 run function rlk:room/prop/f_flower
execute if score #zs room matches 11 positioned 28 201 18 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 11 positioned 29 201 16 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 11 positioned 33 201 0 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 11 positioned 36 201 0 run function rlk:room/prop/f_tree_b
return 11
