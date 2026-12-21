# 구역 건설 (normal15_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 19 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 19 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 39 -21 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 20 -21 208 38 minecraft:air
execute if score #zs room matches 2 run fill -39 209 20 -21 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 1 -2 208 19 minecraft:air
execute if score #zs room matches 3 run fill -20 209 1 -2 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 20 -2 208 38 minecraft:air
execute if score #zs room matches 4 run fill -20 209 20 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -28 200 36 -24 200 38 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -21 200 32 -20 200 33 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -16 200 18 -15 200 19 minecraft:calcite
execute if score #zs room matches 4 run fill -38 200 8 -36 200 10 minecraft:gravel
execute if score #zs room matches 4 run fill -16 200 4 -14 200 6 minecraft:calcite
execute if score #zs room matches 5 run fill -19 200 31 -17 200 34 minecraft:gravel
execute if score #zs room matches 5 run fill -7 200 20 -6 200 21 minecraft:moss_block
execute if score #zs room matches 5 run fill -24 200 32 -22 200 34 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -35 200 34 -31 200 36 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -35 200 8 -33 200 9 minecraft:calcite
execute if score #zs room matches 5 run fill -13 200 3 -11 200 4 minecraft:calcite
execute if score #zs room matches 5 run fill -40 207 0 -40 207 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 209 7 -40 210 7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 210 10 -40 210 12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 207 2 -40 208 5 minecraft:prismarine
execute if score #zs room matches 5 run fill -34 208 0 -34 210 0 minecraft:calcite
execute if score #zs room matches 5 run fill -34 210 0 -30 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -38 210 0 -34 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -28 208 0 -23 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -28 210 0 -24 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -31 209 0 -28 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 33 -40 210 33 minecraft:diorite
execute if score #zs room matches 5 run fill -40 210 21 -40 210 22 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 38 -40 210 39 minecraft:calcite
execute if score #zs room matches 5 run fill -40 210 27 -40 210 31 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 204 23 -40 206 26 minecraft:diorite
execute if score #zs room matches 5 run fill -40 208 38 -40 210 39 minecraft:diorite
execute if score #zs room matches 5 run fill -24 203 39 -22 204 39 minecraft:prismarine
execute if score #zs room matches 5 run fill -32 209 39 -27 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -27 207 39 -22 209 39 minecraft:calcite
execute if score #zs room matches 5 run fill -26 209 39 -24 210 39 minecraft:prismarine
execute if score #zs room matches 5 run fill -25 209 39 -21 210 39 minecraft:diorite
execute if score #zs room matches 5 run fill -34 205 39 -32 207 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 203 15 -1 206 16 minecraft:diorite
execute if score #zs room matches 5 run fill -1 209 6 -1 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 210 12 -1 210 17 minecraft:calcite
execute if score #zs room matches 5 run fill -20 204 0 -20 207 0 minecraft:calcite
execute if score #zs room matches 5 run fill -18 205 0 -17 208 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -6 210 0 -3 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -2 210 0 -1 210 0 minecraft:diorite
execute if score #zs room matches 5 run fill -19 205 0 -15 206 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 210 29 -1 210 31 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 210 36 -1 210 38 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 209 22 -1 210 22 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -16 210 39 -14 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -14 206 39 -13 209 39 minecraft:calcite
execute if score #zs room matches 5 run fill -15 205 39 -15 207 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -9 206 39 -9 209 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -7 210 39 -6 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -5 210 39 -2 210 39 minecraft:diorite
execute if score #zs room matches 5 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 1 -21 210 19 minecraft:air
execute if score #zs room matches 5 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 39 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 20 -21 210 38 minecraft:air
execute if score #zs room matches 5 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 1 -2 210 19 minecraft:air
execute if score #zs room matches 5 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 20 -2 210 38 minecraft:air
execute if score #zs room matches 5 run fill -32 201 4 -32 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 6 -18 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 7 -16 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 9 -19 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 9 -16 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 10 -24 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 10 -18 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 11 -30 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 12 -35 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 12 -28 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 13 -37 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 13 -34 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 13 -30 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 13 -27 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 13 -15 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 14 -36 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 14 -28 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 14 -23 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 14 -16 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 15 -38 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 15 -25 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 15 -18 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 18 -25 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 19 -36 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 21 -34 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 22 -33 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 22 -14 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 23 -34 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 23 -32 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 23 -26 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 24 -31 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 24 -27 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 25 -28 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 25 -16 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 25 -14 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 26 -28 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 26 -18 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 26 -6 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 27 -19 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 27 -5 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 28 -14 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 29 -13 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 30 -6 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 34 -12 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 4 -33 201 4 minecraft:calcite
execute if score #zs room matches 5 run fill -33 202 4 -33 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 6 -33 201 6 minecraft:calcite
execute if score #zs room matches 5 run fill -33 202 6 -33 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 25 -33 201 25 minecraft:diorite
execute if score #zs room matches 5 run fill -33 202 25 -33 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 5 -33 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 5 -33 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 9 -17 201 9 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 9 -17 202 9 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 10 -19 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 10 -19 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 10 -17 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 10 -17 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 13 -31 201 21 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 13 -31 202 21 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 13 -18 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 13 -18 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 14 -34 201 20 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 14 -34 202 20 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 14 -29 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 14 -29 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 14 -19 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 14 -19 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 16 -36 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 16 -36 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 16 -28 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 16 -28 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 17 -27 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 17 -27 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 18 -26 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 18 -26 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 22 -31 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 22 -31 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 23 -31 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 23 -31 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 25 -31 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 25 -31 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 25 -15 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 25 -15 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 26 -16 201 27 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 26 -16 202 27 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 26 -14 201 27 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 26 -14 202 27 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 27 -15 201 27 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 27 -15 202 27 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 27 -7 201 27 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 27 -7 202 27 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 28 -13 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 28 -13 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 28 -7 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 28 -7 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 29 -12 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 29 -12 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 4 -34 202 4 minecraft:calcite
execute if score #zs room matches 5 run fill -34 203 4 -34 203 4 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 10 -16 202 10 minecraft:calcite
execute if score #zs room matches 5 run fill -16 203 10 -16 203 10 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 12 -16 202 12 minecraft:calcite
execute if score #zs room matches 5 run fill -16 203 12 -16 203 12 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 26 -31 202 31 minecraft:calcite
execute if score #zs room matches 5 run fill -33 203 26 -31 203 31 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 30 -34 202 32 minecraft:calcite
execute if score #zs room matches 5 run fill -36 203 30 -34 203 32 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 30 -30 202 32 minecraft:calcite
execute if score #zs room matches 5 run fill -30 203 30 -30 203 32 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 31 -7 202 35 minecraft:calcite
execute if score #zs room matches 5 run fill -9 203 31 -7 203 35 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 34 -10 202 35 minecraft:calcite
execute if score #zs room matches 5 run fill -11 203 34 -10 203 35 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 34 -4 202 35 minecraft:calcite
execute if score #zs room matches 5 run fill -6 203 34 -4 203 35 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 6 -34 202 6 minecraft:diorite
execute if score #zs room matches 5 run fill -34 203 6 -34 203 6 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 26 -34 202 29 minecraft:diorite
execute if score #zs room matches 5 run fill -36 203 26 -34 203 29 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 26 -30 202 29 minecraft:diorite
execute if score #zs room matches 5 run fill -30 203 26 -30 203 29 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 31 -10 202 33 minecraft:diorite
execute if score #zs room matches 5 run fill -11 203 31 -10 203 33 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 31 -4 202 33 minecraft:diorite
execute if score #zs room matches 5 run fill -6 203 31 -4 203 33 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 32 -31 202 32 minecraft:diorite
execute if score #zs room matches 5 run fill -33 203 32 -31 203 32 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 5 -34 202 5 minecraft:dirt
execute if score #zs room matches 5 run fill -34 203 5 -34 203 5 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 11 -16 202 11 minecraft:dirt
execute if score #zs room matches 5 run fill -16 203 11 -16 203 11 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 26 -15 202 26 minecraft:dirt
execute if score #zs room matches 5 run fill -15 203 26 -15 203 26 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 28 -9 202 28 minecraft:dirt
execute if score #zs room matches 5 run fill -12 203 28 -9 203 28 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 29 -9 202 30 minecraft:dirt
execute if score #zs room matches 5 run fill -11 203 29 -9 203 30 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 4 -35 203 5 minecraft:calcite
execute if score #zs room matches 5 run fill -39 204 4 -35 204 5 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 6 -37 203 7 minecraft:calcite
execute if score #zs room matches 5 run fill -39 204 6 -37 204 7 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 8 -13 203 9 minecraft:calcite
execute if score #zs room matches 5 run fill -15 204 8 -13 204 9 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 10 -8 203 12 minecraft:calcite
execute if score #zs room matches 5 run fill -9 204 10 -8 204 12 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 12 -10 203 12 minecraft:calcite
execute if score #zs room matches 5 run fill -15 204 12 -10 204 12 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 6 -35 203 7 minecraft:diorite
execute if score #zs room matches 5 run fill -36 204 6 -35 204 7 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 8 -8 203 9 minecraft:diorite
execute if score #zs room matches 5 run fill -12 204 8 -8 204 9 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 10 -10 203 11 minecraft:diorite
execute if score #zs room matches 5 run fill -15 204 10 -10 204 11 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 19 -39 205 22 minecraft:calcite
execute if score #zs room matches 5 run fill -39 206 19 -39 206 22 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 15 -7 206 16 minecraft:calcite
execute if score #zs room matches 5 run fill -8 207 15 -7 207 16 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 32 -25 207 33 minecraft:calcite
execute if score #zs room matches 5 run fill -26 208 32 -25 208 33 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 38 -33 207 38 minecraft:calcite
execute if score #zs room matches 5 run fill -37 208 38 -33 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill -29 186 0 -20 199 7 minecraft:stone
execute if score #zs room matches 5 run fill -12 186 20 -1 199 24 minecraft:stone
execute if score #zs room matches 5 run fill -28 186 1 -21 186 6 minecraft:clay
execute if score #zs room matches 5 run fill -28 187 1 -21 188 6 minecraft:water
execute if score #zs room matches 5 run fill -28 189 1 -21 201 6 minecraft:air
execute if score #zs room matches 5 run fill -11 186 21 -2 186 23 minecraft:clay
execute if score #zs room matches 5 run fill -11 187 21 -2 188 23 minecraft:water
execute if score #zs room matches 5 run fill -11 189 21 -2 201 23 minecraft:air
execute if score #zs room matches 5 run fill -18 199 1 -17 199 5 minecraft:clay
execute if score #zs room matches 5 run fill -18 200 1 -17 200 5 minecraft:water
execute if score #zs room matches 5 run fill -11 199 6 -9 199 7 minecraft:clay
execute if score #zs room matches 5 run fill -11 200 6 -9 200 7 minecraft:water
execute if score #zs room matches 5 run fill -27 199 9 -26 199 12 minecraft:clay
execute if score #zs room matches 5 run fill -27 200 9 -26 200 12 minecraft:water
execute if score #zs room matches 5 run fill -26 199 13 -26 199 14 minecraft:clay
execute if score #zs room matches 5 run fill -26 200 13 -26 200 14 minecraft:water
execute if score #zs room matches 5 run fill -20 199 25 -19 199 26 minecraft:clay
execute if score #zs room matches 5 run fill -20 200 25 -19 200 26 minecraft:water
execute if score #zs room matches 5 run fill -20 199 27 -20 199 36 minecraft:clay
execute if score #zs room matches 5 run fill -20 200 27 -20 200 36 minecraft:water
execute if score #zs room matches 5 run fill -19 199 29 -14 199 35 minecraft:clay
execute if score #zs room matches 5 run fill -19 200 29 -14 200 35 minecraft:water
execute if score #zs room matches 5 run fill -37 199 32 -37 199 33 minecraft:clay
execute if score #zs room matches 5 run fill -37 200 32 -37 200 33 minecraft:water
execute if score #zs room matches 5 run fill -36 199 33 -34 199 34 minecraft:clay
execute if score #zs room matches 5 run fill -36 200 33 -34 200 34 minecraft:water
execute if score #zs room matches 5 run fill -19 199 36 -15 199 36 minecraft:clay
execute if score #zs room matches 5 run fill -19 200 36 -15 200 36 minecraft:water
execute if score #zs room matches 5 run fill -17 200 6 -16 200 6 minecraft:sand
execute if score #zs room matches 5 run fill -12 200 6 -12 200 6 minecraft:sand
execute if score #zs room matches 5 run fill -8 200 6 -8 200 7 minecraft:sand
execute if score #zs room matches 5 run fill -28 200 9 -28 200 11 minecraft:sand
execute if score #zs room matches 5 run fill -25 200 14 -25 200 14 minecraft:sand
execute if score #zs room matches 5 run fill -21 200 25 -21 200 37 minecraft:sand
execute if score #zs room matches 5 run fill -37 200 31 -37 200 31 minecraft:sand
execute if score #zs room matches 5 run fill -38 200 32 -38 200 32 minecraft:sand
execute if score #zs room matches 5 run fill -37 200 34 -37 200 35 minecraft:sand
execute if score #zs room matches 5 run fill -33 200 34 -33 200 35 minecraft:sand
execute if score #zs room matches 5 run fill -36 200 35 -35 200 35 minecraft:sand
execute if score #zs room matches 5 run fill -14 200 36 -13 200 36 minecraft:sand
execute if score #zs room matches 5 run fill -20 200 37 -14 200 37 minecraft:sand
execute if score #zs room matches 5 run setblock -27 200 11 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -26 200 10 minecraft:seagrass
execute if score #zs room matches 5 run setblock -20 200 31 minecraft:seagrass
execute if score #zs room matches 5 run setblock -20 200 33 minecraft:seagrass
execute if score #zs room matches 5 run setblock -20 200 34 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -20 200 36 minecraft:seagrass
execute if score #zs room matches 5 run setblock -19 200 34 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -18 200 29 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -18 200 35 minecraft:seagrass
execute if score #zs room matches 5 run setblock -17 200 36 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -16 200 31 minecraft:seagrass
execute if score #zs room matches 5 run setblock -9 200 6 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 positioned -27 203 23 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -26 202 25 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 8 positioned -24 201 28 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned -10 205 12 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -16 204 12 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -35 203 17 run function rlk:room/prop/fo_bench
execute if score #zs room matches 9 positioned -12 205 10 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned -8 201 38 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -24 201 35 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 9 positioned -27 201 29 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned -37 201 29 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -35 202 12 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned -12 201 36 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 9 positioned -5 201 24 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -12 203 27 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 9 positioned -38 202 19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -7 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -14 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -31 201 34 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -2 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -2 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -6 201 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -6 201 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -14 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -14 203 26 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -27 201 28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -2 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -37 201 31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -3 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -11 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -31 203 14 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -4 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -17 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -26 201 6 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -5 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -22 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -31 204 32 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -38 205 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -22 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -21 201 36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -24 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -19 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -35 202 22 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -29 201 31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -36 205 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -17 202 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 run setblock -39 207 19 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -36 209 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -35 209 38 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -33 209 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -26 209 32 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -25 209 32 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -8 208 16 minecraft:short_grass keep
return 10
