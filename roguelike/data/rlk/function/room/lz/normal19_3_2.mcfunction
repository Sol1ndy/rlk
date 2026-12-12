# 구역 건설 (normal19_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -21 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -20 -60 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -41 201 -20 -41 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 -1 -42 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 -20 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -20 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 -60 -40 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -21 201 -60 -21 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -39 201 -60 -22 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -39 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -40 -21 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 201 -21 -22 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -56 200 -39 -53 200 -37 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -55 200 -29 -54 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -30 200 -45 -27 200 -44 minecraft:moss_block
execute if score #zs room matches 5 run fill -31 200 -28 -30 200 -27 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -57 200 -27 -54 200 -25 minecraft:moss_block
execute if score #zs room matches 5 run fill -41 200 -39 -38 200 -36 minecraft:moss_block
execute if score #zs room matches 5 run fill -27 200 -47 -26 200 -45 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -46 200 -23 -43 200 -22 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -37 200 -34 -34 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -54 200 -3 -50 200 -2 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -51 200 -31 -47 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -60 205 -26 -60 208 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 207 -26 -60 208 -24 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 205 -28 -60 206 -23 minecraft:moss_block
execute if score #zs room matches 5 run fill -46 204 -40 -41 205 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -50 201 -40 -50 210 -40 minecraft:oak_log
execute if score #zs room matches 5 run fill -51 201 -40 -51 210 -40 minecraft:oak_log
execute if score #zs room matches 5 run fill -58 201 -40 -58 210 -40 minecraft:oak_log
execute if score #zs room matches 5 run fill -50 205 -40 -50 208 -40 minecraft:stone
execute if score #zs room matches 5 run fill -52 203 -40 -48 204 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 207 -11 -60 210 -11 minecraft:stone
execute if score #zs room matches 5 run fill -60 210 -4 -60 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -17 -60 210 -15 minecraft:stone
execute if score #zs room matches 5 run fill -60 209 -14 -60 210 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 204 -9 -60 204 -9 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 201 -20 -60 210 -20 minecraft:oak_log
execute if score #zs room matches 5 run fill -41 210 -12 -41 210 -7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -41 202 -10 -41 205 -9 minecraft:stone
execute if score #zs room matches 5 run fill -41 204 -12 -41 207 -12 minecraft:stone
execute if score #zs room matches 5 run fill -45 206 -1 -41 206 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill -51 205 -1 -46 206 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -50 209 -1 -46 210 -1 minecraft:stone
execute if score #zs room matches 5 run fill -40 201 -53 -40 204 -50 minecraft:stone
execute if score #zs room matches 5 run fill -40 201 -43 -40 210 -43 minecraft:oak_log
execute if score #zs room matches 5 run fill -40 201 -49 -40 210 -49 minecraft:oak_log
execute if score #zs room matches 5 run fill -40 202 -45 -40 202 -44 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 207 -47 -21 210 -43 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 201 -60 -21 203 -58 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 204 -57 -21 206 -55 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 201 -58 -21 202 -53 minecraft:stone
execute if score #zs room matches 5 run fill -21 205 -45 -21 206 -42 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 207 -49 -21 209 -46 minecraft:moss_block
execute if score #zs room matches 5 run fill -39 210 -60 -39 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -26 205 -60 -23 208 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -28 201 -60 -28 210 -60 minecraft:oak_log
execute if score #zs room matches 5 run fill -21 209 -36 -21 210 -33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 203 -30 -21 204 -30 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 209 -28 -21 210 -23 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 207 -33 -21 210 -31 minecraft:moss_block
execute if score #zs room matches 5 run fill -28 210 -21 -27 210 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -32 201 -21 -32 210 -21 minecraft:oak_log
execute if score #zs room matches 5 run fill -40 207 -21 -35 209 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -35 203 -21 -34 203 -21 minecraft:stone
execute if score #zs room matches 5 run fill -32 210 -21 -30 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -25 210 -21 -22 210 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -39 -41 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -20 -42 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -39 201 -59 -36 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -57 -36 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -54 -38 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -43 -28 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -42 -31 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -42 -27 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -41 -33 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -41 -26 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -39 -34 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -39 -26 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -38 -33 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -38 -27 201 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -36 -31 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -36 -28 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -35 -44 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -35 -29 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -34 -45 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -34 -42 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -33 -41 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -32 -41 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -27 -44 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -27 -39 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -27 -24 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -26 -40 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -25 -41 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -20 -42 201 -8 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -19 -45 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -18 -47 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -17 -48 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -42 -30 201 -38 minecraft:dirt
execute if score #zs room matches 6 run fill -30 202 -42 -30 202 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -41 -31 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 -41 -31 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -41 -28 201 -38 minecraft:dirt
execute if score #zs room matches 6 run fill -29 202 -41 -28 202 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -39 -33 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 -39 -33 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -39 -27 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill -27 202 -39 -27 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -37 -28 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -28 202 -37 -28 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -33 -43 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -44 202 -33 -43 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -32 -42 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 -32 -42 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -28 -25 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -25 202 -28 -25 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -27 -43 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -43 202 -27 -43 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -27 -41 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -41 202 -27 -41 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -28 -26 201 -28 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -26 202 -28 -26 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -28 -24 201 -28 minecraft:stone
execute if score #zs room matches 6 run fill -24 202 -28 -24 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -33 -22 202 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -27 203 -33 -22 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -32 -22 202 -29 minecraft:stone
execute if score #zs room matches 6 run fill -27 203 -32 -22 203 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -2 -46 205 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -48 206 -2 -46 206 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -28 -58 206 -23 minecraft:stone
execute if score #zs room matches 6 run fill -59 207 -28 -58 207 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -57 -38 207 -57 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -39 208 -57 -38 208 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -56 -38 207 -55 minecraft:stone
execute if score #zs room matches 6 run fill -39 208 -56 -38 208 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -37 -29 207 -36 minecraft:stone
execute if score #zs room matches 6 run fill -30 208 -37 -29 208 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -40 186 -51 -30 199 -46 minecraft:stone
execute if score #zs room matches 7 run fill -54 186 -21 -50 199 -11 minecraft:stone
execute if score #zs room matches 7 run fill -39 186 -50 -31 186 -47 minecraft:moss_block
execute if score #zs room matches 7 run fill -39 187 -50 -31 188 -47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -39 189 -50 -31 201 -47 minecraft:air
execute if score #zs room matches 8 run fill -53 186 -20 -51 186 -12 minecraft:moss_block
execute if score #zs room matches 8 run fill -53 187 -20 -51 188 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -53 189 -20 -51 201 -12 minecraft:air
execute if score #zs room matches 8 positioned -24 201 -41 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 8 positioned -47 201 -23 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 8 positioned -52 201 -7 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 8 positioned -39 201 -38 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 8 positioned -29 203 -41 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 8 positioned -59 201 -6 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 8 positioned -53 201 -11 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 8 positioned -43 201 -23 run function rlk:room/prop/f_stump
execute if score #zs room matches 8 positioned -34 201 -59 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 8 positioned -50 201 -8 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 8 positioned -55 201 -32 run function rlk:room/prop/f_log_z
execute if score #zs room matches 8 positioned -30 201 -30 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 8 positioned -43 202 -11 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -50 201 -20 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -35 201 -55 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -47 201 -22 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -45 202 -19 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -37 201 -33 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -26 201 -53 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -23 201 -45 run function rlk:room/prop/f_moss
execute if score #zs room matches 8 positioned -24 201 -52 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -55 201 -15 run function rlk:room/prop/f_moss
execute if score #zs room matches 8 positioned -57 201 -7 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned -34 201 -54 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -29 201 -57 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -43 201 -7 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -57 201 -36 run function rlk:room/prop/f_moss
execute if score #zs room matches 8 positioned -35 201 -56 run function rlk:room/prop/f_moss
execute if score #zs room matches 8 positioned -52 201 -21 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -29 201 -31 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned -52 201 -29 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -37 201 -34 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 9 positioned -36 201 -35 run function rlk:room/prop/f_moss
return 9
