# 구역 건설 (boss4_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 4 run fill 40 209 -19 58 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 0 58 208 18 minecraft:air
execute if score #zs room matches 5 run fill 40 209 0 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 30 200 7 32 200 8 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 54 200 9 58 200 12 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 42 200 12 44 200 14 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 28 200 0 32 200 2 minecraft:moss_block
execute if score #zs room matches 5 run fill 23 200 -18 24 200 -16 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 51 200 9 52 200 10 minecraft:gravel
execute if score #zs room matches 5 run fill 49 200 4 50 200 5 minecraft:calcite
execute if score #zs room matches 5 run fill 42 200 -13 44 200 -12 minecraft:moss_block
execute if score #zs room matches 5 run fill 51 200 -11 55 200 -10 minecraft:moss_block
execute if score #zs room matches 5 run fill 56 200 -10 57 200 -7 minecraft:moss_block
execute if score #zs room matches 5 run fill 34 200 -7 37 200 -6 minecraft:gravel
execute if score #zs room matches 5 run fill 48 200 -18 52 200 -16 minecraft:gravel
execute if score #zs room matches 5 run fill 20 209 -17 20 210 -13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -14 20 210 -12 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 201 -17 20 203 -15 minecraft:calcite
execute if score #zs room matches 5 run fill 20 203 -17 20 203 -12 minecraft:diorite
execute if score #zs room matches 5 run fill 20 201 -3 20 203 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 20 210 -9 20 210 -6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 35 204 -20 39 207 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 32 208 -20 33 210 -20 minecraft:prismarine
execute if score #zs room matches 5 run fill 24 210 -20 29 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 31 208 -20 31 210 -20 minecraft:prismarine
execute if score #zs room matches 5 run fill 20 206 -20 25 209 -20 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 20 209 7 20 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 16 20 210 17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 207 4 20 208 5 minecraft:calcite
execute if score #zs room matches 5 run fill 20 209 5 20 210 9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 16 20 210 17 minecraft:moss_block
execute if score #zs room matches 5 run fill 32 209 19 32 210 19 minecraft:calcite
execute if score #zs room matches 5 run fill 20 201 19 21 201 19 minecraft:calcite
execute if score #zs room matches 5 run fill 37 202 19 37 205 19 minecraft:calcite
execute if score #zs room matches 5 run fill 24 210 19 25 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 202 -6 59 205 -4 minecraft:calcite
execute if score #zs room matches 5 run fill 59 210 -14 59 210 -10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 -17 59 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 -6 59 202 -6 minecraft:diorite
execute if score #zs room matches 5 run fill 59 209 -10 59 210 -5 minecraft:moss_block
execute if score #zs room matches 5 run fill 50 201 -20 50 202 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 47 210 -20 47 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 40 209 -20 43 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 12 59 210 17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 14 59 203 16 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 209 4 59 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 54 205 19 55 205 19 minecraft:diorite
execute if score #zs room matches 5 run fill 58 206 19 59 209 19 minecraft:diorite
execute if score #zs room matches 5 run fill 54 202 19 58 202 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 48 202 19 48 202 19 minecraft:prismarine
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 18 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -19 58 210 -1 minecraft:air
execute if score #zs room matches 6 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 0 58 210 18 minecraft:air
execute if score #zs room matches 6 run fill 33 199 -19 35 199 -15 minecraft:clay
execute if score #zs room matches 6 run fill 33 200 -19 35 200 -15 minecraft:water
execute if score #zs room matches 6 run fill 44 199 -19 46 199 -18 minecraft:clay
execute if score #zs room matches 6 run fill 44 200 -19 46 200 -18 minecraft:water
execute if score #zs room matches 6 run fill 45 199 -17 47 199 -16 minecraft:clay
execute if score #zs room matches 6 run fill 45 200 -17 47 200 -16 minecraft:water
execute if score #zs room matches 6 run fill 46 199 -15 48 199 -14 minecraft:clay
execute if score #zs room matches 6 run fill 46 200 -15 48 200 -14 minecraft:water
execute if score #zs room matches 6 run fill 34 199 -14 36 199 -14 minecraft:clay
execute if score #zs room matches 6 run fill 34 200 -14 36 200 -14 minecraft:water
execute if score #zs room matches 6 run fill 35 199 -13 37 199 -11 minecraft:clay
execute if score #zs room matches 6 run fill 35 200 -13 37 200 -11 minecraft:water
execute if score #zs room matches 6 run fill 45 199 -13 47 199 -11 minecraft:clay
execute if score #zs room matches 6 run fill 45 200 -13 47 200 -11 minecraft:water
execute if score #zs room matches 6 run fill 34 199 -10 36 199 -10 minecraft:clay
execute if score #zs room matches 6 run fill 34 200 -10 36 200 -10 minecraft:water
execute if score #zs room matches 6 run fill 44 199 -10 46 199 -10 minecraft:clay
execute if score #zs room matches 6 run fill 44 200 -10 46 200 -10 minecraft:water
execute if score #zs room matches 6 run fill 27 199 -5 30 199 6 minecraft:clay
execute if score #zs room matches 6 run fill 27 200 -5 30 200 6 minecraft:water
execute if score #zs room matches 6 run fill 26 199 -4 26 199 6 minecraft:clay
execute if score #zs room matches 6 run fill 26 200 -4 26 200 6 minecraft:water
execute if score #zs room matches 6 run fill 23 199 0 25 199 5 minecraft:clay
execute if score #zs room matches 6 run fill 23 200 0 25 200 5 minecraft:water
execute if score #zs room matches 6 run fill 24 199 6 25 199 6 minecraft:clay
execute if score #zs room matches 6 run fill 24 200 6 25 200 6 minecraft:water
execute if score #zs room matches 6 run fill 40 199 9 45 199 13 minecraft:clay
execute if score #zs room matches 6 run fill 40 200 9 45 200 13 minecraft:water
execute if score #zs room matches 6 run fill 26 199 10 28 199 16 minecraft:clay
execute if score #zs room matches 6 run fill 26 200 10 28 200 16 minecraft:water
execute if score #zs room matches 6 run fill 25 199 12 25 199 14 minecraft:clay
execute if score #zs room matches 6 run fill 25 200 12 25 200 14 minecraft:water
execute if score #zs room matches 6 run fill 29 199 12 29 199 14 minecraft:clay
execute if score #zs room matches 6 run fill 29 200 12 29 200 14 minecraft:water
execute if score #zs room matches 6 run fill 44 199 14 45 199 15 minecraft:clay
execute if score #zs room matches 6 run fill 44 200 14 45 200 15 minecraft:water
execute if score #zs room matches 6 run fill 43 199 16 44 199 18 minecraft:clay
execute if score #zs room matches 6 run fill 43 200 16 44 200 18 minecraft:water
execute if score #zs room matches 6 run fill 26 200 -6 30 200 -6 minecraft:sand
execute if score #zs room matches 6 run fill 26 200 -5 26 200 -5 minecraft:sand
execute if score #zs room matches 6 run fill 25 200 -4 25 200 -1 minecraft:sand
execute if score #zs room matches 6 run fill 22 200 -1 24 200 -1 minecraft:sand
execute if score #zs room matches 6 run fill 22 200 0 22 200 6 minecraft:sand
execute if score #zs room matches 6 run fill 23 200 6 23 200 7 minecraft:sand
execute if score #zs room matches 6 run fill 24 200 7 30 200 7 minecraft:sand
execute if score #zs room matches 6 run fill 28 200 9 29 200 9 minecraft:sand
execute if score #zs room matches 6 run fill 39 200 9 39 200 14 minecraft:sand
execute if score #zs room matches 6 run fill 25 200 10 25 200 11 minecraft:sand
execute if score #zs room matches 6 run fill 29 200 10 29 200 10 minecraft:sand
execute if score #zs room matches 6 run fill 24 200 11 24 200 14 minecraft:sand
execute if score #zs room matches 6 run fill 30 200 11 30 200 12 minecraft:sand
execute if score #zs room matches 6 run fill 30 200 14 30 200 15 minecraft:sand
execute if score #zs room matches 6 run fill 40 200 14 43 200 14 minecraft:sand
execute if score #zs room matches 6 run fill 25 200 15 25 200 17 minecraft:sand
execute if score #zs room matches 6 run fill 29 200 16 29 200 17 minecraft:sand
execute if score #zs room matches 6 run fill 26 200 17 27 200 17 minecraft:sand
execute if score #zs room matches 6 run setblock 24 200 0 minecraft:seagrass
execute if score #zs room matches 6 run setblock 25 200 1 minecraft:seagrass
execute if score #zs room matches 6 run setblock 26 200 -3 minecraft:seagrass
execute if score #zs room matches 6 run setblock 26 200 11 minecraft:seagrass
execute if score #zs room matches 6 run setblock 27 200 0 minecraft:seagrass
execute if score #zs room matches 6 run setblock 27 200 6 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock 27 200 10 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock 27 200 11 minecraft:seagrass
execute if score #zs room matches 6 run setblock 27 200 14 minecraft:seagrass
execute if score #zs room matches 6 run setblock 28 200 -2 minecraft:seagrass
execute if score #zs room matches 6 run setblock 28 200 5 minecraft:seagrass
execute if score #zs room matches 6 run setblock 29 200 2 minecraft:seagrass
execute if score #zs room matches 6 run setblock 29 200 12 minecraft:seagrass
execute if score #zs room matches 6 run setblock 30 200 5 minecraft:seagrass
execute if score #zs room matches 6 run setblock 33 200 -18 minecraft:seagrass
execute if score #zs room matches 6 run setblock 34 200 -18 minecraft:seagrass
execute if score #zs room matches 6 run setblock 34 200 -10 minecraft:seagrass
execute if score #zs room matches 6 run setblock 35 200 -16 minecraft:seagrass
execute if score #zs room matches 6 run setblock 36 200 -11 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock 36 200 -10 minecraft:seagrass
execute if score #zs room matches 6 run setblock 37 200 -13 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 37 200 -12 minecraft:seagrass
execute if score #zs room matches 6 run setblock 40 200 13 minecraft:seagrass
execute if score #zs room matches 6 run setblock 41 200 11 minecraft:seagrass
execute if score #zs room matches 6 run setblock 44 200 -19 minecraft:seagrass
execute if score #zs room matches 6 run setblock 44 200 9 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 45 200 -17 minecraft:seagrass
execute if score #zs room matches 6 run setblock 45 200 -16 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock 45 200 -13 minecraft:seagrass
execute if score #zs room matches 6 run setblock 45 200 -12 minecraft:seagrass
execute if score #zs room matches 6 run setblock 45 200 11 minecraft:seagrass
execute if score #zs room matches 6 run setblock 45 200 12 minecraft:seagrass
execute if score #zs room matches 6 run setblock 46 200 -17 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 47 200 -15 minecraft:seagrass
execute if score #zs room matches 6 run setblock 47 200 -13 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 positioned 42 201 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 24 201 -1 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 58 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 38 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 55 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 31 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 54 201 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 25 201 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 24 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 29 201 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 23 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 44 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 52 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 49 201 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 22 201 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 48 201 -18 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 33 201 -14 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 33 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 53 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 29 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 54 201 2 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 38 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 24 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 41 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 33 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 48 201 -4 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 47 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 21 201 12 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 56 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 42 201 -16 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 27 201 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 22 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 26 201 -14 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 48 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 34 201 3 run function rlk:room/prop/p_grass
return 7
