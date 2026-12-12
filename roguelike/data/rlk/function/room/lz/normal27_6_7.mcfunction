# 구역 건설 (normal27_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 20 39 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 20 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 1 58 208 19 minecraft:air
execute if score #zs room matches 4 run fill 40 209 1 58 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 20 58 208 38 minecraft:air
execute if score #zs room matches 5 run fill 40 209 20 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 38 200 16 39 200 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 35 200 18 36 200 19 minecraft:gravel
execute if score #zs room matches 5 run fill 39 200 31 43 200 34 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 24 200 24 27 200 27 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 20 210 9 20 210 10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 2 20 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 204 7 20 205 8 minecraft:prismarine
execute if score #zs room matches 5 run fill 20 209 8 20 210 10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 7 20 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 33 210 0 35 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 30 204 0 35 207 0 minecraft:prismarine
execute if score #zs room matches 5 run fill 33 209 0 36 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 22 206 0 27 208 0 minecraft:diorite
execute if score #zs room matches 5 run fill 22 207 0 27 209 0 minecraft:diorite
execute if score #zs room matches 5 run fill 24 208 0 27 210 0 minecraft:prismarine
execute if score #zs room matches 5 run fill 20 203 25 20 203 25 minecraft:calcite
execute if score #zs room matches 5 run fill 20 210 31 20 210 33 minecraft:prismarine
execute if score #zs room matches 5 run fill 20 210 20 20 210 23 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 202 39 21 202 39 minecraft:calcite
execute if score #zs room matches 5 run fill 26 205 39 28 208 39 minecraft:calcite
execute if score #zs room matches 5 run fill 26 209 39 27 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 31 209 39 33 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 23 210 39 26 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 35 207 39 39 208 39 minecraft:prismarine
execute if score #zs room matches 5 run fill 59 201 3 59 203 8 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 59 209 15 59 209 18 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 210 13 59 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 7 59 210 7 minecraft:moss_block
execute if score #zs room matches 5 run fill 42 207 0 47 209 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 47 209 0 50 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 57 209 0 58 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 206 24 59 207 26 minecraft:diorite
execute if score #zs room matches 5 run fill 59 209 31 59 209 34 minecraft:prismarine
execute if score #zs room matches 5 run fill 59 210 34 59 210 38 minecraft:calcite
execute if score #zs room matches 5 run fill 51 206 39 51 208 39 minecraft:prismarine
execute if score #zs room matches 5 run fill 54 207 39 59 208 39 minecraft:prismarine
execute if score #zs room matches 5 run fill 57 209 39 59 210 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 53 204 39 58 205 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 42 201 39 47 201 39 minecraft:calcite
execute if score #zs room matches 5 run fill 42 210 39 47 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 39 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 1 58 210 19 minecraft:air
execute if score #zs room matches 6 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 20 58 210 38 minecraft:air
execute if score #zs room matches 6 run fill 33 201 1 42 201 4 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 5 42 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 7 40 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 10 28 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 11 21 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 11 28 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 14 25 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 17 32 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 18 32 201 23 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 18 58 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 19 27 201 22 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 19 57 201 19 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 20 26 201 20 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 20 58 201 23 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 22 28 201 23 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 22 49 201 23 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 23 31 201 23 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 24 30 201 24 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 24 47 201 24 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 24 49 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 25 44 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 26 43 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 27 52 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 28 52 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 30 44 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 30 51 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 44 201 31 48 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 32 48 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 37 51 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 12 28 201 12 minecraft:calcite
execute if score #zs room matches 6 run fill 28 202 12 28 202 12 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 36 49 201 36 minecraft:calcite
execute if score #zs room matches 6 run fill 49 202 36 49 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 36 51 201 36 minecraft:calcite
execute if score #zs room matches 6 run fill 51 202 36 51 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 11 25 201 11 minecraft:dirt
execute if score #zs room matches 6 run fill 22 202 11 25 202 11 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 12 27 201 12 minecraft:dirt
execute if score #zs room matches 6 run fill 24 202 12 27 202 12 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 13 25 201 13 minecraft:dirt
execute if score #zs room matches 6 run fill 24 202 13 25 202 13 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 18 31 201 22 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 18 31 202 22 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 19 30 201 21 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 19 30 202 21 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 19 58 201 19 minecraft:dirt
execute if score #zs room matches 6 run fill 58 202 19 58 202 19 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 22 30 201 22 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 22 30 202 22 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 24 48 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 48 202 24 48 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 25 47 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 45 202 25 47 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill 44 201 26 44 201 29 minecraft:dirt
execute if score #zs room matches 6 run fill 44 202 26 44 202 29 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 27 49 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 49 202 27 49 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 28 50 201 29 minecraft:dirt
execute if score #zs room matches 6 run fill 50 202 28 50 202 29 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 36 50 201 36 minecraft:dirt
execute if score #zs room matches 6 run fill 50 202 36 50 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 13 29 202 13 minecraft:calcite
execute if score #zs room matches 6 run fill 27 203 13 29 203 13 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 14 26 202 17 minecraft:calcite
execute if score #zs room matches 6 run fill 26 203 14 26 203 17 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 14 30 202 15 minecraft:calcite
execute if score #zs room matches 6 run fill 30 203 14 30 203 15 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 16 29 202 18 minecraft:calcite
execute if score #zs room matches 6 run fill 27 203 16 29 203 18 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 13 26 202 13 minecraft:diorite
execute if score #zs room matches 6 run fill 26 203 13 26 203 13 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 13 30 202 13 minecraft:diorite
execute if score #zs room matches 6 run fill 30 203 13 30 203 13 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 14 29 202 15 minecraft:diorite
execute if score #zs room matches 6 run fill 27 203 14 29 203 15 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 16 30 202 18 minecraft:diorite
execute if score #zs room matches 6 run fill 30 203 16 30 203 18 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 18 26 202 18 minecraft:diorite
execute if score #zs room matches 6 run fill 26 203 18 26 203 18 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 35 49 202 35 minecraft:diorite
execute if score #zs room matches 6 run fill 49 203 35 49 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 35 51 202 35 minecraft:diorite
execute if score #zs room matches 6 run fill 51 203 35 51 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 35 50 202 35 minecraft:dirt
execute if score #zs room matches 6 run fill 50 203 35 50 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 31 56 203 31 minecraft:calcite
execute if score #zs room matches 6 run fill 49 204 31 56 204 31 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 32 53 203 33 minecraft:calcite
execute if score #zs room matches 6 run fill 49 204 32 53 204 33 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 32 56 203 34 minecraft:diorite
execute if score #zs room matches 6 run fill 54 204 32 56 204 34 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 34 53 203 34 minecraft:diorite
execute if score #zs room matches 6 run fill 49 204 34 53 204 34 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 9 50 207 10 minecraft:calcite
execute if score #zs room matches 6 run fill 49 208 9 50 208 10 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 12 23 207 17 minecraft:calcite
execute if score #zs room matches 6 run fill 21 208 12 23 208 17 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 3 32 207 4 minecraft:diorite
execute if score #zs room matches 6 run fill 31 208 3 32 208 4 minecraft:podzol
execute if score #zs room matches 6 run fill 43 199 5 44 199 14 minecraft:clay
execute if score #zs room matches 6 run fill 43 200 5 44 200 14 minecraft:water
execute if score #zs room matches 6 run fill 45 199 6 46 199 13 minecraft:clay
execute if score #zs room matches 6 run fill 45 200 6 46 200 13 minecraft:water
execute if score #zs room matches 6 run fill 34 199 7 35 199 10 minecraft:clay
execute if score #zs room matches 6 run fill 34 200 7 35 200 10 minecraft:water
execute if score #zs room matches 6 run fill 41 199 7 42 199 14 minecraft:clay
execute if score #zs room matches 6 run fill 41 200 7 42 200 14 minecraft:water
execute if score #zs room matches 6 run fill 36 199 8 40 199 14 minecraft:clay
execute if score #zs room matches 6 run fill 36 200 8 40 200 14 minecraft:water
execute if score #zs room matches 6 run fill 33 199 9 33 199 10 minecraft:clay
execute if score #zs room matches 6 run fill 33 200 9 33 200 10 minecraft:water
execute if score #zs room matches 6 run fill 32 199 10 32 199 11 minecraft:clay
execute if score #zs room matches 6 run fill 32 200 10 32 200 11 minecraft:water
execute if score #zs room matches 6 run fill 29 199 11 31 199 12 minecraft:clay
execute if score #zs room matches 6 run fill 29 200 11 31 200 12 minecraft:water
execute if score #zs room matches 6 run fill 57 199 13 58 199 14 minecraft:clay
execute if score #zs room matches 6 run fill 57 200 13 58 200 14 minecraft:water
execute if score #zs room matches 6 run fill 45 199 14 45 199 14 minecraft:clay
execute if score #zs room matches 6 run fill 45 200 14 45 200 14 minecraft:water
execute if score #zs room matches 6 run fill 54 199 14 56 199 15 minecraft:clay
execute if score #zs room matches 6 run fill 54 200 14 56 200 15 minecraft:water
execute if score #zs room matches 6 run fill 36 199 15 39 199 15 minecraft:clay
execute if score #zs room matches 6 run fill 36 200 15 39 200 15 minecraft:water
execute if score #zs room matches 6 run fill 53 199 15 53 199 16 minecraft:clay
execute if score #zs room matches 6 run fill 53 200 15 53 200 16 minecraft:water
execute if score #zs room matches 6 run fill 48 199 16 52 199 17 minecraft:clay
execute if score #zs room matches 6 run fill 48 200 16 52 200 17 minecraft:water
execute if score #zs room matches 6 run fill 34 199 24 35 199 32 minecraft:clay
execute if score #zs room matches 6 run fill 34 200 24 35 200 32 minecraft:water
execute if score #zs room matches 6 run fill 36 199 25 39 199 33 minecraft:clay
execute if score #zs room matches 6 run fill 36 200 25 39 200 33 minecraft:water
execute if score #zs room matches 6 run fill 33 199 26 33 199 30 minecraft:clay
execute if score #zs room matches 6 run fill 33 200 26 33 200 30 minecraft:water
execute if score #zs room matches 6 run fill 32 199 27 32 199 29 minecraft:clay
execute if score #zs room matches 6 run fill 32 200 27 32 200 29 minecraft:water
execute if score #zs room matches 6 run fill 35 199 33 35 199 33 minecraft:clay
execute if score #zs room matches 6 run fill 35 200 33 35 200 33 minecraft:water
execute if score #zs room matches 6 run fill 45 199 33 46 199 33 minecraft:clay
execute if score #zs room matches 6 run fill 45 200 33 46 200 33 minecraft:water
execute if score #zs room matches 6 run fill 44 199 34 45 199 35 minecraft:clay
execute if score #zs room matches 6 run fill 44 200 34 45 200 35 minecraft:water
execute if score #zs room matches 6 run fill 45 199 36 46 199 38 minecraft:clay
execute if score #zs room matches 6 run fill 45 200 36 46 200 38 minecraft:water
execute if score #zs room matches 6 run fill 43 200 4 44 200 4 minecraft:sand
execute if score #zs room matches 6 run fill 33 200 6 33 200 7 minecraft:sand
execute if score #zs room matches 6 run fill 47 200 7 47 200 14 minecraft:sand
execute if score #zs room matches 6 run fill 34 200 11 35 200 11 minecraft:sand
execute if score #zs room matches 6 run fill 35 200 12 35 200 16 minecraft:sand
execute if score #zs room matches 6 run fill 46 200 14 46 200 15 minecraft:sand
execute if score #zs room matches 6 run fill 40 200 15 45 200 15 minecraft:sand
execute if score #zs room matches 6 run fill 33 200 24 33 200 25 minecraft:sand
execute if score #zs room matches 6 run fill 32 200 25 32 200 26 minecraft:sand
execute if score #zs room matches 6 run fill 40 200 25 40 200 34 minecraft:sand
execute if score #zs room matches 6 run fill 31 200 27 31 200 27 minecraft:sand
execute if score #zs room matches 6 run fill 33 200 31 33 200 33 minecraft:sand
execute if score #zs room matches 6 run fill 34 200 33 34 200 34 minecraft:sand
execute if score #zs room matches 6 run fill 35 200 34 39 200 34 minecraft:sand
execute if score #zs room matches 6 run setblock 34 200 8 minecraft:seagrass
execute if score #zs room matches 6 run setblock 35 200 8 minecraft:seagrass
execute if score #zs room matches 6 run setblock 35 200 10 minecraft:seagrass
execute if score #zs room matches 6 run setblock 36 200 14 minecraft:seagrass
execute if score #zs room matches 6 run setblock 37 200 8 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 37 200 12 minecraft:seagrass
execute if score #zs room matches 6 run setblock 37 200 14 minecraft:seagrass
execute if score #zs room matches 6 run setblock 37 200 15 minecraft:seagrass
execute if score #zs room matches 6 run setblock 37 200 32 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock 38 200 12 minecraft:seagrass
execute if score #zs room matches 6 run setblock 38 200 13 minecraft:seagrass
execute if score #zs room matches 6 run setblock 38 200 33 minecraft:seagrass
execute if score #zs room matches 6 run setblock 39 200 12 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock 39 200 25 minecraft:seagrass
execute if score #zs room matches 6 run setblock 39 200 26 minecraft:seagrass
execute if score #zs room matches 6 run setblock 39 200 27 minecraft:seagrass
execute if score #zs room matches 6 run setblock 39 200 30 minecraft:seagrass
execute if score #zs room matches 6 run setblock 41 200 9 minecraft:seagrass
execute if score #zs room matches 6 run setblock 42 200 11 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock 42 200 13 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock 43 200 9 minecraft:seagrass
execute if score #zs room matches 6 run setblock 43 200 11 minecraft:seagrass
execute if score #zs room matches 6 run setblock 44 200 12 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock 44 200 34 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 45 200 7 minecraft:seagrass
execute if score #zs room matches 6 run setblock 45 200 36 minecraft:seagrass
execute if score #zs room matches 6 run setblock 46 200 6 minecraft:seagrass
execute if score #zs room matches 6 run setblock 49 200 17 minecraft:seagrass
execute if score #zs room matches 6 run setblock 54 200 15 minecraft:seagrass
execute if score #zs room matches 6 run setblock 55 200 14 minecraft:seagrass
execute if score #zs room matches 6 run setblock 56 200 15 minecraft:seagrass
execute if score #zs room matches 7 positioned 29 204 16 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned 53 201 20 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 23 201 9 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 26 204 14 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 7 positioned 27 201 29 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 55 201 7 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 25 203 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 32 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 54 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 56 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 51 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 44 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 32 202 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 33 201 32 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 34 202 2 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 41 201 37 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 53 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 55 201 37 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 25 201 20 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 53 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 51 205 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 25 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 38 202 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 56 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 40 202 6 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 55 205 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 58 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 26 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 51 203 36 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 39 201 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 25 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 28 203 19 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 26 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 55 205 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 57 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 26 201 28 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 36 202 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 46 201 17 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 53 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 21 201 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 run setblock 21 209 12 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 21 209 14 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 21 209 15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 21 209 17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 22 209 14 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 22 209 16 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 22 209 17 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 23 209 13 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 23 209 16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 23 209 17 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 31 209 3 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 31 209 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 32 209 3 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 49 209 9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 49 209 10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned 24 201 33 run function rlk:room/prop/fo_tree
return 8
