# 구역 건설 (normal6_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 20 39 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 20 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 1 58 208 19 minecraft:air
execute if score #zs room matches 3 run fill 40 209 1 58 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 20 58 208 38 minecraft:air
execute if score #zs room matches 4 run fill 40 209 20 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 55 200 34 56 200 35 minecraft:calcite
execute if score #zs room matches 5 run fill 27 200 23 30 200 25 minecraft:calcite
execute if score #zs room matches 5 run fill 53 200 17 57 200 18 minecraft:moss_block
execute if score #zs room matches 5 run fill 44 200 9 47 200 11 minecraft:moss_block
execute if score #zs room matches 5 run fill 56 200 14 57 200 15 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 24 200 15 26 200 17 minecraft:gravel
execute if score #zs room matches 5 run fill 25 200 32 26 200 35 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 30 200 21 31 200 24 minecraft:gravel
execute if score #zs room matches 5 run fill 45 200 4 49 200 6 minecraft:moss_block
execute if score #zs room matches 5 run fill 53 200 20 57 200 23 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 200 11 41 200 12 minecraft:calcite
execute if score #zs room matches 5 run fill 56 200 33 58 200 34 minecraft:calcite
execute if score #zs room matches 5 run fill 20 201 11 20 202 16 minecraft:diorite
execute if score #zs room matches 5 run fill 20 204 14 20 205 15 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 202 12 20 204 15 minecraft:diorite
execute if score #zs room matches 5 run fill 20 210 10 20 210 15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 31 201 0 32 203 0 minecraft:diorite
execute if score #zs room matches 5 run fill 28 210 0 29 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 35 209 0 38 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 35 210 0 35 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 27 20 210 31 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 202 31 20 203 36 minecraft:prismarine
execute if score #zs room matches 5 run fill 20 201 22 20 201 25 minecraft:calcite
execute if score #zs room matches 5 run fill 20 201 22 20 202 22 minecraft:calcite
execute if score #zs room matches 5 run fill 31 202 39 31 202 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 38 210 39 39 210 39 minecraft:calcite
execute if score #zs room matches 5 run fill 25 204 39 30 207 39 minecraft:diorite
execute if score #zs room matches 5 run fill 33 201 39 37 204 39 minecraft:calcite
execute if score #zs room matches 5 run fill 59 210 14 59 210 18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 203 13 59 203 18 minecraft:diorite
execute if score #zs room matches 5 run fill 59 210 15 59 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 7 59 210 9 minecraft:calcite
execute if score #zs room matches 5 run fill 59 209 5 59 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 42 209 0 45 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 49 205 0 54 208 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 46 201 0 46 201 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 45 207 0 49 209 0 minecraft:prismarine
execute if score #zs room matches 5 run fill 59 209 31 59 210 34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 23 59 210 27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 206 22 59 209 26 minecraft:diorite
execute if score #zs room matches 5 run fill 59 209 35 59 210 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 205 23 59 206 28 minecraft:calcite
execute if score #zs room matches 5 run fill 47 203 39 49 203 39 minecraft:diorite
execute if score #zs room matches 5 run fill 45 203 39 48 205 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 44 204 39 46 206 39 minecraft:diorite
execute if score #zs room matches 5 run fill 50 209 39 52 210 39 minecraft:calcite
execute if score #zs room matches 5 run fill 46 210 39 51 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 39 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 1 58 210 19 minecraft:air
execute if score #zs room matches 5 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 20 58 210 38 minecraft:air
execute if score #zs room matches 5 run fill 36 201 1 41 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 2 36 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 2 42 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 3 43 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 3 57 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 4 44 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 4 54 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 5 44 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 6 35 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 6 52 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 6 58 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 7 33 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 8 34 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 8 42 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 8 53 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 8 57 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 9 33 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 9 41 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 9 43 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 10 51 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 12 53 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 12 57 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 13 56 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 14 55 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 15 49 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 16 50 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 17 45 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 17 51 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 18 51 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 24 50 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 25 44 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 26 41 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 26 49 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 26 55 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 27 42 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 27 48 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 28 47 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 29 32 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 30 29 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 31 28 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 32 27 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 37 36 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 38 35 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 27 53 201 27 minecraft:calcite
execute if score #zs room matches 5 run fill 53 202 27 53 202 27 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 27 55 201 27 minecraft:diorite
execute if score #zs room matches 5 run fill 55 202 27 55 202 27 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 2 39 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 2 39 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 3 40 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 3 40 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 4 41 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill 41 202 4 41 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 5 42 201 7 minecraft:dirt
execute if score #zs room matches 5 run fill 42 202 5 42 202 7 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 6 36 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 6 36 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 7 35 201 7 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 7 35 202 7 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 8 35 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 8 35 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 8 56 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill 54 202 8 56 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 9 53 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 53 202 9 53 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 9 57 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 57 202 9 57 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 17 48 201 20 minecraft:dirt
execute if score #zs room matches 5 run fill 46 202 17 48 202 20 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 18 49 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 49 202 18 49 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 21 46 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill 46 202 21 46 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 21 48 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 48 202 21 48 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 25 45 201 27 minecraft:dirt
execute if score #zs room matches 5 run fill 45 202 25 45 202 27 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 26 44 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 42 202 26 44 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 26 47 201 27 minecraft:dirt
execute if score #zs room matches 5 run fill 46 202 26 47 202 27 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 27 44 201 27 minecraft:dirt
execute if score #zs room matches 5 run fill 43 202 27 44 202 27 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 27 54 201 27 minecraft:dirt
execute if score #zs room matches 5 run fill 54 202 27 54 202 27 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 28 53 202 32 minecraft:calcite
execute if score #zs room matches 5 run fill 51 203 28 53 203 32 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 30 50 202 32 minecraft:calcite
execute if score #zs room matches 5 run fill 50 203 30 50 203 32 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 30 56 202 31 minecraft:calcite
execute if score #zs room matches 5 run fill 54 203 30 56 203 31 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 28 50 202 29 minecraft:diorite
execute if score #zs room matches 5 run fill 50 203 28 50 203 29 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 28 56 202 29 minecraft:diorite
execute if score #zs room matches 5 run fill 54 203 28 56 203 29 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 32 56 202 32 minecraft:diorite
execute if score #zs room matches 5 run fill 54 203 32 56 203 32 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 21 47 202 23 minecraft:dirt
execute if score #zs room matches 5 run fill 47 203 21 47 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 36 54 205 38 minecraft:calcite
execute if score #zs room matches 5 run fill 50 206 36 54 206 38 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 2 58 206 5 minecraft:calcite
execute if score #zs room matches 5 run fill 58 207 2 58 207 5 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 1 58 206 1 minecraft:diorite
execute if score #zs room matches 5 run fill 58 207 1 58 207 1 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 24 47 207 25 minecraft:diorite
execute if score #zs room matches 5 run fill 46 208 24 47 208 25 minecraft:podzol
execute if score #zs room matches 5 run fill 20 186 11 26 199 15 minecraft:stone
execute if score #zs room matches 5 run fill 28 186 11 31 199 15 minecraft:stone
execute if score #zs room matches 5 run fill 33 186 11 40 199 15 minecraft:stone
execute if score #zs room matches 5 run fill 41 186 32 46 199 39 minecraft:stone
execute if score #zs room matches 5 run fill 21 186 12 25 186 14 minecraft:clay
execute if score #zs room matches 5 run fill 21 187 12 25 188 14 minecraft:water
execute if score #zs room matches 5 run fill 21 189 12 25 201 14 minecraft:air
execute if score #zs room matches 5 run fill 29 186 12 30 186 14 minecraft:clay
execute if score #zs room matches 5 run fill 29 187 12 30 188 14 minecraft:water
execute if score #zs room matches 5 run fill 29 189 12 30 201 14 minecraft:air
execute if score #zs room matches 5 run fill 34 186 12 39 186 14 minecraft:clay
execute if score #zs room matches 5 run fill 34 187 12 39 188 14 minecraft:water
execute if score #zs room matches 5 run fill 34 189 12 39 201 14 minecraft:air
execute if score #zs room matches 5 run fill 42 186 33 45 186 38 minecraft:clay
execute if score #zs room matches 5 run fill 42 187 33 45 188 38 minecraft:water
execute if score #zs room matches 5 run fill 42 189 33 45 201 38 minecraft:air
execute if score #zs room matches 5 run fill 29 199 6 31 199 9 minecraft:clay
execute if score #zs room matches 5 run fill 29 200 6 31 200 9 minecraft:water
execute if score #zs room matches 5 run fill 28 199 7 28 199 9 minecraft:clay
execute if score #zs room matches 5 run fill 28 200 7 28 200 9 minecraft:water
execute if score #zs room matches 5 run fill 45 199 8 47 199 12 minecraft:clay
execute if score #zs room matches 5 run fill 45 200 8 47 200 12 minecraft:water
execute if score #zs room matches 5 run fill 44 199 9 44 199 12 minecraft:clay
execute if score #zs room matches 5 run fill 44 200 9 44 200 12 minecraft:water
execute if score #zs room matches 5 run fill 43 199 10 43 199 12 minecraft:clay
execute if score #zs room matches 5 run fill 43 200 10 43 200 12 minecraft:water
execute if score #zs room matches 5 run fill 52 199 16 54 199 19 minecraft:clay
execute if score #zs room matches 5 run fill 52 200 16 54 200 19 minecraft:water
execute if score #zs room matches 5 run fill 21 199 17 34 199 19 minecraft:clay
execute if score #zs room matches 5 run fill 21 200 17 34 200 19 minecraft:water
execute if score #zs room matches 5 run fill 55 199 17 55 199 19 minecraft:clay
execute if score #zs room matches 5 run fill 55 200 17 55 200 19 minecraft:water
execute if score #zs room matches 5 run fill 34 199 22 35 199 24 minecraft:clay
execute if score #zs room matches 5 run fill 34 200 22 35 200 24 minecraft:water
execute if score #zs room matches 5 run fill 55 199 22 58 199 23 minecraft:clay
execute if score #zs room matches 5 run fill 55 200 22 58 200 23 minecraft:water
execute if score #zs room matches 5 run fill 52 199 23 54 199 24 minecraft:clay
execute if score #zs room matches 5 run fill 52 200 23 54 200 24 minecraft:water
execute if score #zs room matches 5 run fill 35 199 25 39 199 31 minecraft:clay
execute if score #zs room matches 5 run fill 35 200 25 39 200 31 minecraft:water
execute if score #zs room matches 5 run fill 40 199 27 40 199 30 minecraft:clay
execute if score #zs room matches 5 run fill 40 200 27 40 200 30 minecraft:water
execute if score #zs room matches 5 run fill 41 199 28 42 199 30 minecraft:clay
execute if score #zs room matches 5 run fill 41 200 28 42 200 30 minecraft:water
execute if score #zs room matches 5 run fill 43 199 29 43 199 30 minecraft:clay
execute if score #zs room matches 5 run fill 43 200 29 43 200 30 minecraft:water
execute if score #zs room matches 5 run fill 33 199 32 33 199 33 minecraft:clay
execute if score #zs room matches 5 run fill 33 200 32 33 200 33 minecraft:water
execute if score #zs room matches 5 run fill 36 199 32 39 199 35 minecraft:clay
execute if score #zs room matches 5 run fill 36 200 32 39 200 35 minecraft:water
execute if score #zs room matches 5 run fill 34 200 31 34 200 32 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 35 200 32 35 200 33 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 27 200 6 28 200 6 minecraft:sand
execute if score #zs room matches 5 run fill 45 200 7 46 200 7 minecraft:sand
execute if score #zs room matches 5 run fill 27 200 8 27 200 8 minecraft:sand
execute if score #zs room matches 5 run fill 42 200 11 42 200 13 minecraft:sand
execute if score #zs room matches 5 run fill 48 200 11 48 200 11 minecraft:sand
execute if score #zs room matches 5 run fill 43 200 13 44 200 13 minecraft:sand
execute if score #zs room matches 5 run fill 46 200 13 48 200 13 minecraft:sand
execute if score #zs room matches 5 run fill 51 200 15 55 200 15 minecraft:sand
execute if score #zs room matches 5 run fill 51 200 16 51 200 16 minecraft:sand
execute if score #zs room matches 5 run fill 55 200 16 56 200 16 minecraft:sand
execute if score #zs room matches 5 run fill 35 200 17 35 200 21 minecraft:sand
execute if score #zs room matches 5 run fill 56 200 17 56 200 20 minecraft:sand
execute if score #zs room matches 5 run fill 21 200 20 34 200 20 minecraft:sand
execute if score #zs room matches 5 run fill 52 200 20 55 200 20 minecraft:sand
execute if score #zs room matches 5 run fill 33 200 21 34 200 21 minecraft:sand
execute if score #zs room matches 5 run fill 33 200 22 33 200 22 minecraft:sand
execute if score #zs room matches 5 run fill 33 200 24 33 200 25 minecraft:sand
execute if score #zs room matches 5 run fill 34 200 25 34 200 30 minecraft:sand
execute if score #zs room matches 5 run fill 40 200 26 40 200 26 minecraft:sand
execute if score #zs room matches 5 run fill 44 200 29 44 200 30 minecraft:sand
execute if score #zs room matches 5 run fill 35 200 34 35 200 36 minecraft:sand
execute if score #zs room matches 5 run fill 36 200 36 39 200 36 minecraft:sand
execute if score #zs room matches 5 run setblock 22 200 17 minecraft:seagrass
execute if score #zs room matches 5 run setblock 25 200 17 minecraft:seagrass
execute if score #zs room matches 5 run setblock 26 200 18 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 27 200 17 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 28 200 8 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 28 200 9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 29 200 17 minecraft:seagrass
execute if score #zs room matches 5 run setblock 32 200 19 minecraft:seagrass
execute if score #zs room matches 5 run setblock 34 200 18 minecraft:seagrass
execute if score #zs room matches 5 run setblock 34 200 24 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 36 200 29 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 36 200 31 minecraft:seagrass
execute if score #zs room matches 5 run setblock 36 200 35 minecraft:seagrass
execute if score #zs room matches 5 run setblock 37 200 27 minecraft:seagrass
execute if score #zs room matches 5 run setblock 37 200 31 minecraft:seagrass
execute if score #zs room matches 5 run setblock 38 200 26 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 38 200 30 minecraft:seagrass
execute if score #zs room matches 5 run setblock 38 200 33 minecraft:seagrass
execute if score #zs room matches 5 run setblock 39 200 27 minecraft:seagrass
execute if score #zs room matches 5 run setblock 39 200 33 minecraft:seagrass
execute if score #zs room matches 5 run setblock 41 200 29 minecraft:seagrass
execute if score #zs room matches 5 run setblock 43 200 29 minecraft:seagrass
execute if score #zs room matches 5 run setblock 44 200 11 minecraft:seagrass
execute if score #zs room matches 5 run setblock 46 200 8 minecraft:seagrass
execute if score #zs room matches 5 run setblock 47 200 12 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 52 200 16 minecraft:seagrass
execute if score #zs room matches 6 positioned 40 201 11 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 30 201 22 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 8 positioned 52 204 32 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned 23 201 11 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 9 positioned 58 201 34 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 38 203 3 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned 46 201 4 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned 53 202 7 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 9 positioned 44 201 1 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned 46 201 34 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned 46 202 15 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned 22 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 41 201 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 33 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 32 201 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 32 202 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 51 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 56 202 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 33 201 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 37 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 42 201 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 30 201 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 38 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 49 201 32 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 31 201 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 49 203 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 55 201 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 42 201 16 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 52 201 21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 52 201 33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 26 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 48 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 37 201 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 42 203 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 26 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 38 203 6 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 34 202 37 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 38 203 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 53 203 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 35 201 20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 56 203 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 33 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 46 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 57 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 25 201 37 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 58 201 24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 run setblock 47 209 25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 50 207 37 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 50 207 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 51 207 37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 51 207 38 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 52 207 38 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 53 207 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 54 207 36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 54 207 37 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 58 208 1 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 58 208 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 58 208 3 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 58 208 4 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 58 208 5 minecraft:short_grass keep
execute if score #zs room matches 10 positioned 50 201 4 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 10 positioned 29 201 24 run function rlk:room/prop/fo_tree
execute if score #zs room matches 10 positioned 26 201 22 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 10 positioned 24 201 20 run function rlk:room/prop/p_grass
return 10
