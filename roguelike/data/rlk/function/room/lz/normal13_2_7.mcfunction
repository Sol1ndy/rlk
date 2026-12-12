# 구역 건설 (normal13_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 2 run fill 20 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -40 38 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -40 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 21 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 25 200 -55 27 200 -54 minecraft:gravel
execute if score #zs room matches 5 run fill 29 200 -37 32 200 -36 minecraft:moss_block
execute if score #zs room matches 5 run fill 35 200 -44 37 200 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill 8 200 -48 10 200 -45 minecraft:gravel
execute if score #zs room matches 5 run fill 33 200 -49 34 200 -47 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 28 200 -21 31 200 -20 minecraft:gravel
execute if score #zs room matches 5 run fill 0 210 -49 0 210 -44 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -47 0 210 -43 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 -48 0 210 -45 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 210 -49 0 210 -46 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -51 0 210 -47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -49 0 210 -45 minecraft:diorite
execute if score #zs room matches 5 run fill 16 210 -60 19 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 14 209 -60 16 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 3 209 -60 7 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 6 207 -60 10 209 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill 12 207 -41 12 208 -41 minecraft:calcite
execute if score #zs room matches 5 run fill 17 210 -41 17 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 204 -41 12 204 -41 minecraft:prismarine
execute if score #zs room matches 5 run fill 3 201 -41 8 201 -41 minecraft:calcite
execute if score #zs room matches 5 run fill 15 209 -41 16 209 -41 minecraft:diorite
execute if score #zs room matches 5 run fill 39 210 -49 39 210 -44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -44 39 210 -43 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 203 -59 39 206 -56 minecraft:diorite
execute if score #zs room matches 5 run fill 39 209 -52 39 210 -50 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -50 39 210 -47 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 206 -48 39 206 -43 minecraft:prismarine
execute if score #zs room matches 5 run fill 30 204 -60 33 204 -60 minecraft:diorite
execute if score #zs room matches 5 run fill 27 201 -60 30 201 -60 minecraft:calcite
execute if score #zs room matches 5 run fill 26 209 -60 31 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 25 210 -60 27 210 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill 23 209 -60 23 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 204 -31 20 205 -26 minecraft:calcite
execute if score #zs room matches 5 run fill 20 209 -37 20 210 -32 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -30 20 210 -29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 207 -23 39 210 -22 minecraft:diorite
execute if score #zs room matches 5 run fill 39 210 -31 39 210 -27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -25 39 210 -22 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -31 39 210 -30 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -39 39 210 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 203 -32 39 203 -27 minecraft:diorite
execute if score #zs room matches 5 run fill 20 205 -6 20 206 -5 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 20 202 -9 20 203 -5 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 201 -19 20 202 -17 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 204 -17 39 204 -12 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 205 -14 39 206 -9 minecraft:diorite
execute if score #zs room matches 5 run fill 39 209 -4 39 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 25 208 -1 30 210 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 27 209 -1 30 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 31 208 -1 34 208 -1 minecraft:diorite
execute if score #zs room matches 5 run fill 29 209 -1 33 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -40 38 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 22 201 -52 22 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -50 6 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -50 21 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -50 23 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -49 7 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -49 16 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -47 5 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -47 16 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -47 25 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -46 3 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -46 21 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -46 24 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -45 20 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -45 34 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -44 34 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -43 26 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -42 2 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -42 27 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -42 33 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -41 28 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -41 32 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -40 31 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -30 35 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -28 23 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -28 35 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -27 29 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -26 25 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -25 26 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -25 29 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -23 28 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -13 31 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -12 28 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -10 26 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -10 31 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -9 31 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -5 35 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -4 25 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -3 23 201 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -3 34 201 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -2 24 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -2 33 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -49 3 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -49 3 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -49 21 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 -49 21 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -46 2 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -46 2 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -44 33 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill 26 202 -44 33 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -43 27 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -43 27 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -43 33 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -43 33 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -42 28 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 -42 28 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -42 32 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -42 32 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -41 31 201 -41 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 -41 31 202 -41 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -10 29 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -10 29 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -9 27 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -9 27 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -9 30 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 -9 30 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -8 30 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -8 30 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -5 31 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -5 31 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -4 26 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill 26 202 -4 26 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -4 30 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -4 30 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -3 25 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill 24 202 -3 25 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -3 29 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 -3 29 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -2 28 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 -2 28 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -43 32 202 -43 minecraft:dirt
execute if score #zs room matches 5 run fill 28 203 -43 32 203 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -42 31 202 -42 minecraft:dirt
execute if score #zs room matches 5 run fill 29 203 -42 31 203 -42 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -9 28 202 -8 minecraft:dirt
execute if score #zs room matches 5 run fill 28 203 -9 28 203 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -8 29 202 -8 minecraft:dirt
execute if score #zs room matches 5 run fill 29 203 -8 29 203 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -5 30 202 -5 minecraft:dirt
execute if score #zs room matches 5 run fill 29 203 -5 30 203 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -4 29 202 -4 minecraft:dirt
execute if score #zs room matches 5 run fill 27 203 -4 29 203 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -3 28 202 -3 minecraft:dirt
execute if score #zs room matches 5 run fill 26 203 -3 28 203 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -28 25 206 -27 minecraft:calcite
execute if score #zs room matches 5 run fill 24 207 -28 25 207 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -27 23 206 -27 minecraft:calcite
execute if score #zs room matches 5 run fill 23 207 -27 23 207 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -26 24 206 -26 minecraft:calcite
execute if score #zs room matches 5 run fill 24 207 -26 24 207 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -26 23 206 -26 minecraft:diorite
execute if score #zs room matches 5 run fill 23 207 -26 23 207 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -49 5 207 -49 minecraft:calcite
execute if score #zs room matches 5 run fill 4 208 -49 5 208 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -14 28 207 -14 minecraft:calcite
execute if score #zs room matches 5 run fill 27 208 -14 28 208 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -6 29 207 -6 minecraft:calcite
execute if score #zs room matches 5 run fill 27 208 -6 29 208 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -5 28 207 -5 minecraft:calcite
execute if score #zs room matches 5 run fill 27 208 -5 28 208 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -48 5 207 -48 minecraft:diorite
execute if score #zs room matches 5 run fill 4 208 -48 5 208 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -25 28 207 -24 minecraft:diorite
execute if score #zs room matches 5 run fill 27 208 -25 28 208 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -16 29 207 -15 minecraft:diorite
execute if score #zs room matches 5 run fill 28 208 -16 29 208 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -15 27 207 -15 minecraft:diorite
execute if score #zs room matches 5 run fill 27 208 -15 27 208 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -7 29 207 -7 minecraft:diorite
execute if score #zs room matches 5 run fill 28 208 -7 29 208 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 0 186 -57 5 199 -52 minecraft:stone
execute if score #zs room matches 5 run fill 7 186 -57 14 199 -52 minecraft:stone
execute if score #zs room matches 5 run fill 16 186 -57 20 199 -52 minecraft:stone
execute if score #zs room matches 5 run fill 20 186 -36 24 199 -32 minecraft:stone
execute if score #zs room matches 5 run fill 26 186 -36 32 199 -32 minecraft:stone
execute if score #zs room matches 5 run fill 34 186 -36 39 199 -32 minecraft:stone
execute if score #zs room matches 5 run fill 31 186 -26 39 199 -21 minecraft:stone
execute if score #zs room matches 5 run fill 1 186 -56 4 186 -53 minecraft:clay
execute if score #zs room matches 5 run fill 1 187 -56 4 188 -53 minecraft:water
execute if score #zs room matches 5 run fill 1 189 -56 4 201 -53 minecraft:air
execute if score #zs room matches 5 run fill 8 186 -56 13 186 -53 minecraft:clay
execute if score #zs room matches 5 run fill 8 187 -56 13 188 -53 minecraft:water
execute if score #zs room matches 5 run fill 8 189 -56 13 201 -53 minecraft:air
execute if score #zs room matches 5 run fill 17 186 -56 19 186 -53 minecraft:clay
execute if score #zs room matches 5 run fill 17 187 -56 19 188 -53 minecraft:water
execute if score #zs room matches 5 run fill 17 189 -56 19 201 -53 minecraft:air
execute if score #zs room matches 5 run fill 21 186 -35 23 186 -33 minecraft:clay
execute if score #zs room matches 5 run fill 21 187 -35 23 188 -33 minecraft:water
execute if score #zs room matches 5 run fill 21 189 -35 23 201 -33 minecraft:air
execute if score #zs room matches 5 run fill 27 186 -35 31 186 -33 minecraft:clay
execute if score #zs room matches 5 run fill 27 187 -35 31 188 -33 minecraft:water
execute if score #zs room matches 5 run fill 27 189 -35 31 201 -33 minecraft:air
execute if score #zs room matches 5 run fill 35 186 -35 38 186 -33 minecraft:clay
execute if score #zs room matches 5 run fill 35 187 -35 38 188 -33 minecraft:water
execute if score #zs room matches 5 run fill 35 189 -35 38 201 -33 minecraft:air
execute if score #zs room matches 5 run fill 32 186 -25 38 186 -22 minecraft:clay
execute if score #zs room matches 5 run fill 32 187 -25 38 188 -22 minecraft:water
execute if score #zs room matches 5 run fill 32 189 -25 38 201 -22 minecraft:air
execute if score #zs room matches 5 run fill 22 199 -59 34 199 -55 minecraft:clay
execute if score #zs room matches 5 run fill 22 200 -59 34 200 -55 minecraft:water
execute if score #zs room matches 5 run fill 22 199 -54 25 199 -53 minecraft:clay
execute if score #zs room matches 5 run fill 22 200 -54 25 200 -53 minecraft:water
execute if score #zs room matches 5 run fill 23 199 -52 25 199 -51 minecraft:clay
execute if score #zs room matches 5 run fill 23 200 -52 25 200 -51 minecraft:water
execute if score #zs room matches 5 run fill 8 199 -50 9 199 -48 minecraft:clay
execute if score #zs room matches 5 run fill 8 200 -50 9 200 -48 minecraft:water
execute if score #zs room matches 5 run fill 14 199 -50 14 199 -49 minecraft:clay
execute if score #zs room matches 5 run fill 14 200 -50 14 200 -49 minecraft:water
execute if score #zs room matches 5 run fill 24 199 -50 25 199 -49 minecraft:clay
execute if score #zs room matches 5 run fill 24 200 -50 25 200 -49 minecraft:water
execute if score #zs room matches 5 run fill 10 199 -49 10 199 -48 minecraft:clay
execute if score #zs room matches 5 run fill 10 200 -49 10 200 -48 minecraft:water
execute if score #zs room matches 5 run fill 16 199 -45 17 199 -42 minecraft:clay
execute if score #zs room matches 5 run fill 16 200 -45 17 200 -42 minecraft:water
execute if score #zs room matches 5 run fill 18 199 -44 19 199 -42 minecraft:clay
execute if score #zs room matches 5 run fill 18 200 -44 19 200 -42 minecraft:water
execute if score #zs room matches 5 run fill 27 199 -39 29 199 -38 minecraft:clay
execute if score #zs room matches 5 run fill 27 200 -39 29 200 -38 minecraft:water
execute if score #zs room matches 5 run fill 34 199 -18 38 199 -6 minecraft:clay
execute if score #zs room matches 5 run fill 34 200 -18 38 200 -6 minecraft:water
execute if score #zs room matches 5 run fill 33 199 -17 33 199 -6 minecraft:clay
execute if score #zs room matches 5 run fill 33 200 -17 33 200 -6 minecraft:water
execute if score #zs room matches 5 run fill 32 199 -10 32 199 -9 minecraft:clay
execute if score #zs room matches 5 run fill 32 200 -10 32 200 -9 minecraft:water
execute if score #zs room matches 5 run fill 36 199 -5 38 199 -5 minecraft:clay
execute if score #zs room matches 5 run fill 36 200 -5 38 200 -5 minecraft:water
execute if score #zs room matches 5 run fill 11 200 -50 11 200 -49 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 13 200 -50 13 200 -49 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 12 200 -49 12 200 -48 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 21 200 -59 21 200 -59 minecraft:sand
execute if score #zs room matches 5 run fill 35 200 -59 35 200 -56 minecraft:sand
execute if score #zs room matches 5 run fill 7 200 -50 7 200 -50 minecraft:sand
execute if score #zs room matches 5 run fill 10 200 -50 10 200 -50 minecraft:sand
execute if score #zs room matches 5 run fill 24 200 -48 24 200 -48 minecraft:sand
execute if score #zs room matches 5 run fill 8 200 -47 9 200 -47 minecraft:sand
execute if score #zs room matches 5 run fill 20 200 -44 20 200 -41 minecraft:sand
execute if score #zs room matches 5 run fill 27 200 -40 28 200 -40 minecraft:sand
execute if score #zs room matches 5 run fill 26 200 -39 26 200 -38 minecraft:sand
execute if score #zs room matches 5 run fill 30 200 -38 30 200 -38 minecraft:sand
execute if score #zs room matches 5 run fill 33 200 -19 38 200 -19 minecraft:sand
execute if score #zs room matches 5 run fill 32 200 -18 33 200 -18 minecraft:sand
execute if score #zs room matches 5 run fill 32 200 -17 32 200 -11 minecraft:sand
execute if score #zs room matches 5 run fill 32 200 -8 32 200 -6 minecraft:sand
execute if score #zs room matches 5 run fill 36 200 -4 38 200 -4 minecraft:sand
execute if score #zs room matches 5 run setblock 8 200 -50 minecraft:seagrass
execute if score #zs room matches 5 run setblock 8 200 -48 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 10 200 -49 minecraft:seagrass
execute if score #zs room matches 5 run setblock 17 200 -43 minecraft:seagrass
execute if score #zs room matches 5 run setblock 19 200 -42 minecraft:seagrass
execute if score #zs room matches 5 run setblock 22 200 -57 minecraft:seagrass
execute if score #zs room matches 5 run setblock 23 200 -51 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 24 200 -51 minecraft:seagrass
execute if score #zs room matches 5 run setblock 24 200 -50 minecraft:seagrass
execute if score #zs room matches 5 run setblock 25 200 -59 minecraft:seagrass
execute if score #zs room matches 5 run setblock 25 200 -58 minecraft:seagrass
execute if score #zs room matches 5 run setblock 25 200 -52 minecraft:seagrass
execute if score #zs room matches 5 run setblock 28 200 -57 minecraft:seagrass
execute if score #zs room matches 5 run setblock 28 200 -56 minecraft:seagrass
execute if score #zs room matches 5 run setblock 29 200 -55 minecraft:seagrass
execute if score #zs room matches 5 run setblock 29 200 -38 minecraft:seagrass
execute if score #zs room matches 5 run setblock 32 200 -59 minecraft:seagrass
execute if score #zs room matches 5 run setblock 32 200 -9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 33 200 -11 minecraft:seagrass
execute if score #zs room matches 5 run setblock 34 200 -58 minecraft:seagrass
execute if score #zs room matches 5 run setblock 34 200 -17 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 34 200 -6 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 35 200 -17 minecraft:seagrass
execute if score #zs room matches 5 run setblock 35 200 -16 minecraft:seagrass
execute if score #zs room matches 5 run setblock 35 200 -15 minecraft:seagrass
execute if score #zs room matches 5 run setblock 35 200 -11 minecraft:seagrass
execute if score #zs room matches 5 run setblock 35 200 -7 minecraft:seagrass
execute if score #zs room matches 5 run setblock 36 200 -9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 36 200 -7 minecraft:seagrass
execute if score #zs room matches 5 run setblock 37 200 -6 minecraft:seagrass
execute if score #zs room matches 5 run setblock 37 200 -5 minecraft:seagrass
execute if score #zs room matches 5 run setblock 38 200 -10 minecraft:seagrass
execute if score #zs room matches 5 run setblock 38 200 -6 minecraft:seagrass
execute if score #zs room matches 6 positioned 22 201 -41 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 6 201 -52 run function rlk:room/prop/fo_crates
execute if score #zs room matches 8 positioned 35 201 -50 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned 30 201 -18 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned 21 201 -21 run function rlk:room/prop/fo_crates
execute if score #zs room matches 11 positioned 24 202 -45 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 11 positioned 35 201 -38 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 11 positioned 24 201 -36 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 11 positioned 26 201 -21 run function rlk:room/prop/fo_crates
execute if score #zs room matches 11 positioned 35 201 -46 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 11 positioned 25 203 -2 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 11 positioned 36 201 -53 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 11 positioned 17 201 -52 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 11 positioned 25 203 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 30 201 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 17 201 -52 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 30 201 -20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 2 201 -56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 32 201 -13 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 26 202 -45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 17 201 -57 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 34 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 17 201 -57 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 37 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 6 201 -52 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 33 201 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 35 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 34 201 -20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 22 202 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 30 201 -25 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 20 201 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 23 201 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 32 201 -54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 3 203 -49 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 36 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 6 201 -59 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 12 201 -54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 22 201 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 30 203 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 21 201 -5 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 22 201 -5 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 25 201 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 15 201 -51 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 run setblock 4 209 -49 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 4 209 -48 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 24 208 -28 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 24 208 -27 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 24 208 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 25 208 -28 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 27 209 -15 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 27 209 -6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 28 209 -24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 28 209 -5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 29 209 -15 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 29 209 -7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 29 209 -6 minecraft:short_grass keep
execute if score #zs room matches 12 positioned 24 201 -20 run function rlk:room/prop/fo_tree
return 12
