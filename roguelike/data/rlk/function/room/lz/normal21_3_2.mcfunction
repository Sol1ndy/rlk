# 구역 건설 (normal21_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 19 -21 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 0 -1 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 201 19 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 2 run fill -20 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 1 201 -20 18 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 4 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 0 19 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 201 19 18 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 201 0 18 208 18 minecraft:air
execute if score #zs room matches 5 run fill 0 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -13 200 7 -9 200 9 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -26 200 11 -23 200 13 minecraft:moss_block
execute if score #zs room matches 5 run fill 9 200 10 12 200 12 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 1 200 16 4 200 18 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -39 200 13 -37 200 15 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -36 200 14 -34 200 16 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 14 200 -6 18 200 -5 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -17 200 10 -13 200 13 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -40 209 6 -40 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 202 15 -40 204 18 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -40 201 3 -40 210 3 minecraft:oak_log
execute if score #zs room matches 5 run fill -29 209 0 -26 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -29 201 0 -29 210 0 minecraft:oak_log
execute if score #zs room matches 5 run fill -30 208 0 -25 210 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -31 209 0 -27 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -29 210 0 -26 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -37 209 19 -37 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -25 201 19 -23 201 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill -37 208 19 -37 210 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill -28 201 19 -25 202 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill -39 201 19 -36 202 19 minecraft:moss_block
execute if score #zs room matches 5 run fill -18 205 0 -18 207 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -5 208 0 -1 210 0 minecraft:stone
execute if score #zs room matches 5 run fill -19 202 0 -16 202 0 minecraft:stone
execute if score #zs room matches 5 run fill -17 201 19 -13 201 19 minecraft:stone
execute if score #zs room matches 5 run fill -15 209 19 -11 210 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill -7 201 19 -7 210 19 minecraft:oak_log
execute if score #zs room matches 5 run fill -6 210 19 -6 210 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -15 202 19 -14 205 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -15 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 210 -13 0 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -19 0 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 201 -11 19 203 -6 minecraft:stone
execute if score #zs room matches 5 run fill 19 205 -16 19 207 -13 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 204 -12 19 204 -9 minecraft:cobblestone
execute if score #zs room matches 5 run fill 5 209 -20 7 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 6 210 -20 11 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 5 210 -20 9 210 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 1 201 -20 2 202 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 209 16 19 210 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 201 14 19 201 16 minecraft:moss_block
execute if score #zs room matches 5 run fill 10 209 19 12 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 16 202 19 16 202 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill 15 204 19 18 207 19 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 5 run fill -20 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 0 18 210 18 minecraft:air
execute if score #zs room matches 5 run fill 3 201 -18 3 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -16 2 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -14 1 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -14 12 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -13 12 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -11 4 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 -11 11 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -10 9 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 1 -2 201 1 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 2 6 201 2 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 3 -20 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 3 -8 201 3 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 3 6 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 4 -21 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 4 -18 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 4 -7 201 4 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 4 4 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 5 -23 201 9 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 5 -17 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 5 -4 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 6 -29 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 6 -2 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 6 3 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 6 5 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 7 -33 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 7 -28 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 7 -24 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 7 -19 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 7 1 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 8 -28 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 8 1 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 9 -34 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 9 -17 201 9 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 10 -18 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 11 -29 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 12 18 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -13 6 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 -13 6 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -13 10 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 9 202 -13 10 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -11 9 201 -11 minecraft:dirt
execute if score #zs room matches 6 run fill 5 202 -11 9 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 1 -3 201 3 minecraft:dirt
execute if score #zs room matches 6 run fill -7 202 1 -3 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 2 -2 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill -2 202 2 -2 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 3 4 201 3 minecraft:dirt
execute if score #zs room matches 6 run fill -1 202 3 4 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 4 -3 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill -6 202 4 -3 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 4 3 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill -1 202 4 3 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 5 -3 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill -3 202 5 -3 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 6 1 201 6 minecraft:dirt
execute if score #zs room matches 6 run fill -1 202 6 1 202 6 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 7 -30 201 8 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 7 -30 202 8 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 8 -33 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 8 -33 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 8 -29 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill -29 202 8 -29 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 9 -32 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 9 -32 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 8 7 205 10 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 7 206 8 7 206 10 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 9 6 205 9 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 6 206 9 6 206 9 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 9 8 205 9 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 8 206 9 8 206 9 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 1 -8 206 1 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -12 207 1 -8 207 1 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 2 -10 206 2 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -12 207 2 -10 207 2 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 6 -16 206 7 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -17 207 6 -16 207 7 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 7 -34 206 7 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -35 207 7 -34 207 7 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 7 -18 206 8 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -18 207 7 -18 207 8 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 8 -17 206 8 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -17 207 8 -17 207 8 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 2 -8 206 2 minecraft:stone
execute if score #zs room matches 6 run fill -9 207 2 -8 207 2 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 8 -34 206 8 minecraft:stone
execute if score #zs room matches 6 run fill -35 207 8 -34 207 8 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 14 -17 207 15 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -18 208 14 -17 208 15 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 -13 8 207 -12 minecraft:stone
execute if score #zs room matches 6 run fill 7 208 -13 8 208 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 9 -30 207 10 minecraft:stone
execute if score #zs room matches 6 run fill -31 208 9 -30 208 10 minecraft:podzol
execute if score #zs room matches 6 run fill 0 186 -7 6 199 0 minecraft:stone
execute if score #zs room matches 7 run fill 11 186 -1 16 199 5 minecraft:stone
execute if score #zs room matches 7 run fill 11 186 7 16 199 12 minecraft:stone
execute if score #zs room matches 8 run fill 11 186 14 16 199 19 minecraft:stone
execute if score #zs room matches 8 run fill 1 186 -6 5 186 -1 minecraft:moss_block
execute if score #zs room matches 8 run fill 1 187 -6 5 188 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 1 189 -6 5 201 -1 minecraft:air
execute if score #zs room matches 9 run fill 12 186 0 15 186 4 minecraft:moss_block
execute if score #zs room matches 9 run fill 12 187 0 15 188 4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 12 189 0 15 201 4 minecraft:air
execute if score #zs room matches 9 run fill 12 186 8 15 186 11 minecraft:moss_block
execute if score #zs room matches 9 run fill 12 187 8 15 188 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 12 189 8 15 201 11 minecraft:air
execute if score #zs room matches 9 run fill 12 186 15 15 186 18 minecraft:moss_block
execute if score #zs room matches 9 run fill 12 187 15 15 188 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 12 189 15 15 201 18 minecraft:air
execute if score #zs room matches 9 positioned -25 201 8 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 9 positioned 6 201 -7 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 9 positioned 9 201 2 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 9 positioned -16 201 11 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 9 positioned 14 201 -6 run function rlk:room/prop/f_log_z
execute if score #zs room matches 9 positioned -16 201 17 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 9 positioned -3 203 5 run function rlk:room/prop/f_stump
execute if score #zs room matches 9 positioned -35 201 15 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -24 201 11 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned 18 201 -1 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned 5 201 9 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 10 201 -6 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -3 203 3 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 15 201 -11 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned -8 201 5 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 2 201 -7 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -6 203 3 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 13 201 11 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned -24 201 11 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 3 201 -3 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -36 201 9 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 18 202 18 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned 5 201 9 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 18 201 -1 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -14 201 7 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -23 201 4 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -1 201 13 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned -27 201 11 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 7 201 18 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned -19 201 12 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 15 201 9 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -2 201 11 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 10 positioned -12 201 15 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 10 positioned -31 201 14 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 10 positioned -27 201 16 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 10 positioned -12 201 14 run function rlk:room/prop/f_moss
return 10
