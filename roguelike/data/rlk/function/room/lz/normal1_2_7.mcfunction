# 구역 건설 (normal1_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 1 18 208 19 minecraft:air
execute if score #zs room matches 3 run fill 0 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 20 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 1 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -11 200 16 -7 200 18 minecraft:calcite
execute if score #zs room matches 4 run fill -20 209 8 -20 210 12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 10 -20 210 14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 208 3 -20 210 8 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -13 207 0 -9 209 0 minecraft:calcite
execute if score #zs room matches 4 run fill -16 202 0 -14 204 0 minecraft:prismarine
execute if score #zs room matches 4 run fill -20 210 0 -15 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -9 209 19 -7 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 210 19 -12 210 19 minecraft:calcite
execute if score #zs room matches 4 run fill -16 202 19 -11 202 19 minecraft:diorite
execute if score #zs room matches 4 run fill -11 210 19 -10 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -6 207 19 -2 207 19 minecraft:calcite
execute if score #zs room matches 4 run fill 19 204 10 19 204 13 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 202 14 19 205 18 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 209 11 19 210 15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 6 19 210 11 minecraft:diorite
execute if score #zs room matches 4 run fill 10 210 0 11 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 10 209 0 11 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 0 2 210 0 minecraft:diorite
execute if score #zs room matches 4 run fill 0 209 35 0 210 38 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 208 22 0 210 26 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 208 31 0 210 32 minecraft:diorite
execute if score #zs room matches 4 run fill 0 210 29 0 210 30 minecraft:diorite
execute if score #zs room matches 4 run fill 0 207 22 0 208 26 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 203 20 19 205 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 209 29 19 210 32 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 202 33 19 203 38 minecraft:diorite
execute if score #zs room matches 4 run fill 1 210 39 1 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 15 208 39 17 210 39 minecraft:diorite
execute if score #zs room matches 5 run fill 12 204 39 15 204 39 minecraft:diorite
execute if score #zs room matches 5 run fill 11 210 39 13 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 11 205 39 15 206 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 5 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 1 18 210 19 minecraft:air
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 18 210 38 minecraft:air
execute if score #zs room matches 5 run fill -12 201 3 -10 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 4 3 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 5 -8 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 5 0 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 6 5 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 7 -8 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 7 2 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 8 1 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 8 5 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 9 -12 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 9 -1 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 9 2 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 9 4 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 10 -3 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 10 -1 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 13 -11 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 13 -4 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 13 -1 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 14 -5 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 15 11 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 16 10 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 17 1 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 17 9 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 17 15 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 18 2 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 18 8 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 18 12 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 18 16 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 19 7 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 19 11 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 19 17 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 20 6 201 20 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 25 5 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 4 -12 201 4 minecraft:calcite
execute if score #zs room matches 5 run fill -12 202 4 -12 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 4 -10 201 4 minecraft:calcite
execute if score #zs room matches 5 run fill -10 202 4 -10 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 26 3 201 26 minecraft:calcite
execute if score #zs room matches 5 run fill 3 202 26 3 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 26 5 201 26 minecraft:calcite
execute if score #zs room matches 5 run fill 5 202 26 5 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 4 -11 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 4 -11 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 7 -9 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 7 -9 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 9 -10 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 9 -10 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 9 -8 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 9 -8 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 10 -5 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 10 -5 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 10 4 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 10 4 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 11 2 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 11 2 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 12 1 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 12 1 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 12 4 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 12 4 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 13 -10 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 13 -10 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 13 -6 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 13 -6 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 15 5 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 15 5 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 16 2 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 16 2 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 16 9 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 16 9 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 17 3 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 17 3 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 17 8 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 17 8 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 18 7 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 18 7 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 26 4 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 26 4 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 5 -10 202 5 minecraft:calcite
execute if score #zs room matches 5 run fill -16 203 5 -10 203 5 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 6 -10 202 7 minecraft:calcite
execute if score #zs room matches 5 run fill -15 203 6 -10 203 7 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 8 -13 202 8 minecraft:calcite
execute if score #zs room matches 5 run fill -15 203 8 -13 203 8 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 27 3 202 27 minecraft:calcite
execute if score #zs room matches 5 run fill 3 203 27 3 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 27 5 202 27 minecraft:calcite
execute if score #zs room matches 5 run fill 5 203 27 5 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 6 -16 202 8 minecraft:diorite
execute if score #zs room matches 5 run fill -16 203 6 -16 203 8 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 8 -10 202 8 minecraft:diorite
execute if score #zs room matches 5 run fill -12 203 8 -10 203 8 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 12 3 202 16 minecraft:dirt
execute if score #zs room matches 5 run fill 3 203 12 3 203 16 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 13 2 202 15 minecraft:dirt
execute if score #zs room matches 5 run fill 2 203 13 2 203 15 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 15 4 202 17 minecraft:dirt
execute if score #zs room matches 5 run fill 4 203 15 4 203 17 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 16 5 202 17 minecraft:dirt
execute if score #zs room matches 5 run fill 5 203 16 5 203 17 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 17 6 202 17 minecraft:dirt
execute if score #zs room matches 5 run fill 6 203 17 6 203 17 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 27 4 202 27 minecraft:dirt
execute if score #zs room matches 5 run fill 4 203 27 4 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 28 9 203 29 minecraft:calcite
execute if score #zs room matches 5 run fill 6 204 28 9 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 30 5 203 33 minecraft:calcite
execute if score #zs room matches 5 run fill 3 204 30 5 204 33 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 30 9 203 33 minecraft:calcite
execute if score #zs room matches 5 run fill 9 204 30 9 204 33 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 28 5 203 29 minecraft:diorite
execute if score #zs room matches 5 run fill 3 204 28 5 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 30 8 203 33 minecraft:diorite
execute if score #zs room matches 6 run fill 6 204 30 8 204 33 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 38 18 206 38 minecraft:calcite
execute if score #zs room matches 6 run fill 16 207 38 18 207 38 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 7 -19 207 11 minecraft:calcite
execute if score #zs room matches 6 run fill -19 208 7 -19 208 11 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 7 3 207 9 minecraft:calcite
execute if score #zs room matches 6 run fill 3 208 7 3 208 9 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 8 4 207 8 minecraft:calcite
execute if score #zs room matches 6 run fill 4 208 8 4 208 8 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 34 12 207 35 minecraft:calcite
execute if score #zs room matches 6 run fill 12 208 34 12 208 35 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 35 11 207 35 minecraft:calcite
execute if score #zs room matches 6 run fill 11 208 35 11 208 35 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 35 13 207 35 minecraft:calcite
execute if score #zs room matches 6 run fill 13 208 35 13 208 35 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 8 2 207 8 minecraft:diorite
execute if score #zs room matches 6 run fill 2 208 8 2 208 8 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 36 12 207 36 minecraft:diorite
execute if score #zs room matches 6 run fill 12 208 36 12 208 36 minecraft:podzol
execute if score #zs room matches 6 run fill -16 199 1 -4 199 1 minecraft:clay
execute if score #zs room matches 6 run fill -16 200 1 -4 200 1 minecraft:water
execute if score #zs room matches 6 run fill -16 199 2 -6 199 2 minecraft:clay
execute if score #zs room matches 6 run fill -16 200 2 -6 200 2 minecraft:water
execute if score #zs room matches 6 run fill -16 199 3 -13 199 4 minecraft:clay
execute if score #zs room matches 6 run fill -16 200 3 -13 200 4 minecraft:water
execute if score #zs room matches 6 run fill -9 199 3 -6 199 4 minecraft:clay
execute if score #zs room matches 6 run fill -9 200 3 -6 200 4 minecraft:water
execute if score #zs room matches 6 run fill -5 199 4 -3 199 5 minecraft:clay
execute if score #zs room matches 6 run fill -5 200 4 -3 200 5 minecraft:water
execute if score #zs room matches 6 run fill 16 199 4 18 199 17 minecraft:clay
execute if score #zs room matches 6 run fill 16 200 4 18 200 17 minecraft:water
execute if score #zs room matches 6 run fill -7 199 5 -6 199 5 minecraft:clay
execute if score #zs room matches 6 run fill -7 200 5 -6 200 5 minecraft:water
execute if score #zs room matches 6 run fill 15 199 6 15 199 16 minecraft:clay
execute if score #zs room matches 6 run fill 15 200 6 15 200 16 minecraft:water
execute if score #zs room matches 6 run fill -5 199 8 -3 199 8 minecraft:clay
execute if score #zs room matches 6 run fill -5 200 8 -3 200 8 minecraft:water
execute if score #zs room matches 6 run fill 12 199 15 14 199 16 minecraft:clay
execute if score #zs room matches 6 run fill 12 200 15 14 200 16 minecraft:water
execute if score #zs room matches 6 run fill 11 199 16 11 199 17 minecraft:clay
execute if score #zs room matches 6 run fill 11 200 16 11 200 17 minecraft:water
execute if score #zs room matches 6 run fill 12 199 17 12 199 17 minecraft:clay
execute if score #zs room matches 6 run fill 12 200 17 12 200 17 minecraft:water
execute if score #zs room matches 6 run fill 17 199 18 18 199 18 minecraft:clay
execute if score #zs room matches 6 run fill 17 200 18 18 200 18 minecraft:water
execute if score #zs room matches 6 run fill 1 199 21 3 199 24 minecraft:clay
execute if score #zs room matches 6 run fill 1 200 21 3 200 24 minecraft:water
execute if score #zs room matches 6 run fill 4 199 22 4 199 24 minecraft:clay
execute if score #zs room matches 6 run fill 4 200 22 4 200 24 minecraft:water
execute if score #zs room matches 6 run fill 1 199 25 2 199 34 minecraft:clay
execute if score #zs room matches 6 run fill 1 200 25 2 200 34 minecraft:water
execute if score #zs room matches 6 run fill -5 200 2 -3 200 3 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -5 200 6 -3 200 7 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -17 200 1 -17 200 5 minecraft:sand
execute if score #zs room matches 6 run fill -3 200 1 -3 200 1 minecraft:sand
execute if score #zs room matches 6 run fill 16 200 3 18 200 3 minecraft:sand
execute if score #zs room matches 6 run fill -7 200 6 -6 200 6 minecraft:sand
execute if score #zs room matches 6 run fill 10 200 18 11 200 18 minecraft:sand
execute if score #zs room matches 6 run fill 18 200 19 18 200 19 minecraft:sand
execute if score #zs room matches 6 run fill 1 200 20 3 200 20 minecraft:sand
execute if score #zs room matches 6 run fill 4 200 21 5 200 21 minecraft:sand
execute if score #zs room matches 6 run fill 5 200 22 5 200 24 minecraft:sand
execute if score #zs room matches 6 run fill 3 200 34 3 200 35 minecraft:sand
execute if score #zs room matches 6 run fill 1 200 35 2 200 35 minecraft:sand
execute if score #zs room matches 6 run setblock -11 200 2 minecraft:seagrass
execute if score #zs room matches 6 run setblock -8 200 1 minecraft:seagrass
execute if score #zs room matches 6 run setblock -6 200 5 minecraft:seagrass
execute if score #zs room matches 6 run setblock -4 200 8 minecraft:seagrass
execute if score #zs room matches 6 run setblock 1 200 28 minecraft:seagrass
execute if score #zs room matches 6 run setblock 1 200 31 minecraft:seagrass
execute if score #zs room matches 6 run setblock 2 200 22 minecraft:seagrass
execute if score #zs room matches 6 run setblock 2 200 34 minecraft:seagrass
execute if score #zs room matches 6 run setblock 12 200 17 minecraft:seagrass
execute if score #zs room matches 6 run setblock 14 200 16 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock 15 200 7 minecraft:seagrass
execute if score #zs room matches 6 run setblock 15 200 12 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 15 200 13 minecraft:seagrass
execute if score #zs room matches 6 run setblock 15 200 15 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock 16 200 5 minecraft:seagrass
execute if score #zs room matches 6 run setblock 16 200 6 minecraft:seagrass
execute if score #zs room matches 6 run setblock 16 200 10 minecraft:seagrass
execute if score #zs room matches 6 run setblock 17 200 10 minecraft:seagrass
execute if score #zs room matches 6 run setblock 17 200 14 minecraft:seagrass
execute if score #zs room matches 6 run setblock 17 200 17 minecraft:seagrass
execute if score #zs room matches 6 run setblock 18 200 4 minecraft:seagrass
execute if score #zs room matches 6 run setblock 18 200 9 minecraft:seagrass
execute if score #zs room matches 6 run setblock 18 200 13 minecraft:seagrass
execute if score #zs room matches 6 run setblock 18 200 17 minecraft:seagrass
execute if score #zs room matches 6 positioned 15 201 26 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -9 203 9 run function rlk:room/prop/fo_crates
execute if score #zs room matches 6 positioned -16 201 13 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned 16 201 32 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -15 201 11 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -11 201 16 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 12 201 26 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 6 positioned 7 205 28 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned 1 202 4 run function rlk:room/prop/fo_rock
execute if score #zs room matches 6 positioned 8 201 36 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -9 201 18 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned 6 201 21 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -9 202 15 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 9 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 12 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -11 204 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 4 203 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -16 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 4 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 15 201 31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -15 204 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 10 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 8 201 35 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 14 201 34 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 1 202 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -8 203 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 6 201 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -5 202 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 6 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -1 201 6 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 1 202 4 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 18 201 32 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -4 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 9 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -13 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 17 201 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 9 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 run setblock -19 209 9 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -19 209 11 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 2 209 8 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 3 209 7 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 11 209 35 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 12 209 34 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 12 209 35 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 13 209 35 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 18 208 38 minecraft:short_grass keep
execute if score #zs room matches 7 positioned -17 201 15 run function rlk:room/prop/fo_tree_b
return 7
