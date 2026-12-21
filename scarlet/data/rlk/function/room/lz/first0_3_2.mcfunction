# 구역 건설 (first0_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 20 39 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 201 20 38 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 201 21 38 208 39 minecraft:air
execute if score #zs room matches 2 run fill 20 209 21 38 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 40 20 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 21 201 59 39 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 21 201 40 39 208 58 minecraft:air
execute if score #zs room matches 3 run fill 21 209 40 39 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 40 59 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 40 58 209 40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 59 58 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 41 58 208 58 minecraft:air
execute if score #zs room matches 5 run fill 40 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 36 200 35 37 200 37 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 33 200 23 34 200 24 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 39 200 45 43 200 46 minecraft:moss_block
execute if score #zs room matches 5 run fill 9 200 31 13 200 34 minecraft:moss_block
execute if score #zs room matches 5 run fill 31 200 37 35 200 38 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 32 200 40 34 200 42 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 25 200 33 28 200 35 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 37 200 47 40 200 49 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 207 21 0 208 22 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 209 21 0 210 23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 202 21 0 202 26 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 0 210 30 0 210 35 minecraft:stone
execute if score #zs room matches 5 run fill 0 206 33 0 208 33 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 202 30 0 203 31 minecraft:moss_block
execute if score #zs room matches 5 run fill 8 204 20 12 207 20 minecraft:stone
execute if score #zs room matches 5 run fill 3 210 20 8 210 20 minecraft:stone
execute if score #zs room matches 5 run fill 12 209 20 12 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 17 208 20 17 208 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 15 206 39 15 208 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 14 206 39 16 207 39 minecraft:stone
execute if score #zs room matches 5 run fill 6 205 39 10 205 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 10 201 39 10 210 39 minecraft:oak_log
execute if score #zs room matches 5 run fill 3 201 39 4 203 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 201 28 39 210 28 minecraft:oak_log
execute if score #zs room matches 5 run fill 39 206 32 39 208 32 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 201 25 39 210 25 minecraft:oak_log
execute if score #zs room matches 5 run fill 34 209 20 38 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 31 204 20 31 204 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 35 206 20 39 208 20 minecraft:stone
execute if score #zs room matches 5 run fill 23 208 20 23 208 20 minecraft:stone
execute if score #zs room matches 5 run fill 20 210 49 20 210 54 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 208 42 20 210 42 minecraft:stone
execute if score #zs room matches 5 run fill 20 207 43 20 208 48 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 209 43 20 210 47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 206 40 20 209 43 minecraft:stone
execute if score #zs room matches 5 run fill 36 209 59 38 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 209 59 29 210 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 28 202 59 33 204 59 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 21 210 59 21 210 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 209 43 59 210 45 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 208 47 59 209 52 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 210 52 59 210 56 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 203 40 59 205 45 minecraft:moss_block
execute if score #zs room matches 5 run fill 49 210 40 50 210 40 minecraft:moss_block
execute if score #zs room matches 5 run fill 47 201 40 51 201 40 minecraft:moss_block
execute if score #zs room matches 5 run fill 55 209 40 58 210 40 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 48 209 40 53 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 58 209 40 58 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 46 202 59 51 203 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 56 205 59 58 205 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 44 209 59 46 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 55 204 59 58 206 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 45 201 59 46 201 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 21 38 210 39 minecraft:air
execute if score #zs room matches 5 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 59 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 40 39 210 58 minecraft:air
execute if score #zs room matches 5 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 41 58 210 58 minecraft:air
execute if score #zs room matches 5 run fill 16 201 21 16 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 21 23 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 23 3 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 25 2 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 26 15 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 26 25 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 27 12 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 27 24 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 28 13 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 28 23 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 29 11 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 29 21 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 30 22 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 41 49 201 44 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 41 55 201 42 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 42 54 201 42 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 43 51 201 47 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 44 50 201 44 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 48 32 201 48 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 49 27 201 49 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 49 32 201 54 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 50 26 201 54 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 55 39 201 56 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 56 32 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 57 38 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 21 18 201 22 minecraft:dirt
execute if score #zs room matches 6 run fill 17 202 21 18 202 22 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 21 22 201 29 minecraft:dirt
execute if score #zs room matches 6 run fill 22 202 21 22 202 29 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 23 17 201 25 minecraft:dirt
execute if score #zs room matches 6 run fill 17 202 23 17 202 25 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 26 3 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 26 3 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 26 16 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill 16 202 26 16 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 26 23 201 27 minecraft:dirt
execute if score #zs room matches 6 run fill 23 202 26 23 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 27 11 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 27 11 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 27 15 201 27 minecraft:dirt
execute if score #zs room matches 6 run fill 13 202 27 15 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 28 21 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill 14 202 28 21 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 41 50 201 43 minecraft:dirt
execute if score #zs room matches 6 run fill 50 202 41 50 202 43 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 41 54 201 41 minecraft:dirt
execute if score #zs room matches 6 run fill 52 202 41 54 202 41 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 42 51 201 42 minecraft:dirt
execute if score #zs room matches 6 run fill 51 202 42 51 202 42 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 49 31 201 49 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 49 31 202 49 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 50 28 201 50 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 50 28 202 50 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 50 31 201 55 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 50 31 202 55 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 51 27 201 53 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 51 27 202 53 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 54 28 201 54 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 54 28 202 54 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 55 30 201 55 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 55 30 202 55 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 55 32 201 55 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 55 32 202 55 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 21 21 202 27 minecraft:dirt
execute if score #zs room matches 6 run fill 19 203 21 21 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 23 18 202 27 minecraft:dirt
execute if score #zs room matches 6 run fill 18 203 23 18 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 26 17 202 27 minecraft:dirt
execute if score #zs room matches 6 run fill 17 203 26 17 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 27 16 202 27 minecraft:dirt
execute if score #zs room matches 6 run fill 16 203 27 16 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 41 51 202 41 minecraft:dirt
execute if score #zs room matches 6 run fill 51 203 41 51 203 41 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 50 30 202 54 minecraft:dirt
execute if score #zs room matches 6 run fill 29 203 50 30 203 54 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 51 28 202 53 minecraft:dirt
execute if score #zs room matches 6 run fill 28 203 51 28 203 53 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 34 38 205 35 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 38 206 34 38 206 35 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 36 38 205 36 minecraft:stone
execute if score #zs room matches 6 run fill 38 206 36 38 206 36 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 54 27 207 55 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 27 208 54 27 208 55 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 55 28 207 55 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 28 208 55 28 208 55 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 55 26 207 55 minecraft:stone
execute if score #zs room matches 6 run fill 26 208 55 26 208 55 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 56 27 207 56 minecraft:stone
execute if score #zs room matches 6 run fill 27 208 56 27 208 56 minecraft:podzol
execute if score #zs room matches 6 run fill 0 186 31 6 199 37 minecraft:stone
execute if score #zs room matches 7 run fill 8 186 31 20 199 37 minecraft:stone
execute if score #zs room matches 8 run fill 43 186 40 47 199 52 minecraft:stone
execute if score #zs room matches 9 run fill 41 186 46 44 199 52 minecraft:stone
execute if score #zs room matches 9 run fill 46 186 46 49 199 52 minecraft:stone
execute if score #zs room matches 9 run fill 43 186 53 47 199 59 minecraft:stone
execute if score #zs room matches 9 run fill 1 186 32 5 186 36 minecraft:moss_block
execute if score #zs room matches 9 run fill 1 187 32 5 188 36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 1 189 32 5 201 36 minecraft:air
execute if score #zs room matches 10 run fill 9 186 32 19 186 36 minecraft:moss_block
execute if score #zs room matches 10 run fill 9 187 32 19 188 36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 9 189 32 19 201 36 minecraft:air
execute if score #zs room matches 10 run fill 44 186 41 46 186 51 minecraft:moss_block
execute if score #zs room matches 10 run fill 44 187 41 46 188 51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 44 189 41 46 201 51 minecraft:air
execute if score #zs room matches 11 run fill 42 186 47 43 186 51 minecraft:moss_block
execute if score #zs room matches 11 run fill 42 187 47 43 188 51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 11 run fill 42 189 47 43 201 51 minecraft:air
execute if score #zs room matches 11 run fill 47 186 47 48 186 51 minecraft:moss_block
execute if score #zs room matches 11 run fill 47 187 47 48 188 51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 11 run fill 47 189 47 48 201 51 minecraft:air
execute if score #zs room matches 11 run fill 44 186 54 46 186 58 minecraft:moss_block
execute if score #zs room matches 11 run fill 44 187 54 46 188 58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 11 run fill 44 189 54 46 201 58 minecraft:air
execute if score #zs room matches 11 positioned 29 201 44 run function rlk:room/prop/f_stump
execute if score #zs room matches 11 positioned 34 201 44 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 11 positioned 23 201 51 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 11 positioned 30 201 38 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 11 positioned 36 201 51 run function rlk:room/prop/f_stump
execute if score #zs room matches 11 positioned 55 201 46 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 11 positioned 6 201 31 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 11 positioned 26 201 48 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 11 positioned 20 204 26 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 11 positioned 18 204 25 run function rlk:room/prop/f_stump
execute if score #zs room matches 11 positioned 27 202 49 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned 37 201 29 run function rlk:room/prop/f_flower
execute if score #zs room matches 11 positioned 9 201 33 run function rlk:room/prop/f_flower
execute if score #zs room matches 11 positioned 42 201 58 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned 23 202 25 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned 37 201 49 run function rlk:room/prop/f_flower
execute if score #zs room matches 11 positioned 27 201 30 run function rlk:room/prop/f_flower
execute if score #zs room matches 11 positioned 37 201 52 run function rlk:room/prop/f_moss
execute if score #zs room matches 11 positioned 27 201 57 run function rlk:room/prop/f_flower
execute if score #zs room matches 11 positioned 51 201 49 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned 19 204 25 run function rlk:room/prop/f_flower
execute if score #zs room matches 11 positioned 20 204 23 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned 58 201 57 run function rlk:room/prop/f_moss
execute if score #zs room matches 11 positioned 2 201 36 run function rlk:room/prop/f_flower
execute if score #zs room matches 11 positioned 54 201 51 run function rlk:room/prop/f_petal
execute if score #zs room matches 11 positioned 35 201 32 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned 29 201 33 run function rlk:room/prop/f_petal
execute if score #zs room matches 11 positioned 37 201 37 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned 25 201 21 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned 36 201 42 run function rlk:room/prop/f_flower
execute if score #zs room matches 11 positioned 12 201 34 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned 24 201 56 run function rlk:room/prop/f_flower
execute if score #zs room matches 12 positioned 56 201 50 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 12 positioned 52 201 53 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 12 positioned 24 201 34 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 12 positioned 36 201 28 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 12 positioned 52 201 53 run function rlk:room/prop/f_petal
return 12
