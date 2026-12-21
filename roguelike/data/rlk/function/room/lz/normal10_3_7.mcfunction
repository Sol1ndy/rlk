# 구역 건설 (normal10_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 19 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 19 208 18 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 19 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -1 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -19 38 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 0 38 208 19 minecraft:air
execute if score #zs room matches 3 run fill 20 209 0 38 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 5 run fill 21 201 20 38 208 38 minecraft:air
execute if score #zs room matches 5 run fill 21 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 29 200 36 31 200 37 minecraft:moss_block
execute if score #zs room matches 5 run fill 6 200 5 10 200 8 minecraft:calcite
execute if score #zs room matches 5 run fill 16 200 13 17 200 16 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 24 200 37 25 200 38 minecraft:moss_block
execute if score #zs room matches 5 run fill 34 200 9 38 200 10 minecraft:moss_block
execute if score #zs room matches 5 run fill 5 200 2 8 200 3 minecraft:gravel
execute if score #zs room matches 5 run fill 21 200 35 25 200 36 minecraft:gravel
execute if score #zs room matches 5 run fill 0 202 11 0 202 11 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 205 15 0 205 17 minecraft:calcite
execute if score #zs room matches 5 run fill 0 209 1 0 210 3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 13 0 210 14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 2 0 210 3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 5 0 210 9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 207 0 9 207 0 minecraft:prismarine
execute if score #zs room matches 5 run fill 3 210 0 3 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 1 207 0 1 210 0 minecraft:diorite
execute if score #zs room matches 5 run fill 13 208 19 16 210 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 6 201 19 11 201 19 minecraft:diorite
execute if score #zs room matches 5 run fill 2 203 19 4 203 19 minecraft:calcite
execute if score #zs room matches 5 run fill 20 210 -18 20 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -16 20 210 -16 minecraft:calcite
execute if score #zs room matches 5 run fill 20 209 -12 20 210 -10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 205 -6 39 207 -4 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 204 -17 39 207 -15 minecraft:diorite
execute if score #zs room matches 5 run fill 39 205 -15 39 205 -12 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 39 210 -10 39 210 -5 minecraft:calcite
execute if score #zs room matches 5 run fill 39 208 -20 39 208 -17 minecraft:diorite
execute if score #zs room matches 5 run fill 39 206 -20 39 207 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 30 204 -20 31 205 -20 minecraft:diorite
execute if score #zs room matches 5 run fill 34 210 -20 34 210 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 22 203 -20 23 204 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 29 202 -20 32 204 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 39 209 14 39 210 17 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 209 12 39 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 9 39 210 12 minecraft:diorite
execute if score #zs room matches 5 run fill 39 207 9 39 209 12 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 39 210 10 39 210 15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 12 39 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 205 38 20 207 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 203 27 20 203 32 minecraft:diorite
execute if score #zs room matches 5 run fill 20 210 24 20 210 26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 207 20 20 210 20 minecraft:diorite
execute if score #zs room matches 5 run fill 20 210 34 20 210 36 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 209 31 39 210 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 207 32 39 210 36 minecraft:calcite
execute if score #zs room matches 5 run fill 39 207 23 39 208 28 minecraft:diorite
execute if score #zs room matches 5 run fill 39 201 31 39 203 32 minecraft:prismarine
execute if score #zs room matches 5 run fill 35 201 39 37 203 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 26 201 39 31 204 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 36 206 39 39 206 39 minecraft:prismarine
execute if score #zs room matches 5 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 19 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 1 19 210 18 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 38 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 0 38 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 38 210 38 minecraft:air
execute if score #zs room matches 5 run fill 22 201 -9 23 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -8 21 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -8 31 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -7 31 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -6 31 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -4 28 201 0 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -2 27 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -1 30 201 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 0 29 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 4 14 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 4 28 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 5 17 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 5 27 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 6 18 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 6 25 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 10 24 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 12 23 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 13 22 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 13 35 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 14 21 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 14 37 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 15 34 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 15 38 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 16 29 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 16 37 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 17 27 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 18 29 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 19 37 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 20 30 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 26 30 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 27 38 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 28 35 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 29 34 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 30 35 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 31 35 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 32 37 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 33 38 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -8 23 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 22 202 -8 23 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -7 21 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 -7 21 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -7 25 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 24 202 -7 25 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -6 26 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 -6 26 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -5 26 201 0 minecraft:dirt
execute if score #zs room matches 5 run fill 26 202 -5 26 202 0 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -4 27 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -4 27 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -2 21 201 -1 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 -2 21 202 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -2 25 201 -1 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 -2 25 202 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -1 27 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -1 27 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 0 20 201 0 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 0 20 202 0 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 1 19 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill 18 202 1 19 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 1 28 201 3 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 1 28 202 3 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 4 17 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill 15 202 4 17 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 4 20 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 4 20 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 4 26 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill 26 202 4 26 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 5 18 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill 18 202 5 18 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 5 21 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 5 21 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 5 25 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 5 25 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 6 19 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 6 19 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 6 24 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill 22 202 6 24 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 7 24 201 9 minecraft:dirt
execute if score #zs room matches 5 run fill 23 202 7 24 202 9 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 10 23 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 22 202 10 23 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 11 21 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 11 21 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 12 20 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 12 20 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 12 22 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill 22 202 12 22 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 16 36 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 16 36 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 18 37 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 18 37 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 19 30 201 19 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 19 30 202 19 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 28 38 201 31 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 28 38 202 31 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 29 35 201 29 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 29 35 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 32 38 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 32 38 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -6 24 202 5 minecraft:dirt
execute if score #zs room matches 5 run fill 22 203 -6 24 203 5 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -5 21 202 -3 minecraft:dirt
execute if score #zs room matches 5 run fill 21 203 -5 21 203 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -5 25 202 -3 minecraft:dirt
execute if score #zs room matches 5 run fill 25 203 -5 25 203 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 0 21 202 4 minecraft:dirt
execute if score #zs room matches 5 run fill 21 203 0 21 203 4 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 0 25 202 4 minecraft:dirt
execute if score #zs room matches 5 run fill 25 203 0 25 203 4 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 1 20 202 3 minecraft:dirt
execute if score #zs room matches 5 run fill 20 203 1 20 203 3 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 1 26 202 3 minecraft:dirt
execute if score #zs room matches 5 run fill 26 203 1 26 203 3 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 5 20 202 5 minecraft:dirt
execute if score #zs room matches 5 run fill 19 203 5 20 203 5 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 6 21 202 10 minecraft:dirt
execute if score #zs room matches 5 run fill 20 203 6 21 203 10 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 7 22 202 9 minecraft:dirt
execute if score #zs room matches 5 run fill 22 203 7 22 203 9 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 11 20 202 11 minecraft:dirt
execute if score #zs room matches 5 run fill 20 203 11 20 203 11 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 10 8 205 11 minecraft:diorite
execute if score #zs room matches 5 run fill 7 206 10 8 206 11 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 2 33 206 3 minecraft:calcite
execute if score #zs room matches 5 run fill 33 207 2 33 207 3 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 2 32 206 4 minecraft:diorite
execute if score #zs room matches 5 run fill 32 207 2 32 207 4 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 3 31 206 4 minecraft:diorite
execute if score #zs room matches 5 run fill 31 207 3 31 207 4 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -6 28 207 -5 minecraft:calcite
execute if score #zs room matches 5 run fill 27 208 -6 28 208 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 1 17 207 1 minecraft:calcite
execute if score #zs room matches 5 run fill 13 208 1 17 208 1 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 2 17 207 3 minecraft:calcite
execute if score #zs room matches 5 run fill 15 208 2 17 208 3 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 2 14 207 3 minecraft:diorite
execute if score #zs room matches 5 run fill 13 208 2 14 208 3 minecraft:podzol
execute if score #zs room matches 5 run fill 11 186 7 16 199 19 minecraft:stone
execute if score #zs room matches 5 run fill 23 186 19 27 199 23 minecraft:stone
execute if score #zs room matches 5 run fill 23 186 25 27 199 31 minecraft:stone
execute if score #zs room matches 5 run fill 23 186 33 27 199 39 minecraft:stone
execute if score #zs room matches 6 run fill 12 186 8 15 186 18 minecraft:clay
execute if score #zs room matches 7 run fill 12 187 8 15 188 18 minecraft:water
execute if score #zs room matches 8 run fill 12 189 8 15 201 18 minecraft:air
execute if score #zs room matches 9 run fill 24 186 20 26 186 22 minecraft:clay
execute if score #zs room matches 9 run fill 24 187 20 26 188 22 minecraft:water
execute if score #zs room matches 9 run fill 24 189 20 26 201 22 minecraft:air
execute if score #zs room matches 9 run fill 24 186 26 26 186 30 minecraft:clay
execute if score #zs room matches 9 run fill 24 187 26 26 188 30 minecraft:water
execute if score #zs room matches 9 run fill 24 189 26 26 201 30 minecraft:air
execute if score #zs room matches 9 run fill 24 186 34 26 186 38 minecraft:clay
execute if score #zs room matches 9 run fill 24 187 34 26 188 38 minecraft:water
execute if score #zs room matches 10 run fill 24 189 34 26 201 38 minecraft:air
execute if score #zs room matches 10 run fill 34 199 -9 38 199 -6 minecraft:clay
execute if score #zs room matches 10 run fill 34 200 -9 38 200 -6 minecraft:water
execute if score #zs room matches 10 run fill 33 199 -8 33 199 -6 minecraft:clay
execute if score #zs room matches 10 run fill 33 200 -8 33 200 -6 minecraft:water
execute if score #zs room matches 10 run fill 36 199 -5 38 199 -5 minecraft:clay
execute if score #zs room matches 10 run fill 36 200 -5 38 200 -5 minecraft:water
execute if score #zs room matches 10 run fill 32 199 -3 33 199 -3 minecraft:clay
execute if score #zs room matches 10 run fill 32 200 -3 33 200 -3 minecraft:water
execute if score #zs room matches 10 run fill 9 199 1 10 199 1 minecraft:clay
execute if score #zs room matches 10 run fill 9 200 1 10 200 1 minecraft:water
execute if score #zs room matches 10 run fill 9 199 4 10 199 5 minecraft:clay
execute if score #zs room matches 10 run fill 9 200 4 10 200 5 minecraft:water
execute if score #zs room matches 10 run fill 35 199 4 38 199 12 minecraft:clay
execute if score #zs room matches 10 run fill 35 200 4 38 200 12 minecraft:water
execute if score #zs room matches 10 run fill 8 199 6 9 199 6 minecraft:clay
execute if score #zs room matches 10 run fill 8 200 6 9 200 6 minecraft:water
execute if score #zs room matches 10 run fill 36 199 13 38 199 13 minecraft:clay
execute if score #zs room matches 10 run fill 36 200 13 38 200 13 minecraft:water
execute if score #zs room matches 10 run fill 8 199 15 9 199 18 minecraft:clay
execute if score #zs room matches 10 run fill 8 200 15 9 200 18 minecraft:water
execute if score #zs room matches 10 run fill 7 199 16 7 199 18 minecraft:clay
execute if score #zs room matches 10 run fill 7 200 16 7 200 18 minecraft:water
execute if score #zs room matches 10 run fill 31 199 20 32 199 25 minecraft:clay
execute if score #zs room matches 10 run fill 31 200 20 32 200 25 minecraft:water
execute if score #zs room matches 10 run fill 29 199 25 30 199 25 minecraft:clay
execute if score #zs room matches 10 run fill 29 200 25 30 200 25 minecraft:water
execute if score #zs room matches 10 run fill 34 200 -5 35 200 -5 minecraft:spruce_planks
execute if score #zs room matches 10 run fill 33 200 -4 34 200 -4 minecraft:spruce_planks
execute if score #zs room matches 10 run fill 10 200 2 11 200 2 minecraft:spruce_planks
execute if score #zs room matches 10 run fill 9 200 3 10 200 3 minecraft:spruce_planks
execute if score #zs room matches 10 run fill 33 200 -9 33 200 -9 minecraft:sand
execute if score #zs room matches 10 run fill 33 200 -5 33 200 -5 minecraft:sand
execute if score #zs room matches 10 run fill 35 200 -4 38 200 -4 minecraft:sand
execute if score #zs room matches 10 run fill 35 200 3 38 200 3 minecraft:sand
execute if score #zs room matches 10 run fill 34 200 5 34 200 5 minecraft:sand
execute if score #zs room matches 10 run fill 7 200 14 9 200 14 minecraft:sand
execute if score #zs room matches 10 run fill 38 200 14 38 200 14 minecraft:sand
execute if score #zs room matches 10 run fill 6 200 15 7 200 15 minecraft:sand
execute if score #zs room matches 10 run fill 6 200 16 6 200 18 minecraft:sand
execute if score #zs room matches 10 run fill 33 200 20 33 200 26 minecraft:sand
execute if score #zs room matches 10 run fill 29 200 26 29 200 26 minecraft:sand
execute if score #zs room matches 10 run fill 31 200 26 32 200 26 minecraft:sand
execute if score #zs room matches 10 run setblock 7 200 18 minecraft:seagrass
execute if score #zs room matches 10 run setblock 8 200 18 minecraft:seagrass
execute if score #zs room matches 10 run setblock 9 200 5 minecraft:seagrass
execute if score #zs room matches 10 run setblock 10 200 4 minecraft:seagrass
execute if score #zs room matches 10 run setblock 31 200 22 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 10 run setblock 32 200 -3 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 10 run setblock 32 200 20 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 10 run setblock 32 200 22 minecraft:seagrass
execute if score #zs room matches 10 run setblock 32 200 24 minecraft:seagrass
execute if score #zs room matches 10 run setblock 33 200 -8 minecraft:seagrass
execute if score #zs room matches 10 run setblock 35 200 11 minecraft:seagrass
execute if score #zs room matches 10 run setblock 36 200 -8 minecraft:seagrass
execute if score #zs room matches 10 run setblock 36 200 4 minecraft:seagrass
execute if score #zs room matches 10 run setblock 36 200 12 minecraft:seagrass
execute if score #zs room matches 10 run setblock 37 200 -7 minecraft:seagrass
execute if score #zs room matches 10 run setblock 37 200 -6 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 10 run setblock 37 200 7 minecraft:seagrass
execute if score #zs room matches 10 run setblock 37 200 9 minecraft:seagrass
execute if score #zs room matches 10 run setblock 37 200 10 minecraft:seagrass
execute if score #zs room matches 10 run setblock 38 200 5 minecraft:seagrass
execute if score #zs room matches 10 run setblock 38 200 9 minecraft:seagrass
execute if score #zs room matches 10 run setblock 38 200 10 minecraft:seagrass
execute if score #zs room matches 10 positioned 35 201 23 run function rlk:room/prop/fo_tree_c
execute if score #zs room matches 10 positioned 29 202 16 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 29 201 38 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 21 201 33 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 31 201 33 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned 23 201 31 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 29 201 29 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned 19 201 16 run function rlk:room/prop/fo_bench
execute if score #zs room matches 10 positioned 37 202 19 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 21 201 -15 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 36 201 38 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned 23 203 8 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned 27 201 32 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 30 201 35 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 10 positioned 23 204 1 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 6 201 5 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 38 201 36 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 36 201 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 15 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 23 204 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 12 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 18 202 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 26 201 22 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 37 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 26 201 30 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 26 201 -9 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 38 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 10 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 29 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 29 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 25 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 30 202 24 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 18 203 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 24 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 28 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 32 201 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 3 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 26 201 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 28 202 5 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 20 203 0 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 16 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 3 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 36 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 35 203 29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 36 201 20 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 37 203 31 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 21 201 37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 32 203 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 20 204 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 run setblock 7 207 10 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 13 209 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 14 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 15 209 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 15 209 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 16 209 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 16 209 3 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 17 209 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 17 209 3 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 27 209 -5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 28 209 -6 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 28 209 -5 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 31 208 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 32 208 3 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 32 208 4 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 33 208 2 minecraft:short_grass keep
return 11
