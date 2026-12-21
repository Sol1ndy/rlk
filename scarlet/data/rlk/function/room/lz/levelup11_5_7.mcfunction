# 구역 건설 (levelup11_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 40 39 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 59 39 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 41 39 208 58 minecraft:air
execute if score #zs room matches 1 run fill 21 209 41 39 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 40 201 20 40 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 21 58 208 39 minecraft:air
execute if score #zs room matches 3 run fill 41 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 40 58 208 58 minecraft:air
execute if score #zs room matches 4 run fill 40 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 38 200 53 40 200 54 minecraft:calcite
execute if score #zs room matches 4 run fill 37 200 56 41 200 57 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 200 44 40 200 47 minecraft:gravel
execute if score #zs room matches 4 run fill 31 200 44 35 200 47 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 55 200 26 58 200 27 minecraft:gravel
execute if score #zs room matches 4 run fill 55 200 31 56 200 33 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 52 200 49 53 200 50 minecraft:calcite
execute if score #zs room matches 4 run fill 41 200 29 45 200 32 minecraft:calcite
execute if score #zs room matches 4 run fill 20 210 46 20 210 49 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 205 52 20 206 54 minecraft:moss_block
execute if score #zs room matches 4 run fill 22 209 40 25 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 29 209 40 33 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 40 21 210 40 minecraft:calcite
execute if score #zs room matches 4 run fill 27 201 40 32 201 40 minecraft:moss_block
execute if score #zs room matches 4 run fill 31 209 59 34 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 24 209 59 26 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 38 208 59 39 208 59 minecraft:moss_block
execute if score #zs room matches 4 run fill 27 202 59 29 203 59 minecraft:prismarine
execute if score #zs room matches 4 run fill 28 204 59 31 204 59 minecraft:calcite
execute if score #zs room matches 4 run fill 40 209 22 40 210 26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 205 29 40 206 30 minecraft:diorite
execute if score #zs room matches 4 run fill 40 210 23 40 210 26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 210 27 40 210 29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 201 23 59 202 24 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 206 36 59 209 38 minecraft:diorite
execute if score #zs room matches 4 run fill 59 201 23 59 203 27 minecraft:diorite
execute if score #zs room matches 4 run fill 59 206 35 59 207 39 minecraft:diorite
execute if score #zs room matches 4 run fill 59 209 35 59 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 45 210 20 47 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 47 207 20 47 209 20 minecraft:prismarine
execute if score #zs room matches 4 run fill 46 201 20 46 202 20 minecraft:diorite
execute if score #zs room matches 4 run fill 53 201 20 53 201 20 minecraft:diorite
execute if score #zs room matches 4 run fill 51 210 20 52 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 202 54 59 202 57 minecraft:calcite
execute if score #zs room matches 4 run fill 59 210 42 59 210 44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 202 47 59 203 47 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 210 47 59 210 51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 46 210 59 46 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 56 207 59 56 208 59 minecraft:moss_block
execute if score #zs room matches 4 run fill 48 210 59 51 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 42 203 59 45 203 59 minecraft:diorite
execute if score #zs room matches 4 run fill 51 209 59 51 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 55 210 59 58 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 40 39 210 40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 59 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 41 39 210 58 minecraft:air
execute if score #zs room matches 4 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 21 58 210 39 minecraft:air
execute if score #zs room matches 4 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 40 58 210 58 minecraft:air
execute if score #zs room matches 4 run fill 43 201 21 43 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 25 42 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 34 46 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 35 42 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 35 46 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 38 43 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 38 56 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 39 45 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 39 47 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 39 54 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 39 58 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 40 45 201 40 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 40 52 201 40 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 40 56 201 40 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 41 51 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 42 50 201 42 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 42 58 201 42 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 43 23 201 43 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 43 49 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 44 23 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 45 54 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 46 27 201 46 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 46 55 201 54 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 46 58 201 49 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 47 26 201 50 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 47 57 201 49 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 48 56 201 52 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 49 28 201 50 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 50 25 201 50 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 51 57 201 53 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 52 58 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 55 54 201 55 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 56 50 201 56 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 57 51 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 57 57 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 58 52 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 58 56 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 21 42 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 42 202 21 42 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 24 41 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 41 202 24 41 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 35 45 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill 45 202 35 45 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 37 44 201 37 minecraft:dirt
execute if score #zs room matches 4 run fill 43 202 37 44 202 37 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 38 44 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill 44 202 38 44 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 40 55 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill 53 202 40 55 202 44 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 41 52 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill 52 202 41 52 202 44 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 41 56 201 47 minecraft:dirt
execute if score #zs room matches 4 run fill 56 202 41 56 202 47 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 42 51 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill 51 202 42 51 202 44 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 42 57 201 46 minecraft:dirt
execute if score #zs room matches 4 run fill 57 202 42 57 202 46 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 43 50 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill 50 202 43 50 202 44 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 43 58 201 45 minecraft:dirt
execute if score #zs room matches 4 run fill 58 202 43 58 202 45 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 44 22 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 44 22 202 44 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 45 22 201 45 minecraft:dirt
execute if score #zs room matches 4 run fill 22 202 45 22 202 45 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 45 55 201 45 minecraft:dirt
execute if score #zs room matches 4 run fill 55 202 45 55 202 45 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 46 23 201 46 minecraft:dirt
execute if score #zs room matches 4 run fill 23 202 46 23 202 46 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 47 25 201 47 minecraft:dirt
execute if score #zs room matches 4 run fill 24 202 47 25 202 47 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 48 25 201 49 minecraft:dirt
execute if score #zs room matches 4 run fill 25 202 48 25 202 49 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 49 24 201 49 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 49 24 202 49 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 53 56 201 57 minecraft:dirt
execute if score #zs room matches 4 run fill 56 202 53 56 202 57 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 54 57 201 56 minecraft:dirt
execute if score #zs room matches 4 run fill 57 202 54 57 202 56 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 55 55 201 58 minecraft:dirt
execute if score #zs room matches 4 run fill 55 202 55 55 202 58 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 56 54 201 56 minecraft:dirt
execute if score #zs room matches 4 run fill 51 202 56 54 202 56 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 57 54 201 57 minecraft:dirt
execute if score #zs room matches 4 run fill 52 202 57 54 202 57 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 58 54 201 58 minecraft:dirt
execute if score #zs room matches 4 run fill 53 202 58 54 202 58 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 21 41 202 23 minecraft:dirt
execute if score #zs room matches 4 run fill 41 203 21 41 203 23 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 45 21 202 45 minecraft:dirt
execute if score #zs room matches 4 run fill 21 203 45 21 203 45 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 46 22 202 48 minecraft:dirt
execute if score #zs room matches 4 run fill 22 203 46 22 203 48 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 47 23 202 48 minecraft:dirt
execute if score #zs room matches 4 run fill 23 203 47 23 203 48 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 48 24 202 48 minecraft:dirt
execute if score #zs room matches 4 run fill 24 203 48 24 203 48 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 44 43 205 44 minecraft:calcite
execute if score #zs room matches 4 run fill 42 206 44 43 206 44 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 40 42 205 42 minecraft:diorite
execute if score #zs room matches 4 run fill 40 206 40 42 206 42 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 43 43 205 43 minecraft:diorite
execute if score #zs room matches 4 run fill 42 206 43 43 206 43 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 36 44 207 36 minecraft:calcite
execute if score #zs room matches 4 run fill 41 208 36 44 208 36 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 37 42 207 39 minecraft:calcite
execute if score #zs room matches 4 run fill 41 208 37 42 208 39 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 48 21 207 48 minecraft:calcite
execute if score #zs room matches 4 run fill 21 208 48 21 208 48 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 48 28 207 48 minecraft:calcite
execute if score #zs room matches 4 run fill 27 208 48 28 208 48 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 35 44 207 35 minecraft:diorite
execute if score #zs room matches 4 run fill 43 208 35 44 208 35 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 46 21 207 47 minecraft:diorite
execute if score #zs room matches 4 run fill 21 208 46 21 208 47 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 47 28 207 47 minecraft:diorite
execute if score #zs room matches 4 run fill 27 208 47 28 208 47 minecraft:podzol
execute if score #zs room matches 4 run fill 48 186 29 53 199 37 minecraft:stone
execute if score #zs room matches 4 run fill 32 186 48 38 199 56 minecraft:stone
execute if score #zs room matches 4 run fill 20 186 52 29 199 56 minecraft:stone
execute if score #zs room matches 4 run fill 31 186 52 33 199 56 minecraft:stone
execute if score #zs room matches 4 run fill 37 186 52 40 199 56 minecraft:stone
execute if score #zs room matches 4 run fill 49 186 30 52 186 36 minecraft:clay
execute if score #zs room matches 4 run fill 49 187 30 52 188 36 minecraft:water
execute if score #zs room matches 4 run fill 49 189 30 52 201 36 minecraft:air
execute if score #zs room matches 4 run fill 33 186 49 37 186 55 minecraft:clay
execute if score #zs room matches 4 run fill 33 187 49 37 188 55 minecraft:water
execute if score #zs room matches 4 run fill 33 189 49 37 201 55 minecraft:air
execute if score #zs room matches 4 run fill 21 186 53 28 186 55 minecraft:clay
execute if score #zs room matches 4 run fill 21 187 53 28 188 55 minecraft:water
execute if score #zs room matches 4 run fill 21 189 53 28 201 55 minecraft:air
execute if score #zs room matches 4 run fill 32 186 53 32 186 55 minecraft:clay
execute if score #zs room matches 4 run fill 32 187 53 32 188 55 minecraft:water
execute if score #zs room matches 4 run fill 32 189 53 32 201 55 minecraft:air
execute if score #zs room matches 4 run fill 38 186 53 39 186 55 minecraft:clay
execute if score #zs room matches 4 run fill 38 187 53 39 188 55 minecraft:water
execute if score #zs room matches 4 run fill 38 189 53 39 201 55 minecraft:air
execute if score #zs room matches 4 run fill 45 199 26 47 199 27 minecraft:clay
execute if score #zs room matches 4 run fill 45 200 26 47 200 27 minecraft:water
execute if score #zs room matches 4 run fill 44 199 27 44 199 31 minecraft:clay
execute if score #zs room matches 4 run fill 44 200 27 44 200 31 minecraft:water
execute if score #zs room matches 4 run fill 43 199 28 43 199 29 minecraft:clay
execute if score #zs room matches 4 run fill 43 200 28 43 200 29 minecraft:water
execute if score #zs room matches 4 run fill 45 199 28 46 199 32 minecraft:clay
execute if score #zs room matches 4 run fill 45 200 28 46 200 32 minecraft:water
execute if score #zs room matches 4 run fill 41 199 30 41 199 31 minecraft:clay
execute if score #zs room matches 4 run fill 41 200 30 41 200 31 minecraft:water
execute if score #zs room matches 4 run fill 55 199 31 58 199 37 minecraft:clay
execute if score #zs room matches 4 run fill 55 200 31 58 200 37 minecraft:water
execute if score #zs room matches 4 run fill 57 199 38 58 199 38 minecraft:clay
execute if score #zs room matches 4 run fill 57 200 38 58 200 38 minecraft:water
execute if score #zs room matches 4 run fill 36 199 44 39 199 46 minecraft:clay
execute if score #zs room matches 4 run fill 36 200 44 39 200 46 minecraft:water
execute if score #zs room matches 4 run fill 35 199 46 35 199 46 minecraft:clay
execute if score #zs room matches 4 run fill 35 200 46 35 200 46 minecraft:water
execute if score #zs room matches 4 run fill 40 199 46 40 199 47 minecraft:clay
execute if score #zs room matches 4 run fill 40 200 46 40 200 47 minecraft:water
execute if score #zs room matches 4 run fill 44 199 46 45 199 47 minecraft:clay
execute if score #zs room matches 4 run fill 44 200 46 45 200 47 minecraft:water
execute if score #zs room matches 4 run fill 41 199 47 43 199 48 minecraft:clay
execute if score #zs room matches 4 run fill 41 200 47 43 200 48 minecraft:water
execute if score #zs room matches 4 run fill 43 199 51 45 199 58 minecraft:clay
execute if score #zs room matches 4 run fill 43 200 51 45 200 58 minecraft:water
execute if score #zs room matches 4 run fill 46 199 55 48 199 58 minecraft:clay
execute if score #zs room matches 4 run fill 46 200 55 48 200 58 minecraft:water
execute if score #zs room matches 4 run fill 42 199 56 42 199 58 minecraft:clay
execute if score #zs room matches 4 run fill 42 200 56 42 200 58 minecraft:water
execute if score #zs room matches 4 run fill 49 199 57 49 199 58 minecraft:clay
execute if score #zs room matches 4 run fill 49 200 57 49 200 58 minecraft:water
execute if score #zs room matches 4 run fill 43 200 30 43 200 31 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 42 200 31 42 200 32 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 43 200 26 44 200 26 minecraft:sand
execute if score #zs room matches 4 run fill 48 200 26 48 200 27 minecraft:sand
execute if score #zs room matches 4 run fill 43 200 27 43 200 27 minecraft:sand
execute if score #zs room matches 4 run fill 42 200 28 42 200 30 minecraft:sand
execute if score #zs room matches 4 run fill 55 200 30 58 200 30 minecraft:sand
execute if score #zs room matches 4 run fill 44 200 33 46 200 33 minecraft:sand
execute if score #zs room matches 4 run fill 36 200 43 38 200 43 minecraft:sand
execute if score #zs room matches 4 run fill 40 200 44 40 200 45 minecraft:sand
execute if score #zs room matches 4 run fill 34 200 46 34 200 46 minecraft:sand
execute if score #zs room matches 4 run fill 42 200 50 42 200 50 minecraft:sand
execute if score #zs room matches 4 run fill 44 200 50 45 200 50 minecraft:sand
execute if score #zs room matches 4 run fill 42 200 52 42 200 55 minecraft:sand
execute if score #zs room matches 4 run fill 41 200 58 41 200 58 minecraft:sand
execute if score #zs room matches 4 run setblock 35 200 46 minecraft:seagrass
execute if score #zs room matches 4 run setblock 36 200 45 minecraft:seagrass
execute if score #zs room matches 4 run setblock 38 200 46 minecraft:seagrass
execute if score #zs room matches 4 run setblock 39 200 46 minecraft:seagrass
execute if score #zs room matches 4 run setblock 40 200 46 minecraft:seagrass
execute if score #zs room matches 4 run setblock 41 200 48 minecraft:seagrass
execute if score #zs room matches 4 run setblock 43 200 28 minecraft:seagrass
execute if score #zs room matches 4 run setblock 43 200 29 minecraft:seagrass
execute if score #zs room matches 4 run setblock 43 200 51 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 43 200 56 minecraft:seagrass
execute if score #zs room matches 4 run setblock 43 200 57 minecraft:seagrass
execute if score #zs room matches 4 run setblock 43 200 58 minecraft:seagrass
execute if score #zs room matches 4 run setblock 44 200 27 minecraft:seagrass
execute if score #zs room matches 4 run setblock 44 200 52 minecraft:seagrass
execute if score #zs room matches 4 run setblock 44 200 57 minecraft:seagrass
execute if score #zs room matches 4 run setblock 45 200 26 minecraft:seagrass
execute if score #zs room matches 4 run setblock 45 200 55 minecraft:seagrass
execute if score #zs room matches 4 run setblock 45 200 57 minecraft:seagrass
execute if score #zs room matches 4 run setblock 46 200 27 minecraft:seagrass
execute if score #zs room matches 4 run setblock 46 200 28 minecraft:seagrass
execute if score #zs room matches 4 run setblock 46 200 29 minecraft:seagrass
execute if score #zs room matches 4 run setblock 47 200 57 minecraft:seagrass
execute if score #zs room matches 4 run setblock 47 200 58 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 48 200 58 minecraft:seagrass
execute if score #zs room matches 4 run setblock 57 200 34 minecraft:seagrass
execute if score #zs room matches 4 run setblock 58 200 35 minecraft:seagrass
execute if score #zs room matches 5 positioned 55 201 27 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned 30 201 58 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned 31 201 49 run function rlk:room/prop/fo_crates
execute if score #zs room matches 8 positioned 51 201 37 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned 54 203 41 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned 38 201 56 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned 48 202 42 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 54 202 55 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 51 203 44 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned 51 201 27 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned 57 203 43 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 35 201 45 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 47 201 43 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 57 202 39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 31 201 55 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 46 201 42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 39 201 54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 37 201 55 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 36 201 42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 53 201 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 56 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 22 202 50 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 51 201 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 54 203 58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 48 201 31 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 55 201 27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 54 203 40 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 32 201 41 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 53 203 44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 22 202 43 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 49 201 48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 58 201 21 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 45 203 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 35 201 45 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 51 202 40 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 56 203 43 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 run setblock 21 209 46 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 21 209 47 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 21 209 48 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 27 209 47 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 27 209 48 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 28 209 47 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 40 207 41 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 41 209 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 41 209 39 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 41 207 41 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 41 207 42 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 42 209 37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 42 209 38 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 42 209 39 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 42 207 40 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 42 207 41 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 42 207 42 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 42 207 43 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 43 209 35 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 43 209 36 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 43 207 43 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 44 209 35 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 44 209 36 minecraft:short_grass keep
return 10
