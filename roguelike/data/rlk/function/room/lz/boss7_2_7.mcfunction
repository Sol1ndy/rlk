# 구역 건설 (boss7_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 19 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 39 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 39 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -19 58 208 -1 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -19 58 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 0 58 208 18 minecraft:air
execute if score #zs room matches 5 run fill 40 209 0 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 47 200 4 48 200 7 minecraft:moss_block
execute if score #zs room matches 5 run fill 52 200 -16 55 200 -15 minecraft:calcite
execute if score #zs room matches 5 run fill 50 200 5 52 200 8 minecraft:calcite
execute if score #zs room matches 5 run fill 57 200 -8 58 200 -7 minecraft:moss_block
execute if score #zs room matches 5 run fill 25 200 -5 26 200 -3 minecraft:calcite
execute if score #zs room matches 5 run fill 34 200 15 36 200 18 minecraft:gravel
execute if score #zs room matches 5 run fill 22 200 6 25 200 9 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 47 200 -15 48 200 -14 minecraft:moss_block
execute if score #zs room matches 5 run fill 53 200 10 56 200 11 minecraft:gravel
execute if score #zs room matches 5 run fill 55 200 5 57 200 6 minecraft:gravel
execute if score #zs room matches 5 run fill 38 200 -5 41 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 56 200 -3 57 200 -2 minecraft:moss_block
execute if score #zs room matches 5 run fill 43 200 -2 45 200 -1 minecraft:gravel
execute if score #zs room matches 5 run fill 20 204 -13 20 206 -10 minecraft:calcite
execute if score #zs room matches 5 run fill 20 204 -4 20 207 -4 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 204 -4 20 206 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 20 209 -20 20 210 -18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 26 209 -20 31 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 25 209 -20 29 209 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 32 209 -20 33 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 203 -20 29 205 -20 minecraft:diorite
execute if score #zs room matches 5 run fill 21 207 -20 26 208 -20 minecraft:prismarine
execute if score #zs room matches 5 run fill 20 210 3 20 210 7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 207 2 20 207 2 minecraft:prismarine
execute if score #zs room matches 5 run fill 20 208 0 20 208 3 minecraft:prismarine
execute if score #zs room matches 5 run fill 36 210 19 36 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 31 210 19 36 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 33 208 19 37 210 19 minecraft:calcite
execute if score #zs room matches 5 run fill 24 208 19 28 208 19 minecraft:diorite
execute if score #zs room matches 5 run fill 28 206 19 29 208 19 minecraft:prismarine
execute if score #zs room matches 5 run fill 31 210 19 32 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 -18 59 210 -15 minecraft:diorite
execute if score #zs room matches 5 run fill 59 209 -4 59 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 208 -3 59 210 -1 minecraft:diorite
execute if score #zs room matches 5 run fill 59 210 -17 59 210 -16 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 210 -8 59 210 -4 minecraft:calcite
execute if score #zs room matches 5 run fill 59 207 -15 59 209 -15 minecraft:diorite
execute if score #zs room matches 5 run fill 50 203 -20 50 206 -20 minecraft:diorite
execute if score #zs room matches 5 run fill 44 206 -20 48 209 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 41 204 -20 45 205 -20 minecraft:prismarine
execute if score #zs room matches 5 run fill 54 210 -20 57 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 17 59 210 18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 10 59 210 11 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 205 15 59 206 17 minecraft:diorite
execute if score #zs room matches 5 run fill 43 204 19 46 205 19 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 55 210 19 59 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 41 207 19 42 210 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 18 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -19 58 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 18 minecraft:air
execute if score #zs room matches 5 run fill 27 199 -19 28 199 -19 minecraft:clay
execute if score #zs room matches 5 run fill 27 200 -19 28 200 -19 minecraft:water
execute if score #zs room matches 5 run fill 52 199 -19 54 199 -16 minecraft:clay
execute if score #zs room matches 5 run fill 52 200 -19 54 200 -16 minecraft:water
execute if score #zs room matches 5 run fill 26 199 -16 27 199 -16 minecraft:clay
execute if score #zs room matches 5 run fill 26 200 -16 27 200 -16 minecraft:water
execute if score #zs room matches 5 run fill 27 199 -15 28 199 -12 minecraft:clay
execute if score #zs room matches 5 run fill 27 200 -15 28 200 -12 minecraft:water
execute if score #zs room matches 5 run fill 53 199 -15 55 199 -1 minecraft:clay
execute if score #zs room matches 5 run fill 53 200 -15 55 200 -1 minecraft:water
execute if score #zs room matches 5 run fill 35 199 -13 37 199 -10 minecraft:clay
execute if score #zs room matches 5 run fill 35 200 -13 37 200 -10 minecraft:water
execute if score #zs room matches 5 run fill 34 199 -12 34 199 -10 minecraft:clay
execute if score #zs room matches 5 run fill 34 200 -12 34 200 -10 minecraft:water
execute if score #zs room matches 5 run fill 38 199 -12 38 199 -10 minecraft:clay
execute if score #zs room matches 5 run fill 38 200 -12 38 200 -10 minecraft:water
execute if score #zs room matches 5 run fill 28 199 -11 29 199 -11 minecraft:clay
execute if score #zs room matches 5 run fill 28 200 -11 29 200 -11 minecraft:water
execute if score #zs room matches 5 run fill 29 199 -10 30 199 -10 minecraft:clay
execute if score #zs room matches 5 run fill 29 200 -10 30 200 -10 minecraft:water
execute if score #zs room matches 5 run fill 25 199 -5 30 199 3 minecraft:clay
execute if score #zs room matches 5 run fill 25 200 -5 30 200 3 minecraft:water
execute if score #zs room matches 5 run fill 24 199 -4 24 199 3 minecraft:clay
execute if score #zs room matches 5 run fill 24 200 -4 24 200 3 minecraft:water
execute if score #zs room matches 5 run fill 21 199 0 23 199 3 minecraft:clay
execute if score #zs room matches 5 run fill 21 200 0 23 200 3 minecraft:water
execute if score #zs room matches 5 run fill 54 199 3 58 199 13 minecraft:clay
execute if score #zs room matches 5 run fill 54 200 3 58 200 13 minecraft:water
execute if score #zs room matches 5 run fill 26 199 4 30 199 5 minecraft:clay
execute if score #zs room matches 5 run fill 26 200 4 30 200 5 minecraft:water
execute if score #zs room matches 5 run fill 53 199 4 53 199 12 minecraft:clay
execute if score #zs room matches 5 run fill 53 200 4 53 200 12 minecraft:water
execute if score #zs room matches 5 run fill 26 199 6 29 199 6 minecraft:clay
execute if score #zs room matches 5 run fill 26 200 6 29 200 6 minecraft:water
execute if score #zs room matches 5 run fill 26 199 9 27 199 13 minecraft:clay
execute if score #zs room matches 5 run fill 26 200 9 27 200 13 minecraft:water
execute if score #zs room matches 5 run fill 26 200 -18 27 200 -17 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 36 200 -14 36 200 -14 minecraft:sand
execute if score #zs room matches 5 run fill 39 200 -11 39 200 -10 minecraft:sand
execute if score #zs room matches 5 run fill 33 200 -10 33 200 -10 minecraft:sand
execute if score #zs room matches 5 run fill 24 200 -6 30 200 -6 minecraft:sand
execute if score #zs room matches 5 run fill 23 200 -5 24 200 -5 minecraft:sand
execute if score #zs room matches 5 run fill 23 200 -4 23 200 -1 minecraft:sand
execute if score #zs room matches 5 run fill 21 200 -1 22 200 -1 minecraft:sand
execute if score #zs room matches 5 run fill 53 200 2 58 200 2 minecraft:sand
execute if score #zs room matches 5 run fill 52 200 3 53 200 3 minecraft:sand
execute if score #zs room matches 5 run fill 52 200 4 52 200 13 minecraft:sand
execute if score #zs room matches 5 run fill 30 200 6 30 200 7 minecraft:sand
execute if score #zs room matches 5 run fill 26 200 7 29 200 7 minecraft:sand
execute if score #zs room matches 5 run fill 26 200 8 26 200 8 minecraft:sand
execute if score #zs room matches 5 run fill 28 200 8 28 200 11 minecraft:sand
execute if score #zs room matches 5 run fill 28 200 13 28 200 13 minecraft:sand
execute if score #zs room matches 5 run fill 53 200 13 53 200 14 minecraft:sand
execute if score #zs room matches 5 run fill 26 200 14 27 200 14 minecraft:sand
execute if score #zs room matches 5 run fill 54 200 14 58 200 14 minecraft:sand
execute if score #zs room matches 5 run setblock 21 200 3 minecraft:seagrass
execute if score #zs room matches 5 run setblock 22 200 2 minecraft:seagrass
execute if score #zs room matches 5 run setblock 24 200 0 minecraft:seagrass
execute if score #zs room matches 5 run setblock 25 200 1 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 26 200 0 minecraft:seagrass
execute if score #zs room matches 5 run setblock 26 200 2 minecraft:seagrass
execute if score #zs room matches 5 run setblock 26 200 4 minecraft:seagrass
execute if score #zs room matches 5 run setblock 27 200 -3 minecraft:seagrass
execute if score #zs room matches 5 run setblock 27 200 11 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 27 200 13 minecraft:seagrass
execute if score #zs room matches 5 run setblock 28 200 0 minecraft:seagrass
execute if score #zs room matches 5 run setblock 28 200 4 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 29 200 -4 minecraft:seagrass
execute if score #zs room matches 5 run setblock 29 200 5 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 30 200 -10 minecraft:seagrass
execute if score #zs room matches 5 run setblock 30 200 3 minecraft:seagrass
execute if score #zs room matches 5 run setblock 35 200 -11 minecraft:seagrass
execute if score #zs room matches 5 run setblock 37 200 -11 minecraft:seagrass
execute if score #zs room matches 5 run setblock 52 200 -18 minecraft:seagrass
execute if score #zs room matches 5 run setblock 52 200 -17 minecraft:seagrass
execute if score #zs room matches 5 run setblock 53 200 -9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 53 200 -1 minecraft:seagrass
execute if score #zs room matches 5 run setblock 53 200 4 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 53 200 9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 54 200 -14 minecraft:seagrass
execute if score #zs room matches 5 run setblock 54 200 -13 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 54 200 -9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 54 200 -7 minecraft:seagrass
execute if score #zs room matches 5 run setblock 54 200 -6 minecraft:seagrass
execute if score #zs room matches 5 run setblock 54 200 -5 minecraft:seagrass
execute if score #zs room matches 5 run setblock 54 200 4 minecraft:seagrass
execute if score #zs room matches 5 run setblock 54 200 7 minecraft:seagrass
execute if score #zs room matches 5 run setblock 55 200 -14 minecraft:seagrass
execute if score #zs room matches 5 run setblock 55 200 -12 minecraft:seagrass
execute if score #zs room matches 5 run setblock 55 200 3 minecraft:seagrass
execute if score #zs room matches 5 run setblock 55 200 10 minecraft:seagrass
execute if score #zs room matches 5 run setblock 56 200 6 minecraft:seagrass
execute if score #zs room matches 5 run setblock 56 200 10 minecraft:seagrass
execute if score #zs room matches 5 run setblock 57 200 6 minecraft:seagrass
execute if score #zs room matches 5 run setblock 57 200 11 minecraft:seagrass
execute if score #zs room matches 5 run setblock 58 200 4 minecraft:seagrass
execute if score #zs room matches 5 run setblock 58 200 13 minecraft:seagrass
execute if score #zs room matches 6 positioned 29 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 48 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 41 201 -1 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 34 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 46 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 50 201 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 51 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 54 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 31 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 29 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 37 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 31 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 42 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 21 201 -6 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 46 201 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 46 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 58 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 34 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 21 201 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 33 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 32 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 44 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 32 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 49 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 34 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 36 201 0 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 41 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 50 201 11 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 49 201 -9 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 39 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 25 201 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 58 201 14 run function rlk:room/prop/fo_flower
return 7
