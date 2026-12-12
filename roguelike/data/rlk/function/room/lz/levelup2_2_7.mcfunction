# 구역 건설 (levelup2_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -22 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -39 38 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 20 209 -39 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -1 39 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -20 39 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 21 209 -20 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 24 200 -7 25 200 -5 minecraft:calcite
execute if score #zs room matches 5 run fill 23 200 -8 25 200 -5 minecraft:gravel
execute if score #zs room matches 5 run fill 46 200 -7 50 200 -5 minecraft:calcite
execute if score #zs room matches 5 run fill 28 200 -31 32 200 -29 minecraft:moss_block
execute if score #zs room matches 5 run fill 15 200 -23 16 200 -22 minecraft:gravel
execute if score #zs room matches 5 run fill 2 200 -31 3 200 -30 minecraft:gravel
execute if score #zs room matches 5 run fill 25 200 -31 27 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 32 200 -11 36 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 26 200 -32 30 200 -30 minecraft:gravel
execute if score #zs room matches 5 run fill 0 210 -33 0 210 -29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -36 0 210 -32 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -38 0 210 -34 minecraft:diorite
execute if score #zs room matches 5 run fill 0 209 -23 0 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 205 -30 0 205 -28 minecraft:calcite
execute if score #zs room matches 5 run fill 0 209 -36 0 210 -33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 3 210 -40 4 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 3 210 -40 8 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 11 201 -40 11 204 -40 minecraft:prismarine
execute if score #zs room matches 5 run fill 7 209 -40 12 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 7 210 -40 11 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 1 203 -21 6 205 -21 minecraft:calcite
execute if score #zs room matches 5 run fill 1 205 -21 6 206 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 16 202 -21 19 203 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 15 202 -21 19 202 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 208 -24 39 209 -23 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 39 210 -30 39 210 -30 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 203 -30 39 205 -27 minecraft:moss_block
execute if score #zs room matches 5 run fill 38 208 -40 39 208 -40 minecraft:calcite
execute if score #zs room matches 5 run fill 34 205 -40 34 208 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 210 -40 21 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 23 207 -40 25 208 -40 minecraft:diorite
execute if score #zs room matches 5 run fill 20 210 -7 20 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -8 20 210 -6 minecraft:calcite
execute if score #zs room matches 5 run fill 20 206 -19 20 209 -17 minecraft:diorite
execute if score #zs room matches 5 run fill 20 209 -12 20 210 -7 minecraft:moss_block
execute if score #zs room matches 5 run fill 38 209 -1 39 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 34 204 -1 36 207 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 22 210 -1 27 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 23 210 -1 23 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 205 -1 25 206 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 210 -17 59 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 -9 59 210 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 -11 59 210 -7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 -8 59 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 55 208 -20 57 210 -20 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 50 201 -20 55 203 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 56 210 -20 57 210 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 56 204 -1 57 204 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 46 210 -1 47 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 42 203 -1 45 206 -1 minecraft:prismarine
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 19 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -39 38 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 32 201 -39 32 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -37 31 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -36 32 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -35 34 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -34 35 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -33 38 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -32 36 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -27 6 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -26 36 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -25 34 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -24 3 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -24 27 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -24 37 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -23 3 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -22 26 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -21 23 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -20 22 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -19 21 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 -19 57 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -18 58 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -17 54 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -16 31 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -16 53 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -15 52 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -14 30 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -13 29 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -12 28 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -12 53 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -11 54 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -11 58 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -10 53 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -10 57 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -9 40 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -9 46 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -8 37 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -8 42 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -7 35 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -7 43 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -5 34 201 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -4 43 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -3 44 201 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -12 41 201 -12 minecraft:calcite
execute if score #zs room matches 5 run fill 41 202 -12 41 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -10 44 201 -10 minecraft:calcite
execute if score #zs room matches 5 run fill 44 202 -10 44 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -10 46 201 -10 minecraft:calcite
execute if score #zs room matches 5 run fill 46 202 -10 46 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -14 41 201 -14 minecraft:diorite
execute if score #zs room matches 5 run fill 41 202 -14 41 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -39 34 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -39 34 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -39 38 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -39 38 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -38 33 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -38 33 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -37 32 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -37 32 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -36 34 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 -36 34 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -35 35 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -35 35 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -35 38 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -35 38 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -34 37 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -34 37 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -33 36 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -33 36 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -23 2 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -23 2 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -17 57 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 55 202 -17 57 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -16 54 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill 54 202 -16 54 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -16 58 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill 58 202 -16 58 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -15 53 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 53 202 -15 53 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -13 41 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 41 202 -13 41 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -10 45 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill 45 202 -10 45 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -15 44 202 -13 minecraft:calcite
execute if score #zs room matches 5 run fill 42 203 -15 44 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -15 48 202 -11 minecraft:calcite
execute if score #zs room matches 5 run fill 48 203 -15 48 203 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -12 40 202 -12 minecraft:calcite
execute if score #zs room matches 5 run fill 40 203 -12 40 203 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -12 47 202 -11 minecraft:calcite
execute if score #zs room matches 5 run fill 45 203 -12 47 203 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -15 47 202 -13 minecraft:diorite
execute if score #zs room matches 5 run fill 45 203 -15 47 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -14 40 202 -14 minecraft:diorite
execute if score #zs room matches 5 run fill 40 203 -14 40 203 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -12 44 202 -11 minecraft:diorite
execute if score #zs room matches 5 run fill 42 203 -12 44 203 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -39 37 202 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 35 203 -39 37 203 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -38 34 202 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 34 203 -38 34 203 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -38 38 202 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 38 203 -38 38 203 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -35 37 202 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 36 203 -35 37 203 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -13 40 202 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 40 203 -13 40 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -15 39 203 -15 minecraft:calcite
execute if score #zs room matches 5 run fill 34 204 -15 39 204 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -14 38 203 -13 minecraft:calcite
execute if score #zs room matches 5 run fill 34 204 -14 38 204 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -12 39 203 -12 minecraft:calcite
execute if score #zs room matches 5 run fill 39 204 -12 39 204 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -14 39 203 -13 minecraft:diorite
execute if score #zs room matches 5 run fill 39 204 -14 39 204 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -12 38 203 -12 minecraft:diorite
execute if score #zs room matches 5 run fill 34 204 -12 38 204 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -29 16 206 -29 minecraft:calcite
execute if score #zs room matches 5 run fill 15 207 -29 16 207 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -4 52 206 -4 minecraft:calcite
execute if score #zs room matches 5 run fill 52 207 -4 52 207 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -28 16 206 -28 minecraft:diorite
execute if score #zs room matches 5 run fill 15 207 -28 16 207 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -6 52 206 -5 minecraft:diorite
execute if score #zs room matches 5 run fill 52 207 -6 52 207 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -5 51 206 -5 minecraft:diorite
execute if score #zs room matches 5 run fill 51 207 -5 51 207 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -5 53 206 -5 minecraft:diorite
execute if score #zs room matches 5 run fill 53 207 -5 53 207 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -19 56 207 -18 minecraft:calcite
execute if score #zs room matches 5 run fill 54 208 -19 56 208 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -18 53 207 -18 minecraft:calcite
execute if score #zs room matches 5 run fill 52 208 -18 53 208 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -6 44 207 -5 minecraft:calcite
execute if score #zs room matches 5 run fill 44 208 -6 44 208 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -5 43 207 -5 minecraft:calcite
execute if score #zs room matches 5 run fill 43 208 -5 43 208 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -19 53 207 -19 minecraft:diorite
execute if score #zs room matches 5 run fill 52 208 -19 53 208 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -11 24 207 -10 minecraft:diorite
execute if score #zs room matches 5 run fill 23 208 -11 24 208 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -5 45 207 -5 minecraft:diorite
execute if score #zs room matches 5 run fill 45 208 -5 45 208 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -4 44 207 -4 minecraft:diorite
execute if score #zs room matches 5 run fill 44 208 -4 44 208 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 21 199 -27 25 199 -23 minecraft:clay
execute if score #zs room matches 5 run fill 21 200 -27 25 200 -23 minecraft:water
execute if score #zs room matches 5 run fill 20 199 -26 20 199 -21 minecraft:clay
execute if score #zs room matches 5 run fill 20 200 -26 20 200 -21 minecraft:water
execute if score #zs room matches 5 run fill 26 199 -25 26 199 -23 minecraft:clay
execute if score #zs room matches 5 run fill 26 200 -25 26 200 -23 minecraft:water
execute if score #zs room matches 5 run fill 21 199 -22 23 199 -22 minecraft:clay
execute if score #zs room matches 5 run fill 21 200 -22 23 200 -22 minecraft:water
execute if score #zs room matches 5 run fill 21 199 -21 22 199 -21 minecraft:clay
execute if score #zs room matches 5 run fill 21 200 -21 22 200 -21 minecraft:water
execute if score #zs room matches 5 run fill 49 199 -15 50 199 -11 minecraft:clay
execute if score #zs room matches 5 run fill 49 200 -15 50 200 -11 minecraft:water
execute if score #zs room matches 5 run fill 51 199 -12 51 199 -11 minecraft:clay
execute if score #zs room matches 5 run fill 51 200 -12 51 200 -11 minecraft:water
execute if score #zs room matches 5 run fill 28 199 -11 32 199 -9 minecraft:clay
execute if score #zs room matches 5 run fill 28 200 -11 32 200 -9 minecraft:water
execute if score #zs room matches 5 run fill 47 199 -10 48 199 -8 minecraft:clay
execute if score #zs room matches 5 run fill 47 200 -10 48 200 -8 minecraft:water
execute if score #zs room matches 5 run fill 26 199 -6 30 199 -5 minecraft:clay
execute if score #zs room matches 5 run fill 26 200 -6 30 200 -5 minecraft:water
execute if score #zs room matches 5 run fill 33 199 -6 33 199 -5 minecraft:clay
execute if score #zs room matches 5 run fill 33 200 -6 33 200 -5 minecraft:water
execute if score #zs room matches 5 run fill 21 199 -5 25 199 -4 minecraft:clay
execute if score #zs room matches 5 run fill 21 200 -5 25 200 -4 minecraft:water
execute if score #zs room matches 5 run fill 31 199 -5 32 199 -4 minecraft:clay
execute if score #zs room matches 5 run fill 31 200 -5 32 200 -4 minecraft:water
execute if score #zs room matches 5 run fill 47 199 -3 48 199 -2 minecraft:clay
execute if score #zs room matches 5 run fill 47 200 -3 48 200 -2 minecraft:water
execute if score #zs room matches 5 run fill 47 200 -7 48 200 -7 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 48 200 -6 49 200 -4 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 20 200 -28 25 200 -28 minecraft:sand
execute if score #zs room matches 5 run fill 19 200 -27 20 200 -27 minecraft:sand
execute if score #zs room matches 5 run fill 19 200 -26 19 200 -22 minecraft:sand
execute if score #zs room matches 5 run fill 27 200 -25 27 200 -25 minecraft:sand
execute if score #zs room matches 5 run fill 21 200 -20 21 200 -20 minecraft:sand
execute if score #zs room matches 5 run fill 49 200 -16 50 200 -16 minecraft:sand
execute if score #zs room matches 5 run fill 29 200 -12 30 200 -12 minecraft:sand
execute if score #zs room matches 5 run fill 32 200 -12 32 200 -12 minecraft:sand
execute if score #zs room matches 5 run fill 27 200 -11 27 200 -10 minecraft:sand
execute if score #zs room matches 5 run fill 33 200 -11 33 200 -10 minecraft:sand
execute if score #zs room matches 5 run fill 50 200 -10 51 200 -10 minecraft:sand
execute if score #zs room matches 5 run fill 27 200 -8 33 200 -8 minecraft:sand
execute if score #zs room matches 5 run setblock 20 200 -24 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 20 200 -21 minecraft:seagrass
execute if score #zs room matches 5 run setblock 21 200 -27 minecraft:seagrass
execute if score #zs room matches 5 run setblock 21 200 -23 minecraft:seagrass
execute if score #zs room matches 5 run setblock 22 200 -5 minecraft:seagrass
execute if score #zs room matches 5 run setblock 23 200 -27 minecraft:seagrass
execute if score #zs room matches 5 run setblock 26 200 -24 minecraft:seagrass
execute if score #zs room matches 5 run setblock 26 200 -6 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 31 200 -11 minecraft:seagrass
execute if score #zs room matches 5 run setblock 31 200 -9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 32 200 -11 minecraft:seagrass
execute if score #zs room matches 5 run setblock 47 200 -9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 48 200 -10 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 50 200 -13 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 positioned 31 202 -23 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 37 201 -11 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 9 201 -31 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 7 positioned 41 201 -19 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 9 201 -39 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 33 203 -39 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 32 202 -18 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned 14 201 -34 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned 23 201 -32 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 33 202 -21 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 6 202 -27 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 30 201 -26 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 12 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 25 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 10 201 -24 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 49 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 36 205 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 51 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 58 202 -11 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 38 203 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 27 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 21 201 -28 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 29 202 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 49 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 46 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 34 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 37 202 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 27 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 35 202 -21 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 44 201 -16 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 1 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 39 202 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 37 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 32 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 27 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 46 204 -14 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 19 201 -35 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 21 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 55 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 10 201 -26 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 41 202 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 53 203 -13 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 13 201 -36 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 35 201 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 run setblock 16 208 -28 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 23 209 -11 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 24 209 -11 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 43 209 -5 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 51 208 -5 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 52 209 -18 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 52 208 -4 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 53 209 -19 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 53 209 -18 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 53 208 -5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 54 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 54 209 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 56 209 -19 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 56 209 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned 29 202 -19 run function rlk:room/prop/fo_tree
execute if score #zs room matches 8 positioned 26 201 -35 run function rlk:room/prop/fo_tree
execute if score #zs room matches 8 positioned 17 201 -32 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 8 positioned 28 202 -19 run function rlk:room/prop/p_grass
return 8
