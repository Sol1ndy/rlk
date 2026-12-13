# 구역 건설 (first9_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -1 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -20 19 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -20 19 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 20 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -14 200 -18 -11 200 -16 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -12 200 -4 -10 200 -2 minecraft:moss_block
execute if score #zs room matches 5 run fill -10 200 -3 -9 200 -2 minecraft:gravel
execute if score #zs room matches 5 run fill 12 200 -11 16 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 1 200 -39 4 200 -36 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 14 200 -35 17 200 -33 minecraft:gravel
execute if score #zs room matches 5 run fill 24 200 -10 27 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -20 208 -8 -20 208 -3 minecraft:prismarine
execute if score #zs room matches 5 run fill -20 208 -6 -20 210 -4 minecraft:diorite
execute if score #zs room matches 5 run fill -20 206 -1 -20 209 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -13 210 -20 -8 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -16 203 -20 -16 203 -20 minecraft:calcite
execute if score #zs room matches 5 run fill -13 204 -20 -9 206 -20 minecraft:calcite
execute if score #zs room matches 5 run fill -7 203 -1 -3 205 -1 minecraft:diorite
execute if score #zs room matches 5 run fill -10 209 -1 -10 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -7 201 -1 -6 202 -1 minecraft:diorite
execute if score #zs room matches 5 run fill -17 210 -1 -15 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -6 207 -1 -1 209 -1 minecraft:diorite
execute if score #zs room matches 5 run fill 0 201 -25 0 203 -23 minecraft:calcite
execute if score #zs room matches 5 run fill 0 209 -29 0 210 -24 minecraft:diorite
execute if score #zs room matches 5 run fill 0 210 -23 0 210 -22 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 209 -26 19 210 -23 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 206 -28 19 207 -23 minecraft:calcite
execute if score #zs room matches 5 run fill 19 207 -36 19 208 -36 minecraft:calcite
execute if score #zs room matches 5 run fill 19 209 -29 19 210 -27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 210 -24 19 210 -23 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 17 210 -40 17 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -40 4 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 210 -40 10 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 12 210 -1 16 210 -1 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 8 201 -1 8 201 -1 minecraft:prismarine
execute if score #zs room matches 5 run fill 0 201 -1 3 201 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 0 204 -1 1 206 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 39 205 -15 39 208 -12 minecraft:calcite
execute if score #zs room matches 5 run fill 39 209 -20 39 210 -19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 30 209 -20 34 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 35 209 -20 38 210 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 25 205 -20 26 207 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 32 209 -20 36 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 29 210 -20 31 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 23 209 -20 24 210 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 35 208 -1 37 208 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 26 210 -1 30 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 6 run fill 2 201 -30 4 201 -18 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -29 1 201 -19 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -29 6 201 -19 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 -28 7 201 -20 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -27 8 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -25 9 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 0 201 -20 0 201 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 -19 -5 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 -19 -1 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -19 38 201 -16 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 -16 -2 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 -15 -3 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 -15 21 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -14 -4 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 -14 16 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 -14 22 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 -13 18 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 -13 21 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -13 23 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 -12 19 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -6 5 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 -6 17 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -6 34 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -5 2 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -5 8 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 -5 17 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -4 1 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -4 9 201 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -7 32 201 -7 minecraft:calcite
execute if score #zs room matches 6 run fill 32 202 -7 32 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -7 34 201 -7 minecraft:calcite
execute if score #zs room matches 6 run fill 34 202 -7 34 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -19 -2 201 -17 minecraft:dirt
execute if score #zs room matches 6 run fill -4 202 -19 -2 202 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -16 -3 201 -16 minecraft:dirt
execute if score #zs room matches 6 run fill -4 202 -16 -3 202 -16 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -15 -4 201 -15 minecraft:dirt
execute if score #zs room matches 6 run fill -4 202 -15 -4 202 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 -13 19 201 -13 minecraft:dirt
execute if score #zs room matches 6 run fill 19 202 -13 19 202 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -7 33 201 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -7 33 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -5 5 201 -5 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 -5 5 202 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -4 3 201 -4 minecraft:dirt
execute if score #zs room matches 6 run fill 2 202 -4 3 202 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -4 8 201 -4 minecraft:dirt
execute if score #zs room matches 6 run fill 6 202 -4 8 202 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -3 2 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 2 202 -3 2 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -3 8 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 8 202 -3 8 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -8 32 202 -8 minecraft:calcite
execute if score #zs room matches 6 run fill 32 203 -8 32 203 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -8 34 202 -8 minecraft:calcite
execute if score #zs room matches 6 run fill 34 203 -8 34 203 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -8 33 202 -8 minecraft:dirt
execute if score #zs room matches 6 run fill 33 203 -8 33 203 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -4 5 202 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 4 203 -4 5 203 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -3 3 202 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 3 203 -3 3 203 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -3 7 202 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 6 203 -3 7 203 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -15 38 203 -13 minecraft:calcite
execute if score #zs room matches 6 run fill 32 204 -15 38 204 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -10 32 203 -9 minecraft:calcite
execute if score #zs room matches 6 run fill 32 204 -10 32 204 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -10 38 203 -9 minecraft:calcite
execute if score #zs room matches 6 run fill 36 204 -10 38 204 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -12 38 203 -11 minecraft:diorite
execute if score #zs room matches 6 run fill 32 204 -12 38 204 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -10 35 203 -9 minecraft:diorite
execute if score #zs room matches 6 run fill 33 204 -10 35 204 -9 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 -4 -1 205 -2 minecraft:calcite
execute if score #zs room matches 6 run fill -5 206 -4 -1 206 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 -7 -8 206 -6 minecraft:diorite
execute if score #zs room matches 6 run fill -9 207 -7 -8 207 -6 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -6 -10 206 -5 minecraft:diorite
execute if score #zs room matches 6 run fill -10 207 -6 -10 207 -5 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 -5 -9 206 -5 minecraft:diorite
execute if score #zs room matches 6 run fill -9 207 -5 -9 207 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 -26 18 207 -25 minecraft:calcite
execute if score #zs room matches 6 run fill 18 208 -26 18 208 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -10 -10 207 -9 minecraft:calcite
execute if score #zs room matches 6 run fill -11 208 -10 -10 208 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -3 13 207 -2 minecraft:calcite
execute if score #zs room matches 6 run fill 9 208 -3 13 208 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 -28 18 207 -27 minecraft:diorite
execute if score #zs room matches 6 run fill 16 208 -28 18 208 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 -26 17 207 -25 minecraft:diorite
execute if score #zs room matches 6 run fill 16 208 -26 17 208 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 9 199 -39 10 199 -36 minecraft:clay
execute if score #zs room matches 6 run fill 9 200 -39 10 200 -36 minecraft:water
execute if score #zs room matches 6 run fill 1 199 -36 3 199 -31 minecraft:clay
execute if score #zs room matches 6 run fill 1 200 -36 3 200 -31 minecraft:water
execute if score #zs room matches 6 run fill 4 199 -35 4 199 -31 minecraft:clay
execute if score #zs room matches 6 run fill 4 200 -35 4 200 -31 minecraft:water
execute if score #zs room matches 6 run fill 8 199 -35 9 199 -33 minecraft:clay
execute if score #zs room matches 6 run fill 8 200 -35 9 200 -33 minecraft:water
execute if score #zs room matches 6 run fill 7 199 -32 8 199 -31 minecraft:clay
execute if score #zs room matches 6 run fill 7 200 -32 8 200 -31 minecraft:water
execute if score #zs room matches 6 run fill 6 199 -30 7 199 -30 minecraft:clay
execute if score #zs room matches 6 run fill 6 200 -30 7 200 -30 minecraft:water
execute if score #zs room matches 6 run fill 8 199 -20 15 199 -16 minecraft:clay
execute if score #zs room matches 6 run fill 8 200 -20 15 200 -16 minecraft:water
execute if score #zs room matches 6 run fill -16 199 -19 -6 199 -17 minecraft:clay
execute if score #zs room matches 6 run fill -16 200 -19 -6 200 -17 minecraft:water
execute if score #zs room matches 6 run fill 7 199 -19 7 199 -16 minecraft:clay
execute if score #zs room matches 6 run fill 7 200 -19 7 200 -16 minecraft:water
execute if score #zs room matches 6 run fill 5 199 -18 6 199 -16 minecraft:clay
execute if score #zs room matches 6 run fill 5 200 -18 6 200 -16 minecraft:water
execute if score #zs room matches 6 run fill 16 199 -18 16 199 -16 minecraft:clay
execute if score #zs room matches 6 run fill 16 200 -18 16 200 -16 minecraft:water
execute if score #zs room matches 6 run fill 1 199 -17 4 199 -15 minecraft:clay
execute if score #zs room matches 6 run fill 1 200 -17 4 200 -15 minecraft:water
execute if score #zs room matches 6 run fill -14 199 -16 -6 199 -15 minecraft:clay
execute if score #zs room matches 6 run fill -14 200 -16 -6 200 -15 minecraft:water
execute if score #zs room matches 6 run fill 0 199 -16 0 199 -14 minecraft:clay
execute if score #zs room matches 6 run fill 0 200 -16 0 200 -14 minecraft:water
execute if score #zs room matches 6 run fill 11 199 -15 15 199 -15 minecraft:clay
execute if score #zs room matches 6 run fill 11 200 -15 15 200 -15 minecraft:water
execute if score #zs room matches 6 run fill 1 199 -14 2 199 -14 minecraft:clay
execute if score #zs room matches 6 run fill 1 200 -14 2 200 -14 minecraft:water
execute if score #zs room matches 6 run fill 20 199 -12 24 199 -4 minecraft:clay
execute if score #zs room matches 6 run fill 20 200 -12 24 200 -4 minecraft:water
execute if score #zs room matches 6 run fill 25 199 -10 25 199 -5 minecraft:clay
execute if score #zs room matches 6 run fill 25 200 -10 25 200 -5 minecraft:water
execute if score #zs room matches 6 run fill 26 199 -8 26 199 -7 minecraft:clay
execute if score #zs room matches 6 run fill 26 200 -8 26 200 -7 minecraft:water
execute if score #zs room matches 6 run fill 22 199 -3 24 199 -2 minecraft:clay
execute if score #zs room matches 6 run fill 22 200 -3 24 200 -2 minecraft:water
execute if score #zs room matches 6 run fill 1 200 -37 4 200 -37 minecraft:sand
execute if score #zs room matches 6 run fill 4 200 -36 5 200 -36 minecraft:sand
execute if score #zs room matches 6 run fill 5 200 -35 5 200 -30 minecraft:sand
execute if score #zs room matches 6 run fill 1 200 -30 1 200 -30 minecraft:sand
execute if score #zs room matches 6 run fill 9 200 -21 16 200 -21 minecraft:sand
execute if score #zs room matches 6 run fill 16 200 -20 16 200 -19 minecraft:sand
execute if score #zs room matches 6 run fill -17 200 -19 -17 200 -17 minecraft:sand
execute if score #zs room matches 6 run fill 1 200 -18 1 200 -18 minecraft:sand
execute if score #zs room matches 6 run fill 16 200 -15 16 200 -15 minecraft:sand
execute if score #zs room matches 6 run fill -14 200 -14 -6 200 -14 minecraft:sand
execute if score #zs room matches 6 run fill 15 200 -14 15 200 -14 minecraft:sand
execute if score #zs room matches 6 run fill 24 200 -13 24 200 -13 minecraft:sand
execute if score #zs room matches 6 run fill 19 200 -4 19 200 -3 minecraft:sand
execute if score #zs room matches 6 run fill 20 200 -3 21 200 -3 minecraft:sand
execute if score #zs room matches 6 run setblock -12 200 -19 minecraft:seagrass
execute if score #zs room matches 6 run setblock -12 200 -15 minecraft:seagrass
execute if score #zs room matches 6 run setblock -11 200 -15 minecraft:seagrass
execute if score #zs room matches 6 run setblock -10 200 -18 minecraft:seagrass
execute if score #zs room matches 6 run setblock -10 200 -15 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock -8 200 -18 minecraft:seagrass
execute if score #zs room matches 6 run setblock -8 200 -17 minecraft:seagrass
execute if score #zs room matches 6 run setblock -7 200 -19 minecraft:seagrass
execute if score #zs room matches 6 run setblock -7 200 -18 minecraft:seagrass
execute if score #zs room matches 6 run setblock -7 200 -17 minecraft:seagrass
execute if score #zs room matches 6 run setblock -7 200 -15 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock -6 200 -15 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 1 200 -35 minecraft:seagrass
execute if score #zs room matches 6 run setblock 1 200 -33 minecraft:seagrass
execute if score #zs room matches 6 run setblock 1 200 -32 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock 2 200 -35 minecraft:seagrass
execute if score #zs room matches 6 run setblock 2 200 -14 minecraft:seagrass
execute if score #zs room matches 6 run setblock 3 200 -36 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 4 200 -32 minecraft:seagrass
execute if score #zs room matches 6 run setblock 5 200 -18 minecraft:seagrass
execute if score #zs room matches 6 run setblock 6 200 -30 minecraft:seagrass
execute if score #zs room matches 6 run setblock 6 200 -16 minecraft:seagrass
execute if score #zs room matches 6 run setblock 7 200 -31 minecraft:seagrass
execute if score #zs room matches 6 run setblock 9 200 -17 minecraft:seagrass
execute if score #zs room matches 6 run setblock 10 200 -38 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock 10 200 -37 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 10 200 -17 minecraft:seagrass
execute if score #zs room matches 6 run setblock 11 200 -18 minecraft:seagrass
execute if score #zs room matches 6 run setblock 13 200 -16 minecraft:seagrass
execute if score #zs room matches 6 run setblock 13 200 -15 minecraft:seagrass
execute if score #zs room matches 6 run setblock 14 200 -18 minecraft:seagrass
execute if score #zs room matches 6 run setblock 20 200 -9 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 22 200 -12 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock 22 200 -4 minecraft:seagrass
execute if score #zs room matches 6 run setblock 22 200 -2 minecraft:seagrass
execute if score #zs room matches 6 run setblock 23 200 -4 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 23 200 -3 minecraft:seagrass
execute if score #zs room matches 6 run setblock 24 200 -4 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock 25 200 -9 minecraft:seagrass
execute if score #zs room matches 6 run setblock 25 200 -6 minecraft:seagrass
execute if score #zs room matches 6 run setblock 26 200 -8 minecraft:seagrass
execute if score #zs room matches 7 positioned -5 201 -12 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 15 201 -30 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 5 202 -27 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned -14 201 -6 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 18 202 -15 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 2 201 -7 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 24 201 -17 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned 16 202 -6 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned -6 201 -9 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 9 202 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 5 204 -4 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 7 202 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -7 201 -3 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 32 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 14 201 -38 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 2 201 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -1 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 2 201 -38 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 6 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 37 202 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 10 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 19 202 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -14 201 -5 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -11 201 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -14 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -17 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 4 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -6 201 -13 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 36 205 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 26 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 15 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 6 202 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 1 202 -21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -9 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -8 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -10 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 3 202 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 19 202 -11 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -16 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 29 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 12 201 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 26 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 11 201 -7 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 run setblock -11 209 -9 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -10 209 -9 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -10 208 -6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -10 208 -5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -9 208 -7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -9 208 -6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -8 208 -7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -4 207 -2 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -3 207 -4 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -3 207 -3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -3 207 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -2 207 -4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -2 207 -3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -1 207 -3 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -1 207 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 9 209 -3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 9 209 -2 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 10 209 -2 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 11 209 -3 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 11 209 -2 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 12 209 -3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 12 209 -2 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 16 209 -25 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 17 209 -28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 17 209 -27 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 17 209 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 17 209 -25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 18 209 -27 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 18 209 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 18 209 -25 minecraft:birch_leaves[persistent=true] keep
return 8
