# 구역 건설 (normal18_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 20 38 208 38 minecraft:air
execute if score #zs room matches 3 run fill 20 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 5 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 46 200 6 48 200 7 minecraft:moss_block
execute if score #zs room matches 5 run fill 30 200 14 31 200 15 minecraft:moss_block
execute if score #zs room matches 5 run fill 44 200 8 45 200 9 minecraft:gravel
execute if score #zs room matches 5 run fill 2 200 36 4 200 38 minecraft:gravel
execute if score #zs room matches 5 run fill 26 200 10 29 200 13 minecraft:gravel
execute if score #zs room matches 5 run fill 0 210 35 0 210 35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 30 0 210 32 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 25 0 210 29 minecraft:calcite
execute if score #zs room matches 5 run fill 0 207 35 0 209 37 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 8 209 20 9 210 20 minecraft:prismarine
execute if score #zs room matches 5 run fill 14 209 20 19 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 202 20 0 205 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 16 205 39 18 206 39 minecraft:diorite
execute if score #zs room matches 5 run fill 0 203 39 3 206 39 minecraft:prismarine
execute if score #zs room matches 5 run fill 14 202 39 15 203 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 1 206 39 6 207 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 3 205 39 6 205 39 minecraft:diorite
execute if score #zs room matches 5 run fill 8 201 39 13 201 39 minecraft:prismarine
execute if score #zs room matches 5 run fill 20 208 8 20 210 9 minecraft:prismarine
execute if score #zs room matches 5 run fill 20 205 11 20 208 12 minecraft:diorite
execute if score #zs room matches 5 run fill 20 209 4 20 210 4 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 207 16 20 210 17 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 209 6 20 210 11 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 34 204 0 37 204 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 209 0 22 209 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 30 206 0 30 207 0 minecraft:prismarine
execute if score #zs room matches 5 run fill 25 207 0 28 209 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 202 23 39 205 23 minecraft:calcite
execute if score #zs room matches 5 run fill 39 209 35 39 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 204 34 39 204 36 minecraft:diorite
execute if score #zs room matches 5 run fill 39 201 33 39 203 33 minecraft:diorite
execute if score #zs room matches 5 run fill 39 203 34 39 204 39 minecraft:calcite
execute if score #zs room matches 5 run fill 39 208 35 39 209 35 minecraft:calcite
execute if score #zs room matches 5 run fill 29 208 39 34 210 39 minecraft:prismarine
execute if score #zs room matches 5 run fill 27 206 39 27 206 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 26 210 39 26 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 22 209 39 24 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 208 39 20 208 39 minecraft:calcite
execute if score #zs room matches 5 run fill 59 207 1 59 207 4 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 209 0 59 210 1 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 210 13 59 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 207 2 59 207 3 minecraft:calcite
execute if score #zs room matches 5 run fill 59 209 5 59 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 0 59 210 3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 43 201 0 48 204 0 minecraft:calcite
execute if score #zs room matches 5 run fill 45 204 0 46 204 0 minecraft:calcite
execute if score #zs room matches 5 run fill 45 209 0 50 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 50 203 19 53 204 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 47 206 19 52 207 19 minecraft:calcite
execute if score #zs room matches 5 run fill 41 210 19 44 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 38 minecraft:air
execute if score #zs room matches 6 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 6 run fill 38 201 1 42 201 3 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 4 42 201 4 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 11 37 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 12 39 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 13 22 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 13 35 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 13 39 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 14 24 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 14 40 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 15 25 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 15 34 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 16 33 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 17 27 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 17 33 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 18 29 201 19 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 18 38 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 19 37 201 19 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 20 23 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 20 27 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 21 10 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 22 5 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 22 11 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 23 4 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 24 26 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 27 3 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 28 9 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 28 24 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 29 6 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 29 9 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 33 31 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 33 32 201 33 minecraft:diorite
execute if score #zs room matches 6 run fill 32 202 33 32 202 33 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 35 32 201 35 minecraft:diorite
execute if score #zs room matches 6 run fill 32 202 35 32 202 35 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 13 38 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 13 38 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 15 35 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 15 35 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 16 24 201 23 minecraft:dirt
execute if score #zs room matches 6 run fill 24 202 16 24 202 23 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 16 34 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 16 34 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 18 23 201 19 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 18 23 202 19 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 19 27 201 19 minecraft:dirt
execute if score #zs room matches 6 run fill 25 202 19 27 202 19 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 20 26 201 23 minecraft:dirt
execute if score #zs room matches 6 run fill 25 202 20 26 202 23 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 34 32 201 34 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 34 32 202 34 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 31 38 202 33 minecraft:calcite
execute if score #zs room matches 6 run fill 33 203 31 38 203 33 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 34 35 202 35 minecraft:calcite
execute if score #zs room matches 6 run fill 33 203 34 35 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 34 38 202 35 minecraft:diorite
execute if score #zs room matches 6 run fill 36 203 34 38 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 11 43 205 12 minecraft:diorite
execute if score #zs room matches 6 run fill 42 206 11 43 206 12 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 14 23 207 17 minecraft:calcite
execute if score #zs room matches 6 run fill 21 208 14 23 208 17 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 29 8 207 29 minecraft:calcite
execute if score #zs room matches 6 run fill 7 208 29 8 208 29 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 30 8 207 30 minecraft:diorite
execute if score #zs room matches 6 run fill 6 208 30 8 208 30 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 31 7 207 31 minecraft:diorite
execute if score #zs room matches 6 run fill 6 208 31 7 208 31 minecraft:podzol
execute if score #zs room matches 6 run fill 44 186 2 49 199 7 minecraft:stone
execute if score #zs room matches 7 run fill 19 186 30 26 199 39 minecraft:stone
execute if score #zs room matches 8 run fill 45 186 3 48 186 6 minecraft:clay
execute if score #zs room matches 8 run fill 45 187 3 48 188 6 minecraft:water
execute if score #zs room matches 8 run fill 45 189 3 48 201 6 minecraft:air
execute if score #zs room matches 8 run fill 20 186 31 25 186 38 minecraft:clay
execute if score #zs room matches 8 run fill 20 187 31 25 188 38 minecraft:water
execute if score #zs room matches 8 run fill 20 189 31 25 201 38 minecraft:air
execute if score #zs room matches 8 run fill 51 199 3 52 199 7 minecraft:clay
execute if score #zs room matches 8 run fill 51 200 3 52 200 7 minecraft:water
execute if score #zs room matches 8 run fill 36 199 4 37 199 6 minecraft:clay
execute if score #zs room matches 8 run fill 36 200 4 37 200 6 minecraft:water
execute if score #zs room matches 8 run fill 53 199 4 53 199 6 minecraft:clay
execute if score #zs room matches 8 run fill 53 200 4 53 200 6 minecraft:water
execute if score #zs room matches 8 run fill 24 199 7 25 199 9 minecraft:clay
execute if score #zs room matches 8 run fill 24 200 7 25 200 9 minecraft:water
execute if score #zs room matches 8 run fill 35 199 7 36 199 10 minecraft:clay
execute if score #zs room matches 8 run fill 35 200 7 36 200 10 minecraft:water
execute if score #zs room matches 8 run fill 26 199 15 31 199 16 minecraft:clay
execute if score #zs room matches 8 run fill 26 200 15 31 200 16 minecraft:water
execute if score #zs room matches 8 run fill 41 199 15 53 199 18 minecraft:clay
execute if score #zs room matches 8 run fill 41 200 15 53 200 18 minecraft:water
execute if score #zs room matches 8 run fill 54 199 16 54 199 18 minecraft:clay
execute if score #zs room matches 8 run fill 54 200 16 54 200 18 minecraft:water
execute if score #zs room matches 8 run fill 28 199 17 32 199 17 minecraft:clay
execute if score #zs room matches 8 run fill 28 200 17 32 200 17 minecraft:water
execute if score #zs room matches 8 run fill 40 199 17 40 199 18 minecraft:clay
execute if score #zs room matches 8 run fill 40 200 17 40 200 18 minecraft:water
execute if score #zs room matches 8 run fill 30 199 18 32 199 19 minecraft:clay
execute if score #zs room matches 8 run fill 30 200 18 32 200 19 minecraft:water
execute if score #zs room matches 8 run fill 33 199 19 33 199 19 minecraft:clay
execute if score #zs room matches 8 run fill 33 200 19 33 200 19 minecraft:water
execute if score #zs room matches 8 run fill 33 199 22 35 199 26 minecraft:clay
execute if score #zs room matches 8 run fill 33 200 22 35 200 26 minecraft:water
execute if score #zs room matches 8 run fill 32 199 23 32 199 25 minecraft:clay
execute if score #zs room matches 8 run fill 32 200 23 32 200 25 minecraft:water
execute if score #zs room matches 8 run fill 36 199 23 36 199 25 minecraft:clay
execute if score #zs room matches 8 run fill 36 200 23 36 200 25 minecraft:water
execute if score #zs room matches 8 run fill 16 199 25 19 199 28 minecraft:clay
execute if score #zs room matches 8 run fill 16 200 25 19 200 28 minecraft:water
execute if score #zs room matches 8 run fill 12 199 26 15 199 27 minecraft:clay
execute if score #zs room matches 8 run fill 12 200 26 15 200 27 minecraft:water
execute if score #zs room matches 8 run fill 15 199 28 15 199 35 minecraft:clay
execute if score #zs room matches 8 run fill 15 200 28 15 200 35 minecraft:water
execute if score #zs room matches 8 run fill 16 199 29 17 199 36 minecraft:clay
execute if score #zs room matches 8 run fill 16 200 29 17 200 36 minecraft:water
execute if score #zs room matches 8 run fill 51 200 2 51 200 2 minecraft:sand
execute if score #zs room matches 8 run fill 53 200 2 53 200 2 minecraft:sand
execute if score #zs room matches 8 run fill 54 200 3 54 200 3 minecraft:sand
execute if score #zs room matches 8 run fill 24 200 6 25 200 6 minecraft:sand
execute if score #zs room matches 8 run fill 54 200 6 54 200 7 minecraft:sand
execute if score #zs room matches 8 run fill 23 200 8 23 200 8 minecraft:sand
execute if score #zs room matches 8 run fill 53 200 8 53 200 8 minecraft:sand
execute if score #zs room matches 8 run fill 25 200 10 25 200 10 minecraft:sand
execute if score #zs room matches 8 run fill 25 200 14 25 200 14 minecraft:sand
execute if score #zs room matches 8 run fill 41 200 14 54 200 14 minecraft:sand
execute if score #zs room matches 8 run fill 54 200 15 55 200 15 minecraft:sand
execute if score #zs room matches 8 run fill 55 200 16 55 200 18 minecraft:sand
execute if score #zs room matches 8 run fill 34 200 19 34 200 21 minecraft:sand
execute if score #zs room matches 8 run fill 39 200 19 39 200 19 minecraft:sand
execute if score #zs room matches 8 run fill 29 200 20 33 200 20 minecraft:sand
execute if score #zs room matches 8 run fill 32 200 21 33 200 21 minecraft:sand
execute if score #zs room matches 8 run fill 36 200 21 36 200 22 minecraft:sand
execute if score #zs room matches 8 run fill 32 200 22 32 200 22 minecraft:sand
execute if score #zs room matches 8 run fill 37 200 22 37 200 22 minecraft:sand
execute if score #zs room matches 8 run fill 31 200 23 31 200 24 minecraft:sand
execute if score #zs room matches 8 run fill 15 200 24 19 200 24 minecraft:sand
execute if score #zs room matches 8 run fill 37 200 24 37 200 26 minecraft:sand
execute if score #zs room matches 8 run fill 14 200 25 15 200 25 minecraft:sand
execute if score #zs room matches 8 run fill 31 200 26 31 200 26 minecraft:sand
execute if score #zs room matches 8 run fill 32 200 27 35 200 27 minecraft:sand
execute if score #zs room matches 8 run fill 14 200 28 14 200 36 minecraft:sand
execute if score #zs room matches 8 run fill 20 200 28 20 200 28 minecraft:sand
execute if score #zs room matches 8 run fill 15 200 36 15 200 37 minecraft:sand
execute if score #zs room matches 8 run fill 16 200 37 17 200 37 minecraft:sand
execute if score #zs room matches 8 run setblock 16 200 33 minecraft:seagrass
execute if score #zs room matches 8 run setblock 17 200 27 minecraft:seagrass
execute if score #zs room matches 8 run setblock 17 200 33 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 8 run setblock 18 200 25 minecraft:seagrass
execute if score #zs room matches 8 run setblock 18 200 27 minecraft:seagrass
execute if score #zs room matches 8 run setblock 24 200 7 minecraft:seagrass
execute if score #zs room matches 8 run setblock 24 200 8 minecraft:seagrass
execute if score #zs room matches 8 run setblock 25 200 9 minecraft:seagrass
execute if score #zs room matches 8 run setblock 28 200 17 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 8 run setblock 31 200 17 minecraft:seagrass
execute if score #zs room matches 8 run setblock 31 200 19 minecraft:seagrass
execute if score #zs room matches 8 run setblock 32 200 24 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 8 run setblock 33 200 24 minecraft:seagrass
execute if score #zs room matches 8 run setblock 35 200 7 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 8 run setblock 35 200 23 minecraft:seagrass
execute if score #zs room matches 8 run setblock 35 200 24 minecraft:seagrass
execute if score #zs room matches 8 run setblock 35 200 25 minecraft:seagrass
execute if score #zs room matches 8 run setblock 36 200 6 minecraft:seagrass
execute if score #zs room matches 8 run setblock 36 200 8 minecraft:seagrass
execute if score #zs room matches 8 run setblock 36 200 25 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 8 run setblock 42 200 18 minecraft:seagrass
execute if score #zs room matches 8 run setblock 44 200 16 minecraft:seagrass
execute if score #zs room matches 8 run setblock 44 200 18 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 8 run setblock 46 200 15 minecraft:seagrass
execute if score #zs room matches 8 run setblock 47 200 17 minecraft:seagrass
execute if score #zs room matches 8 run setblock 50 200 17 minecraft:seagrass
execute if score #zs room matches 8 run setblock 51 200 5 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 8 run setblock 52 200 3 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 8 run setblock 52 200 6 minecraft:seagrass
execute if score #zs room matches 8 run setblock 52 200 16 minecraft:seagrass
execute if score #zs room matches 8 run setblock 52 200 17 minecraft:seagrass
execute if score #zs room matches 8 run setblock 53 200 5 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 8 run setblock 53 200 16 minecraft:seagrass
execute if score #zs room matches 8 run setblock 54 200 16 minecraft:seagrass
execute if score #zs room matches 8 run setblock 54 200 17 minecraft:seagrass
execute if score #zs room matches 8 run setblock 54 200 18 minecraft:seagrass
execute if score #zs room matches 9 positioned 6 202 21 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 9 positioned 7 202 24 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned 38 201 21 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 58 201 8 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned 42 201 8 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned 30 201 29 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned 8 201 38 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 9 positioned 3 201 38 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned 13 201 21 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned 52 201 10 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned 26 201 29 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 47 201 9 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned 34 201 36 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned 1 201 24 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 33 202 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 24 202 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 21 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 16 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 35 202 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 42 201 14 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 22 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 46 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 52 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 46 201 10 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 25 201 35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 28 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 22 202 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 21 202 21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 41 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 32 201 21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 25 203 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 37 201 20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 47 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 41 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 30 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 21 201 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 54 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 7 202 24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 48 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 27 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 37 201 26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 36 204 35 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 53 201 13 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 19 201 38 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 23 203 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 49 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 13 201 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 24 201 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 run setblock 6 209 31 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 7 209 29 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 7 209 31 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 8 209 29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 8 209 30 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 21 209 14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 21 209 16 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 21 209 17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 22 209 14 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 22 209 15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 22 209 16 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 22 209 17 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 23 209 16 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 23 209 17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 42 207 11 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 42 207 12 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 43 207 11 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 positioned 6 201 35 run function rlk:room/prop/fo_tree
execute if score #zs room matches 10 positioned 12 201 33 run function rlk:room/prop/fo_tree
return 10
