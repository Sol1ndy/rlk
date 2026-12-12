# 구역 건설 (normal23_7, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 4 run fill 21 201 -21 38 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 21 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 21 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 4 200 -45 5 200 -42 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 18 200 -53 21 200 -52 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 33 200 -50 37 200 -49 minecraft:moss_block
execute if score #zs room matches 4 run fill 28 200 -46 32 200 -43 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 19 200 -57 21 200 -55 minecraft:moss_block
execute if score #zs room matches 4 run fill 32 200 -28 35 200 -27 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 0 201 -46 0 210 -46 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 209 -60 0 210 -55 minecraft:moss_block
execute if score #zs room matches 4 run fill 8 210 -60 8 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 1 204 -60 2 204 -60 minecraft:stone
execute if score #zs room matches 4 run fill 10 202 -60 14 202 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 2 210 -60 2 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 10 201 -41 12 203 -41 minecraft:stone
execute if score #zs room matches 4 run fill 2 201 -41 7 201 -41 minecraft:stone
execute if score #zs room matches 4 run fill 2 207 -41 5 208 -41 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 2 205 -41 5 208 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 207 -48 39 209 -46 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 206 -53 39 206 -48 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 39 203 -49 39 204 -47 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 202 -44 39 203 -42 minecraft:stone
execute if score #zs room matches 4 run fill 39 201 -59 39 201 -56 minecraft:moss_block
execute if score #zs room matches 4 run fill 31 201 -60 31 210 -60 minecraft:oak_log
execute if score #zs room matches 4 run fill 25 203 -60 29 206 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 21 210 -60 23 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 29 204 -60 34 205 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 20 201 -60 20 210 -60 minecraft:oak_log
execute if score #zs room matches 4 run fill 20 210 -29 20 210 -24 minecraft:stone
execute if score #zs room matches 4 run fill 20 210 -24 20 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 201 -33 20 210 -33 minecraft:oak_log
execute if score #zs room matches 4 run fill 20 201 -32 20 203 -29 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 210 -34 39 210 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -38 39 210 -33 minecraft:stone
execute if score #zs room matches 4 run fill 39 209 -29 39 210 -28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 205 -38 39 207 -37 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 39 201 -36 39 201 -36 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 23 209 -21 23 210 -21 minecraft:stone
execute if score #zs room matches 4 run fill 30 201 -21 30 210 -21 minecraft:oak_log
execute if score #zs room matches 4 run fill 29 204 -21 33 206 -21 minecraft:mossy_stone_bricks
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
execute if score #zs room matches 5 run fill 6 201 -59 9 201 -59 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -59 25 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -59 35 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -58 6 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -58 9 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -56 6 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -56 26 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -56 34 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -55 33 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -53 8 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -52 16 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -51 9 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -51 16 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -49 11 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -49 15 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -48 7 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -42 38 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -41 31 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -40 30 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -40 32 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -40 38 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -39 27 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -39 29 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -38 24 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -38 28 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -36 22 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -34 26 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -33 31 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -32 28 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -32 32 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -32 38 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -31 37 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -30 36 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -59 27 201 -57 minecraft:dirt
execute if score #zs room matches 5 run fill 26 202 -59 27 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -59 34 201 -57 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -59 34 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -58 8 201 -54 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 -58 8 202 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -56 33 201 -56 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -56 33 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -52 9 201 -52 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 -52 9 202 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -51 14 201 -50 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 -51 14 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -49 12 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 12 202 -49 12 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -47 8 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 -47 8 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -40 37 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -40 37 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -39 32 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -39 32 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -39 38 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -39 38 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -38 31 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -38 31 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -48 8 201 -48 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 8 202 -48 8 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -46 8 201 -46 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 8 202 -46 8 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -59 32 202 -57 minecraft:dirt
execute if score #zs room matches 5 run fill 31 203 -59 32 203 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -58 30 202 -57 minecraft:dirt
execute if score #zs room matches 5 run fill 28 203 -58 30 203 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -48 11 202 -45 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 9 203 -48 11 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -46 14 202 -45 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 12 203 -46 14 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -42 11 202 -42 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 9 203 -42 11 203 -42 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -48 14 202 -47 minecraft:stone
execute if score #zs room matches 5 run fill 12 203 -48 14 203 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -44 14 202 -43 minecraft:stone
execute if score #zs room matches 5 run fill 9 203 -44 14 203 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -42 14 202 -42 minecraft:stone
execute if score #zs room matches 5 run fill 12 203 -42 14 203 -42 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -57 24 206 -57 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 24 207 -57 24 207 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -56 23 206 -56 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 23 207 -56 23 207 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -57 23 206 -57 minecraft:stone
execute if score #zs room matches 5 run fill 23 207 -57 23 207 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -56 24 206 -56 minecraft:stone
execute if score #zs room matches 5 run fill 24 207 -56 24 207 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -59 30 207 -59 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 30 208 -59 30 208 -59 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -59 29 207 -59 minecraft:stone
execute if score #zs room matches 5 run fill 28 208 -59 29 208 -59 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -34 28 207 -33 minecraft:stone
execute if score #zs room matches 5 run fill 27 208 -34 28 208 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -30 38 207 -28 minecraft:stone
execute if score #zs room matches 5 run fill 37 208 -30 38 208 -28 minecraft:podzol
execute if score #zs room matches 5 positioned 1 201 -59 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 5 positioned 12 201 -57 run function rlk:room/prop/f_log_x
execute if score #zs room matches 5 positioned 5 202 -57 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 5 positioned 29 201 -45 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 5 positioned 32 202 -32 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 15 201 -59 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 33 201 -23 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 25 201 -29 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 29 201 -45 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 35 203 -32 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 7 201 -43 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 7 201 -45 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 29 201 -51 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 32 201 -53 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 28 201 -27 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 33 201 -47 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 24 202 -34 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 34 203 -58 run function rlk:room/prop/f_grass
return 6
