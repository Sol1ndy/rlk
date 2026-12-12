# 구역 건설 (normal20_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -19 -42 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -42 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 0 -60 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 19 -41 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 0 -41 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 0 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 0 -21 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 201 19 -22 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 4 run fill -40 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -33 200 12 -32 200 14 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -35 200 3 -34 200 6 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -32 200 4 -30 200 5 minecraft:moss_block
execute if score #zs room matches 4 run fill -31 200 4 -27 200 5 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -53 200 6 -52 200 7 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -51 200 -10 -50 200 -9 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -27 200 16 -26 200 17 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -31 200 2 -28 200 4 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -45 200 -3 -43 200 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 203 -14 -60 204 -13 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 204 -17 -60 205 -14 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 201 -14 -60 201 -10 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 206 -16 -60 207 -13 minecraft:stone
execute if score #zs room matches 4 run fill -60 203 -16 -60 205 -12 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 201 -17 -60 203 -14 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 201 -19 -41 210 -19 minecraft:oak_log
execute if score #zs room matches 4 run fill -41 204 -19 -41 206 -17 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 201 -14 -41 204 -14 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -55 202 -20 -52 204 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -48 204 -20 -46 207 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -49 201 -20 -44 202 -20 minecraft:stone
execute if score #zs room matches 4 run fill -49 210 -20 -47 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 208 3 -60 208 5 minecraft:stone
execute if score #zs room matches 4 run fill -60 203 14 -60 206 15 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -60 205 16 -60 207 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 203 12 -60 205 13 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 206 13 -60 207 13 minecraft:stone
execute if score #zs room matches 4 run fill -48 201 19 -48 210 19 minecraft:oak_log
execute if score #zs room matches 4 run fill -41 209 19 -41 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -58 210 19 -57 210 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -51 201 19 -51 210 19 minecraft:oak_log
execute if score #zs room matches 4 run fill -55 201 19 -55 210 19 minecraft:oak_log
execute if score #zs room matches 4 run fill -21 209 1 -21 210 5 minecraft:stone
execute if score #zs room matches 4 run fill -21 209 10 -21 209 11 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 208 16 -21 210 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 201 14 -21 202 14 minecraft:stone
execute if score #zs room matches 4 run fill -33 209 0 -28 210 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -37 208 0 -32 208 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -37 202 0 -32 204 0 minecraft:stone
execute if score #zs room matches 4 run fill -39 201 19 -39 210 19 minecraft:oak_log
execute if score #zs room matches 4 run fill -39 208 19 -35 210 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -38 210 19 -34 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -32 206 19 -32 207 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -22 201 19 -22 210 19 minecraft:oak_log
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -19 -42 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -41 210 18 minecraft:air
execute if score #zs room matches 5 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 5 run fill -50 201 -18 -49 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -17 -50 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -17 -47 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -16 -46 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -14 -45 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -11 -49 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -10 -46 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -9 -48 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 1 -24 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 3 -22 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 6 -27 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 7 -41 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 8 -45 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 13 -43 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 13 -41 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 14 -44 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 14 -37 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 15 -46 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 15 -37 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 17 -44 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -17 -49 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 -17 -49 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -16 -47 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -16 -47 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -14 -46 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 -14 -46 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -12 -47 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 -12 -47 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -11 -48 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -11 -48 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 1 -22 201 2 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 1 -22 202 2 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 13 -42 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 13 -42 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 14 -43 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 14 -43 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 14 -41 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -41 202 14 -41 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 15 -38 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -40 202 15 -38 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 16 -44 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 16 -44 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -14 -48 202 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -48 203 -14 -48 203 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -12 -44 207 -12 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -46 208 -12 -44 208 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -11 -45 207 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -46 208 -11 -45 208 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 7 -30 207 7 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -30 208 7 -30 208 7 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -13 -44 207 -13 minecraft:stone
execute if score #zs room matches 5 run fill -45 208 -13 -44 208 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -9 -47 207 -7 minecraft:stone
execute if score #zs room matches 5 run fill -47 208 -9 -47 208 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -8 -48 207 -8 minecraft:stone
execute if score #zs room matches 5 run fill -48 208 -8 -48 208 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -8 -46 207 -8 minecraft:stone
execute if score #zs room matches 5 run fill -46 208 -8 -46 208 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 7 -31 207 9 minecraft:stone
execute if score #zs room matches 5 run fill -31 208 7 -31 208 9 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 8 -32 207 9 minecraft:stone
execute if score #zs room matches 5 run fill -32 208 8 -32 208 9 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 8 -30 207 8 minecraft:stone
execute if score #zs room matches 5 run fill -30 208 8 -30 208 8 minecraft:podzol
execute if score #zs room matches 5 run fill -58 186 -20 -52 199 -14 minecraft:stone
execute if score #zs room matches 6 run fill -58 186 -13 -52 199 0 minecraft:stone
execute if score #zs room matches 7 run fill -53 186 -10 -51 199 0 minecraft:stone
execute if score #zs room matches 7 run fill -57 186 -19 -53 186 -15 minecraft:moss_block
execute if score #zs room matches 7 run fill -57 187 -19 -53 188 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill -57 189 -19 -53 201 -15 minecraft:air
execute if score #zs room matches 7 run fill -57 186 -12 -53 186 -1 minecraft:moss_block
execute if score #zs room matches 7 run fill -57 187 -12 -53 188 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -57 189 -12 -53 201 -1 minecraft:air
execute if score #zs room matches 8 run fill -52 186 -9 -52 186 -1 minecraft:moss_block
execute if score #zs room matches 8 run fill -52 187 -9 -52 188 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -52 189 -9 -52 201 -1 minecraft:air
execute if score #zs room matches 8 positioned -56 201 18 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 8 positioned -38 203 15 run function rlk:room/prop/f_stump
execute if score #zs room matches 8 positioned -57 201 9 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 8 positioned -45 202 13 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 8 positioned -53 201 14 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -45 202 14 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -45 202 11 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned -48 202 -9 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -45 202 -14 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -53 201 2 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -58 201 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -29 201 7 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -46 201 -6 run function rlk:room/prop/f_moss
execute if score #zs room matches 8 positioned -55 201 18 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -29 201 6 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -35 201 14 run function rlk:room/prop/f_moss
execute if score #zs room matches 8 positioned -22 201 16 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -51 201 7 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -23 201 6 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned -30 201 12 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned -55 201 15 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 9 positioned -37 201 10 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 9 positioned -49 201 -2 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 9 positioned -47 201 -1 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 9 positioned -45 201 -4 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 9 positioned -55 201 6 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 9 positioned -55 201 3 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 9 positioned -34 201 6 run function rlk:room/prop/f_tree_a
return 9
