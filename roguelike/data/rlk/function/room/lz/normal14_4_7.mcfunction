# 구역 건설 (normal14_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 18 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 20 18 208 39 minecraft:air
execute if score #zs room matches 2 run fill 1 209 20 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 59 19 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 40 19 208 58 minecraft:air
execute if score #zs room matches 3 run fill 1 209 40 19 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 40 38 209 40 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 41 38 208 58 minecraft:air
execute if score #zs room matches 5 run fill 20 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 16 200 42 20 200 45 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 8 200 41 11 200 44 minecraft:gravel
execute if score #zs room matches 5 run fill 10 200 36 13 200 39 minecraft:gravel
execute if score #zs room matches 5 run fill 6 200 30 7 200 32 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 2 200 4 5 200 5 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 0 201 4 0 204 8 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 0 210 11 0 210 14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 4 0 210 8 minecraft:diorite
execute if score #zs room matches 5 run fill 0 210 8 0 210 12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 6 0 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 202 5 0 205 9 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 207 7 19 207 11 minecraft:diorite
execute if score #zs room matches 5 run fill 19 210 9 19 210 14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 210 12 19 210 17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 202 3 19 202 8 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 12 209 0 15 210 0 minecraft:calcite
execute if score #zs room matches 5 run fill 1 201 0 2 204 0 minecraft:diorite
execute if score #zs room matches 5 run fill 4 201 0 5 202 0 minecraft:calcite
execute if score #zs room matches 5 run fill 0 208 24 0 210 26 minecraft:diorite
execute if score #zs room matches 5 run fill 0 206 37 0 209 38 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 203 24 0 206 29 minecraft:diorite
execute if score #zs room matches 5 run fill 0 201 27 0 201 28 minecraft:diorite
execute if score #zs room matches 5 run fill 0 209 34 0 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 203 31 19 205 33 minecraft:prismarine
execute if score #zs room matches 5 run fill 19 206 32 19 207 36 minecraft:calcite
execute if score #zs room matches 5 run fill 19 210 32 19 210 33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 202 29 19 203 34 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 205 25 19 207 29 minecraft:prismarine
execute if score #zs room matches 5 run fill 19 204 30 19 205 33 minecraft:diorite
execute if score #zs room matches 5 run fill 0 209 55 0 210 58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 44 0 210 48 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 208 55 0 209 56 minecraft:calcite
execute if score #zs room matches 5 run fill 0 210 45 0 210 46 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 208 45 0 210 46 minecraft:prismarine
execute if score #zs room matches 5 run fill 0 209 55 0 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 9 202 59 12 202 59 minecraft:diorite
execute if score #zs room matches 5 run fill 6 205 59 6 206 59 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 6 210 59 10 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 12 209 59 12 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 207 45 39 209 48 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 210 48 39 210 49 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 206 45 39 207 45 minecraft:prismarine
execute if score #zs room matches 5 run fill 24 206 40 28 208 40 minecraft:prismarine
execute if score #zs room matches 5 run fill 29 207 40 33 207 40 minecraft:moss_block
execute if score #zs room matches 5 run fill 33 203 40 33 205 40 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 32 210 40 36 210 40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 23 205 59 27 207 59 minecraft:calcite
execute if score #zs room matches 5 run fill 20 209 59 22 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 31 209 59 35 209 59 minecraft:prismarine
execute if score #zs room matches 5 run fill 27 203 59 30 203 59 minecraft:prismarine
execute if score #zs room matches 5 run fill 24 201 59 25 201 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 18 210 39 minecraft:air
execute if score #zs room matches 5 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 59 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 40 19 210 58 minecraft:air
execute if score #zs room matches 5 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 41 38 210 58 minecraft:air
execute if score #zs room matches 5 run fill 7 201 8 9 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 9 9 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 9 11 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 10 8 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 10 12 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 11 11 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 12 13 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 15 11 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 17 7 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 17 13 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 18 1 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 19 14 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 23 2 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 23 12 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 25 4 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 25 11 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 26 5 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 27 18 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 28 17 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 29 15 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 35 14 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 36 18 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 37 18 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 50 17 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 50 23 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 51 10 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 51 18 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 51 20 201 52 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 52 19 201 52 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 52 25 201 52 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 52 36 201 54 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 53 19 201 53 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 53 26 201 55 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 56 20 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 56 25 201 56 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 57 24 201 57 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 58 23 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 54 35 201 54 minecraft:calcite
execute if score #zs room matches 5 run fill 35 202 54 35 202 54 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 52 35 201 52 minecraft:diorite
execute if score #zs room matches 5 run fill 35 202 52 35 202 52 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 11 9 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 11 9 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 12 11 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 12 11 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 15 10 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 15 10 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 16 11 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 16 11 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 17 8 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 17 8 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 18 7 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 18 7 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 18 12 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill 12 202 18 12 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 19 3 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 19 3 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 23 4 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 23 4 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 23 10 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 23 10 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 24 6 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 24 6 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 24 9 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 24 9 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 25 5 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 25 5 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 29 18 201 29 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 29 18 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 30 16 201 35 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 30 16 202 35 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 35 18 201 35 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 35 18 202 35 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 51 16 201 52 minecraft:dirt
execute if score #zs room matches 5 run fill 13 202 51 16 202 52 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 52 17 201 53 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 52 17 202 53 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 52 23 201 56 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 52 23 202 56 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 53 12 201 53 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 53 12 202 53 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 53 16 201 53 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 53 16 202 53 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 53 18 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 18 202 53 18 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 53 20 201 55 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 53 20 202 55 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 53 24 201 55 minecraft:dirt
execute if score #zs room matches 5 run fill 24 202 53 24 202 55 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 53 35 201 53 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 53 35 202 53 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 54 11 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 54 11 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 54 19 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 54 19 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 58 17 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 58 17 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 51 34 202 51 minecraft:calcite
execute if score #zs room matches 5 run fill 29 203 51 34 203 51 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 52 32 202 53 minecraft:calcite
execute if score #zs room matches 5 run fill 29 203 52 32 203 53 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 54 34 202 55 minecraft:calcite
execute if score #zs room matches 5 run fill 30 203 54 34 203 55 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 52 34 202 53 minecraft:diorite
execute if score #zs room matches 5 run fill 33 203 52 34 203 53 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 54 29 202 55 minecraft:diorite
execute if score #zs room matches 5 run fill 29 203 54 29 203 55 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 17 9 202 23 minecraft:dirt
execute if score #zs room matches 5 run fill 9 203 17 9 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 18 8 202 22 minecraft:dirt
execute if score #zs room matches 5 run fill 8 203 18 8 203 22 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 18 10 202 22 minecraft:dirt
execute if score #zs room matches 5 run fill 10 203 18 10 203 22 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 19 7 202 22 minecraft:dirt
execute if score #zs room matches 5 run fill 4 203 19 7 203 22 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 23 6 202 23 minecraft:dirt
execute if score #zs room matches 5 run fill 5 203 23 6 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 30 18 202 34 minecraft:dirt
execute if score #zs room matches 5 run fill 17 203 30 18 203 34 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 53 15 202 54 minecraft:dirt
execute if score #zs room matches 5 run fill 13 203 53 15 203 54 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 54 12 202 58 minecraft:dirt
execute if score #zs room matches 5 run fill 12 203 54 12 203 58 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 55 14 202 58 minecraft:dirt
execute if score #zs room matches 5 run fill 13 203 55 14 203 58 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 56 17 202 57 minecraft:dirt
execute if score #zs room matches 5 run fill 17 203 56 17 203 57 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 57 16 202 58 minecraft:dirt
execute if score #zs room matches 5 run fill 15 203 57 16 203 58 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 49 26 206 50 minecraft:calcite
execute if score #zs room matches 5 run fill 25 207 49 26 207 50 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 50 24 206 51 minecraft:calcite
execute if score #zs room matches 5 run fill 24 207 50 24 207 51 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 51 25 206 51 minecraft:calcite
execute if score #zs room matches 5 run fill 25 207 51 25 207 51 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 58 31 206 58 minecraft:calcite
execute if score #zs room matches 5 run fill 29 207 58 31 207 58 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 9 10 207 11 minecraft:calcite
execute if score #zs room matches 5 run fill 10 208 9 10 208 11 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 10 9 207 10 minecraft:calcite
execute if score #zs room matches 5 run fill 9 208 10 9 208 10 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 10 11 207 10 minecraft:calcite
execute if score #zs room matches 5 run fill 11 208 10 11 208 10 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 51 12 207 51 minecraft:calcite
execute if score #zs room matches 5 run fill 11 208 51 12 208 51 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 52 12 207 52 minecraft:calcite
execute if score #zs room matches 5 run fill 12 208 52 12 208 52 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 54 17 207 55 minecraft:calcite
execute if score #zs room matches 5 run fill 16 208 54 17 208 55 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 55 15 207 56 minecraft:calcite
execute if score #zs room matches 5 run fill 15 208 55 15 208 56 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 56 16 207 56 minecraft:calcite
execute if score #zs room matches 5 run fill 16 208 56 16 208 56 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 23 8 207 24 minecraft:diorite
execute if score #zs room matches 5 run fill 7 208 23 8 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 52 11 207 52 minecraft:diorite
execute if score #zs room matches 5 run fill 11 208 52 11 208 52 minecraft:podzol
execute if score #zs room matches 5 run fill 8 186 41 16 199 48 minecraft:stone
execute if score #zs room matches 5 run fill 0 186 42 5 199 48 minecraft:stone
execute if score #zs room matches 5 run fill 7 186 42 9 199 48 minecraft:stone
execute if score #zs room matches 5 run fill 15 186 42 20 199 48 minecraft:stone
execute if score #zs room matches 5 run fill 9 186 42 15 186 47 minecraft:clay
execute if score #zs room matches 5 run fill 9 187 42 15 188 47 minecraft:water
execute if score #zs room matches 5 run fill 9 189 42 15 201 47 minecraft:air
execute if score #zs room matches 5 run fill 1 186 43 4 186 47 minecraft:clay
execute if score #zs room matches 5 run fill 1 187 43 4 188 47 minecraft:water
execute if score #zs room matches 5 run fill 1 189 43 4 201 47 minecraft:air
execute if score #zs room matches 5 run fill 8 186 43 8 186 47 minecraft:clay
execute if score #zs room matches 5 run fill 8 187 43 8 188 47 minecraft:water
execute if score #zs room matches 5 run fill 8 189 43 8 201 47 minecraft:air
execute if score #zs room matches 5 run fill 16 186 43 19 186 47 minecraft:clay
execute if score #zs room matches 5 run fill 16 187 43 19 188 47 minecraft:water
execute if score #zs room matches 5 run fill 16 189 43 19 201 47 minecraft:air
execute if score #zs room matches 5 run fill 13 199 24 15 199 25 minecraft:clay
execute if score #zs room matches 5 run fill 13 200 24 15 200 25 minecraft:water
execute if score #zs room matches 5 run fill 16 199 25 18 199 26 minecraft:clay
execute if score #zs room matches 5 run fill 16 200 25 18 200 26 minecraft:water
execute if score #zs room matches 5 run fill 4 199 33 5 199 39 minecraft:clay
execute if score #zs room matches 5 run fill 4 200 33 5 200 39 minecraft:water
execute if score #zs room matches 5 run fill 3 199 34 3 199 39 minecraft:clay
execute if score #zs room matches 5 run fill 3 200 34 3 200 39 minecraft:water
execute if score #zs room matches 5 run fill 6 199 35 11 199 39 minecraft:clay
execute if score #zs room matches 5 run fill 6 200 35 11 200 39 minecraft:water
execute if score #zs room matches 5 run fill 31 199 46 34 199 47 minecraft:clay
execute if score #zs room matches 5 run fill 31 200 46 34 200 47 minecraft:water
execute if score #zs room matches 5 run fill 28 199 47 30 199 48 minecraft:clay
execute if score #zs room matches 5 run fill 28 200 47 30 200 48 minecraft:water
execute if score #zs room matches 5 run fill 35 199 47 35 199 48 minecraft:clay
execute if score #zs room matches 5 run fill 35 200 47 35 200 48 minecraft:water
execute if score #zs room matches 5 run fill 36 199 48 36 199 49 minecraft:clay
execute if score #zs room matches 5 run fill 36 200 48 36 200 49 minecraft:water
execute if score #zs room matches 5 run fill 37 199 49 38 199 50 minecraft:clay
execute if score #zs room matches 5 run fill 37 200 49 38 200 50 minecraft:water
execute if score #zs room matches 5 run fill 1 199 50 7 199 54 minecraft:clay
execute if score #zs room matches 5 run fill 1 200 50 7 200 54 minecraft:water
execute if score #zs room matches 5 run fill 8 199 53 8 199 55 minecraft:clay
execute if score #zs room matches 5 run fill 8 200 53 8 200 55 minecraft:water
execute if score #zs room matches 5 run fill 9 199 54 9 199 56 minecraft:clay
execute if score #zs room matches 5 run fill 9 200 54 9 200 56 minecraft:water
execute if score #zs room matches 5 run fill 1 199 55 4 199 55 minecraft:clay
execute if score #zs room matches 5 run fill 1 200 55 4 200 55 minecraft:water
execute if score #zs room matches 5 run fill 3 200 32 5 200 32 minecraft:sand
execute if score #zs room matches 5 run fill 2 200 33 3 200 33 minecraft:sand
execute if score #zs room matches 5 run fill 2 200 34 2 200 40 minecraft:sand
execute if score #zs room matches 5 run fill 12 200 35 12 200 39 minecraft:sand
execute if score #zs room matches 5 run fill 3 200 40 6 200 40 minecraft:sand
execute if score #zs room matches 5 run fill 8 200 50 8 200 52 minecraft:sand
execute if score #zs room matches 5 run fill 6 200 55 7 200 55 minecraft:sand
execute if score #zs room matches 5 run setblock 1 200 50 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 1 200 54 minecraft:seagrass
execute if score #zs room matches 5 run setblock 2 200 50 minecraft:seagrass
execute if score #zs room matches 5 run setblock 2 200 53 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 3 200 36 minecraft:seagrass
execute if score #zs room matches 5 run setblock 3 200 52 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 5 200 35 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 6 200 36 minecraft:seagrass
execute if score #zs room matches 5 run setblock 6 200 37 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 7 200 51 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 7 200 53 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 8 200 36 minecraft:seagrass
execute if score #zs room matches 5 run setblock 8 200 38 minecraft:seagrass
execute if score #zs room matches 5 run setblock 9 200 35 minecraft:seagrass
execute if score #zs room matches 5 run setblock 9 200 36 minecraft:seagrass
execute if score #zs room matches 5 run setblock 10 200 35 minecraft:seagrass
execute if score #zs room matches 5 run setblock 15 200 25 minecraft:seagrass
execute if score #zs room matches 5 run setblock 18 200 26 minecraft:seagrass
execute if score #zs room matches 5 run setblock 31 200 47 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 33 200 46 minecraft:seagrass
execute if score #zs room matches 5 run setblock 33 200 47 minecraft:seagrass
execute if score #zs room matches 5 run setblock 36 200 48 minecraft:seagrass
execute if score #zs room matches 6 positioned 34 204 51 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 14 201 40 run function rlk:room/prop/fo_rock
execute if score #zs room matches 8 positioned 11 203 18 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned 6 201 13 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 11 203 23 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 7 201 7 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned 5 204 20 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned 22 201 49 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 15 202 31 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 7 201 47 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 3 201 12 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 35 201 55 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned 6 201 10 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 30 201 43 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 7 204 19 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned 23 201 41 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 33 201 41 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 25 202 54 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 4 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 6 202 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 20 201 49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 3 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 4 201 7 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 16 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 5 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 24 201 44 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 5 201 55 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 10 201 42 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 38 201 45 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 33 201 57 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 8 201 47 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 23 202 50 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 2 201 36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 23 201 49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 12 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 21 203 52 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 15 201 19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 34 201 48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 26 201 43 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 6 204 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 12 201 26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 23 202 58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 7 204 19 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 36 201 57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 6 201 45 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 17 201 45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 20 201 45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 16 201 19 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 8 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 12 204 58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 14 202 21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 10 201 45 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 5 201 1 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 20 201 43 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 run setblock 7 209 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 9 209 10 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 10 209 9 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 10 209 10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 11 209 10 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 11 209 51 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 11 209 52 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 12 209 51 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 12 209 52 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 15 209 55 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 16 209 56 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 17 209 54 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 24 208 51 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 25 208 50 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 25 208 51 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 26 208 49 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 26 208 50 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 29 208 58 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 30 208 58 minecraft:short_grass keep
return 11
