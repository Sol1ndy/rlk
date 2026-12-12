# 구역 건설 (normal15_7, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 201 0 39 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 19 38 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 0 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 -1 58 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 33 200 -11 36 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 27 200 7 28 200 10 minecraft:moss_block
execute if score #zs room matches 4 run fill 31 200 16 34 200 18 minecraft:moss_block
execute if score #zs room matches 4 run fill 25 200 15 26 200 17 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 33 200 16 36 200 18 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 31 200 8 32 200 11 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 22 200 -17 23 200 -15 minecraft:moss_block
execute if score #zs room matches 4 run fill 21 200 -10 22 200 -8 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 209 -11 20 209 -11 minecraft:stone
execute if score #zs room matches 4 run fill 20 206 -19 20 208 -15 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 209 -13 20 210 -11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 205 -7 20 207 -3 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 20 204 -11 20 205 -9 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -3 20 210 -3 minecraft:oak_log
execute if score #zs room matches 4 run fill 33 205 -20 37 208 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 35 201 -20 35 210 -20 minecraft:oak_log
execute if score #zs room matches 4 run fill 20 209 -20 20 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 24 201 -20 26 202 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 201 -20 21 204 -20 minecraft:stone
execute if score #zs room matches 4 run fill 25 206 -20 28 208 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 20 203 16 20 203 17 minecraft:stone
execute if score #zs room matches 4 run fill 20 205 10 20 207 14 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 201 11 20 202 16 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 210 12 20 210 14 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 209 18 39 210 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 201 11 39 210 11 minecraft:oak_log
execute if score #zs room matches 4 run fill 39 204 0 39 204 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 39 202 2 39 204 3 minecraft:stone
execute if score #zs room matches 4 run fill 39 201 2 39 210 2 minecraft:oak_log
execute if score #zs room matches 4 run fill 25 203 19 27 205 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 26 202 19 31 202 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 203 19 39 205 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 34 209 19 39 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 207 -11 59 207 -8 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 209 -8 59 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 202 -19 59 205 -17 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 201 -14 59 210 -14 minecraft:oak_log
execute if score #zs room matches 4 run fill 59 201 -11 59 202 -6 minecraft:stone
execute if score #zs room matches 4 run fill 59 210 -14 59 210 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 56 202 -20 57 203 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 50 201 -20 54 204 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 42 206 -20 47 207 -20 minecraft:stone
execute if score #zs room matches 4 run fill 50 201 -20 51 201 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 41 209 -20 43 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 41 201 -1 41 210 -1 minecraft:oak_log
execute if score #zs room matches 4 run fill 50 209 -1 51 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 48 201 -1 48 210 -1 minecraft:oak_log
execute if score #zs room matches 4 run fill 55 209 -1 59 209 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 53 201 -1 55 201 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 0 38 210 18 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 33 201 -19 34 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -19 42 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -18 33 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -18 43 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -18 52 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -17 33 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -17 46 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -17 53 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -16 30 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -16 45 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -16 54 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -15 32 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -15 34 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -15 44 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -15 54 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -14 37 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -13 38 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -13 42 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -12 41 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -11 40 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -10 45 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -10 53 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -9 46 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -9 52 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -9 55 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -8 49 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 -8 56 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -7 48 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 -7 57 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -6 47 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -6 58 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -5 46 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 6 38 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 7 35 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 8 34 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -19 41 201 -19 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -19 41 202 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -18 35 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 -18 35 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -18 42 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 41 202 -18 42 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -17 51 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill 47 202 -17 51 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -16 48 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 46 202 -16 48 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -16 52 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 50 202 -16 52 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -15 37 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -15 37 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -15 46 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 45 202 -15 46 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -15 53 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 52 202 -15 53 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -14 38 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -14 38 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -13 41 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 -13 41 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -13 45 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 45 202 -13 45 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -13 53 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 53 202 -13 53 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -12 40 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 -12 40 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -12 46 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill 46 202 -12 46 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -12 52 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill 52 202 -12 52 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -10 48 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill 47 202 -10 48 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -10 51 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 50 202 -10 51 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 -9 49 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill 49 202 -9 49 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -8 54 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 52 202 -8 54 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 -7 49 201 -5 minecraft:dirt
execute if score #zs room matches 5 run fill 49 202 -7 49 202 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -7 55 201 -5 minecraft:dirt
execute if score #zs room matches 5 run fill 55 202 -7 55 202 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -6 48 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 48 202 -6 48 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -6 50 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 50 202 -6 50 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -6 54 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 54 202 -6 54 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 -6 56 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 56 202 -6 56 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -5 47 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 47 202 -5 47 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 -5 57 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 57 202 -5 57 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -18 40 202 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 36 203 -18 40 203 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 -16 49 202 -10 minecraft:dirt
execute if score #zs room matches 5 run fill 49 203 -16 49 203 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -15 40 202 -15 minecraft:dirt
execute if score #zs room matches 5 run fill 38 203 -15 40 203 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -15 48 202 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 47 203 -15 48 203 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -15 51 202 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 50 203 -15 51 203 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -14 40 202 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 39 203 -14 40 203 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -13 46 202 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 46 203 -13 46 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -13 52 202 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 52 203 -13 52 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -6 53 202 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 51 203 -6 53 203 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -5 50 202 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 50 203 -5 50 203 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -5 54 202 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 54 203 -5 54 203 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 -4 49 202 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 49 203 -4 49 203 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -4 55 202 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 55 203 -4 55 203 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -17 32 206 -16 minecraft:stone
execute if score #zs room matches 5 run fill 31 207 -17 32 207 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -2 22 207 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 21 208 -2 22 208 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 0 22 207 2 minecraft:stone
execute if score #zs room matches 5 run fill 21 208 0 22 208 2 minecraft:podzol
execute if score #zs room matches 5 positioned 53 201 -19 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned 23 201 11 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 5 positioned 36 203 -15 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 5 positioned 38 201 -2 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 5 positioned 27 201 -13 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 28 201 -17 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 23 201 -8 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 30 201 1 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 46 204 -13 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 27 201 8 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 50 204 -3 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 34 201 -8 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 29 201 4 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 41 201 -9 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 52 202 -18 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 36 203 -19 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 38 201 -10 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 53 204 -2 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 32 202 -15 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 55 201 -16 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 42 202 -19 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned 33 201 4 run function rlk:room/prop/f_tree_a
return 6
