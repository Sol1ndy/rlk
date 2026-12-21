# 구역 건설 (first0_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 20 38 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 21 38 208 39 minecraft:air
execute if score #zs room matches 2 run fill 20 209 21 38 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 59 39 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 40 39 208 58 minecraft:air
execute if score #zs room matches 3 run fill 21 209 40 39 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 40 58 209 40 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 41 58 208 58 minecraft:air
execute if score #zs room matches 5 run fill 40 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 5 200 32 6 200 35 minecraft:calcite
execute if score #zs room matches 5 run fill 15 200 32 16 200 33 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 45 200 48 46 200 49 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 8 200 34 12 200 36 minecraft:calcite
execute if score #zs room matches 5 run fill 29 200 36 32 200 37 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 25 200 39 29 200 42 minecraft:calcite
execute if score #zs room matches 5 run fill 29 200 24 32 200 27 minecraft:calcite
execute if score #zs room matches 5 run fill 0 209 33 0 210 33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 204 39 0 207 39 minecraft:calcite
execute if score #zs room matches 5 run fill 0 209 22 0 209 23 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 209 27 0 210 27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 31 0 210 35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 14 210 20 19 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 5 206 20 7 206 20 minecraft:prismarine
execute if score #zs room matches 5 run fill 2 201 20 2 201 20 minecraft:diorite
execute if score #zs room matches 5 run fill 16 210 39 19 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 6 205 39 10 206 39 minecraft:prismarine
execute if score #zs room matches 5 run fill 6 209 39 8 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 6 201 39 10 204 39 minecraft:prismarine
execute if score #zs room matches 5 run fill 39 210 30 39 210 34 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 205 24 39 208 26 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 209 26 39 210 31 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 205 28 39 208 29 minecraft:prismarine
execute if score #zs room matches 5 run fill 39 209 27 39 210 30 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 30 207 20 33 208 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 35 204 20 36 205 20 minecraft:calcite
execute if score #zs room matches 5 run fill 26 209 20 30 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 29 203 20 34 204 20 minecraft:prismarine
execute if score #zs room matches 5 run fill 32 202 20 36 205 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 205 49 20 206 50 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 210 40 20 210 40 minecraft:diorite
execute if score #zs room matches 5 run fill 20 204 51 20 205 55 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 210 53 20 210 55 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 33 205 59 37 205 59 minecraft:calcite
execute if score #zs room matches 5 run fill 21 210 59 25 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 25 208 59 30 210 59 minecraft:prismarine
execute if score #zs room matches 5 run fill 32 209 59 37 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 28 206 59 29 207 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 210 57 59 210 58 minecraft:prismarine
execute if score #zs room matches 5 run fill 59 205 40 59 205 43 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 210 42 59 210 43 minecraft:diorite
execute if score #zs room matches 5 run fill 59 206 54 59 206 58 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 209 40 59 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 43 209 40 44 210 40 minecraft:moss_block
execute if score #zs room matches 5 run fill 47 209 40 49 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 54 207 40 56 210 40 minecraft:calcite
execute if score #zs room matches 5 run fill 48 205 40 51 207 40 minecraft:moss_block
execute if score #zs room matches 5 run fill 49 203 40 53 205 40 minecraft:moss_block
execute if score #zs room matches 5 run fill 41 204 40 41 207 40 minecraft:calcite
execute if score #zs room matches 5 run fill 41 201 59 46 204 59 minecraft:calcite
execute if score #zs room matches 5 run fill 45 206 59 45 209 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 51 207 59 51 209 59 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 41 209 59 43 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 6 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 21 38 210 39 minecraft:air
execute if score #zs room matches 6 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 59 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 40 39 210 58 minecraft:air
execute if score #zs room matches 6 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 41 58 210 58 minecraft:air
execute if score #zs room matches 6 run fill 16 201 21 16 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 21 23 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 23 3 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 25 2 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 26 15 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 26 25 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 27 12 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 27 24 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 28 13 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 28 23 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 29 11 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 29 21 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 30 22 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 41 49 201 44 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 41 55 201 42 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 42 54 201 42 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 43 51 201 47 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 44 50 201 44 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 48 32 201 48 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 49 27 201 49 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 49 32 201 54 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 50 26 201 54 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 55 39 201 56 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 56 32 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 57 38 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 21 18 201 22 minecraft:dirt
execute if score #zs room matches 6 run fill 17 202 21 18 202 22 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 21 22 201 29 minecraft:dirt
execute if score #zs room matches 6 run fill 22 202 21 22 202 29 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 23 17 201 25 minecraft:dirt
execute if score #zs room matches 6 run fill 17 202 23 17 202 25 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 26 3 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 26 3 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 26 16 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill 16 202 26 16 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 26 23 201 27 minecraft:dirt
execute if score #zs room matches 6 run fill 23 202 26 23 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 27 11 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 27 11 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 27 15 201 27 minecraft:dirt
execute if score #zs room matches 6 run fill 13 202 27 15 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 28 21 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill 14 202 28 21 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 41 50 201 43 minecraft:dirt
execute if score #zs room matches 6 run fill 50 202 41 50 202 43 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 41 54 201 41 minecraft:dirt
execute if score #zs room matches 6 run fill 52 202 41 54 202 41 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 42 51 201 42 minecraft:dirt
execute if score #zs room matches 6 run fill 51 202 42 51 202 42 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 49 31 201 49 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 49 31 202 49 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 50 28 201 50 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 50 28 202 50 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 50 31 201 55 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 50 31 202 55 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 51 27 201 53 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 51 27 202 53 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 54 28 201 54 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 54 28 202 54 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 55 30 201 55 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 55 30 202 55 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 55 32 201 55 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 55 32 202 55 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 21 21 202 27 minecraft:dirt
execute if score #zs room matches 6 run fill 19 203 21 21 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 23 18 202 27 minecraft:dirt
execute if score #zs room matches 6 run fill 18 203 23 18 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 26 17 202 27 minecraft:dirt
execute if score #zs room matches 6 run fill 17 203 26 17 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 27 16 202 27 minecraft:dirt
execute if score #zs room matches 6 run fill 16 203 27 16 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 41 51 202 41 minecraft:dirt
execute if score #zs room matches 6 run fill 51 203 41 51 203 41 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 50 30 202 54 minecraft:dirt
execute if score #zs room matches 6 run fill 29 203 50 30 203 54 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 51 28 202 53 minecraft:dirt
execute if score #zs room matches 6 run fill 28 203 51 28 203 53 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 36 38 205 36 minecraft:calcite
execute if score #zs room matches 6 run fill 38 206 36 38 206 36 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 34 38 205 35 minecraft:diorite
execute if score #zs room matches 6 run fill 38 206 34 38 206 35 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 55 26 207 55 minecraft:calcite
execute if score #zs room matches 6 run fill 26 208 55 26 208 55 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 56 27 207 56 minecraft:calcite
execute if score #zs room matches 6 run fill 27 208 56 27 208 56 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 54 27 207 55 minecraft:diorite
execute if score #zs room matches 6 run fill 27 208 54 27 208 55 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 55 28 207 55 minecraft:diorite
execute if score #zs room matches 6 run fill 28 208 55 28 208 55 minecraft:podzol
execute if score #zs room matches 6 run fill 0 186 31 6 199 37 minecraft:stone
execute if score #zs room matches 7 run fill 8 186 31 20 199 37 minecraft:stone
execute if score #zs room matches 8 run fill 43 186 40 47 199 52 minecraft:stone
execute if score #zs room matches 9 run fill 41 186 46 44 199 52 minecraft:stone
execute if score #zs room matches 9 run fill 46 186 46 49 199 52 minecraft:stone
execute if score #zs room matches 9 run fill 43 186 53 47 199 59 minecraft:stone
execute if score #zs room matches 10 run fill 1 186 32 5 186 36 minecraft:clay
execute if score #zs room matches 10 run fill 1 187 32 5 188 36 minecraft:water
execute if score #zs room matches 10 run fill 1 189 32 5 201 36 minecraft:air
execute if score #zs room matches 10 run fill 9 186 32 19 186 36 minecraft:clay
execute if score #zs room matches 10 run fill 9 187 32 19 188 36 minecraft:water
execute if score #zs room matches 10 run fill 9 189 32 19 201 36 minecraft:air
execute if score #zs room matches 11 run fill 44 186 41 46 186 51 minecraft:clay
execute if score #zs room matches 11 run fill 44 187 41 46 188 51 minecraft:water
execute if score #zs room matches 11 run fill 44 189 41 46 201 51 minecraft:air
execute if score #zs room matches 11 run fill 42 186 47 43 186 51 minecraft:clay
execute if score #zs room matches 11 run fill 42 187 47 43 188 51 minecraft:water
execute if score #zs room matches 11 run fill 42 189 47 43 201 51 minecraft:air
execute if score #zs room matches 11 run fill 47 186 47 48 186 51 minecraft:clay
execute if score #zs room matches 11 run fill 47 187 47 48 188 51 minecraft:water
execute if score #zs room matches 11 run fill 47 189 47 48 201 51 minecraft:air
execute if score #zs room matches 11 run fill 44 186 54 46 186 58 minecraft:clay
execute if score #zs room matches 11 run fill 44 187 54 46 188 58 minecraft:water
execute if score #zs room matches 12 run fill 44 189 54 46 201 58 minecraft:air
execute if score #zs room matches 12 run fill 1 199 21 3 199 22 minecraft:clay
execute if score #zs room matches 12 run fill 1 200 21 3 200 22 minecraft:water
execute if score #zs room matches 12 run fill 1 199 23 2 199 24 minecraft:clay
execute if score #zs room matches 12 run fill 1 200 23 2 200 24 minecraft:water
execute if score #zs room matches 12 run fill 1 199 25 1 199 28 minecraft:clay
execute if score #zs room matches 12 run fill 1 200 25 1 200 28 minecraft:water
execute if score #zs room matches 12 run fill 24 199 29 25 199 33 minecraft:clay
execute if score #zs room matches 12 run fill 24 200 29 25 200 33 minecraft:water
execute if score #zs room matches 12 run fill 23 199 31 23 199 37 minecraft:clay
execute if score #zs room matches 12 run fill 23 200 31 23 200 37 minecraft:water
execute if score #zs room matches 12 run fill 22 199 32 22 199 37 minecraft:clay
execute if score #zs room matches 12 run fill 22 200 32 22 200 37 minecraft:water
execute if score #zs room matches 12 run fill 24 199 34 24 199 39 minecraft:clay
execute if score #zs room matches 12 run fill 24 200 34 24 200 39 minecraft:water
execute if score #zs room matches 12 run fill 25 199 37 25 199 39 minecraft:clay
execute if score #zs room matches 12 run fill 25 200 37 25 200 39 minecraft:water
execute if score #zs room matches 12 run fill 26 199 38 26 199 39 minecraft:clay
execute if score #zs room matches 12 run fill 26 200 38 26 200 39 minecraft:water
execute if score #zs room matches 12 run fill 28 199 40 36 199 44 minecraft:clay
execute if score #zs room matches 12 run fill 28 200 40 36 200 44 minecraft:water
execute if score #zs room matches 12 run fill 52 199 43 54 199 46 minecraft:clay
execute if score #zs room matches 12 run fill 52 200 43 54 200 46 minecraft:water
execute if score #zs room matches 12 run fill 25 199 44 27 199 48 minecraft:clay
execute if score #zs room matches 12 run fill 25 200 44 27 200 48 minecraft:water
execute if score #zs room matches 12 run fill 24 199 45 24 199 47 minecraft:clay
execute if score #zs room matches 12 run fill 24 200 45 24 200 47 minecraft:water
execute if score #zs room matches 12 run fill 28 199 45 35 199 45 minecraft:clay
execute if score #zs room matches 12 run fill 28 200 45 35 200 45 minecraft:water
execute if score #zs room matches 12 run fill 28 199 46 28 199 47 minecraft:clay
execute if score #zs room matches 12 run fill 28 200 46 28 200 47 minecraft:water
execute if score #zs room matches 12 run fill 52 199 47 53 199 47 minecraft:clay
execute if score #zs room matches 12 run fill 52 200 47 53 200 47 minecraft:water
execute if score #zs room matches 12 run fill 51 199 50 51 199 51 minecraft:clay
execute if score #zs room matches 12 run fill 51 200 50 51 200 51 minecraft:water
execute if score #zs room matches 12 run fill 52 199 51 54 199 52 minecraft:clay
execute if score #zs room matches 12 run fill 52 200 51 54 200 52 minecraft:water
execute if score #zs room matches 12 run fill 58 199 52 58 199 53 minecraft:clay
execute if score #zs room matches 12 run fill 58 200 52 58 200 53 minecraft:water
execute if score #zs room matches 12 run fill 55 200 51 57 200 52 minecraft:spruce_planks
execute if score #zs room matches 12 run fill 1 200 29 1 200 29 minecraft:sand
execute if score #zs room matches 12 run fill 22 200 38 23 200 38 minecraft:sand
execute if score #zs room matches 12 run fill 27 200 39 37 200 39 minecraft:sand
execute if score #zs room matches 12 run fill 27 200 40 27 200 43 minecraft:sand
execute if score #zs room matches 12 run fill 37 200 40 37 200 45 minecraft:sand
execute if score #zs room matches 12 run fill 24 200 43 24 200 44 minecraft:sand
execute if score #zs room matches 12 run fill 26 200 43 26 200 43 minecraft:sand
execute if score #zs room matches 12 run fill 55 200 43 55 200 47 minecraft:sand
execute if score #zs room matches 12 run fill 23 200 44 23 200 44 minecraft:sand
execute if score #zs room matches 12 run fill 36 200 45 36 200 46 minecraft:sand
execute if score #zs room matches 12 run fill 29 200 46 35 200 46 minecraft:sand
execute if score #zs room matches 12 run fill 23 200 47 23 200 47 minecraft:sand
execute if score #zs room matches 12 run fill 54 200 47 54 200 48 minecraft:sand
execute if score #zs room matches 12 run fill 51 200 48 53 200 48 minecraft:sand
execute if score #zs room matches 12 run fill 24 200 49 24 200 49 minecraft:sand
execute if score #zs room matches 12 run fill 26 200 49 26 200 49 minecraft:sand
execute if score #zs room matches 12 run setblock 24 200 45 minecraft:seagrass
execute if score #zs room matches 12 run setblock 24 200 46 minecraft:seagrass
execute if score #zs room matches 12 run setblock 24 200 47 minecraft:seagrass
execute if score #zs room matches 12 run setblock 25 200 30 minecraft:seagrass
execute if score #zs room matches 12 run setblock 28 200 47 minecraft:seagrass
execute if score #zs room matches 12 run setblock 29 200 42 minecraft:seagrass
execute if score #zs room matches 12 run setblock 29 200 43 minecraft:seagrass
execute if score #zs room matches 12 run setblock 31 200 40 minecraft:seagrass
execute if score #zs room matches 12 run setblock 31 200 44 minecraft:seagrass
execute if score #zs room matches 12 run setblock 33 200 43 minecraft:seagrass
execute if score #zs room matches 12 run setblock 35 200 41 minecraft:seagrass
execute if score #zs room matches 12 run setblock 36 200 43 minecraft:seagrass
execute if score #zs room matches 12 run setblock 52 200 45 minecraft:seagrass
execute if score #zs room matches 12 run setblock 53 200 46 minecraft:seagrass
execute if score #zs room matches 12 run setblock 53 200 52 minecraft:seagrass
execute if score #zs room matches 12 positioned 38 201 52 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 12 positioned 18 204 24 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 12 positioned 18 202 29 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 12 positioned 34 202 55 run function rlk:room/prop/fo_crates
execute if score #zs room matches 12 positioned 23 201 51 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 12 positioned 6 202 29 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 12 positioned 49 201 46 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 12 positioned 20 203 28 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 12 positioned 33 201 51 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 12 positioned 56 201 48 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 12 positioned 21 201 41 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 12 positioned 39 201 42 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 12 positioned 36 201 37 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 12 positioned 32 201 35 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 12 positioned 35 201 28 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 12 positioned 45 201 46 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 40 201 54 run function rlk:room/prop/fo_white
execute if score #zs room matches 12 positioned 53 201 50 run function rlk:room/prop/fo_white
execute if score #zs room matches 12 positioned 4 201 35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 25 201 53 run function rlk:room/prop/fo_white
execute if score #zs room matches 12 positioned 30 201 39 run function rlk:room/prop/fo_white
execute if score #zs room matches 12 positioned 58 201 48 run function rlk:room/prop/p_grass
execute if score #zs room matches 12 positioned 43 201 49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 52 201 49 run function rlk:room/prop/p_grass
execute if score #zs room matches 12 positioned 47 201 53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 29 201 29 run function rlk:room/prop/fo_white
execute if score #zs room matches 12 positioned 25 201 57 run function rlk:room/prop/p_grass
execute if score #zs room matches 12 positioned 49 201 53 run function rlk:room/prop/fo_white
execute if score #zs room matches 12 positioned 50 201 56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 19 204 21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 14 201 34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 10 201 38 run function rlk:room/prop/fo_white
execute if score #zs room matches 12 positioned 27 201 37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 31 202 56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 18 204 26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 27 201 31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 55 201 56 run function rlk:room/prop/fo_white
execute if score #zs room matches 12 positioned 55 201 51 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 36 201 50 run function rlk:room/prop/fo_white
execute if score #zs room matches 12 positioned 31 201 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 26 202 53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 34 201 37 run function rlk:room/prop/fo_white
execute if score #zs room matches 12 positioned 34 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 12 positioned 17 202 29 run function rlk:room/prop/fo_white
execute if score #zs room matches 12 positioned 37 201 21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 28 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 32 202 54 run function rlk:room/prop/fo_white
execute if score #zs room matches 12 positioned 52 201 50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 34 202 57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 51 201 57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 12 positioned 50 201 47 run function rlk:room/prop/p_grass
execute if score #zs room matches 12 run setblock 27 209 56 minecraft:short_grass keep
execute if score #zs room matches 12 run setblock 28 209 55 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 38 207 35 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 38 207 36 minecraft:short_grass keep
execute if score #zs room matches 13 positioned 38 201 46 run function rlk:room/prop/fo_tree
return 13
