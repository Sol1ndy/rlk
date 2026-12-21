# 구역 건설 (normal23_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 0 19 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 19 19 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 1 19 208 18 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 19 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 39 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 201 19 39 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 201 1 39 208 18 minecraft:air
execute if score #zs room matches 2 run fill 20 209 1 39 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 19 58 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 29 200 5 31 200 6 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 26 200 10 27 200 11 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 32 200 6 34 200 7 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 4 200 15 7 200 17 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 4 200 3 7 200 4 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 209 15 0 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 201 12 0 210 12 minecraft:oak_log
execute if score #zs room matches 4 run fill 0 204 14 0 206 17 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 0 206 7 0 209 11 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 9 0 210 10 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 11 0 210 15 minecraft:moss_block
execute if score #zs room matches 4 run fill 2 202 0 4 202 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 3 203 0 8 203 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill 13 203 0 15 204 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 7 201 0 7 210 0 minecraft:oak_log
execute if score #zs room matches 4 run fill 15 201 0 15 210 0 minecraft:oak_log
execute if score #zs room matches 4 run fill 10 201 0 11 203 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill 4 206 19 8 209 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 10 204 19 10 206 19 minecraft:stone
execute if score #zs room matches 4 run fill 6 210 19 8 210 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 3 210 19 5 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 26 202 0 30 202 0 minecraft:stone
execute if score #zs room matches 4 run fill 20 208 0 22 210 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 22 201 0 22 210 0 minecraft:oak_log
execute if score #zs room matches 4 run fill 22 205 19 24 205 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 201 19 20 210 19 minecraft:oak_log
execute if score #zs room matches 4 run fill 25 201 19 25 210 19 minecraft:oak_log
execute if score #zs room matches 4 run fill 59 201 7 59 210 7 minecraft:oak_log
execute if score #zs room matches 4 run fill 59 205 9 59 207 11 minecraft:stone
execute if score #zs room matches 4 run fill 59 210 13 59 210 17 minecraft:stone
execute if score #zs room matches 4 run fill 59 203 2 59 203 4 minecraft:stone
execute if score #zs room matches 4 run fill 59 206 6 59 206 11 minecraft:cobblestone
execute if score #zs room matches 4 run fill 51 203 0 51 203 0 minecraft:stone
execute if score #zs room matches 4 run fill 44 210 0 45 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 52 201 0 54 204 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill 56 201 0 56 210 0 minecraft:oak_log
execute if score #zs room matches 4 run fill 45 207 0 47 207 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 53 203 19 57 203 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 45 207 19 47 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 209 19 44 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 53 208 19 58 208 19 minecraft:stone
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 1 19 210 18 minecraft:air
execute if score #zs room matches 4 run fill 20 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 1 39 210 18 minecraft:air
execute if score #zs room matches 4 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 4 run fill 6 201 6 6 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 6 55 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 8 15 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 8 54 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 8 56 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 9 7 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 9 15 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 9 47 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 11 9 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 11 45 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 11 48 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 12 8 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 12 10 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 12 25 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 12 44 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 12 49 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 13 23 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 13 25 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 13 47 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 14 22 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 14 46 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 15 8 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 15 30 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 16 30 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 17 23 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 17 29 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 17 44 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 18 28 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 18 52 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 9 54 201 9 minecraft:dirt
execute if score #zs room matches 5 run fill 48 202 9 54 202 9 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 10 49 201 10 minecraft:dirt
execute if score #zs room matches 5 run fill 48 202 10 49 202 10 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 11 49 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 49 202 11 49 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 13 9 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 13 9 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 13 24 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 24 202 13 24 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 14 23 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill 23 202 14 23 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 15 25 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 15 25 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 16 27 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill 26 202 16 27 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 17 26 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 26 202 17 26 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 17 51 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 51 202 17 51 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 15 9 201 15 minecraft:stone
execute if score #zs room matches 5 run fill 9 202 15 9 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 17 50 201 17 minecraft:stone
execute if score #zs room matches 5 run fill 50 202 17 50 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 17 52 201 17 minecraft:stone
execute if score #zs room matches 5 run fill 52 202 17 52 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 14 10 202 14 minecraft:dirt
execute if score #zs room matches 5 run fill 10 203 14 10 203 14 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 16 51 202 16 minecraft:dirt
execute if score #zs room matches 5 run fill 51 203 16 51 203 16 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 13 10 202 13 minecraft:stone
execute if score #zs room matches 5 run fill 10 203 13 10 203 13 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 15 10 202 15 minecraft:stone
execute if score #zs room matches 5 run fill 10 203 15 10 203 15 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 16 50 202 16 minecraft:stone
execute if score #zs room matches 5 run fill 50 203 16 50 203 16 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 16 52 202 16 minecraft:stone
execute if score #zs room matches 5 run fill 52 203 16 52 203 16 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 10 54 203 13 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 54 204 10 54 204 13 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 12 16 203 13 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 15 204 12 16 204 13 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 12 50 203 15 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 50 204 12 50 204 15 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 16 14 203 18 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 12 204 16 14 204 18 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 10 53 203 11 minecraft:stone
execute if score #zs room matches 5 run fill 50 204 10 53 204 11 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 12 14 203 15 minecraft:stone
execute if score #zs room matches 5 run fill 11 204 12 14 204 15 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 12 53 203 15 minecraft:stone
execute if score #zs room matches 5 run fill 51 204 12 53 204 15 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 14 16 203 18 minecraft:stone
execute if score #zs room matches 5 run fill 15 204 14 16 204 18 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 14 54 203 15 minecraft:stone
execute if score #zs room matches 5 run fill 54 204 14 54 204 15 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 16 11 203 18 minecraft:stone
execute if score #zs room matches 5 run fill 11 204 16 11 204 18 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 2 42 206 3 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 42 207 2 42 207 3 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 1 42 206 1 minecraft:stone
execute if score #zs room matches 5 run fill 40 207 1 42 207 1 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 2 41 206 3 minecraft:stone
execute if score #zs room matches 5 run fill 40 207 2 41 207 3 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 3 24 207 4 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 24 208 3 24 208 4 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 3 43 207 5 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 43 208 3 43 208 5 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 4 42 207 4 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 42 208 4 42 208 4 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 4 44 207 4 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 44 208 4 44 208 4 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 9 8 207 11 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 8 208 9 8 208 11 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 10 7 207 11 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 7 208 10 7 208 11 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 3 23 207 4 minecraft:stone
execute if score #zs room matches 5 run fill 23 208 3 23 208 4 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 9 9 207 10 minecraft:stone
execute if score #zs room matches 5 run fill 9 208 9 9 208 10 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 11 47 207 12 minecraft:stone
execute if score #zs room matches 5 run fill 46 208 11 47 208 12 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 12 45 207 13 minecraft:stone
execute if score #zs room matches 5 run fill 45 208 12 45 208 13 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 13 46 207 13 minecraft:stone
execute if score #zs room matches 5 run fill 46 208 13 46 208 13 minecraft:podzol
execute if score #zs room matches 5 positioned 38 201 15 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 5 positioned 14 201 4 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 5 positioned 11 205 12 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned 36 201 1 run function rlk:room/prop/f_log_z
execute if score #zs room matches 5 positioned 24 201 7 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 5 positioned 53 201 5 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned 17 201 9 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 5 positioned 32 201 4 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 5 positioned 12 205 18 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 28 201 8 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 26 201 11 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 35 201 14 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 31 201 15 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 49 201 6 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 18 201 11 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 37 201 7 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 43 202 11 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 26 201 12 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 25 202 18 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 58 201 15 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 1 201 3 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 56 201 2 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 48 203 10 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 11 202 10 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned 21 201 7 run function rlk:room/prop/f_tree_a
return 6
