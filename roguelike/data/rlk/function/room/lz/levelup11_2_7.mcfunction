# 구역 건설 (levelup11_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 40 19 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 59 18 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 40 18 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 40 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 1 38 208 19 minecraft:air
execute if score #zs room matches 4 run fill 21 209 1 38 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 20 38 208 38 minecraft:air
execute if score #zs room matches 5 run fill 20 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 2 200 47 3 200 49 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 1 200 21 2 200 24 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 200 30 21 200 32 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 35 200 19 36 200 21 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 22 200 29 25 200 30 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 0 206 39 0 206 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 208 23 0 210 24 minecraft:prismarine
execute if score #zs room matches 5 run fill 0 209 24 0 210 26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 22 0 210 27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 208 20 2 210 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 7 209 20 10 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 16 201 20 16 201 20 minecraft:diorite
execute if score #zs room matches 5 run fill 0 204 45 0 207 48 minecraft:calcite
execute if score #zs room matches 5 run fill 0 210 53 0 210 54 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 47 0 210 50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 43 0 210 44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 203 58 19 205 59 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 19 210 47 19 210 50 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 208 56 19 209 57 minecraft:prismarine
execute if score #zs room matches 5 run fill 19 209 50 19 210 55 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 202 42 19 203 46 minecraft:calcite
execute if score #zs room matches 5 run fill 11 209 59 15 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 6 201 59 9 203 59 minecraft:calcite
execute if score #zs room matches 5 run fill 15 209 59 17 210 59 minecraft:calcite
execute if score #zs room matches 5 run fill 20 202 3 20 202 5 minecraft:calcite
execute if score #zs room matches 5 run fill 20 201 2 20 201 5 minecraft:calcite
execute if score #zs room matches 5 run fill 20 202 7 20 204 12 minecraft:calcite
execute if score #zs room matches 5 run fill 20 210 3 20 210 6 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 206 3 20 209 7 minecraft:calcite
execute if score #zs room matches 5 run fill 39 208 10 39 210 14 minecraft:calcite
execute if score #zs room matches 5 run fill 39 203 9 39 205 9 minecraft:calcite
execute if score #zs room matches 5 run fill 39 210 0 39 210 4 minecraft:prismarine
execute if score #zs room matches 5 run fill 30 210 0 32 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 205 0 25 208 0 minecraft:prismarine
execute if score #zs room matches 5 run fill 36 202 0 37 205 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 34 206 0 38 207 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 30 203 0 35 205 0 minecraft:prismarine
execute if score #zs room matches 5 run fill 39 210 33 39 210 34 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 27 39 210 27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 31 39 210 33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 26 39 210 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 37 210 39 39 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 26 209 39 26 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 28 206 39 31 208 39 minecraft:diorite
execute if score #zs room matches 6 run fill 26 210 39 31 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 21 19 210 39 minecraft:air
execute if score #zs room matches 6 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 40 18 210 58 minecraft:air
execute if score #zs room matches 6 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 1 38 210 19 minecraft:air
execute if score #zs room matches 6 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 20 38 210 38 minecraft:air
execute if score #zs room matches 6 run fill 25 201 1 26 201 2 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 2 27 201 4 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 3 26 201 3 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 6 26 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 7 25 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 8 24 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 9 22 201 9 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 20 32 201 24 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 21 27 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 22 26 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 22 36 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 25 29 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 25 32 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 26 28 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 27 31 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 28 5 201 34 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 28 30 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 29 4 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 29 35 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 30 2 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 30 34 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 31 1 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 34 23 201 34 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 35 9 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 35 14 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 35 20 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 35 24 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 36 2 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 36 9 201 36 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 36 13 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 36 24 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 37 4 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 37 8 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 37 12 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 38 5 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 38 9 201 42 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 39 8 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 40 18 201 40 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 41 14 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 41 18 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 42 11 201 43 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 1 24 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 1 24 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 3 25 201 3 minecraft:dirt
execute if score #zs room matches 6 run fill 25 202 3 25 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 6 23 201 6 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 6 23 202 6 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 7 21 201 7 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 7 21 202 7 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 31 2 201 35 minecraft:dirt
execute if score #zs room matches 6 run fill 2 202 31 2 202 35 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 32 4 201 34 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 32 4 202 34 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 33 1 201 33 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 33 1 202 33 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 35 3 201 36 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 35 3 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 35 5 201 37 minecraft:dirt
execute if score #zs room matches 6 run fill 5 202 35 5 202 37 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 35 18 201 35 minecraft:dirt
execute if score #zs room matches 6 run fill 15 202 35 18 202 35 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 35 21 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 35 21 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 36 4 201 36 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 36 4 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 36 7 201 36 minecraft:dirt
execute if score #zs room matches 6 run fill 6 202 36 7 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 36 14 201 39 minecraft:dirt
execute if score #zs room matches 6 run fill 14 202 36 14 202 39 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 36 20 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 18 202 36 20 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 36 23 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 22 202 36 23 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 39 19 201 39 minecraft:dirt
execute if score #zs room matches 6 run fill 15 202 39 19 202 39 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 32 3 202 34 minecraft:dirt
execute if score #zs room matches 6 run fill 3 203 32 3 203 34 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 35 4 202 35 minecraft:dirt
execute if score #zs room matches 6 run fill 4 203 35 4 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 36 17 202 38 minecraft:dirt
execute if score #zs room matches 6 run fill 15 203 36 17 203 38 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 1 38 206 3 minecraft:calcite
execute if score #zs room matches 6 run fill 33 207 1 38 207 3 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 4 26 206 5 minecraft:diorite
execute if score #zs room matches 6 run fill 25 207 4 26 207 5 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 26 29 207 27 minecraft:calcite
execute if score #zs room matches 6 run fill 29 208 26 29 208 27 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 30 4 207 31 minecraft:calcite
execute if score #zs room matches 6 run fill 3 208 30 4 208 31 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 34 1 207 37 minecraft:calcite
execute if score #zs room matches 6 run fill 1 208 34 1 208 37 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 54 11 207 55 minecraft:calcite
execute if score #zs room matches 7 run fill 10 208 54 11 208 55 minecraft:podzol
execute if score #zs room matches 7 run fill 9 201 55 9 207 56 minecraft:calcite
execute if score #zs room matches 7 run fill 9 208 55 9 208 56 minecraft:podzol
execute if score #zs room matches 7 run fill 10 201 56 10 207 56 minecraft:calcite
execute if score #zs room matches 7 run fill 10 208 56 10 208 56 minecraft:podzol
execute if score #zs room matches 7 run fill 30 201 25 31 207 26 minecraft:diorite
execute if score #zs room matches 7 run fill 30 208 25 31 208 26 minecraft:podzol
execute if score #zs room matches 7 run fill 30 201 27 30 207 27 minecraft:diorite
execute if score #zs room matches 7 run fill 30 208 27 30 208 27 minecraft:podzol
execute if score #zs room matches 7 run fill 20 186 11 27 199 16 minecraft:stone
execute if score #zs room matches 7 run fill 29 186 11 39 199 16 minecraft:stone
execute if score #zs room matches 8 run fill 34 186 15 39 199 20 minecraft:stone
execute if score #zs room matches 8 run fill 21 186 12 26 186 15 minecraft:clay
execute if score #zs room matches 8 run fill 21 187 12 26 188 15 minecraft:water
execute if score #zs room matches 8 run fill 21 189 12 26 201 15 minecraft:air
execute if score #zs room matches 9 run fill 30 186 12 38 186 15 minecraft:clay
execute if score #zs room matches 9 run fill 30 187 12 38 188 15 minecraft:water
execute if score #zs room matches 9 run fill 30 189 12 38 201 15 minecraft:air
execute if score #zs room matches 9 run fill 35 186 16 38 186 19 minecraft:clay
execute if score #zs room matches 9 run fill 35 187 16 38 188 19 minecraft:water
execute if score #zs room matches 9 run fill 35 189 16 38 201 19 minecraft:air
execute if score #zs room matches 9 run fill 37 199 6 38 199 7 minecraft:clay
execute if score #zs room matches 9 run fill 37 200 6 38 200 7 minecraft:water
execute if score #zs room matches 9 run fill 29 199 7 36 199 8 minecraft:clay
execute if score #zs room matches 9 run fill 29 200 7 36 200 8 minecraft:water
execute if score #zs room matches 9 run fill 25 199 8 28 199 9 minecraft:clay
execute if score #zs room matches 9 run fill 25 200 8 28 200 9 minecraft:water
execute if score #zs room matches 9 run fill 16 199 25 17 199 33 minecraft:clay
execute if score #zs room matches 9 run fill 16 200 25 17 200 33 minecraft:water
execute if score #zs room matches 9 run fill 20 199 25 22 199 33 minecraft:clay
execute if score #zs room matches 9 run fill 20 200 25 22 200 33 minecraft:water
execute if score #zs room matches 9 run fill 15 199 26 15 199 33 minecraft:clay
execute if score #zs room matches 9 run fill 15 200 26 15 200 33 minecraft:water
execute if score #zs room matches 9 run fill 18 199 26 19 199 33 minecraft:clay
execute if score #zs room matches 9 run fill 18 200 26 19 200 33 minecraft:water
execute if score #zs room matches 9 run fill 23 199 26 23 199 32 minecraft:clay
execute if score #zs room matches 9 run fill 23 200 26 23 200 32 minecraft:water
execute if score #zs room matches 9 run fill 24 199 27 25 199 29 minecraft:clay
execute if score #zs room matches 9 run fill 24 200 27 25 200 29 minecraft:water
execute if score #zs room matches 9 run fill 27 199 31 33 199 33 minecraft:clay
execute if score #zs room matches 9 run fill 27 200 31 33 200 33 minecraft:water
execute if score #zs room matches 9 run fill 29 199 34 31 199 34 minecraft:clay
execute if score #zs room matches 9 run fill 29 200 34 31 200 34 minecraft:water
execute if score #zs room matches 9 run fill 9 199 44 10 199 47 minecraft:clay
execute if score #zs room matches 9 run fill 9 200 44 10 200 47 minecraft:water
execute if score #zs room matches 9 run fill 15 199 46 18 199 56 minecraft:clay
execute if score #zs room matches 9 run fill 15 200 46 18 200 56 minecraft:water
execute if score #zs room matches 9 run fill 14 199 47 14 199 55 minecraft:clay
execute if score #zs room matches 9 run fill 14 200 47 14 200 55 minecraft:water
execute if score #zs room matches 9 run fill 8 199 48 9 199 48 minecraft:clay
execute if score #zs room matches 9 run fill 8 200 48 9 200 48 minecraft:water
execute if score #zs room matches 9 run fill 7 199 49 8 199 51 minecraft:clay
execute if score #zs room matches 9 run fill 7 200 49 8 200 51 minecraft:water
execute if score #zs room matches 9 run fill 8 199 52 9 199 52 minecraft:clay
execute if score #zs room matches 9 run fill 8 200 52 9 200 52 minecraft:water
execute if score #zs room matches 9 run fill 26 200 7 27 200 7 minecraft:sand
execute if score #zs room matches 9 run fill 17 200 24 23 200 24 minecraft:sand
execute if score #zs room matches 9 run fill 18 200 25 19 200 25 minecraft:sand
execute if score #zs room matches 9 run fill 23 200 25 24 200 25 minecraft:sand
execute if score #zs room matches 9 run fill 24 200 26 24 200 26 minecraft:sand
execute if score #zs room matches 9 run fill 24 200 30 24 200 33 minecraft:sand
execute if score #zs room matches 9 run fill 26 200 30 26 200 34 minecraft:sand
execute if score #zs room matches 9 run fill 34 200 31 34 200 32 minecraft:sand
execute if score #zs room matches 9 run fill 23 200 33 23 200 33 minecraft:sand
execute if score #zs room matches 9 run fill 28 200 34 28 200 34 minecraft:sand
execute if score #zs room matches 9 run fill 32 200 34 34 200 34 minecraft:sand
execute if score #zs room matches 9 run fill 14 200 45 18 200 45 minecraft:sand
execute if score #zs room matches 9 run fill 13 200 46 14 200 46 minecraft:sand
execute if score #zs room matches 9 run fill 13 200 47 13 200 56 minecraft:sand
execute if score #zs room matches 9 run fill 14 200 56 14 200 57 minecraft:sand
execute if score #zs room matches 9 run fill 15 200 57 18 200 57 minecraft:sand
execute if score #zs room matches 9 run setblock 7 200 50 minecraft:seagrass
execute if score #zs room matches 9 run setblock 10 200 46 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock 14 200 52 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock 15 200 26 minecraft:seagrass
execute if score #zs room matches 9 run setblock 15 200 46 minecraft:seagrass
execute if score #zs room matches 9 run setblock 15 200 49 minecraft:seagrass
execute if score #zs room matches 9 run setblock 15 200 51 minecraft:seagrass
execute if score #zs room matches 9 run setblock 15 200 53 minecraft:seagrass
execute if score #zs room matches 9 run setblock 16 200 29 minecraft:seagrass
execute if score #zs room matches 9 run setblock 16 200 30 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock 16 200 31 minecraft:seagrass
execute if score #zs room matches 9 run setblock 16 200 47 minecraft:seagrass
execute if score #zs room matches 9 run setblock 16 200 48 minecraft:seagrass
execute if score #zs room matches 9 run setblock 16 200 53 minecraft:seagrass
execute if score #zs room matches 9 run setblock 17 200 26 minecraft:seagrass
execute if score #zs room matches 9 run setblock 17 200 48 minecraft:seagrass
execute if score #zs room matches 9 run setblock 17 200 50 minecraft:seagrass
execute if score #zs room matches 9 run setblock 17 200 56 minecraft:seagrass
execute if score #zs room matches 9 run setblock 18 200 30 minecraft:seagrass
execute if score #zs room matches 9 run setblock 18 200 32 minecraft:seagrass
execute if score #zs room matches 9 run setblock 18 200 56 minecraft:seagrass
execute if score #zs room matches 9 run setblock 19 200 26 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 9 run setblock 19 200 27 minecraft:seagrass
execute if score #zs room matches 9 run setblock 19 200 28 minecraft:seagrass
execute if score #zs room matches 9 run setblock 19 200 29 minecraft:seagrass
execute if score #zs room matches 9 run setblock 20 200 30 minecraft:seagrass
execute if score #zs room matches 9 run setblock 21 200 33 minecraft:seagrass
execute if score #zs room matches 9 run setblock 22 200 28 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 9 run setblock 22 200 32 minecraft:seagrass
execute if score #zs room matches 9 run setblock 23 200 26 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 9 run setblock 25 200 9 minecraft:seagrass
execute if score #zs room matches 9 run setblock 26 200 8 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock 27 200 32 minecraft:seagrass
execute if score #zs room matches 9 run setblock 28 200 9 minecraft:seagrass
execute if score #zs room matches 9 run setblock 29 200 32 minecraft:seagrass
execute if score #zs room matches 9 run setblock 31 200 33 minecraft:seagrass
execute if score #zs room matches 9 run setblock 32 200 31 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 10 positioned 19 203 39 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 28 201 3 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 23 201 18 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned 29 201 16 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned 21 201 22 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 18 201 23 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 12 201 35 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 6 201 54 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned 13 202 41 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 7 202 37 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 1 201 28 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 10 202 39 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 19 203 36 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned 38 201 24 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 10 202 41 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 24 201 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 8 201 43 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 12 201 45 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 27 202 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 28 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 33 202 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 37 201 27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 22 201 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 4 201 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 1 201 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 27 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 38 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 25 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 16 204 36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 12 201 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 2 202 29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 14 201 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 30 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 12 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 27 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 4 201 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 38 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 2 202 29 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 19 203 39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 1 201 44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 31 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 32 201 12 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 38 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 26 202 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 14 201 21 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 34 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 36 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 6 201 58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 31 202 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 run setblock 1 209 36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 3 209 30 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 3 209 31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 9 209 55 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 9 209 56 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 10 209 55 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 11 209 54 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 11 209 55 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 25 208 5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 26 208 4 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 26 208 5 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 29 209 26 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 29 209 27 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 30 209 25 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 30 209 27 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 31 209 26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 33 208 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 33 208 2 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 35 208 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 35 208 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 36 208 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 37 208 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 37 208 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 38 208 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 38 208 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 38 208 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 positioned 4 201 43 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 11 positioned 36 201 33 run function rlk:room/prop/fo_tree_b
return 11
