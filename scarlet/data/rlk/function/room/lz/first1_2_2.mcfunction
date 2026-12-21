# 구역 건설 (first1_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -40 -1 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -21 -1 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -39 -1 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -40 19 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 201 -21 19 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 201 -39 19 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 0 209 -39 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 201 -40 38 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 201 -21 38 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 201 -39 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -39 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -28 23 200 -27 minecraft:moss_block
execute if score #zs room matches 4 run fill 26 200 -33 29 200 -30 minecraft:moss_block
execute if score #zs room matches 4 run fill -6 200 -26 -3 200 -24 minecraft:moss_block
execute if score #zs room matches 4 run fill 32 200 -34 33 200 -33 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -13 200 -28 -10 200 -27 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -9 200 -24 -6 200 -23 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 20 200 -23 24 200 -22 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 200 -25 1 200 -22 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -20 209 -39 -20 210 -38 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -20 201 -34 -20 210 -34 minecraft:oak_log
execute if score #zs room matches 4 run fill -20 201 -23 -20 210 -23 minecraft:oak_log
execute if score #zs room matches 4 run fill -6 201 -40 -6 210 -40 minecraft:oak_log
execute if score #zs room matches 4 run fill -5 208 -40 -1 210 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 201 -40 -20 210 -40 minecraft:oak_log
execute if score #zs room matches 4 run fill -14 208 -40 -9 209 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -18 204 -21 -17 205 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -12 206 -21 -10 206 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -12 206 -21 -10 207 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -8 207 -21 -6 207 -21 minecraft:stone
execute if score #zs room matches 4 run fill -13 209 -21 -9 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 201 -21 -20 210 -21 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 209 -40 3 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 5 204 -40 6 204 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 8 204 -40 12 206 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 1 201 -21 6 204 -21 minecraft:stone
execute if score #zs room matches 4 run fill 4 210 -21 8 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 3 206 -21 5 209 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 209 -21 19 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 208 -40 39 209 -36 minecraft:stone
execute if score #zs room matches 4 run fill 39 210 -34 39 210 -31 minecraft:stone
execute if score #zs room matches 4 run fill 39 210 -33 39 210 -28 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 209 -38 39 210 -35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 203 -39 39 203 -38 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 39 205 -32 39 205 -30 minecraft:moss_block
execute if score #zs room matches 4 run fill 23 203 -40 27 203 -40 minecraft:stone
execute if score #zs room matches 4 run fill 24 201 -40 24 210 -40 minecraft:oak_log
execute if score #zs room matches 4 run fill 23 205 -40 27 206 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 21 204 -21 24 207 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 34 205 -21 36 205 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 23 209 -21 25 210 -21 minecraft:stone
execute if score #zs room matches 4 run fill 26 201 -21 26 210 -21 minecraft:oak_log
execute if score #zs room matches 4 run fill 20 209 -21 25 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -39 19 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -39 38 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -19 201 -36 -19 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -35 -17 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -34 -17 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -33 -16 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -32 -15 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -32 5 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -32 20 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -32 38 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -31 -14 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -31 1 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -31 15 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -31 20 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -30 17 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -29 -13 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -29 5 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -28 -16 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -27 3 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -27 16 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -34 -18 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -34 -18 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -33 -17 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -33 -17 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -32 -16 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 -32 -16 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -31 17 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 -31 17 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -30 16 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 -30 16 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -22 -18 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -22 -18 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -27 -18 202 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -19 203 -27 -18 203 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -28 3 207 -28 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 3 208 -28 3 208 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -29 3 207 -29 minecraft:stone
execute if score #zs room matches 5 run fill 2 208 -29 3 208 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -28 2 207 -28 minecraft:stone
execute if score #zs room matches 5 run fill 2 208 -28 2 208 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 22 186 -32 28 199 -27 minecraft:stone
execute if score #zs room matches 5 run fill 19 186 -29 23 199 -23 minecraft:stone
execute if score #zs room matches 6 run fill 27 186 -29 39 199 -23 minecraft:stone
execute if score #zs room matches 7 run fill 22 186 -28 25 199 -25 minecraft:stone
execute if score #zs room matches 7 run fill 26 186 -28 28 199 -23 minecraft:stone
execute if score #zs room matches 7 run fill 22 186 -26 24 199 -23 minecraft:stone
execute if score #zs room matches 7 run fill 23 186 -31 27 186 -28 minecraft:moss_block
execute if score #zs room matches 7 run fill 23 187 -31 27 188 -28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill 23 189 -31 27 201 -28 minecraft:air
execute if score #zs room matches 7 run fill 20 186 -28 22 186 -24 minecraft:moss_block
execute if score #zs room matches 7 run fill 20 187 -28 22 188 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill 20 189 -28 22 201 -24 minecraft:air
execute if score #zs room matches 7 run fill 28 186 -28 38 186 -24 minecraft:moss_block
execute if score #zs room matches 8 run fill 28 187 -28 38 188 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 28 189 -28 38 201 -24 minecraft:air
execute if score #zs room matches 8 run fill 23 186 -27 24 186 -26 minecraft:moss_block
execute if score #zs room matches 8 run fill 23 187 -27 24 188 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 23 189 -27 24 201 -26 minecraft:air
execute if score #zs room matches 8 run fill 27 186 -27 27 186 -24 minecraft:moss_block
execute if score #zs room matches 8 run fill 27 187 -27 27 188 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 27 189 -27 27 201 -24 minecraft:air
execute if score #zs room matches 8 run fill 23 186 -25 23 186 -24 minecraft:moss_block
execute if score #zs room matches 8 run fill 23 187 -25 23 188 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 23 189 -25 23 201 -24 minecraft:air
execute if score #zs room matches 8 positioned -13 201 -22 run function rlk:room/prop/f_stump
execute if score #zs room matches 8 positioned -15 201 -24 run function rlk:room/prop/f_stump
execute if score #zs room matches 8 positioned 33 201 -30 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 8 positioned -5 201 -25 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 8 positioned -10 201 -33 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 8 positioned -15 201 -28 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 8 positioned -9 201 -26 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 8 positioned -10 201 -23 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned 35 201 -30 run function rlk:room/prop/f_moss
execute if score #zs room matches 8 positioned 19 201 -27 run function rlk:room/prop/f_moss
execute if score #zs room matches 8 positioned 31 201 -25 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 33 201 -23 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -4 201 -36 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -10 201 -29 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 7 201 -24 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 15 201 -37 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 38 201 -35 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -15 201 -25 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -7 201 -23 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 12 201 -37 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -7 201 -31 run function rlk:room/prop/f_tree_a
return 9
