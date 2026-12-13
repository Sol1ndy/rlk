# 구역 건설 (normal24_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 0 19 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 1 19 208 19 minecraft:air
execute if score #zs room matches 2 run fill 0 209 1 19 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 20 18 208 38 minecraft:air
execute if score #zs room matches 3 run fill 1 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 1 38 208 18 minecraft:air
execute if score #zs room matches 5 run fill 20 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -13 200 17 -9 200 18 minecraft:moss_block
execute if score #zs room matches 5 run fill 27 200 1 28 200 4 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -12 200 13 -9 200 14 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 6 200 6 9 200 8 minecraft:calcite
execute if score #zs room matches 5 run fill -15 200 2 -14 200 5 minecraft:calcite
execute if score #zs room matches 5 run fill 1 200 9 3 200 11 minecraft:moss_block
execute if score #zs room matches 5 run fill 28 200 7 29 200 9 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -5 200 2 -1 200 4 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 0 200 3 2 200 4 minecraft:gravel
execute if score #zs room matches 5 run fill 18 200 1 21 200 2 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 204 2 -20 206 6 minecraft:prismarine
execute if score #zs room matches 5 run fill -20 210 11 -20 210 11 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 201 6 -20 201 9 minecraft:calcite
execute if score #zs room matches 5 run fill -20 210 0 -20 210 1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 206 17 -20 208 17 minecraft:prismarine
execute if score #zs room matches 5 run fill -20 209 0 -15 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -13 209 0 -10 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -7 201 0 -2 201 0 minecraft:calcite
execute if score #zs room matches 5 run fill -9 206 19 -6 206 19 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -10 209 19 -10 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -6 206 19 -5 209 19 minecraft:diorite
execute if score #zs room matches 5 run fill -9 210 19 -8 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -19 205 19 -15 207 19 minecraft:diorite
execute if score #zs room matches 5 run fill -7 210 19 -7 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 9 208 0 10 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 2 210 0 3 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 207 0 3 208 0 minecraft:diorite
execute if score #zs room matches 5 run fill 15 202 0 15 205 0 minecraft:prismarine
execute if score #zs room matches 5 run fill 0 208 28 0 210 31 minecraft:prismarine
execute if score #zs room matches 5 run fill 0 204 25 0 205 29 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 207 30 0 209 35 minecraft:prismarine
execute if score #zs room matches 5 run fill 19 209 28 19 210 28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 210 34 19 210 37 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 204 28 19 205 33 minecraft:diorite
execute if score #zs room matches 5 run fill 19 204 32 19 204 34 minecraft:calcite
execute if score #zs room matches 5 run fill 19 209 36 19 210 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 203 22 19 203 24 minecraft:calcite
execute if score #zs room matches 5 run fill 14 201 39 16 202 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 10 209 39 11 210 39 minecraft:diorite
execute if score #zs room matches 5 run fill 13 209 39 18 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 206 39 5 207 39 minecraft:prismarine
execute if score #zs room matches 5 run fill 39 210 15 39 210 15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 9 39 201 13 minecraft:diorite
execute if score #zs room matches 5 run fill 39 202 0 39 204 2 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 210 4 39 210 5 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 24 209 0 27 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 24 201 0 29 202 0 minecraft:calcite
execute if score #zs room matches 5 run fill 22 207 0 26 209 0 minecraft:calcite
execute if score #zs room matches 5 run fill 22 209 0 27 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 202 0 25 204 0 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 34 209 19 37 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 32 209 19 36 210 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 23 209 19 28 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 26 208 19 30 209 19 minecraft:calcite
execute if score #zs room matches 5 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 5 run fill 0 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 1 19 210 19 minecraft:air
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 18 210 38 minecraft:air
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 1 38 210 18 minecraft:air
execute if score #zs room matches 6 run fill -17 201 1 -17 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 4 34 201 4 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 6 -11 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 7 -11 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 8 -13 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 9 -12 201 9 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 10 34 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 11 29 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 11 35 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 14 5 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 14 19 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 14 32 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 15 3 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 15 8 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 15 18 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 15 22 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 15 31 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 16 2 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 16 9 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 16 17 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 16 23 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 16 34 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 17 1 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 17 9 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 17 16 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 17 23 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 18 0 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 18 10 201 20 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 18 15 201 21 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 18 23 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 0 201 19 0 201 19 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 19 14 201 19 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 21 1 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 21 9 201 22 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 21 18 201 21 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 22 2 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 22 8 201 22 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 23 3 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 24 5 201 24 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 29 8 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 30 4 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 30 9 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 31 2 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 31 10 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 32 1 201 36 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 34 18 201 36 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 36 2 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 37 10 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 38 4 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 38 9 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 34 17 201 34 minecraft:calcite
execute if score #zs room matches 6 run fill 17 202 34 17 202 34 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 5 32 201 5 minecraft:diorite
execute if score #zs room matches 6 run fill 32 202 5 32 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 5 34 201 5 minecraft:diorite
execute if score #zs room matches 6 run fill 34 202 5 34 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 36 17 201 36 minecraft:diorite
execute if score #zs room matches 6 run fill 17 202 36 17 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 1 -18 201 7 minecraft:dirt
execute if score #zs room matches 6 run fill -19 202 1 -18 202 7 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 5 33 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 5 33 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 6 -17 201 7 minecraft:dirt
execute if score #zs room matches 6 run fill -17 202 6 -17 202 7 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 7 -13 201 7 minecraft:dirt
execute if score #zs room matches 6 run fill -16 202 7 -13 202 7 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 15 5 201 16 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 15 5 202 16 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 16 3 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 16 3 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 16 7 201 16 minecraft:dirt
execute if score #zs room matches 6 run fill 6 202 16 7 202 16 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 16 20 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 18 202 16 20 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 17 2 201 21 minecraft:dirt
execute if score #zs room matches 6 run fill 2 202 17 2 202 21 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 17 8 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 7 202 17 8 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 17 17 201 20 minecraft:dirt
execute if score #zs room matches 6 run fill 17 202 17 17 202 20 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 17 21 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 17 21 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 18 1 201 20 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 18 1 202 20 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 18 9 201 20 minecraft:dirt
execute if score #zs room matches 6 run fill 8 202 18 9 202 20 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 18 16 201 20 minecraft:dirt
execute if score #zs room matches 6 run fill 16 202 18 16 202 20 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 18 22 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 22 202 18 22 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 19 19 201 19 minecraft:dirt
execute if score #zs room matches 6 run fill 18 202 19 19 202 19 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 20 18 201 20 minecraft:dirt
execute if score #zs room matches 6 run fill 18 202 20 18 202 20 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 21 3 201 22 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 21 3 202 22 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 21 8 201 21 minecraft:dirt
execute if score #zs room matches 6 run fill 7 202 21 8 202 21 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 22 7 201 22 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 22 7 202 22 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 23 6 201 23 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 23 6 202 23 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 30 7 201 31 minecraft:dirt
execute if score #zs room matches 6 run fill 5 202 30 7 202 31 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 31 4 201 31 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 31 4 202 31 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 31 9 201 31 minecraft:dirt
execute if score #zs room matches 6 run fill 8 202 31 9 202 31 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 32 3 201 37 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 32 3 202 37 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 33 2 201 35 minecraft:dirt
execute if score #zs room matches 6 run fill 2 202 33 2 202 35 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 35 17 201 35 minecraft:dirt
execute if score #zs room matches 6 run fill 17 202 35 17 202 35 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 37 9 201 37 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 37 9 202 37 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 38 7 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 5 202 38 7 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 6 32 202 9 minecraft:calcite
execute if score #zs room matches 6 run fill 31 203 6 32 203 9 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 8 35 202 9 minecraft:calcite
execute if score #zs room matches 6 run fill 33 203 8 35 203 9 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 32 11 202 36 minecraft:calcite
execute if score #zs room matches 6 run fill 9 203 32 11 203 36 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 32 16 202 35 minecraft:calcite
execute if score #zs room matches 6 run fill 15 203 32 16 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 34 14 202 35 minecraft:calcite
execute if score #zs room matches 6 run fill 12 203 34 14 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 6 35 202 7 minecraft:diorite
execute if score #zs room matches 6 run fill 33 203 6 35 203 7 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 32 14 202 33 minecraft:diorite
execute if score #zs room matches 6 run fill 12 203 32 14 203 33 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 36 16 202 36 minecraft:diorite
execute if score #zs room matches 6 run fill 12 203 36 16 203 36 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 17 6 202 21 minecraft:dirt
execute if score #zs room matches 6 run fill 4 203 17 6 203 21 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 18 3 202 20 minecraft:dirt
execute if score #zs room matches 6 run fill 3 203 18 3 203 20 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 18 7 202 20 minecraft:dirt
execute if score #zs room matches 6 run fill 7 203 18 7 203 20 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 32 8 202 36 minecraft:dirt
execute if score #zs room matches 6 run fill 4 203 32 8 203 36 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 3 10 205 4 minecraft:calcite
execute if score #zs room matches 6 run fill 9 206 3 10 206 4 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 7 -5 206 9 minecraft:diorite
execute if score #zs room matches 6 run fill -5 207 7 -5 207 9 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 8 -6 206 8 minecraft:diorite
execute if score #zs room matches 6 run fill -6 207 8 -6 207 8 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 8 -4 206 8 minecraft:diorite
execute if score #zs room matches 6 run fill -4 207 8 -4 207 8 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 23 8 206 24 minecraft:diorite
execute if score #zs room matches 6 run fill 7 207 23 8 207 24 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 24 6 206 25 minecraft:diorite
execute if score #zs room matches 6 run fill 6 207 24 6 207 25 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 25 7 206 25 minecraft:diorite
execute if score #zs room matches 6 run fill 7 207 25 7 207 25 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 14 34 207 15 minecraft:calcite
execute if score #zs room matches 7 run fill 33 208 14 34 208 15 minecraft:podzol
execute if score #zs room matches 7 run fill 32 201 15 32 207 15 minecraft:calcite
execute if score #zs room matches 7 run fill 32 208 15 32 208 15 minecraft:podzol
execute if score #zs room matches 7 run fill 33 201 16 33 207 16 minecraft:calcite
execute if score #zs room matches 7 run fill 33 208 16 33 208 16 minecraft:podzol
execute if score #zs room matches 7 run fill -7 201 17 -7 207 18 minecraft:calcite
execute if score #zs room matches 7 run fill -7 208 17 -7 208 18 minecraft:podzol
execute if score #zs room matches 7 run fill -6 201 18 -2 207 18 minecraft:calcite
execute if score #zs room matches 7 run fill -6 208 18 -2 208 18 minecraft:podzol
execute if score #zs room matches 7 run fill 32 201 16 32 207 16 minecraft:diorite
execute if score #zs room matches 7 run fill 32 208 16 32 208 16 minecraft:podzol
execute if score #zs room matches 7 run fill -6 201 17 -2 207 17 minecraft:diorite
execute if score #zs room matches 7 run fill -6 208 17 -2 208 17 minecraft:podzol
execute if score #zs room matches 7 run fill 25 199 1 34 199 3 minecraft:clay
execute if score #zs room matches 7 run fill 25 200 1 34 200 3 minecraft:water
execute if score #zs room matches 7 run fill 20 199 3 24 199 5 minecraft:clay
execute if score #zs room matches 7 run fill 20 200 3 24 200 5 minecraft:water
execute if score #zs room matches 7 run fill 25 199 4 31 199 5 minecraft:clay
execute if score #zs room matches 7 run fill 25 200 4 31 200 5 minecraft:water
execute if score #zs room matches 7 run fill 15 199 6 19 199 13 minecraft:clay
execute if score #zs room matches 7 run fill 15 200 6 19 200 13 minecraft:water
execute if score #zs room matches 7 run fill 0 199 8 0 199 9 minecraft:clay
execute if score #zs room matches 7 run fill 0 200 8 0 200 9 minecraft:water
execute if score #zs room matches 7 run fill -15 199 9 -14 199 11 minecraft:clay
execute if score #zs room matches 7 run fill -15 200 9 -14 200 11 minecraft:water
execute if score #zs room matches 7 run fill 1 199 9 1 199 10 minecraft:clay
execute if score #zs room matches 7 run fill 1 200 9 1 200 10 minecraft:water
execute if score #zs room matches 7 run fill 2 199 10 4 199 11 minecraft:clay
execute if score #zs room matches 7 run fill 2 200 10 4 200 11 minecraft:water
execute if score #zs room matches 7 run fill 5 199 11 5 199 12 minecraft:clay
execute if score #zs room matches 7 run fill 5 200 11 5 200 12 minecraft:water
execute if score #zs room matches 7 run fill -16 199 12 -15 199 15 minecraft:clay
execute if score #zs room matches 7 run fill -16 200 12 -15 200 15 minecraft:water
execute if score #zs room matches 7 run fill 15 199 14 18 199 14 minecraft:clay
execute if score #zs room matches 7 run fill 15 200 14 18 200 14 minecraft:water
execute if score #zs room matches 7 run fill 13 199 15 15 199 15 minecraft:clay
execute if score #zs room matches 7 run fill 13 200 15 15 200 15 minecraft:water
execute if score #zs room matches 7 run fill -15 199 18 -14 199 18 minecraft:clay
execute if score #zs room matches 7 run fill -15 200 18 -14 200 18 minecraft:water
execute if score #zs room matches 7 run fill 14 199 22 15 199 23 minecraft:clay
execute if score #zs room matches 7 run fill 14 200 22 15 200 23 minecraft:water
execute if score #zs room matches 7 run fill 15 199 24 16 199 31 minecraft:clay
execute if score #zs room matches 7 run fill 15 200 24 16 200 31 minecraft:water
execute if score #zs room matches 7 run fill 14 199 26 14 199 31 minecraft:clay
execute if score #zs room matches 7 run fill 14 200 26 14 200 31 minecraft:water
execute if score #zs room matches 7 run fill 17 199 26 18 199 33 minecraft:clay
execute if score #zs room matches 7 run fill 17 200 26 18 200 33 minecraft:water
execute if score #zs room matches 7 run fill 13 199 27 13 199 31 minecraft:clay
execute if score #zs room matches 7 run fill 13 200 27 13 200 31 minecraft:water
execute if score #zs room matches 7 run fill -16 200 16 -15 200 17 minecraft:spruce_planks
execute if score #zs room matches 7 run fill 24 200 1 24 200 2 minecraft:sand
execute if score #zs room matches 7 run fill 35 200 1 35 200 4 minecraft:sand
execute if score #zs room matches 7 run fill 14 200 5 19 200 5 minecraft:sand
execute if score #zs room matches 7 run fill 20 200 6 20 200 14 minecraft:sand
execute if score #zs room matches 7 run fill 12 200 16 14 200 16 minecraft:sand
execute if score #zs room matches 7 run fill 13 200 25 14 200 25 minecraft:sand
execute if score #zs room matches 7 run fill 17 200 25 18 200 25 minecraft:sand
execute if score #zs room matches 7 run fill 12 200 26 13 200 26 minecraft:sand
execute if score #zs room matches 7 run fill 12 200 27 12 200 31 minecraft:sand
execute if score #zs room matches 7 run setblock -16 200 14 minecraft:seagrass
execute if score #zs room matches 7 run setblock -15 200 11 minecraft:seagrass
execute if score #zs room matches 7 run setblock -15 200 14 minecraft:seagrass
execute if score #zs room matches 7 run setblock 0 200 8 minecraft:seagrass
execute if score #zs room matches 7 run setblock 0 200 9 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 7 run setblock 1 200 10 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 7 run setblock 5 200 11 minecraft:seagrass
execute if score #zs room matches 7 run setblock 14 200 28 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 7 run setblock 15 200 9 minecraft:seagrass
execute if score #zs room matches 7 run setblock 15 200 10 minecraft:seagrass
execute if score #zs room matches 7 run setblock 15 200 23 minecraft:seagrass
execute if score #zs room matches 7 run setblock 16 200 6 minecraft:seagrass
execute if score #zs room matches 7 run setblock 16 200 28 minecraft:seagrass
execute if score #zs room matches 7 run setblock 17 200 7 minecraft:seagrass
execute if score #zs room matches 7 run setblock 17 200 14 minecraft:seagrass
execute if score #zs room matches 7 run setblock 19 200 6 minecraft:seagrass
execute if score #zs room matches 7 run setblock 19 200 8 minecraft:seagrass
execute if score #zs room matches 7 run setblock 19 200 13 minecraft:seagrass
execute if score #zs room matches 7 run setblock 20 200 5 minecraft:seagrass
execute if score #zs room matches 7 run setblock 23 200 5 minecraft:seagrass
execute if score #zs room matches 7 run setblock 27 200 1 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock 27 200 5 minecraft:seagrass
execute if score #zs room matches 7 run setblock 28 200 3 minecraft:seagrass
execute if score #zs room matches 7 run setblock 30 200 1 minecraft:seagrass
execute if score #zs room matches 7 run setblock 30 200 4 minecraft:seagrass
execute if score #zs room matches 7 positioned 1 202 25 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -19 201 9 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned -19 203 4 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned -10 201 14 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned -13 202 6 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 12 201 5 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 2 201 6 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned 12 201 17 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 6 204 32 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 24 201 8 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 29 202 11 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 7 positioned 4 201 1 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned -5 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 31 204 6 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 3 201 27 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 10 204 34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 10 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 12 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 5 203 38 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -12 201 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 23 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 8 201 25 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 6 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 33 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -8 201 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -9 201 1 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -4 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 15 202 20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -1 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 35 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 16 204 34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 34 202 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -7 201 3 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 36 201 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -17 201 17 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -18 203 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -14 201 2 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 14 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 33 203 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 29 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -13 201 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -11 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -5 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 run setblock -7 209 17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -7 209 18 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -6 209 17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -6 209 18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -5 208 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -5 209 17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -5 209 18 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -4 209 17 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -4 209 18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -3 209 18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -2 209 17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 6 208 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 6 208 25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 7 208 23 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 7 208 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 7 208 25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 8 208 24 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 9 207 3 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 9 207 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 32 209 16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 33 209 14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 33 209 15 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 33 209 16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 34 209 14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned -8 201 12 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 8 positioned 24 201 13 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 8 positioned 25 201 12 run function rlk:room/prop/p_grass
return 8
