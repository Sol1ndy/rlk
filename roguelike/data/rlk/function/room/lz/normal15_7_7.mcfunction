# 구역 건설 (normal15_7, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill 21 201 0 38 208 18 minecraft:air
execute if score #zs room matches 3 run fill 21 209 0 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 30 200 -8 31 200 -5 minecraft:gravel
execute if score #zs room matches 4 run fill 35 200 -5 37 200 -3 minecraft:gravel
execute if score #zs room matches 4 run fill 32 200 1 34 200 4 minecraft:calcite
execute if score #zs room matches 4 run fill 31 200 12 33 200 13 minecraft:calcite
execute if score #zs room matches 4 run fill 23 200 12 27 200 13 minecraft:calcite
execute if score #zs room matches 4 run fill 32 200 1 34 200 4 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 26 200 -19 29 200 -18 minecraft:calcite
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 205 -3 20 207 -1 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 20 209 -15 20 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 22 201 -20 23 203 -20 minecraft:diorite
execute if score #zs room matches 4 run fill 35 205 -20 35 208 -20 minecraft:diorite
execute if score #zs room matches 4 run fill 20 210 -20 25 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 202 -20 20 202 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 202 2 20 203 6 minecraft:calcite
execute if score #zs room matches 4 run fill 20 206 11 20 207 15 minecraft:calcite
execute if score #zs room matches 4 run fill 20 210 1 20 210 5 minecraft:diorite
execute if score #zs room matches 4 run fill 20 209 14 20 210 16 minecraft:prismarine
execute if score #zs room matches 4 run fill 39 204 3 39 207 7 minecraft:prismarine
execute if score #zs room matches 4 run fill 39 208 13 39 210 17 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 207 5 39 208 10 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 202 14 39 204 16 minecraft:diorite
execute if score #zs room matches 4 run fill 37 209 19 39 210 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 28 209 19 33 210 19 minecraft:calcite
execute if score #zs room matches 4 run fill 32 210 19 33 210 19 minecraft:calcite
execute if score #zs room matches 4 run fill 59 209 -19 59 210 -17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 210 -20 59 210 -20 minecraft:calcite
execute if score #zs room matches 4 run fill 59 209 -13 59 210 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 53 201 -20 58 202 -20 minecraft:calcite
execute if score #zs room matches 4 run fill 56 210 -20 59 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 42 210 -20 45 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 203 -20 40 206 -20 minecraft:diorite
execute if score #zs room matches 4 run fill 56 210 -20 56 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 48 210 -20 51 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 52 204 -1 53 207 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 55 205 -1 58 206 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 47 206 -1 51 208 -1 minecraft:prismarine
execute if score #zs room matches 4 run fill 54 207 -1 58 208 -1 minecraft:diorite
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 0 38 210 18 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 33 201 -19 34 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -19 42 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 -18 33 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 -18 43 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -18 52 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -17 33 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 -17 46 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -17 53 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -16 30 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 -16 45 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -16 54 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 -15 32 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 -15 34 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 -15 44 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 -15 54 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -14 37 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -13 38 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -13 42 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 -12 41 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -11 40 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 -10 45 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -10 53 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -9 46 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -9 52 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 -9 55 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 -8 49 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 -8 56 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 -7 48 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 -7 57 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -6 47 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 -6 58 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -5 46 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 6 38 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 7 35 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 8 34 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -19 41 201 -19 minecraft:dirt
execute if score #zs room matches 4 run fill 35 202 -19 41 202 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 -18 35 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 34 202 -18 35 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 -18 42 201 -14 minecraft:dirt
execute if score #zs room matches 4 run fill 41 202 -18 42 202 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 -17 51 201 -17 minecraft:dirt
execute if score #zs room matches 4 run fill 47 202 -17 51 202 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -16 48 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 46 202 -16 48 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 -16 52 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 50 202 -16 52 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -15 37 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill 35 202 -15 37 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 -15 46 201 -14 minecraft:dirt
execute if score #zs room matches 4 run fill 45 202 -15 46 202 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -15 53 201 -14 minecraft:dirt
execute if score #zs room matches 4 run fill 52 202 -15 53 202 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -14 38 201 -14 minecraft:dirt
execute if score #zs room matches 4 run fill 38 202 -14 38 202 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -13 41 201 -13 minecraft:dirt
execute if score #zs room matches 4 run fill 39 202 -13 41 202 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 -13 45 201 -11 minecraft:dirt
execute if score #zs room matches 4 run fill 45 202 -13 45 202 -11 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -13 53 201 -11 minecraft:dirt
execute if score #zs room matches 4 run fill 53 202 -13 53 202 -11 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -12 40 201 -12 minecraft:dirt
execute if score #zs room matches 4 run fill 39 202 -12 40 202 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -12 46 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill 46 202 -12 46 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -12 52 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill 52 202 -12 52 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 -10 48 201 -9 minecraft:dirt
execute if score #zs room matches 4 run fill 47 202 -10 48 202 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 -10 51 201 -7 minecraft:dirt
execute if score #zs room matches 4 run fill 50 202 -10 51 202 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 -9 49 201 -9 minecraft:dirt
execute if score #zs room matches 4 run fill 49 202 -9 49 202 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -8 54 201 -7 minecraft:dirt
execute if score #zs room matches 4 run fill 52 202 -8 54 202 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 -7 49 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill 49 202 -7 49 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 -7 55 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill 55 202 -7 55 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 -6 48 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 48 202 -6 48 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 -6 50 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill 50 202 -6 50 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 -6 54 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill 54 202 -6 54 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 -6 56 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 56 202 -6 56 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 -5 47 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 47 202 -5 47 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 -5 57 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 57 202 -5 57 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -18 40 202 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 36 203 -18 40 203 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 -16 49 202 -10 minecraft:dirt
execute if score #zs room matches 4 run fill 49 203 -16 49 203 -10 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -15 40 202 -15 minecraft:dirt
execute if score #zs room matches 4 run fill 38 203 -15 40 203 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 -15 48 202 -11 minecraft:dirt
execute if score #zs room matches 4 run fill 47 203 -15 48 203 -11 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 -15 51 202 -11 minecraft:dirt
execute if score #zs room matches 4 run fill 50 203 -15 51 203 -11 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -14 40 202 -14 minecraft:dirt
execute if score #zs room matches 4 run fill 39 203 -14 40 203 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -13 46 202 -13 minecraft:dirt
execute if score #zs room matches 4 run fill 46 203 -13 46 203 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -13 52 202 -13 minecraft:dirt
execute if score #zs room matches 4 run fill 52 203 -13 52 203 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -6 53 202 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 51 203 -6 53 203 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 -5 50 202 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 50 203 -5 50 203 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 -5 54 202 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 54 203 -5 54 203 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 -4 49 202 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 49 203 -4 49 203 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 -4 55 202 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 55 203 -4 55 203 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 -17 32 206 -16 minecraft:calcite
execute if score #zs room matches 4 run fill 31 207 -17 32 207 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 0 22 207 2 minecraft:calcite
execute if score #zs room matches 4 run fill 21 208 0 22 208 2 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -2 22 207 -1 minecraft:diorite
execute if score #zs room matches 4 run fill 21 208 -2 22 208 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 42 199 -11 43 199 -10 minecraft:clay
execute if score #zs room matches 4 run fill 42 200 -11 43 200 -10 minecraft:water
execute if score #zs room matches 4 run fill 38 199 -10 39 199 -1 minecraft:clay
execute if score #zs room matches 4 run fill 38 200 -10 39 200 -1 minecraft:water
execute if score #zs room matches 4 run fill 42 199 -7 43 199 -7 minecraft:clay
execute if score #zs room matches 4 run fill 42 200 -7 43 200 -7 minecraft:water
execute if score #zs room matches 4 run fill 35 199 -6 37 199 -4 minecraft:clay
execute if score #zs room matches 4 run fill 35 200 -6 37 200 -4 minecraft:water
execute if score #zs room matches 4 run fill 43 199 -6 44 199 -6 minecraft:clay
execute if score #zs room matches 4 run fill 43 200 -6 44 200 -6 minecraft:water
execute if score #zs room matches 4 run fill 28 199 -5 32 199 -4 minecraft:clay
execute if score #zs room matches 4 run fill 28 200 -5 32 200 -4 minecraft:water
execute if score #zs room matches 4 run fill 36 199 -3 37 199 -1 minecraft:clay
execute if score #zs room matches 4 run fill 36 200 -3 37 200 -1 minecraft:water
execute if score #zs room matches 4 run fill 43 199 -3 44 199 -2 minecraft:clay
execute if score #zs room matches 4 run fill 43 200 -3 44 200 -2 minecraft:water
execute if score #zs room matches 4 run fill 21 199 7 31 199 8 minecraft:clay
execute if score #zs room matches 4 run fill 21 200 7 31 200 8 minecraft:water
execute if score #zs room matches 4 run fill 32 199 8 33 199 9 minecraft:clay
execute if score #zs room matches 4 run fill 32 200 8 33 200 9 minecraft:water
execute if score #zs room matches 4 run fill 25 199 12 33 199 18 minecraft:clay
execute if score #zs room matches 4 run fill 25 200 12 33 200 18 minecraft:water
execute if score #zs room matches 4 run fill 24 199 13 24 199 18 minecraft:clay
execute if score #zs room matches 4 run fill 24 200 13 24 200 18 minecraft:water
execute if score #zs room matches 4 run fill 34 199 13 34 199 18 minecraft:clay
execute if score #zs room matches 4 run fill 34 200 13 34 200 18 minecraft:water
execute if score #zs room matches 4 run fill 35 199 14 35 199 18 minecraft:clay
execute if score #zs room matches 4 run fill 35 200 14 35 200 18 minecraft:water
execute if score #zs room matches 4 run fill 36 199 15 36 199 18 minecraft:clay
execute if score #zs room matches 4 run fill 36 200 15 36 200 18 minecraft:water
execute if score #zs room matches 4 run fill 42 200 -9 43 200 -8 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 43 200 -5 44 200 -5 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 44 200 -4 45 200 -4 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 40 200 -10 40 200 -2 minecraft:sand
execute if score #zs room matches 4 run fill 27 200 -4 27 200 -4 minecraft:sand
execute if score #zs room matches 4 run fill 33 200 -4 33 200 -4 minecraft:sand
execute if score #zs room matches 4 run fill 30 200 -3 31 200 -3 minecraft:sand
execute if score #zs room matches 4 run fill 35 200 -3 35 200 -1 minecraft:sand
execute if score #zs room matches 4 run fill 36 200 0 38 200 0 minecraft:sand
execute if score #zs room matches 4 run fill 24 200 11 33 200 11 minecraft:sand
execute if score #zs room matches 4 run fill 23 200 12 24 200 12 minecraft:sand
execute if score #zs room matches 4 run fill 23 200 13 23 200 18 minecraft:sand
execute if score #zs room matches 4 run fill 37 200 15 37 200 18 minecraft:sand
execute if score #zs room matches 4 run setblock 21 200 7 minecraft:seagrass
execute if score #zs room matches 4 run setblock 21 200 8 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 24 200 7 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 24 200 16 minecraft:seagrass
execute if score #zs room matches 4 run setblock 24 200 18 minecraft:seagrass
execute if score #zs room matches 4 run setblock 25 200 14 minecraft:seagrass
execute if score #zs room matches 4 run setblock 26 200 13 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 26 200 18 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 27 200 12 minecraft:seagrass
execute if score #zs room matches 4 run setblock 27 200 14 minecraft:seagrass
execute if score #zs room matches 4 run setblock 28 200 17 minecraft:seagrass
execute if score #zs room matches 4 run setblock 29 200 17 minecraft:seagrass
execute if score #zs room matches 4 run setblock 30 200 7 minecraft:seagrass
execute if score #zs room matches 4 run setblock 31 200 14 minecraft:seagrass
execute if score #zs room matches 4 run setblock 31 200 17 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 32 200 9 minecraft:seagrass
execute if score #zs room matches 4 run setblock 34 200 14 minecraft:seagrass
execute if score #zs room matches 4 run setblock 34 200 16 minecraft:seagrass
execute if score #zs room matches 4 run setblock 35 200 -6 minecraft:seagrass
execute if score #zs room matches 4 run setblock 36 200 16 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 36 200 17 minecraft:seagrass
execute if score #zs room matches 4 run setblock 36 200 18 minecraft:seagrass
execute if score #zs room matches 4 run setblock 38 200 -5 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 38 200 -4 minecraft:seagrass
execute if score #zs room matches 4 run setblock 38 200 -1 minecraft:seagrass
execute if score #zs room matches 4 run setblock 39 200 -3 minecraft:seagrass
execute if score #zs room matches 4 run setblock 44 200 -6 minecraft:seagrass
execute if score #zs room matches 5 positioned 38 202 9 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned 49 204 -14 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned 47 202 -8 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned 28 201 0 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 6 positioned 52 202 -9 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned 21 201 -19 run function rlk:room/prop/fo_rock
execute if score #zs room matches 6 positioned 52 203 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 26 201 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 45 203 -14 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 27 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 30 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 28 201 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 32 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 22 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 33 202 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 32 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 31 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 24 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 34 202 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 30 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 46 204 -13 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 21 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 37 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 51 203 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 32 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 32 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 26 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 30 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 23 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 44 201 -9 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 run setblock 21 209 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 21 209 -1 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 21 209 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 21 209 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 22 209 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 22 209 -1 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 22 209 0 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 32 208 -17 minecraft:birch_leaves[persistent=true] keep
return 7
