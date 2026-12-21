# 구역 건설 (levelup11_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 20 -41 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 39 -41 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 21 -41 208 38 minecraft:air
execute if score #zs room matches 1 run fill -59 209 21 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 0 -40 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 0 -22 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -39 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 3 run fill -39 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 20 -21 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 201 39 -22 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -40 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -30 200 27 -26 200 29 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -31 200 34 -30 200 35 minecraft:moss_block
execute if score #zs room matches 4 run fill -34 200 7 -31 200 8 minecraft:moss_block
execute if score #zs room matches 4 run fill -28 200 26 -26 200 29 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -59 200 21 -55 200 22 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -29 200 16 -27 200 18 minecraft:moss_block
execute if score #zs room matches 4 run fill -34 200 13 -33 200 14 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -30 200 13 -29 200 16 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -25 200 36 -24 200 37 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 206 32 -60 207 35 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 207 23 -60 210 25 minecraft:stone
execute if score #zs room matches 4 run fill -60 209 21 -60 210 26 minecraft:stone
execute if score #zs room matches 4 run fill -60 206 26 -60 208 27 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -50 201 20 -48 201 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 209 20 -55 209 20 minecraft:stone
execute if score #zs room matches 4 run fill -54 201 20 -54 210 20 minecraft:oak_log
execute if score #zs room matches 4 run fill -51 205 20 -48 206 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -49 205 20 -45 208 20 minecraft:stone
execute if score #zs room matches 4 run fill -52 201 39 -52 210 39 minecraft:oak_log
execute if score #zs room matches 4 run fill -46 208 39 -45 210 39 minecraft:stone
execute if score #zs room matches 4 run fill -47 205 39 -43 206 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -50 206 39 -50 206 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -49 209 39 -46 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 201 16 -40 210 16 minecraft:oak_log
execute if score #zs room matches 4 run fill -40 201 15 -40 201 16 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -40 209 12 -40 210 13 minecraft:stone
execute if score #zs room matches 4 run fill -40 209 14 -40 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 205 9 -21 205 14 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 201 8 -21 210 8 minecraft:oak_log
execute if score #zs room matches 4 run fill -21 201 5 -21 201 10 minecraft:stone
execute if score #zs room matches 4 run fill -21 203 2 -21 206 3 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 205 7 -21 208 10 minecraft:stone
execute if score #zs room matches 4 run fill -38 208 0 -36 210 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -35 205 0 -34 208 0 minecraft:stone
execute if score #zs room matches 4 run fill -28 201 0 -28 210 0 minecraft:oak_log
execute if score #zs room matches 4 run fill -21 210 31 -21 210 33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 209 23 -21 209 28 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 209 23 -21 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 201 21 -21 210 21 minecraft:oak_log
execute if score #zs room matches 4 run fill -21 201 32 -21 210 32 minecraft:oak_log
execute if score #zs room matches 4 run fill -21 206 35 -21 206 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -30 203 39 -30 203 39 minecraft:stone
execute if score #zs room matches 4 run fill -36 210 39 -35 210 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -28 209 39 -28 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -34 209 39 -34 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 20 -41 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 21 -41 210 38 minecraft:air
execute if score #zs room matches 4 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 4 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 4 run fill -31 201 1 -31 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 1 -23 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 3 -30 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 3 -24 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 4 -29 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 4 -25 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 5 -26 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 19 -33 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 20 -38 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 20 -32 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 21 -44 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 21 -39 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 21 -31 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 21 -24 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 22 -51 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 22 -43 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 22 -37 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 22 -33 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 22 -27 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 22 -22 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 23 -52 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 23 -42 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 23 -33 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 23 -23 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 24 -53 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 24 -42 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 24 -37 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 24 -35 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 24 -29 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 25 -36 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 26 -24 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 28 -22 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 29 -52 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 29 -44 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 30 -53 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 30 -51 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 30 -45 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 30 -43 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 31 -46 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 33 -40 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 34 -43 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 34 -39 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 35 -44 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 35 -38 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 36 -45 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 36 -37 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 1 -24 201 2 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 1 -24 202 2 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 3 -25 201 3 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 3 -25 202 3 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 4 -26 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 4 -26 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 22 -46 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 22 -46 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 23 -51 201 29 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 23 -51 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 23 -45 201 29 minecraft:dirt
execute if score #zs room matches 5 run fill -45 202 23 -45 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 24 -52 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 24 -52 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 24 -44 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 24 -44 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 34 -40 201 34 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 34 -40 202 34 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 35 -42 201 35 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 35 -42 202 35 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 35 -39 201 35 minecraft:dirt
execute if score #zs room matches 5 run fill -40 202 35 -39 202 35 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 36 -43 201 36 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 36 -43 202 36 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 36 -38 201 36 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 36 -38 202 36 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 37 -38 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 37 -38 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 38 -39 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 38 -39 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 35 -41 202 36 minecraft:dirt
execute if score #zs room matches 5 run fill -41 203 35 -41 203 36 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 36 -42 202 36 minecraft:dirt
execute if score #zs room matches 5 run fill -42 203 36 -42 203 36 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 36 -40 202 38 minecraft:dirt
execute if score #zs room matches 5 run fill -40 203 36 -40 203 38 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 37 -39 202 37 minecraft:dirt
execute if score #zs room matches 5 run fill -39 203 37 -39 203 37 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 22 -36 206 23 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -36 207 22 -36 207 23 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 23 -35 206 23 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -35 207 23 -35 207 23 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 3 -32 206 4 minecraft:stone
execute if score #zs room matches 5 run fill -33 207 3 -32 207 4 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 23 -37 206 23 minecraft:stone
execute if score #zs room matches 5 run fill -37 207 23 -37 207 23 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 24 -36 206 24 minecraft:stone
execute if score #zs room matches 5 run fill -36 207 24 -36 207 24 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 23 -22 207 23 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -22 208 23 -22 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 33 -47 207 35 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -47 208 33 -47 208 35 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 34 -48 207 34 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -48 208 34 -48 208 34 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 34 -46 207 34 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -46 208 34 -46 208 34 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 37 -43 207 37 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -44 208 37 -43 208 37 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 24 -22 207 27 minecraft:stone
execute if score #zs room matches 5 run fill -22 208 24 -22 208 27 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 28 -56 207 30 minecraft:stone
execute if score #zs room matches 5 run fill -56 208 28 -56 208 30 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 29 -57 207 29 minecraft:stone
execute if score #zs room matches 5 run fill -57 208 29 -57 208 29 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 29 -55 207 29 minecraft:stone
execute if score #zs room matches 5 run fill -55 208 29 -55 208 29 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 37 -41 207 38 minecraft:stone
execute if score #zs room matches 5 run fill -42 208 37 -41 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 38 -43 207 38 minecraft:stone
execute if score #zs room matches 5 run fill -44 208 38 -43 208 38 minecraft:podzol
execute if score #zs room matches 5 positioned -27 202 5 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned -44 201 32 run function rlk:room/prop/f_log_x
execute if score #zs room matches 5 positioned -36 201 9 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 5 positioned -30 201 13 run function rlk:room/prop/f_log_z
execute if score #zs room matches 5 positioned -26 201 15 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 5 positioned -35 201 17 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 5 positioned -37 202 26 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned -38 201 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -38 201 6 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -24 201 38 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -52 201 37 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -27 202 23 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -36 201 30 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -38 202 26 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -40 201 26 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -28 201 26 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -50 203 24 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -24 202 26 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -26 201 31 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -28 201 30 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -37 201 3 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 6 positioned -57 201 35 run function rlk:room/prop/f_tree_b
return 6
