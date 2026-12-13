# 구역 건설 (normal22_7, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 39 -1 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 38 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 1 18 208 19 minecraft:air
execute if score #zs room matches 3 run fill 1 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 20 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 0 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -12 200 25 -11 200 28 minecraft:gravel
execute if score #zs room matches 4 run fill 2 200 3 4 200 4 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -20 201 26 -20 203 28 minecraft:diorite
execute if score #zs room matches 4 run fill -20 208 26 -20 210 31 minecraft:calcite
execute if score #zs room matches 4 run fill -20 209 28 -20 210 29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 31 -20 210 33 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 26 -20 210 29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -12 201 20 -10 201 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -7 201 20 -2 203 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -4 209 20 -4 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -6 207 20 -2 210 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -17 203 39 -14 204 39 minecraft:calcite
execute if score #zs room matches 4 run fill -13 208 39 -8 208 39 minecraft:calcite
execute if score #zs room matches 4 run fill -14 209 39 -9 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 19 0 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 7 0 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 11 0 210 13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 9 0 210 14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 1 19 210 1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 5 19 210 5 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 203 5 19 205 8 minecraft:moss_block
execute if score #zs room matches 4 run fill 4 204 0 7 205 0 minecraft:diorite
execute if score #zs room matches 4 run fill 0 202 0 1 204 0 minecraft:diorite
execute if score #zs room matches 4 run fill 10 201 0 15 201 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 2 204 0 7 206 0 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 11 209 0 16 210 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 210 28 19 210 33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 202 25 19 203 29 minecraft:diorite
execute if score #zs room matches 4 run fill 19 210 20 19 210 23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 6 201 39 7 201 39 minecraft:diorite
execute if score #zs room matches 5 run fill 12 205 39 15 205 39 minecraft:prismarine
execute if score #zs room matches 5 run fill 1 208 39 3 210 39 minecraft:prismarine
execute if score #zs room matches 5 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 39 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 21 -1 210 38 minecraft:air
execute if score #zs room matches 5 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 20 18 210 38 minecraft:air
execute if score #zs room matches 5 run fill 16 201 3 18 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 5 16 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 6 15 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 7 14 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 9 10 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 9 15 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 10 7 201 20 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 10 12 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 10 18 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 11 6 201 20 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 11 9 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 11 18 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 12 5 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 13 4 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 18 10 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 19 5 201 20 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 20 1 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 20 13 201 20 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 21 -13 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 21 0 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 21 2 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 21 10 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 22 -14 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 22 -1 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 22 9 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 22 11 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 24 -18 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 24 -15 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 25 -17 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 25 9 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 26 5 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 27 2 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 28 1 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 31 0 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 32 -6 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 32 -2 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 33 -9 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 33 -3 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 34 -11 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 34 -4 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 34 5 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 35 -12 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 35 -5 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 35 7 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 36 7 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 37 -13 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 37 8 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 19 13 201 19 minecraft:diorite
execute if score #zs room matches 5 run fill 13 202 19 13 202 19 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 5 18 201 9 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 5 18 202 9 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 6 16 201 9 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 6 16 202 9 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 7 15 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill 15 202 7 15 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 19 12 201 19 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 19 12 202 19 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 21 -14 201 21 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 21 -14 202 21 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 21 7 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 21 7 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 22 -15 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 22 -15 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 22 2 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 22 2 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 22 8 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 22 8 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 23 1 201 27 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 23 1 202 27 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 23 9 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 23 9 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 24 -17 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 24 -17 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 25 5 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 25 5 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 32 1 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill -1 202 32 1 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 33 -2 201 34 minecraft:dirt
execute if score #zs room matches 5 run fill -2 202 33 -2 202 34 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 34 -3 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill -3 202 34 -3 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 34 2 201 34 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 34 2 202 34 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 35 -4 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill -4 202 35 -4 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 35 5 201 35 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 35 5 202 35 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 36 6 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 36 6 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 18 11 202 18 minecraft:calcite
execute if score #zs room matches 5 run fill 11 203 18 11 203 18 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 18 13 202 18 minecraft:diorite
execute if score #zs room matches 5 run fill 13 203 18 13 203 18 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 18 12 202 18 minecraft:dirt
execute if score #zs room matches 5 run fill 12 203 18 12 203 18 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 34 1 202 38 minecraft:dirt
execute if score #zs room matches 5 run fill -1 203 34 1 203 38 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 35 -2 202 38 minecraft:dirt
execute if score #zs room matches 5 run fill -2 203 35 -2 203 38 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 35 2 202 38 minecraft:dirt
execute if score #zs room matches 5 run fill 2 203 35 2 203 38 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 36 4 202 38 minecraft:dirt
execute if score #zs room matches 5 run fill 3 203 36 4 203 38 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 11 11 203 17 minecraft:calcite
execute if score #zs room matches 5 run fill 10 204 11 11 204 17 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 11 16 203 11 minecraft:calcite
execute if score #zs room matches 5 run fill 15 204 11 16 204 11 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 12 14 203 15 minecraft:calcite
execute if score #zs room matches 6 run fill 12 204 12 14 204 15 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 14 16 203 17 minecraft:calcite
execute if score #zs room matches 6 run fill 15 204 14 16 204 17 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 11 14 203 11 minecraft:diorite
execute if score #zs room matches 6 run fill 12 204 11 14 204 11 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 12 16 203 13 minecraft:diorite
execute if score #zs room matches 6 run fill 15 204 12 16 204 13 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 16 14 203 17 minecraft:diorite
execute if score #zs room matches 6 run fill 12 204 16 14 204 17 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 4 1 206 7 minecraft:calcite
execute if score #zs room matches 6 run fill 1 207 4 1 207 7 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 30 -15 206 31 minecraft:calcite
execute if score #zs room matches 6 run fill -15 207 30 -15 207 31 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 36 -14 206 36 minecraft:calcite
execute if score #zs room matches 6 run fill -15 207 36 -14 207 36 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 38 15 206 38 minecraft:calcite
execute if score #zs room matches 6 run fill 15 207 38 15 207 38 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 3 1 206 3 minecraft:diorite
execute if score #zs room matches 6 run fill 1 207 3 1 207 3 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 30 -16 206 31 minecraft:diorite
execute if score #zs room matches 6 run fill -16 207 30 -16 207 31 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 34 -13 206 35 minecraft:diorite
execute if score #zs room matches 6 run fill -14 207 34 -13 207 35 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 35 -15 206 35 minecraft:diorite
execute if score #zs room matches 6 run fill -15 207 35 -15 207 35 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 37 15 206 37 minecraft:diorite
execute if score #zs room matches 6 run fill 12 207 37 15 207 37 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 38 14 206 38 minecraft:diorite
execute if score #zs room matches 6 run fill 12 207 38 14 207 38 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 9 5 207 11 minecraft:calcite
execute if score #zs room matches 6 run fill 5 208 9 5 208 11 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 10 4 207 11 minecraft:calcite
execute if score #zs room matches 6 run fill 4 208 10 4 208 11 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 9 6 207 10 minecraft:diorite
execute if score #zs room matches 6 run fill 6 208 9 6 208 10 minecraft:podzol
execute if score #zs room matches 6 run fill 17 199 12 18 199 19 minecraft:clay
execute if score #zs room matches 6 run fill 17 200 12 18 200 19 minecraft:water
execute if score #zs room matches 6 run fill 14 199 18 16 199 19 minecraft:clay
execute if score #zs room matches 6 run fill 14 200 18 16 200 19 minecraft:water
execute if score #zs room matches 6 run fill 14 199 20 15 199 20 minecraft:clay
execute if score #zs room matches 6 run fill 14 200 20 15 200 20 minecraft:water
execute if score #zs room matches 6 run fill -9 199 21 -8 199 22 minecraft:clay
execute if score #zs room matches 6 run fill -9 200 21 -8 200 22 minecraft:water
execute if score #zs room matches 6 run fill 13 199 21 14 199 25 minecraft:clay
execute if score #zs room matches 6 run fill 13 200 21 14 200 25 minecraft:water
execute if score #zs room matches 6 run fill -8 199 23 -7 199 25 minecraft:clay
execute if score #zs room matches 6 run fill -8 200 23 -7 200 25 minecraft:water
execute if score #zs room matches 6 run fill -6 199 24 -2 199 30 minecraft:clay
execute if score #zs room matches 6 run fill -6 200 24 -2 200 30 minecraft:water
execute if score #zs room matches 6 run fill -7 199 26 -7 199 31 minecraft:clay
execute if score #zs room matches 6 run fill -7 200 26 -7 200 31 minecraft:water
execute if score #zs room matches 6 run fill -1 199 29 -1 199 30 minecraft:clay
execute if score #zs room matches 6 run fill -1 200 29 -1 200 30 minecraft:water
execute if score #zs room matches 6 run fill -8 199 31 -8 199 31 minecraft:clay
execute if score #zs room matches 6 run fill -8 200 31 -8 200 31 minecraft:water
execute if score #zs room matches 6 run fill -6 199 31 -3 199 31 minecraft:clay
execute if score #zs room matches 6 run fill -6 200 31 -3 200 31 minecraft:water
execute if score #zs room matches 6 run fill -5 199 32 -4 199 32 minecraft:clay
execute if score #zs room matches 6 run fill -5 200 32 -4 200 32 minecraft:water
execute if score #zs room matches 6 run fill 16 200 20 18 200 20 minecraft:sand
execute if score #zs room matches 6 run fill -6 200 23 -2 200 23 minecraft:sand
execute if score #zs room matches 6 run fill -8 200 26 -8 200 30 minecraft:sand
execute if score #zs room matches 6 run fill 0 200 30 0 200 30 minecraft:sand
execute if score #zs room matches 6 run setblock -8 200 31 minecraft:seagrass
execute if score #zs room matches 6 run setblock -6 200 24 minecraft:seagrass
execute if score #zs room matches 6 run setblock -6 200 26 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock -5 200 28 minecraft:seagrass
execute if score #zs room matches 6 run setblock -4 200 24 minecraft:seagrass
execute if score #zs room matches 6 run setblock -4 200 30 minecraft:seagrass
execute if score #zs room matches 6 run setblock -4 200 32 minecraft:seagrass
execute if score #zs room matches 6 run setblock -3 200 29 minecraft:seagrass
execute if score #zs room matches 6 run setblock -1 200 30 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 14 200 21 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock 14 200 25 minecraft:seagrass
execute if score #zs room matches 6 run setblock 15 200 19 minecraft:seagrass
execute if score #zs room matches 6 run setblock 17 200 18 minecraft:seagrass
execute if score #zs room matches 6 run setblock 18 200 15 minecraft:seagrass
execute if score #zs room matches 6 run setblock 18 200 16 minecraft:seagrass
execute if score #zs room matches 6 run setblock 18 200 18 minecraft:seagrass
execute if score #zs room matches 6 positioned 10 201 6 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned 3 203 25 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 2 203 22 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 6 positioned 3 201 16 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 12 205 16 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -19 201 32 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 6 positioned 1 203 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -3 202 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -10 201 25 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 12 201 35 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 13 202 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 15 203 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 7 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 12 201 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 7 202 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 5 202 20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -19 202 24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 8 202 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -16 201 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 18 201 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -3 203 36 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 5 202 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -11 201 23 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 7 202 36 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 2 202 19 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 8 202 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 3 201 13 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 0 204 38 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 8 201 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -14 202 23 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 run setblock -16 208 30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -16 208 31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -15 208 30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -15 208 31 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -15 208 36 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -14 208 34 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -14 208 35 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -14 208 36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -13 208 34 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 1 208 3 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 1 208 4 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 1 208 5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 1 208 6 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 4 209 10 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 6 209 9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 6 209 10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 12 208 37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 13 208 37 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 13 208 38 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 14 208 37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 15 208 37 minecraft:short_grass keep
return 7
