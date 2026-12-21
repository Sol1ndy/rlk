# 구역 건설 (normal7_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 39 -41 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 20 -41 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 20 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -40 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -28 200 32 -26 200 35 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -30 200 34 -29 200 37 minecraft:calcite
execute if score #zs room matches 5 run fill -56 200 21 -53 200 22 minecraft:gravel
execute if score #zs room matches 5 run fill -29 200 23 -28 200 24 minecraft:gravel
execute if score #zs room matches 5 run fill -47 200 33 -46 200 36 minecraft:moss_block
execute if score #zs room matches 5 run fill -57 200 9 -53 200 12 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -35 200 27 -34 200 30 minecraft:moss_block
execute if score #zs room matches 5 run fill -26 200 29 -25 200 32 minecraft:calcite
execute if score #zs room matches 5 run fill -60 209 12 -60 210 12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 208 16 -60 210 16 minecraft:prismarine
execute if score #zs room matches 5 run fill -60 209 0 -60 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -58 208 0 -53 210 0 minecraft:calcite
execute if score #zs room matches 5 run fill -56 201 0 -55 202 0 minecraft:prismarine
execute if score #zs room matches 5 run fill -52 209 0 -50 210 0 minecraft:diorite
execute if score #zs room matches 5 run fill -60 209 28 -60 210 30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 22 -60 210 23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 204 34 -60 205 37 minecraft:diorite
execute if score #zs room matches 5 run fill -60 208 29 -60 210 30 minecraft:calcite
execute if score #zs room matches 5 run fill -60 209 36 -60 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -56 210 39 -54 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -51 208 39 -50 210 39 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -57 203 39 -54 206 39 minecraft:diorite
execute if score #zs room matches 5 run fill -56 204 39 -56 206 39 minecraft:diorite
execute if score #zs room matches 5 run fill -21 204 6 -21 206 9 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -21 210 3 -21 210 8 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -32 210 0 -27 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -24 209 0 -24 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -24 210 0 -24 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -30 210 0 -26 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 207 30 -21 208 32 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 210 35 -21 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 31 -21 210 36 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -37 209 39 -35 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -25 206 39 -25 208 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -33 209 39 -33 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -25 210 39 -21 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -39 207 39 -36 207 39 minecraft:prismarine
execute if score #zs room matches 5 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 1 -41 210 19 minecraft:air
execute if score #zs room matches 5 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 20 -41 210 38 minecraft:air
execute if score #zs room matches 5 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 5 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 5 run fill -52 201 1 -51 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 1 -23 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 2 -51 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 2 -29 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 2 -22 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 3 -30 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 3 -26 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 4 -50 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 4 -27 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 5 -53 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 6 -52 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 8 -31 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 11 -32 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 12 -33 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 15 -32 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 16 -35 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 16 -31 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 16 -23 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 17 -30 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 18 -24 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 19 -26 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 20 -45 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 21 -47 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 23 -48 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 24 -45 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 25 -36 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 25 -34 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 25 -32 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 26 -36 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 26 -33 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 27 -46 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 27 -38 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 28 -37 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 29 -44 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 29 -39 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 30 -41 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 31 -43 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 32 -49 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 31 -51 201 31 minecraft:calcite
execute if score #zs room matches 5 run fill -51 202 31 -51 202 31 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 31 -49 201 31 minecraft:calcite
execute if score #zs room matches 5 run fill -49 202 31 -49 202 31 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 1 -53 201 1 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 1 -53 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 2 -52 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 2 -52 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 2 -26 201 2 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 2 -26 202 2 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 3 -27 201 3 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 3 -27 202 3 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 4 -54 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 4 -54 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 4 -28 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 4 -28 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 5 -52 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 5 -52 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 8 -30 201 16 minecraft:dirt
execute if score #zs room matches 6 run fill -30 202 8 -30 202 16 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 11 -31 201 15 minecraft:dirt
execute if score #zs room matches 6 run fill -31 202 11 -31 202 15 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 12 -32 201 14 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 12 -32 202 14 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 16 -27 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill -27 202 16 -27 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 18 -33 201 22 minecraft:dirt
execute if score #zs room matches 6 run fill -34 202 18 -33 202 22 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 19 -32 201 23 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 19 -32 202 23 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 23 -34 201 23 minecraft:dirt
execute if score #zs room matches 6 run fill -34 202 23 -34 202 23 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 24 -46 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill -46 202 24 -46 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 25 -45 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill -45 202 25 -45 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 26 -38 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill -44 202 26 -38 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 27 -39 201 28 minecraft:dirt
execute if score #zs room matches 6 run fill -44 202 27 -39 202 28 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 29 -41 201 29 minecraft:dirt
execute if score #zs room matches 6 run fill -43 202 29 -41 202 29 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 31 -50 201 31 minecraft:dirt
execute if score #zs room matches 6 run fill -50 202 31 -50 202 31 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 26 -49 202 30 minecraft:calcite
execute if score #zs room matches 6 run fill -51 203 26 -49 203 30 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 28 -48 202 30 minecraft:calcite
execute if score #zs room matches 6 run fill -48 203 28 -48 203 30 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 30 -52 202 30 minecraft:calcite
execute if score #zs room matches 6 run fill -52 203 30 -52 203 30 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 26 -52 202 29 minecraft:diorite
execute if score #zs room matches 6 run fill -52 203 26 -52 203 29 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 26 -48 202 27 minecraft:diorite
execute if score #zs room matches 6 run fill -48 203 26 -48 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 1 -55 202 3 minecraft:dirt
execute if score #zs room matches 6 run fill -59 203 1 -55 203 3 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 2 -54 202 3 minecraft:dirt
execute if score #zs room matches 6 run fill -54 203 2 -54 203 3 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 16 -50 205 16 minecraft:calcite
execute if score #zs room matches 6 run fill -50 206 16 -50 206 16 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 20 -58 205 21 minecraft:calcite
execute if score #zs room matches 6 run fill -59 206 20 -58 206 21 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 24 -26 205 25 minecraft:calcite
execute if score #zs room matches 6 run fill -27 206 24 -26 206 25 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 14 -50 205 15 minecraft:diorite
execute if score #zs room matches 6 run fill -50 206 14 -50 206 15 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 15 -51 205 15 minecraft:diorite
execute if score #zs room matches 6 run fill -51 206 15 -51 206 15 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 15 -49 205 15 minecraft:diorite
execute if score #zs room matches 6 run fill -49 206 15 -49 206 15 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 17 -58 205 19 minecraft:diorite
execute if score #zs room matches 6 run fill -59 206 17 -58 206 19 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 22 -58 205 22 minecraft:diorite
execute if score #zs room matches 6 run fill -59 206 22 -58 206 22 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 26 -56 206 27 minecraft:calcite
execute if score #zs room matches 6 run fill -57 207 26 -56 207 27 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 20 -22 206 23 minecraft:diorite
execute if score #zs room matches 6 run fill -22 207 20 -22 207 23 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 22 -50 207 23 minecraft:calcite
execute if score #zs room matches 6 run fill -51 208 22 -50 208 23 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 23 -33 207 23 minecraft:calcite
execute if score #zs room matches 6 run fill -33 208 23 -33 208 23 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 24 -34 207 24 minecraft:calcite
execute if score #zs room matches 6 run fill -34 208 24 -34 208 24 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 24 -32 207 24 minecraft:diorite
execute if score #zs room matches 6 run fill -33 208 24 -32 208 24 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 25 -33 207 25 minecraft:diorite
execute if score #zs room matches 6 run fill -33 208 25 -33 208 25 minecraft:podzol
execute if score #zs room matches 6 run fill -47 186 0 -40 199 7 minecraft:stone
execute if score #zs room matches 7 run fill -41 186 32 -36 199 37 minecraft:stone
execute if score #zs room matches 7 run fill -34 186 32 -30 199 37 minecraft:stone
execute if score #zs room matches 8 run fill -28 186 32 -21 199 37 minecraft:stone
execute if score #zs room matches 8 run fill -46 186 1 -41 186 6 minecraft:clay
execute if score #zs room matches 8 run fill -46 187 1 -41 188 6 minecraft:water
execute if score #zs room matches 8 run fill -46 189 1 -41 201 6 minecraft:air
execute if score #zs room matches 9 run fill -40 186 33 -37 186 36 minecraft:clay
execute if score #zs room matches 9 run fill -40 187 33 -37 188 36 minecraft:water
execute if score #zs room matches 9 run fill -40 189 33 -37 201 36 minecraft:air
execute if score #zs room matches 9 run fill -33 186 33 -31 186 36 minecraft:clay
execute if score #zs room matches 9 run fill -33 187 33 -31 188 36 minecraft:water
execute if score #zs room matches 9 run fill -33 189 33 -31 201 36 minecraft:air
execute if score #zs room matches 9 run fill -27 186 33 -22 186 36 minecraft:clay
execute if score #zs room matches 9 run fill -27 187 33 -22 188 36 minecraft:water
execute if score #zs room matches 9 run fill -27 189 33 -22 201 36 minecraft:air
execute if score #zs room matches 9 run fill -38 199 1 -31 199 6 minecraft:clay
execute if score #zs room matches 10 run fill -38 200 1 -31 200 6 minecraft:water
execute if score #zs room matches 10 run fill -57 199 6 -53 199 6 minecraft:clay
execute if score #zs room matches 10 run fill -57 200 6 -53 200 6 minecraft:water
execute if score #zs room matches 10 run fill -54 199 7 -53 199 7 minecraft:clay
execute if score #zs room matches 10 run fill -54 200 7 -53 200 7 minecraft:water
execute if score #zs room matches 10 run fill -34 199 7 -31 199 7 minecraft:clay
execute if score #zs room matches 10 run fill -34 200 7 -31 200 7 minecraft:water
execute if score #zs room matches 10 run fill -34 199 8 -34 199 9 minecraft:clay
execute if score #zs room matches 10 run fill -34 200 8 -34 200 9 minecraft:water
execute if score #zs room matches 10 run fill -57 199 9 -55 199 15 minecraft:clay
execute if score #zs room matches 10 run fill -57 200 9 -55 200 15 minecraft:water
execute if score #zs room matches 10 run fill -46 199 9 -39 199 10 minecraft:clay
execute if score #zs room matches 10 run fill -46 200 9 -39 200 10 minecraft:water
execute if score #zs room matches 10 run fill -38 199 10 -35 199 11 minecraft:clay
execute if score #zs room matches 10 run fill -38 200 10 -35 200 11 minecraft:water
execute if score #zs room matches 10 run fill -46 199 11 -41 199 15 minecraft:clay
execute if score #zs room matches 10 run fill -46 200 11 -41 200 15 minecraft:water
execute if score #zs room matches 10 run fill -46 199 16 -45 199 16 minecraft:clay
execute if score #zs room matches 10 run fill -46 200 16 -45 200 16 minecraft:water
execute if score #zs room matches 10 run fill -35 199 27 -34 199 30 minecraft:clay
execute if score #zs room matches 10 run fill -35 200 27 -34 200 30 minecraft:water
execute if score #zs room matches 10 run fill -30 199 27 -28 199 30 minecraft:clay
execute if score #zs room matches 10 run fill -30 200 27 -28 200 30 minecraft:water
execute if score #zs room matches 10 run fill -36 199 28 -36 199 30 minecraft:clay
execute if score #zs room matches 10 run fill -36 200 28 -36 200 30 minecraft:water
execute if score #zs room matches 10 run fill -33 199 28 -31 199 29 minecraft:clay
execute if score #zs room matches 10 run fill -33 200 28 -31 200 29 minecraft:water
execute if score #zs room matches 10 run fill -27 199 28 -27 199 30 minecraft:clay
execute if score #zs room matches 10 run fill -27 200 28 -27 200 30 minecraft:water
execute if score #zs room matches 10 run fill -31 199 30 -31 199 30 minecraft:clay
execute if score #zs room matches 10 run fill -31 200 30 -31 200 30 minecraft:water
execute if score #zs room matches 10 run fill -48 199 31 -46 199 35 minecraft:clay
execute if score #zs room matches 10 run fill -48 200 31 -46 200 35 minecraft:water
execute if score #zs room matches 10 run fill -45 199 32 -43 199 36 minecraft:clay
execute if score #zs room matches 10 run fill -45 200 32 -43 200 36 minecraft:water
execute if score #zs room matches 10 run fill -47 199 36 -46 199 38 minecraft:clay
execute if score #zs room matches 10 run fill -47 200 36 -46 200 38 minecraft:water
execute if score #zs room matches 10 run fill -45 199 37 -45 199 38 minecraft:clay
execute if score #zs room matches 10 run fill -45 200 37 -45 200 38 minecraft:water
execute if score #zs room matches 10 run fill -57 200 7 -55 200 7 minecraft:spruce_planks
execute if score #zs room matches 10 run fill -56 200 8 -54 200 8 minecraft:spruce_planks
execute if score #zs room matches 10 run fill -58 200 6 -58 200 7 minecraft:sand
execute if score #zs room matches 10 run fill -38 200 7 -35 200 7 minecraft:sand
execute if score #zs room matches 10 run fill -53 200 8 -53 200 8 minecraft:sand
execute if score #zs room matches 10 run fill -47 200 9 -47 200 17 minecraft:sand
execute if score #zs room matches 10 run fill -35 200 9 -35 200 9 minecraft:sand
execute if score #zs room matches 10 run fill -34 200 10 -34 200 10 minecraft:sand
execute if score #zs room matches 10 run fill -40 200 11 -40 200 15 minecraft:sand
execute if score #zs room matches 10 run fill -46 200 17 -45 200 17 minecraft:sand
execute if score #zs room matches 10 run fill -31 200 26 -29 200 26 minecraft:sand
execute if score #zs room matches 10 run fill -33 200 27 -31 200 27 minecraft:sand
execute if score #zs room matches 10 run fill -37 200 30 -37 200 30 minecraft:sand
execute if score #zs room matches 10 run fill -33 200 30 -32 200 30 minecraft:sand
execute if score #zs room matches 10 run fill -45 200 31 -45 200 31 minecraft:sand
execute if score #zs room matches 10 run fill -49 200 33 -49 200 36 minecraft:sand
execute if score #zs room matches 10 run fill -48 200 36 -48 200 36 minecraft:sand
execute if score #zs room matches 10 run fill -44 200 37 -43 200 37 minecraft:sand
execute if score #zs room matches 10 run setblock -57 200 15 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 10 run setblock -56 200 12 minecraft:seagrass
execute if score #zs room matches 10 run setblock -56 200 13 minecraft:seagrass
execute if score #zs room matches 10 run setblock -56 200 15 minecraft:seagrass
execute if score #zs room matches 10 run setblock -55 200 12 minecraft:seagrass
execute if score #zs room matches 10 run setblock -54 200 7 minecraft:seagrass
execute if score #zs room matches 10 run setblock -46 200 13 minecraft:seagrass
execute if score #zs room matches 10 run setblock -45 200 9 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 10 run setblock -45 200 15 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 10 run setblock -45 200 16 minecraft:seagrass
execute if score #zs room matches 10 run setblock -44 200 15 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 10 run setblock -44 200 32 minecraft:seagrass
execute if score #zs room matches 10 run setblock -44 200 33 minecraft:seagrass
execute if score #zs room matches 10 run setblock -42 200 13 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 10 run setblock -40 200 9 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 10 run setblock -39 200 10 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 10 run setblock -37 200 4 minecraft:seagrass
execute if score #zs room matches 10 run setblock -36 200 5 minecraft:seagrass
execute if score #zs room matches 10 run setblock -36 200 10 minecraft:seagrass
execute if score #zs room matches 10 run setblock -35 200 1 minecraft:seagrass
execute if score #zs room matches 10 run setblock -35 200 4 minecraft:seagrass
execute if score #zs room matches 10 run setblock -34 200 1 minecraft:seagrass
execute if score #zs room matches 10 run setblock -34 200 7 minecraft:seagrass
execute if score #zs room matches 10 run setblock -34 200 29 minecraft:seagrass
execute if score #zs room matches 10 run setblock -33 200 4 minecraft:seagrass
execute if score #zs room matches 10 run setblock -31 200 2 minecraft:seagrass
execute if score #zs room matches 10 run setblock -31 200 5 minecraft:seagrass
execute if score #zs room matches 10 run setblock -30 200 27 minecraft:seagrass
execute if score #zs room matches 10 run setblock -30 200 28 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 10 run setblock -30 200 30 minecraft:seagrass
execute if score #zs room matches 10 run setblock -29 200 29 minecraft:seagrass
execute if score #zs room matches 10 run setblock -28 200 30 minecraft:seagrass
execute if score #zs room matches 10 positioned -27 202 10 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -42 201 38 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -53 201 27 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned -25 202 1 run function rlk:room/prop/fo_rock
execute if score #zs room matches 10 positioned -52 201 18 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned -27 202 19 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -24 201 28 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 10 positioned -28 201 21 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned -52 201 11 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned -28 203 13 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -42 202 25 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned -33 201 32 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -50 201 1 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned -43 203 28 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 10 positioned -22 202 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -36 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -47 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -51 201 36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -26 201 36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -27 201 34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -55 204 3 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -24 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -36 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -58 201 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -28 201 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -25 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -50 203 31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -39 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -55 202 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -24 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -35 202 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -52 201 19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -37 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -33 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -51 204 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -32 201 37 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -44 201 6 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -34 201 33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -31 202 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -54 201 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -30 201 24 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -48 201 20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -44 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -24 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -58 203 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -22 201 25 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -33 201 33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -43 203 27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 run setblock -59 207 17 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -59 207 18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -59 207 19 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -59 207 20 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -59 207 22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -58 207 21 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -58 207 22 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -57 208 27 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -56 208 27 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -51 209 22 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -51 209 23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -50 207 14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -50 209 22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -50 209 23 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -49 207 15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -34 209 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -33 209 25 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -27 207 25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -26 207 24 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -26 207 25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -22 208 20 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -22 208 21 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -22 208 22 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -22 208 23 minecraft:short_grass keep
execute if score #zs room matches 11 positioned -55 201 33 run function rlk:room/prop/fo_tree_b
return 11
