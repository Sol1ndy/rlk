# 구역 건설 (normal10_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 201 -40 38 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 201 -21 38 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 201 -39 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -39 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 16 200 -15 17 200 -14 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 200 -29 23 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 11 200 -12 14 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 11 200 -36 12 200 -33 minecraft:moss_block
execute if score #zs room matches 4 run fill 10 200 -8 13 200 -7 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 208 -33 0 209 -30 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 201 -39 0 203 -37 minecraft:moss_block
execute if score #zs room matches 4 run fill 5 201 -40 5 210 -40 minecraft:oak_log
execute if score #zs room matches 4 run fill 1 202 -40 4 205 -40 minecraft:stone
execute if score #zs room matches 4 run fill 5 202 -40 10 203 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 8 201 -40 8 210 -40 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 201 -6 0 210 -6 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 209 -16 0 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 201 -14 0 210 -14 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 201 -12 0 210 -12 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 201 -7 0 210 -7 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 204 -12 0 204 -8 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 19 201 -17 19 210 -17 minecraft:oak_log
execute if score #zs room matches 4 run fill 19 205 -7 19 205 -5 minecraft:stone
execute if score #zs room matches 4 run fill 19 209 -14 19 210 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -10 19 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 -13 19 202 -9 minecraft:stone
execute if score #zs room matches 4 run fill 2 203 -1 4 204 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 8 201 -1 11 203 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 3 205 -1 5 207 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 14 206 -1 16 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 210 -1 10 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 202 -26 39 205 -23 minecraft:stone
execute if score #zs room matches 4 run fill 39 202 -32 39 203 -30 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 23 201 -40 23 210 -40 minecraft:oak_log
execute if score #zs room matches 4 run fill 23 201 -40 23 204 -40 minecraft:stone
execute if score #zs room matches 4 run fill 31 209 -40 35 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 30 207 -40 33 209 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 36 206 -21 39 206 -21 minecraft:stone
execute if score #zs room matches 4 run fill 29 208 -21 32 210 -21 minecraft:stone
execute if score #zs room matches 4 run fill 34 201 -21 38 203 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 28 210 -21 31 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 21 209 -21 22 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -39 19 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -39 38 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 15 201 -39 16 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -39 23 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -38 15 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -38 23 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -38 38 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -37 36 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -37 38 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -36 34 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -35 16 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -35 22 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -34 17 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -34 21 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -34 33 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -33 16 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -33 20 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -33 34 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -31 35 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -25 13 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -24 6 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -24 14 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -23 5 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -23 14 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -22 4 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -22 15 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -21 3 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -21 15 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -16 4 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -16 14 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -15 5 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -15 13 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -14 6 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -14 12 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -13 11 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -39 21 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 -39 21 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -38 16 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 -38 16 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -38 22 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 22 202 -38 22 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -37 37 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 -37 37 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -36 36 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -36 36 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -36 38 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -36 38 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -34 20 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 18 202 -34 20 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -34 35 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 -34 35 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -33 35 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -33 35 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -24 11 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 -24 11 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -23 6 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -23 6 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -23 12 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill 12 202 -23 12 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -22 5 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 -22 5 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -22 7 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 -22 7 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -22 11 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 -22 11 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -22 13 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 13 202 -22 13 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -21 4 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 -21 4 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -21 14 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill 14 202 -21 14 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -17 6 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -17 6 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -17 12 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill 12 202 -17 12 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -16 7 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 -16 7 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -16 11 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 -16 11 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -15 10 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 -15 10 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -22 10 202 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 8 203 -22 10 203 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -21 7 202 -17 minecraft:dirt
execute if score #zs room matches 5 run fill 7 203 -21 7 203 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -21 11 202 -17 minecraft:dirt
execute if score #zs room matches 5 run fill 11 203 -21 11 203 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -20 6 202 -18 minecraft:dirt
execute if score #zs room matches 5 run fill 6 203 -20 6 203 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -20 12 202 -18 minecraft:dirt
execute if score #zs room matches 5 run fill 12 203 -20 12 203 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -11 3 205 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 3 206 -11 3 206 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -11 2 205 -8 minecraft:stone
execute if score #zs room matches 5 run fill 1 206 -11 2 206 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -10 3 205 -8 minecraft:stone
execute if score #zs room matches 5 run fill 3 206 -10 3 206 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -34 38 207 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 36 208 -34 38 208 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -22 1 207 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 1 208 -22 1 208 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -32 38 207 -30 minecraft:stone
execute if score #zs room matches 5 run fill 36 208 -32 38 208 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -20 1 207 -18 minecraft:stone
execute if score #zs room matches 5 run fill 1 208 -20 1 208 -18 minecraft:podzol
execute if score #zs room matches 5 positioned 20 201 -25 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 5 positioned 25 201 -36 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 5 positioned 8 201 -2 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned 29 201 -31 run function rlk:room/prop/f_log_x
execute if score #zs room matches 5 positioned 9 201 -37 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 5 positioned 31 201 -37 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 5 positioned 15 202 -19 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 9 201 -36 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 2 201 -5 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 13 202 -23 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 6 201 -31 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 5 201 -10 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 26 201 -37 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 27 201 -29 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 15 202 -16 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 21 201 -31 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 26 201 -31 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 9 204 -22 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 37 203 -36 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 24 201 -26 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 3 201 -27 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 8 202 -25 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 4 202 -15 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 13 201 -32 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned 12 201 -7 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 6 positioned 8 201 -7 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 6 positioned 11 201 -9 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 6 positioned 10 201 -4 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 6 positioned 18 203 -37 run function rlk:room/prop/f_tree_b
return 6
