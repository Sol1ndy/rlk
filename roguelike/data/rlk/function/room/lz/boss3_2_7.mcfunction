# 구역 건설 (boss3_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 5 run fill 17 200 -20 20 200 -19 minecraft:gravel
execute if score #zs room matches 5 run fill 10 200 -22 13 200 -20 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 7 200 -10 11 200 -7 minecraft:moss_block
execute if score #zs room matches 5 run fill 10 200 -18 11 200 -15 minecraft:gravel
execute if score #zs room matches 5 run fill 22 200 -12 24 200 -9 minecraft:moss_block
execute if score #zs room matches 5 run fill 23 200 -32 26 200 -29 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 13 200 -17 16 200 -14 minecraft:gravel
execute if score #zs room matches 5 run fill 0 201 -34 0 204 -29 minecraft:diorite
execute if score #zs room matches 5 run fill 0 205 -28 0 205 -27 minecraft:calcite
execute if score #zs room matches 5 run fill 0 207 -35 0 210 -31 minecraft:moss_block
execute if score #zs room matches 5 run fill 4 204 -40 4 204 -40 minecraft:prismarine
execute if score #zs room matches 5 run fill 6 205 -40 6 206 -40 minecraft:calcite
execute if score #zs room matches 5 run fill 13 204 -40 14 207 -40 minecraft:prismarine
execute if score #zs room matches 5 run fill 9 210 -40 14 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 12 209 -40 17 210 -40 minecraft:prismarine
execute if score #zs room matches 5 run fill 14 209 -40 15 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 208 -15 0 210 -14 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 202 -15 0 205 -11 minecraft:diorite
execute if score #zs room matches 5 run fill 0 210 -17 0 210 -13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 -5 0 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 207 -19 0 207 -18 minecraft:calcite
execute if score #zs room matches 5 run fill 2 210 -1 4 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 202 -1 8 204 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 14 209 -1 18 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 12 210 -1 17 210 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 12 209 -1 16 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 -29 39 210 -28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -32 39 210 -27 minecraft:calcite
execute if score #zs room matches 5 run fill 39 207 -39 39 208 -34 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 39 202 -37 39 205 -33 minecraft:diorite
execute if score #zs room matches 5 run fill 39 209 -23 39 210 -22 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -25 39 210 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 33 204 -40 36 204 -40 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 20 209 -40 20 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 25 209 -40 30 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 31 209 -40 32 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 -8 39 210 -3 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 203 -16 39 206 -15 minecraft:calcite
execute if score #zs room matches 5 run fill 39 210 -16 39 210 -13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 -14 39 210 -13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 26 206 -1 29 208 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 31 209 -1 33 210 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 30 209 -1 33 210 -1 minecraft:oak_leaves[persistent=true]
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
execute if score #zs room matches 5 run fill 4 199 -39 12 199 -37 minecraft:clay
execute if score #zs room matches 5 run fill 4 200 -39 12 200 -37 minecraft:water
execute if score #zs room matches 5 run fill 23 199 -39 24 199 -39 minecraft:clay
execute if score #zs room matches 5 run fill 23 200 -39 24 200 -39 minecraft:water
execute if score #zs room matches 5 run fill 5 199 -36 11 199 -36 minecraft:clay
execute if score #zs room matches 5 run fill 5 200 -36 11 200 -36 minecraft:water
execute if score #zs room matches 5 run fill 22 199 -36 23 199 -30 minecraft:clay
execute if score #zs room matches 5 run fill 22 200 -36 23 200 -30 minecraft:water
execute if score #zs room matches 5 run fill 20 199 -33 21 199 -30 minecraft:clay
execute if score #zs room matches 5 run fill 20 200 -33 21 200 -30 minecraft:water
execute if score #zs room matches 5 run fill 3 199 -28 5 199 -26 minecraft:clay
execute if score #zs room matches 5 run fill 3 200 -28 5 200 -26 minecraft:water
execute if score #zs room matches 5 run fill 9 199 -26 10 199 -24 minecraft:clay
execute if score #zs room matches 5 run fill 9 200 -26 10 200 -24 minecraft:water
execute if score #zs room matches 5 run fill 1 199 -25 2 199 -23 minecraft:clay
execute if score #zs room matches 5 run fill 1 200 -25 2 200 -23 minecraft:water
execute if score #zs room matches 5 run fill 5 199 -25 8 199 -24 minecraft:clay
execute if score #zs room matches 5 run fill 5 200 -25 8 200 -24 minecraft:water
execute if score #zs room matches 5 run fill 6 199 -23 8 199 -23 minecraft:clay
execute if score #zs room matches 5 run fill 6 200 -23 8 200 -23 minecraft:water
execute if score #zs room matches 5 run fill 5 199 -20 10 199 -18 minecraft:clay
execute if score #zs room matches 5 run fill 5 200 -20 10 200 -18 minecraft:water
execute if score #zs room matches 5 run fill 6 199 -17 10 199 -17 minecraft:clay
execute if score #zs room matches 5 run fill 6 200 -17 10 200 -17 minecraft:water
execute if score #zs room matches 5 run fill 9 199 -11 11 199 -9 minecraft:clay
execute if score #zs room matches 5 run fill 9 200 -11 11 200 -9 minecraft:water
execute if score #zs room matches 5 run fill 10 199 -8 12 199 -7 minecraft:clay
execute if score #zs room matches 5 run fill 10 200 -8 12 200 -7 minecraft:water
execute if score #zs room matches 5 run fill 20 199 -8 25 199 -7 minecraft:clay
execute if score #zs room matches 5 run fill 20 200 -8 25 200 -7 minecraft:water
execute if score #zs room matches 5 run fill 26 199 -7 28 199 -6 minecraft:clay
execute if score #zs room matches 5 run fill 26 200 -7 28 200 -6 minecraft:water
execute if score #zs room matches 5 run fill 34 199 -7 38 199 -6 minecraft:clay
execute if score #zs room matches 5 run fill 34 200 -7 38 200 -6 minecraft:water
execute if score #zs room matches 5 run fill 11 199 -6 13 199 -5 minecraft:clay
execute if score #zs room matches 5 run fill 11 200 -6 13 200 -5 minecraft:water
execute if score #zs room matches 5 run fill 29 199 -6 33 199 -5 minecraft:clay
execute if score #zs room matches 5 run fill 29 200 -6 33 200 -5 minecraft:water
execute if score #zs room matches 5 run fill 10 199 -2 12 199 -2 minecraft:clay
execute if score #zs room matches 5 run fill 10 200 -2 12 200 -2 minecraft:water
execute if score #zs room matches 5 run fill 22 200 -38 23 200 -37 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 3 200 -25 4 200 -23 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 11 200 -4 13 200 -3 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 3 200 -39 3 200 -36 minecraft:sand
execute if score #zs room matches 5 run fill 13 200 -39 13 200 -36 minecraft:sand
execute if score #zs room matches 5 run fill 4 200 -36 4 200 -35 minecraft:sand
execute if score #zs room matches 5 run fill 12 200 -36 12 200 -35 minecraft:sand
execute if score #zs room matches 5 run fill 5 200 -35 11 200 -35 minecraft:sand
execute if score #zs room matches 5 run fill 19 200 -34 21 200 -34 minecraft:sand
execute if score #zs room matches 5 run fill 19 200 -33 19 200 -30 minecraft:sand
execute if score #zs room matches 5 run fill 24 200 -33 24 200 -30 minecraft:sand
execute if score #zs room matches 5 run fill 2 200 -29 5 200 -29 minecraft:sand
execute if score #zs room matches 5 run fill 2 200 -28 2 200 -26 minecraft:sand
execute if score #zs room matches 5 run fill 6 200 -27 6 200 -26 minecraft:sand
execute if score #zs room matches 5 run fill 4 200 -21 10 200 -21 minecraft:sand
execute if score #zs room matches 5 run fill 4 200 -20 4 200 -17 minecraft:sand
execute if score #zs room matches 5 run fill 5 200 -17 5 200 -17 minecraft:sand
execute if score #zs room matches 5 run fill 6 200 -16 10 200 -16 minecraft:sand
execute if score #zs room matches 5 run setblock 1 200 -24 minecraft:seagrass
execute if score #zs room matches 5 run setblock 4 200 -38 minecraft:seagrass
execute if score #zs room matches 5 run setblock 4 200 -27 minecraft:seagrass
execute if score #zs room matches 5 run setblock 5 200 -18 minecraft:seagrass
execute if score #zs room matches 5 run setblock 6 200 -38 minecraft:seagrass
execute if score #zs room matches 5 run setblock 7 200 -38 minecraft:seagrass
execute if score #zs room matches 5 run setblock 7 200 -17 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 8 200 -38 minecraft:seagrass
execute if score #zs room matches 5 run setblock 8 200 -23 minecraft:seagrass
execute if score #zs room matches 5 run setblock 9 200 -24 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 9 200 -20 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 9 200 -18 minecraft:seagrass
execute if score #zs room matches 5 run setblock 9 200 -9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 10 200 -20 minecraft:seagrass
execute if score #zs room matches 5 run setblock 10 200 -18 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 11 200 -38 minecraft:seagrass
execute if score #zs room matches 5 run setblock 22 200 -36 minecraft:seagrass
execute if score #zs room matches 5 run setblock 22 200 -31 minecraft:seagrass
execute if score #zs room matches 5 run setblock 22 200 -8 minecraft:seagrass
execute if score #zs room matches 5 run setblock 23 200 -8 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 25 200 -7 minecraft:seagrass
execute if score #zs room matches 5 run setblock 27 200 -6 minecraft:seagrass
execute if score #zs room matches 5 run setblock 32 200 -5 minecraft:seagrass
execute if score #zs room matches 5 run setblock 34 200 -7 minecraft:seagrass
execute if score #zs room matches 5 run setblock 37 200 -6 minecraft:seagrass
execute if score #zs room matches 5 run setblock 38 200 -7 minecraft:seagrass
execute if score #zs room matches 6 positioned 29 201 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 35 201 -19 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 33 201 -14 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 10 201 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 27 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 17 201 -33 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 27 201 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 19 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 13 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 6 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 14 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 37 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 27 201 -9 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 36 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 2 201 -30 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 23 201 -20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 16 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 23 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 21 201 -38 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 16 201 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 32 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 38 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 12 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 32 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 12 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 35 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 37 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 24 201 -14 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 21 201 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 19 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 4 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 13 201 -31 run function rlk:room/prop/fo_flower
return 7
