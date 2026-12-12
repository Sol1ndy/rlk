# 구역 건설 (normal25_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 19 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 39 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 39 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -19 58 208 -1 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -19 58 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 0 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 0 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 53 200 -19 57 200 -16 minecraft:moss_block
execute if score #zs room matches 5 run fill 29 200 -17 30 200 -14 minecraft:calcite
execute if score #zs room matches 5 run fill 45 200 8 49 200 9 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 49 200 3 53 200 6 minecraft:gravel
execute if score #zs room matches 5 run fill 40 200 4 43 200 7 minecraft:moss_block
execute if score #zs room matches 5 run fill 38 200 7 42 200 8 minecraft:gravel
execute if score #zs room matches 5 run fill 21 200 -18 22 200 -16 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 48 200 7 52 200 9 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 203 -13 20 206 -9 minecraft:prismarine
execute if score #zs room matches 5 run fill 20 209 -13 20 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -8 20 210 -3 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 28 210 -20 32 210 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 33 201 -20 37 201 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 24 206 -20 26 206 -20 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 32 202 -20 34 202 -20 minecraft:diorite
execute if score #zs room matches 5 run fill 28 209 -20 30 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 206 6 20 206 11 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 20 201 12 20 202 17 minecraft:diorite
execute if score #zs room matches 5 run fill 20 208 2 20 210 5 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 29 204 19 33 205 19 minecraft:diorite
execute if score #zs room matches 5 run fill 23 206 19 26 208 19 minecraft:diorite
execute if score #zs room matches 5 run fill 30 210 19 33 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 30 210 19 32 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 35 210 19 36 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 29 201 19 29 201 19 minecraft:diorite
execute if score #zs room matches 5 run fill 59 208 -16 59 209 -11 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 59 209 -17 59 210 -17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 202 -11 59 204 -6 minecraft:prismarine
execute if score #zs room matches 5 run fill 41 208 -20 43 208 -20 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 42 209 -20 46 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 54 205 -20 54 206 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 59 209 17 59 210 17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 208 11 59 208 13 minecraft:calcite
execute if score #zs room matches 5 run fill 59 202 4 59 204 8 minecraft:calcite
execute if score #zs room matches 5 run fill 59 209 4 59 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 202 0 59 202 3 minecraft:moss_block
execute if score #zs room matches 5 run fill 40 209 19 40 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 48 209 19 48 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 48 208 19 53 210 19 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 47 207 19 51 210 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 49 209 19 51 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 18 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -19 58 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 18 minecraft:air
execute if score #zs room matches 5 run fill 41 201 -19 42 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -19 47 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -18 41 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -18 47 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -17 40 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -15 42 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -15 46 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -14 45 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -13 44 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -12 26 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -11 31 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -10 33 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -9 34 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -8 34 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -7 35 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -7 51 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -6 35 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -6 48 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -6 50 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -5 24 201 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -5 47 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -4 33 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -3 25 201 0 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -3 32 201 0 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -3 48 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -3 54 201 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -2 24 201 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -2 26 201 0 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -1 27 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -1 31 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -1 53 201 0 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 0 30 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 0 52 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 1 51 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 5 35 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 11 29 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 12 30 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 13 28 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 13 31 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 14 44 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 15 27 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 15 36 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 15 45 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 16 24 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 16 30 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 16 35 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 16 44 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 16 46 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 17 34 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 17 44 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 18 26 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 18 29 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -11 24 201 -11 minecraft:diorite
execute if score #zs room matches 5 run fill 24 202 -11 24 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 6 33 201 6 minecraft:diorite
execute if score #zs room matches 5 run fill 33 202 6 33 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 6 35 201 6 minecraft:diorite
execute if score #zs room matches 5 run fill 35 202 6 35 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -19 45 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill 43 202 -19 45 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -18 42 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 42 202 -18 42 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -18 46 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 46 202 -18 46 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -11 26 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 -11 26 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -9 30 201 -1 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 -9 30 202 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -8 31 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -8 31 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -7 32 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -7 32 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -6 33 201 -5 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -6 33 202 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 -6 49 201 0 minecraft:dirt
execute if score #zs room matches 5 run fill 49 202 -6 49 202 0 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -6 51 201 0 minecraft:dirt
execute if score #zs room matches 5 run fill 51 202 -6 51 202 0 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -5 28 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 -5 28 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -5 48 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill 48 202 -5 48 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -4 32 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -4 32 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -3 28 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill 26 202 -3 28 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -3 31 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -3 31 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -3 50 201 0 minecraft:dirt
execute if score #zs room matches 5 run fill 50 202 -3 50 202 0 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -3 53 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 52 202 -3 53 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -2 28 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -2 28 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -1 28 201 -1 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 -1 28 202 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -1 52 201 -1 minecraft:dirt
execute if score #zs room matches 5 run fill 52 202 -1 52 202 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 6 34 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 6 34 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 13 29 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 13 29 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 15 28 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 15 28 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 15 30 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 15 30 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 16 27 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 16 27 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 16 39 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 16 39 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 17 36 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 17 36 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 17 40 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 17 40 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 18 27 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 18 27 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -10 58 202 -9 minecraft:calcite
execute if score #zs room matches 5 run fill 52 203 -10 58 203 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -8 26 202 -6 minecraft:calcite
execute if score #zs room matches 5 run fill 23 203 -8 26 203 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -8 56 202 -7 minecraft:calcite
execute if score #zs room matches 5 run fill 52 203 -8 56 203 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -6 28 202 -6 minecraft:calcite
execute if score #zs room matches 5 run fill 27 203 -6 28 203 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -6 56 202 -5 minecraft:calcite
execute if score #zs room matches 5 run fill 54 203 -6 56 203 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -4 53 202 -4 minecraft:calcite
execute if score #zs room matches 5 run fill 52 203 -4 53 203 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 -4 58 202 -4 minecraft:calcite
execute if score #zs room matches 5 run fill 57 203 -4 58 203 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 8 37 202 10 minecraft:calcite
execute if score #zs room matches 5 run fill 33 203 8 37 203 10 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -10 28 202 -9 minecraft:diorite
execute if score #zs room matches 5 run fill 23 203 -10 28 203 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -8 28 202 -7 minecraft:diorite
execute if score #zs room matches 5 run fill 27 203 -8 28 203 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 -8 58 202 -5 minecraft:diorite
execute if score #zs room matches 5 run fill 57 203 -8 58 203 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -6 53 202 -5 minecraft:diorite
execute if score #zs room matches 5 run fill 52 203 -6 53 203 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -4 56 202 -4 minecraft:diorite
execute if score #zs room matches 5 run fill 54 203 -4 56 203 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 7 37 202 7 minecraft:diorite
execute if score #zs room matches 5 run fill 33 203 7 37 203 7 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -7 44 207 -6 minecraft:calcite
execute if score #zs room matches 5 run fill 44 208 -7 44 208 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -6 32 207 -5 minecraft:calcite
execute if score #zs room matches 5 run fill 31 208 -6 32 208 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 5 29 207 5 minecraft:calcite
execute if score #zs room matches 5 run fill 29 208 5 29 208 5 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 6 30 207 6 minecraft:calcite
execute if score #zs room matches 5 run fill 30 208 6 30 208 6 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 14 51 207 15 minecraft:calcite
execute if score #zs room matches 5 run fill 51 208 14 51 208 15 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 16 50 207 16 minecraft:calcite
execute if score #zs room matches 5 run fill 49 208 16 50 208 16 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -8 46 207 -7 minecraft:diorite
execute if score #zs room matches 5 run fill 45 208 -8 46 208 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -6 45 207 -6 minecraft:diorite
execute if score #zs room matches 5 run fill 45 208 -6 45 208 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 4 31 207 5 minecraft:diorite
execute if score #zs room matches 5 run fill 30 208 4 31 208 5 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 6 29 207 6 minecraft:diorite
execute if score #zs room matches 5 run fill 29 208 6 29 208 6 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 14 50 207 15 minecraft:diorite
execute if score #zs room matches 5 run fill 50 208 14 50 208 15 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 15 49 207 15 minecraft:diorite
execute if score #zs room matches 5 run fill 49 208 15 49 208 15 minecraft:podzol
execute if score #zs room matches 5 run fill 48 199 -15 49 199 -11 minecraft:clay
execute if score #zs room matches 5 run fill 48 200 -15 49 200 -11 minecraft:water
execute if score #zs room matches 5 run fill 47 199 -14 47 199 -11 minecraft:clay
execute if score #zs room matches 5 run fill 47 200 -14 47 200 -11 minecraft:water
execute if score #zs room matches 5 run fill 50 199 -14 50 199 -12 minecraft:clay
execute if score #zs room matches 5 run fill 50 200 -14 50 200 -12 minecraft:water
execute if score #zs room matches 5 run fill 45 199 -13 46 199 -11 minecraft:clay
execute if score #zs room matches 5 run fill 45 200 -13 46 200 -11 minecraft:water
execute if score #zs room matches 5 run fill 55 199 0 58 199 14 minecraft:clay
execute if score #zs room matches 5 run fill 55 200 0 58 200 14 minecraft:water
execute if score #zs room matches 5 run fill 54 199 1 54 199 13 minecraft:clay
execute if score #zs room matches 5 run fill 54 200 1 54 200 13 minecraft:water
execute if score #zs room matches 5 run fill 49 199 2 51 199 4 minecraft:clay
execute if score #zs room matches 5 run fill 49 200 2 51 200 4 minecraft:water
execute if score #zs room matches 5 run fill 48 199 5 50 199 8 minecraft:clay
execute if score #zs room matches 5 run fill 48 200 5 50 200 8 minecraft:water
execute if score #zs room matches 5 run fill 47 199 9 49 199 10 minecraft:clay
execute if score #zs room matches 5 run fill 47 200 9 49 200 10 minecraft:water
execute if score #zs room matches 5 run fill 21 199 10 26 199 14 minecraft:clay
execute if score #zs room matches 5 run fill 21 200 10 26 200 14 minecraft:water
execute if score #zs room matches 5 run fill 27 199 11 27 199 14 minecraft:clay
execute if score #zs room matches 5 run fill 27 200 11 27 200 14 minecraft:water
execute if score #zs room matches 5 run fill 32 199 11 33 199 11 minecraft:clay
execute if score #zs room matches 5 run fill 32 200 11 33 200 11 minecraft:water
execute if score #zs room matches 5 run fill 46 199 11 48 199 11 minecraft:clay
execute if score #zs room matches 5 run fill 46 200 11 48 200 11 minecraft:water
execute if score #zs room matches 5 run fill 45 199 12 47 199 14 minecraft:clay
execute if score #zs room matches 5 run fill 45 200 12 47 200 14 minecraft:water
execute if score #zs room matches 5 run fill 33 199 14 34 199 14 minecraft:clay
execute if score #zs room matches 5 run fill 33 200 14 34 200 14 minecraft:water
execute if score #zs room matches 5 run fill 21 199 15 22 199 18 minecraft:clay
execute if score #zs room matches 5 run fill 21 200 15 22 200 18 minecraft:water
execute if score #zs room matches 5 run fill 32 199 17 33 199 18 minecraft:clay
execute if score #zs room matches 5 run fill 32 200 17 33 200 18 minecraft:water
execute if score #zs room matches 5 run fill 33 200 12 34 200 13 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 32 200 15 33 200 16 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 48 200 -16 48 200 -16 minecraft:sand
execute if score #zs room matches 5 run fill 51 200 -14 51 200 -14 minecraft:sand
execute if score #zs room matches 5 run fill 51 200 -12 51 200 -11 minecraft:sand
execute if score #zs room matches 5 run fill 44 200 -11 44 200 -11 minecraft:sand
execute if score #zs room matches 5 run fill 50 200 -11 50 200 -11 minecraft:sand
execute if score #zs room matches 5 run fill 45 200 -10 47 200 -10 minecraft:sand
execute if score #zs room matches 5 run fill 55 200 -1 58 200 -1 minecraft:sand
execute if score #zs room matches 5 run fill 54 200 0 54 200 0 minecraft:sand
execute if score #zs room matches 5 run fill 53 200 1 53 200 14 minecraft:sand
execute if score #zs room matches 5 run fill 21 200 9 27 200 9 minecraft:sand
execute if score #zs room matches 5 run fill 27 200 10 28 200 10 minecraft:sand
execute if score #zs room matches 5 run fill 54 200 14 54 200 15 minecraft:sand
execute if score #zs room matches 5 run fill 55 200 15 58 200 15 minecraft:sand
execute if score #zs room matches 5 run fill 23 200 18 23 200 18 minecraft:sand
execute if score #zs room matches 5 run setblock 21 200 13 minecraft:seagrass
execute if score #zs room matches 5 run setblock 21 200 16 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 21 200 18 minecraft:seagrass
execute if score #zs room matches 5 run setblock 23 200 11 minecraft:seagrass
execute if score #zs room matches 5 run setblock 26 200 14 minecraft:seagrass
execute if score #zs room matches 5 run setblock 32 200 17 minecraft:seagrass
execute if score #zs room matches 5 run setblock 34 200 14 minecraft:seagrass
execute if score #zs room matches 5 run setblock 45 200 14 minecraft:seagrass
execute if score #zs room matches 5 run setblock 47 200 12 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 48 200 7 minecraft:seagrass
execute if score #zs room matches 5 run setblock 48 200 9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 49 200 -14 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 49 200 -11 minecraft:seagrass
execute if score #zs room matches 5 run setblock 49 200 2 minecraft:seagrass
execute if score #zs room matches 5 run setblock 50 200 -14 minecraft:seagrass
execute if score #zs room matches 5 run setblock 50 200 4 minecraft:seagrass
execute if score #zs room matches 5 run setblock 50 200 8 minecraft:seagrass
execute if score #zs room matches 5 run setblock 51 200 4 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 54 200 8 minecraft:seagrass
execute if score #zs room matches 5 run setblock 54 200 9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 54 200 11 minecraft:seagrass
execute if score #zs room matches 5 run setblock 55 200 1 minecraft:seagrass
execute if score #zs room matches 5 run setblock 55 200 12 minecraft:seagrass
execute if score #zs room matches 5 run setblock 56 200 7 minecraft:seagrass
execute if score #zs room matches 5 run setblock 57 200 2 minecraft:seagrass
execute if score #zs room matches 5 run setblock 57 200 9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 58 200 9 minecraft:seagrass
execute if score #zs room matches 6 positioned 43 202 17 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned 32 202 -10 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 35 201 -14 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 38 201 -6 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 37 203 17 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned 41 201 5 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 37 201 -12 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 51 203 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 54 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 50 201 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 21 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 55 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 35 201 -13 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 44 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 32 201 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 24 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 35 201 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 52 202 0 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 39 201 6 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 26 202 -1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 41 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 35 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 31 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 40 201 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 22 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 44 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 49 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 45 202 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 22 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 42 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 38 201 -1 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 52 204 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 26 204 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 27 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 32 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 48 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 30 203 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 44 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 27 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 29 202 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 53 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 52 201 5 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 run setblock 29 209 5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 29 209 6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 30 209 4 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 30 209 5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 30 209 6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 31 209 -6 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 31 209 -5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 31 209 5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 32 209 -6 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 32 209 -5 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 44 209 -7 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 44 209 -6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 45 209 -8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 45 209 -7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 46 209 -8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 46 209 -7 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 49 209 15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 49 209 16 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 50 209 14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 50 209 15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 51 209 14 minecraft:birch_leaves[persistent=true] keep
return 8
