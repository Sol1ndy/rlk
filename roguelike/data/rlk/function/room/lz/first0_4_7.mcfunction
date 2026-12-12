# 구역 건설 (first0_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 40 201 -40 40 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 41 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 48 200 -30 49 200 -28 minecraft:calcite
execute if score #zs room matches 5 run fill 30 200 14 34 200 15 minecraft:calcite
execute if score #zs room matches 5 run fill 23 200 -13 25 200 -10 minecraft:calcite
execute if score #zs room matches 5 run fill 42 200 -19 43 200 -16 minecraft:gravel
execute if score #zs room matches 5 run fill 32 200 -7 36 200 -6 minecraft:gravel
execute if score #zs room matches 5 run fill 31 200 -5 34 200 -2 minecraft:gravel
execute if score #zs room matches 5 run fill 30 200 14 34 200 17 minecraft:calcite
execute if score #zs room matches 5 run fill 22 200 2 24 200 5 minecraft:calcite
execute if score #zs room matches 5 run fill 24 200 6 26 200 7 minecraft:calcite
execute if score #zs room matches 5 run fill 24 200 -6 26 200 -4 minecraft:moss_block
execute if score #zs room matches 5 run fill 49 200 -24 51 200 -23 minecraft:moss_block
execute if score #zs room matches 5 run fill 25 200 1 26 200 3 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 210 -8 20 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -6 20 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 202 -18 20 202 -14 minecraft:diorite
execute if score #zs room matches 5 run fill 20 209 -15 20 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 207 -20 29 207 -20 minecraft:diorite
execute if score #zs room matches 5 run fill 25 210 -20 25 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 202 -20 32 205 -20 minecraft:prismarine
execute if score #zs room matches 5 run fill 31 210 -20 35 210 -20 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 20 204 1 20 205 6 minecraft:calcite
execute if score #zs room matches 5 run fill 20 209 2 20 210 7 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 210 12 20 210 14 minecraft:diorite
execute if score #zs room matches 5 run fill 20 209 10 20 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 10 20 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 206 14 39 209 18 minecraft:calcite
execute if score #zs room matches 5 run fill 39 210 9 39 210 9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 2 39 210 2 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 22 206 19 22 208 19 minecraft:prismarine
execute if score #zs room matches 5 run fill 32 210 19 35 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 19 24 209 19 minecraft:calcite
execute if score #zs room matches 5 run fill 31 208 19 35 210 19 minecraft:prismarine
execute if score #zs room matches 5 run fill 28 205 19 30 208 19 minecraft:calcite
execute if score #zs room matches 5 run fill 31 210 19 35 210 19 minecraft:calcite
execute if score #zs room matches 5 run fill 40 204 -39 40 205 -38 minecraft:moss_block
execute if score #zs room matches 5 run fill 40 210 -35 40 210 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 40 209 -23 40 210 -22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 40 201 -22 40 202 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 40 210 -35 40 210 -32 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 40 206 -23 40 207 -22 minecraft:prismarine
execute if score #zs room matches 5 run fill 59 204 -23 59 206 -23 minecraft:calcite
execute if score #zs room matches 5 run fill 59 210 -32 59 210 -30 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 -24 59 210 -22 minecraft:moss_block
execute if score #zs room matches 5 run fill 40 210 -40 41 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 50 201 -40 53 203 -40 minecraft:prismarine
execute if score #zs room matches 5 run fill 46 209 -40 47 210 -40 minecraft:diorite
execute if score #zs room matches 5 run fill 59 209 -19 59 210 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 205 -4 59 205 -3 minecraft:calcite
execute if score #zs room matches 5 run fill 59 207 -9 59 210 -8 minecraft:calcite
execute if score #zs room matches 5 run fill 56 210 -1 59 210 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 52 209 -1 55 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 51 207 -1 56 209 -1 minecraft:diorite
execute if score #zs room matches 5 run fill 50 206 -1 53 209 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 41 202 -1 44 204 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 47 210 -1 49 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 38 210 18 minecraft:air
execute if score #zs room matches 5 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 55 201 -37 58 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -36 54 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -35 53 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -34 52 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -30 51 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -29 45 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -28 58 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -27 58 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -21 41 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -21 57 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -20 40 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -20 52 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -20 58 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -19 30 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -19 51 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -17 31 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -16 30 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -16 32 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -16 39 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -16 51 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -15 34 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 -15 37 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -14 36 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -14 52 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -14 58 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -13 51 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -13 55 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -9 53 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 2 35 201 2 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 9 36 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 10 35 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 10 37 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 11 31 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 11 38 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 12 25 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 13 27 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 13 35 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 14 23 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 14 36 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -30 43 201 -30 minecraft:calcite
execute if score #zs room matches 6 run fill 43 202 -30 43 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -9 52 201 -9 minecraft:calcite
execute if score #zs room matches 6 run fill 52 202 -9 52 202 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -7 52 201 -7 minecraft:calcite
execute if score #zs room matches 6 run fill 52 202 -7 52 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 3 33 201 3 minecraft:calcite
execute if score #zs room matches 6 run fill 33 202 3 33 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 3 35 201 3 minecraft:calcite
execute if score #zs room matches 6 run fill 35 202 3 35 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -30 45 201 -30 minecraft:diorite
execute if score #zs room matches 6 run fill 45 202 -30 45 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -35 58 201 -32 minecraft:dirt
execute if score #zs room matches 6 run fill 54 202 -35 58 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -34 53 201 -32 minecraft:dirt
execute if score #zs room matches 6 run fill 53 202 -34 53 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -31 58 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 55 202 -31 58 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 44 201 -30 44 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill 44 202 -30 44 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -29 54 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 54 202 -29 54 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -20 57 201 -20 minecraft:dirt
execute if score #zs room matches 6 run fill 53 202 -20 57 202 -20 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -19 35 201 -18 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 -19 35 202 -18 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -19 53 201 -19 minecraft:dirt
execute if score #zs room matches 6 run fill 52 202 -19 53 202 -19 minecraft:podzol
execute if score #zs room matches 6 run fill 57 201 -19 58 201 -19 minecraft:dirt
execute if score #zs room matches 6 run fill 57 202 -19 58 202 -19 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -18 52 201 -15 minecraft:dirt
execute if score #zs room matches 6 run fill 52 202 -18 52 202 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -18 58 201 -15 minecraft:dirt
execute if score #zs room matches 6 run fill 58 202 -18 58 202 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -17 35 201 -17 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 -17 35 202 -17 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -16 37 201 -16 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -16 37 202 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -15 36 201 -15 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 -15 36 202 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -15 53 201 -14 minecraft:dirt
execute if score #zs room matches 6 run fill 53 202 -15 53 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 57 201 -15 57 201 -14 minecraft:dirt
execute if score #zs room matches 6 run fill 57 202 -15 57 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -14 56 201 -14 minecraft:dirt
execute if score #zs room matches 6 run fill 54 202 -14 56 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -8 52 201 -8 minecraft:dirt
execute if score #zs room matches 6 run fill 52 202 -8 52 202 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 3 34 201 3 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 3 34 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 11 36 201 12 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 11 36 202 12 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 13 36 201 13 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 13 36 202 13 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 14 22 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 14 22 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -36 44 202 -31 minecraft:calcite
execute if score #zs room matches 6 run fill 43 203 -36 44 203 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -36 49 202 -35 minecraft:calcite
execute if score #zs room matches 6 run fill 48 203 -36 49 203 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -34 47 202 -33 minecraft:calcite
execute if score #zs room matches 6 run fill 45 203 -34 47 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -32 49 202 -31 minecraft:calcite
execute if score #zs room matches 6 run fill 48 203 -32 49 203 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -12 51 202 -9 minecraft:calcite
execute if score #zs room matches 6 run fill 46 203 -12 51 203 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -8 51 202 -7 minecraft:calcite
execute if score #zs room matches 6 run fill 48 203 -8 51 203 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -6 50 202 -6 minecraft:calcite
execute if score #zs room matches 6 run fill 48 203 -6 50 203 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 6 32 202 9 minecraft:calcite
execute if score #zs room matches 6 run fill 30 203 6 32 203 9 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 8 35 202 9 minecraft:calcite
execute if score #zs room matches 6 run fill 33 203 8 35 203 9 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -36 47 202 -35 minecraft:diorite
execute if score #zs room matches 6 run fill 45 203 -36 47 203 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -34 49 202 -33 minecraft:diorite
execute if score #zs room matches 6 run fill 48 203 -34 49 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -32 47 202 -31 minecraft:diorite
execute if score #zs room matches 6 run fill 45 203 -32 47 203 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -8 47 202 -6 minecraft:diorite
execute if score #zs room matches 6 run fill 46 203 -8 47 203 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -6 51 202 -6 minecraft:diorite
execute if score #zs room matches 6 run fill 51 203 -6 51 203 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 4 35 202 5 minecraft:diorite
execute if score #zs room matches 6 run fill 30 203 4 35 203 5 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 6 35 202 7 minecraft:diorite
execute if score #zs room matches 6 run fill 33 203 6 35 203 7 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -19 56 202 -18 minecraft:dirt
execute if score #zs room matches 6 run fill 54 203 -19 56 203 -18 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -18 53 202 -18 minecraft:dirt
execute if score #zs room matches 6 run fill 53 203 -18 53 203 -18 minecraft:podzol
execute if score #zs room matches 6 run fill 57 201 -18 57 202 -16 minecraft:dirt
execute if score #zs room matches 6 run fill 57 203 -18 57 203 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -17 56 202 -15 minecraft:dirt
execute if score #zs room matches 6 run fill 55 203 -17 56 203 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -15 54 202 -15 minecraft:dirt
execute if score #zs room matches 6 run fill 54 203 -15 54 203 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -39 54 206 -37 minecraft:calcite
execute if score #zs room matches 6 run fill 52 207 -39 54 207 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -25 55 206 -24 minecraft:calcite
execute if score #zs room matches 6 run fill 54 207 -25 55 207 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -17 28 206 -16 minecraft:diorite
execute if score #zs room matches 6 run fill 27 207 -17 28 207 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 4 38 206 6 minecraft:diorite
execute if score #zs room matches 6 run fill 38 207 4 38 207 6 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -31 54 207 -30 minecraft:calcite
execute if score #zs room matches 6 run fill 53 208 -31 54 208 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -30 52 207 -29 minecraft:calcite
execute if score #zs room matches 6 run fill 52 208 -30 52 208 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -29 53 207 -29 minecraft:calcite
execute if score #zs room matches 6 run fill 53 208 -29 53 208 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -19 38 207 -17 minecraft:calcite
execute if score #zs room matches 7 run fill 36 208 -19 38 208 -17 minecraft:podzol
execute if score #zs room matches 7 run fill 39 201 -18 39 207 -17 minecraft:calcite
execute if score #zs room matches 7 run fill 39 208 -18 39 208 -17 minecraft:podzol
execute if score #zs room matches 7 run fill 53 201 -17 54 207 -16 minecraft:calcite
execute if score #zs room matches 7 run fill 53 208 -17 54 208 -16 minecraft:podzol
execute if score #zs room matches 7 run fill 44 201 -15 44 207 -14 minecraft:calcite
execute if score #zs room matches 7 run fill 44 208 -15 44 208 -14 minecraft:podzol
execute if score #zs room matches 7 run fill 56 201 -13 56 207 -13 minecraft:calcite
execute if score #zs room matches 7 run fill 56 208 -13 56 208 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 57 201 -12 58 207 -11 minecraft:calcite
execute if score #zs room matches 7 run fill 57 208 -12 58 208 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 39 201 -19 39 207 -19 minecraft:diorite
execute if score #zs room matches 7 run fill 39 208 -19 39 208 -19 minecraft:podzol
execute if score #zs room matches 7 run fill 45 201 -16 46 207 -15 minecraft:diorite
execute if score #zs room matches 7 run fill 45 208 -16 46 208 -15 minecraft:podzol
execute if score #zs room matches 7 run fill 45 201 -14 45 207 -14 minecraft:diorite
execute if score #zs room matches 7 run fill 45 208 -14 45 208 -14 minecraft:podzol
execute if score #zs room matches 7 run fill 57 201 -13 58 207 -13 minecraft:diorite
execute if score #zs room matches 7 run fill 57 208 -13 58 208 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 56 201 -12 56 207 -11 minecraft:diorite
execute if score #zs room matches 7 run fill 56 208 -12 56 208 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 41 199 -39 49 199 -37 minecraft:clay
execute if score #zs room matches 7 run fill 41 200 -39 49 200 -37 minecraft:water
execute if score #zs room matches 7 run fill 41 199 -36 42 199 -36 minecraft:clay
execute if score #zs room matches 7 run fill 41 200 -36 42 200 -36 minecraft:water
execute if score #zs room matches 7 run fill 46 199 -30 48 199 -28 minecraft:clay
execute if score #zs room matches 7 run fill 46 200 -30 48 200 -28 minecraft:water
execute if score #zs room matches 7 run fill 44 199 -8 45 199 -7 minecraft:clay
execute if score #zs room matches 7 run fill 44 200 -8 45 200 -7 minecraft:water
execute if score #zs room matches 7 run fill 40 199 -7 43 199 -6 minecraft:clay
execute if score #zs room matches 7 run fill 40 200 -7 43 200 -6 minecraft:water
execute if score #zs room matches 7 run fill 21 199 -6 22 199 -5 minecraft:clay
execute if score #zs room matches 7 run fill 21 200 -6 22 200 -5 minecraft:water
execute if score #zs room matches 7 run fill 23 199 -5 27 199 -4 minecraft:clay
execute if score #zs room matches 7 run fill 23 200 -5 27 200 -4 minecraft:water
execute if score #zs room matches 7 run fill 28 199 0 30 199 3 minecraft:clay
execute if score #zs room matches 7 run fill 28 200 0 30 200 3 minecraft:water
execute if score #zs room matches 7 run fill 27 199 4 29 199 7 minecraft:clay
execute if score #zs room matches 7 run fill 27 200 4 29 200 7 minecraft:water
execute if score #zs room matches 7 run fill 21 199 6 23 199 11 minecraft:clay
execute if score #zs room matches 7 run fill 21 200 6 23 200 11 minecraft:water
execute if score #zs room matches 7 run fill 24 199 7 24 199 11 minecraft:clay
execute if score #zs room matches 7 run fill 24 200 7 24 200 11 minecraft:water
execute if score #zs room matches 7 run fill 50 200 -39 50 200 -36 minecraft:sand
execute if score #zs room matches 7 run fill 41 200 -35 42 200 -35 minecraft:sand
execute if score #zs room matches 7 run fill 49 200 -30 49 200 -30 minecraft:sand
execute if score #zs room matches 7 run fill 45 200 -28 45 200 -27 minecraft:sand
execute if score #zs room matches 7 run fill 49 200 -28 49 200 -28 minecraft:sand
execute if score #zs room matches 7 run fill 46 200 -27 47 200 -27 minecraft:sand
execute if score #zs room matches 7 run fill 21 200 5 24 200 5 minecraft:sand
execute if score #zs room matches 7 run fill 24 200 6 25 200 6 minecraft:sand
execute if score #zs room matches 7 run fill 25 200 7 25 200 11 minecraft:sand
execute if score #zs room matches 7 run setblock 21 200 7 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 7 run setblock 21 200 10 minecraft:seagrass
execute if score #zs room matches 7 run setblock 23 200 8 minecraft:seagrass
execute if score #zs room matches 7 run setblock 28 200 1 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 7 run setblock 28 200 3 minecraft:seagrass
execute if score #zs room matches 7 run setblock 28 200 7 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock 40 200 -6 minecraft:seagrass
execute if score #zs room matches 7 run setblock 45 200 -38 minecraft:seagrass
execute if score #zs room matches 7 run setblock 45 200 -8 minecraft:seagrass
execute if score #zs room matches 7 run setblock 48 200 -39 minecraft:seagrass
execute if score #zs room matches 7 run setblock 48 200 -29 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 7 positioned 32 202 13 run function rlk:room/prop/fo_bench
execute if score #zs room matches 7 positioned 31 203 -19 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 48 201 -24 run function rlk:room/prop/fo_tree_c
execute if score #zs room matches 7 positioned 31 201 -2 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 57 201 -7 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned 26 201 12 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 28 201 11 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 41 201 -11 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 54 204 -15 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 54 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 51 204 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 35 203 11 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 49 204 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 56 203 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 33 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 41 202 -21 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 41 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 40 201 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 24 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 53 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 58 201 -26 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 52 202 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 42 201 -16 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 25 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 45 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 51 201 -21 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 35 203 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 36 201 -1 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 55 202 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 53 202 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 57 204 -16 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 33 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 37 202 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 29 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 32 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 22 201 -19 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 34 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 55 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 32 201 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 run setblock 27 208 -17 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 27 208 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 28 208 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 28 208 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 37 209 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 37 209 -17 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 38 209 -19 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 38 209 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 38 208 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 38 208 5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 39 209 -19 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 39 209 -17 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 44 209 -14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 45 209 -16 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 45 209 -15 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 46 209 -15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 52 208 -39 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 52 208 -38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 52 208 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 52 209 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 53 209 -31 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 53 209 -30 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 53 209 -17 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 53 209 -16 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 54 208 -39 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 54 208 -38 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 54 209 -30 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 54 208 -25 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 55 208 -25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 56 209 -13 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 57 209 -13 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 57 209 -12 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 58 209 -13 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 58 209 -12 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 58 209 -11 minecraft:short_grass keep
return 8
