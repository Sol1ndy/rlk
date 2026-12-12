# 구역 건설 (normal14_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 5 run fill 22 200 8 26 200 9 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 45 200 9 49 200 10 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 26 200 -6 29 200 -5 minecraft:calcite
execute if score #zs room matches 5 run fill 42 200 15 45 200 18 minecraft:gravel
execute if score #zs room matches 5 run fill 54 200 -16 56 200 -14 minecraft:calcite
execute if score #zs room matches 5 run fill 20 205 -8 20 208 -4 minecraft:diorite
execute if score #zs room matches 5 run fill 20 210 -18 20 210 -16 minecraft:diorite
execute if score #zs room matches 5 run fill 20 209 -19 20 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -9 20 210 -4 minecraft:calcite
execute if score #zs room matches 5 run fill 32 210 -20 37 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 37 209 -20 39 210 -20 minecraft:diorite
execute if score #zs room matches 5 run fill 27 210 -20 30 210 -20 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 32 205 -20 37 205 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 32 204 -20 32 207 -20 minecraft:prismarine
execute if score #zs room matches 5 run fill 33 205 -20 35 208 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 20 201 2 20 202 6 minecraft:calcite
execute if score #zs room matches 5 run fill 20 201 8 20 204 8 minecraft:calcite
execute if score #zs room matches 5 run fill 20 204 0 20 207 5 minecraft:prismarine
execute if score #zs room matches 5 run fill 20 205 17 20 208 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 28 208 19 31 210 19 minecraft:calcite
execute if score #zs room matches 5 run fill 24 210 19 24 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 32 207 19 32 207 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 26 209 19 31 210 19 minecraft:diorite
execute if score #zs room matches 5 run fill 59 209 -2 59 210 -2 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 204 -20 59 205 -15 minecraft:prismarine
execute if score #zs room matches 5 run fill 59 209 -13 59 210 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 56 206 -20 56 208 -20 minecraft:prismarine
execute if score #zs room matches 5 run fill 52 201 -20 53 202 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 58 204 -20 59 205 -20 minecraft:prismarine
execute if score #zs room matches 5 run fill 41 208 -20 46 208 -20 minecraft:diorite
execute if score #zs room matches 5 run fill 54 209 -20 57 210 -20 minecraft:diorite
execute if score #zs room matches 5 run fill 59 210 7 59 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 8 59 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 2 59 209 4 minecraft:moss_block
execute if score #zs room matches 5 run fill 50 210 19 53 210 19 minecraft:diorite
execute if score #zs room matches 5 run fill 50 209 19 50 210 19 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 47 210 19 52 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 54 210 19 57 210 19 minecraft:calcite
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
execute if score #zs room matches 5 run fill 37 201 -19 37 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -18 36 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -18 39 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -18 41 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -17 35 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -17 40 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -17 42 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -16 33 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -16 39 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -15 32 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -14 30 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -13 31 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -13 55 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -12 32 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -12 47 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -11 48 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -10 33 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -10 47 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -9 35 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -8 37 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -8 45 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -7 38 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -7 44 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -7 46 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -6 32 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -5 31 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -5 43 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -4 30 201 0 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -4 35 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 0 32 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 1 33 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 2 34 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 3 50 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 4 58 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 7 30 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 7 51 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 8 53 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 9 52 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 11 31 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 11 56 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 12 29 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 12 57 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 13 28 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 13 35 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 14 27 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 14 35 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 15 58 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 17 28 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 17 34 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 18 29 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 18 33 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -12 53 201 -12 minecraft:calcite
execute if score #zs room matches 5 run fill 53 202 -12 53 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 5 51 201 5 minecraft:calcite
execute if score #zs room matches 5 run fill 51 202 5 51 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 7 31 201 7 minecraft:calcite
execute if score #zs room matches 5 run fill 31 202 7 31 202 7 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 9 31 201 9 minecraft:calcite
execute if score #zs room matches 5 run fill 31 202 9 31 202 9 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -12 55 201 -12 minecraft:diorite
execute if score #zs room matches 5 run fill 55 202 -12 55 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 3 51 201 3 minecraft:diorite
execute if score #zs room matches 5 run fill 51 202 3 51 202 3 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -17 36 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -17 36 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -16 35 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 -16 35 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -16 38 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 -16 38 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -15 33 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -15 33 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -15 41 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 -15 41 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -13 32 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -13 32 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -12 42 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 42 202 -12 42 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -12 54 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill 54 202 -12 54 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -11 45 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill 43 202 -11 45 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -8 38 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -8 38 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -8 44 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill 43 202 -8 44 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -7 43 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 43 202 -7 43 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -5 35 201 -5 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 -5 35 202 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -4 34 201 0 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -4 34 202 0 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -3 32 201 -1 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -3 32 202 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 1 34 201 1 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 1 34 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 4 51 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill 51 202 4 51 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 6 58 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 57 202 6 58 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 8 31 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 8 31 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 8 56 201 10 minecraft:dirt
execute if score #zs room matches 5 run fill 54 202 8 56 202 10 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 9 53 201 10 minecraft:dirt
execute if score #zs room matches 5 run fill 53 202 9 53 202 10 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 12 31 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 12 31 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 12 58 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 58 202 12 58 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 13 29 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 13 29 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 13 33 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 13 33 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 14 28 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 14 28 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 14 31 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 14 31 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 14 34 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 14 34 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 16 30 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 16 30 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 18 30 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 18 30 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 18 32 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 18 32 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -11 53 202 -11 minecraft:calcite
execute if score #zs room matches 5 run fill 53 203 -11 53 203 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 4 53 202 7 minecraft:calcite
execute if score #zs room matches 5 run fill 52 203 4 53 203 7 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 6 56 202 7 minecraft:calcite
execute if score #zs room matches 5 run fill 54 203 6 56 203 7 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 7 32 202 9 minecraft:calcite
execute if score #zs room matches 5 run fill 32 203 7 32 203 9 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 7 39 202 12 minecraft:calcite
execute if score #zs room matches 5 run fill 39 203 7 39 203 12 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 8 38 202 11 minecraft:calcite
execute if score #zs room matches 5 run fill 33 203 8 38 203 11 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 12 35 202 12 minecraft:calcite
execute if score #zs room matches 5 run fill 33 203 12 35 203 12 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -11 55 202 -11 minecraft:diorite
execute if score #zs room matches 5 run fill 55 203 -11 55 203 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 2 56 202 3 minecraft:diorite
execute if score #zs room matches 5 run fill 52 203 2 56 203 3 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 4 56 202 5 minecraft:diorite
execute if score #zs room matches 5 run fill 54 203 4 56 203 5 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 7 38 202 7 minecraft:diorite
execute if score #zs room matches 5 run fill 33 203 7 38 203 7 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 10 32 202 12 minecraft:diorite
execute if score #zs room matches 5 run fill 32 203 10 32 203 12 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 12 38 202 12 minecraft:diorite
execute if score #zs room matches 5 run fill 36 203 12 38 203 12 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -11 54 202 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 54 203 -11 54 203 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -10 56 203 -7 minecraft:calcite
execute if score #zs room matches 5 run fill 52 204 -10 56 204 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -6 56 203 -6 minecraft:calcite
execute if score #zs room matches 5 run fill 54 204 -6 56 204 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -6 53 203 -6 minecraft:diorite
execute if score #zs room matches 5 run fill 52 204 -6 53 204 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -19 36 207 -19 minecraft:calcite
execute if score #zs room matches 5 run fill 34 208 -19 36 208 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -15 26 207 -15 minecraft:calcite
execute if score #zs room matches 5 run fill 26 208 -15 26 208 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -14 27 207 -14 minecraft:calcite
execute if score #zs room matches 5 run fill 27 208 -14 27 208 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 14 30 207 15 minecraft:calcite
execute if score #zs room matches 5 run fill 30 208 14 30 208 15 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -16 27 207 -15 minecraft:diorite
execute if score #zs room matches 5 run fill 27 208 -16 27 208 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -15 28 207 -15 minecraft:diorite
execute if score #zs room matches 5 run fill 28 208 -15 28 208 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 14 29 207 15 minecraft:diorite
execute if score #zs room matches 5 run fill 29 208 14 29 208 15 minecraft:podzol
execute if score #zs room matches 5 run fill 49 199 -12 49 199 -1 minecraft:clay
execute if score #zs room matches 5 run fill 49 200 -12 49 200 -1 minecraft:water
execute if score #zs room matches 5 run fill 50 199 -11 50 199 -1 minecraft:clay
execute if score #zs room matches 5 run fill 50 200 -11 50 200 -1 minecraft:water
execute if score #zs room matches 5 run fill 48 199 -10 48 199 -1 minecraft:clay
execute if score #zs room matches 5 run fill 48 200 -10 48 200 -1 minecraft:water
execute if score #zs room matches 5 run fill 51 199 -10 51 199 -1 minecraft:clay
execute if score #zs room matches 5 run fill 51 200 -10 51 200 -1 minecraft:water
execute if score #zs room matches 5 run fill 47 199 -7 47 199 -1 minecraft:clay
execute if score #zs room matches 5 run fill 47 200 -7 47 200 -1 minecraft:water
execute if score #zs room matches 5 run fill 46 199 -6 46 199 -1 minecraft:clay
execute if score #zs room matches 5 run fill 46 200 -6 46 200 -1 minecraft:water
execute if score #zs room matches 5 run fill 45 199 -5 45 199 -1 minecraft:clay
execute if score #zs room matches 5 run fill 45 200 -5 45 200 -1 minecraft:water
execute if score #zs room matches 5 run fill 52 199 -5 53 199 -1 minecraft:clay
execute if score #zs room matches 5 run fill 52 200 -5 53 200 -1 minecraft:water
execute if score #zs room matches 5 run fill 28 199 -4 29 199 1 minecraft:clay
execute if score #zs room matches 5 run fill 28 200 -4 29 200 1 minecraft:water
execute if score #zs room matches 5 run fill 27 199 -3 27 199 -1 minecraft:clay
execute if score #zs room matches 5 run fill 27 200 -3 27 200 -1 minecraft:water
execute if score #zs room matches 5 run fill 29 199 2 30 199 2 minecraft:clay
execute if score #zs room matches 5 run fill 29 200 2 30 200 2 minecraft:water
execute if score #zs room matches 5 run fill 30 199 3 31 199 4 minecraft:clay
execute if score #zs room matches 5 run fill 30 200 3 31 200 4 minecraft:water
execute if score #zs room matches 5 run fill 26 199 5 27 199 12 minecraft:clay
execute if score #zs room matches 5 run fill 26 200 5 27 200 12 minecraft:water
execute if score #zs room matches 5 run fill 31 199 5 32 199 6 minecraft:clay
execute if score #zs room matches 5 run fill 31 200 5 32 200 6 minecraft:water
execute if score #zs room matches 5 run fill 45 199 12 56 199 18 minecraft:clay
execute if score #zs room matches 5 run fill 45 200 12 56 200 18 minecraft:water
execute if score #zs room matches 5 run fill 26 199 13 26 199 14 minecraft:clay
execute if score #zs room matches 5 run fill 26 200 13 26 200 14 minecraft:water
execute if score #zs room matches 5 run fill 44 199 13 44 199 18 minecraft:clay
execute if score #zs room matches 5 run fill 44 200 13 44 200 18 minecraft:water
execute if score #zs room matches 5 run fill 57 199 17 58 199 18 minecraft:clay
execute if score #zs room matches 5 run fill 57 200 17 58 200 18 minecraft:water
execute if score #zs room matches 5 run fill 48 200 -12 48 200 -12 minecraft:sand
execute if score #zs room matches 5 run fill 51 200 -11 52 200 -11 minecraft:sand
execute if score #zs room matches 5 run fill 27 200 -5 30 200 -5 minecraft:sand
execute if score #zs room matches 5 run fill 54 200 -5 54 200 0 minecraft:sand
execute if score #zs room matches 5 run fill 26 200 -4 27 200 -4 minecraft:sand
execute if score #zs room matches 5 run fill 26 200 -3 26 200 0 minecraft:sand
execute if score #zs room matches 5 run fill 27 200 0 27 200 0 minecraft:sand
execute if score #zs room matches 5 run fill 45 200 0 53 200 0 minecraft:sand
execute if score #zs room matches 5 run fill 26 200 4 28 200 4 minecraft:sand
execute if score #zs room matches 5 run fill 28 200 5 28 200 11 minecraft:sand
execute if score #zs room matches 5 run fill 44 200 11 50 200 11 minecraft:sand
execute if score #zs room matches 5 run fill 43 200 12 44 200 12 minecraft:sand
execute if score #zs room matches 5 run fill 43 200 13 43 200 18 minecraft:sand
execute if score #zs room matches 5 run fill 26 200 15 26 200 15 minecraft:sand
execute if score #zs room matches 5 run setblock 26 200 13 minecraft:seagrass
execute if score #zs room matches 5 run setblock 27 200 -2 minecraft:seagrass
execute if score #zs room matches 5 run setblock 28 200 -2 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 29 200 -2 minecraft:seagrass
execute if score #zs room matches 5 run setblock 45 200 -4 minecraft:seagrass
execute if score #zs room matches 5 run setblock 46 200 17 minecraft:seagrass
execute if score #zs room matches 5 run setblock 47 200 -7 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 48 200 -9 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 51 200 -8 minecraft:seagrass
execute if score #zs room matches 5 run setblock 51 200 15 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 53 200 -2 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 53 200 15 minecraft:seagrass
execute if score #zs room matches 5 run setblock 54 200 18 minecraft:seagrass
execute if score #zs room matches 5 run setblock 55 200 17 minecraft:seagrass
execute if score #zs room matches 5 run setblock 57 200 17 minecraft:seagrass
execute if score #zs room matches 6 positioned 49 201 -16 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 49 201 -19 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 25 201 1 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 25 201 -10 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 7 positioned 26 201 -8 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 52 204 5 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 34 202 -6 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 37 203 -15 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 38 201 6 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 7 positioned 58 201 -11 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 34 204 9 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 55 203 8 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 32 202 -11 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 42 203 -11 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 7 positioned 49 201 2 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 44 201 -15 run function rlk:room/prop/fo_bench
execute if score #zs room matches 7 positioned 44 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 42 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 35 202 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 47 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 41 202 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 56 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 57 202 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 57 203 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 39 202 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 41 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 22 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 41 203 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 49 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 32 203 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 56 204 6 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 23 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 22 201 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 50 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 23 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 35 202 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 53 203 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 44 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 22 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 50 201 -16 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 23 201 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 22 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 42 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 32 204 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 25 201 -11 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 46 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 34 203 0 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 47 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 29 201 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 38 202 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 run setblock 26 209 -15 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 27 209 -15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 35 209 -19 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 36 209 -19 minecraft:short_grass keep
return 8
