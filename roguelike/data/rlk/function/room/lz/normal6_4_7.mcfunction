# 구역 건설 (normal6_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -1 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -20 19 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -20 19 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -39 38 208 -21 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -39 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 20 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 18 200 -28 22 200 -27 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 9 200 -26 12 200 -25 minecraft:calcite
execute if score #zs room matches 5 run fill 28 200 -15 32 200 -12 minecraft:moss_block
execute if score #zs room matches 5 run fill 34 200 -4 36 200 -2 minecraft:calcite
execute if score #zs room matches 5 run fill 30 200 -17 31 200 -16 minecraft:calcite
execute if score #zs room matches 5 run fill 11 200 -8 14 200 -5 minecraft:calcite
execute if score #zs room matches 5 run fill 16 200 -27 18 200 -26 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 7 200 -15 9 200 -14 minecraft:gravel
execute if score #zs room matches 5 run fill 6 200 -13 8 200 -12 minecraft:calcite
execute if score #zs room matches 5 run fill 13 200 -37 17 200 -35 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 30 200 -11 31 200 -8 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 209 -39 0 210 -34 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 203 -25 0 204 -23 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 210 -25 0 210 -22 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -32 0 210 -30 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 201 -30 0 201 -28 minecraft:moss_block
execute if score #zs room matches 5 run fill 16 210 -40 17 210 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 2 201 -40 7 202 -40 minecraft:diorite
execute if score #zs room matches 5 run fill 0 210 -8 0 210 -6 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 0 209 -16 0 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -10 0 210 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 201 -1 13 203 -1 minecraft:diorite
execute if score #zs room matches 5 run fill 3 205 -1 3 208 -1 minecraft:prismarine
execute if score #zs room matches 5 run fill 19 205 -1 19 206 -1 minecraft:prismarine
execute if score #zs room matches 5 run fill 3 207 -1 3 210 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 39 210 -31 39 210 -27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 -27 39 210 -23 minecraft:diorite
execute if score #zs room matches 5 run fill 39 209 -37 39 210 -35 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 -29 39 201 -24 minecraft:prismarine
execute if score #zs room matches 5 run fill 39 210 -27 39 210 -26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 205 -29 39 208 -25 minecraft:calcite
execute if score #zs room matches 5 run fill 20 201 -40 22 201 -40 minecraft:diorite
execute if score #zs room matches 5 run fill 25 209 -40 29 209 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 35 209 -40 39 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 34 208 -40 36 210 -40 minecraft:diorite
execute if score #zs room matches 5 run fill 34 209 -40 39 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 202 -19 39 205 -15 minecraft:calcite
execute if score #zs room matches 5 run fill 39 201 -20 39 203 -17 minecraft:diorite
execute if score #zs room matches 5 run fill 39 209 -20 39 210 -18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 -9 39 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 21 210 -1 25 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 207 -1 31 208 -1 minecraft:diorite
execute if score #zs room matches 5 run fill 20 208 -1 22 210 -1 minecraft:diorite
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 19 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -39 38 210 -21 minecraft:air
execute if score #zs room matches 6 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 6 run fill 27 201 -39 29 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -39 37 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -38 28 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -38 37 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -33 35 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -32 34 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -32 36 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -30 8 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -29 3 201 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -29 9 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -28 2 201 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 -28 10 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -27 7 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -26 29 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -24 1 201 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -21 6 201 -18 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -17 5 201 -17 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -16 4 201 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 -8 24 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -7 26 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 -6 20 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -6 23 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 -5 19 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -4 7 201 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 -4 18 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -27 27 201 -27 minecraft:calcite
execute if score #zs room matches 6 run fill 27 202 -27 27 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -27 29 201 -27 minecraft:calcite
execute if score #zs room matches 6 run fill 29 202 -27 29 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -5 5 201 -5 minecraft:calcite
execute if score #zs room matches 6 run fill 5 202 -5 5 202 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 -5 7 201 -5 minecraft:calcite
execute if score #zs room matches 6 run fill 7 202 -5 7 202 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -39 34 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 -39 34 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -38 29 201 -34 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 -38 29 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -38 35 201 -34 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 -38 35 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -36 30 201 -34 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 -36 30 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -36 34 201 -33 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -36 34 202 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -34 32 201 -34 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 -34 32 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -33 32 201 -33 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 -33 32 202 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -27 28 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 -27 28 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -6 22 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 -6 22 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -5 6 201 -5 minecraft:dirt
execute if score #zs room matches 6 run fill 6 202 -5 6 202 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 -5 20 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 20 202 -5 20 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 -4 19 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 19 202 -4 19 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -33 31 202 -33 minecraft:calcite
execute if score #zs room matches 6 run fill 25 203 -33 31 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -32 26 202 -28 minecraft:calcite
execute if score #zs room matches 6 run fill 25 203 -32 26 203 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -32 31 202 -28 minecraft:calcite
execute if score #zs room matches 6 run fill 30 203 -32 31 203 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -28 29 202 -28 minecraft:calcite
execute if score #zs room matches 6 run fill 27 203 -28 29 203 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -9 8 202 -9 minecraft:calcite
execute if score #zs room matches 6 run fill 4 203 -9 8 203 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -8 5 202 -6 minecraft:calcite
execute if score #zs room matches 6 run fill 4 203 -8 5 203 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -8 10 202 -6 minecraft:calcite
execute if score #zs room matches 6 run fill 9 203 -8 10 203 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -6 8 202 -6 minecraft:calcite
execute if score #zs room matches 6 run fill 6 203 -6 8 203 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -32 29 202 -29 minecraft:diorite
execute if score #zs room matches 6 run fill 27 203 -32 29 203 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -9 10 202 -9 minecraft:diorite
execute if score #zs room matches 6 run fill 9 203 -9 10 203 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -8 8 202 -7 minecraft:diorite
execute if score #zs room matches 6 run fill 6 203 -8 8 203 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -33 6 205 -32 minecraft:calcite
execute if score #zs room matches 6 run fill 6 206 -33 6 206 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -32 5 205 -32 minecraft:calcite
execute if score #zs room matches 6 run fill 5 206 -32 5 206 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -33 5 205 -33 minecraft:diorite
execute if score #zs room matches 6 run fill 5 206 -33 5 206 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -10 28 205 -9 minecraft:diorite
execute if score #zs room matches 6 run fill 27 206 -10 28 206 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -37 24 206 -36 minecraft:calcite
execute if score #zs room matches 6 run fill 24 207 -37 24 207 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -36 23 206 -36 minecraft:calcite
execute if score #zs room matches 6 run fill 23 207 -36 23 207 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 -32 17 206 -31 minecraft:calcite
execute if score #zs room matches 6 run fill 16 207 -32 17 207 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 -31 15 206 -30 minecraft:calcite
execute if score #zs room matches 6 run fill 15 207 -31 15 207 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 -30 16 206 -30 minecraft:calcite
execute if score #zs room matches 6 run fill 16 207 -30 16 207 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -37 23 206 -37 minecraft:diorite
execute if score #zs room matches 6 run fill 23 207 -37 23 207 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -36 32 207 -35 minecraft:calcite
execute if score #zs room matches 6 run fill 31 208 -36 32 208 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -32 38 207 -30 minecraft:calcite
execute if score #zs room matches 6 run fill 38 208 -32 38 208 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -34 38 207 -33 minecraft:diorite
execute if score #zs room matches 6 run fill 38 208 -34 38 208 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 -17 11 207 -16 minecraft:diorite
execute if score #zs room matches 6 run fill 10 208 -17 11 208 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 -12 23 207 -11 minecraft:diorite
execute if score #zs room matches 6 run fill 22 208 -12 23 208 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 32 199 -28 35 199 -21 minecraft:clay
execute if score #zs room matches 7 run fill 32 200 -28 35 200 -21 minecraft:water
execute if score #zs room matches 7 run fill 8 199 -27 9 199 -21 minecraft:clay
execute if score #zs room matches 7 run fill 8 200 -27 9 200 -21 minecraft:water
execute if score #zs room matches 7 run fill 22 199 -27 26 199 -25 minecraft:clay
execute if score #zs room matches 7 run fill 22 200 -27 26 200 -25 minecraft:water
execute if score #zs room matches 7 run fill 30 199 -27 31 199 -21 minecraft:clay
execute if score #zs room matches 7 run fill 30 200 -27 31 200 -21 minecraft:water
execute if score #zs room matches 7 run fill 36 199 -27 38 199 -26 minecraft:clay
execute if score #zs room matches 7 run fill 36 200 -27 38 200 -26 minecraft:water
execute if score #zs room matches 7 run fill 10 199 -26 15 199 -21 minecraft:clay
execute if score #zs room matches 7 run fill 10 200 -26 15 200 -21 minecraft:water
execute if score #zs room matches 7 run fill 21 199 -26 21 199 -25 minecraft:clay
execute if score #zs room matches 7 run fill 21 200 -26 21 200 -25 minecraft:water
execute if score #zs room matches 7 run fill 27 199 -25 29 199 -21 minecraft:clay
execute if score #zs room matches 7 run fill 27 200 -25 29 200 -21 minecraft:water
execute if score #zs room matches 7 run fill 36 199 -25 36 199 -21 minecraft:clay
execute if score #zs room matches 7 run fill 36 200 -25 36 200 -21 minecraft:water
execute if score #zs room matches 7 run fill 25 199 -24 26 199 -21 minecraft:clay
execute if score #zs room matches 7 run fill 25 200 -24 26 200 -21 minecraft:water
execute if score #zs room matches 7 run fill 16 199 -14 19 199 -6 minecraft:clay
execute if score #zs room matches 7 run fill 16 200 -14 19 200 -6 minecraft:water
execute if score #zs room matches 7 run fill 15 199 -13 15 199 -4 minecraft:clay
execute if score #zs room matches 7 run fill 15 200 -13 15 200 -4 minecraft:water
execute if score #zs room matches 7 run fill 12 199 -12 14 199 -10 minecraft:clay
execute if score #zs room matches 7 run fill 12 200 -12 14 200 -10 minecraft:water
execute if score #zs room matches 7 run fill 11 199 -11 11 199 -9 minecraft:clay
execute if score #zs room matches 7 run fill 11 200 -11 11 200 -9 minecraft:water
execute if score #zs room matches 7 run fill 14 199 -9 14 199 -5 minecraft:clay
execute if score #zs room matches 7 run fill 14 200 -9 14 200 -5 minecraft:water
execute if score #zs room matches 7 run fill 16 199 -5 16 199 -4 minecraft:clay
execute if score #zs room matches 7 run fill 16 200 -5 16 200 -4 minecraft:water
execute if score #zs room matches 7 run fill 21 200 -28 24 200 -28 minecraft:sand
execute if score #zs room matches 7 run fill 36 200 -28 36 200 -28 minecraft:sand
execute if score #zs room matches 7 run fill 10 200 -27 16 200 -27 minecraft:sand
execute if score #zs room matches 7 run fill 20 200 -27 21 200 -27 minecraft:sand
execute if score #zs room matches 7 run fill 16 200 -26 16 200 -25 minecraft:sand
execute if score #zs room matches 7 run fill 20 200 -26 20 200 -25 minecraft:sand
execute if score #zs room matches 7 run fill 37 200 -25 37 200 -20 minecraft:sand
execute if score #zs room matches 7 run fill 7 200 -21 7 200 -20 minecraft:sand
execute if score #zs room matches 7 run fill 8 200 -20 15 200 -20 minecraft:sand
execute if score #zs room matches 7 run fill 25 200 -20 36 200 -20 minecraft:sand
execute if score #zs room matches 7 run fill 14 200 -14 15 200 -14 minecraft:sand
execute if score #zs room matches 7 run fill 20 200 -14 20 200 -9 minecraft:sand
execute if score #zs room matches 7 run fill 13 200 -13 14 200 -13 minecraft:sand
execute if score #zs room matches 7 run fill 13 200 -9 13 200 -4 minecraft:sand
execute if score #zs room matches 7 run fill 14 200 -4 14 200 -3 minecraft:sand
execute if score #zs room matches 7 run fill 15 200 -3 16 200 -3 minecraft:sand
execute if score #zs room matches 7 run setblock 8 200 -26 minecraft:seagrass
execute if score #zs room matches 7 run setblock 11 200 -25 minecraft:seagrass
execute if score #zs room matches 7 run setblock 11 200 -24 minecraft:seagrass
execute if score #zs room matches 7 run setblock 12 200 -22 minecraft:seagrass
execute if score #zs room matches 7 run setblock 12 200 -11 minecraft:seagrass
execute if score #zs room matches 7 run setblock 13 200 -11 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 7 run setblock 14 200 -21 minecraft:seagrass
execute if score #zs room matches 7 run setblock 14 200 -5 minecraft:seagrass
execute if score #zs room matches 7 run setblock 15 200 -25 minecraft:seagrass
execute if score #zs room matches 7 run setblock 15 200 -9 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 7 run setblock 15 200 -5 minecraft:seagrass
execute if score #zs room matches 7 run setblock 17 200 -14 minecraft:seagrass
execute if score #zs room matches 7 run setblock 17 200 -13 minecraft:seagrass
execute if score #zs room matches 7 run setblock 19 200 -8 minecraft:seagrass
execute if score #zs room matches 7 run setblock 24 200 -26 minecraft:seagrass
execute if score #zs room matches 7 run setblock 27 200 -24 minecraft:seagrass
execute if score #zs room matches 7 run setblock 27 200 -22 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 7 run setblock 27 200 -21 minecraft:seagrass
execute if score #zs room matches 7 run setblock 32 200 -27 minecraft:seagrass
execute if score #zs room matches 7 run setblock 33 200 -27 minecraft:seagrass
execute if score #zs room matches 7 run setblock 34 200 -27 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 7 run setblock 35 200 -23 minecraft:seagrass
execute if score #zs room matches 7 positioned 27 204 -30 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 4 201 -12 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 9 201 -33 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned 26 201 -15 run function rlk:room/prop/fo_bench
execute if score #zs room matches 7 positioned 36 202 -35 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 31 201 -12 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 32 202 -32 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned 21 203 -2 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 1 202 -16 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 5 202 -28 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 31 201 -7 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 1 201 -13 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 34 202 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 18 201 -16 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 34 201 -2 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 29 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 6 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 23 202 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 21 201 -20 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 2 202 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 23 201 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 32 202 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 20 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 2 202 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 6 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 20 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 11 201 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 38 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 25 202 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 36 201 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 6 202 -21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 17 201 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 29 203 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 13 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 29 202 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 37 201 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 4 202 -19 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 10 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 5 201 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 15 201 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 38 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 34 202 -31 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 8 202 -29 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 17 201 -20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 run setblock 6 207 -32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 10 209 -17 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 10 209 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 11 209 -17 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 15 208 -31 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 15 208 -30 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 16 208 -32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 16 208 -31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 17 208 -32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 22 209 -12 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 22 209 -11 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 23 208 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 23 208 -36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 23 209 -11 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 27 207 -10 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 28 207 -9 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 31 209 -36 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 31 209 -35 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 32 209 -35 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 38 209 -34 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 38 209 -32 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 38 209 -30 minecraft:short_grass keep
execute if score #zs room matches 8 positioned 28 201 -18 run function rlk:room/prop/fo_tree
execute if score #zs room matches 8 positioned 31 201 -17 run function rlk:room/prop/fo_tree_b
return 8
