# 구역 건설 (normal13_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -21 -41 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -21 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 -21 -21 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 -39 -21 208 -22 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -39 -21 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 201 -21 -2 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -31 200 -32 -30 200 -30 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -32 200 -31 -30 200 -29 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -55 200 -25 -53 200 -22 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -31 200 -32 -30 200 -31 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -42 200 -23 -41 200 -22 minecraft:moss_block
execute if score #zs room matches 4 run fill -7 200 -36 -3 200 -35 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -52 200 -28 -50 200 -26 minecraft:moss_block
execute if score #zs room matches 4 run fill -7 200 -36 -6 200 -33 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -31 200 -28 -27 200 -25 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -16 200 -33 -12 200 -32 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 209 -23 -60 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 210 -36 -60 210 -33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 201 -32 -60 210 -32 minecraft:oak_log
execute if score #zs room matches 4 run fill -60 201 -28 -60 210 -28 minecraft:oak_log
execute if score #zs room matches 4 run fill -60 204 -31 -60 207 -29 minecraft:moss_block
execute if score #zs room matches 4 run fill -51 210 -40 -50 210 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -52 204 -40 -52 204 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -49 209 -40 -45 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -52 210 -21 -50 210 -21 minecraft:stone
execute if score #zs room matches 4 run fill -53 209 -21 -51 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -45 203 -21 -41 204 -21 minecraft:stone
execute if score #zs room matches 4 run fill -58 205 -21 -55 206 -21 minecraft:stone
execute if score #zs room matches 4 run fill -54 209 -21 -51 210 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -59 202 -21 -58 202 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -30 208 -40 -26 208 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -30 201 -40 -27 201 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -40 209 -40 -39 209 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -39 208 -40 -39 208 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -36 209 -40 -32 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -36 205 -21 -36 205 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -30 201 -21 -30 210 -21 minecraft:oak_log
execute if score #zs room matches 4 run fill -25 202 -21 -22 203 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -1 209 -28 -1 210 -27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 201 -29 -1 210 -29 minecraft:oak_log
execute if score #zs room matches 4 run fill -1 203 -37 -1 206 -34 minecraft:stone
execute if score #zs room matches 4 run fill -1 203 -30 -1 204 -29 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 201 -40 -20 210 -40 minecraft:oak_log
execute if score #zs room matches 4 run fill -20 205 -40 -17 208 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -20 203 -40 -15 204 -40 minecraft:stone
execute if score #zs room matches 4 run fill -16 210 -40 -16 210 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -3 205 -40 -3 208 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -4 207 -21 -3 210 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -17 202 -21 -15 202 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -16 205 -21 -12 206 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -13 207 -21 -8 207 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -14 209 -21 -13 210 -21 minecraft:stone
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -39 -41 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -21 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -39 -21 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -52 201 -39 -52 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -39 -25 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -39 -18 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -38 -53 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -38 -27 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -37 -54 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -37 -26 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -36 -55 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -35 -56 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -35 -19 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -35 -17 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -34 -25 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -34 -21 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -33 -54 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -32 -53 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -32 -50 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -30 -24 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -29 -48 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -29 -23 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -28 -47 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -28 -22 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -27 -46 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -26 -49 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -26 -45 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -26 -22 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -26 -17 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -24 -24 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -23 -50 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -22 -52 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -39 -19 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -39 -19 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -37 -53 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 -37 -53 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -37 -25 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -37 -25 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -36 -54 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 -36 -54 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -35 -21 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -35 -21 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -34 -22 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -34 -22 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -33 -24 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -33 -24 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -33 -22 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -33 -22 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -30 -23 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 -30 -23 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -26 -48 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -26 -48 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -25 -47 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 -25 -47 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -23 -49 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 -23 -49 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -22 -50 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 -22 -50 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -33 -23 202 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -23 203 -33 -23 203 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -36 -37 205 -34 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -37 206 -36 -37 206 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -35 -38 205 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -38 206 -35 -38 206 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -35 -36 205 -35 minecraft:stone
execute if score #zs room matches 5 run fill -36 206 -35 -36 206 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -29 -37 206 -27 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -37 207 -29 -37 207 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -28 -38 206 -27 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -38 207 -28 -38 207 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -22 -25 206 -22 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -26 207 -22 -25 207 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -29 -36 206 -28 minecraft:stone
execute if score #zs room matches 5 run fill -36 207 -29 -36 207 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -22 -24 206 -22 minecraft:stone
execute if score #zs room matches 5 run fill -24 207 -22 -24 207 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -31 -44 207 -31 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -45 208 -31 -44 208 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -30 -44 207 -30 minecraft:stone
execute if score #zs room matches 5 run fill -46 208 -30 -44 208 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -29 -45 207 -29 minecraft:stone
execute if score #zs room matches 5 run fill -46 208 -29 -45 208 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -60 186 -30 -51 199 -25 minecraft:stone
execute if score #zs room matches 6 run fill -60 186 -26 -54 199 -21 minecraft:stone
execute if score #zs room matches 6 run fill -59 186 -29 -52 186 -26 minecraft:moss_block
execute if score #zs room matches 6 run fill -59 187 -29 -52 188 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill -59 189 -29 -52 201 -26 minecraft:air
execute if score #zs room matches 7 run fill -59 186 -25 -55 186 -22 minecraft:moss_block
execute if score #zs room matches 7 run fill -59 187 -25 -55 188 -22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill -59 189 -25 -55 201 -22 minecraft:air
execute if score #zs room matches 7 positioned -45 201 -36 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 7 positioned -33 201 -24 run function rlk:room/prop/f_stump
execute if score #zs room matches 7 positioned -17 201 -32 run function rlk:room/prop/f_stump
execute if score #zs room matches 7 positioned -39 201 -24 run function rlk:room/prop/f_stump
execute if score #zs room matches 7 positioned -14 201 -34 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 7 positioned -59 201 -34 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 7 positioned -49 201 -32 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 7 positioned -9 201 -36 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 7 positioned -11 201 -28 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 7 positioned -50 201 -34 run function rlk:room/prop/f_stump
execute if score #zs room matches 7 positioned -41 201 -27 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 7 positioned -41 201 -36 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned -2 201 -31 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned -28 201 -39 run function rlk:room/prop/f_petal
execute if score #zs room matches 7 positioned -27 201 -39 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned -22 203 -31 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned -35 201 -33 run function rlk:room/prop/f_moss
execute if score #zs room matches 7 positioned -34 201 -27 run function rlk:room/prop/f_petal
execute if score #zs room matches 7 positioned -29 201 -30 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned -23 204 -31 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned -18 202 -22 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned -58 201 -34 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned -8 201 -28 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned -11 201 -24 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned -4 201 -28 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned -41 201 -29 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned -28 201 -34 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -10 201 -32 run function rlk:room/prop/f_tree_a
return 8
