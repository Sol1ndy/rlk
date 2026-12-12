# 구역 건설 (normal5_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -21 19 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -22 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -60 20 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 21 201 -60 38 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 21 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 201 -21 38 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 14 200 -32 18 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 25 200 -38 27 200 -35 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 200 -39 13 200 -37 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 13 200 -24 15 200 -22 minecraft:moss_block
execute if score #zs room matches 4 run fill 11 200 -23 12 200 -22 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 36 200 -58 37 200 -56 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 209 -29 0 210 -25 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 207 -27 0 210 -23 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 0 205 -39 0 208 -37 minecraft:stone
execute if score #zs room matches 4 run fill 0 206 -27 0 209 -26 minecraft:cobblestone
execute if score #zs room matches 4 run fill 14 207 -40 19 208 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 11 204 -40 15 206 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 209 -40 4 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill 17 210 -40 17 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 14 207 -21 17 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 14 209 -21 17 210 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 2 210 -21 4 210 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 5 210 -21 9 210 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 16 202 -21 17 205 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -48 20 210 -48 minecraft:oak_log
execute if score #zs room matches 4 run fill 20 205 -52 20 205 -47 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 209 -49 20 210 -45 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 20 205 -44 20 207 -44 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 20 202 -47 20 202 -42 minecraft:stone
execute if score #zs room matches 4 run fill 20 207 -57 20 210 -55 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 210 -53 39 210 -49 minecraft:stone
execute if score #zs room matches 4 run fill 39 210 -57 39 210 -55 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 207 -56 39 210 -52 minecraft:moss_block
execute if score #zs room matches 4 run fill 36 210 -60 38 210 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 26 201 -60 26 210 -60 minecraft:oak_log
execute if score #zs room matches 4 run fill 24 204 -60 29 207 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 26 203 -60 28 205 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 210 -26 39 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 204 -33 39 204 -32 minecraft:stone
execute if score #zs room matches 5 run fill 39 204 -24 39 206 -24 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 201 -34 39 210 -34 minecraft:oak_log
execute if score #zs room matches 5 run fill 39 201 -27 39 204 -23 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 203 -21 24 206 -21 minecraft:stone
execute if score #zs room matches 5 run fill 32 205 -21 33 208 -21 minecraft:stone
execute if score #zs room matches 5 run fill 22 201 -21 25 201 -21 minecraft:stone
execute if score #zs room matches 5 run fill 26 207 -21 27 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill 21 206 -21 26 209 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 19 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 32 201 -54 36 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -53 32 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -53 37 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -52 31 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -52 38 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -51 30 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -51 38 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -48 31 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -48 37 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -47 32 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -47 36 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -46 35 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -27 18 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -26 19 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -26 35 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -25 16 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -25 20 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -25 34 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -24 21 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -23 34 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -22 33 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -53 35 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -53 35 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -52 32 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -52 32 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -52 36 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -52 36 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -51 31 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -51 31 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -51 37 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 -51 37 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -25 18 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 -25 18 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -24 19 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 -24 19 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -54 27 205 -54 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 27 206 -54 27 206 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -55 27 205 -55 minecraft:stone
execute if score #zs room matches 5 run fill 26 206 -55 27 206 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -54 26 205 -53 minecraft:stone
execute if score #zs room matches 5 run fill 25 206 -54 26 206 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -31 38 205 -28 minecraft:stone
execute if score #zs room matches 5 run fill 38 206 -31 38 206 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -28 24 205 -27 minecraft:stone
execute if score #zs room matches 5 run fill 23 206 -28 24 206 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -55 31 207 -54 minecraft:stone
execute if score #zs room matches 5 run fill 30 208 -55 31 208 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -48 38 207 -44 minecraft:stone
execute if score #zs room matches 5 run fill 38 208 -48 38 208 -44 minecraft:podzol
execute if score #zs room matches 5 positioned 35 201 -43 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 5 positioned 14 201 -37 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 5 positioned 28 201 -45 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 5 positioned 23 201 -47 run function rlk:room/prop/f_log_x
execute if score #zs room matches 5 positioned 12 201 -32 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned 28 201 -38 run function rlk:room/prop/f_log_z
execute if score #zs room matches 5 positioned 36 201 -38 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 3 201 -37 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 32 201 -36 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 33 201 -56 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 29 201 -34 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 5 201 -26 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 17 201 -30 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 37 201 -44 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 31 201 -38 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 13 201 -32 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 35 201 -33 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 23 201 -53 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 31 201 -29 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 33 203 -51 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 36 201 -31 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 13 201 -39 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 28 201 -36 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 37 203 -50 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 2 201 -31 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned 35 201 -30 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 6 positioned 26 201 -39 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 6 positioned 23 201 -36 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 6 positioned 24 201 -31 run function rlk:room/prop/f_tree_b
return 6
