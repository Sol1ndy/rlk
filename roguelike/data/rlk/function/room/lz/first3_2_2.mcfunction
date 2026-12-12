# 구역 건설 (first3_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 39 -1 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 38 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 0 18 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 1 18 208 19 minecraft:air
execute if score #zs room matches 3 run fill 1 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 39 18 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 20 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 0 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -15 200 26 -14 200 28 minecraft:moss_block
execute if score #zs room matches 4 run fill 11 200 20 12 200 22 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 16 200 23 18 200 24 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 12 200 17 16 200 18 minecraft:moss_block
execute if score #zs room matches 4 run fill -13 200 34 -9 200 35 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 1 200 6 5 200 9 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 12 200 4 13 200 5 minecraft:moss_block
execute if score #zs room matches 4 run fill -16 200 33 -12 200 35 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 4 200 5 7 200 6 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 201 20 -20 210 20 minecraft:oak_log
execute if score #zs room matches 4 run fill -20 204 34 -20 206 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 201 30 -20 210 30 minecraft:oak_log
execute if score #zs room matches 4 run fill -12 201 20 -7 201 20 minecraft:stone
execute if score #zs room matches 4 run fill -11 209 20 -6 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -7 201 20 -7 210 20 minecraft:oak_log
execute if score #zs room matches 4 run fill -14 209 20 -14 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 201 20 -11 201 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -16 204 20 -14 207 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -5 204 39 -2 205 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -10 209 39 -5 209 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -13 209 39 -12 210 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -12 208 39 -8 209 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 209 14 0 210 19 minecraft:stone
execute if score #zs room matches 4 run fill 0 207 2 0 210 7 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 209 3 0 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 19 0 210 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 0 208 0 0 210 2 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 19 208 0 19 210 5 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 204 9 19 205 12 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 19 201 0 19 210 0 minecraft:oak_log
execute if score #zs room matches 4 run fill 19 201 10 19 210 10 minecraft:oak_log
execute if score #zs room matches 4 run fill 19 202 12 19 202 15 minecraft:moss_block
execute if score #zs room matches 4 run fill 7 209 0 8 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 3 210 0 8 210 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 14 209 0 19 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 8 203 0 11 203 0 minecraft:stone
execute if score #zs room matches 4 run fill 19 207 22 19 207 27 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 204 32 19 205 36 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 19 210 22 19 210 22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 33 19 210 33 minecraft:oak_log
execute if score #zs room matches 4 run fill 19 207 27 19 209 28 minecraft:moss_block
execute if score #zs room matches 4 run fill 5 201 39 5 210 39 minecraft:oak_log
execute if score #zs room matches 4 run fill 14 203 39 17 206 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 7 209 39 9 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 2 201 39 2 201 39 minecraft:stone
execute if score #zs room matches 4 run fill 6 202 39 9 203 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 39 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 21 -1 210 38 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 20 18 210 38 minecraft:air
execute if score #zs room matches 4 run fill 15 201 1 15 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 7 16 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 8 14 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 8 18 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 9 11 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 10 17 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 26 17 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 27 18 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 28 15 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 31 5 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 32 -5 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 32 4 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 33 -4 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 33 18 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 34 -3 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 34 3 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 34 17 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 35 13 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 37 12 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 38 12 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 1 18 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 1 18 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 7 18 201 7 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 7 18 202 7 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 28 18 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 28 18 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 28 -6 206 29 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -6 207 28 -6 207 29 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 28 -7 206 29 minecraft:stone
execute if score #zs room matches 5 run fill -7 207 28 -7 207 29 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 23 12 207 24 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 12 208 23 12 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 38 7 207 38 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 6 208 38 7 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 23 11 207 24 minecraft:stone
execute if score #zs room matches 5 run fill 11 208 23 11 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 38 5 207 38 minecraft:stone
execute if score #zs room matches 5 run fill 3 208 38 5 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill 12 186 12 19 199 20 minecraft:stone
execute if score #zs room matches 6 run fill -18 186 20 -12 199 25 minecraft:stone
execute if score #zs room matches 6 run fill -18 186 27 -12 199 33 minecraft:stone
execute if score #zs room matches 7 run fill -20 186 34 -10 199 39 minecraft:stone
execute if score #zs room matches 8 run fill 13 186 13 18 186 19 minecraft:moss_block
execute if score #zs room matches 8 run fill 13 187 13 18 188 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 13 189 13 18 201 19 minecraft:air
execute if score #zs room matches 8 run fill -17 186 21 -13 186 24 minecraft:moss_block
execute if score #zs room matches 8 run fill -17 187 21 -13 188 24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -17 189 21 -13 201 24 minecraft:air
execute if score #zs room matches 8 run fill -17 186 28 -13 186 32 minecraft:moss_block
execute if score #zs room matches 8 run fill -17 187 28 -13 188 32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -17 189 28 -13 201 32 minecraft:air
execute if score #zs room matches 9 run fill -19 186 35 -11 186 38 minecraft:moss_block
execute if score #zs room matches 9 run fill -19 187 35 -11 188 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -19 189 35 -11 201 38 minecraft:air
execute if score #zs room matches 9 positioned 6 201 3 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 9 positioned 6 201 20 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 9 positioned 6 201 11 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 9 positioned 6 201 25 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 9 positioned 16 203 4 run function rlk:room/prop/f_stump
execute if score #zs room matches 9 positioned 4 201 17 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 9 positioned 10 201 19 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 9 positioned -1 201 35 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned 14 201 13 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 2 201 20 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned 8 201 17 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 4 202 37 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -1 201 37 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 14 201 6 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned 16 201 23 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 12 201 17 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -12 201 21 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned -1 201 35 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 4 202 36 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 4 201 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -1 201 22 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 3 201 10 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -6 202 35 run function rlk:room/prop/f_tree_a
return 10
