# 구역 건설 (levelup9_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 2 run fill 20 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 -40 20 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 21 201 -21 38 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 21 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 21 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 13 200 -47 15 200 -46 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 24 200 -35 25 200 -33 minecraft:moss_block
execute if score #zs room matches 4 run fill 34 200 -47 37 200 -46 minecraft:moss_block
execute if score #zs room matches 4 run fill 1 200 -51 5 200 -49 minecraft:moss_block
execute if score #zs room matches 4 run fill 35 200 -41 38 200 -38 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 26 200 -47 29 200 -45 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 28 200 -40 32 200 -37 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 -55 0 210 -54 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -53 0 210 -51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 201 -58 0 210 -58 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 203 -50 0 206 -45 minecraft:stone
execute if score #zs room matches 4 run fill 9 205 -60 12 206 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 6 203 -60 11 205 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 209 -60 12 210 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 7 201 -60 7 201 -60 minecraft:stone
execute if score #zs room matches 4 run fill 3 205 -41 7 206 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 16 209 -41 17 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 2 204 -41 7 207 -41 minecraft:stone
execute if score #zs room matches 4 run fill 14 201 -41 16 202 -41 minecraft:stone
execute if score #zs room matches 4 run fill 8 204 -41 12 205 -41 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 11 210 -41 15 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 201 -59 39 201 -58 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 39 201 -53 39 201 -53 minecraft:stone
execute if score #zs room matches 4 run fill 39 210 -47 39 210 -43 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 205 -53 39 205 -51 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 39 208 -55 39 210 -52 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 32 209 -60 36 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 34 201 -60 37 202 -60 minecraft:stone
execute if score #zs room matches 4 run fill 28 209 -60 30 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 201 -25 20 210 -25 minecraft:oak_log
execute if score #zs room matches 4 run fill 20 202 -22 20 203 -22 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 20 209 -32 20 210 -31 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -32 20 210 -32 minecraft:oak_log
execute if score #zs room matches 4 run fill 20 205 -28 20 205 -27 minecraft:stone
execute if score #zs room matches 4 run fill 39 201 -32 39 201 -27 minecraft:stone
execute if score #zs room matches 4 run fill 39 201 -40 39 201 -35 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 209 -25 39 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 23 201 -21 23 203 -21 minecraft:stone
execute if score #zs room matches 4 run fill 26 207 -21 26 207 -21 minecraft:stone
execute if score #zs room matches 4 run fill 25 209 -21 30 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -21 39 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 24 201 -59 25 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -58 23 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -58 26 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -57 20 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -57 27 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -55 16 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -54 13 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -54 18 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -54 25 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -53 11 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -52 10 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -52 16 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -52 24 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -50 9 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -50 15 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -50 21 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -45 19 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -33 29 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -31 28 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -31 38 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -30 38 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -27 35 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -26 36 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -25 37 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -57 25 201 -57 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 -57 25 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -56 21 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 -56 21 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -56 25 201 -55 minecraft:dirt
execute if score #zs room matches 5 run fill 24 202 -56 25 202 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -54 24 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill 22 202 -54 24 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -31 29 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 -31 29 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -30 30 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -30 30 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -30 37 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -30 37 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -29 37 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -29 37 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -28 35 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -28 35 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -26 37 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 -26 37 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -29 30 202 -29 minecraft:dirt
execute if score #zs room matches 5 run fill 30 203 -29 30 203 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -29 35 202 -29 minecraft:dirt
execute if score #zs room matches 5 run fill 33 203 -29 35 203 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -59 20 207 -59 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 18 208 -59 20 208 -59 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -56 23 207 -55 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 22 208 -56 23 208 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -52 14 207 -51 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 14 208 -52 14 208 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -59 23 207 -59 minecraft:stone
execute if score #zs room matches 5 run fill 21 208 -59 23 208 -59 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -52 15 207 -51 minecraft:stone
execute if score #zs room matches 5 run fill 15 208 -52 15 208 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -30 32 207 -29 minecraft:stone
execute if score #zs room matches 5 run fill 31 208 -30 32 208 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 31 186 -40 36 199 -33 minecraft:stone
execute if score #zs room matches 6 run fill 20 186 -39 26 199 -35 minecraft:stone
execute if score #zs room matches 6 run fill 28 186 -39 32 199 -35 minecraft:stone
execute if score #zs room matches 6 run fill 35 186 -39 39 199 -35 minecraft:stone
execute if score #zs room matches 6 run fill 32 186 -39 35 186 -34 minecraft:moss_block
execute if score #zs room matches 6 run fill 32 187 -39 35 188 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill 32 189 -39 35 201 -34 minecraft:air
execute if score #zs room matches 7 run fill 21 186 -38 25 186 -36 minecraft:moss_block
execute if score #zs room matches 7 run fill 21 187 -38 25 188 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill 21 189 -38 25 201 -36 minecraft:air
execute if score #zs room matches 7 run fill 29 186 -38 31 186 -36 minecraft:moss_block
execute if score #zs room matches 7 run fill 29 187 -38 31 188 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill 29 189 -38 31 201 -36 minecraft:air
execute if score #zs room matches 7 run fill 36 186 -38 38 186 -36 minecraft:moss_block
execute if score #zs room matches 7 run fill 36 187 -38 38 188 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill 36 189 -38 38 201 -36 minecraft:air
execute if score #zs room matches 7 positioned 27 201 -39 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 7 positioned 10 201 -48 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 7 positioned 24 201 -28 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 7 positioned 26 201 -44 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 7 positioned 29 201 -57 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 7 positioned 13 201 -44 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 7 positioned 33 201 -43 run function rlk:room/prop/f_log_z
execute if score #zs room matches 7 positioned 4 201 -42 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 33 201 -41 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 28 201 -22 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 8 201 -59 run function rlk:room/prop/f_moss
execute if score #zs room matches 7 positioned 22 201 -22 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 31 201 -45 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 29 203 -29 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 23 201 -48 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 23 201 -45 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 23 201 -38 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 33 201 -55 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 18 202 -51 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 16 202 -55 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 14 201 -56 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 23 202 -51 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 21 203 -53 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 30 201 -52 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 32 201 -52 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 23 201 -42 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 24 201 -27 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 9 201 -55 run function rlk:room/prop/f_tree_b
return 8
