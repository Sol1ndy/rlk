# 구역 건설 (normal22_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -59 18 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 18 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -40 0 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -40 18 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -40 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 1 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 11 200 -30 13 200 -29 minecraft:moss_block
execute if score #zs room matches 4 run fill 3 200 -36 5 200 -33 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 12 200 -36 13 200 -34 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 1 200 -40 4 200 -37 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 12 200 -41 16 200 -39 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 14 200 -33 15 200 -31 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 0 201 -52 0 203 -47 minecraft:stone
execute if score #zs room matches 4 run fill 0 204 -43 0 205 -42 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 208 -51 0 209 -50 minecraft:stone
execute if score #zs room matches 4 run fill 19 205 -55 19 205 -50 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 201 -57 19 210 -57 minecraft:oak_log
execute if score #zs room matches 4 run fill 19 210 -44 19 210 -43 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 203 -57 19 205 -56 minecraft:stone
execute if score #zs room matches 4 run fill 19 201 -53 19 203 -48 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 202 -53 19 204 -48 minecraft:stone
execute if score #zs room matches 4 run fill 17 201 -60 17 210 -60 minecraft:oak_log
execute if score #zs room matches 4 run fill 11 208 -60 14 210 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 201 -60 9 210 -60 minecraft:oak_log
execute if score #zs room matches 4 run fill 14 201 -60 14 210 -60 minecraft:oak_log
execute if score #zs room matches 4 run fill 14 210 -60 18 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 8 203 -60 11 203 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 0 203 -35 0 206 -33 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 201 -38 0 210 -38 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 209 -37 0 210 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 205 -26 0 207 -23 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 0 209 -27 0 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 204 -30 19 206 -26 minecraft:stone
execute if score #zs room matches 4 run fill 19 205 -39 19 207 -39 minecraft:stone
execute if score #zs room matches 4 run fill 19 208 -28 19 208 -24 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 209 -39 19 210 -38 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 202 -32 19 204 -31 minecraft:stone
execute if score #zs room matches 4 run fill 19 202 -29 19 204 -29 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 0 210 -14 0 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 202 -12 0 205 -9 minecraft:stone
execute if score #zs room matches 4 run fill 0 206 -5 0 209 -5 minecraft:stone
execute if score #zs room matches 4 run fill 19 209 -15 19 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 -9 19 210 -9 minecraft:oak_log
execute if score #zs room matches 4 run fill 19 204 -8 19 207 -4 minecraft:stone
execute if score #zs room matches 4 run fill 19 206 -20 19 209 -16 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 1 205 -1 6 205 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 16 206 -1 19 206 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 209 -1 19 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 13 204 -1 14 205 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 6 210 -1 7 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 18 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 18 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 1 201 -51 18 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -50 1 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -50 9 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -49 6 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -49 18 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -26 18 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -25 14 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -24 12 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -21 6 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -20 3 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -20 8 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -20 18 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -19 1 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -19 5 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -18 2 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -14 2 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -13 3 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -12 4 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -11 3 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -10 2 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -8 1 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -50 6 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 -50 6 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -50 18 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -50 18 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -25 18 201 -25 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -25 18 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -24 14 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill 13 202 -24 14 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -24 18 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill 18 202 -24 18 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -23 13 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill 13 202 -23 13 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -21 18 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill 14 202 -21 18 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -19 4 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 -19 4 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -18 3 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 -18 3 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -17 2 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -17 2 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -13 1 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -13 1 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -12 3 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -12 3 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -11 2 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -11 2 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -24 17 202 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 15 203 -24 17 203 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -23 14 202 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 14 203 -23 14 203 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -23 18 202 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 18 203 -23 18 203 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -37 11 205 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 10 206 -37 11 206 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -36 11 205 -36 minecraft:stone
execute if score #zs room matches 5 run fill 10 206 -36 11 206 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 0 186 -57 4 199 -53 minecraft:stone
execute if score #zs room matches 5 run fill 6 186 -57 12 199 -53 minecraft:stone
execute if score #zs room matches 5 run fill 14 186 -57 19 199 -53 minecraft:stone
execute if score #zs room matches 6 run fill 0 186 -47 6 199 -43 minecraft:stone
execute if score #zs room matches 6 run fill 8 186 -47 13 199 -43 minecraft:stone
execute if score #zs room matches 7 run fill 15 186 -47 19 199 -43 minecraft:stone
execute if score #zs room matches 7 run fill 7 186 -18 19 199 -13 minecraft:stone
execute if score #zs room matches 8 run fill 1 186 -56 3 186 -54 minecraft:moss_block
execute if score #zs room matches 8 run fill 1 187 -56 3 188 -54 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 1 189 -56 3 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 7 186 -56 11 186 -54 minecraft:moss_block
execute if score #zs room matches 8 run fill 7 187 -56 11 188 -54 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 7 189 -56 11 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 15 186 -56 18 186 -54 minecraft:moss_block
execute if score #zs room matches 8 run fill 15 187 -56 18 188 -54 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 15 189 -56 18 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 1 186 -46 5 186 -44 minecraft:moss_block
execute if score #zs room matches 8 run fill 1 187 -46 5 188 -44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 1 189 -46 5 201 -44 minecraft:air
execute if score #zs room matches 8 run fill 9 186 -46 12 186 -44 minecraft:moss_block
execute if score #zs room matches 8 run fill 9 187 -46 12 188 -44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 9 189 -46 12 201 -44 minecraft:air
execute if score #zs room matches 9 run fill 16 186 -46 18 186 -44 minecraft:moss_block
execute if score #zs room matches 9 run fill 16 187 -46 18 188 -44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 16 189 -46 18 201 -44 minecraft:air
execute if score #zs room matches 9 run fill 8 186 -17 18 186 -14 minecraft:moss_block
execute if score #zs room matches 9 run fill 8 187 -17 18 188 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 8 189 -17 18 201 -14 minecraft:air
execute if score #zs room matches 9 positioned 7 201 -57 run function rlk:room/prop/f_stump
execute if score #zs room matches 9 positioned 12 202 -24 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 9 positioned 14 201 -40 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 9 positioned 8 201 -25 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 9 positioned 8 201 -41 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 9 positioned 3 201 -22 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 9 positioned 3 201 -9 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 9 positioned 1 201 -23 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 6 201 -19 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 17 201 -40 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 18 201 -27 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 3 203 -14 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 7 201 -39 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 14 202 -49 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 8 201 -12 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned 12 201 -34 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 7 201 -41 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 7 201 -59 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 11 201 -43 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 10 201 -53 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 10 203 -50 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 14 201 -44 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 5 202 -51 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 12 201 -59 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 2 203 -11 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned 8 201 -19 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 1 203 -9 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned 5 201 -39 run function rlk:room/prop/f_tree_a
return 10
