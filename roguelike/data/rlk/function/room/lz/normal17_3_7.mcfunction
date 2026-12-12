# 구역 건설 (normal17_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 20 -21 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 21 -21 208 39 minecraft:air
execute if score #zs room matches 1 run fill -39 209 21 -21 209 39 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 40 -21 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 40 -40 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 59 -21 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 40 -21 208 58 minecraft:air
execute if score #zs room matches 2 run fill -39 209 40 -21 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 20 -2 209 20 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 21 -2 208 39 minecraft:air
execute if score #zs room matches 3 run fill -20 209 21 -2 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 40 -1 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 40 -1 209 59 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 59 -2 209 59 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 40 -2 208 58 minecraft:air
execute if score #zs room matches 4 run fill -20 209 40 -2 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -17 200 29 -16 200 31 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -19 200 32 -17 200 33 minecraft:moss_block
execute if score #zs room matches 4 run fill -34 200 47 -30 200 48 minecraft:calcite
execute if score #zs room matches 5 run fill -23 200 39 -19 200 41 minecraft:moss_block
execute if score #zs room matches 5 run fill -25 200 44 -22 200 46 minecraft:calcite
execute if score #zs room matches 5 run fill -21 200 39 -17 200 42 minecraft:gravel
execute if score #zs room matches 5 run fill -28 200 37 -24 200 40 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -18 200 39 -17 200 41 minecraft:moss_block
execute if score #zs room matches 5 run fill -31 200 40 -30 200 43 minecraft:gravel
execute if score #zs room matches 5 run fill -40 210 36 -40 210 36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -30 208 20 -29 209 20 minecraft:moss_block
execute if score #zs room matches 5 run fill -36 209 20 -34 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -35 201 20 -31 202 20 minecraft:diorite
execute if score #zs room matches 5 run fill -40 209 55 -40 210 57 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 45 -40 210 48 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 207 41 -40 207 41 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 210 53 -40 210 57 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -33 206 59 -29 207 59 minecraft:moss_block
execute if score #zs room matches 5 run fill -29 209 59 -29 210 59 minecraft:moss_block
execute if score #zs room matches 5 run fill -34 203 59 -29 205 59 minecraft:calcite
execute if score #zs room matches 5 run fill -37 209 59 -34 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -39 208 59 -35 208 59 minecraft:diorite
execute if score #zs room matches 5 run fill -1 210 22 -1 210 26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 203 30 -1 204 35 minecraft:calcite
execute if score #zs room matches 5 run fill -1 210 31 -1 210 36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 210 23 -1 210 23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 204 31 -1 206 32 minecraft:moss_block
execute if score #zs room matches 5 run fill -18 210 20 -16 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -14 209 20 -10 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 208 50 -1 210 50 minecraft:calcite
execute if score #zs room matches 5 run fill -1 207 45 -1 210 47 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 201 55 -1 201 56 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 207 43 -1 209 45 minecraft:calcite
execute if score #zs room matches 5 run fill -1 206 48 -1 206 53 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 203 41 -1 206 43 minecraft:calcite
execute if score #zs room matches 5 run fill -15 209 59 -15 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -10 205 59 -7 206 59 minecraft:calcite
execute if score #zs room matches 5 run fill -14 209 59 -12 209 59 minecraft:calcite
execute if score #zs room matches 5 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 20 -21 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 21 -21 210 39 minecraft:air
execute if score #zs room matches 5 run fill -40 210 40 -40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 59 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 40 -21 210 58 minecraft:air
execute if score #zs room matches 5 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 20 -2 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 21 -2 210 39 minecraft:air
execute if score #zs room matches 5 run fill -1 210 40 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 59 -2 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 40 -2 210 58 minecraft:air
execute if score #zs room matches 5 run fill -31 201 26 -23 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 27 -29 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 27 -23 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 27 -8 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 28 -30 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 28 -7 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 29 -12 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 29 -8 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 31 -29 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 33 -30 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 33 -27 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 34 -37 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 34 -24 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 34 -21 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 34 -13 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 35 -36 201 41 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 35 -22 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 35 -14 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 36 -35 201 40 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 36 -14 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 36 -5 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 37 -12 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 37 -7 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 38 -14 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 38 -9 201 39 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 38 -6 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 39 -12 201 39 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 39 -8 201 39 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 40 -39 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 42 -37 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 45 -16 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 46 -18 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 46 -16 201 46 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 47 -20 201 47 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 47 -8 201 47 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 48 -10 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 50 -23 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 50 -11 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 50 -9 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 51 -27 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 51 -22 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 51 -17 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 52 -28 201 57 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 52 -21 201 52 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 52 -17 201 52 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 52 -7 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 53 -21 201 56 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 56 -29 201 56 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 56 -22 201 57 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 56 -3 201 56 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 57 -39 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 57 -29 201 57 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 57 -27 201 57 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 57 -23 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 57 -3 201 57 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 58 -24 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 58 -4 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 27 -24 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 27 -24 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 28 -29 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 28 -29 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 29 -9 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 29 -9 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 30 -8 201 36 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 30 -8 202 36 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 31 -11 201 31 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 31 -11 202 31 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 31 -9 201 31 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 31 -9 202 31 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 33 -24 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 33 -24 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 33 -11 201 34 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 33 -11 202 34 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 33 -9 201 37 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 33 -9 202 37 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 34 -12 201 35 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 34 -12 202 35 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 34 -10 201 35 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 34 -10 202 35 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 35 -13 201 36 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 35 -13 202 36 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 36 -7 201 36 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 36 -7 202 36 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 37 -10 201 37 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 37 -10 202 37 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 46 -17 201 49 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 46 -17 202 49 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 47 -16 201 49 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 47 -16 202 49 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 48 -11 201 49 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 48 -11 202 49 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 51 -24 201 57 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 51 -24 202 57 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 52 -27 201 56 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 52 -27 202 56 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 52 -23 201 56 minecraft:dirt
execute if score #zs room matches 6 run fill -23 202 52 -23 202 56 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 53 -22 201 55 minecraft:dirt
execute if score #zs room matches 6 run fill -22 202 53 -22 202 55 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 57 -30 201 57 minecraft:dirt
execute if score #zs room matches 6 run fill -38 202 57 -30 202 57 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 57 -5 201 57 minecraft:dirt
execute if score #zs room matches 6 run fill -6 202 57 -5 202 57 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 58 -31 201 58 minecraft:dirt
execute if score #zs room matches 6 run fill -38 202 58 -31 202 58 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 58 -6 201 58 minecraft:dirt
execute if score #zs room matches 6 run fill -6 202 58 -6 202 58 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 36 -39 206 39 minecraft:calcite
execute if score #zs room matches 6 run fill -39 207 36 -39 207 39 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 35 -39 206 35 minecraft:diorite
execute if score #zs room matches 6 run fill -39 207 35 -39 207 35 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 32 -9 207 32 minecraft:calcite
execute if score #zs room matches 6 run fill -9 208 32 -9 208 32 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 35 -11 207 37 minecraft:calcite
execute if score #zs room matches 6 run fill -11 208 35 -11 208 37 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 36 -12 207 36 minecraft:calcite
execute if score #zs room matches 6 run fill -12 208 36 -12 208 36 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 36 -10 207 36 minecraft:calcite
execute if score #zs room matches 6 run fill -10 208 36 -10 208 36 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 58 -28 207 58 minecraft:calcite
execute if score #zs room matches 6 run fill -30 208 58 -28 208 58 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 31 -10 207 33 minecraft:diorite
execute if score #zs room matches 6 run fill -10 208 31 -10 208 33 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 32 -11 207 32 minecraft:diorite
execute if score #zs room matches 6 run fill -11 208 32 -11 208 32 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 48 -14 207 49 minecraft:diorite
execute if score #zs room matches 6 run fill -15 208 48 -14 208 49 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 48 -8 207 49 minecraft:diorite
execute if score #zs room matches 6 run fill -9 208 48 -8 208 49 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 58 -25 207 58 minecraft:diorite
execute if score #zs room matches 6 run fill -27 208 58 -25 208 58 minecraft:podzol
execute if score #zs room matches 6 run fill -21 186 27 -14 199 32 minecraft:stone
execute if score #zs room matches 6 run fill -40 186 49 -30 199 54 minecraft:stone
execute if score #zs room matches 7 run fill -15 186 52 -9 199 57 minecraft:stone
execute if score #zs room matches 8 run fill -20 186 28 -15 186 31 minecraft:clay
execute if score #zs room matches 8 run fill -20 187 28 -15 188 31 minecraft:water
execute if score #zs room matches 8 run fill -20 189 28 -15 201 31 minecraft:air
execute if score #zs room matches 8 run fill -39 186 50 -31 186 53 minecraft:clay
execute if score #zs room matches 8 run fill -39 187 50 -31 188 53 minecraft:water
execute if score #zs room matches 8 run fill -39 189 50 -31 201 53 minecraft:air
execute if score #zs room matches 8 run fill -14 186 53 -10 186 56 minecraft:clay
execute if score #zs room matches 8 run fill -14 187 53 -10 188 56 minecraft:water
execute if score #zs room matches 8 run fill -14 189 53 -10 201 56 minecraft:air
execute if score #zs room matches 9 run fill -37 199 29 -35 199 33 minecraft:clay
execute if score #zs room matches 9 run fill -37 200 29 -35 200 33 minecraft:water
execute if score #zs room matches 9 run fill -39 199 30 -38 199 32 minecraft:clay
execute if score #zs room matches 9 run fill -39 200 30 -38 200 32 minecraft:water
execute if score #zs room matches 9 run fill -34 199 30 -33 199 32 minecraft:clay
execute if score #zs room matches 9 run fill -34 200 30 -33 200 32 minecraft:water
execute if score #zs room matches 9 run fill -32 199 33 -31 199 33 minecraft:clay
execute if score #zs room matches 9 run fill -32 200 33 -31 200 33 minecraft:water
execute if score #zs room matches 9 run fill -31 199 36 -30 199 36 minecraft:clay
execute if score #zs room matches 9 run fill -31 200 36 -30 200 36 minecraft:water
execute if score #zs room matches 9 run fill -27 199 36 -25 199 38 minecraft:clay
execute if score #zs room matches 9 run fill -27 200 36 -25 200 38 minecraft:water
execute if score #zs room matches 9 run fill -31 199 39 -30 199 39 minecraft:clay
execute if score #zs room matches 9 run fill -31 200 39 -30 200 39 minecraft:water
execute if score #zs room matches 9 run fill -26 199 39 -25 199 39 minecraft:clay
execute if score #zs room matches 9 run fill -26 200 39 -25 200 39 minecraft:water
execute if score #zs room matches 9 run fill -15 199 40 -4 199 42 minecraft:clay
execute if score #zs room matches 9 run fill -15 200 40 -4 200 42 minecraft:water
execute if score #zs room matches 9 run fill -26 199 43 -25 199 49 minecraft:clay
execute if score #zs room matches 9 run fill -26 200 43 -25 200 49 minecraft:water
execute if score #zs room matches 9 run fill -15 199 43 -5 199 43 minecraft:clay
execute if score #zs room matches 9 run fill -15 200 43 -5 200 43 minecraft:water
execute if score #zs room matches 9 run fill -27 199 44 -27 199 49 minecraft:clay
execute if score #zs room matches 9 run fill -27 200 44 -27 200 49 minecraft:water
execute if score #zs room matches 9 run fill -13 199 44 -7 199 45 minecraft:clay
execute if score #zs room matches 9 run fill -13 200 44 -7 200 45 minecraft:water
execute if score #zs room matches 9 run fill -24 199 45 -21 199 49 minecraft:clay
execute if score #zs room matches 9 run fill -24 200 45 -21 200 49 minecraft:water
execute if score #zs room matches 9 run fill -13 199 46 -10 199 46 minecraft:clay
execute if score #zs room matches 9 run fill -13 200 46 -10 200 46 minecraft:water
execute if score #zs room matches 9 run fill -7 199 46 -7 199 46 minecraft:clay
execute if score #zs room matches 9 run fill -7 200 46 -7 200 46 minecraft:water
execute if score #zs room matches 9 run fill -22 199 50 -21 199 50 minecraft:clay
execute if score #zs room matches 9 run fill -22 200 50 -21 200 50 minecraft:water
execute if score #zs room matches 9 run fill -33 200 34 -32 200 34 minecraft:spruce_planks
execute if score #zs room matches 9 run fill -32 200 35 -31 200 35 minecraft:spruce_planks
execute if score #zs room matches 9 run fill -31 200 37 -30 200 37 minecraft:spruce_planks
execute if score #zs room matches 9 run fill -32 200 38 -31 200 38 minecraft:spruce_planks
execute if score #zs room matches 9 run fill -38 200 28 -38 200 29 minecraft:sand
execute if score #zs room matches 9 run fill -35 200 28 -34 200 28 minecraft:sand
execute if score #zs room matches 9 run fill -39 200 29 -39 200 29 minecraft:sand
execute if score #zs room matches 9 run fill -34 200 29 -32 200 29 minecraft:sand
execute if score #zs room matches 9 run fill -32 200 31 -32 200 31 minecraft:sand
execute if score #zs room matches 9 run fill -34 200 33 -34 200 33 minecraft:sand
execute if score #zs room matches 9 run fill -36 200 34 -35 200 34 minecraft:sand
execute if score #zs room matches 9 run fill -28 200 36 -28 200 39 minecraft:sand
execute if score #zs room matches 9 run fill -27 200 39 -27 200 40 minecraft:sand
execute if score #zs room matches 9 run fill -15 200 39 -13 200 39 minecraft:sand
execute if score #zs room matches 9 run fill -7 200 39 -3 200 39 minecraft:sand
execute if score #zs room matches 9 run fill -26 200 40 -25 200 40 minecraft:sand
execute if score #zs room matches 9 run fill -3 200 40 -3 200 43 minecraft:sand
execute if score #zs room matches 9 run fill -27 200 42 -25 200 42 minecraft:sand
execute if score #zs room matches 9 run fill -28 200 43 -27 200 43 minecraft:sand
execute if score #zs room matches 9 run fill -4 200 43 -4 200 43 minecraft:sand
execute if score #zs room matches 9 run fill -28 200 44 -28 200 50 minecraft:sand
execute if score #zs room matches 9 run fill -15 200 44 -14 200 44 minecraft:sand
execute if score #zs room matches 9 run fill -20 200 45 -20 200 46 minecraft:sand
execute if score #zs room matches 9 run fill -20 200 48 -20 200 51 minecraft:sand
execute if score #zs room matches 9 run fill -21 200 51 -21 200 51 minecraft:sand
execute if score #zs room matches 9 run setblock -38 200 30 minecraft:seagrass
execute if score #zs room matches 9 run setblock -36 200 32 minecraft:seagrass
execute if score #zs room matches 9 run setblock -34 200 31 minecraft:seagrass
execute if score #zs room matches 9 run setblock -31 200 33 minecraft:seagrass
execute if score #zs room matches 9 run setblock -31 200 39 minecraft:seagrass
execute if score #zs room matches 9 run setblock -30 200 39 minecraft:seagrass
execute if score #zs room matches 9 run setblock -27 200 49 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock -26 200 38 minecraft:seagrass
execute if score #zs room matches 9 run setblock -25 200 36 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock -22 200 46 minecraft:seagrass
execute if score #zs room matches 9 run setblock -22 200 50 minecraft:seagrass
execute if score #zs room matches 9 run setblock -21 200 46 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock -13 200 40 minecraft:seagrass
execute if score #zs room matches 9 run setblock -12 200 40 minecraft:seagrass
execute if score #zs room matches 9 run setblock -11 200 40 minecraft:seagrass
execute if score #zs room matches 9 run setblock -11 200 42 minecraft:seagrass
execute if score #zs room matches 9 run setblock -5 200 41 minecraft:seagrass
execute if score #zs room matches 9 run setblock -4 200 42 minecraft:seagrass
execute if score #zs room matches 9 positioned -31 201 24 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -14 202 35 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned -23 202 26 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -29 201 42 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -26 203 54 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -25 203 52 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -9 201 55 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned -27 201 25 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -30 202 31 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned -32 202 56 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -36 201 25 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 9 positioned -39 201 47 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned -2 201 37 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned -21 201 25 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned -34 201 40 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -8 203 34 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -18 201 54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -7 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -5 203 57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -6 201 53 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -30 202 33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -19 201 41 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -36 201 53 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -5 201 47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -2 201 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -33 201 36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -37 201 48 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -2 201 37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -35 201 48 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -32 201 28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -34 201 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -36 201 52 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -31 201 53 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -37 201 46 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -16 201 57 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -34 201 52 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -30 201 22 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -39 201 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -13 201 26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -38 201 49 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -17 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -17 201 42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -26 201 23 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -21 201 31 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -16 201 27 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -29 201 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -21 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -23 201 43 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -23 202 58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 run setblock -39 208 35 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -39 208 37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -39 208 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -39 208 39 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -30 209 58 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -29 209 58 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -28 209 58 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -26 209 58 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -15 209 48 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -14 209 48 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -14 209 49 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -11 209 32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -11 209 35 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -11 209 36 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -10 209 31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -10 209 33 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -9 209 32 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -9 209 49 minecraft:short_grass keep
return 10
