# 구역 건설 (normal6_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 19 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -1 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 39 -1 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 20 -1 208 38 minecraft:air
execute if score #zs room matches 2 run fill -19 209 20 -1 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 1 18 208 19 minecraft:air
execute if score #zs room matches 3 run fill 0 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 20 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 0 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -16 200 7 -13 200 10 minecraft:moss_block
execute if score #zs room matches 5 run fill -8 200 10 -5 200 13 minecraft:gravel
execute if score #zs room matches 5 run fill -1 200 23 0 200 24 minecraft:moss_block
execute if score #zs room matches 5 run fill -17 200 35 -13 200 38 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -15 200 12 -11 200 13 minecraft:moss_block
execute if score #zs room matches 5 run fill 12 200 1 13 200 2 minecraft:calcite
execute if score #zs room matches 5 run fill -13 200 29 -12 200 32 minecraft:moss_block
execute if score #zs room matches 5 run fill -13 200 33 -11 200 36 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -17 200 28 -14 200 29 minecraft:calcite
execute if score #zs room matches 5 run fill -5 200 30 -1 200 33 minecraft:gravel
execute if score #zs room matches 5 run fill -1 200 6 2 200 7 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 13 200 8 17 200 9 minecraft:moss_block
execute if score #zs room matches 5 run fill 13 200 9 14 200 10 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -20 201 10 -20 202 10 minecraft:prismarine
execute if score #zs room matches 5 run fill -20 210 5 -20 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 210 0 -20 210 3 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 209 7 -20 210 12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 210 0 -20 210 4 minecraft:calcite
execute if score #zs room matches 5 run fill -7 204 0 -3 206 0 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -18 208 0 -17 210 0 minecraft:diorite
execute if score #zs room matches 5 run fill -17 210 0 -16 210 0 minecraft:prismarine
execute if score #zs room matches 5 run fill -8 209 0 -4 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -15 210 0 -15 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -18 209 0 -18 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 210 34 -20 210 38 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 201 31 -20 203 32 minecraft:calcite
execute if score #zs room matches 5 run fill -20 205 31 -20 205 36 minecraft:moss_block
execute if score #zs room matches 5 run fill -15 210 39 -13 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -17 210 39 -13 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -2 210 39 -1 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -4 204 39 -4 207 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -18 209 39 -14 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 206 9 19 209 13 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 209 9 19 210 12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 210 7 19 210 9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 203 0 19 204 0 minecraft:diorite
execute if score #zs room matches 5 run fill 19 206 13 19 209 18 minecraft:calcite
execute if score #zs room matches 5 run fill 19 208 1 19 208 2 minecraft:moss_block
execute if score #zs room matches 5 run fill 10 209 0 12 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 15 202 0 17 205 0 minecraft:calcite
execute if score #zs room matches 5 run fill 15 209 0 19 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 15 209 0 18 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 209 35 19 210 37 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 210 36 19 210 37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 210 28 19 210 28 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 210 22 19 210 23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 206 27 19 206 32 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 209 39 5 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 204 39 1 206 39 minecraft:diorite
execute if score #zs room matches 5 run fill 2 207 39 3 210 39 minecraft:diorite
execute if score #zs room matches 5 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 1 -1 210 19 minecraft:air
execute if score #zs room matches 5 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 39 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 20 -1 210 38 minecraft:air
execute if score #zs room matches 5 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 1 18 210 19 minecraft:air
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 20 18 210 38 minecraft:air
execute if score #zs room matches 5 run fill 0 201 9 3 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 10 0 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 10 4 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 11 4 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 14 -1 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 14 3 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 15 -6 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 15 2 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 16 -5 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 22 -7 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 23 -12 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 24 6 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 25 -11 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 25 -1 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 25 5 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 25 8 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 26 -10 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 26 -2 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 26 4 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 26 8 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 27 -9 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 27 -5 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 27 3 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 28 -3 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 28 2 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 29 -4 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 29 1 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 31 7 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 10 2 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 10 2 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 11 3 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 11 3 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 14 0 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 0 202 14 0 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 15 -5 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill -5 202 15 -5 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 22 -6 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill -6 202 22 -6 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 23 -7 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 23 -7 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 25 -7 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 25 -7 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 25 -5 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill -5 202 25 -5 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 26 -7 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 26 -7 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 26 7 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 26 7 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 27 -8 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 27 -8 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 27 4 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 27 4 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 28 -9 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 28 -9 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 28 -5 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -5 202 28 -5 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 28 3 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 28 3 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 7 4 205 8 minecraft:calcite
execute if score #zs room matches 5 run fill 3 206 7 4 206 8 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 7 -9 206 7 minecraft:calcite
execute if score #zs room matches 5 run fill -10 207 7 -9 207 7 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 8 -9 206 8 minecraft:diorite
execute if score #zs room matches 5 run fill -11 207 8 -9 207 8 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 9 -10 206 9 minecraft:diorite
execute if score #zs room matches 5 run fill -11 207 9 -10 207 9 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 1 5 207 1 minecraft:calcite
execute if score #zs room matches 5 run fill 2 208 1 5 208 1 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 2 6 207 2 minecraft:calcite
execute if score #zs room matches 5 run fill 3 208 2 6 208 2 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 9 11 207 10 minecraft:calcite
execute if score #zs room matches 5 run fill 11 208 9 11 208 10 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 27 -6 207 27 minecraft:calcite
execute if score #zs room matches 5 run fill -7 208 27 -6 208 27 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 28 -7 207 28 minecraft:calcite
execute if score #zs room matches 5 run fill -7 208 28 -7 208 28 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 1 6 207 1 minecraft:diorite
execute if score #zs room matches 5 run fill 6 208 1 6 208 1 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 2 2 207 2 minecraft:diorite
execute if score #zs room matches 5 run fill 2 208 2 2 208 2 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 9 12 207 10 minecraft:diorite
execute if score #zs room matches 5 run fill 12 208 9 12 208 10 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 28 -6 207 28 minecraft:diorite
execute if score #zs room matches 5 run fill -6 208 28 -6 208 28 minecraft:podzol
execute if score #zs room matches 5 run fill -15 186 14 -8 199 20 minecraft:stone
execute if score #zs room matches 5 run fill -20 186 31 -11 199 36 minecraft:stone
execute if score #zs room matches 5 run fill -9 186 31 0 199 36 minecraft:stone
execute if score #zs room matches 5 run fill -14 186 15 -9 186 19 minecraft:clay
execute if score #zs room matches 5 run fill -14 187 15 -9 188 19 minecraft:water
execute if score #zs room matches 5 run fill -14 189 15 -9 201 19 minecraft:air
execute if score #zs room matches 5 run fill -19 186 32 -12 186 35 minecraft:clay
execute if score #zs room matches 5 run fill -19 187 32 -12 188 35 minecraft:water
execute if score #zs room matches 5 run fill -19 189 32 -12 201 35 minecraft:air
execute if score #zs room matches 5 run fill -8 186 32 -1 186 35 minecraft:clay
execute if score #zs room matches 5 run fill -8 187 32 -1 188 35 minecraft:water
execute if score #zs room matches 5 run fill -8 189 32 -1 201 35 minecraft:air
execute if score #zs room matches 5 run fill -4 199 5 -1 199 13 minecraft:clay
execute if score #zs room matches 5 run fill -4 200 5 -1 200 13 minecraft:water
execute if score #zs room matches 5 run fill -5 199 6 -5 199 13 minecraft:clay
execute if score #zs room matches 5 run fill -5 200 6 -5 200 13 minecraft:water
execute if score #zs room matches 5 run fill -14 199 10 -13 199 11 minecraft:clay
execute if score #zs room matches 5 run fill -14 200 10 -13 200 11 minecraft:water
execute if score #zs room matches 5 run fill -19 199 11 -15 199 12 minecraft:clay
execute if score #zs room matches 5 run fill -19 200 11 -15 200 12 minecraft:water
execute if score #zs room matches 5 run fill -6 199 12 -6 199 13 minecraft:clay
execute if score #zs room matches 5 run fill -6 200 12 -6 200 13 minecraft:water
execute if score #zs room matches 5 run fill 8 199 15 14 199 19 minecraft:clay
execute if score #zs room matches 5 run fill 8 200 15 14 200 19 minecraft:water
execute if score #zs room matches 5 run fill 7 199 16 7 199 24 minecraft:clay
execute if score #zs room matches 5 run fill 7 200 16 7 200 24 minecraft:water
execute if score #zs room matches 5 run fill 15 199 16 15 199 19 minecraft:clay
execute if score #zs room matches 5 run fill 15 200 16 15 200 19 minecraft:water
execute if score #zs room matches 5 run fill 5 199 20 6 199 23 minecraft:clay
execute if score #zs room matches 5 run fill 5 200 20 6 200 23 minecraft:water
execute if score #zs room matches 5 run fill 8 199 20 11 199 21 minecraft:clay
execute if score #zs room matches 5 run fill 8 200 20 11 200 21 minecraft:water
execute if score #zs room matches 5 run fill -17 199 22 -14 199 25 minecraft:clay
execute if score #zs room matches 5 run fill -17 200 22 -14 200 25 minecraft:water
execute if score #zs room matches 5 run fill 8 199 22 10 199 24 minecraft:clay
execute if score #zs room matches 5 run fill 8 200 22 10 200 24 minecraft:water
execute if score #zs room matches 5 run fill -13 199 23 -13 199 26 minecraft:clay
execute if score #zs room matches 5 run fill -13 200 23 -13 200 26 minecraft:water
execute if score #zs room matches 5 run fill 9 199 25 9 199 26 minecraft:clay
execute if score #zs room matches 5 run fill 9 200 25 9 200 26 minecraft:water
execute if score #zs room matches 5 run fill -14 199 26 -14 199 26 minecraft:clay
execute if score #zs room matches 5 run fill -14 200 26 -14 200 26 minecraft:water
execute if score #zs room matches 5 run fill -17 199 28 -16 199 28 minecraft:clay
execute if score #zs room matches 5 run fill -17 200 28 -16 200 28 minecraft:water
execute if score #zs room matches 5 run fill -16 199 29 -15 199 29 minecraft:clay
execute if score #zs room matches 5 run fill -16 200 29 -15 200 29 minecraft:water
execute if score #zs room matches 5 run fill 3 199 32 5 199 32 minecraft:clay
execute if score #zs room matches 5 run fill 3 200 32 5 200 32 minecraft:water
execute if score #zs room matches 5 run fill 4 199 33 6 199 35 minecraft:clay
execute if score #zs room matches 5 run fill 4 200 33 6 200 35 minecraft:water
execute if score #zs room matches 5 run fill 5 199 36 7 199 38 minecraft:clay
execute if score #zs room matches 5 run fill 5 200 36 7 200 38 minecraft:water
execute if score #zs room matches 5 run fill -16 200 26 -15 200 27 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -4 200 4 0 200 4 minecraft:sand
execute if score #zs room matches 5 run fill 0 200 5 0 200 8 minecraft:sand
execute if score #zs room matches 5 run fill -6 200 6 -6 200 11 minecraft:sand
execute if score #zs room matches 5 run fill -7 200 12 -7 200 12 minecraft:sand
execute if score #zs room matches 5 run fill 7 200 14 15 200 14 minecraft:sand
execute if score #zs room matches 5 run fill 6 200 15 7 200 15 minecraft:sand
execute if score #zs room matches 5 run fill 15 200 15 16 200 15 minecraft:sand
execute if score #zs room matches 5 run fill 6 200 16 6 200 19 minecraft:sand
execute if score #zs room matches 5 run fill 16 200 16 16 200 18 minecraft:sand
execute if score #zs room matches 5 run fill 5 200 19 5 200 19 minecraft:sand
execute if score #zs room matches 5 run fill 12 200 20 12 200 20 minecraft:sand
execute if score #zs room matches 5 run fill -17 200 21 -17 200 21 minecraft:sand
execute if score #zs room matches 5 run fill 5 200 24 5 200 24 minecraft:sand
execute if score #zs room matches 5 run fill -17 200 26 -17 200 26 minecraft:sand
execute if score #zs room matches 5 run fill -14 200 27 -13 200 27 minecraft:sand
execute if score #zs room matches 5 run fill 9 200 27 9 200 27 minecraft:sand
execute if score #zs room matches 5 run setblock -19 200 11 minecraft:seagrass
execute if score #zs room matches 5 run setblock -17 200 22 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -17 200 25 minecraft:seagrass
execute if score #zs room matches 5 run setblock -16 200 23 minecraft:seagrass
execute if score #zs room matches 5 run setblock -16 200 25 minecraft:seagrass
execute if score #zs room matches 5 run setblock -15 200 12 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -14 200 23 minecraft:seagrass
execute if score #zs room matches 5 run setblock -13 200 10 minecraft:seagrass
execute if score #zs room matches 5 run setblock -13 200 25 minecraft:seagrass
execute if score #zs room matches 5 run setblock -6 200 13 minecraft:seagrass
execute if score #zs room matches 5 run setblock -3 200 13 minecraft:seagrass
execute if score #zs room matches 5 run setblock -1 200 7 minecraft:seagrass
execute if score #zs room matches 5 run setblock -1 200 13 minecraft:seagrass
execute if score #zs room matches 5 run setblock 5 200 32 minecraft:seagrass
execute if score #zs room matches 5 run setblock 5 200 33 minecraft:seagrass
execute if score #zs room matches 5 run setblock 6 200 35 minecraft:seagrass
execute if score #zs room matches 5 run setblock 7 200 19 minecraft:seagrass
execute if score #zs room matches 5 run setblock 9 200 16 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 9 200 17 minecraft:seagrass
execute if score #zs room matches 5 run setblock 9 200 23 minecraft:seagrass
execute if score #zs room matches 5 run setblock 10 200 22 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 11 200 19 minecraft:seagrass
execute if score #zs room matches 5 run setblock 12 200 15 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 positioned -17 201 38 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned -15 201 36 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 8 positioned 9 201 35 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned 14 201 1 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -10 201 36 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 10 201 32 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -17 201 7 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 15 201 4 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 0 201 31 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 11 201 6 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 8 201 11 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 17 201 12 run function rlk:room/prop/fo_rock
execute if score #zs room matches 10 positioned 5 203 28 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -1 201 38 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -7 201 20 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 11 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -18 201 30 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 4 201 36 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -14 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -6 201 33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 15 201 37 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -3 202 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 1 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -13 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -3 201 29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -5 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -6 202 14 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 13 201 31 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -4 201 19 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 17 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -19 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -7 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 5 201 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 1 201 7 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -6 201 37 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -6 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 14 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 14 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 1 203 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -1 202 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 16 201 17 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -8 201 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -2 202 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 2 202 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 3 201 36 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -15 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 12 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 14 201 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -7 203 24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 14 201 35 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -9 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 run setblock -11 208 8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -11 208 9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -10 208 7 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -10 208 8 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -10 208 9 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -9 208 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -7 209 27 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -6 209 27 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -6 209 28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 2 209 2 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 3 209 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 3 209 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 3 207 7 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 3 207 8 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 4 209 1 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 4 209 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 4 207 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 5 209 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 6 209 1 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 6 209 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 11 209 9 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 11 209 10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 12 209 10 minecraft:short_grass keep
return 11
