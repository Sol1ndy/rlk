# 구역 건설 (normal28_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 1 38 208 19 minecraft:air
execute if score #zs room matches 3 run fill 21 209 1 38 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 20 38 208 39 minecraft:air
execute if score #zs room matches 3 run fill 20 209 20 38 209 39 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 5 run fill 21 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 5 run fill 21 201 40 38 208 58 minecraft:air
execute if score #zs room matches 5 run fill 21 209 40 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 28 200 28 29 200 30 minecraft:calcite
execute if score #zs room matches 5 run fill 23 200 6 27 200 7 minecraft:moss_block
execute if score #zs room matches 5 run fill 7 200 27 10 200 28 minecraft:gravel
execute if score #zs room matches 5 run fill 17 200 33 18 200 35 minecraft:calcite
execute if score #zs room matches 5 run fill 17 200 24 18 200 25 minecraft:moss_block
execute if score #zs room matches 5 run fill 28 200 37 31 200 38 minecraft:calcite
execute if score #zs room matches 5 run fill 0 208 35 0 209 35 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 203 32 0 204 35 minecraft:calcite
execute if score #zs room matches 5 run fill 0 209 28 0 210 33 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 20 0 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 206 27 0 206 31 minecraft:prismarine
execute if score #zs room matches 5 run fill 0 203 34 0 205 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 12 210 20 17 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 5 210 20 9 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 1 201 20 4 202 20 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 16 210 20 19 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 18 210 20 18 210 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 11 206 39 12 207 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 8 201 39 12 204 39 minecraft:prismarine
execute if score #zs room matches 5 run fill 3 209 39 6 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 13 204 39 15 205 39 minecraft:calcite
execute if score #zs room matches 5 run fill 18 206 39 19 208 39 minecraft:calcite
execute if score #zs room matches 5 run fill 14 209 39 15 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 15 20 209 17 minecraft:diorite
execute if score #zs room matches 5 run fill 20 203 10 20 206 15 minecraft:calcite
execute if score #zs room matches 5 run fill 20 210 4 20 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 13 20 210 18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 3 39 210 7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 203 0 39 203 2 minecraft:calcite
execute if score #zs room matches 5 run fill 39 207 13 39 209 17 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 209 13 39 210 14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 208 3 39 210 3 minecraft:calcite
execute if score #zs room matches 5 run fill 39 210 3 39 210 6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 22 209 0 25 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 29 209 0 30 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 30 202 0 33 203 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 202 22 39 202 22 minecraft:diorite
execute if score #zs room matches 5 run fill 39 209 21 39 210 24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 28 39 210 29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 27 39 210 31 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 206 48 20 209 52 minecraft:calcite
execute if score #zs room matches 5 run fill 20 201 52 20 202 56 minecraft:calcite
execute if score #zs room matches 5 run fill 39 202 44 39 204 49 minecraft:calcite
execute if score #zs room matches 5 run fill 39 203 45 39 204 49 minecraft:calcite
execute if score #zs room matches 5 run fill 39 210 44 39 210 48 minecraft:diorite
execute if score #zs room matches 5 run fill 39 210 43 39 210 43 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 205 40 39 205 45 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 201 43 39 203 45 minecraft:calcite
execute if score #zs room matches 5 run fill 22 209 59 22 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 31 209 59 31 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 21 202 59 26 203 59 minecraft:calcite
execute if score #zs room matches 5 run fill 30 210 59 35 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 38 210 19 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 39 minecraft:air
execute if score #zs room matches 5 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 40 38 210 58 minecraft:air
execute if score #zs room matches 5 run fill 33 201 7 38 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 10 31 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 11 28 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 12 27 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 12 31 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 17 30 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 17 34 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 18 33 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 21 29 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 22 31 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 23 27 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 23 32 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 24 26 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 24 32 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 25 25 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 25 31 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 25 33 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 26 21 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 27 20 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 27 22 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 28 19 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 29 18 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 30 17 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 32 8 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 32 19 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 33 3 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 33 9 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 33 21 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 34 2 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 34 10 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 34 21 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 47 22 201 49 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 50 38 201 52 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 53 26 201 53 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 53 38 201 54 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 54 25 201 54 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 54 28 201 54 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 55 24 201 55 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 55 29 201 55 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 55 37 201 55 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 56 23 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 56 29 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 57 22 201 57 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 57 30 201 57 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 20 27 201 20 minecraft:calcite
execute if score #zs room matches 5 run fill 27 202 20 27 202 20 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 20 29 201 20 minecraft:calcite
execute if score #zs room matches 5 run fill 29 202 20 29 202 20 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 49 23 201 49 minecraft:calcite
execute if score #zs room matches 5 run fill 23 202 49 23 202 49 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 47 23 201 47 minecraft:diorite
execute if score #zs room matches 5 run fill 23 202 47 23 202 47 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 12 30 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 12 30 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 13 30 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 13 30 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 20 28 201 20 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 20 28 202 20 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 23 30 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 23 30 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 24 27 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 24 27 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 24 31 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 24 31 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 28 21 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 28 21 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 29 19 201 31 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 29 19 202 31 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 33 8 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 33 8 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 34 4 201 34 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 34 4 202 34 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 34 9 201 34 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 34 9 202 34 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 35 3 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 35 3 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 35 9 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 35 9 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 38 4 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 38 4 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 38 8 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 38 8 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 48 23 201 48 minecraft:dirt
execute if score #zs room matches 5 run fill 23 202 48 23 202 48 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 56 25 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 24 202 56 25 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 56 28 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 56 28 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 57 26 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 26 202 57 26 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 19 27 202 19 minecraft:calcite
execute if score #zs room matches 5 run fill 27 203 19 27 203 19 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 19 29 202 19 minecraft:calcite
execute if score #zs room matches 5 run fill 29 203 19 29 203 19 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 47 24 202 47 minecraft:calcite
execute if score #zs room matches 5 run fill 24 203 47 24 203 47 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 49 24 202 49 minecraft:calcite
execute if score #zs room matches 5 run fill 24 203 49 24 203 49 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 19 28 202 19 minecraft:dirt
execute if score #zs room matches 5 run fill 28 203 19 28 203 19 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 34 7 202 38 minecraft:dirt
execute if score #zs room matches 5 run fill 5 203 34 7 203 38 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 35 4 202 37 minecraft:dirt
execute if score #zs room matches 5 run fill 4 203 35 4 203 37 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 35 8 202 37 minecraft:dirt
execute if score #zs room matches 5 run fill 8 203 35 8 203 37 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 48 24 202 48 minecraft:dirt
execute if score #zs room matches 5 run fill 24 203 48 24 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 13 29 203 13 minecraft:calcite
execute if score #zs room matches 5 run fill 27 204 13 29 204 13 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 14 26 203 17 minecraft:calcite
execute if score #zs room matches 5 run fill 25 204 14 26 204 17 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 16 29 203 18 minecraft:calcite
execute if score #zs room matches 5 run fill 27 204 16 29 204 18 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 47 26 203 51 minecraft:calcite
execute if score #zs room matches 5 run fill 25 204 47 26 204 51 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 48 29 203 51 minecraft:calcite
execute if score #zs room matches 5 run fill 27 204 48 29 204 51 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 13 26 203 13 minecraft:diorite
execute if score #zs room matches 5 run fill 25 204 13 26 204 13 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 14 29 203 15 minecraft:diorite
execute if score #zs room matches 5 run fill 27 204 14 29 204 15 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 18 26 203 18 minecraft:diorite
execute if score #zs room matches 5 run fill 25 204 18 26 204 18 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 47 29 203 47 minecraft:diorite
execute if score #zs room matches 5 run fill 27 204 47 29 204 47 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 8 25 205 9 minecraft:calcite
execute if score #zs room matches 5 run fill 24 206 8 25 206 9 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 40 22 205 42 minecraft:calcite
execute if score #zs room matches 5 run fill 21 206 40 22 206 42 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 23 2 205 25 minecraft:diorite
execute if score #zs room matches 5 run fill 1 206 23 2 206 25 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 23 35 207 24 minecraft:calcite
execute if score #zs room matches 5 run fill 34 208 23 35 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 53 32 207 54 minecraft:calcite
execute if score #zs room matches 5 run fill 32 208 53 32 208 54 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 54 26 207 56 minecraft:calcite
execute if score #zs room matches 5 run fill 26 208 54 26 208 56 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 54 33 207 54 minecraft:calcite
execute if score #zs room matches 5 run fill 33 208 54 33 208 54 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 55 25 207 55 minecraft:calcite
execute if score #zs room matches 5 run fill 25 208 55 25 208 55 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 53 33 207 53 minecraft:diorite
execute if score #zs room matches 5 run fill 33 208 53 33 208 53 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 55 27 207 55 minecraft:diorite
execute if score #zs room matches 5 run fill 27 208 55 27 208 55 minecraft:podzol
execute if score #zs room matches 5 run fill 34 199 9 38 199 10 minecraft:clay
execute if score #zs room matches 5 run fill 34 200 9 38 200 10 minecraft:water
execute if score #zs room matches 5 run fill 32 199 11 35 199 12 minecraft:clay
execute if score #zs room matches 5 run fill 32 200 11 35 200 12 minecraft:water
execute if score #zs room matches 5 run fill 38 199 11 38 199 12 minecraft:clay
execute if score #zs room matches 5 run fill 38 200 11 38 200 12 minecraft:water
execute if score #zs room matches 5 run fill 32 199 13 34 199 13 minecraft:clay
execute if score #zs room matches 5 run fill 32 200 13 34 200 13 minecraft:water
execute if score #zs room matches 5 run fill 10 199 21 11 199 22 minecraft:clay
execute if score #zs room matches 5 run fill 10 200 21 11 200 22 minecraft:water
execute if score #zs room matches 5 run fill 9 199 23 10 199 26 minecraft:clay
execute if score #zs room matches 5 run fill 9 200 23 10 200 26 minecraft:water
execute if score #zs room matches 5 run fill 10 199 27 11 199 29 minecraft:clay
execute if score #zs room matches 5 run fill 10 200 27 11 200 29 minecraft:water
execute if score #zs room matches 5 run fill 1 199 28 3 199 32 minecraft:clay
execute if score #zs room matches 5 run fill 1 200 28 3 200 32 minecraft:water
execute if score #zs room matches 5 run fill 4 199 29 4 199 31 minecraft:clay
execute if score #zs room matches 5 run fill 4 200 29 4 200 31 minecraft:water
execute if score #zs room matches 5 run fill 9 199 30 10 199 30 minecraft:clay
execute if score #zs room matches 5 run fill 9 200 30 10 200 30 minecraft:water
execute if score #zs room matches 5 run fill 8 199 31 9 199 31 minecraft:clay
execute if score #zs room matches 5 run fill 8 200 31 9 200 31 minecraft:water
execute if score #zs room matches 5 run fill 1 199 33 2 199 33 minecraft:clay
execute if score #zs room matches 5 run fill 1 200 33 2 200 33 minecraft:water
execute if score #zs room matches 5 run fill 1 199 34 1 199 36 minecraft:clay
execute if score #zs room matches 5 run fill 1 200 34 1 200 36 minecraft:water
execute if score #zs room matches 5 run fill 35 199 34 36 199 37 minecraft:clay
execute if score #zs room matches 5 run fill 35 200 34 36 200 37 minecraft:water
execute if score #zs room matches 5 run fill 34 199 38 35 199 49 minecraft:clay
execute if score #zs room matches 5 run fill 34 200 38 35 200 49 minecraft:water
execute if score #zs room matches 5 run fill 27 199 40 28 199 43 minecraft:clay
execute if score #zs room matches 5 run fill 27 200 40 28 200 43 minecraft:water
execute if score #zs room matches 5 run fill 33 199 40 33 199 49 minecraft:clay
execute if score #zs room matches 5 run fill 33 200 40 33 200 49 minecraft:water
execute if score #zs room matches 5 run fill 36 199 40 38 199 49 minecraft:clay
execute if score #zs room matches 5 run fill 36 200 40 38 200 49 minecraft:water
execute if score #zs room matches 5 run fill 32 199 41 32 199 49 minecraft:clay
execute if score #zs room matches 5 run fill 32 200 41 32 200 49 minecraft:water
execute if score #zs room matches 5 run fill 28 199 44 29 199 46 minecraft:clay
execute if score #zs room matches 5 run fill 28 200 44 29 200 46 minecraft:water
execute if score #zs room matches 5 run fill 36 200 11 37 200 13 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 33 200 9 33 200 10 minecraft:sand
execute if score #zs room matches 5 run fill 35 200 13 35 200 13 minecraft:sand
execute if score #zs room matches 5 run fill 38 200 13 38 200 13 minecraft:sand
execute if score #zs room matches 5 run fill 1 200 27 4 200 27 minecraft:sand
execute if score #zs room matches 5 run fill 4 200 28 5 200 28 minecraft:sand
execute if score #zs room matches 5 run fill 5 200 29 5 200 31 minecraft:sand
execute if score #zs room matches 5 run fill 1 200 37 1 200 37 minecraft:sand
execute if score #zs room matches 5 run fill 32 200 39 33 200 39 minecraft:sand
execute if score #zs room matches 5 run fill 36 200 39 38 200 39 minecraft:sand
execute if score #zs room matches 5 run fill 31 200 40 32 200 40 minecraft:sand
execute if score #zs room matches 5 run fill 31 200 41 31 200 50 minecraft:sand
execute if score #zs room matches 5 run setblock 2 200 32 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 9 200 24 minecraft:seagrass
execute if score #zs room matches 5 run setblock 10 200 26 minecraft:seagrass
execute if score #zs room matches 5 run setblock 11 200 21 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 27 200 42 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 28 200 45 minecraft:seagrass
execute if score #zs room matches 5 run setblock 29 200 44 minecraft:seagrass
execute if score #zs room matches 5 run setblock 29 200 46 minecraft:seagrass
execute if score #zs room matches 5 run setblock 32 200 41 minecraft:seagrass
execute if score #zs room matches 5 run setblock 32 200 49 minecraft:seagrass
execute if score #zs room matches 5 run setblock 33 200 40 minecraft:seagrass
execute if score #zs room matches 5 run setblock 33 200 45 minecraft:seagrass
execute if score #zs room matches 5 run setblock 33 200 47 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 34 200 9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 35 200 46 minecraft:seagrass
execute if score #zs room matches 5 run setblock 35 200 49 minecraft:seagrass
execute if score #zs room matches 5 run setblock 36 200 35 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 36 200 37 minecraft:seagrass
execute if score #zs room matches 5 run setblock 36 200 40 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 36 200 41 minecraft:seagrass
execute if score #zs room matches 5 run setblock 36 200 43 minecraft:seagrass
execute if score #zs room matches 5 run setblock 36 200 47 minecraft:seagrass
execute if score #zs room matches 5 run setblock 37 200 40 minecraft:seagrass
execute if score #zs room matches 5 run setblock 37 200 45 minecraft:seagrass
execute if score #zs room matches 5 run setblock 38 200 40 minecraft:seagrass
execute if score #zs room matches 5 run setblock 38 200 48 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 positioned 16 201 31 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 5 201 26 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 20 203 30 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned 14 201 35 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned 21 201 9 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 30 202 25 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 31 201 36 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned 30 201 58 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 7 positioned 37 201 37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 37 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 27 202 12 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 29 205 48 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 35 201 22 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 21 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 19 203 31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 16 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 22 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 1 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 23 201 39 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 29 202 22 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 34 201 16 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 25 201 53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 30 201 45 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 26 201 20 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 38 201 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 34 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 30 201 29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 36 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 26 201 30 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 33 201 27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 26 201 28 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 21 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 9 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 32 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 19 201 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 36 201 32 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 37 201 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 37 202 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 33 201 27 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 32 201 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 36 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 38 202 51 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 33 201 16 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 22 201 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 run setblock 1 207 23 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 1 207 24 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 1 207 25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 2 207 23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 2 207 25 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 21 207 41 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 21 207 42 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 22 207 40 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 22 207 42 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 26 209 55 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 32 209 53 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 33 209 53 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 34 209 23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 35 209 23 minecraft:short_grass keep
return 8
