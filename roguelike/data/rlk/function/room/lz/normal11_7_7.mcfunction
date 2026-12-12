# 구역 건설 (normal11_7, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 39 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 40 -1 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 40 -20 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 40 -1 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 59 -2 209 59 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 40 -2 208 58 minecraft:air
execute if score #zs room matches 3 run fill -19 209 40 -2 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 21 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 0 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -16 200 26 -12 200 29 minecraft:calcite
execute if score #zs room matches 4 run fill -13 200 25 -9 200 27 minecraft:moss_block
execute if score #zs room matches 4 run fill -7 200 53 -5 200 54 minecraft:calcite
execute if score #zs room matches 4 run fill -16 200 31 -15 200 32 minecraft:gravel
execute if score #zs room matches 4 run fill -13 200 21 -11 200 22 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -9 200 50 -5 200 53 minecraft:moss_block
execute if score #zs room matches 4 run fill -18 200 54 -15 200 57 minecraft:calcite
execute if score #zs room matches 4 run fill -18 200 25 -15 200 27 minecraft:gravel
execute if score #zs room matches 4 run fill -20 209 33 -20 210 38 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 205 22 -20 207 27 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 204 38 -20 206 38 minecraft:diorite
execute if score #zs room matches 4 run fill -20 206 23 -20 207 24 minecraft:diorite
execute if score #zs room matches 4 run fill -20 210 31 -20 210 35 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -18 206 20 -17 209 20 minecraft:calcite
execute if score #zs room matches 4 run fill -3 210 20 -3 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -9 209 20 -5 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 201 58 -20 201 58 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -20 209 54 -20 210 57 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 205 54 -20 205 57 minecraft:calcite
execute if score #zs room matches 4 run fill -20 208 40 -20 209 42 minecraft:calcite
execute if score #zs room matches 4 run fill -20 203 56 -20 204 57 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 209 49 -1 210 53 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 210 54 -1 210 58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 210 52 -1 210 57 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -5 204 59 -5 207 59 minecraft:moss_block
execute if score #zs room matches 4 run fill -14 209 59 -14 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 31 19 210 33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 25 19 210 30 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 210 27 19 210 28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 209 31 19 210 34 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 201 20 19 203 24 minecraft:diorite
execute if score #zs room matches 5 run fill 19 209 31 19 210 32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 12 210 20 16 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 204 20 11 205 20 minecraft:calcite
execute if score #zs room matches 5 run fill 12 210 20 12 210 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 1 210 20 3 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 207 39 8 210 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 7 201 39 12 201 39 minecraft:prismarine
execute if score #zs room matches 5 run fill 7 206 39 12 207 39 minecraft:prismarine
execute if score #zs room matches 5 run fill 14 209 39 17 209 39 minecraft:diorite
execute if score #zs room matches 5 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 21 -1 210 39 minecraft:air
execute if score #zs room matches 5 run fill -20 210 40 -20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 40 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 59 -2 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 40 -2 210 58 minecraft:air
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 21 18 210 38 minecraft:air
execute if score #zs room matches 5 run fill -10 201 21 -10 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 21 -2 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 21 13 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 22 13 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 23 -9 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 23 -3 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 23 2 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 23 14 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 24 -8 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 24 -4 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 25 -5 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 25 1 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 25 15 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 27 7 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 29 3 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 29 13 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 31 4 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 31 12 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 32 5 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 32 7 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 33 6 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 36 -16 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 37 -15 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 38 -15 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 39 -14 201 40 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 40 -13 201 41 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 42 -14 201 44 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 44 -19 201 46 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 45 -13 201 46 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 46 -14 201 47 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 21 -9 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 21 -9 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 21 -3 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill -3 202 21 -3 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 21 10 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 21 10 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 22 12 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 22 12 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 23 -8 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 23 -8 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 23 -4 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill -4 202 23 -4 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 23 11 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 23 11 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 24 -5 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 24 -5 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 25 13 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill 12 202 25 13 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 26 7 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 26 7 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 27 4 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 27 4 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 29 5 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 29 5 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 29 12 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 29 12 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 30 10 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 30 10 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 31 7 201 31 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 31 7 202 31 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 32 6 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 32 6 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 37 -18 201 43 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 37 -18 202 43 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 38 -17 201 45 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 38 -17 202 45 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 39 -16 201 45 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 39 -16 202 45 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 41 -14 201 41 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 41 -14 202 41 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 42 -15 201 45 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 42 -15 202 45 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 42 -13 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 42 -13 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 44 -18 201 45 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 44 -18 202 45 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 45 -14 201 45 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 45 -14 202 45 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 21 9 202 21 minecraft:calcite
execute if score #zs room matches 5 run fill 6 203 21 9 203 21 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 22 5 202 25 minecraft:calcite
execute if score #zs room matches 5 run fill 3 203 22 5 203 25 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 22 9 202 25 minecraft:calcite
execute if score #zs room matches 5 run fill 9 203 22 9 203 25 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 27 8 202 27 minecraft:calcite
execute if score #zs room matches 5 run fill 8 203 27 8 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 28 7 202 28 minecraft:calcite
execute if score #zs room matches 5 run fill 6 203 28 7 203 28 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 41 -10 202 45 minecraft:calcite
execute if score #zs room matches 5 run fill -12 203 41 -10 203 45 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 42 -8 202 47 minecraft:calcite
execute if score #zs room matches 5 run fill -9 203 42 -8 203 47 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 21 5 202 21 minecraft:diorite
execute if score #zs room matches 5 run fill 3 203 21 5 203 21 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 22 8 202 25 minecraft:diorite
execute if score #zs room matches 5 run fill 6 203 22 8 203 25 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 28 5 202 28 minecraft:diorite
execute if score #zs room matches 5 run fill 5 203 28 5 203 28 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 41 -8 202 41 minecraft:diorite
execute if score #zs room matches 5 run fill -9 203 41 -8 203 41 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 46 -10 202 47 minecraft:diorite
execute if score #zs room matches 5 run fill -12 203 46 -10 203 47 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 21 -4 202 22 minecraft:dirt
execute if score #zs room matches 5 run fill -8 203 21 -4 203 22 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 23 -5 202 23 minecraft:dirt
execute if score #zs room matches 6 run fill -7 203 23 -5 203 23 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 23 10 202 29 minecraft:dirt
execute if score #zs room matches 6 run fill 10 203 23 10 203 29 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 24 11 202 28 minecraft:dirt
execute if score #zs room matches 6 run fill 11 203 24 11 203 28 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 26 9 202 26 minecraft:dirt
execute if score #zs room matches 6 run fill 8 203 26 9 203 26 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 27 9 202 29 minecraft:dirt
execute if score #zs room matches 6 run fill 9 203 27 9 203 29 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 28 8 202 29 minecraft:dirt
execute if score #zs room matches 6 run fill 8 203 28 8 203 29 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 29 7 202 29 minecraft:dirt
execute if score #zs room matches 6 run fill 6 203 29 7 203 29 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 49 -13 205 50 minecraft:diorite
execute if score #zs room matches 6 run fill -14 206 49 -13 206 50 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 30 18 206 31 minecraft:calcite
execute if score #zs room matches 6 run fill 18 207 30 18 207 31 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 34 18 206 35 minecraft:calcite
execute if score #zs room matches 6 run fill 18 207 34 18 207 35 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 41 -2 206 45 minecraft:calcite
execute if score #zs room matches 6 run fill -4 207 41 -2 207 45 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 32 18 206 33 minecraft:diorite
execute if score #zs room matches 6 run fill 18 207 32 18 207 33 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 23 13 207 24 minecraft:diorite
execute if score #zs room matches 6 run fill 12 208 23 13 208 24 minecraft:podzol
execute if score #zs room matches 6 run fill 14 199 32 15 199 32 minecraft:clay
execute if score #zs room matches 6 run fill 14 200 32 15 200 32 minecraft:water
execute if score #zs room matches 6 run fill 8 199 33 9 199 38 minecraft:clay
execute if score #zs room matches 6 run fill 8 200 33 9 200 38 minecraft:water
execute if score #zs room matches 6 run fill 13 199 33 14 199 38 minecraft:clay
execute if score #zs room matches 6 run fill 13 200 33 14 200 38 minecraft:water
execute if score #zs room matches 6 run fill 10 199 34 10 199 38 minecraft:clay
execute if score #zs room matches 6 run fill 10 200 34 10 200 38 minecraft:water
execute if score #zs room matches 6 run fill -14 199 35 -12 199 36 minecraft:clay
execute if score #zs room matches 6 run fill -14 200 35 -12 200 36 minecraft:water
execute if score #zs room matches 6 run fill 6 199 35 7 199 38 minecraft:clay
execute if score #zs room matches 6 run fill 6 200 35 7 200 38 minecraft:water
execute if score #zs room matches 6 run fill 11 199 35 12 199 38 minecraft:clay
execute if score #zs room matches 6 run fill 11 200 35 12 200 38 minecraft:water
execute if score #zs room matches 6 run fill 15 199 35 15 199 38 minecraft:clay
execute if score #zs room matches 6 run fill 15 200 35 15 200 38 minecraft:water
execute if score #zs room matches 6 run fill 16 199 36 16 199 38 minecraft:clay
execute if score #zs room matches 6 run fill 16 200 36 16 200 38 minecraft:water
execute if score #zs room matches 6 run fill -14 199 37 -13 199 37 minecraft:clay
execute if score #zs room matches 6 run fill -14 200 37 -13 200 37 minecraft:water
execute if score #zs room matches 6 run fill -8 199 53 -7 199 54 minecraft:clay
execute if score #zs room matches 6 run fill -8 200 53 -7 200 54 minecraft:water
execute if score #zs room matches 6 run fill -3 199 53 -2 199 54 minecraft:clay
execute if score #zs room matches 6 run fill -3 200 53 -2 200 54 minecraft:water
execute if score #zs room matches 6 run fill -19 199 54 -18 199 55 minecraft:clay
execute if score #zs room matches 6 run fill -19 200 54 -18 200 55 minecraft:water
execute if score #zs room matches 6 run fill -12 199 54 -9 199 55 minecraft:clay
execute if score #zs room matches 6 run fill -12 200 54 -9 200 55 minecraft:water
execute if score #zs room matches 6 run fill -4 199 54 -4 199 55 minecraft:clay
execute if score #zs room matches 6 run fill -4 200 54 -4 200 55 minecraft:water
execute if score #zs room matches 6 run fill -17 199 55 -13 199 56 minecraft:clay
execute if score #zs room matches 6 run fill -17 200 55 -13 200 56 minecraft:water
execute if score #zs room matches 6 run fill -6 200 53 -5 200 54 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 8 200 32 8 200 32 minecraft:sand
execute if score #zs room matches 6 run fill 10 200 33 11 200 33 minecraft:sand
execute if score #zs room matches 6 run fill 11 200 34 12 200 34 minecraft:sand
execute if score #zs room matches 6 run fill 15 200 34 16 200 34 minecraft:sand
execute if score #zs room matches 6 run fill -11 200 35 -11 200 36 minecraft:sand
execute if score #zs room matches 6 run fill 5 200 35 5 200 38 minecraft:sand
execute if score #zs room matches 6 run fill 16 200 35 16 200 35 minecraft:sand
execute if score #zs room matches 6 run fill -15 200 36 -15 200 36 minecraft:sand
execute if score #zs room matches 6 run fill -12 200 37 -12 200 37 minecraft:sand
execute if score #zs room matches 6 run fill 17 200 37 17 200 38 minecraft:sand
execute if score #zs room matches 6 run fill -14 200 38 -13 200 38 minecraft:sand
execute if score #zs room matches 6 run setblock -19 200 55 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock -16 200 56 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock -15 200 55 minecraft:seagrass
execute if score #zs room matches 6 run setblock -14 200 36 minecraft:seagrass
execute if score #zs room matches 6 run setblock -14 200 55 minecraft:seagrass
execute if score #zs room matches 6 run setblock -13 200 37 minecraft:seagrass
execute if score #zs room matches 6 run setblock -13 200 56 minecraft:seagrass
execute if score #zs room matches 6 run setblock -12 200 54 minecraft:seagrass
execute if score #zs room matches 6 run setblock -9 200 54 minecraft:seagrass
execute if score #zs room matches 6 run setblock -7 200 54 minecraft:seagrass
execute if score #zs room matches 6 run setblock 7 200 35 minecraft:seagrass
execute if score #zs room matches 6 run setblock 7 200 38 minecraft:seagrass
execute if score #zs room matches 6 run setblock 8 200 33 minecraft:seagrass
execute if score #zs room matches 6 run setblock 14 200 32 minecraft:seagrass
execute if score #zs room matches 6 run setblock 14 200 35 minecraft:seagrass
execute if score #zs room matches 6 run setblock 15 200 35 minecraft:seagrass
execute if score #zs room matches 6 run setblock 15 200 36 minecraft:seagrass
execute if score #zs room matches 6 run setblock 15 200 38 minecraft:seagrass
execute if score #zs room matches 6 positioned 0 201 32 run function rlk:room/prop/fo_rock
execute if score #zs room matches 6 positioned 5 204 28 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 6 positioned 0 201 25 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 9 204 21 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -16 203 41 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -18 201 49 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -16 201 23 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -8 201 34 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -9 201 48 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -12 201 27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -18 201 53 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -17 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -19 202 46 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 1 201 30 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 4 201 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -4 201 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 2 202 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -8 203 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 1 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -18 201 24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -17 201 23 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 10 203 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -16 203 41 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -17 202 37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -13 201 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -7 201 58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -8 201 58 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -6 201 57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -7 201 49 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 11 204 25 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -10 204 41 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 run setblock -4 208 41 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -4 208 42 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -4 208 44 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -3 208 41 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -3 208 42 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -3 208 43 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -3 208 44 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -2 208 41 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -2 208 42 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -2 208 43 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -2 208 44 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -2 208 45 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 12 209 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 13 209 23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 18 208 31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 18 208 32 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 18 208 33 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 18 208 34 minecraft:short_grass keep
return 7
