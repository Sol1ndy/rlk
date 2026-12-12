# 구역 건설 (normal17_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 1 18 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 20 0 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 201 20 19 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 20 18 208 39 minecraft:air
execute if score #zs room matches 2 run fill 1 209 20 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 40 0 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 19 201 40 19 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 1 201 59 18 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 1 201 40 18 208 58 minecraft:air
execute if score #zs room matches 4 run fill 1 209 40 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 11 200 26 12 200 27 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 9 200 34 13 200 36 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 11 200 29 13 200 32 minecraft:moss_block
execute if score #zs room matches 4 run fill 15 200 15 17 200 17 minecraft:moss_block
execute if score #zs room matches 4 run fill 16 200 36 17 200 37 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 208 16 0 210 16 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 208 7 0 209 10 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 204 9 0 204 11 minecraft:stone
execute if score #zs room matches 4 run fill 0 210 12 0 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 2 19 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 205 3 19 206 5 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 209 11 19 210 16 minecraft:stone
execute if score #zs room matches 4 run fill 19 208 5 19 210 7 minecraft:moss_block
execute if score #zs room matches 4 run fill 2 208 0 7 208 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 201 0 0 210 0 minecraft:oak_log
execute if score #zs room matches 4 run fill 11 201 0 11 210 0 minecraft:oak_log
execute if score #zs room matches 4 run fill 15 209 0 15 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 5 201 0 5 210 0 minecraft:oak_log
execute if score #zs room matches 4 run fill 7 201 0 7 210 0 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 201 29 0 210 29 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 209 23 0 210 23 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 203 37 0 203 37 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 0 207 23 0 210 24 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 209 27 0 210 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 23 19 210 24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 26 19 209 30 minecraft:stone
execute if score #zs room matches 4 run fill 19 206 23 19 209 26 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 201 23 19 202 25 minecraft:stone
execute if score #zs room matches 4 run fill 19 210 21 19 210 21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 205 52 0 205 54 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 210 41 0 210 45 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 43 0 210 45 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 19 210 46 19 210 51 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 209 53 19 210 55 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 206 57 19 209 58 minecraft:moss_block
execute if score #zs room matches 4 run fill 11 208 59 11 209 59 minecraft:moss_block
execute if score #zs room matches 4 run fill 3 209 59 4 210 59 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 7 203 59 8 203 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill 1 201 59 1 210 59 minecraft:oak_log
execute if score #zs room matches 4 run fill 10 210 59 15 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 208 59 14 209 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 18 210 39 minecraft:air
execute if score #zs room matches 4 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 40 18 210 58 minecraft:air
execute if score #zs room matches 4 run fill 7 201 6 9 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 7 6 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 8 7 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 8 9 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 16 5 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 16 7 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 17 8 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 18 5 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 22 18 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 24 15 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 25 14 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 26 16 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 37 8 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 38 7 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 38 9 201 44 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 39 6 201 40 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 41 7 201 41 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 42 8 201 43 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 54 9 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 56 8 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 8 8 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 8 8 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 9 7 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 9 7 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 23 18 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill 15 202 23 18 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 24 18 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 24 18 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 25 16 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 25 16 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 39 8 201 40 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 39 8 202 40 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 41 8 201 41 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 41 8 202 41 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 23 14 207 24 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 13 208 23 14 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 25 18 207 27 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 18 208 25 18 208 27 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 28 17 207 29 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 17 208 28 17 208 29 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 25 17 207 27 minecraft:stone
execute if score #zs room matches 5 run fill 17 208 25 17 208 27 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 28 18 207 30 minecraft:stone
execute if score #zs room matches 5 run fill 18 208 28 18 208 30 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 30 17 207 30 minecraft:stone
execute if score #zs room matches 5 run fill 17 208 30 17 208 30 minecraft:podzol
execute if score #zs room matches 5 run fill 11 186 0 17 199 4 minecraft:stone
execute if score #zs room matches 5 run fill 11 186 6 17 199 12 minecraft:stone
execute if score #zs room matches 6 run fill 11 186 14 17 199 20 minecraft:stone
execute if score #zs room matches 6 run fill 11 186 39 15 199 44 minecraft:stone
execute if score #zs room matches 7 run fill 11 186 46 15 199 59 minecraft:stone
execute if score #zs room matches 8 run fill 14 186 50 19 199 59 minecraft:stone
execute if score #zs room matches 8 run fill 12 186 1 16 186 3 minecraft:moss_block
execute if score #zs room matches 8 run fill 12 187 1 16 188 3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 12 189 1 16 201 3 minecraft:air
execute if score #zs room matches 8 run fill 12 186 7 16 186 11 minecraft:moss_block
execute if score #zs room matches 8 run fill 12 187 7 16 188 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 12 189 7 16 201 11 minecraft:air
execute if score #zs room matches 9 run fill 12 186 15 16 186 19 minecraft:moss_block
execute if score #zs room matches 9 run fill 12 187 15 16 188 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 12 189 15 16 201 19 minecraft:air
execute if score #zs room matches 9 run fill 12 186 40 14 186 43 minecraft:moss_block
execute if score #zs room matches 9 run fill 12 187 40 14 188 43 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 12 189 40 14 201 43 minecraft:air
execute if score #zs room matches 9 run fill 12 186 47 14 186 58 minecraft:moss_block
execute if score #zs room matches 9 run fill 12 187 47 14 188 58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 12 189 47 14 201 58 minecraft:air
execute if score #zs room matches 10 run fill 15 186 51 18 186 58 minecraft:moss_block
execute if score #zs room matches 10 run fill 15 187 51 18 188 58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 15 189 51 18 201 58 minecraft:air
execute if score #zs room matches 10 positioned 15 201 39 run function rlk:room/prop/f_stump
execute if score #zs room matches 10 positioned 10 201 57 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 10 positioned 10 201 3 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 10 positioned 16 201 6 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 10 positioned 4 202 17 run function rlk:room/prop/f_log_x
execute if score #zs room matches 10 positioned 4 201 20 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 10 positioned 9 201 49 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 10 positioned 11 201 54 run function rlk:room/prop/f_stump
execute if score #zs room matches 10 positioned 4 201 3 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 10 positioned 12 201 37 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 10 positioned 11 201 10 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 15 201 14 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned 13 201 7 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 17 201 19 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 12 201 52 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 17 201 42 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 8 201 53 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 1 201 2 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 2 201 5 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 17 201 13 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 10 201 45 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 14 201 19 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 1 201 56 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 2 201 49 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 3 201 11 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 10 201 17 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 2 201 21 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 8 202 21 run function rlk:room/prop/f_moss
return 11
