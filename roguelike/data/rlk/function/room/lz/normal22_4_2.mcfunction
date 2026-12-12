# 구역 건설 (normal22_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 -60 -21 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -60 -22 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -40 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -21 -21 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -40 -21 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -40 -21 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 201 -21 -2 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -28 200 -28 -27 200 -27 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -16 200 -36 -13 200 -34 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -39 200 -42 -35 200 -41 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -29 200 -47 -28 200 -45 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -7 200 -37 -6 200 -36 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -32 200 -35 -30 200 -34 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -31 200 -40 -30 200 -38 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -40 205 -56 -40 205 -52 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 210 -50 -40 210 -48 minecraft:stone
execute if score #zs room matches 4 run fill -40 202 -60 -40 205 -59 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -40 210 -45 -40 210 -44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 -55 -40 210 -50 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 203 -58 -21 204 -56 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 201 -56 -21 210 -56 minecraft:oak_log
execute if score #zs room matches 4 run fill -21 208 -59 -21 209 -57 minecraft:stone
execute if score #zs room matches 4 run fill -32 210 -60 -31 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -23 201 -60 -23 210 -60 minecraft:oak_log
execute if score #zs room matches 4 run fill -38 201 -60 -38 210 -60 minecraft:oak_log
execute if score #zs room matches 4 run fill -38 201 -60 -38 210 -60 minecraft:oak_log
execute if score #zs room matches 4 run fill -40 209 -26 -40 210 -23 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 203 -38 -40 203 -38 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -40 201 -34 -40 204 -34 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 210 -33 -40 210 -29 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 202 -28 -40 204 -26 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 201 -29 -40 210 -29 minecraft:oak_log
execute if score #zs room matches 4 run fill -23 209 -21 -21 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -36 202 -21 -35 204 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -22 204 -21 -22 206 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -29 207 -21 -26 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 201 -29 -1 210 -29 minecraft:oak_log
execute if score #zs room matches 4 run fill -1 209 -39 -1 210 -35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 201 -25 -1 210 -25 minecraft:oak_log
execute if score #zs room matches 4 run fill -1 210 -27 -1 210 -25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -5 209 -40 -3 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -7 208 -40 -7 210 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -5 210 -40 -5 210 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -9 208 -21 -5 210 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -4 205 -21 -4 208 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -8 203 -21 -7 206 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 203 -21 -18 205 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -21 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -40 -21 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -37 201 -52 -31 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -51 -37 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 -51 -31 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -50 -38 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -50 -30 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -48 -36 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -48 -32 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -47 -33 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -46 -34 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -30 -23 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -29 -35 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -29 -24 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -29 -16 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -28 -36 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -28 -16 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -27 -37 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -27 -25 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -27 -15 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -26 -17 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -25 -27 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -24 -27 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -24 -23 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -23 -29 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -23 -22 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -23 -18 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -22 -28 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -22 -19 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -51 -32 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 -51 -32 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -48 -33 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -48 -33 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -28 -18 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -28 -18 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -27 -23 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 -27 -23 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -27 -17 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -27 -17 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -25 -35 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -25 -35 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -24 -29 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -24 -29 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -23 -30 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -23 -30 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -23 -19 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -21 202 -23 -19 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -22 -36 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 -22 -36 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -50 -39 205 -49 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -39 206 -50 -39 206 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -30 -37 205 -30 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -37 206 -30 -37 206 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -48 -39 205 -45 minecraft:stone
execute if score #zs room matches 5 run fill -39 206 -48 -39 206 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -31 -36 205 -31 minecraft:stone
execute if score #zs room matches 5 run fill -37 206 -31 -36 206 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -30 -36 205 -30 minecraft:stone
execute if score #zs room matches 5 run fill -36 206 -30 -36 206 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -37 -8 206 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -9 207 -37 -8 207 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -46 -33 207 -44 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -33 208 -46 -33 208 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -45 -32 207 -45 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -32 208 -45 -32 208 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -45 -34 207 -45 minecraft:stone
execute if score #zs room matches 5 run fill -34 208 -45 -34 208 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -28 186 -60 -23 199 -55 minecraft:stone
execute if score #zs room matches 5 run fill -28 186 -53 -23 199 -46 minecraft:stone
execute if score #zs room matches 6 run fill -28 186 -44 -23 199 -40 minecraft:stone
execute if score #zs room matches 6 run fill -40 186 -41 -32 199 -35 minecraft:stone
execute if score #zs room matches 7 run fill -21 186 -40 -13 199 -31 minecraft:stone
execute if score #zs room matches 8 run fill -27 186 -59 -24 186 -56 minecraft:moss_block
execute if score #zs room matches 8 run fill -27 187 -59 -24 188 -56 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -27 189 -59 -24 201 -56 minecraft:air
execute if score #zs room matches 9 run fill -27 186 -52 -24 186 -47 minecraft:moss_block
execute if score #zs room matches 9 run fill -27 187 -52 -24 188 -47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -27 189 -52 -24 201 -47 minecraft:air
execute if score #zs room matches 9 run fill -27 186 -43 -24 186 -41 minecraft:moss_block
execute if score #zs room matches 9 run fill -27 187 -43 -24 188 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -27 189 -43 -24 201 -41 minecraft:air
execute if score #zs room matches 9 run fill -39 186 -40 -33 186 -36 minecraft:moss_block
execute if score #zs room matches 9 run fill -39 187 -40 -33 188 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -39 189 -40 -33 201 -36 minecraft:air
execute if score #zs room matches 10 run fill -20 186 -39 -14 186 -32 minecraft:moss_block
execute if score #zs room matches 10 run fill -20 187 -39 -14 188 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill -20 189 -39 -14 201 -32 minecraft:air
execute if score #zs room matches 10 positioned -30 201 -52 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 10 positioned -21 203 -28 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 10 positioned -36 201 -56 run function rlk:room/prop/f_log_x
execute if score #zs room matches 10 positioned -29 201 -36 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 10 positioned -23 202 -22 run function rlk:room/prop/f_log_x
execute if score #zs room matches 10 positioned -31 202 -48 run function rlk:room/prop/f_stump
execute if score #zs room matches 10 positioned -26 201 -22 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned -20 202 -29 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned -38 201 -29 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -31 201 -28 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -37 202 -26 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned -24 202 -29 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -32 201 -55 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned -29 201 -26 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -7 201 -22 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -11 201 -31 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -30 203 -24 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -36 201 -43 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned -26 201 -48 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -30 201 -34 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned -9 201 -28 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -17 201 -38 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -16 201 -39 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -27 201 -45 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -24 201 -48 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned -9 201 -27 run function rlk:room/prop/f_tree_a
return 11
