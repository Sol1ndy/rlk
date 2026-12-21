# 구역 건설 (normal22_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 19 -41 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 18 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 0 -22 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 2 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 20 -40 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -21 201 20 -21 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -39 201 39 -22 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -39 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 3 run fill -39 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -37 200 13 -35 200 14 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -41 200 11 -38 200 14 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -35 200 29 -31 200 32 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -26 200 34 -23 200 37 minecraft:moss_block
execute if score #zs room matches 4 run fill -26 200 20 -23 200 23 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -36 200 5 -33 200 7 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -47 200 9 -45 200 11 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -60 201 9 -60 210 9 minecraft:oak_log
execute if score #zs room matches 4 run fill -60 210 1 -60 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 206 12 -60 208 13 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 201 0 -60 210 0 minecraft:oak_log
execute if score #zs room matches 4 run fill -60 205 16 -60 206 18 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 210 14 -60 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 0 -57 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -51 203 0 -51 203 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -43 210 0 -41 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -44 207 0 -42 208 0 minecraft:stone
execute if score #zs room matches 4 run fill -58 210 19 -55 210 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -57 206 19 -52 208 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -47 202 19 -46 202 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -48 210 19 -45 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 201 11 -21 203 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -21 210 16 -21 210 18 minecraft:stone
execute if score #zs room matches 4 run fill -21 210 1 -21 210 1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -33 208 0 -29 208 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -32 209 0 -32 210 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -31 210 0 -26 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -35 210 0 -35 210 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -25 210 0 -21 210 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -40 209 35 -40 210 35 minecraft:stone
execute if score #zs room matches 4 run fill -40 210 30 -40 210 35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 206 34 -40 209 35 minecraft:stone
execute if score #zs room matches 4 run fill -40 206 23 -40 206 26 minecraft:stone
execute if score #zs room matches 4 run fill -21 202 30 -21 202 30 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 201 20 -21 210 20 minecraft:oak_log
execute if score #zs room matches 4 run fill -21 202 30 -21 205 30 minecraft:stone
execute if score #zs room matches 4 run fill -21 210 31 -21 210 33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -30 208 39 -27 208 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -25 207 39 -22 208 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -35 201 39 -35 210 39 minecraft:oak_log
execute if score #zs room matches 4 run fill -25 203 39 -23 206 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -37 202 39 -33 205 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -37 203 39 -35 205 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 4 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 4 run fill -24 201 1 -24 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 3 -50 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 6 -25 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 8 -45 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 9 -48 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 15 -26 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 15 -22 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 16 -33 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 16 -26 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 16 -24 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 17 -43 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 17 -35 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 17 -26 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 17 -23 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 18 -36 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 18 -26 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 19 -37 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 19 -27 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 19 -25 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 20 -31 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 23 -36 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 25 -35 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 26 -33 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 27 -32 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 27 -29 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 1 -22 201 14 minecraft:dirt
execute if score #zs room matches 4 run fill -23 202 1 -22 202 14 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 6 -24 201 15 minecraft:dirt
execute if score #zs room matches 4 run fill -24 202 6 -24 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 16 -30 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill -32 202 16 -30 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 17 -33 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -34 202 17 -33 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 17 -28 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -29 202 17 -28 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 18 -35 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill -35 202 18 -35 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 18 -30 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -30 202 18 -30 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 18 -27 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 18 -27 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 19 -34 201 19 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 19 -34 202 19 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 19 -31 201 19 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 19 -31 202 19 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 20 -36 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 20 -36 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 20 -32 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 20 -32 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 23 -34 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 23 -34 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 24 -33 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 24 -33 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 18 -31 202 18 minecraft:dirt
execute if score #zs room matches 5 run fill -32 203 18 -31 203 18 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 19 -32 202 19 minecraft:dirt
execute if score #zs room matches 5 run fill -33 203 19 -32 203 19 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 20 -33 202 22 minecraft:dirt
execute if score #zs room matches 5 run fill -34 203 20 -33 203 22 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 23 -33 202 23 minecraft:dirt
execute if score #zs room matches 5 run fill -33 203 23 -33 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 26 -38 206 27 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -39 207 26 -38 207 27 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 28 -38 206 29 minecraft:stone
execute if score #zs room matches 5 run fill -39 207 28 -38 207 29 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 10 -36 207 11 minecraft:stone
execute if score #zs room matches 5 run fill -37 208 10 -36 208 11 minecraft:podzol
execute if score #zs room matches 5 run fill -58 186 0 -52 199 10 minecraft:stone
execute if score #zs room matches 6 run fill -48 186 0 -40 199 6 minecraft:stone
execute if score #zs room matches 6 run fill -58 186 12 -52 199 19 minecraft:stone
execute if score #zs room matches 7 run fill -30 186 29 -21 199 33 minecraft:stone
execute if score #zs room matches 8 run fill -57 186 1 -53 186 9 minecraft:moss_block
execute if score #zs room matches 8 run fill -57 187 1 -53 188 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -57 189 1 -53 201 9 minecraft:air
execute if score #zs room matches 8 run fill -47 186 1 -41 186 5 minecraft:moss_block
execute if score #zs room matches 8 run fill -47 187 1 -41 188 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -47 189 1 -41 201 5 minecraft:air
execute if score #zs room matches 9 run fill -57 186 13 -53 186 18 minecraft:moss_block
execute if score #zs room matches 9 run fill -57 187 13 -53 188 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -57 189 13 -53 201 18 minecraft:air
execute if score #zs room matches 9 run fill -29 186 30 -22 186 32 minecraft:moss_block
execute if score #zs room matches 9 run fill -29 187 30 -22 188 32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -29 189 30 -22 201 32 minecraft:air
execute if score #zs room matches 9 positioned -28 201 24 run function rlk:room/prop/f_log_z
execute if score #zs room matches 9 positioned -35 203 18 run function rlk:room/prop/f_stump
execute if score #zs room matches 9 positioned -45 201 14 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 9 positioned -34 204 20 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 9 positioned -43 201 8 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 9 positioned -34 201 30 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 9 positioned -31 202 23 run function rlk:room/prop/f_log_z
execute if score #zs room matches 9 positioned -40 201 5 run function rlk:room/prop/f_stump
execute if score #zs room matches 9 positioned -30 201 30 run function rlk:room/prop/f_stump
execute if score #zs room matches 9 positioned -52 201 1 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 9 positioned -37 201 36 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 9 positioned -49 202 16 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned -41 201 18 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -36 201 32 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -40 201 16 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned -35 201 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -28 201 11 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -22 203 3 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned -24 203 6 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -24 203 10 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned -55 201 16 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -35 201 32 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -45 201 2 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -50 202 8 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -27 201 36 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -44 201 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -33 201 11 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned -29 201 36 run function rlk:room/prop/f_tree_a
return 10
