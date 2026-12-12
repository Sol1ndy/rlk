# 구역 건설 (normal14_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -21 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -40 19 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -40 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 20 200 -43 21 200 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill 24 200 -38 26 200 -37 minecraft:gravel
execute if score #zs room matches 5 run fill 28 200 -28 29 200 -25 minecraft:calcite
execute if score #zs room matches 5 run fill 2 200 -46 3 200 -44 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 4 200 -42 7 200 -41 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 33 200 -46 35 200 -45 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 28 200 -29 30 200 -26 minecraft:calcite
execute if score #zs room matches 5 run fill 1 200 -49 3 200 -47 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 7 200 -28 8 200 -25 minecraft:moss_block
execute if score #zs room matches 5 run fill 14 200 -44 16 200 -41 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 0 205 -50 0 208 -46 minecraft:calcite
execute if score #zs room matches 5 run fill 0 204 -55 0 207 -53 minecraft:moss_block
execute if score #zs room matches 5 run fill 15 210 -60 16 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 6 208 -60 9 208 -60 minecraft:calcite
execute if score #zs room matches 5 run fill 2 205 -60 2 205 -60 minecraft:calcite
execute if score #zs room matches 5 run fill 1 208 -60 1 208 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 208 -29 0 209 -29 minecraft:diorite
execute if score #zs room matches 5 run fill 0 205 -31 0 206 -29 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 208 -26 0 209 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 207 -40 0 209 -37 minecraft:diorite
execute if score #zs room matches 5 run fill 3 201 -21 7 201 -21 minecraft:calcite
execute if score #zs room matches 5 run fill 15 204 -21 18 205 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 14 210 -21 16 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 10 203 -21 13 203 -21 minecraft:calcite
execute if score #zs room matches 5 run fill 15 208 -21 19 210 -21 minecraft:diorite
execute if score #zs room matches 5 run fill 39 209 -44 39 210 -43 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -57 39 210 -52 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 39 210 -52 39 210 -47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 205 -57 39 207 -53 minecraft:calcite
execute if score #zs room matches 5 run fill 39 209 -58 39 210 -53 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 206 -56 39 206 -55 minecraft:calcite
execute if score #zs room matches 5 run fill 26 204 -60 29 206 -60 minecraft:calcite
execute if score #zs room matches 5 run fill 22 202 -60 26 202 -60 minecraft:calcite
execute if score #zs room matches 5 run fill 24 210 -60 25 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 -25 39 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -32 39 209 -27 minecraft:diorite
execute if score #zs room matches 5 run fill 39 209 -34 39 210 -29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 29 209 -21 29 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 32 209 -21 36 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 29 203 -21 33 205 -21 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 37 210 -21 38 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -59 19 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 9 201 -59 10 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -59 19 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -59 25 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -59 32 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -58 8 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -58 20 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -57 9 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -57 19 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -55 29 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -55 31 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -55 35 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -54 10 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -54 18 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -54 28 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -54 34 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -54 38 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -53 33 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -52 17 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -51 31 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -50 16 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -50 19 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -50 32 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -48 37 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -47 38 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -36 15 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -35 25 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -34 25 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -33 14 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -32 13 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -32 25 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -31 14 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -31 20 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -30 24 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -29 16 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -29 19 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -28 17 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -28 23 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -27 24 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -26 17 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -26 25 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -24 18 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -50 20 201 -50 minecraft:calcite
execute if score #zs room matches 5 run fill 20 202 -50 20 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -48 20 201 -48 minecraft:calcite
execute if score #zs room matches 5 run fill 20 202 -48 20 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -50 15 201 -50 minecraft:diorite
execute if score #zs room matches 5 run fill 15 202 -50 15 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -59 17 201 -56 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 -59 17 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -59 30 201 -56 minecraft:dirt
execute if score #zs room matches 5 run fill 26 202 -59 30 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -57 10 201 -55 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 -57 10 202 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -57 18 201 -55 minecraft:dirt
execute if score #zs room matches 5 run fill 18 202 -57 18 202 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -55 11 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 -55 11 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -55 17 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill 14 202 -55 17 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -53 13 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill 12 202 -53 13 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -53 38 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill 37 202 -53 38 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 -52 15 201 -51 minecraft:dirt
execute if score #zs room matches 6 run fill 15 202 -52 15 202 -51 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -52 36 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 -52 36 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -51 35 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 -51 35 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -50 33 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -50 33 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 -49 20 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill 20 202 -49 20 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -48 38 201 -48 minecraft:dirt
execute if score #zs room matches 6 run fill 38 202 -48 38 202 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 -34 19 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill 16 202 -34 19 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 -33 15 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill 15 202 -33 15 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 -32 14 201 -32 minecraft:dirt
execute if score #zs room matches 6 run fill 14 202 -32 14 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 -32 20 201 -32 minecraft:dirt
execute if score #zs room matches 6 run fill 20 202 -32 20 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 -29 17 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 17 202 -29 17 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 -52 11 202 -49 minecraft:calcite
execute if score #zs room matches 6 run fill 10 203 -52 11 203 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -51 27 202 -51 minecraft:calcite
execute if score #zs room matches 6 run fill 21 203 -51 27 203 -51 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -50 14 202 -49 minecraft:calcite
execute if score #zs room matches 6 run fill 12 203 -50 14 203 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -50 23 202 -49 minecraft:calcite
execute if score #zs room matches 6 run fill 21 203 -50 23 203 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -50 27 202 -48 minecraft:calcite
execute if score #zs room matches 6 run fill 27 203 -50 27 203 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -48 26 202 -48 minecraft:calcite
execute if score #zs room matches 6 run fill 24 203 -48 26 203 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -52 14 202 -51 minecraft:diorite
execute if score #zs room matches 6 run fill 12 203 -52 14 203 -51 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -50 26 202 -49 minecraft:diorite
execute if score #zs room matches 6 run fill 24 203 -50 26 203 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -48 23 202 -48 minecraft:diorite
execute if score #zs room matches 6 run fill 21 203 -48 23 203 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -55 30 206 -53 minecraft:calcite
execute if score #zs room matches 6 run fill 30 207 -55 30 207 -53 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -54 31 206 -54 minecraft:calcite
execute if score #zs room matches 6 run fill 31 207 -54 31 207 -54 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -44 9 206 -44 minecraft:calcite
execute if score #zs room matches 6 run fill 8 207 -44 9 207 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -24 26 206 -22 minecraft:calcite
execute if score #zs room matches 6 run fill 25 207 -24 26 207 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -54 29 206 -54 minecraft:diorite
execute if score #zs room matches 6 run fill 29 207 -54 29 207 -54 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -45 9 206 -45 minecraft:diorite
execute if score #zs room matches 6 run fill 8 207 -45 9 207 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -24 29 206 -22 minecraft:diorite
execute if score #zs room matches 6 run fill 27 207 -24 29 207 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -56 38 207 -55 minecraft:calcite
execute if score #zs room matches 6 run fill 36 208 -56 38 208 -55 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -55 13 207 -55 minecraft:calcite
execute if score #zs room matches 6 run fill 12 208 -55 13 208 -55 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -54 36 207 -53 minecraft:calcite
execute if score #zs room matches 6 run fill 35 208 -54 36 208 -53 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -53 34 207 -52 minecraft:calcite
execute if score #zs room matches 6 run fill 34 208 -53 34 208 -52 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -52 35 207 -52 minecraft:calcite
execute if score #zs room matches 6 run fill 35 208 -52 35 208 -52 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -36 28 207 -35 minecraft:calcite
execute if score #zs room matches 6 run fill 27 208 -36 28 208 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 -29 14 207 -28 minecraft:calcite
execute if score #zs room matches 6 run fill 13 208 -29 14 208 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 -24 20 207 -22 minecraft:calcite
execute if score #zs room matches 6 run fill 19 208 -24 20 208 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -24 24 207 -22 minecraft:calcite
execute if score #zs room matches 6 run fill 24 208 -24 24 208 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -22 23 207 -22 minecraft:calcite
execute if score #zs room matches 6 run fill 21 208 -22 23 208 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -57 38 207 -57 minecraft:diorite
execute if score #zs room matches 6 run fill 36 208 -57 38 208 -57 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -54 13 207 -54 minecraft:diorite
execute if score #zs room matches 6 run fill 12 208 -54 13 208 -54 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -24 23 207 -23 minecraft:diorite
execute if score #zs room matches 6 run fill 21 208 -24 23 208 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 1 199 -57 4 199 -41 minecraft:clay
execute if score #zs room matches 6 run fill 1 200 -57 4 200 -41 minecraft:water
execute if score #zs room matches 6 run fill 5 199 -56 5 199 -42 minecraft:clay
execute if score #zs room matches 6 run fill 5 200 -56 5 200 -42 minecraft:water
execute if score #zs room matches 6 run fill 6 199 -53 7 199 -52 minecraft:clay
execute if score #zs room matches 6 run fill 6 200 -53 7 200 -52 minecraft:water
execute if score #zs room matches 6 run fill 35 199 -47 36 199 -41 minecraft:clay
execute if score #zs room matches 6 run fill 35 200 -47 36 200 -41 minecraft:water
execute if score #zs room matches 6 run fill 14 199 -46 18 199 -45 minecraft:clay
execute if score #zs room matches 6 run fill 14 200 -46 18 200 -45 minecraft:water
execute if score #zs room matches 6 run fill 13 199 -45 13 199 -43 minecraft:clay
execute if score #zs room matches 6 run fill 13 200 -45 13 200 -43 minecraft:water
execute if score #zs room matches 6 run fill 14 199 -44 15 199 -42 minecraft:clay
execute if score #zs room matches 6 run fill 14 200 -44 15 200 -42 minecraft:water
execute if score #zs room matches 6 run fill 25 199 -44 31 199 -41 minecraft:clay
execute if score #zs room matches 6 run fill 25 200 -44 31 200 -41 minecraft:water
execute if score #zs room matches 6 run fill 32 199 -43 32 199 -41 minecraft:clay
execute if score #zs room matches 6 run fill 32 200 -43 32 200 -41 minecraft:water
execute if score #zs room matches 6 run fill 1 199 -38 6 199 -37 minecraft:clay
execute if score #zs room matches 6 run fill 1 200 -38 6 200 -37 minecraft:water
execute if score #zs room matches 6 run fill 7 199 -37 7 199 -28 minecraft:clay
execute if score #zs room matches 6 run fill 7 200 -37 7 200 -28 minecraft:water
execute if score #zs room matches 6 run fill 5 199 -36 6 199 -36 minecraft:clay
execute if score #zs room matches 6 run fill 5 200 -36 6 200 -36 minecraft:water
execute if score #zs room matches 6 run fill 10 199 -36 10 199 -35 minecraft:clay
execute if score #zs room matches 6 run fill 10 200 -36 10 200 -35 minecraft:water
execute if score #zs room matches 6 run fill 13 199 -36 14 199 -35 minecraft:clay
execute if score #zs room matches 6 run fill 13 200 -36 14 200 -35 minecraft:water
execute if score #zs room matches 6 run fill 6 199 -35 6 199 -30 minecraft:clay
execute if score #zs room matches 6 run fill 6 200 -35 6 200 -30 minecraft:water
execute if score #zs room matches 6 run fill 11 199 -35 12 199 -34 minecraft:clay
execute if score #zs room matches 6 run fill 11 200 -35 12 200 -34 minecraft:water
execute if score #zs room matches 6 run fill 35 199 -33 38 199 -24 minecraft:clay
execute if score #zs room matches 6 run fill 35 200 -33 38 200 -24 minecraft:water
execute if score #zs room matches 6 run fill 8 199 -32 10 199 -30 minecraft:clay
execute if score #zs room matches 6 run fill 8 200 -32 10 200 -30 minecraft:water
execute if score #zs room matches 6 run fill 34 199 -32 34 199 -25 minecraft:clay
execute if score #zs room matches 6 run fill 34 200 -32 34 200 -25 minecraft:water
execute if score #zs room matches 6 run fill 8 199 -29 9 199 -28 minecraft:clay
execute if score #zs room matches 6 run fill 8 200 -29 9 200 -28 minecraft:water
execute if score #zs room matches 6 run fill 26 199 -28 27 199 -27 minecraft:clay
execute if score #zs room matches 6 run fill 26 200 -28 27 200 -27 minecraft:water
execute if score #zs room matches 6 run fill 32 199 -27 33 199 -26 minecraft:clay
execute if score #zs room matches 6 run fill 32 200 -27 33 200 -26 minecraft:water
execute if score #zs room matches 6 run fill 9 200 -35 9 200 -34 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 8 200 -34 8 200 -33 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 28 200 -27 30 200 -26 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 31 200 -26 31 200 -25 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 1 200 -58 5 200 -58 minecraft:sand
execute if score #zs room matches 6 run fill 5 200 -57 6 200 -57 minecraft:sand
execute if score #zs room matches 6 run fill 6 200 -56 6 200 -54 minecraft:sand
execute if score #zs room matches 6 run fill 6 200 -51 6 200 -41 minecraft:sand
execute if score #zs room matches 6 run fill 13 200 -47 16 200 -47 minecraft:sand
execute if score #zs room matches 6 run fill 18 200 -47 19 200 -47 minecraft:sand
execute if score #zs room matches 6 run fill 19 200 -46 19 200 -46 minecraft:sand
execute if score #zs room matches 6 run fill 12 200 -45 12 200 -44 minecraft:sand
execute if score #zs room matches 6 run fill 24 200 -45 32 200 -45 minecraft:sand
execute if score #zs room matches 6 run fill 32 200 -44 33 200 -44 minecraft:sand
execute if score #zs room matches 6 run fill 33 200 -43 33 200 -40 minecraft:sand
execute if score #zs room matches 6 run fill 12 200 -42 12 200 -42 minecraft:sand
execute if score #zs room matches 6 run fill 5 200 -41 5 200 -39 minecraft:sand
execute if score #zs room matches 6 run fill 13 200 -41 15 200 -41 minecraft:sand
execute if score #zs room matches 6 run fill 1 200 -40 4 200 -39 minecraft:sand
execute if score #zs room matches 6 run fill 25 200 -40 32 200 -40 minecraft:sand
execute if score #zs room matches 6 run fill 6 200 -39 7 200 -39 minecraft:sand
execute if score #zs room matches 6 run fill 7 200 -38 8 200 -38 minecraft:sand
execute if score #zs room matches 6 run fill 8 200 -37 8 200 -35 minecraft:sand
execute if score #zs room matches 6 run fill 34 200 -34 38 200 -34 minecraft:sand
execute if score #zs room matches 6 run fill 11 200 -33 11 200 -32 minecraft:sand
execute if score #zs room matches 6 run fill 33 200 -33 34 200 -33 minecraft:sand
execute if score #zs room matches 6 run fill 33 200 -32 33 200 -28 minecraft:sand
execute if score #zs room matches 6 run fill 11 200 -30 11 200 -29 minecraft:sand
execute if score #zs room matches 6 run fill 6 200 -29 6 200 -28 minecraft:sand
execute if score #zs room matches 6 run fill 10 200 -29 10 200 -29 minecraft:sand
execute if score #zs room matches 6 run fill 33 200 -25 33 200 -24 minecraft:sand
execute if score #zs room matches 6 run fill 34 200 -24 34 200 -23 minecraft:sand
execute if score #zs room matches 6 run fill 35 200 -23 38 200 -23 minecraft:sand
execute if score #zs room matches 6 run setblock 1 200 -38 minecraft:seagrass
execute if score #zs room matches 6 run setblock 2 200 -57 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock 2 200 -48 minecraft:seagrass
execute if score #zs room matches 6 run setblock 2 200 -38 minecraft:seagrass
execute if score #zs room matches 6 run setblock 2 200 -37 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock 3 200 -48 minecraft:seagrass
execute if score #zs room matches 6 run setblock 3 200 -46 minecraft:seagrass
execute if score #zs room matches 6 run setblock 4 200 -55 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 4 200 -49 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock 4 200 -47 minecraft:seagrass
execute if score #zs room matches 6 run setblock 4 200 -44 minecraft:seagrass
execute if score #zs room matches 6 run setblock 4 200 -42 minecraft:seagrass
execute if score #zs room matches 6 run setblock 5 200 -46 minecraft:seagrass
execute if score #zs room matches 6 run setblock 6 200 -38 minecraft:seagrass
execute if score #zs room matches 6 run setblock 8 200 -31 minecraft:seagrass
execute if score #zs room matches 6 run setblock 10 200 -32 minecraft:seagrass
execute if score #zs room matches 6 run setblock 18 200 -46 minecraft:seagrass
execute if score #zs room matches 6 run setblock 25 200 -43 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock 25 200 -41 minecraft:seagrass
execute if score #zs room matches 6 run setblock 26 200 -43 minecraft:seagrass
execute if score #zs room matches 6 run setblock 27 200 -28 minecraft:seagrass
execute if score #zs room matches 6 run setblock 29 200 -44 minecraft:seagrass
execute if score #zs room matches 6 run setblock 31 200 -43 minecraft:seagrass
execute if score #zs room matches 6 run setblock 35 200 -30 minecraft:seagrass
execute if score #zs room matches 6 run setblock 36 200 -28 minecraft:seagrass
execute if score #zs room matches 6 run setblock 37 200 -31 minecraft:seagrass
execute if score #zs room matches 6 run setblock 37 200 -28 minecraft:seagrass
execute if score #zs room matches 6 run setblock 37 200 -24 minecraft:seagrass
execute if score #zs room matches 7 positioned 12 204 -51 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 31 201 -36 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 7 positioned 21 202 -30 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned 12 203 -59 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 32 202 -59 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 34 201 -38 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 11 201 -41 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 7 positioned 31 202 -48 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned 7 201 -41 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 21 201 -55 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 9 202 -55 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 18 202 -59 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 16 203 -57 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 23 202 -34 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned 11 203 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 24 201 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 32 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 13 201 -40 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 19 202 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 38 203 -53 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 38 202 -44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 2 201 -36 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 37 201 -43 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 23 202 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 9 201 -47 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 19 202 -57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 13 201 -42 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 11 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 9 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 25 201 -54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 30 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 29 201 -49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 38 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 36 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 16 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 21 201 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 29 203 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 23 202 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 23 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 3 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 28 203 -57 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 13 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 25 204 -48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 24 202 -29 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 run setblock 8 208 -45 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 8 208 -44 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 9 208 -45 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 9 208 -44 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 13 209 -55 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 13 209 -54 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 13 209 -29 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 13 209 -28 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 14 209 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 19 209 -24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 19 209 -23 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 20 209 -24 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 20 209 -22 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 21 209 -24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 21 209 -23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 21 209 -22 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 22 209 -24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 22 209 -22 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 23 209 -24 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 23 209 -22 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 24 209 -24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 24 209 -23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 25 208 -24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 26 208 -24 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 27 209 -36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 27 209 -35 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 27 208 -24 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 27 208 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 28 209 -36 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 28 209 -35 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 28 208 -24 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 28 208 -23 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 28 208 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 29 208 -54 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 29 208 -24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 29 208 -23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 30 208 -55 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 30 208 -54 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 30 208 -53 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 31 208 -54 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 34 209 -53 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 34 209 -52 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 35 209 -54 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 35 209 -52 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 36 209 -57 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 36 209 -55 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 36 209 -53 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 37 209 -56 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 37 209 -55 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 38 209 -56 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 38 209 -55 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned 32 201 -34 run function rlk:room/prop/fo_tree
execute if score #zs room matches 8 positioned 33 201 -34 run function rlk:room/prop/fo_flower
return 8
