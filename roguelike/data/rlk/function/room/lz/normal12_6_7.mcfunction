# 구역 건설 (normal12_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 19 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 19 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 19 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 39 19 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 20 19 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 20 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 1 38 208 19 minecraft:air
execute if score #zs room matches 4 run fill 20 209 1 38 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 20 38 208 38 minecraft:air
execute if score #zs room matches 5 run fill 20 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 29 200 23 33 200 24 minecraft:calcite
execute if score #zs room matches 5 run fill 20 200 7 23 200 8 minecraft:calcite
execute if score #zs room matches 5 run fill 20 200 24 22 200 25 minecraft:calcite
execute if score #zs room matches 5 run fill 27 200 1 28 200 4 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 1 200 11 2 200 14 minecraft:calcite
execute if score #zs room matches 5 run fill 35 200 15 37 200 16 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 14 200 21 17 200 23 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 17 200 3 19 200 6 minecraft:gravel
execute if score #zs room matches 5 run fill 1 200 35 5 200 37 minecraft:gravel
execute if score #zs room matches 5 run fill 0 201 1 0 201 6 minecraft:prismarine
execute if score #zs room matches 5 run fill 0 201 8 0 202 13 minecraft:diorite
execute if score #zs room matches 5 run fill 0 201 3 0 201 4 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 204 2 0 206 2 minecraft:prismarine
execute if score #zs room matches 5 run fill 0 201 8 0 201 11 minecraft:calcite
execute if score #zs room matches 5 run fill 0 205 4 0 208 9 minecraft:prismarine
execute if score #zs room matches 5 run fill 0 209 0 2 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 6 204 0 9 205 0 minecraft:calcite
execute if score #zs room matches 5 run fill 7 210 0 9 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 210 0 13 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 9 210 0 13 210 0 minecraft:calcite
execute if score #zs room matches 5 run fill 7 209 0 10 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 203 35 0 206 35 minecraft:prismarine
execute if score #zs room matches 5 run fill 0 210 20 0 210 22 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 1 210 39 1 210 39 minecraft:diorite
execute if score #zs room matches 5 run fill 5 210 39 5 210 39 minecraft:calcite
execute if score #zs room matches 5 run fill 39 201 9 39 202 11 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 203 0 39 206 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 209 1 39 210 6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 204 7 39 204 10 minecraft:diorite
execute if score #zs room matches 5 run fill 26 209 0 27 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 22 203 0 26 203 0 minecraft:calcite
execute if score #zs room matches 5 run fill 24 208 0 29 210 0 minecraft:prismarine
execute if score #zs room matches 5 run fill 38 205 0 39 206 0 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 39 209 20 39 210 22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 203 24 39 205 28 minecraft:diorite
execute if score #zs room matches 5 run fill 39 210 23 39 210 25 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 28 39 210 31 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 201 33 39 202 35 minecraft:prismarine
execute if score #zs room matches 5 run fill 38 202 39 39 203 39 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 25 201 39 29 202 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 30 209 39 34 210 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 35 207 39 36 210 39 minecraft:calcite
execute if score #zs room matches 5 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 1 19 210 19 minecraft:air
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 38 minecraft:air
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 1 38 210 19 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 38 minecraft:air
execute if score #zs room matches 5 run fill 8 201 6 8 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 7 7 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 8 15 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 9 15 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 11 8 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 11 20 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 12 6 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 12 23 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 13 24 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 14 14 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 14 18 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 14 24 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 15 8 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 15 13 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 15 23 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 16 12 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 17 11 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 25 17 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 29 21 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 29 35 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 30 22 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 30 30 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 30 36 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 31 11 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 31 21 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 31 23 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 31 29 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 31 37 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 32 10 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 32 24 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 32 28 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 33 8 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 33 27 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 34 9 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 34 15 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 34 26 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 34 35 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 35 7 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 35 25 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 36 16 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 36 22 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 37 17 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 37 21 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 38 9 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 38 15 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 38 20 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 38 32 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 26 15 201 26 minecraft:calcite
execute if score #zs room matches 5 run fill 15 202 26 15 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 26 17 201 26 minecraft:calcite
execute if score #zs room matches 5 run fill 17 202 26 17 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 11 19 201 11 minecraft:diorite
execute if score #zs room matches 5 run fill 19 202 11 19 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 8 8 201 10 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 8 8 202 10 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 9 14 201 9 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 9 14 202 9 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 10 12 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 10 12 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 12 8 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 12 8 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 12 19 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 12 19 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 13 22 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 13 22 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 14 20 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 14 20 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 14 23 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 23 202 14 23 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 15 11 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 15 11 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 26 16 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 26 16 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 31 20 201 37 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 31 20 202 37 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 32 21 201 36 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 32 21 202 36 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 33 11 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 33 11 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 33 22 201 35 minecraft:dirt
execute if score #zs room matches 5 run fill 22 202 33 22 202 35 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 34 10 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 34 10 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 34 14 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill 12 202 34 14 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 34 19 201 35 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 34 19 202 35 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 34 31 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 34 31 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 35 9 201 37 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 35 9 202 37 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 35 15 201 37 minecraft:dirt
execute if score #zs room matches 5 run fill 15 202 35 15 202 37 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 36 19 201 36 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 36 19 202 36 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 37 19 201 37 minecraft:dirt
execute if score #zs room matches 5 run fill 18 202 37 19 202 37 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 10 17 202 11 minecraft:calcite
execute if score #zs room matches 5 run fill 15 203 10 17 203 11 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 12 14 202 13 minecraft:calcite
execute if score #zs room matches 5 run fill 13 203 12 14 203 13 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 27 15 202 27 minecraft:calcite
execute if score #zs room matches 5 run fill 15 203 27 15 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 27 17 202 27 minecraft:calcite
execute if score #zs room matches 5 run fill 17 203 27 17 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 10 14 202 11 minecraft:diorite
execute if score #zs room matches 5 run fill 13 203 10 14 203 11 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 10 18 202 13 minecraft:diorite
execute if score #zs room matches 5 run fill 18 203 10 18 203 13 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 12 17 202 13 minecraft:diorite
execute if score #zs room matches 5 run fill 15 203 12 17 203 13 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 27 16 202 27 minecraft:dirt
execute if score #zs room matches 5 run fill 16 203 27 16 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 28 14 203 29 minecraft:calcite
execute if score #zs room matches 5 run fill 12 204 28 14 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 28 19 203 31 minecraft:calcite
execute if score #zs room matches 5 run fill 18 204 28 19 204 31 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 30 17 203 33 minecraft:calcite
execute if score #zs room matches 5 run fill 15 204 30 17 204 33 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 28 17 203 29 minecraft:diorite
execute if score #zs room matches 5 run fill 15 204 28 17 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 30 14 203 33 minecraft:diorite
execute if score #zs room matches 5 run fill 12 204 30 14 204 33 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 32 19 203 33 minecraft:diorite
execute if score #zs room matches 5 run fill 18 204 32 19 204 33 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 9 30 205 9 minecraft:calcite
execute if score #zs room matches 5 run fill 29 206 9 30 206 9 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 10 29 205 10 minecraft:calcite
execute if score #zs room matches 5 run fill 29 206 10 29 206 10 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 10 30 205 10 minecraft:diorite
execute if score #zs room matches 5 run fill 30 206 10 30 206 10 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 3 35 206 3 minecraft:calcite
execute if score #zs room matches 5 run fill 35 207 3 35 207 3 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 4 36 206 4 minecraft:diorite
execute if score #zs room matches 5 run fill 34 207 4 36 207 4 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 5 35 206 5 minecraft:diorite
execute if score #zs room matches 5 run fill 35 207 5 35 207 5 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 1 31 207 1 minecraft:calcite
execute if score #zs room matches 5 run fill 30 208 1 31 208 1 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 2 29 207 3 minecraft:calcite
execute if score #zs room matches 5 run fill 29 208 2 29 208 3 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 1 29 207 1 minecraft:diorite
execute if score #zs room matches 5 run fill 29 208 1 29 208 1 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 2 31 207 3 minecraft:diorite
execute if score #zs room matches 5 run fill 30 208 2 31 208 3 minecraft:podzol
execute if score #zs room matches 5 run fill 22 199 4 24 199 6 minecraft:clay
execute if score #zs room matches 5 run fill 22 200 4 24 200 6 minecraft:water
execute if score #zs room matches 5 run fill 5 199 8 6 199 11 minecraft:clay
execute if score #zs room matches 5 run fill 5 200 8 6 200 11 minecraft:water
execute if score #zs room matches 5 run fill 4 199 9 4 199 11 minecraft:clay
execute if score #zs room matches 5 run fill 4 200 9 4 200 11 minecraft:water
execute if score #zs room matches 5 run fill 5 199 16 7 199 19 minecraft:clay
execute if score #zs room matches 5 run fill 5 200 16 7 200 19 minecraft:water
execute if score #zs room matches 5 run fill 4 199 17 4 199 19 minecraft:clay
execute if score #zs room matches 5 run fill 4 200 17 4 200 19 minecraft:water
execute if score #zs room matches 5 run fill 8 199 17 8 199 19 minecraft:clay
execute if score #zs room matches 5 run fill 8 200 17 8 200 19 minecraft:water
execute if score #zs room matches 5 run fill 9 199 18 12 199 19 minecraft:clay
execute if score #zs room matches 5 run fill 9 200 18 12 200 19 minecraft:water
execute if score #zs room matches 5 run fill 31 199 20 32 199 21 minecraft:clay
execute if score #zs room matches 5 run fill 31 200 20 32 200 21 minecraft:water
execute if score #zs room matches 5 run fill 32 199 22 33 199 24 minecraft:clay
execute if score #zs room matches 5 run fill 32 200 22 33 200 24 minecraft:water
execute if score #zs room matches 5 run fill 6 199 24 6 199 25 minecraft:clay
execute if score #zs room matches 5 run fill 6 200 24 6 200 25 minecraft:water
execute if score #zs room matches 5 run fill 7 199 25 8 199 26 minecraft:clay
execute if score #zs room matches 5 run fill 7 200 25 8 200 26 minecraft:water
execute if score #zs room matches 5 run fill 12 199 25 14 199 27 minecraft:clay
execute if score #zs room matches 5 run fill 12 200 25 14 200 27 minecraft:water
execute if score #zs room matches 5 run fill 33 199 25 34 199 28 minecraft:clay
execute if score #zs room matches 5 run fill 33 200 25 34 200 28 minecraft:water
execute if score #zs room matches 5 run fill 9 199 26 11 199 27 minecraft:clay
execute if score #zs room matches 5 run fill 9 200 26 11 200 27 minecraft:water
execute if score #zs room matches 5 run fill 21 199 26 25 199 28 minecraft:clay
execute if score #zs room matches 5 run fill 21 200 26 25 200 28 minecraft:water
execute if score #zs room matches 5 run fill 20 199 27 20 199 28 minecraft:clay
execute if score #zs room matches 5 run fill 20 200 27 20 200 28 minecraft:water
execute if score #zs room matches 5 run fill 26 199 27 26 199 31 minecraft:clay
execute if score #zs room matches 5 run fill 26 200 27 26 200 31 minecraft:water
execute if score #zs room matches 5 run fill 22 199 29 25 199 29 minecraft:clay
execute if score #zs room matches 5 run fill 22 200 29 25 200 29 minecraft:water
execute if score #zs room matches 5 run fill 23 199 30 25 199 30 minecraft:clay
execute if score #zs room matches 5 run fill 23 200 30 25 200 30 minecraft:water
execute if score #zs room matches 5 run fill 24 199 31 25 199 31 minecraft:clay
execute if score #zs room matches 5 run fill 24 200 31 25 200 31 minecraft:water
execute if score #zs room matches 5 run fill 6 199 32 7 199 34 minecraft:clay
execute if score #zs room matches 5 run fill 6 200 32 7 200 34 minecraft:water
execute if score #zs room matches 5 run fill 6 199 35 6 199 38 minecraft:clay
execute if score #zs room matches 5 run fill 6 200 35 6 200 38 minecraft:water
execute if score #zs room matches 5 run fill 1 199 36 5 199 38 minecraft:clay
execute if score #zs room matches 5 run fill 1 200 36 5 200 38 minecraft:water
execute if score #zs room matches 5 run fill 21 200 3 21 200 3 minecraft:sand
execute if score #zs room matches 5 run fill 24 200 3 24 200 3 minecraft:sand
execute if score #zs room matches 5 run fill 21 200 6 21 200 7 minecraft:sand
execute if score #zs room matches 5 run fill 6 200 7 6 200 7 minecraft:sand
execute if score #zs room matches 5 run fill 25 200 7 25 200 7 minecraft:sand
execute if score #zs room matches 5 run fill 4 200 8 4 200 8 minecraft:sand
execute if score #zs room matches 5 run fill 3 200 10 3 200 10 minecraft:sand
execute if score #zs room matches 5 run fill 4 200 12 5 200 12 minecraft:sand
execute if score #zs room matches 5 run fill 4 200 15 6 200 15 minecraft:sand
execute if score #zs room matches 5 run fill 3 200 16 4 200 16 minecraft:sand
execute if score #zs room matches 5 run fill 3 200 17 3 200 20 minecraft:sand
execute if score #zs room matches 5 run fill 12 200 17 12 200 17 minecraft:sand
execute if score #zs room matches 5 run fill 4 200 20 12 200 20 minecraft:sand
execute if score #zs room matches 5 run fill 11 200 24 11 200 24 minecraft:sand
execute if score #zs room matches 5 run fill 14 200 24 15 200 24 minecraft:sand
execute if score #zs room matches 5 run fill 10 200 25 10 200 25 minecraft:sand
execute if score #zs room matches 5 run fill 20 200 25 20 200 25 minecraft:sand
execute if score #zs room matches 5 run fill 22 200 25 22 200 25 minecraft:sand
execute if score #zs room matches 5 run fill 24 200 25 25 200 25 minecraft:sand
execute if score #zs room matches 5 run fill 19 200 26 19 200 27 minecraft:sand
execute if score #zs room matches 5 run fill 26 200 26 26 200 26 minecraft:sand
execute if score #zs room matches 5 run fill 27 200 27 27 200 29 minecraft:sand
execute if score #zs room matches 5 run fill 10 200 28 11 200 28 minecraft:sand
execute if score #zs room matches 5 run fill 6 200 31 8 200 31 minecraft:sand
execute if score #zs room matches 5 run fill 27 200 31 27 200 31 minecraft:sand
execute if score #zs room matches 5 run fill 8 200 32 8 200 32 minecraft:sand
execute if score #zs room matches 5 run fill 25 200 32 25 200 32 minecraft:sand
execute if score #zs room matches 5 run fill 7 200 38 7 200 38 minecraft:sand
execute if score #zs room matches 5 run setblock 2 200 37 minecraft:seagrass
execute if score #zs room matches 5 run setblock 2 200 38 minecraft:seagrass
execute if score #zs room matches 5 run setblock 4 200 10 minecraft:seagrass
execute if score #zs room matches 5 run setblock 5 200 11 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 6 200 19 minecraft:seagrass
execute if score #zs room matches 5 run setblock 6 200 33 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 6 200 38 minecraft:seagrass
execute if score #zs room matches 5 run setblock 8 200 26 minecraft:seagrass
execute if score #zs room matches 5 run setblock 9 200 18 minecraft:seagrass
execute if score #zs room matches 5 run setblock 10 200 19 minecraft:seagrass
execute if score #zs room matches 5 run setblock 12 200 19 minecraft:seagrass
execute if score #zs room matches 5 run setblock 21 200 26 minecraft:seagrass
execute if score #zs room matches 5 run setblock 22 200 4 minecraft:seagrass
execute if score #zs room matches 5 run setblock 22 200 5 minecraft:seagrass
execute if score #zs room matches 5 run setblock 22 200 28 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 23 200 6 minecraft:seagrass
execute if score #zs room matches 5 run setblock 23 200 29 minecraft:seagrass
execute if score #zs room matches 5 run setblock 24 200 31 minecraft:seagrass
execute if score #zs room matches 5 run setblock 26 200 30 minecraft:seagrass
execute if score #zs room matches 5 run setblock 32 200 22 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 33 200 23 minecraft:seagrass
execute if score #zs room matches 5 run setblock 34 200 26 minecraft:seagrass
execute if score #zs room matches 6 positioned 1 201 6 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned 34 202 34 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 32 201 8 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 35 201 14 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 13 203 38 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 36 201 38 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 7 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 27 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 25 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 26 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 37 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 16 204 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 33 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 21 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 15 202 38 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 22 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 19 201 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 12 203 10 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 30 201 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 37 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 35 201 27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 20 203 34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 1 201 22 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 29 201 17 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 38 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 31 202 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 16 202 25 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 22 201 11 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 35 202 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 29 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 1 201 21 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 12 203 37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 14 205 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 1 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 10 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 1 201 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 26 201 8 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 16 202 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 25 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 11 201 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 run setblock 29 209 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 29 209 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 29 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 30 209 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 30 209 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 30 207 9 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 30 207 10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 31 209 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 31 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 35 208 4 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 36 208 4 minecraft:short_grass keep
execute if score #zs room matches 8 positioned 32 201 14 run function rlk:room/prop/fo_tree
return 8
