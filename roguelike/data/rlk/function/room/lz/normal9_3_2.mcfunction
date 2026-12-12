# 구역 건설 (normal9_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 -60 39 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -60 38 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -40 20 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 201 -40 39 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 -40 38 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -40 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 -20 20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 39 201 -20 39 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 21 201 -1 38 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 21 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 21 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 34 200 -30 36 200 -29 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 21 200 -58 24 200 -57 minecraft:moss_block
execute if score #zs room matches 4 run fill 21 200 -56 22 200 -54 minecraft:moss_block
execute if score #zs room matches 4 run fill 28 200 -29 29 200 -28 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 20 205 -56 20 207 -52 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 202 -54 20 202 -49 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 205 -50 20 207 -48 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 208 -55 20 210 -55 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 39 205 -52 39 206 -51 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 210 -49 39 210 -49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 204 -55 39 206 -50 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 39 206 -42 39 207 -41 minecraft:cobblestone
execute if score #zs room matches 4 run fill 35 204 -60 37 206 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 26 204 -60 26 204 -60 minecraft:stone
execute if score #zs room matches 4 run fill 34 207 -60 34 207 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 24 202 -60 27 204 -60 minecraft:stone
execute if score #zs room matches 4 run fill 20 210 -37 20 210 -32 minecraft:stone
execute if score #zs room matches 4 run fill 20 210 -36 20 210 -34 minecraft:stone
execute if score #zs room matches 4 run fill 20 202 -40 20 204 -40 minecraft:stone
execute if score #zs room matches 4 run fill 39 203 -37 39 204 -33 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 39 205 -36 39 208 -31 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 39 206 -30 39 208 -26 minecraft:stone
execute if score #zs room matches 4 run fill 39 209 -35 39 210 -33 minecraft:stone
execute if score #zs room matches 4 run fill 39 204 -32 39 206 -29 minecraft:stone
execute if score #zs room matches 4 run fill 39 208 -33 39 210 -29 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 201 -20 20 210 -20 minecraft:oak_log
execute if score #zs room matches 4 run fill 20 202 -20 20 202 -15 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 201 -5 20 202 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 205 -18 20 208 -15 minecraft:stone
execute if score #zs room matches 4 run fill 39 210 -8 39 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -12 39 210 -10 minecraft:stone
execute if score #zs room matches 4 run fill 39 209 -15 39 210 -12 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 208 -16 39 210 -12 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 210 -17 39 210 -14 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 208 -4 39 210 -4 minecraft:stone
execute if score #zs room matches 4 run fill 24 203 -1 26 205 -1 minecraft:stone
execute if score #zs room matches 4 run fill 25 204 -1 29 207 -1 minecraft:stone
execute if score #zs room matches 4 run fill 29 203 -1 31 203 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 38 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 28 201 -46 29 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -45 27 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -44 26 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -28 25 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -28 35 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -26 24 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -26 36 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -25 34 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -22 26 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 -22 34 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -22 38 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -21 38 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -20 28 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -20 32 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -19 31 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -18 28 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -16 37 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -24 34 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill 26 202 -24 34 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -22 33 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -22 33 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -21 37 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 -21 37 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -20 31 201 -20 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 -20 31 202 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -20 33 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -20 33 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -48 22 205 -47 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 21 206 -48 22 206 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -54 25 205 -52 minecraft:stone
execute if score #zs room matches 5 run fill 25 206 -54 25 206 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -53 24 205 -53 minecraft:stone
execute if score #zs room matches 5 run fill 24 206 -53 24 206 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -53 26 205 -53 minecraft:stone
execute if score #zs room matches 5 run fill 26 206 -53 26 206 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -52 22 205 -49 minecraft:stone
execute if score #zs room matches 5 run fill 21 206 -52 22 206 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -29 23 206 -29 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 23 207 -29 23 207 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -10 28 206 -10 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 27 207 -10 28 207 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -29 24 206 -28 minecraft:stone
execute if score #zs room matches 5 run fill 24 207 -29 24 207 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -28 23 206 -28 minecraft:stone
execute if score #zs room matches 5 run fill 23 207 -28 23 207 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -11 28 206 -11 minecraft:stone
execute if score #zs room matches 5 run fill 27 207 -11 28 207 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 31 186 -60 37 199 -54 minecraft:stone
execute if score #zs room matches 5 run fill 31 186 -53 37 199 -46 minecraft:stone
execute if score #zs room matches 6 run fill 31 186 -44 37 199 -40 minecraft:stone
execute if score #zs room matches 7 run fill 20 186 -39 26 199 -35 minecraft:stone
execute if score #zs room matches 7 run fill 28 186 -39 39 199 -35 minecraft:stone
execute if score #zs room matches 8 run fill 32 186 -59 36 186 -55 minecraft:moss_block
execute if score #zs room matches 8 run fill 32 187 -59 36 188 -55 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 32 189 -59 36 201 -55 minecraft:air
execute if score #zs room matches 8 run fill 32 186 -52 36 186 -47 minecraft:moss_block
execute if score #zs room matches 8 run fill 32 187 -52 36 188 -47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 32 189 -52 36 201 -47 minecraft:air
execute if score #zs room matches 9 run fill 32 186 -43 36 186 -41 minecraft:moss_block
execute if score #zs room matches 9 run fill 32 187 -43 36 188 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 32 189 -43 36 201 -41 minecraft:air
execute if score #zs room matches 9 run fill 21 186 -38 25 186 -36 minecraft:moss_block
execute if score #zs room matches 9 run fill 21 187 -38 25 188 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 21 189 -38 25 201 -36 minecraft:air
execute if score #zs room matches 9 run fill 29 186 -38 38 186 -36 minecraft:moss_block
execute if score #zs room matches 9 run fill 29 187 -38 38 188 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 29 189 -38 38 201 -36 minecraft:air
execute if score #zs room matches 9 positioned 38 201 -5 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 9 positioned 25 201 -17 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 9 positioned 25 201 -49 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 9 positioned 34 203 -20 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 9 positioned 21 201 -59 run function rlk:room/prop/f_stump
execute if score #zs room matches 9 positioned 30 201 -14 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 9 positioned 21 201 -43 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 9 positioned 25 201 -35 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 9 positioned 27 202 -42 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 9 positioned 22 201 -37 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 27 202 -20 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 37 201 -10 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 28 201 -29 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 36 202 -26 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 30 202 -18 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 29 201 -36 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 31 201 -26 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 35 201 -38 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 25 201 -18 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 24 201 -41 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 33 201 -38 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned 33 203 -20 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 28 201 -48 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 27 201 -53 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 21 201 -23 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 29 201 -53 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 10 positioned 27 201 -52 run function rlk:room/prop/f_flower
return 10
