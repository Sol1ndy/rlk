# 구역 건설 (levelup4_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 0 19 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 1 19 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 19 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 20 0 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 201 20 19 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 39 18 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 20 18 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 -20 20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 39 201 -20 39 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 21 201 -20 38 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 21 201 -19 38 208 -1 minecraft:air
execute if score #zs room matches 4 run fill 21 209 -19 38 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 0 39 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 201 19 38 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 201 0 38 208 18 minecraft:air
execute if score #zs room matches 5 run fill 20 209 0 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 28 200 3 32 200 5 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 15 200 22 16 200 24 minecraft:moss_block
execute if score #zs room matches 5 run fill 5 200 20 9 200 22 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 30 200 1 32 200 4 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 4 200 17 8 200 20 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 0 210 10 0 210 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 201 0 0 210 0 minecraft:oak_log
execute if score #zs room matches 5 run fill 0 210 4 0 210 6 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 206 8 0 209 9 minecraft:stone
execute if score #zs room matches 5 run fill 0 205 0 0 206 4 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 204 0 3 206 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 11 210 0 16 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 18 208 0 19 208 0 minecraft:stone
execute if score #zs room matches 5 run fill 9 201 0 9 210 0 minecraft:oak_log
execute if score #zs room matches 5 run fill 0 207 36 0 209 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 0 209 35 0 210 37 minecraft:stone
execute if score #zs room matches 5 run fill 0 209 31 0 210 34 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 207 29 0 207 31 minecraft:stone
execute if score #zs room matches 5 run fill 0 209 25 0 210 29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 207 31 0 208 35 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 207 34 19 208 36 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 203 32 19 204 33 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 201 39 19 203 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 19 209 34 19 210 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 201 20 19 210 20 minecraft:oak_log
execute if score #zs room matches 5 run fill 12 209 39 17 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 14 210 39 19 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 3 201 39 3 210 39 minecraft:oak_log
execute if score #zs room matches 5 run fill 8 201 39 9 201 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 209 -15 20 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 -5 20 210 -5 minecraft:oak_log
execute if score #zs room matches 5 run fill 20 203 -19 20 205 -15 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 207 -7 20 207 -2 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 210 -19 20 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 207 -17 20 210 -12 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 201 -8 39 202 -8 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 207 -11 39 209 -11 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 208 -6 39 210 -5 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 207 -17 39 208 -12 minecraft:stone
execute if score #zs room matches 5 run fill 39 201 -20 39 210 -20 minecraft:oak_log
execute if score #zs room matches 5 run fill 26 204 -20 28 205 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 24 209 -20 25 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 34 206 -20 38 208 -20 minecraft:stone
execute if score #zs room matches 5 run fill 39 207 3 39 209 6 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 210 9 39 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 15 39 210 15 minecraft:oak_log
execute if score #zs room matches 5 run fill 31 207 19 35 208 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 34 210 19 39 210 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 20 201 19 20 210 19 minecraft:oak_log
execute if score #zs room matches 5 run fill 25 210 19 28 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 34 207 19 39 210 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 32 210 19 34 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 1 19 210 19 minecraft:air
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 18 210 38 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 38 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 0 38 210 18 minecraft:air
execute if score #zs room matches 6 run fill 34 201 -17 34 201 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -16 33 201 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -16 37 201 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -15 32 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -15 38 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -14 31 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 -14 38 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -13 26 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -13 38 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 -10 37 201 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -9 36 201 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -8 35 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -5 34 201 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -4 25 201 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -4 33 201 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -3 26 201 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -3 32 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -2 31 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 2 6 201 2 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 3 1 201 3 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 3 8 201 3 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 4 8 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 5 7 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 5 9 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 6 5 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 9 31 201 9 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 11 1 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 12 4 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 13 4 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 29 8 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 30 2 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 30 9 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 32 1 201 34 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 32 9 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 33 2 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 33 8 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 34 3 201 36 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -15 35 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -15 35 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -14 32 201 -10 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 -14 32 202 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -14 36 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 -14 36 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -13 31 201 -13 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -13 31 202 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 -13 37 201 -11 minecraft:dirt
execute if score #zs room matches 6 run fill 37 202 -13 37 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -12 31 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 -12 31 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -11 31 201 -11 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 -11 31 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -11 34 201 -11 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -11 34 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -10 27 201 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -10 27 202 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -10 33 201 -5 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -10 33 202 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -8 34 201 -6 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 -8 34 202 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -6 32 201 -4 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 -6 32 202 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -5 31 201 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 -5 31 202 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -4 26 201 -4 minecraft:dirt
execute if score #zs room matches 6 run fill 26 202 -4 26 202 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -4 30 201 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 -4 30 202 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 3 6 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill 2 202 3 6 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 4 1 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 4 1 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 4 7 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill 7 202 4 7 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 5 5 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill 5 202 5 5 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 8 4 201 11 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 8 4 202 11 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 10 3 201 11 minecraft:dirt
execute if score #zs room matches 6 run fill 2 202 10 3 202 11 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 30 7 201 32 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 30 7 202 32 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 32 2 201 32 minecraft:dirt
execute if score #zs room matches 6 run fill 2 202 32 2 202 32 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 32 8 201 32 minecraft:dirt
execute if score #zs room matches 6 run fill 8 202 32 8 202 32 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 33 3 201 33 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 33 3 202 33 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -11 30 202 -5 minecraft:dirt
execute if score #zs room matches 6 run fill 29 203 -11 30 203 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -10 28 202 -5 minecraft:dirt
execute if score #zs room matches 6 run fill 28 203 -10 28 203 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -10 31 202 -6 minecraft:dirt
execute if score #zs room matches 6 run fill 31 203 -10 31 203 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -9 32 202 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 32 203 -9 32 203 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 5 4 202 5 minecraft:dirt
execute if score #zs room matches 6 run fill 2 203 5 4 203 5 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 6 2 202 9 minecraft:dirt
execute if score #zs room matches 6 run fill 2 203 6 2 203 9 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 8 3 202 9 minecraft:dirt
execute if score #zs room matches 6 run fill 3 203 8 3 203 9 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 2 12 205 3 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 12 206 2 12 206 3 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 1 12 205 1 minecraft:stone
execute if score #zs room matches 6 run fill 9 206 1 12 206 1 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 2 11 205 3 minecraft:stone
execute if score #zs room matches 6 run fill 9 206 2 11 206 3 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -11 36 207 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 35 208 -11 36 208 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -10 35 207 -9 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 34 208 -10 35 208 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 30 12 207 30 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 12 208 30 12 208 30 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -12 28 207 -11 minecraft:stone
execute if score #zs room matches 6 run fill 27 208 -12 28 208 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -10 36 207 -10 minecraft:stone
execute if score #zs room matches 6 run fill 36 208 -10 36 208 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 6 4 207 7 minecraft:stone
execute if score #zs room matches 6 run fill 3 208 6 4 208 7 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 29 11 207 31 minecraft:stone
execute if score #zs room matches 6 run fill 11 208 29 11 208 31 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 30 10 207 30 minecraft:stone
execute if score #zs room matches 6 run fill 10 208 30 10 208 30 minecraft:podzol
execute if score #zs room matches 6 run fill 19 186 2 24 199 7 minecraft:stone
execute if score #zs room matches 7 run fill 26 186 2 31 199 7 minecraft:stone
execute if score #zs room matches 7 run fill 33 186 2 39 199 7 minecraft:stone
execute if score #zs room matches 8 run fill 19 186 11 24 199 15 minecraft:stone
execute if score #zs room matches 8 run fill 26 186 11 39 199 15 minecraft:stone
execute if score #zs room matches 9 run fill 20 186 3 23 186 6 minecraft:moss_block
execute if score #zs room matches 9 run fill 20 187 3 23 188 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 20 189 3 23 201 6 minecraft:air
execute if score #zs room matches 9 run fill 27 186 3 30 186 6 minecraft:moss_block
execute if score #zs room matches 9 run fill 27 187 3 30 188 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 27 189 3 30 201 6 minecraft:air
execute if score #zs room matches 9 run fill 34 186 3 38 186 6 minecraft:moss_block
execute if score #zs room matches 9 run fill 34 187 3 38 188 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 34 189 3 38 201 6 minecraft:air
execute if score #zs room matches 10 run fill 20 186 12 23 186 14 minecraft:moss_block
execute if score #zs room matches 10 run fill 20 187 12 23 188 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 20 189 12 23 201 14 minecraft:air
execute if score #zs room matches 10 run fill 27 186 12 38 186 14 minecraft:moss_block
execute if score #zs room matches 10 run fill 27 187 12 38 188 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 27 189 12 38 201 14 minecraft:air
execute if score #zs room matches 10 positioned 9 201 26 run function rlk:room/prop/f_stump
execute if score #zs room matches 10 positioned 26 201 3 run function rlk:room/prop/f_log_z
execute if score #zs room matches 10 positioned 13 201 17 run function rlk:room/prop/f_stump
execute if score #zs room matches 10 positioned 33 201 1 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 10 positioned 27 201 11 run function rlk:room/prop/f_log_x
execute if score #zs room matches 10 positioned 31 201 7 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 10 positioned 31 203 -12 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 10 positioned 6 201 21 run function rlk:room/prop/f_log_x
execute if score #zs room matches 10 positioned 3 201 25 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 10 positioned 1 202 33 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 10 positioned 33 203 -14 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 10 positioned 3 202 36 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 4 204 5 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 15 201 4 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned 27 201 3 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 8 201 35 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 4 202 12 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned 6 201 15 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned 11 201 27 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 7 201 8 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 8 201 9 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 8 201 6 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned 11 201 14 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 16 201 34 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 7 201 9 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned 35 201 -4 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 3 201 24 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 14 201 36 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 30 201 -1 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 18 201 36 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned 29 201 8 run function rlk:room/prop/f_flower
execute if score #zs room matches 11 positioned 14 201 19 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 11 positioned 16 201 15 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 11 positioned 17 201 8 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 11 positioned 19 201 9 run function rlk:room/prop/f_grass
return 11
