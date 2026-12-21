# 구역 건설 (levelup2_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -60 -21 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -59 -21 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -59 -21 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -40 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 201 -40 -21 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -40 -22 208 -21 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -40 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 -20 -40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -39 201 -1 -22 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -60 -1 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 201 -60 -2 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 201 -41 -2 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -29 200 -32 -26 200 -30 minecraft:moss_block
execute if score #zs room matches 5 run fill -32 200 -4 -31 200 -3 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -27 200 -40 -25 200 -39 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -16 200 -53 -12 200 -50 minecraft:moss_block
execute if score #zs room matches 5 run fill -34 200 -11 -30 200 -9 minecraft:moss_block
execute if score #zs room matches 5 run fill -27 200 -53 -25 200 -51 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -4 200 -51 -2 200 -50 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -25 200 -38 -24 200 -37 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -34 200 -56 -31 200 -53 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -29 200 -30 -25 200 -27 minecraft:moss_block
execute if score #zs room matches 5 run fill -22 200 -48 -20 200 -47 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -29 200 -52 -27 200 -49 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 205 -47 -40 206 -45 minecraft:stone
execute if score #zs room matches 5 run fill -40 205 -47 -40 207 -43 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 201 -50 -40 202 -49 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 210 -54 -40 210 -53 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -27 208 -60 -25 210 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -39 208 -60 -37 210 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -28 201 -60 -28 210 -60 minecraft:oak_log
execute if score #zs room matches 5 run fill -40 202 -29 -40 202 -28 minecraft:stone
execute if score #zs room matches 5 run fill -40 209 -33 -40 210 -32 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 208 -36 -40 208 -34 minecraft:stone
execute if score #zs room matches 5 run fill -40 209 -31 -40 210 -31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 207 -25 -40 208 -25 minecraft:stone
execute if score #zs room matches 5 run fill -21 210 -36 -21 210 -36 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 204 -38 -21 206 -35 minecraft:stone
execute if score #zs room matches 5 run fill -21 209 -29 -21 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 -30 -21 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 209 -23 -21 209 -23 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -21 205 -40 -21 205 -36 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 201 -8 -40 210 -8 minecraft:oak_log
execute if score #zs room matches 5 run fill -40 201 -10 -40 210 -10 minecraft:oak_log
execute if score #zs room matches 5 run fill -40 201 -17 -40 210 -17 minecraft:oak_log
execute if score #zs room matches 5 run fill -40 209 -12 -40 210 -8 minecraft:stone
execute if score #zs room matches 5 run fill -21 201 -9 -21 210 -9 minecraft:oak_log
execute if score #zs room matches 5 run fill -21 208 -11 -21 210 -8 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -21 210 -11 -21 210 -7 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 204 -19 -21 206 -19 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 201 -12 -21 202 -11 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 201 -9 -21 210 -9 minecraft:oak_log
execute if score #zs room matches 5 run fill -32 210 -1 -28 210 -1 minecraft:stone
execute if score #zs room matches 5 run fill -38 201 -1 -38 201 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -27 202 -1 -23 205 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 209 -51 -1 210 -51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 210 -52 -1 210 -47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 201 -50 -1 210 -50 minecraft:oak_log
execute if score #zs room matches 5 run fill -1 201 -54 -1 201 -49 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 203 -55 -1 203 -52 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 201 -60 -20 210 -60 minecraft:oak_log
execute if score #zs room matches 5 run fill -19 206 -60 -14 206 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -13 201 -60 -13 210 -60 minecraft:oak_log
execute if score #zs room matches 5 run fill -18 210 -60 -13 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -16 208 -41 -13 208 -41 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -4 202 -41 -2 203 -41 minecraft:stone
execute if score #zs room matches 5 run fill -13 201 -41 -13 210 -41 minecraft:oak_log
execute if score #zs room matches 5 run fill -12 207 -41 -11 208 -41 minecraft:stone
execute if score #zs room matches 5 run fill -7 201 -41 -3 201 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill -19 210 -41 -16 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -21 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -22 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 5 run fill -18 201 -59 -18 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -59 -12 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -57 -13 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -54 -35 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -52 -35 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -52 -10 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -51 -11 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -51 -8 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -50 -9 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -46 -12 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -45 -33 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -45 -10 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -44 -33 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -44 -10 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -43 -34 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -42 -39 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -42 -35 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -41 -36 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -30 -33 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -29 -31 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -28 -34 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -28 -30 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -27 -31 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -26 -29 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -23 -35 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -23 -31 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -22 -36 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -22 -32 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -21 -33 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -20 -33 201 -20 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -8 -37 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -59 -13 201 -58 minecraft:dirt
execute if score #zs room matches 6 run fill -17 202 -59 -13 202 -58 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -52 -36 201 -43 minecraft:dirt
execute if score #zs room matches 6 run fill -39 202 -52 -36 202 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -50 -10 201 -46 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 -50 -10 202 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -46 -11 201 -46 minecraft:dirt
execute if score #zs room matches 6 run fill -11 202 -46 -11 202 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -45 -35 201 -43 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 -45 -35 202 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -44 -34 201 -44 minecraft:dirt
execute if score #zs room matches 6 run fill -34 202 -44 -34 202 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -42 -36 201 -42 minecraft:dirt
execute if score #zs room matches 6 run fill -38 202 -42 -36 202 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -28 -33 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 -28 -33 202 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -27 -32 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 -27 -32 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -26 -31 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill -31 202 -26 -31 202 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -23 -33 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -34 202 -23 -33 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -22 -35 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 -22 -35 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -21 -38 205 -19 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -39 206 -21 -38 206 -19 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -6 -25 205 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -27 206 -6 -25 206 -6 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -5 -26 205 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -26 206 -5 -26 206 -5 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -57 -7 205 -56 minecraft:stone
execute if score #zs room matches 6 run fill -8 206 -57 -7 206 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 -56 -9 205 -55 minecraft:stone
execute if score #zs room matches 6 run fill -9 206 -56 -9 206 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -55 -8 205 -55 minecraft:stone
execute if score #zs room matches 6 run fill -8 206 -55 -8 206 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -7 -26 205 -7 minecraft:stone
execute if score #zs room matches 6 run fill -26 206 -7 -26 206 -7 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -24 -31 207 -24 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -33 208 -24 -31 208 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -23 -32 207 -23 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -32 208 -23 -32 208 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -25 -32 207 -25 minecraft:stone
execute if score #zs room matches 6 run fill -32 208 -25 -32 208 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -16 -35 207 -14 minecraft:stone
execute if score #zs room matches 6 run fill -35 208 -16 -35 208 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -15 -36 207 -15 minecraft:stone
execute if score #zs room matches 6 run fill -36 208 -15 -36 208 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -15 -34 207 -15 minecraft:stone
execute if score #zs room matches 6 run fill -34 208 -15 -34 208 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -21 186 -55 -13 199 -48 minecraft:stone
execute if score #zs room matches 7 run fill -35 186 -10 -31 199 -1 minecraft:stone
execute if score #zs room matches 7 run fill -20 186 -54 -14 186 -49 minecraft:moss_block
execute if score #zs room matches 7 run fill -20 187 -54 -14 188 -49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -20 189 -54 -14 201 -49 minecraft:air
execute if score #zs room matches 8 run fill -34 186 -9 -32 186 -2 minecraft:moss_block
execute if score #zs room matches 8 run fill -34 187 -9 -32 188 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -34 189 -9 -32 201 -2 minecraft:air
execute if score #zs room matches 8 positioned -25 201 -48 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 8 positioned -28 201 -29 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 8 positioned -28 201 -44 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 8 positioned -31 201 -19 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 8 positioned -18 201 -48 run function rlk:room/prop/f_stump
execute if score #zs room matches 8 positioned -16 201 -46 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 8 positioned -5 201 -46 run function rlk:room/prop/f_log_x
execute if score #zs room matches 8 positioned -29 201 -12 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 8 positioned -10 202 -52 run function rlk:room/prop/f_moss
execute if score #zs room matches 8 positioned -32 201 -36 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned -29 201 -20 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -33 201 -49 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -35 201 -56 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -13 203 -58 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned -35 201 -7 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned -27 201 -42 run function rlk:room/prop/f_moss
execute if score #zs room matches 8 positioned -27 201 -47 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -22 201 -38 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned -34 202 -28 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -34 202 -30 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -23 201 -16 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -14 201 -55 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -39 201 -12 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -26 201 -38 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -32 201 -15 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned -15 201 -50 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -26 201 -13 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -6 201 -59 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -31 201 -32 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 9 positioned -34 201 -35 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 9 positioned -26 201 -24 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 9 positioned -5 201 -54 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 9 positioned -27 201 -22 run function rlk:room/prop/f_grass
return 9
