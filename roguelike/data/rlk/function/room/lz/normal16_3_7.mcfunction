# 구역 건설 (normal16_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 38 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 38 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 39 208 19 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 20 38 208 38 minecraft:air
execute if score #zs room matches 4 run fill 21 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 5 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 26 200 0 30 200 1 minecraft:moss_block
execute if score #zs room matches 5 run fill 55 200 6 57 200 7 minecraft:calcite
execute if score #zs room matches 5 run fill 21 200 26 24 200 27 minecraft:gravel
execute if score #zs room matches 5 run fill 23 200 29 24 200 30 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 28 200 7 30 200 8 minecraft:calcite
execute if score #zs room matches 5 run fill 31 200 14 35 200 15 minecraft:gravel
execute if score #zs room matches 5 run fill 28 200 -18 30 200 -15 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 26 200 16 30 200 19 minecraft:calcite
execute if score #zs room matches 5 run fill 20 205 -12 20 207 -8 minecraft:calcite
execute if score #zs room matches 5 run fill 20 203 -17 20 204 -13 minecraft:calcite
execute if score #zs room matches 5 run fill 20 210 -12 20 210 -9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -13 20 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -15 20 210 -11 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 205 -8 20 206 -6 minecraft:calcite
execute if score #zs room matches 5 run fill 39 201 -12 39 201 -8 minecraft:calcite
execute if score #zs room matches 5 run fill 39 209 -20 39 210 -17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 207 -10 39 210 -10 minecraft:prismarine
execute if score #zs room matches 5 run fill 39 201 -9 39 202 -7 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 207 -20 39 208 -18 minecraft:moss_block
execute if score #zs room matches 5 run fill 24 210 -20 25 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 207 -20 39 208 -20 minecraft:prismarine
execute if score #zs room matches 5 run fill 24 209 -20 25 210 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 24 201 -20 25 202 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 25 205 -20 29 206 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 206 12 20 207 13 minecraft:prismarine
execute if score #zs room matches 5 run fill 20 206 12 20 208 14 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 203 9 20 206 9 minecraft:diorite
execute if score #zs room matches 5 run fill 20 209 30 20 210 35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 204 22 20 205 27 minecraft:diorite
execute if score #zs room matches 5 run fill 20 209 33 20 210 38 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 28 20 202 30 minecraft:calcite
execute if score #zs room matches 5 run fill 20 210 26 20 210 26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 205 22 39 207 25 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 209 35 39 210 39 minecraft:diorite
execute if score #zs room matches 5 run fill 39 206 33 39 206 38 minecraft:diorite
execute if score #zs room matches 5 run fill 39 207 20 39 208 25 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 210 39 20 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 29 205 39 31 207 39 minecraft:diorite
execute if score #zs room matches 5 run fill 27 210 39 32 210 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 21 201 39 26 202 39 minecraft:calcite
execute if score #zs room matches 5 run fill 33 208 39 38 210 39 minecraft:diorite
execute if score #zs room matches 5 run fill 59 208 7 59 208 10 minecraft:prismarine
execute if score #zs room matches 5 run fill 59 210 16 59 210 18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 206 11 59 209 12 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 204 14 59 204 19 minecraft:calcite
execute if score #zs room matches 5 run fill 59 207 16 59 207 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 209 13 59 210 17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 40 210 0 42 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 56 210 0 57 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 47 201 19 52 204 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 48 203 19 49 205 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 44 210 19 48 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 46 209 19 51 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 38 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 38 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 5 run fill 26 201 -12 30 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -11 26 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -11 31 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -10 32 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -5 31 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -4 28 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -4 30 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 4 37 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 5 34 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 5 37 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 6 35 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 8 41 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 9 41 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 11 40 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 12 39 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 13 50 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 15 48 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 15 50 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 22 27 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 23 34 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 24 35 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 25 26 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 25 28 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 25 36 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 26 37 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 31 35 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 32 27 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 22 28 201 22 minecraft:calcite
execute if score #zs room matches 5 run fill 28 202 22 28 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -11 30 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -11 30 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -10 27 201 -5 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -10 27 202 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -10 31 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -10 31 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -9 31 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -9 31 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -6 30 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -6 30 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 5 36 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 5 36 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 6 36 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 6 36 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 8 37 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 8 37 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 9 40 201 9 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 9 40 202 9 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 10 40 201 10 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 10 40 202 10 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 11 39 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 11 39 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 15 49 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 49 202 15 49 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 23 28 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 23 28 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 26 28 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 26 28 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 26 34 201 27 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 26 34 202 27 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 27 33 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 27 33 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 28 27 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 28 27 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 28 35 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 28 35 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 29 32 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 29 32 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 30 33 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 30 33 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 30 35 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 30 35 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 22 33 202 23 minecraft:calcite
execute if score #zs room matches 5 run fill 29 203 22 33 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 24 29 202 26 minecraft:calcite
execute if score #zs room matches 5 run fill 29 203 24 29 203 26 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 24 33 202 26 minecraft:calcite
execute if score #zs room matches 5 run fill 33 203 24 33 203 26 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 24 32 202 26 minecraft:diorite
execute if score #zs room matches 5 run fill 30 203 24 32 203 26 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -10 29 202 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 28 203 -10 29 203 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -9 30 202 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 30 203 -9 30 203 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -6 28 202 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 28 203 -6 28 203 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 9 37 202 10 minecraft:dirt
execute if score #zs room matches 5 run fill 37 203 9 37 203 10 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 10 38 202 10 minecraft:dirt
execute if score #zs room matches 5 run fill 38 203 10 38 203 10 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 16 22 206 20 minecraft:calcite
execute if score #zs room matches 5 run fill 21 207 16 22 207 20 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -6 29 207 -4 minecraft:calcite
execute if score #zs room matches 5 run fill 29 208 -6 29 208 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -5 28 207 -5 minecraft:calcite
execute if score #zs room matches 5 run fill 28 208 -5 28 208 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -5 30 207 -5 minecraft:calcite
execute if score #zs room matches 5 run fill 30 208 -5 30 208 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 28 34 207 30 minecraft:calcite
execute if score #zs room matches 5 run fill 34 208 28 34 208 30 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 29 33 207 29 minecraft:calcite
execute if score #zs room matches 5 run fill 33 208 29 33 208 29 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 29 35 207 29 minecraft:calcite
execute if score #zs room matches 5 run fill 35 208 29 35 208 29 minecraft:podzol
execute if score #zs room matches 5 run fill 20 186 -1 27 199 5 minecraft:stone
execute if score #zs room matches 5 run fill 39 186 0 46 199 6 minecraft:stone
execute if score #zs room matches 5 run fill 52 186 0 56 199 6 minecraft:stone
execute if score #zs room matches 5 run fill 52 186 8 56 199 19 minecraft:stone
execute if score #zs room matches 5 run fill 21 186 0 26 186 4 minecraft:clay
execute if score #zs room matches 5 run fill 21 187 0 26 188 4 minecraft:water
execute if score #zs room matches 5 run fill 21 189 0 26 201 4 minecraft:air
execute if score #zs room matches 5 run fill 40 186 1 45 186 5 minecraft:clay
execute if score #zs room matches 5 run fill 40 187 1 45 188 5 minecraft:water
execute if score #zs room matches 5 run fill 40 189 1 45 201 5 minecraft:air
execute if score #zs room matches 5 run fill 53 186 1 55 186 5 minecraft:clay
execute if score #zs room matches 5 run fill 53 187 1 55 188 5 minecraft:water
execute if score #zs room matches 5 run fill 53 189 1 55 201 5 minecraft:air
execute if score #zs room matches 5 run fill 53 186 9 55 186 18 minecraft:clay
execute if score #zs room matches 5 run fill 53 187 9 55 188 18 minecraft:water
execute if score #zs room matches 5 run fill 53 189 9 55 201 18 minecraft:air
execute if score #zs room matches 5 run fill 35 199 -17 38 199 -7 minecraft:clay
execute if score #zs room matches 5 run fill 35 200 -17 38 200 -7 minecraft:water
execute if score #zs room matches 5 run fill 34 199 -16 34 199 -7 minecraft:clay
execute if score #zs room matches 5 run fill 34 200 -16 34 200 -7 minecraft:water
execute if score #zs room matches 5 run fill 33 199 -8 33 199 -7 minecraft:clay
execute if score #zs room matches 5 run fill 33 200 -8 33 200 -7 minecraft:water
execute if score #zs room matches 5 run fill 36 199 -6 38 199 -6 minecraft:clay
execute if score #zs room matches 5 run fill 36 200 -6 38 200 -6 minecraft:water
execute if score #zs room matches 5 run fill 31 199 0 33 199 0 minecraft:clay
execute if score #zs room matches 5 run fill 31 200 0 33 200 0 minecraft:water
execute if score #zs room matches 5 run fill 30 199 1 32 199 1 minecraft:clay
execute if score #zs room matches 5 run fill 30 200 1 32 200 1 minecraft:water
execute if score #zs room matches 5 run fill 30 199 4 32 199 5 minecraft:clay
execute if score #zs room matches 5 run fill 30 200 4 32 200 5 minecraft:water
execute if score #zs room matches 5 run fill 43 199 8 45 199 8 minecraft:clay
execute if score #zs room matches 5 run fill 43 200 8 45 200 8 minecraft:water
execute if score #zs room matches 5 run fill 42 199 9 44 199 18 minecraft:clay
execute if score #zs room matches 5 run fill 42 200 9 44 200 18 minecraft:water
execute if score #zs room matches 5 run fill 35 199 13 39 199 14 minecraft:clay
execute if score #zs room matches 5 run fill 35 200 13 39 200 14 minecraft:water
execute if score #zs room matches 5 run fill 36 199 15 39 199 15 minecraft:clay
execute if score #zs room matches 5 run fill 36 200 15 39 200 15 minecraft:water
execute if score #zs room matches 5 run fill 28 199 32 33 199 38 minecraft:clay
execute if score #zs room matches 5 run fill 28 200 32 33 200 38 minecraft:water
execute if score #zs room matches 5 run fill 34 199 33 34 199 38 minecraft:clay
execute if score #zs room matches 5 run fill 34 200 33 34 200 38 minecraft:water
execute if score #zs room matches 5 run fill 26 199 35 27 199 38 minecraft:clay
execute if score #zs room matches 5 run fill 26 200 35 27 200 38 minecraft:water
execute if score #zs room matches 5 run fill 21 199 36 25 199 38 minecraft:clay
execute if score #zs room matches 5 run fill 21 200 36 25 200 38 minecraft:water
execute if score #zs room matches 5 run fill 31 200 2 33 200 2 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 30 200 3 32 200 3 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 34 200 -18 38 200 -18 minecraft:sand
execute if score #zs room matches 5 run fill 33 200 -17 34 200 -17 minecraft:sand
execute if score #zs room matches 5 run fill 33 200 -16 33 200 -9 minecraft:sand
execute if score #zs room matches 5 run fill 40 200 12 40 200 16 minecraft:sand
execute if score #zs room matches 5 run fill 34 200 15 35 200 15 minecraft:sand
execute if score #zs room matches 5 run fill 35 200 16 39 200 16 minecraft:sand
execute if score #zs room matches 5 run fill 34 200 32 35 200 32 minecraft:sand
execute if score #zs room matches 5 run fill 35 200 33 35 200 38 minecraft:sand
execute if score #zs room matches 5 run fill 26 200 34 26 200 34 minecraft:sand
execute if score #zs room matches 5 run setblock 23 200 37 minecraft:seagrass
execute if score #zs room matches 5 run setblock 23 200 38 minecraft:seagrass
execute if score #zs room matches 5 run setblock 29 200 33 minecraft:seagrass
execute if score #zs room matches 5 run setblock 30 200 32 minecraft:seagrass
execute if score #zs room matches 5 run setblock 31 200 34 minecraft:seagrass
execute if score #zs room matches 5 run setblock 31 200 38 minecraft:seagrass
execute if score #zs room matches 5 run setblock 32 200 1 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 32 200 34 minecraft:seagrass
execute if score #zs room matches 5 run setblock 33 200 38 minecraft:seagrass
execute if score #zs room matches 5 run setblock 34 200 35 minecraft:seagrass
execute if score #zs room matches 5 run setblock 34 200 36 minecraft:seagrass
execute if score #zs room matches 5 run setblock 34 200 37 minecraft:seagrass
execute if score #zs room matches 5 run setblock 36 200 -14 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 37 200 -15 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 37 200 -13 minecraft:seagrass
execute if score #zs room matches 5 run setblock 37 200 -10 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 38 200 -14 minecraft:seagrass
execute if score #zs room matches 5 run setblock 38 200 -9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 38 200 -8 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 42 200 9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 42 200 14 minecraft:seagrass
execute if score #zs room matches 5 run setblock 43 200 8 minecraft:seagrass
execute if score #zs room matches 5 run setblock 43 200 14 minecraft:seagrass
execute if score #zs room matches 6 positioned 24 201 -8 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 32 204 25 run function rlk:room/prop/fo_crates
execute if score #zs room matches 8 positioned 31 201 19 run function rlk:room/prop/fo_bench
execute if score #zs room matches 9 positioned 24 201 11 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 26 201 -14 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 11 positioned 56 201 14 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 11 positioned 40 201 6 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 11 positioned 38 201 33 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 11 positioned 50 201 3 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 11 positioned 23 201 7 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 11 positioned 27 201 -2 run function rlk:room/prop/fo_rock
execute if score #zs room matches 11 positioned 27 201 -16 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 11 positioned 35 201 1 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 11 positioned 58 201 1 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 11 positioned 56 201 11 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 11 positioned 36 203 6 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 11 positioned 21 201 10 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 11 positioned 52 201 7 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 11 positioned 22 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 29 201 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 46 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 40 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 31 201 -1 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 39 201 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 27 202 22 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 51 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 58 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 36 202 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 38 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 27 202 33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 33 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 23 201 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 48 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 52 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 28 201 0 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 54 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 56 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 28 203 27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 25 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 27 202 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 22 201 10 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 31 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 25 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 47 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 28 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 36 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 24 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 22 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 39 202 8 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 48 202 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 run setblock 21 208 16 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 21 208 17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 21 208 18 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 21 208 19 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 21 208 20 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 22 208 16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 22 208 20 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 29 209 -6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 30 209 -5 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 35 209 29 minecraft:short_grass keep
return 12
