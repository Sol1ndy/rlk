# 구역 건설 (normal17_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill 1 201 40 18 208 58 minecraft:air
execute if score #zs room matches 3 run fill 1 209 40 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 15 200 50 18 200 51 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 200 28 11 200 30 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 11 200 39 13 200 42 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 10 200 16 14 200 17 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 12 200 14 14 200 17 minecraft:moss_block
execute if score #zs room matches 4 run fill 15 200 53 18 200 55 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 12 200 52 15 200 53 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 13 200 18 14 200 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 200 31 12 200 34 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 0 201 2 0 210 2 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 209 14 0 210 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 204 0 0 204 4 minecraft:stone
execute if score #zs room matches 4 run fill 19 201 4 19 210 4 minecraft:oak_log
execute if score #zs room matches 4 run fill 19 206 6 19 209 6 minecraft:stone
execute if score #zs room matches 4 run fill 19 208 13 19 210 16 minecraft:stone
execute if score #zs room matches 4 run fill 11 208 0 11 210 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 16 201 0 19 203 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 4 202 0 5 203 0 minecraft:stone
execute if score #zs room matches 4 run fill 18 208 0 19 208 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 203 28 0 206 33 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 201 34 0 210 34 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 210 23 0 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 204 34 0 205 38 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 208 37 0 208 37 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 32 0 210 36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 208 34 19 210 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 19 209 31 19 210 35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 26 19 210 29 minecraft:stone
execute if score #zs room matches 4 run fill 0 208 49 0 209 52 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 51 0 202 54 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 209 54 0 210 54 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 201 42 0 210 42 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 209 45 0 210 49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 49 19 210 53 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 207 48 19 209 51 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 210 56 19 210 57 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 1 210 59 5 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 207 59 14 210 59 minecraft:stone
execute if score #zs room matches 4 run fill 2 210 59 6 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 2 204 59 5 204 59 minecraft:stone
execute if score #zs room matches 4 run fill 8 202 59 13 203 59 minecraft:mossy_stone_bricks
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
execute if score #zs room matches 4 run fill 6 201 10 9 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 12 6 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 12 9 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 16 5 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 22 11 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 23 10 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 24 1 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 24 9 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 25 3 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 25 8 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 26 5 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 34 5 201 36 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 35 12 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 36 4 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 36 13 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 37 1 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 37 10 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 37 14 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 38 3 201 42 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 38 9 201 46 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 43 2 201 46 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 44 5 201 47 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 45 4 201 46 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 45 8 201 47 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 47 4 201 47 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 12 8 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 12 8 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 16 6 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill 6 202 16 6 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 17 5 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 17 5 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 18 2 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 18 2 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 18 8 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 18 8 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 19 1 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 19 1 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 22 2 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 22 2 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 22 9 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 22 9 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 23 3 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 23 3 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 23 7 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 23 7 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 24 6 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 24 6 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 25 5 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 25 5 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 36 10 201 36 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 36 10 202 36 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 37 9 201 37 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 37 9 202 37 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 38 8 201 42 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 38 8 202 42 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 43 8 201 43 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 43 8 202 43 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 44 8 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 44 8 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 17 6 202 23 minecraft:dirt
execute if score #zs room matches 5 run fill 6 203 17 6 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 18 5 202 22 minecraft:dirt
execute if score #zs room matches 5 run fill 3 203 18 5 203 22 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 18 7 202 22 minecraft:dirt
execute if score #zs room matches 5 run fill 7 203 18 7 203 22 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 19 2 202 21 minecraft:dirt
execute if score #zs room matches 5 run fill 2 203 19 2 203 21 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 23 5 202 23 minecraft:dirt
execute if score #zs room matches 5 run fill 4 203 23 5 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 23 12 205 24 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 12 206 23 12 206 24 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 23 11 205 24 minecraft:stone
execute if score #zs room matches 5 run fill 11 206 23 11 206 24 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 27 18 206 27 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 18 207 27 18 207 27 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 32 18 206 32 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 18 207 32 18 207 32 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 28 18 206 31 minecraft:stone
execute if score #zs room matches 5 run fill 18 207 28 18 207 31 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 34 4 207 35 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 3 208 34 4 208 35 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 43 4 207 44 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 3 208 43 4 208 44 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 50 5 207 50 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 4 208 50 5 208 50 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 49 5 207 49 minecraft:stone
execute if score #zs room matches 5 run fill 4 208 49 5 208 49 minecraft:podzol
execute if score #zs room matches 5 run fill 11 186 0 17 199 12 minecraft:stone
execute if score #zs room matches 6 run fill 11 186 14 17 199 20 minecraft:stone
execute if score #zs room matches 7 run fill 11 186 39 15 199 50 minecraft:stone
execute if score #zs room matches 7 run fill 11 186 52 15 199 59 minecraft:stone
execute if score #zs room matches 8 run fill 12 186 1 16 186 11 minecraft:moss_block
execute if score #zs room matches 8 run fill 12 187 1 16 188 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 12 189 1 16 201 11 minecraft:air
execute if score #zs room matches 8 run fill 12 186 15 16 186 19 minecraft:moss_block
execute if score #zs room matches 8 run fill 12 187 15 16 188 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 12 189 15 16 201 19 minecraft:air
execute if score #zs room matches 9 run fill 12 186 40 14 186 49 minecraft:moss_block
execute if score #zs room matches 9 run fill 12 187 40 14 188 49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 12 189 40 14 201 49 minecraft:air
execute if score #zs room matches 9 run fill 12 186 53 14 186 58 minecraft:moss_block
execute if score #zs room matches 9 run fill 12 187 53 14 188 58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 12 189 53 14 201 58 minecraft:air
execute if score #zs room matches 9 positioned 1 201 53 run function rlk:room/prop/f_log_z
execute if score #zs room matches 9 positioned 11 201 39 run function rlk:room/prop/f_log_x
execute if score #zs room matches 9 positioned 8 201 7 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 9 positioned 17 201 42 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 9 positioned 10 201 57 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 9 positioned 6 201 54 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 9 positioned 7 203 13 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 9 positioned 4 204 18 run function rlk:room/prop/f_log_x
execute if score #zs room matches 9 positioned 11 201 46 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 9 positioned 8 202 35 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 17 201 42 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 11 201 17 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 4 201 33 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 18 201 46 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 10 201 44 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 18 201 40 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 2 203 23 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 18 201 22 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 10 201 15 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 15 201 38 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 10 201 33 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 8 203 16 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 5 203 17 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 5 201 53 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 16 201 10 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned 16 201 14 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 5 201 30 run function rlk:room/prop/f_tree_a
return 10
