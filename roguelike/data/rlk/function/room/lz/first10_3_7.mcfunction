# 구역 건설 (first10_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 59 19 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 40 19 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 40 19 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 20 38 209 20 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 21 38 208 39 minecraft:air
execute if score #zs room matches 3 run fill 20 209 21 38 209 39 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 40 38 208 58 minecraft:air
execute if score #zs room matches 5 run fill 20 209 40 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 6 200 53 10 200 55 minecraft:calcite
execute if score #zs room matches 5 run fill 12 200 21 14 200 22 minecraft:gravel
execute if score #zs room matches 5 run fill 29 200 37 31 200 38 minecraft:moss_block
execute if score #zs room matches 5 run fill 28 200 26 30 200 29 minecraft:calcite
execute if score #zs room matches 5 run fill 31 200 26 32 200 27 minecraft:calcite
execute if score #zs room matches 5 run fill 36 200 38 38 200 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 37 200 39 38 200 40 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 209 26 0 210 28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 23 0 210 26 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 209 34 0 210 34 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 4 210 20 7 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 207 20 12 207 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 13 210 20 13 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 16 210 20 18 210 20 minecraft:calcite
execute if score #zs room matches 5 run fill 19 209 20 19 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 201 20 12 201 20 minecraft:calcite
execute if score #zs room matches 5 run fill 0 208 50 0 208 51 minecraft:calcite
execute if score #zs room matches 5 run fill 0 203 50 0 205 51 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 203 51 0 204 55 minecraft:calcite
execute if score #zs room matches 5 run fill 0 209 57 0 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 4 208 59 9 209 59 minecraft:diorite
execute if score #zs room matches 5 run fill 8 210 59 13 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 16 210 59 17 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 3 210 59 5 210 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 210 37 39 210 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 207 34 39 210 38 minecraft:prismarine
execute if score #zs room matches 5 run fill 28 209 20 28 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 33 201 20 34 203 20 minecraft:prismarine
execute if score #zs room matches 5 run fill 33 207 20 37 207 20 minecraft:calcite
execute if score #zs room matches 5 run fill 39 204 52 39 206 55 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 210 57 39 210 59 minecraft:calcite
execute if score #zs room matches 5 run fill 39 210 48 39 210 50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 55 39 210 56 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 25 208 59 25 208 59 minecraft:diorite
execute if score #zs room matches 5 run fill 29 209 59 34 210 59 minecraft:calcite
execute if score #zs room matches 5 run fill 31 210 59 33 210 59 minecraft:prismarine
execute if score #zs room matches 5 run fill 27 210 59 29 210 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 24 207 59 29 209 59 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 26 204 59 26 206 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 19 210 39 minecraft:air
execute if score #zs room matches 5 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 59 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 40 19 210 58 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 21 38 210 39 minecraft:air
execute if score #zs room matches 5 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 40 38 210 58 minecraft:air
execute if score #zs room matches 5 run fill 4 201 21 6 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 21 18 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 21 23 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 25 19 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 26 20 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 26 25 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 27 24 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 30 6 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 31 3 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 31 8 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 32 1 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 32 6 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 32 9 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 33 2 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 33 8 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 33 10 201 39 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 35 11 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 37 1 201 39 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 37 9 201 40 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 39 8 201 39 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 41 31 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 42 28 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 42 33 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 43 10 201 51 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 43 27 201 48 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 43 33 201 48 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 44 11 201 50 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 44 26 201 46 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 45 12 201 49 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 47 8 201 47 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 48 4 201 49 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 48 8 201 51 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 48 32 201 48 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 49 31 201 49 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 50 6 201 50 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 51 6 201 51 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 22 4 201 22 minecraft:calcite
execute if score #zs room matches 6 run fill 4 202 22 4 202 22 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 22 6 201 22 minecraft:diorite
execute if score #zs room matches 6 run fill 6 202 22 6 202 22 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 21 20 201 21 minecraft:dirt
execute if score #zs room matches 6 run fill 19 202 21 20 202 21 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 21 22 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill 22 202 21 22 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 22 5 201 22 minecraft:dirt
execute if score #zs room matches 6 run fill 5 202 22 5 202 22 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 22 19 201 24 minecraft:dirt
execute if score #zs room matches 6 run fill 19 202 22 19 202 24 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 25 20 201 25 minecraft:dirt
execute if score #zs room matches 6 run fill 20 202 25 20 202 25 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 26 21 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 26 21 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 26 23 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill 23 202 26 23 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 32 5 201 32 minecraft:dirt
execute if score #zs room matches 6 run fill 5 202 32 5 202 32 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 33 7 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 6 202 33 7 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 34 3 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 2 202 34 3 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 34 5 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 5 202 34 5 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 34 8 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 8 202 34 8 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 35 4 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 35 4 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 36 1 201 36 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 36 1 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 36 9 201 36 minecraft:dirt
execute if score #zs room matches 6 run fill 9 202 36 9 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 43 32 201 47 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 43 32 202 47 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 23 4 202 23 minecraft:calcite
execute if score #zs room matches 6 run fill 4 203 23 4 203 23 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 23 6 202 23 minecraft:diorite
execute if score #zs room matches 6 run fill 6 203 23 6 203 23 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 21 21 202 25 minecraft:dirt
execute if score #zs room matches 6 run fill 21 203 21 21 203 25 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 22 20 202 24 minecraft:dirt
execute if score #zs room matches 6 run fill 20 203 22 20 203 24 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 23 5 202 23 minecraft:dirt
execute if score #zs room matches 6 run fill 5 203 23 5 203 23 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 24 5 203 27 minecraft:calcite
execute if score #zs room matches 6 run fill 4 204 24 5 204 27 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 24 9 203 28 minecraft:calcite
execute if score #zs room matches 6 run fill 9 204 24 9 204 28 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 26 8 203 28 minecraft:calcite
execute if score #zs room matches 6 run fill 6 204 26 8 204 28 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 24 8 203 25 minecraft:diorite
execute if score #zs room matches 6 run fill 6 204 24 8 204 25 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 28 5 203 28 minecraft:diorite
execute if score #zs room matches 6 run fill 4 204 28 5 204 28 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 30 35 205 31 minecraft:calcite
execute if score #zs room matches 6 run fill 34 206 30 35 206 31 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 49 29 206 50 minecraft:calcite
execute if score #zs room matches 6 run fill 29 207 49 29 207 50 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 50 13 206 51 minecraft:calcite
execute if score #zs room matches 6 run fill 12 207 50 13 207 51 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 50 30 206 50 minecraft:calcite
execute if score #zs room matches 6 run fill 30 207 50 30 207 50 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 52 2 206 53 minecraft:calcite
execute if score #zs room matches 6 run fill 1 207 52 2 207 53 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 54 3 206 54 minecraft:calcite
execute if score #zs room matches 6 run fill 3 207 54 3 207 54 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 49 30 206 49 minecraft:diorite
execute if score #zs room matches 6 run fill 30 207 49 30 207 49 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 52 3 206 53 minecraft:diorite
execute if score #zs room matches 6 run fill 3 207 52 3 207 53 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 54 2 206 54 minecraft:diorite
execute if score #zs room matches 6 run fill 1 207 54 2 207 54 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 29 27 207 30 minecraft:calcite
execute if score #zs room matches 6 run fill 27 208 29 27 208 30 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 30 26 207 31 minecraft:calcite
execute if score #zs room matches 6 run fill 25 208 30 26 208 31 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 32 4 207 33 minecraft:calcite
execute if score #zs room matches 6 run fill 4 208 32 4 208 33 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 33 3 207 33 minecraft:calcite
execute if score #zs room matches 6 run fill 3 208 33 3 208 33 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 33 5 207 33 minecraft:calcite
execute if score #zs room matches 6 run fill 5 208 33 5 208 33 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 48 6 207 49 minecraft:calcite
execute if score #zs room matches 6 run fill 5 208 48 6 208 49 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 29 26 207 29 minecraft:diorite
execute if score #zs room matches 6 run fill 26 208 29 26 208 29 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 34 4 207 34 minecraft:diorite
execute if score #zs room matches 6 run fill 4 208 34 4 208 34 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 58 23 207 58 minecraft:diorite
execute if score #zs room matches 6 run fill 21 208 58 23 208 58 minecraft:podzol
execute if score #zs room matches 6 run fill 10 199 28 11 199 32 minecraft:clay
execute if score #zs room matches 6 run fill 10 200 28 11 200 32 minecraft:water
execute if score #zs room matches 6 run fill 8 199 29 9 199 30 minecraft:clay
execute if score #zs room matches 6 run fill 8 200 29 9 200 30 minecraft:water
execute if score #zs room matches 6 run fill 12 199 29 12 199 32 minecraft:clay
execute if score #zs room matches 6 run fill 12 200 29 12 200 32 minecraft:water
execute if score #zs room matches 6 run fill 15 199 29 15 199 30 minecraft:clay
execute if score #zs room matches 6 run fill 15 200 29 15 200 30 minecraft:water
execute if score #zs room matches 6 run fill 19 199 29 19 199 30 minecraft:clay
execute if score #zs room matches 6 run fill 19 200 29 19 200 30 minecraft:water
execute if score #zs room matches 6 run fill 18 199 30 18 199 31 minecraft:clay
execute if score #zs room matches 6 run fill 18 200 30 18 200 31 minecraft:water
execute if score #zs room matches 6 run fill 9 199 31 9 199 31 minecraft:clay
execute if score #zs room matches 6 run fill 9 200 31 9 200 31 minecraft:water
execute if score #zs room matches 6 run fill 29 199 32 30 199 39 minecraft:clay
execute if score #zs room matches 6 run fill 29 200 32 30 200 39 minecraft:water
execute if score #zs room matches 6 run fill 11 199 33 11 199 33 minecraft:clay
execute if score #zs room matches 6 run fill 11 200 33 11 200 33 minecraft:water
execute if score #zs room matches 6 run fill 22 199 34 28 199 35 minecraft:clay
execute if score #zs room matches 6 run fill 22 200 34 28 200 35 minecraft:water
execute if score #zs room matches 6 run fill 31 199 34 35 199 39 minecraft:clay
execute if score #zs room matches 6 run fill 31 200 34 35 200 39 minecraft:water
execute if score #zs room matches 6 run fill 12 199 35 16 199 35 minecraft:clay
execute if score #zs room matches 6 run fill 12 200 35 16 200 35 minecraft:water
execute if score #zs room matches 6 run fill 36 199 35 36 199 42 minecraft:clay
execute if score #zs room matches 6 run fill 36 200 35 36 200 42 minecraft:water
execute if score #zs room matches 6 run fill 12 199 36 15 199 39 minecraft:clay
execute if score #zs room matches 6 run fill 12 200 36 15 200 39 minecraft:water
execute if score #zs room matches 6 run fill 25 199 36 28 199 39 minecraft:clay
execute if score #zs room matches 6 run fill 25 200 36 28 200 39 minecraft:water
execute if score #zs room matches 6 run fill 11 199 38 11 199 39 minecraft:clay
execute if score #zs room matches 6 run fill 11 200 38 11 200 39 minecraft:water
execute if score #zs room matches 6 run fill 34 199 40 35 199 43 minecraft:clay
execute if score #zs room matches 6 run fill 34 200 40 35 200 43 minecraft:water
execute if score #zs room matches 6 run fill 37 199 40 38 199 42 minecraft:clay
execute if score #zs room matches 6 run fill 37 200 40 38 200 42 minecraft:water
execute if score #zs room matches 6 run fill 7 199 44 8 199 46 minecraft:clay
execute if score #zs room matches 6 run fill 7 200 44 8 200 46 minecraft:water
execute if score #zs room matches 6 run fill 34 199 44 34 199 49 minecraft:clay
execute if score #zs room matches 6 run fill 34 200 44 34 200 49 minecraft:water
execute if score #zs room matches 6 run fill 17 199 46 19 199 54 minecraft:clay
execute if score #zs room matches 6 run fill 17 200 46 19 200 54 minecraft:water
execute if score #zs room matches 6 run fill 23 199 46 24 199 48 minecraft:clay
execute if score #zs room matches 6 run fill 23 200 46 24 200 48 minecraft:water
execute if score #zs room matches 6 run fill 16 199 47 16 199 53 minecraft:clay
execute if score #zs room matches 6 run fill 16 200 47 16 200 53 minecraft:water
execute if score #zs room matches 6 run fill 20 199 47 22 199 49 minecraft:clay
execute if score #zs room matches 6 run fill 20 200 47 22 200 49 minecraft:water
execute if score #zs room matches 6 run fill 25 199 47 25 199 49 minecraft:clay
execute if score #zs room matches 6 run fill 25 200 47 25 200 49 minecraft:water
execute if score #zs room matches 6 run fill 9 199 52 10 199 52 minecraft:clay
execute if score #zs room matches 6 run fill 9 200 52 10 200 52 minecraft:water
execute if score #zs room matches 6 run fill 9 199 55 10 199 55 minecraft:clay
execute if score #zs room matches 6 run fill 9 200 55 10 200 55 minecraft:water
execute if score #zs room matches 6 run fill 8 199 58 9 199 58 minecraft:clay
execute if score #zs room matches 6 run fill 8 200 58 9 200 58 minecraft:water
execute if score #zs room matches 6 run fill 16 200 29 17 200 30 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 14 200 30 14 200 31 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 13 200 31 13 200 32 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 10 200 53 11 200 54 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 9 200 56 10 200 56 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 8 200 57 9 200 57 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 12 200 27 12 200 28 minecraft:sand
execute if score #zs room matches 6 run fill 13 200 28 13 200 30 minecraft:sand
execute if score #zs room matches 6 run fill 7 200 29 7 200 30 minecraft:sand
execute if score #zs room matches 6 run fill 21 200 33 28 200 33 minecraft:sand
execute if score #zs room matches 6 run fill 31 200 33 36 200 33 minecraft:sand
execute if score #zs room matches 6 run fill 11 200 34 17 200 34 minecraft:sand
execute if score #zs room matches 6 run fill 21 200 34 21 200 35 minecraft:sand
execute if score #zs room matches 6 run fill 36 200 34 37 200 34 minecraft:sand
execute if score #zs room matches 6 run fill 17 200 35 17 200 35 minecraft:sand
execute if score #zs room matches 6 run fill 37 200 35 37 200 39 minecraft:sand
execute if score #zs room matches 6 run fill 38 200 39 38 200 39 minecraft:sand
execute if score #zs room matches 6 run fill 10 200 40 15 200 40 minecraft:sand
execute if score #zs room matches 6 run fill 25 200 40 33 200 40 minecraft:sand
execute if score #zs room matches 6 run fill 33 200 41 33 200 41 minecraft:sand
execute if score #zs room matches 6 run fill 7 200 43 7 200 43 minecraft:sand
execute if score #zs room matches 6 run fill 6 200 45 6 200 46 minecraft:sand
execute if score #zs room matches 6 run fill 16 200 45 20 200 45 minecraft:sand
execute if score #zs room matches 6 run fill 15 200 46 16 200 46 minecraft:sand
execute if score #zs room matches 6 run fill 20 200 46 20 200 46 minecraft:sand
execute if score #zs room matches 6 run fill 15 200 47 15 200 54 minecraft:sand
execute if score #zs room matches 6 run fill 33 200 49 33 200 50 minecraft:sand
execute if score #zs room matches 6 run fill 20 200 50 20 200 55 minecraft:sand
execute if score #zs room matches 6 run fill 34 200 50 34 200 50 minecraft:sand
execute if score #zs room matches 6 run fill 16 200 54 16 200 55 minecraft:sand
execute if score #zs room matches 6 run fill 17 200 55 19 200 55 minecraft:sand
execute if score #zs room matches 6 run setblock 9 200 55 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 11 200 31 minecraft:seagrass
execute if score #zs room matches 6 run setblock 12 200 29 minecraft:seagrass
execute if score #zs room matches 6 run setblock 12 200 35 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock 12 200 37 minecraft:seagrass
execute if score #zs room matches 6 run setblock 13 200 37 minecraft:seagrass
execute if score #zs room matches 6 run setblock 15 200 30 minecraft:seagrass
execute if score #zs room matches 6 run setblock 15 200 39 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock 17 200 53 minecraft:seagrass
execute if score #zs room matches 6 run setblock 18 200 48 minecraft:seagrass
execute if score #zs room matches 6 run setblock 18 200 49 minecraft:seagrass
execute if score #zs room matches 6 run setblock 18 200 54 minecraft:seagrass
execute if score #zs room matches 6 run setblock 19 200 29 minecraft:seagrass
execute if score #zs room matches 6 run setblock 19 200 30 minecraft:seagrass
execute if score #zs room matches 6 run setblock 19 200 46 minecraft:seagrass
execute if score #zs room matches 6 run setblock 19 200 49 minecraft:seagrass
execute if score #zs room matches 6 run setblock 25 200 34 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 25 200 36 minecraft:seagrass
execute if score #zs room matches 6 run setblock 25 200 38 minecraft:seagrass
execute if score #zs room matches 6 run setblock 25 200 39 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock 29 200 35 minecraft:seagrass
execute if score #zs room matches 6 run setblock 29 200 39 minecraft:seagrass
execute if score #zs room matches 6 run setblock 30 200 33 minecraft:seagrass
execute if score #zs room matches 6 run setblock 31 200 35 minecraft:seagrass
execute if score #zs room matches 6 run setblock 31 200 39 minecraft:seagrass
execute if score #zs room matches 6 run setblock 32 200 35 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 33 200 34 minecraft:seagrass
execute if score #zs room matches 6 run setblock 33 200 39 minecraft:seagrass
execute if score #zs room matches 6 run setblock 34 200 43 minecraft:seagrass
execute if score #zs room matches 6 run setblock 35 200 35 minecraft:seagrass
execute if score #zs room matches 6 run setblock 35 200 36 minecraft:seagrass
execute if score #zs room matches 6 run setblock 35 200 38 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock 36 200 38 minecraft:seagrass
execute if score #zs room matches 6 run setblock 37 200 40 minecraft:seagrass
execute if score #zs room matches 6 run setblock 38 200 42 minecraft:seagrass
execute if score #zs room matches 7 positioned 30 201 55 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 7 positioned 30 203 45 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 5 201 41 run function rlk:room/prop/fo_bench
execute if score #zs room matches 7 positioned 1 201 28 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 23 202 23 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 13 201 45 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 29 201 28 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 35 201 54 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 19 202 25 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 16 201 24 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 1 202 34 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 25 201 53 run function rlk:room/prop/fo_bench
execute if score #zs room matches 7 positioned 28 201 58 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 7 positioned 1 201 40 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 29 202 42 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 16 201 33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 32 201 56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 28 203 45 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 7 202 31 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 24 201 31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 38 201 47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 33 201 28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 19 201 43 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 36 201 46 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 16 201 34 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 13 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 29 201 51 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 36 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 16 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 36 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 35 201 54 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 24 201 52 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 25 201 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 16 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 36 201 56 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 4 201 53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 9 202 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 30 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 13 201 22 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 32 203 43 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 29 201 25 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 24 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 31 201 53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 14 201 48 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 33 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 27 202 42 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 36 201 47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 19 201 37 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 run setblock 1 208 52 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 1 208 53 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 1 208 54 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 2 208 53 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 2 208 54 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 3 208 52 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 4 209 32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 4 209 33 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 5 209 48 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 5 209 49 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 6 209 48 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 12 208 50 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 12 208 51 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 13 208 50 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 13 208 51 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 21 209 58 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 23 209 58 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 26 209 30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 26 209 31 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 27 209 30 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 29 208 50 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 30 208 50 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 34 207 31 minecraft:birch_leaves[persistent=true] keep
return 8
