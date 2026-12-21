# 구역 건설 (boss6_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill 20 209 -39 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 7 200 -21 9 200 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 24 200 -32 25 200 -30 minecraft:gravel
execute if score #zs room matches 5 run fill 12 200 -6 13 200 -4 minecraft:gravel
execute if score #zs room matches 5 run fill 12 200 -36 15 200 -35 minecraft:calcite
execute if score #zs room matches 5 run fill 14 200 -24 18 200 -22 minecraft:gravel
execute if score #zs room matches 5 run fill 7 200 -12 11 200 -9 minecraft:moss_block
execute if score #zs room matches 5 run fill 2 200 -16 3 200 -14 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 5 200 -35 6 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 14 200 -7 17 200 -4 minecraft:calcite
execute if score #zs room matches 5 run fill 32 200 -10 33 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 25 200 -26 26 200 -24 minecraft:calcite
execute if score #zs room matches 5 run fill 0 210 -37 0 210 -34 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -37 0 210 -35 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 205 -27 0 208 -25 minecraft:prismarine
execute if score #zs room matches 5 run fill 10 210 -40 13 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 15 209 -40 19 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 15 210 -40 16 210 -40 minecraft:diorite
execute if score #zs room matches 5 run fill 13 210 -40 18 210 -40 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 0 210 -17 0 210 -15 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 210 -5 0 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 -3 0 210 -2 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -15 0 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 202 -7 0 205 -5 minecraft:calcite
execute if score #zs room matches 5 run fill 0 208 -8 0 209 -7 minecraft:calcite
execute if score #zs room matches 5 run fill 2 210 -1 7 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -1 3 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 210 -1 11 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -25 39 210 -23 minecraft:calcite
execute if score #zs room matches 5 run fill 39 210 -33 39 210 -30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 -30 39 210 -27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 -39 39 204 -36 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 209 -37 39 210 -32 minecraft:moss_block
execute if score #zs room matches 5 run fill 25 209 -40 26 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 35 202 -40 36 203 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 209 -40 22 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 201 -40 32 203 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 34 209 -40 38 210 -40 minecraft:diorite
execute if score #zs room matches 5 run fill 20 209 -40 25 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 -6 39 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 207 -7 39 207 -7 minecraft:calcite
execute if score #zs room matches 5 run fill 39 202 -3 39 205 -3 minecraft:prismarine
execute if score #zs room matches 5 run fill 39 210 -11 39 210 -7 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 205 -19 39 206 -15 minecraft:moss_block
execute if score #zs room matches 5 run fill 31 209 -1 32 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 35 206 -1 37 207 -1 minecraft:prismarine
execute if score #zs room matches 5 run fill 28 207 -1 33 208 -1 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 34 210 -1 35 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 19 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -39 38 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 23 199 -39 33 199 -35 minecraft:clay
execute if score #zs room matches 5 run fill 23 200 -39 33 200 -35 minecraft:water
execute if score #zs room matches 5 run fill 24 199 -34 32 199 -34 minecraft:clay
execute if score #zs room matches 5 run fill 24 200 -34 32 200 -34 minecraft:water
execute if score #zs room matches 5 run fill 1 199 -31 3 199 -21 minecraft:clay
execute if score #zs room matches 5 run fill 1 200 -31 3 200 -21 minecraft:water
execute if score #zs room matches 5 run fill 14 199 -31 16 199 -30 minecraft:clay
execute if score #zs room matches 5 run fill 14 200 -31 16 200 -30 minecraft:water
execute if score #zs room matches 5 run fill 4 199 -30 4 199 -22 minecraft:clay
execute if score #zs room matches 5 run fill 4 200 -30 4 200 -22 minecraft:water
execute if score #zs room matches 5 run fill 37 199 -29 38 199 -28 minecraft:clay
execute if score #zs room matches 5 run fill 37 200 -29 38 200 -28 minecraft:water
execute if score #zs room matches 5 run fill 35 199 -28 36 199 -27 minecraft:clay
execute if score #zs room matches 5 run fill 35 200 -28 36 200 -27 minecraft:water
execute if score #zs room matches 5 run fill 30 199 -27 34 199 -26 minecraft:clay
execute if score #zs room matches 5 run fill 30 200 -27 34 200 -26 minecraft:water
execute if score #zs room matches 5 run fill 29 199 -26 29 199 -25 minecraft:clay
execute if score #zs room matches 5 run fill 29 200 -26 29 200 -25 minecraft:water
execute if score #zs room matches 5 run fill 35 199 -20 36 199 -16 minecraft:clay
execute if score #zs room matches 5 run fill 35 200 -20 36 200 -16 minecraft:water
execute if score #zs room matches 5 run fill 29 199 -17 31 199 -13 minecraft:clay
execute if score #zs room matches 5 run fill 29 200 -17 31 200 -13 minecraft:water
execute if score #zs room matches 5 run fill 34 199 -15 35 199 -14 minecraft:clay
execute if score #zs room matches 5 run fill 34 200 -15 35 200 -14 minecraft:water
execute if score #zs room matches 5 run fill 8 199 -13 9 199 -11 minecraft:clay
execute if score #zs room matches 5 run fill 8 200 -13 9 200 -11 minecraft:water
execute if score #zs room matches 5 run fill 35 199 -13 36 199 -4 minecraft:clay
execute if score #zs room matches 5 run fill 35 200 -13 36 200 -4 minecraft:water
execute if score #zs room matches 5 run fill 4 199 -12 7 199 -10 minecraft:clay
execute if score #zs room matches 5 run fill 4 200 -12 7 200 -10 minecraft:water
execute if score #zs room matches 5 run fill 10 199 -12 10 199 -10 minecraft:clay
execute if score #zs room matches 5 run fill 10 200 -12 10 200 -10 minecraft:water
execute if score #zs room matches 5 run fill 3 199 -11 3 199 -9 minecraft:clay
execute if score #zs room matches 5 run fill 3 200 -11 3 200 -9 minecraft:water
execute if score #zs room matches 5 run fill 1 199 -10 2 199 -8 minecraft:clay
execute if score #zs room matches 5 run fill 1 200 -10 2 200 -8 minecraft:water
execute if score #zs room matches 5 run fill 5 199 -7 17 199 -7 minecraft:clay
execute if score #zs room matches 5 run fill 5 200 -7 17 200 -7 minecraft:water
execute if score #zs room matches 5 run fill 16 199 -6 18 199 -2 minecraft:clay
execute if score #zs room matches 5 run fill 16 200 -6 18 200 -2 minecraft:water
execute if score #zs room matches 5 run fill 22 199 -5 30 199 -2 minecraft:clay
execute if score #zs room matches 5 run fill 22 200 -5 30 200 -2 minecraft:water
execute if score #zs room matches 5 run fill 21 199 -4 21 199 -2 minecraft:clay
execute if score #zs room matches 5 run fill 21 200 -4 21 200 -2 minecraft:water
execute if score #zs room matches 5 run fill 31 199 -4 31 199 -2 minecraft:clay
execute if score #zs room matches 5 run fill 31 200 -4 31 200 -2 minecraft:water
execute if score #zs room matches 5 run fill 34 199 -3 35 199 -2 minecraft:clay
execute if score #zs room matches 5 run fill 34 200 -3 35 200 -2 minecraft:water
execute if score #zs room matches 5 run fill 22 200 -39 22 200 -34 minecraft:sand
execute if score #zs room matches 5 run fill 34 200 -39 34 200 -34 minecraft:sand
execute if score #zs room matches 5 run fill 23 200 -34 23 200 -33 minecraft:sand
execute if score #zs room matches 5 run fill 33 200 -34 33 200 -33 minecraft:sand
execute if score #zs room matches 5 run fill 24 200 -33 32 200 -33 minecraft:sand
execute if score #zs room matches 5 run fill 1 200 -32 4 200 -32 minecraft:sand
execute if score #zs room matches 5 run fill 14 200 -32 15 200 -32 minecraft:sand
execute if score #zs room matches 5 run fill 17 200 -32 17 200 -32 minecraft:sand
execute if score #zs room matches 5 run fill 4 200 -31 5 200 -31 minecraft:sand
execute if score #zs room matches 5 run fill 5 200 -30 5 200 -21 minecraft:sand
execute if score #zs room matches 5 run fill 13 200 -30 13 200 -30 minecraft:sand
execute if score #zs room matches 5 run fill 17 200 -30 17 200 -30 minecraft:sand
execute if score #zs room matches 5 run fill 4 200 -21 4 200 -20 minecraft:sand
execute if score #zs room matches 5 run fill 1 200 -20 3 200 -20 minecraft:sand
execute if score #zs room matches 5 run fill 30 200 -18 31 200 -18 minecraft:sand
execute if score #zs room matches 5 run fill 32 200 -17 32 200 -17 minecraft:sand
execute if score #zs room matches 5 run fill 32 200 -15 32 200 -14 minecraft:sand
execute if score #zs room matches 5 run fill 30 200 -12 30 200 -12 minecraft:sand
execute if score #zs room matches 5 run fill 32 200 -12 32 200 -12 minecraft:sand
execute if score #zs room matches 5 run fill 4 200 -8 18 200 -8 minecraft:sand
execute if score #zs room matches 5 run fill 4 200 -7 4 200 -7 minecraft:sand
execute if score #zs room matches 5 run fill 18 200 -7 19 200 -7 minecraft:sand
execute if score #zs room matches 5 run fill 19 200 -6 19 200 -2 minecraft:sand
execute if score #zs room matches 5 run fill 21 200 -6 31 200 -6 minecraft:sand
execute if score #zs room matches 5 run fill 20 200 -5 21 200 -5 minecraft:sand
execute if score #zs room matches 5 run fill 31 200 -5 32 200 -5 minecraft:sand
execute if score #zs room matches 5 run fill 20 200 -4 20 200 -2 minecraft:sand
execute if score #zs room matches 5 run fill 32 200 -4 32 200 -2 minecraft:sand
execute if score #zs room matches 5 run setblock 1 200 -24 minecraft:seagrass
execute if score #zs room matches 5 run setblock 1 200 -22 minecraft:seagrass
execute if score #zs room matches 5 run setblock 2 200 -24 minecraft:seagrass
execute if score #zs room matches 5 run setblock 2 200 -23 minecraft:seagrass
execute if score #zs room matches 5 run setblock 3 200 -27 minecraft:seagrass
execute if score #zs room matches 5 run setblock 3 200 -11 minecraft:seagrass
execute if score #zs room matches 5 run setblock 3 200 -10 minecraft:seagrass
execute if score #zs room matches 5 run setblock 4 200 -26 minecraft:seagrass
execute if score #zs room matches 5 run setblock 4 200 -10 minecraft:seagrass
execute if score #zs room matches 5 run setblock 10 200 -12 minecraft:seagrass
execute if score #zs room matches 5 run setblock 10 200 -11 minecraft:seagrass
execute if score #zs room matches 5 run setblock 10 200 -7 minecraft:seagrass
execute if score #zs room matches 5 run setblock 15 200 -30 minecraft:seagrass
execute if score #zs room matches 5 run setblock 16 200 -3 minecraft:seagrass
execute if score #zs room matches 5 run setblock 17 200 -3 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 17 200 -2 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 18 200 -4 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 22 200 -4 minecraft:seagrass
execute if score #zs room matches 5 run setblock 22 200 -2 minecraft:seagrass
execute if score #zs room matches 5 run setblock 23 200 -38 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 23 200 -4 minecraft:seagrass
execute if score #zs room matches 5 run setblock 24 200 -37 minecraft:seagrass
execute if score #zs room matches 5 run setblock 24 200 -3 minecraft:seagrass
execute if score #zs room matches 5 run setblock 25 200 -39 minecraft:seagrass
execute if score #zs room matches 5 run setblock 25 200 -37 minecraft:seagrass
execute if score #zs room matches 5 run setblock 25 200 -34 minecraft:seagrass
execute if score #zs room matches 5 run setblock 25 200 -4 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 27 200 -39 minecraft:seagrass
execute if score #zs room matches 5 run setblock 27 200 -5 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 28 200 -34 minecraft:seagrass
execute if score #zs room matches 5 run setblock 28 200 -5 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 28 200 -2 minecraft:seagrass
execute if score #zs room matches 5 run setblock 29 200 -17 minecraft:seagrass
execute if score #zs room matches 5 run setblock 29 200 -14 minecraft:seagrass
execute if score #zs room matches 5 run setblock 30 200 -39 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 30 200 -37 minecraft:seagrass
execute if score #zs room matches 5 run setblock 30 200 -4 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 30 200 -3 minecraft:seagrass
execute if score #zs room matches 5 run setblock 31 200 -13 minecraft:seagrass
execute if score #zs room matches 5 run setblock 33 200 -36 minecraft:seagrass
execute if score #zs room matches 5 run setblock 33 200 -35 minecraft:seagrass
execute if score #zs room matches 5 run setblock 35 200 -18 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 35 200 -11 minecraft:seagrass
execute if score #zs room matches 5 run setblock 35 200 -8 minecraft:seagrass
execute if score #zs room matches 5 run setblock 35 200 -7 minecraft:seagrass
execute if score #zs room matches 5 run setblock 35 200 -6 minecraft:seagrass
execute if score #zs room matches 5 run setblock 35 200 -4 minecraft:seagrass
execute if score #zs room matches 5 run setblock 36 200 -16 minecraft:seagrass
execute if score #zs room matches 5 run setblock 36 200 -12 minecraft:seagrass
execute if score #zs room matches 5 run setblock 37 200 -29 minecraft:seagrass
execute if score #zs room matches 5 run setblock 38 200 -28 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 positioned 18 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 18 201 -20 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 21 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 17 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 26 201 -31 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 30 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 9 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 17 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 33 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 7 201 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 1 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 16 201 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 20 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 17 201 -36 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 12 201 -4 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 19 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 28 201 -30 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 12 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 25 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 17 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 19 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 3 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 22 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 38 201 -20 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 27 201 -20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 15 201 -39 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 16 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 31 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 4 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 14 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 17 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 1 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 13 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 10 201 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 32 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 16 201 -16 run function rlk:room/prop/p_grass
return 7
