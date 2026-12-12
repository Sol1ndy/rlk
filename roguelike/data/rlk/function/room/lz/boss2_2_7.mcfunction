# 구역 건설 (boss2_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 20 39 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 20 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 1 58 208 19 minecraft:air
execute if score #zs room matches 3 run fill 40 209 1 58 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 20 58 208 38 minecraft:air
execute if score #zs room matches 5 run fill 40 209 20 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 55 200 32 56 200 34 minecraft:moss_block
execute if score #zs room matches 5 run fill 37 200 27 41 200 30 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 32 200 14 34 200 17 minecraft:moss_block
execute if score #zs room matches 5 run fill 35 200 37 36 200 38 minecraft:calcite
execute if score #zs room matches 5 run fill 30 200 8 34 200 10 minecraft:gravel
execute if score #zs room matches 5 run fill 36 200 28 37 200 31 minecraft:calcite
execute if score #zs room matches 5 run fill 29 200 13 32 200 16 minecraft:moss_block
execute if score #zs room matches 5 run fill 40 200 33 41 200 34 minecraft:calcite
execute if score #zs room matches 5 run fill 20 210 12 20 210 12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 205 16 20 207 19 minecraft:prismarine
execute if score #zs room matches 5 run fill 20 209 15 20 210 17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 14 20 202 17 minecraft:diorite
execute if score #zs room matches 5 run fill 20 205 9 20 208 14 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 32 205 0 36 208 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 21 210 0 25 210 0 minecraft:prismarine
execute if score #zs room matches 5 run fill 24 202 0 25 202 0 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 36 204 0 39 206 0 minecraft:calcite
execute if score #zs room matches 5 run fill 22 209 0 22 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 28 209 0 29 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 201 30 20 203 31 minecraft:diorite
execute if score #zs room matches 5 run fill 20 201 27 20 203 30 minecraft:prismarine
execute if score #zs room matches 5 run fill 20 209 29 20 210 30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 208 21 20 209 24 minecraft:diorite
execute if score #zs room matches 5 run fill 20 209 28 20 209 30 minecraft:prismarine
execute if score #zs room matches 5 run fill 38 210 39 39 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 35 210 39 39 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 29 209 39 30 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 15 59 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 204 14 59 207 15 minecraft:calcite
execute if score #zs room matches 5 run fill 59 210 7 59 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 208 10 59 209 11 minecraft:calcite
execute if score #zs room matches 5 run fill 41 210 0 44 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 43 210 0 46 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 45 208 0 49 210 0 minecraft:diorite
execute if score #zs room matches 5 run fill 51 201 0 53 201 0 minecraft:prismarine
execute if score #zs room matches 5 run fill 59 210 36 59 210 37 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 21 59 210 21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 34 59 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 46 210 39 51 210 39 minecraft:calcite
execute if score #zs room matches 5 run fill 52 209 39 54 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 43 206 39 47 207 39 minecraft:prismarine
execute if score #zs room matches 5 run fill 55 209 39 57 210 39 minecraft:calcite
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 39 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 1 58 210 19 minecraft:air
execute if score #zs room matches 5 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 20 58 210 38 minecraft:air
execute if score #zs room matches 5 run fill 31 199 1 39 199 4 minecraft:clay
execute if score #zs room matches 5 run fill 31 200 1 39 200 4 minecraft:water
execute if score #zs room matches 5 run fill 28 199 3 30 199 4 minecraft:clay
execute if score #zs room matches 5 run fill 28 200 3 30 200 4 minecraft:water
execute if score #zs room matches 5 run fill 26 199 4 27 199 5 minecraft:clay
execute if score #zs room matches 5 run fill 26 200 4 27 200 5 minecraft:water
execute if score #zs room matches 5 run fill 32 199 5 38 199 5 minecraft:clay
execute if score #zs room matches 5 run fill 32 200 5 38 200 5 minecraft:water
execute if score #zs room matches 5 run fill 56 199 7 58 199 8 minecraft:clay
execute if score #zs room matches 5 run fill 56 200 7 58 200 8 minecraft:water
execute if score #zs room matches 5 run fill 52 199 8 55 199 9 minecraft:clay
execute if score #zs room matches 5 run fill 52 200 8 55 200 9 minecraft:water
execute if score #zs room matches 5 run fill 51 199 9 51 199 10 minecraft:clay
execute if score #zs room matches 5 run fill 51 200 9 51 200 10 minecraft:water
execute if score #zs room matches 5 run fill 50 199 10 50 199 11 minecraft:clay
execute if score #zs room matches 5 run fill 50 200 10 50 200 11 minecraft:water
execute if score #zs room matches 5 run fill 49 199 11 49 199 12 minecraft:clay
execute if score #zs room matches 5 run fill 49 200 11 49 200 12 minecraft:water
execute if score #zs room matches 5 run fill 56 199 11 58 199 19 minecraft:clay
execute if score #zs room matches 5 run fill 56 200 11 58 200 19 minecraft:water
execute if score #zs room matches 5 run fill 55 199 12 55 199 18 minecraft:clay
execute if score #zs room matches 5 run fill 55 200 12 55 200 18 minecraft:water
execute if score #zs room matches 5 run fill 25 199 20 30 199 23 minecraft:clay
execute if score #zs room matches 5 run fill 25 200 20 30 200 23 minecraft:water
execute if score #zs room matches 5 run fill 26 199 24 30 199 24 minecraft:clay
execute if score #zs room matches 5 run fill 26 200 24 30 200 24 minecraft:water
execute if score #zs room matches 5 run fill 49 199 24 50 199 26 minecraft:clay
execute if score #zs room matches 5 run fill 49 200 24 50 200 26 minecraft:water
execute if score #zs room matches 5 run fill 27 199 29 30 199 30 minecraft:clay
execute if score #zs room matches 5 run fill 27 200 29 30 200 30 minecraft:water
execute if score #zs room matches 5 run fill 26 199 30 26 199 31 minecraft:clay
execute if score #zs room matches 5 run fill 26 200 30 26 200 31 minecraft:water
execute if score #zs room matches 5 run fill 31 199 30 32 199 31 minecraft:clay
execute if score #zs room matches 5 run fill 31 200 30 32 200 31 minecraft:water
execute if score #zs room matches 5 run fill 25 199 31 25 199 32 minecraft:clay
execute if score #zs room matches 5 run fill 25 200 31 25 200 32 minecraft:water
execute if score #zs room matches 5 run fill 33 199 31 38 199 32 minecraft:clay
execute if score #zs room matches 5 run fill 33 200 31 38 200 32 minecraft:water
execute if score #zs room matches 5 run fill 24 199 32 24 199 33 minecraft:clay
execute if score #zs room matches 5 run fill 24 200 32 24 200 33 minecraft:water
execute if score #zs room matches 5 run fill 39 199 32 39 199 33 minecraft:clay
execute if score #zs room matches 5 run fill 39 200 32 39 200 33 minecraft:water
execute if score #zs room matches 5 run fill 21 199 33 23 199 34 minecraft:clay
execute if score #zs room matches 5 run fill 21 200 33 23 200 34 minecraft:water
execute if score #zs room matches 5 run fill 45 199 33 55 199 38 minecraft:clay
execute if score #zs room matches 5 run fill 45 200 33 55 200 38 minecraft:water
execute if score #zs room matches 5 run fill 44 199 34 44 199 38 minecraft:clay
execute if score #zs room matches 5 run fill 44 200 34 44 200 38 minecraft:water
execute if score #zs room matches 5 run fill 56 199 34 56 199 38 minecraft:clay
execute if score #zs room matches 5 run fill 56 200 34 56 200 38 minecraft:water
execute if score #zs room matches 5 run fill 30 200 1 30 200 2 minecraft:sand
execute if score #zs room matches 5 run fill 40 200 1 40 200 5 minecraft:sand
execute if score #zs room matches 5 run fill 30 200 5 31 200 5 minecraft:sand
execute if score #zs room matches 5 run fill 39 200 5 39 200 6 minecraft:sand
execute if score #zs room matches 5 run fill 31 200 6 38 200 6 minecraft:sand
execute if score #zs room matches 5 run fill 55 200 10 58 200 10 minecraft:sand
execute if score #zs room matches 5 run fill 54 200 11 55 200 11 minecraft:sand
execute if score #zs room matches 5 run fill 54 200 12 54 200 19 minecraft:sand
execute if score #zs room matches 5 run fill 24 200 19 30 200 19 minecraft:sand
execute if score #zs room matches 5 run fill 55 200 19 55 200 20 minecraft:sand
execute if score #zs room matches 5 run fill 24 200 20 24 200 24 minecraft:sand
execute if score #zs room matches 5 run fill 56 200 20 58 200 20 minecraft:sand
execute if score #zs room matches 5 run fill 49 200 23 51 200 23 minecraft:sand
execute if score #zs room matches 5 run fill 25 200 24 25 200 25 minecraft:sand
execute if score #zs room matches 5 run fill 51 200 24 51 200 27 minecraft:sand
execute if score #zs room matches 5 run fill 26 200 25 30 200 25 minecraft:sand
execute if score #zs room matches 5 run fill 50 200 27 50 200 27 minecraft:sand
execute if score #zs room matches 5 run fill 44 200 32 56 200 32 minecraft:sand
execute if score #zs room matches 5 run fill 43 200 33 44 200 33 minecraft:sand
execute if score #zs room matches 5 run fill 56 200 33 57 200 33 minecraft:sand
execute if score #zs room matches 5 run fill 43 200 34 43 200 38 minecraft:sand
execute if score #zs room matches 5 run fill 57 200 34 57 200 38 minecraft:sand
execute if score #zs room matches 5 run setblock 23 200 33 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 25 200 31 minecraft:seagrass
execute if score #zs room matches 5 run setblock 26 200 21 minecraft:seagrass
execute if score #zs room matches 5 run setblock 26 200 30 minecraft:seagrass
execute if score #zs room matches 5 run setblock 27 200 22 minecraft:seagrass
execute if score #zs room matches 5 run setblock 27 200 30 minecraft:seagrass
execute if score #zs room matches 5 run setblock 28 200 29 minecraft:seagrass
execute if score #zs room matches 5 run setblock 29 200 24 minecraft:seagrass
execute if score #zs room matches 5 run setblock 31 200 1 minecraft:seagrass
execute if score #zs room matches 5 run setblock 32 200 30 minecraft:seagrass
execute if score #zs room matches 5 run setblock 33 200 32 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 34 200 31 minecraft:seagrass
execute if score #zs room matches 5 run setblock 35 200 1 minecraft:seagrass
execute if score #zs room matches 5 run setblock 35 200 2 minecraft:seagrass
execute if score #zs room matches 5 run setblock 35 200 32 minecraft:seagrass
execute if score #zs room matches 5 run setblock 36 200 1 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 37 200 5 minecraft:seagrass
execute if score #zs room matches 5 run setblock 38 200 1 minecraft:seagrass
execute if score #zs room matches 5 run setblock 44 200 36 minecraft:seagrass
execute if score #zs room matches 5 run setblock 44 200 38 minecraft:seagrass
execute if score #zs room matches 5 run setblock 45 200 33 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 48 200 35 minecraft:seagrass
execute if score #zs room matches 5 run setblock 48 200 36 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 50 200 35 minecraft:seagrass
execute if score #zs room matches 5 run setblock 51 200 9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 52 200 35 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 52 200 36 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 52 200 38 minecraft:seagrass
execute if score #zs room matches 5 run setblock 53 200 34 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 54 200 33 minecraft:seagrass
execute if score #zs room matches 5 run setblock 55 200 17 minecraft:seagrass
execute if score #zs room matches 5 run setblock 55 200 33 minecraft:seagrass
execute if score #zs room matches 5 run setblock 56 200 11 minecraft:seagrass
execute if score #zs room matches 5 run setblock 56 200 15 minecraft:seagrass
execute if score #zs room matches 5 run setblock 56 200 34 minecraft:seagrass
execute if score #zs room matches 5 run setblock 58 200 7 minecraft:seagrass
execute if score #zs room matches 5 run setblock 58 200 11 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 58 200 17 minecraft:seagrass
execute if score #zs room matches 5 run setblock 58 200 19 minecraft:seagrass
execute if score #zs room matches 6 positioned 23 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 58 201 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 40 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 21 201 31 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 46 201 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 36 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 34 201 12 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 55 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 31 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 56 201 5 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 26 201 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 52 201 31 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 36 201 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 39 201 31 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 46 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 33 201 10 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 27 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 38 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 30 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 27 201 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 24 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 45 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 32 201 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 37 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 22 201 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 29 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 28 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 48 201 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 32 201 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 49 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 22 201 25 run function rlk:room/prop/fo_flower
return 7
