# 구역 건설 (levelup5_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 39 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 40 -1 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 40 -20 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 201 40 -1 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 59 -2 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 40 -2 208 58 minecraft:air
execute if score #zs room matches 2 run fill -19 209 40 -2 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 20 18 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 39 18 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 201 21 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 0 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -18 200 25 -16 200 27 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -12 200 27 -9 200 28 minecraft:moss_block
execute if score #zs room matches 4 run fill -13 200 31 -11 200 32 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 210 32 -20 210 35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 203 21 -20 205 25 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -20 201 33 -20 210 33 minecraft:oak_log
execute if score #zs room matches 4 run fill -20 201 37 -20 204 38 minecraft:moss_block
execute if score #zs room matches 4 run fill -3 205 20 -1 206 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -18 207 20 -14 210 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -7 209 20 -6 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 208 46 -20 209 50 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 204 54 -20 204 55 minecraft:stone
execute if score #zs room matches 4 run fill -20 205 54 -20 205 56 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -1 201 46 -1 210 46 minecraft:oak_log
execute if score #zs room matches 4 run fill -1 209 48 -1 210 52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 205 58 -1 208 58 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 204 47 -1 205 49 minecraft:stone
execute if score #zs room matches 4 run fill -1 201 55 -1 210 55 minecraft:oak_log
execute if score #zs room matches 4 run fill -1 210 54 -1 210 56 minecraft:stone
execute if score #zs room matches 4 run fill -14 203 59 -11 204 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill -11 207 59 -7 208 59 minecraft:moss_block
execute if score #zs room matches 4 run fill -13 210 59 -9 210 59 minecraft:moss_block
execute if score #zs room matches 4 run fill -18 209 59 -17 209 59 minecraft:stone
execute if score #zs room matches 4 run fill -10 205 59 -6 208 59 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -19 202 59 -15 202 59 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 210 31 19 210 32 minecraft:stone
execute if score #zs room matches 4 run fill 19 201 25 19 210 25 minecraft:oak_log
execute if score #zs room matches 4 run fill 19 203 34 19 204 39 minecraft:stone
execute if score #zs room matches 4 run fill 19 204 24 19 206 28 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 201 37 19 210 37 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 207 20 2 210 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 10 202 20 12 204 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 3 210 20 7 210 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 20 0 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 3 206 39 3 209 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 8 207 39 13 207 39 minecraft:stone
execute if score #zs room matches 4 run fill 2 210 39 7 210 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 8 210 39 8 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 13 201 39 13 210 39 minecraft:oak_log
execute if score #zs room matches 4 run fill 4 205 39 9 207 39 minecraft:stone
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 21 -1 210 39 minecraft:air
execute if score #zs room matches 4 run fill -20 210 40 -20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 40 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 59 -2 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 40 -2 210 58 minecraft:air
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 21 18 210 38 minecraft:air
execute if score #zs room matches 4 run fill -3 201 29 -3 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 30 -4 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 30 2 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 31 -5 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 31 3 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 31 10 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 32 7 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 32 11 201 36 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 33 3 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 34 -4 201 36 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 34 2 201 36 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 34 6 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 35 5 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 36 -2 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 36 1 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 37 -1 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 37 14 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 38 6 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 38 13 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 44 -16 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 46 -15 201 48 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 50 -17 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 51 -18 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 51 -13 201 53 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 52 -14 201 53 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 52 -11 201 53 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 53 -17 201 55 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 54 -18 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 54 -16 201 54 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 54 -11 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 55 -19 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 31 1 201 35 minecraft:dirt
execute if score #zs room matches 5 run fill -3 202 31 1 202 35 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 33 -4 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill -4 202 33 -4 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 33 2 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 33 2 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 33 10 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 33 10 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 34 7 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 34 7 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 35 6 201 37 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 35 6 202 37 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 36 -1 201 36 minecraft:dirt
execute if score #zs room matches 5 run fill -1 202 36 -1 202 36 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 37 11 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 37 11 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 46 -17 201 49 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 46 -17 202 49 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 54 -12 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 54 -12 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 55 -16 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 55 -16 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 56 -17 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 56 -17 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 25 12 207 25 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 12 208 25 12 208 25 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 34 5 207 34 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 4 208 34 5 208 34 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 25 11 207 27 minecraft:stone
execute if score #zs room matches 5 run fill 11 208 25 11 208 27 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 26 10 207 27 minecraft:stone
execute if score #zs room matches 5 run fill 10 208 26 10 208 27 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 26 12 207 26 minecraft:stone
execute if score #zs room matches 5 run fill 12 208 26 12 208 26 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 33 5 207 33 minecraft:stone
execute if score #zs room matches 5 run fill 4 208 33 5 208 33 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 42 -17 207 45 minecraft:stone
execute if score #zs room matches 5 run fill -19 208 42 -17 208 45 minecraft:podzol
execute if score #zs room matches 5 run fill -1 186 20 5 199 28 minecraft:stone
execute if score #zs room matches 6 run fill -9 186 39 -3 199 44 minecraft:stone
execute if score #zs room matches 6 run fill -11 186 42 -8 199 50 minecraft:stone
execute if score #zs room matches 7 run fill -9 186 43 -6 199 51 minecraft:stone
execute if score #zs room matches 7 run fill -7 186 46 -3 199 51 minecraft:stone
execute if score #zs room matches 7 run fill -9 186 53 -3 199 59 minecraft:stone
execute if score #zs room matches 8 run fill 0 186 21 4 186 27 minecraft:moss_block
execute if score #zs room matches 8 run fill 0 187 21 4 188 27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 0 189 21 4 201 27 minecraft:air
execute if score #zs room matches 8 run fill -8 186 40 -4 186 43 minecraft:moss_block
execute if score #zs room matches 8 run fill -8 187 40 -4 188 43 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -8 189 40 -4 201 43 minecraft:air
execute if score #zs room matches 8 run fill -10 186 43 -9 186 49 minecraft:moss_block
execute if score #zs room matches 8 run fill -10 187 43 -9 188 49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -10 189 43 -9 201 49 minecraft:air
execute if score #zs room matches 9 run fill -8 186 44 -7 186 50 minecraft:moss_block
execute if score #zs room matches 9 run fill -8 187 44 -7 188 50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -8 189 44 -7 201 50 minecraft:air
execute if score #zs room matches 9 run fill -6 186 47 -4 186 50 minecraft:moss_block
execute if score #zs room matches 9 run fill -6 187 47 -4 188 50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -6 189 47 -4 201 50 minecraft:air
execute if score #zs room matches 9 run fill -8 186 54 -4 186 58 minecraft:moss_block
execute if score #zs room matches 9 run fill -8 187 54 -4 188 58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -8 189 54 -4 201 58 minecraft:air
execute if score #zs room matches 9 positioned -14 203 55 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 9 positioned 13 201 35 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 9 positioned 4 201 28 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 9 positioned -4 201 26 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 9 positioned 10 203 35 run function rlk:room/prop/f_log_z
execute if score #zs room matches 9 positioned 10 202 31 run function rlk:room/prop/f_stump
execute if score #zs room matches 9 positioned -7 201 37 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned -6 201 46 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 1 201 23 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -9 201 50 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -11 201 42 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned -18 203 49 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -18 202 54 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned -9 201 46 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned -18 201 40 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -14 201 28 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned -4 201 51 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -4 202 30 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 17 201 36 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 1 201 38 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned 18 201 23 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned 16 201 30 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 10 positioned -14 201 41 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 10 positioned -15 201 41 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -12 201 42 run function rlk:room/prop/f_grass
return 10
