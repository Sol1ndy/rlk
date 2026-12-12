# 구역 건설 (normal29_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -1 -41 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 -20 -22 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 -1 -22 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -54 200 -8 -50 200 -5 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -36 200 -19 -34 200 -16 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -56 200 -5 -54 200 -3 minecraft:moss_block
execute if score #zs room matches 3 run fill -44 200 -5 -40 200 -2 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -51 200 -4 -48 200 -2 minecraft:moss_block
execute if score #zs room matches 3 run fill -60 210 -12 -60 210 -12 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 201 -14 -60 210 -14 minecraft:oak_log
execute if score #zs room matches 3 run fill -60 207 -12 -60 208 -11 minecraft:stone
execute if score #zs room matches 3 run fill -48 204 -20 -48 205 -20 minecraft:stone
execute if score #zs room matches 3 run fill -53 203 -20 -50 204 -20 minecraft:stone
execute if score #zs room matches 3 run fill -44 210 -20 -42 210 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -58 202 -1 -57 204 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -60 210 -1 -55 210 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -53 208 -1 -49 210 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -48 201 -1 -48 210 -1 minecraft:oak_log
execute if score #zs room matches 3 run fill -52 207 -1 -47 210 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -44 208 -1 -43 208 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -21 209 -15 -21 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 206 -16 -21 207 -11 minecraft:moss_block
execute if score #zs room matches 3 run fill -21 201 -18 -21 210 -18 minecraft:oak_log
execute if score #zs room matches 3 run fill -21 209 -11 -21 210 -6 minecraft:stone
execute if score #zs room matches 3 run fill -28 210 -20 -24 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -30 207 -20 -27 208 -20 minecraft:stone
execute if score #zs room matches 3 run fill -24 208 -20 -24 208 -20 minecraft:stone
execute if score #zs room matches 3 run fill -26 209 -20 -26 210 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -28 203 -20 -25 203 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -27 210 -1 -25 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -31 202 -1 -28 204 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -40 202 -1 -36 202 -1 minecraft:stone
execute if score #zs room matches 3 run fill -25 210 -1 -23 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -25 208 -1 -22 210 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -1 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -19 -41 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -24 201 -18 -24 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -23 201 -17 -23 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 -14 -59 201 -4 minecraft:podzol
execute if score #zs room matches 3 run fill -33 201 -14 -27 201 -11 minecraft:podzol
execute if score #zs room matches 3 run fill -32 201 -10 -31 201 -10 minecraft:podzol
execute if score #zs room matches 3 run fill -28 201 -10 -27 201 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -31 201 -9 -31 201 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -47 201 -11 -46 205 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -47 206 -11 -46 206 -11 minecraft:podzol
execute if score #zs room matches 3 run fill -48 201 -10 -46 205 -10 minecraft:stone
execute if score #zs room matches 3 run fill -48 206 -10 -46 206 -10 minecraft:podzol
execute if score #zs room matches 3 run fill -48 201 -9 -47 205 -9 minecraft:stone
execute if score #zs room matches 3 run fill -48 206 -9 -47 206 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -30 201 -10 -29 206 -9 minecraft:stone
execute if score #zs room matches 3 run fill -30 207 -10 -29 207 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -19 -39 207 -19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -39 208 -19 -39 208 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 -2 -30 207 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -30 208 -2 -30 208 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 -19 -40 207 -19 minecraft:stone
execute if score #zs room matches 4 run fill -42 208 -19 -40 208 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 -2 -31 207 -2 minecraft:stone
execute if score #zs room matches 4 run fill -33 208 -2 -31 208 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -57 186 -20 -52 199 -15 minecraft:stone
execute if score #zs room matches 4 run fill -57 186 -13 -52 199 -9 minecraft:stone
execute if score #zs room matches 4 run fill -57 186 -7 -52 199 -1 minecraft:stone
execute if score #zs room matches 5 run fill -47 186 -5 -40 199 -1 minecraft:stone
execute if score #zs room matches 5 run fill -56 186 -19 -53 186 -16 minecraft:moss_block
execute if score #zs room matches 5 run fill -56 187 -19 -53 188 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -56 189 -19 -53 201 -16 minecraft:air
execute if score #zs room matches 6 run fill -56 186 -12 -53 186 -10 minecraft:moss_block
execute if score #zs room matches 6 run fill -56 187 -12 -53 188 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -56 189 -12 -53 201 -10 minecraft:air
execute if score #zs room matches 6 run fill -56 186 -6 -53 186 -2 minecraft:moss_block
execute if score #zs room matches 6 run fill -56 187 -6 -53 188 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -56 189 -6 -53 201 -2 minecraft:air
execute if score #zs room matches 6 run fill -46 186 -4 -41 186 -2 minecraft:moss_block
execute if score #zs room matches 6 run fill -46 187 -4 -41 188 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -46 189 -4 -41 201 -2 minecraft:air
execute if score #zs room matches 6 positioned -31 201 -6 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 6 positioned -52 201 -15 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 6 positioned -52 201 -3 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 6 positioned -25 201 -2 run function rlk:room/prop/f_log_x
execute if score #zs room matches 6 positioned -48 201 -6 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 6 positioned -25 201 -4 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -59 201 -15 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -57 201 -17 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -35 201 -9 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -44 201 -13 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -51 201 -17 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -25 201 -14 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -26 201 -7 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -46 201 -19 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned -43 201 -8 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned -46 201 -16 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 7 positioned -38 201 -5 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 7 positioned -41 201 -16 run function rlk:room/prop/f_tree_a
return 7
