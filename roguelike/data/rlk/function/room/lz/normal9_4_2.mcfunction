# 구역 건설 (normal9_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 0 39 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 20 20 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 201 20 39 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 39 38 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 20 38 208 38 minecraft:air
execute if score #zs room matches 3 run fill 21 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 28 200 9 30 200 10 minecraft:moss_block
execute if score #zs room matches 4 run fill 50 200 11 54 200 14 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 23 200 2 25 200 5 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 20 210 2 20 210 4 minecraft:stone
execute if score #zs room matches 4 run fill 20 206 8 20 206 9 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 201 13 20 210 13 minecraft:oak_log
execute if score #zs room matches 4 run fill 20 210 11 20 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 209 16 20 210 16 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 210 13 20 210 14 minecraft:cobblestone
execute if score #zs room matches 4 run fill 33 209 0 36 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 31 205 0 35 206 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 27 206 0 28 206 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 20 207 34 20 209 34 minecraft:stone
execute if score #zs room matches 4 run fill 20 207 33 20 208 37 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 208 33 20 209 37 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 204 25 20 204 28 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 209 31 20 210 35 minecraft:stone
execute if score #zs room matches 4 run fill 39 203 32 39 206 35 minecraft:stone
execute if score #zs room matches 4 run fill 39 206 35 39 207 35 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 208 35 39 209 38 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 201 30 39 210 30 minecraft:oak_log
execute if score #zs room matches 4 run fill 23 203 39 24 205 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 209 39 22 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 30 203 39 31 203 39 minecraft:stone
execute if score #zs room matches 4 run fill 30 206 39 35 209 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 210 0 59 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 205 0 59 208 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 210 7 59 210 11 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 40 203 0 45 205 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 43 201 0 43 210 0 minecraft:oak_log
execute if score #zs room matches 4 run fill 42 201 0 47 202 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill 52 207 0 55 208 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 50 209 19 54 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 41 203 19 43 206 19 minecraft:stone
execute if score #zs room matches 4 run fill 50 210 19 55 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 204 19 42 205 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 38 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 5 run fill 41 201 1 45 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 2 40 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 3 39 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 3 41 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 3 45 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 4 38 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 7 44 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 7 58 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 8 50 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 8 55 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 9 53 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 9 56 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 11 25 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 11 56 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 12 22 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 15 28 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 17 27 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 18 58 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 20 32 201 20 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 21 28 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 21 33 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 22 33 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 25 32 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 26 31 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 3 44 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill 42 202 3 44 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 4 41 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill 41 202 4 41 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 5 40 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 5 40 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 9 58 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 57 202 9 58 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 10 56 201 10 minecraft:dirt
execute if score #zs room matches 5 run fill 56 202 10 56 202 10 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 21 31 201 21 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 21 31 202 21 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 22 29 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 22 29 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 22 32 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 22 32 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 23 32 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 23 32 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 24 29 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 24 29 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 24 31 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 24 31 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 25 30 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 25 30 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 21 38 205 23 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 37 206 21 38 206 23 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 24 38 205 24 minecraft:stone
execute if score #zs room matches 5 run fill 37 206 24 38 206 24 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 24 30 207 24 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 30 208 24 30 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 22 30 207 23 minecraft:stone
execute if score #zs room matches 5 run fill 30 208 22 30 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 23 29 207 23 minecraft:stone
execute if score #zs room matches 5 run fill 29 208 23 29 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 23 31 207 23 minecraft:stone
execute if score #zs room matches 5 run fill 31 208 23 31 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill 41 186 9 48 199 16 minecraft:stone
execute if score #zs room matches 6 run fill 50 186 12 54 199 19 minecraft:stone
execute if score #zs room matches 6 run fill 42 186 10 47 186 15 minecraft:moss_block
execute if score #zs room matches 6 run fill 42 187 10 47 188 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill 42 189 10 47 201 15 minecraft:air
execute if score #zs room matches 7 run fill 51 186 13 53 186 18 minecraft:moss_block
execute if score #zs room matches 7 run fill 51 187 13 53 188 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill 51 189 13 53 201 18 minecraft:air
execute if score #zs room matches 7 positioned 21 201 7 run function rlk:room/prop/f_log_z
execute if score #zs room matches 7 positioned 25 201 23 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 7 positioned 36 201 10 run function rlk:room/prop/f_stump
execute if score #zs room matches 7 positioned 31 201 16 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 7 positioned 58 201 6 run function rlk:room/prop/f_stump
execute if score #zs room matches 7 positioned 25 201 7 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 7 positioned 37 201 14 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 7 positioned 22 201 30 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 45 202 4 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 27 201 25 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 29 201 6 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 29 201 11 run function rlk:room/prop/f_petal
execute if score #zs room matches 7 positioned 40 201 1 run function rlk:room/prop/f_petal
execute if score #zs room matches 7 positioned 34 201 19 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 32 201 17 run function rlk:room/prop/f_moss
execute if score #zs room matches 7 positioned 25 201 26 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 45 202 3 run function rlk:room/prop/f_moss
execute if score #zs room matches 7 positioned 32 201 11 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 45 201 16 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 33 201 9 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 49 201 3 run function rlk:room/prop/f_moss
execute if score #zs room matches 7 positioned 29 201 17 run function rlk:room/prop/f_petal
execute if score #zs room matches 7 positioned 23 201 6 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 46 201 5 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned 23 201 20 run function rlk:room/prop/f_tree_a
return 8
