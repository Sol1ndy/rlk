# 구역 건설 (first10_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 22 200 -17 25 200 -14 minecraft:gravel
execute if score #zs room matches 4 run fill 36 200 5 37 200 6 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 34 200 12 35 200 14 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 34 200 8 35 200 11 minecraft:moss_block
execute if score #zs room matches 4 run fill 30 200 7 31 200 9 minecraft:gravel
execute if score #zs room matches 4 run fill 20 206 -8 20 208 -6 minecraft:calcite
execute if score #zs room matches 4 run fill 20 201 -17 20 202 -16 minecraft:diorite
execute if score #zs room matches 4 run fill 20 204 -5 20 205 -2 minecraft:calcite
execute if score #zs room matches 4 run fill 20 210 -14 20 210 -9 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 209 -9 20 210 -4 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 208 -10 20 208 -8 minecraft:calcite
execute if score #zs room matches 4 run fill 24 203 -20 27 205 -20 minecraft:diorite
execute if score #zs room matches 4 run fill 29 207 -20 34 207 -20 minecraft:calcite
execute if score #zs room matches 4 run fill 38 210 -20 38 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 209 -20 25 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 28 209 -20 33 210 -20 minecraft:calcite
execute if score #zs room matches 4 run fill 34 209 -20 38 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 208 3 20 210 5 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 20 202 12 20 202 13 minecraft:calcite
execute if score #zs room matches 4 run fill 20 205 9 20 207 11 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 204 15 20 205 16 minecraft:calcite
execute if score #zs room matches 4 run fill 20 201 1 20 201 3 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 209 3 20 210 3 minecraft:prismarine
execute if score #zs room matches 4 run fill 39 210 13 39 210 17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 208 11 39 210 14 minecraft:calcite
execute if score #zs room matches 4 run fill 39 210 8 39 210 10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 32 207 19 36 209 19 minecraft:prismarine
execute if score #zs room matches 4 run fill 23 209 19 28 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 31 202 19 33 202 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 33 209 19 38 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 23 209 19 23 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 25 204 19 25 204 19 minecraft:calcite
execute if score #zs room matches 4 run fill 59 204 -15 59 207 -11 minecraft:calcite
execute if score #zs room matches 4 run fill 59 210 -10 59 210 -9 minecraft:prismarine
execute if score #zs room matches 4 run fill 59 208 -3 59 210 -2 minecraft:calcite
execute if score #zs room matches 4 run fill 59 201 -7 59 202 -5 minecraft:calcite
execute if score #zs room matches 4 run fill 59 208 -13 59 209 -9 minecraft:calcite
execute if score #zs room matches 4 run fill 50 210 -20 53 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 50 210 -20 50 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 42 208 -20 46 210 -20 minecraft:diorite
execute if score #zs room matches 4 run fill 43 210 -20 46 210 -20 minecraft:calcite
execute if score #zs room matches 4 run fill 44 202 -20 48 204 -20 minecraft:calcite
execute if score #zs room matches 4 run fill 53 209 -1 54 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 43 201 -1 44 204 -1 minecraft:prismarine
execute if score #zs room matches 4 run fill 51 209 -1 55 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 42 203 -1 45 206 -1 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 44 208 -1 44 210 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 38 210 18 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 29 201 -18 33 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -17 29 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -17 34 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -17 39 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -16 34 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -15 33 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -14 38 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -14 41 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -13 36 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -12 37 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -11 35 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -11 47 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -10 46 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -10 48 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -7 37 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -7 45 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -5 34 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -5 39 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -5 44 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -4 31 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -4 43 201 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -3 30 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -2 31 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -2 41 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -1 30 201 0 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -1 39 201 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 0 26 201 0 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 0 32 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 0 38 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 1 34 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 1 37 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 2 37 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 8 25 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 13 24 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 14 23 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -17 40 201 -17 minecraft:calcite
execute if score #zs room matches 5 run fill 40 202 -17 40 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 1 24 201 1 minecraft:calcite
execute if score #zs room matches 5 run fill 24 202 1 24 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 1 26 201 1 minecraft:calcite
execute if score #zs room matches 5 run fill 26 202 1 26 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -17 32 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -17 32 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -16 29 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 -16 29 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -16 33 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -16 33 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -16 40 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 -16 40 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -13 41 201 -5 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 -13 41 202 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -12 39 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -12 39 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -10 37 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 -10 37 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -10 45 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill 42 202 -10 45 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -7 42 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 42 202 -7 42 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -6 37 201 0 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -6 37 202 0 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -5 35 201 1 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -5 35 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -5 38 201 -1 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -5 38 202 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -4 34 201 -1 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -4 34 202 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -3 31 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -3 31 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -3 39 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 -3 39 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 0 34 201 0 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 0 34 202 0 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 1 25 201 1 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 1 25 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 8 24 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill 23 202 8 24 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 9 24 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill 24 202 9 24 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 12 23 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill 23 202 12 23 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 13 22 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 13 22 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -17 41 202 -17 minecraft:calcite
execute if score #zs room matches 5 run fill 41 203 -17 41 203 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -15 41 202 -15 minecraft:calcite
execute if score #zs room matches 5 run fill 41 203 -15 41 203 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 2 23 202 7 minecraft:calcite
execute if score #zs room matches 5 run fill 21 203 2 23 203 7 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 2 28 202 5 minecraft:calcite
execute if score #zs room matches 5 run fill 27 203 2 28 203 5 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 2 26 202 7 minecraft:diorite
execute if score #zs room matches 5 run fill 24 203 2 26 203 7 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 6 28 202 7 minecraft:diorite
execute if score #zs room matches 5 run fill 27 203 6 28 203 7 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -16 41 202 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 41 203 -16 41 203 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 8 22 202 12 minecraft:dirt
execute if score #zs room matches 5 run fill 21 203 8 22 203 12 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 9 23 202 11 minecraft:dirt
execute if score #zs room matches 5 run fill 23 203 9 23 203 11 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -17 46 203 -17 minecraft:calcite
execute if score #zs room matches 5 run fill 42 204 -17 46 204 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -16 44 203 -13 minecraft:calcite
execute if score #zs room matches 5 run fill 42 204 -16 44 204 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -12 46 203 -11 minecraft:calcite
execute if score #zs room matches 5 run fill 45 204 -12 46 204 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -16 46 203 -13 minecraft:diorite
execute if score #zs room matches 5 run fill 45 204 -16 46 204 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -12 44 203 -11 minecraft:diorite
execute if score #zs room matches 5 run fill 42 204 -12 44 204 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -17 28 206 -16 minecraft:diorite
execute if score #zs room matches 5 run fill 27 207 -17 28 207 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -7 44 207 -6 minecraft:calcite
execute if score #zs room matches 6 run fill 43 208 -7 44 208 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -6 42 207 -5 minecraft:calcite
execute if score #zs room matches 6 run fill 42 208 -6 42 208 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -5 43 207 -5 minecraft:calcite
execute if score #zs room matches 6 run fill 43 208 -5 43 208 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 2 36 207 3 minecraft:calcite
execute if score #zs room matches 6 run fill 35 208 2 36 208 3 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 3 34 207 3 minecraft:calcite
execute if score #zs room matches 6 run fill 34 208 3 34 208 3 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 4 35 207 4 minecraft:diorite
execute if score #zs room matches 6 run fill 34 208 4 35 208 4 minecraft:podzol
execute if score #zs room matches 6 run fill 51 186 -20 56 199 -9 minecraft:stone
execute if score #zs room matches 7 run fill 51 186 -10 55 199 -8 minecraft:stone
execute if score #zs room matches 7 run fill 52 186 -7 56 199 -1 minecraft:stone
execute if score #zs room matches 7 run fill 51 186 -6 53 199 -1 minecraft:stone
execute if score #zs room matches 7 run fill 52 186 -19 55 186 -10 minecraft:clay
execute if score #zs room matches 7 run fill 52 187 -19 55 188 -10 minecraft:water
execute if score #zs room matches 7 run fill 52 189 -19 55 201 -10 minecraft:air
execute if score #zs room matches 7 run fill 52 186 -9 54 186 -9 minecraft:clay
execute if score #zs room matches 7 run fill 52 187 -9 54 188 -9 minecraft:water
execute if score #zs room matches 8 run fill 52 189 -9 54 201 -9 minecraft:air
execute if score #zs room matches 8 run fill 53 186 -6 55 186 -2 minecraft:clay
execute if score #zs room matches 8 run fill 53 187 -6 55 188 -2 minecraft:water
execute if score #zs room matches 8 run fill 53 189 -6 55 201 -2 minecraft:air
execute if score #zs room matches 8 run fill 52 186 -5 52 186 -2 minecraft:clay
execute if score #zs room matches 8 run fill 52 187 -5 52 188 -2 minecraft:water
execute if score #zs room matches 8 run fill 52 189 -5 52 201 -2 minecraft:air
execute if score #zs room matches 8 run fill 21 199 -4 28 199 -3 minecraft:clay
execute if score #zs room matches 8 run fill 21 200 -4 28 200 -3 minecraft:water
execute if score #zs room matches 8 run fill 25 199 13 32 199 13 minecraft:clay
execute if score #zs room matches 8 run fill 25 200 13 32 200 13 minecraft:water
execute if score #zs room matches 8 run fill 24 199 14 25 199 14 minecraft:clay
execute if score #zs room matches 8 run fill 24 200 14 25 200 14 minecraft:water
execute if score #zs room matches 8 run fill 21 199 15 24 199 18 minecraft:clay
execute if score #zs room matches 8 run fill 21 200 15 24 200 18 minecraft:water
execute if score #zs room matches 8 run fill 26 200 12 33 200 12 minecraft:sand
execute if score #zs room matches 8 run fill 33 200 13 33 200 13 minecraft:sand
execute if score #zs room matches 8 run setblock 22 200 -3 minecraft:seagrass
execute if score #zs room matches 8 run setblock 23 200 17 minecraft:seagrass
execute if score #zs room matches 8 run setblock 24 200 -3 minecraft:seagrass
execute if score #zs room matches 8 run setblock 24 200 18 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 8 run setblock 25 200 14 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 8 run setblock 26 200 -4 minecraft:seagrass
execute if score #zs room matches 8 run setblock 26 200 -3 minecraft:seagrass
execute if score #zs room matches 8 run setblock 27 200 -3 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 8 positioned 35 201 -13 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 8 positioned 35 201 11 run function rlk:room/prop/fo_rock
execute if score #zs room matches 8 positioned 50 201 -19 run function rlk:room/prop/fo_rock
execute if score #zs room matches 8 positioned 34 201 -19 run function rlk:room/prop/fo_crates
execute if score #zs room matches 8 positioned 47 202 -5 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 8 positioned 49 201 -14 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 8 positioned 30 201 1 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 8 positioned 41 202 -2 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 8 positioned 29 201 7 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 8 positioned 47 201 -19 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 8 positioned 23 204 5 run function rlk:room/prop/fo_crates
execute if score #zs room matches 8 positioned 45 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 27 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 38 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 21 201 -10 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 25 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 54 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 23 201 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 50 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 32 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 54 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 57 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 28 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 32 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 23 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 25 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 34 202 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 29 201 12 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 31 202 -15 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 43 203 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 24 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 31 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 44 203 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 38 201 10 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 32 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 32 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 30 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 51 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 38 202 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 run setblock 27 208 -16 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 28 208 -17 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 28 208 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 34 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 34 209 4 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 35 209 3 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 36 209 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 36 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 42 209 -6 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 42 209 -5 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 43 209 -7 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 43 209 -6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 43 209 -5 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 44 209 -7 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 44 209 -6 minecraft:short_grass keep
return 9
