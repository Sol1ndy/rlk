# 구역 건설 (normal23_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 19 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 19 208 18 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 19 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 19 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 1 39 208 18 minecraft:air
execute if score #zs room matches 3 run fill 20 209 1 39 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 33 200 10 35 200 12 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 48 200 3 52 200 6 minecraft:calcite
execute if score #zs room matches 4 run fill 33 200 3 36 200 5 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 1 200 4 5 200 5 minecraft:gravel
execute if score #zs room matches 4 run fill 32 200 4 36 200 5 minecraft:moss_block
execute if score #zs room matches 4 run fill 14 200 4 17 200 5 minecraft:gravel
execute if score #zs room matches 4 run fill 49 200 5 52 200 6 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 1 200 3 5 200 5 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 202 11 0 205 14 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 209 4 0 210 9 minecraft:calcite
execute if score #zs room matches 4 run fill 0 207 9 0 208 13 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 4 209 0 9 209 0 minecraft:calcite
execute if score #zs room matches 4 run fill 12 207 0 14 209 0 minecraft:calcite
execute if score #zs room matches 4 run fill 2 205 0 7 208 0 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 13 203 0 15 204 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 7 209 0 12 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 14 210 0 17 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 5 210 19 8 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 7 209 19 12 210 19 minecraft:prismarine
execute if score #zs room matches 4 run fill 18 204 19 18 206 19 minecraft:prismarine
execute if score #zs room matches 4 run fill 12 210 19 17 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 19 3 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 38 210 0 38 210 0 minecraft:diorite
execute if score #zs room matches 4 run fill 32 210 0 36 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 21 201 0 22 204 0 minecraft:prismarine
execute if score #zs room matches 4 run fill 27 210 0 29 210 0 minecraft:calcite
execute if score #zs room matches 4 run fill 20 203 0 22 204 0 minecraft:diorite
execute if score #zs room matches 4 run fill 33 210 0 35 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 27 202 19 30 203 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 26 209 19 30 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 34 209 19 37 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 24 209 19 27 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 22 209 19 22 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 210 6 59 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 210 6 59 210 7 minecraft:prismarine
execute if score #zs room matches 4 run fill 59 208 3 59 210 8 minecraft:diorite
execute if score #zs room matches 4 run fill 59 209 6 59 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 51 210 0 55 210 0 minecraft:prismarine
execute if score #zs room matches 4 run fill 44 210 0 47 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 43 210 0 44 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 209 19 45 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 50 206 19 55 206 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 43 209 19 46 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 49 206 19 51 206 19 minecraft:diorite
execute if score #zs room matches 4 run fill 53 206 19 53 208 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 53 208 19 53 210 19 minecraft:calcite
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 1 19 210 18 minecraft:air
execute if score #zs room matches 4 run fill 20 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 1 39 210 18 minecraft:air
execute if score #zs room matches 4 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 4 run fill 6 201 6 6 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 6 55 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 8 15 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 8 54 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 8 56 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 9 7 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 9 15 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 9 47 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 11 9 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 11 45 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 11 48 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 12 8 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 12 10 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 12 25 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 12 44 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 12 49 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 13 23 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 13 25 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 13 47 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 14 22 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 14 46 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 15 8 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 15 30 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 16 30 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 17 23 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 17 29 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 17 44 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 18 28 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 18 52 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 15 9 201 15 minecraft:calcite
execute if score #zs room matches 4 run fill 9 202 15 9 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 17 50 201 17 minecraft:calcite
execute if score #zs room matches 4 run fill 50 202 17 50 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 17 52 201 17 minecraft:calcite
execute if score #zs room matches 4 run fill 52 202 17 52 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 9 54 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill 48 202 9 54 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 10 49 201 10 minecraft:dirt
execute if score #zs room matches 4 run fill 48 202 10 49 202 10 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 11 49 201 11 minecraft:dirt
execute if score #zs room matches 4 run fill 49 202 11 49 202 11 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 13 9 201 14 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 13 9 202 14 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 13 24 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill 24 202 13 24 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 14 23 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill 23 202 14 23 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 15 25 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill 25 202 15 25 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 16 27 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill 26 202 16 27 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 17 26 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill 26 202 17 26 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 17 51 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill 51 202 17 51 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 13 10 202 13 minecraft:calcite
execute if score #zs room matches 4 run fill 10 203 13 10 203 13 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 15 10 202 15 minecraft:calcite
execute if score #zs room matches 4 run fill 10 203 15 10 203 15 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 16 50 202 16 minecraft:calcite
execute if score #zs room matches 4 run fill 50 203 16 50 203 16 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 16 52 202 16 minecraft:calcite
execute if score #zs room matches 4 run fill 52 203 16 52 203 16 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 14 10 202 14 minecraft:dirt
execute if score #zs room matches 4 run fill 10 203 14 10 203 14 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 16 51 202 16 minecraft:dirt
execute if score #zs room matches 4 run fill 51 203 16 51 203 16 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 10 53 203 11 minecraft:calcite
execute if score #zs room matches 4 run fill 50 204 10 53 204 11 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 12 14 203 15 minecraft:calcite
execute if score #zs room matches 4 run fill 11 204 12 14 204 15 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 12 53 203 15 minecraft:calcite
execute if score #zs room matches 4 run fill 51 204 12 53 204 15 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 14 16 203 18 minecraft:calcite
execute if score #zs room matches 4 run fill 15 204 14 16 204 18 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 14 54 203 15 minecraft:calcite
execute if score #zs room matches 4 run fill 54 204 14 54 204 15 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 16 11 203 18 minecraft:calcite
execute if score #zs room matches 4 run fill 11 204 16 11 204 18 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 10 54 203 13 minecraft:diorite
execute if score #zs room matches 4 run fill 54 204 10 54 204 13 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 12 16 203 13 minecraft:diorite
execute if score #zs room matches 4 run fill 15 204 12 16 204 13 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 12 50 203 15 minecraft:diorite
execute if score #zs room matches 4 run fill 50 204 12 50 204 15 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 16 14 203 18 minecraft:diorite
execute if score #zs room matches 4 run fill 12 204 16 14 204 18 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 1 42 206 1 minecraft:calcite
execute if score #zs room matches 4 run fill 40 207 1 42 207 1 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 2 41 206 3 minecraft:calcite
execute if score #zs room matches 4 run fill 40 207 2 41 207 3 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 2 42 206 3 minecraft:diorite
execute if score #zs room matches 4 run fill 42 207 2 42 207 3 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 3 23 207 4 minecraft:calcite
execute if score #zs room matches 4 run fill 23 208 3 23 208 4 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 9 9 207 10 minecraft:calcite
execute if score #zs room matches 4 run fill 9 208 9 9 208 10 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 11 47 207 12 minecraft:calcite
execute if score #zs room matches 4 run fill 46 208 11 47 208 12 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 12 45 207 13 minecraft:calcite
execute if score #zs room matches 4 run fill 45 208 12 45 208 13 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 13 46 207 13 minecraft:calcite
execute if score #zs room matches 4 run fill 46 208 13 46 208 13 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 3 24 207 4 minecraft:diorite
execute if score #zs room matches 4 run fill 24 208 3 24 208 4 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 3 43 207 5 minecraft:diorite
execute if score #zs room matches 4 run fill 43 208 3 43 208 5 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 4 42 207 4 minecraft:diorite
execute if score #zs room matches 4 run fill 42 208 4 42 208 4 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 4 44 207 4 minecraft:diorite
execute if score #zs room matches 4 run fill 44 208 4 44 208 4 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 9 8 207 11 minecraft:diorite
execute if score #zs room matches 4 run fill 8 208 9 8 208 11 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 10 7 207 11 minecraft:diorite
execute if score #zs room matches 4 run fill 7 208 10 7 208 11 minecraft:podzol
execute if score #zs room matches 4 run fill 12 199 1 14 199 1 minecraft:clay
execute if score #zs room matches 4 run fill 12 200 1 14 200 1 minecraft:water
execute if score #zs room matches 4 run fill 47 199 1 48 199 3 minecraft:clay
execute if score #zs room matches 4 run fill 47 200 1 48 200 3 minecraft:water
execute if score #zs room matches 4 run fill 27 199 3 35 199 5 minecraft:clay
execute if score #zs room matches 4 run fill 27 200 3 35 200 5 minecraft:water
execute if score #zs room matches 4 run fill 16 199 4 19 199 11 minecraft:clay
execute if score #zs room matches 4 run fill 16 200 4 19 200 11 minecraft:water
execute if score #zs room matches 4 run fill 36 199 4 36 199 8 minecraft:clay
execute if score #zs room matches 4 run fill 36 200 4 36 200 8 minecraft:water
execute if score #zs room matches 4 run fill 48 199 4 49 199 4 minecraft:clay
execute if score #zs room matches 4 run fill 48 200 4 49 200 4 minecraft:water
execute if score #zs room matches 4 run fill 14 199 5 15 199 7 minecraft:clay
execute if score #zs room matches 4 run fill 14 200 5 15 200 7 minecraft:water
execute if score #zs room matches 4 run fill 35 199 6 35 199 8 minecraft:clay
execute if score #zs room matches 4 run fill 35 200 6 35 200 8 minecraft:water
execute if score #zs room matches 4 run fill 47 199 7 48 199 7 minecraft:clay
execute if score #zs room matches 4 run fill 47 200 7 48 200 7 minecraft:water
execute if score #zs room matches 4 run fill 17 199 12 19 199 15 minecraft:clay
execute if score #zs room matches 4 run fill 17 200 12 19 200 15 minecraft:water
execute if score #zs room matches 4 run fill 35 199 12 36 199 18 minecraft:clay
execute if score #zs room matches 4 run fill 35 200 12 36 200 18 minecraft:water
execute if score #zs room matches 4 run fill 37 199 13 37 199 18 minecraft:clay
execute if score #zs room matches 4 run fill 37 200 13 37 200 18 minecraft:water
execute if score #zs room matches 4 run fill 31 199 15 34 199 18 minecraft:clay
execute if score #zs room matches 4 run fill 31 200 15 34 200 18 minecraft:water
execute if score #zs room matches 4 run fill 30 199 17 30 199 18 minecraft:clay
execute if score #zs room matches 4 run fill 30 200 17 30 200 18 minecraft:water
execute if score #zs room matches 4 run fill 13 200 2 15 200 4 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 47 200 5 48 200 6 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 33 200 2 33 200 2 minecraft:sand
execute if score #zs room matches 4 run fill 35 200 2 36 200 2 minecraft:sand
execute if score #zs room matches 4 run fill 16 200 3 20 200 3 minecraft:sand
execute if score #zs room matches 4 run fill 37 200 3 37 200 5 minecraft:sand
execute if score #zs room matches 4 run fill 20 200 4 20 200 16 minecraft:sand
execute if score #zs room matches 4 run fill 13 200 5 13 200 7 minecraft:sand
execute if score #zs room matches 4 run fill 35 200 9 37 200 9 minecraft:sand
execute if score #zs room matches 4 run fill 35 200 11 37 200 11 minecraft:sand
execute if score #zs room matches 4 run fill 37 200 12 38 200 12 minecraft:sand
execute if score #zs room matches 4 run fill 38 200 13 38 200 18 minecraft:sand
execute if score #zs room matches 4 run fill 17 200 16 19 200 16 minecraft:sand
execute if score #zs room matches 4 run fill 29 200 18 29 200 18 minecraft:sand
execute if score #zs room matches 4 run setblock 16 200 4 minecraft:seagrass
execute if score #zs room matches 4 run setblock 16 200 5 minecraft:seagrass
execute if score #zs room matches 4 run setblock 17 200 14 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 18 200 14 minecraft:seagrass
execute if score #zs room matches 4 run setblock 19 200 7 minecraft:seagrass
execute if score #zs room matches 4 run setblock 19 200 13 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 29 200 4 minecraft:seagrass
execute if score #zs room matches 4 run setblock 31 200 4 minecraft:seagrass
execute if score #zs room matches 4 run setblock 31 200 15 minecraft:seagrass
execute if score #zs room matches 4 run setblock 32 200 3 minecraft:seagrass
execute if score #zs room matches 4 run setblock 32 200 4 minecraft:seagrass
execute if score #zs room matches 4 run setblock 33 200 4 minecraft:seagrass
execute if score #zs room matches 4 run setblock 34 200 16 minecraft:seagrass
execute if score #zs room matches 4 run setblock 35 200 13 minecraft:seagrass
execute if score #zs room matches 4 run setblock 36 200 6 minecraft:seagrass
execute if score #zs room matches 4 run setblock 36 200 14 minecraft:seagrass
execute if score #zs room matches 4 run setblock 48 200 2 minecraft:seagrass
execute if score #zs room matches 5 positioned 8 201 3 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned 46 202 16 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 21 201 16 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 4 201 3 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned 6 201 15 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 24 203 16 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned 44 201 8 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 55 202 12 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 41 201 9 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned 1 201 16 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned 12 202 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 57 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 53 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 40 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 45 202 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 58 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 12 202 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 1 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 55 202 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 14 205 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 58 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 58 201 4 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 11 205 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 7 201 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 37 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 43 201 6 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 5 201 14 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 53 205 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 6 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 57 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 37 201 1 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 51 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 53 205 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 47 202 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 16 205 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 14 202 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 23 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 run setblock 8 209 11 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 9 209 9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 23 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 24 209 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 40 208 1 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 41 208 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 41 208 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 42 208 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 43 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 43 209 4 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 44 209 4 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 45 209 13 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 46 209 12 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 47 209 11 minecraft:short_grass keep
execute if score #zs room matches 7 positioned 23 201 8 run function rlk:room/prop/fo_tree
execute if score #zs room matches 7 positioned 12 201 4 run function rlk:room/prop/fo_tree_b
return 7
