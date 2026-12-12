# 구역 건설 (levelup5_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 1 -42 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -42 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 39 -41 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 20 -41 208 38 minecraft:air
execute if score #zs room matches 3 run fill -59 209 20 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 20 -21 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 201 20 -22 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 201 39 -22 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -40 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -52 200 28 -48 200 30 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -47 200 11 -44 200 13 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -26 200 33 -24 200 36 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -36 200 35 -32 200 36 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 201 17 -60 210 17 minecraft:oak_log
execute if score #zs room matches 4 run fill -60 201 4 -60 210 4 minecraft:oak_log
execute if score #zs room matches 4 run fill -60 202 13 -60 203 15 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 209 8 -60 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 206 12 -60 208 16 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -41 210 12 -41 210 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 210 7 -41 210 7 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 210 11 -41 210 12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 208 11 -41 208 12 minecraft:stone
execute if score #zs room matches 4 run fill -41 204 1 -41 205 4 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -57 209 0 -55 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -53 201 0 -53 210 0 minecraft:oak_log
execute if score #zs room matches 4 run fill -51 206 0 -49 209 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -57 210 0 -53 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -57 210 0 -52 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -54 210 0 -51 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 209 25 -60 210 26 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 209 25 -60 210 26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 206 33 -60 206 36 minecraft:stone
execute if score #zs room matches 4 run fill -60 203 39 -56 204 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -51 204 39 -49 207 39 minecraft:stone
execute if score #zs room matches 4 run fill -55 210 39 -53 210 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -46 209 39 -41 210 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 206 28 -21 209 30 minecraft:stone
execute if score #zs room matches 4 run fill -21 210 21 -21 210 21 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -21 206 35 -21 209 38 minecraft:cobblestone
execute if score #zs room matches 4 run fill -29 201 20 -29 210 20 minecraft:oak_log
execute if score #zs room matches 4 run fill -39 202 20 -39 202 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -25 210 20 -24 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -28 205 39 -25 207 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -35 203 39 -34 206 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -31 204 39 -30 205 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -25 201 39 -24 204 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 209 39 -38 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -33 203 39 -31 204 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 1 -42 210 19 minecraft:air
execute if score #zs room matches 5 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 20 -41 210 38 minecraft:air
execute if score #zs room matches 5 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 5 run fill -57 201 11 -57 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 13 -52 201 20 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 20 -53 201 20 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 21 -56 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 21 -47 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 22 -55 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 22 -48 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 22 -39 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 23 -51 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 23 -44 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 23 -38 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 24 -45 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 24 -43 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 24 -41 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 25 -46 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 27 -56 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 28 -57 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 28 -55 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 29 -58 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 29 -44 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 30 -59 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 30 -43 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 31 -42 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 31 -29 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 32 -39 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 32 -34 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 32 -29 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 33 -58 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 33 -38 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 33 -30 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 33 -28 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 34 -56 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 34 -37 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 35 -56 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 21 -52 201 21 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 21 -52 202 21 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 22 -50 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 22 -50 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 24 -42 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 24 -42 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 25 -43 201 29 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 25 -43 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 26 -44 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 26 -44 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 29 -56 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 29 -56 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 30 -58 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 30 -58 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 32 -30 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 32 -30 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 22 -49 207 24 minecraft:stone
execute if score #zs room matches 5 run fill -49 208 22 -49 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 23 -50 207 23 minecraft:stone
execute if score #zs room matches 5 run fill -50 208 23 -50 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 23 -48 207 23 minecraft:stone
execute if score #zs room matches 5 run fill -48 208 23 -48 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill -50 186 14 -43 199 19 minecraft:stone
execute if score #zs room matches 6 run fill -33 186 20 -28 199 29 minecraft:stone
execute if score #zs room matches 6 run fill -49 186 15 -44 186 18 minecraft:moss_block
execute if score #zs room matches 6 run fill -49 187 15 -44 188 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -49 189 15 -44 201 18 minecraft:air
execute if score #zs room matches 7 run fill -32 186 21 -29 186 28 minecraft:moss_block
execute if score #zs room matches 7 run fill -32 187 21 -29 188 28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill -32 189 21 -29 201 28 minecraft:air
execute if score #zs room matches 7 positioned -49 201 11 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 7 positioned -35 201 29 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 7 positioned -40 201 26 run function rlk:room/prop/f_log_z
execute if score #zs room matches 7 positioned -59 201 4 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 7 positioned -54 201 10 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 7 positioned -34 202 33 run function rlk:room/prop/f_log_x
execute if score #zs room matches 7 positioned -43 201 35 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 7 positioned -44 201 11 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned -28 201 27 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned -47 201 12 run function rlk:room/prop/f_petal
execute if score #zs room matches 7 positioned -32 203 32 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned -24 201 25 run function rlk:room/prop/f_moss
execute if score #zs room matches 7 positioned -44 201 15 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned -54 201 26 run function rlk:room/prop/f_moss
execute if score #zs room matches 7 positioned -25 201 30 run function rlk:room/prop/f_moss
execute if score #zs room matches 7 positioned -58 201 4 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned -56 201 13 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned -41 202 27 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned -26 201 34 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned -58 201 23 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned -34 201 23 run function rlk:room/prop/f_moss
execute if score #zs room matches 7 positioned -54 201 8 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned -35 201 22 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned -48 201 36 run function rlk:room/prop/f_tree_b
return 8
