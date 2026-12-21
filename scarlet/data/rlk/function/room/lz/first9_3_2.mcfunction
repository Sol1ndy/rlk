# 구역 건설 (first9_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -40 -21 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -1 -22 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 201 -21 -2 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -28 200 -9 -27 200 -8 minecraft:moss_block
execute if score #zs room matches 4 run fill -19 200 -34 -15 200 -31 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -24 200 -21 -23 200 -19 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -25 200 -19 -23 200 -16 minecraft:moss_block
execute if score #zs room matches 4 run fill -6 200 -38 -4 200 -35 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -40 209 -27 -40 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 201 -33 -40 203 -31 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 208 -36 -40 209 -35 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 201 -30 -40 210 -30 minecraft:oak_log
execute if score #zs room matches 4 run fill -40 210 -26 -40 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -35 208 -40 -30 210 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -31 210 -40 -29 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -25 207 -40 -25 208 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -32 210 -40 -29 210 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -27 201 -40 -27 210 -40 minecraft:oak_log
execute if score #zs room matches 4 run fill -40 201 -19 -40 210 -19 minecraft:oak_log
execute if score #zs room matches 4 run fill -40 201 -20 -40 202 -17 minecraft:stone
execute if score #zs room matches 4 run fill -40 208 -7 -40 208 -4 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 207 -13 -40 208 -11 minecraft:stone
execute if score #zs room matches 4 run fill -21 201 -14 -21 201 -11 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 209 -11 -21 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 210 -3 -21 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 209 -13 -21 210 -8 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -27 209 -1 -26 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 204 -1 -36 206 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -25 201 -1 -21 201 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -33 209 -1 -28 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -28 202 -1 -25 204 -1 minecraft:stone
execute if score #zs room matches 4 run fill -1 210 -27 -1 210 -27 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -1 206 -38 -1 206 -37 minecraft:stone
execute if score #zs room matches 4 run fill -9 206 -40 -5 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill -10 206 -40 -7 207 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -6 207 -40 -1 209 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -9 205 -40 -9 207 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -11 204 -40 -11 207 -40 minecraft:stone
execute if score #zs room matches 4 run fill -19 208 -21 -18 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -16 203 -21 -15 204 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -9 201 -21 -9 210 -21 minecraft:oak_log
execute if score #zs room matches 4 run fill -19 202 -21 -18 204 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -39 201 -39 -38 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -39 -29 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -36 -37 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -36 -31 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -35 -38 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -35 -32 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -35 -30 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -34 -35 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -27 -14 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -26 -18 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -26 -14 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -25 -19 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -25 -14 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -24 -20 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -21 -21 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -10 -35 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -9 -39 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -9 -33 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -8 -32 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -7 -34 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -6 -37 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -39 -31 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -39 -31 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -36 -32 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 -36 -32 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -25 -15 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -25 -15 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -24 -19 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -24 -19 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -24 -16 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 -24 -16 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -23 -17 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 -23 -17 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -9 -36 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -9 -36 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -8 -39 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 -8 -39 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -8 -34 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -8 -34 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -7 -37 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -7 -37 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -6 -38 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -6 -38 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -7 -38 202 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -38 203 -7 -38 203 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -6 -39 202 -5 minecraft:dirt
execute if score #zs room matches 5 run fill -39 203 -6 -39 203 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -10 -30 205 -9 minecraft:stone
execute if score #zs room matches 5 run fill -31 206 -10 -30 206 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -38 -8 207 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -11 208 -38 -8 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -39 -8 207 -39 minecraft:stone
execute if score #zs room matches 5 run fill -11 208 -39 -8 208 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -26 -16 207 -25 minecraft:stone
execute if score #zs room matches 5 run fill -17 208 -26 -16 208 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -25 -18 207 -24 minecraft:stone
execute if score #zs room matches 5 run fill -18 208 -25 -18 208 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -24 -17 207 -24 minecraft:stone
execute if score #zs room matches 5 run fill -17 208 -24 -17 208 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -4 -39 207 -2 minecraft:stone
execute if score #zs room matches 5 run fill -39 208 -4 -39 208 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -12 186 -33 -7 199 -21 minecraft:stone
execute if score #zs room matches 6 run fill -40 186 -21 -33 199 -13 minecraft:stone
execute if score #zs room matches 7 run fill -11 186 -32 -8 186 -22 minecraft:moss_block
execute if score #zs room matches 7 run fill -11 187 -32 -8 188 -22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill -11 189 -32 -8 201 -22 minecraft:air
execute if score #zs room matches 8 run fill -39 186 -20 -34 186 -14 minecraft:moss_block
execute if score #zs room matches 8 run fill -39 187 -20 -34 188 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -39 189 -20 -34 201 -14 minecraft:air
execute if score #zs room matches 8 positioned -35 201 -28 run function rlk:room/prop/f_log_z
execute if score #zs room matches 8 positioned -20 201 -33 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 8 positioned -22 201 -36 run function rlk:room/prop/f_log_x
execute if score #zs room matches 8 positioned -26 201 -23 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 8 positioned -18 201 -30 run function rlk:room/prop/f_stump
execute if score #zs room matches 8 positioned -21 201 -30 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -9 201 -26 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned -11 201 -22 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -7 201 -27 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -32 201 -23 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -35 201 -26 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned -35 201 -20 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -24 201 -38 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -29 201 -19 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -15 203 -24 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -33 201 -28 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -22 201 -38 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -36 203 -38 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -32 201 -30 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -28 201 -16 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 9 positioned -5 201 -33 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 9 positioned -15 201 -34 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 9 positioned -4 201 -37 run function rlk:room/prop/f_tree_c
return 9
