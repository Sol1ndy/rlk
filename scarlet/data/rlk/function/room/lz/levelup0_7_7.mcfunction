# 구역 건설 (levelup0_7, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 18 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 59 19 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 40 19 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 40 19 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 40 38 209 40 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 41 38 208 58 minecraft:air
execute if score #zs room matches 3 run fill 20 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 23 200 55 25 200 57 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 17 200 37 18 200 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 18 200 50 22 200 53 minecraft:calcite
execute if score #zs room matches 4 run fill 15 200 50 16 200 51 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 5 200 48 7 200 50 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 27 200 55 29 200 58 minecraft:gravel
execute if score #zs room matches 4 run fill 0 204 20 0 205 21 minecraft:diorite
execute if score #zs room matches 4 run fill 0 202 37 0 202 39 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 0 203 34 0 205 37 minecraft:calcite
execute if score #zs room matches 4 run fill 19 210 24 19 210 24 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 33 19 210 33 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 31 19 210 33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 1 209 20 2 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 8 209 20 13 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 3 201 20 4 202 20 minecraft:diorite
execute if score #zs room matches 4 run fill 0 210 20 0 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 205 45 0 208 48 minecraft:calcite
execute if score #zs room matches 4 run fill 0 209 42 0 210 42 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 208 55 0 209 55 minecraft:diorite
execute if score #zs room matches 4 run fill 0 210 45 0 210 49 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 14 209 59 17 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 14 205 59 14 206 59 minecraft:diorite
execute if score #zs room matches 4 run fill 12 210 59 16 210 59 minecraft:prismarine
execute if score #zs room matches 4 run fill 12 206 59 16 206 59 minecraft:calcite
execute if score #zs room matches 4 run fill 5 209 59 6 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 203 49 39 204 54 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 209 46 39 210 47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 204 40 39 204 40 minecraft:diorite
execute if score #zs room matches 4 run fill 39 209 40 39 210 45 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 35 210 40 36 210 40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 40 21 210 40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 24 201 40 28 202 40 minecraft:calcite
execute if score #zs room matches 4 run fill 28 209 40 30 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 209 59 24 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 27 209 59 27 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 34 210 59 38 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 21 18 210 39 minecraft:air
execute if score #zs room matches 4 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 59 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 40 19 210 58 minecraft:air
execute if score #zs room matches 4 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 41 38 210 58 minecraft:air
execute if score #zs room matches 4 run fill 13 201 21 14 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 23 18 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 36 12 201 36 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 37 8 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 37 13 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 38 13 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 39 7 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 40 18 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 41 8 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 41 12 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 41 19 201 47 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 41 34 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 42 11 201 42 minecraft:podzol
execute if score #zs room matches 4 run fill 20 201 42 20 201 46 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 42 34 201 42 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 43 26 201 47 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 43 34 201 47 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 44 13 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 44 25 201 44 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 44 35 201 44 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 46 18 201 46 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 46 27 201 48 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 46 33 201 48 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 47 18 201 48 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 47 28 201 48 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 47 32 201 47 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 48 29 201 48 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 49 30 201 49 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 50 2 201 51 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 52 2 201 53 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 54 5 201 54 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 55 6 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 58 4 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 21 18 201 22 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 21 18 202 22 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 37 11 201 41 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 37 11 202 41 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 38 12 201 40 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 38 12 202 40 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 39 8 201 40 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 39 8 202 40 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 41 31 201 46 minecraft:dirt
execute if score #zs room matches 4 run fill 29 202 41 31 202 46 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 42 32 201 46 minecraft:dirt
execute if score #zs room matches 4 run fill 32 202 42 32 202 46 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 43 28 201 45 minecraft:dirt
execute if score #zs room matches 4 run fill 27 202 43 28 202 45 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 43 33 201 45 minecraft:dirt
execute if score #zs room matches 4 run fill 33 202 43 33 202 45 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 46 28 201 46 minecraft:dirt
execute if score #zs room matches 4 run fill 28 202 46 28 202 46 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 47 30 201 47 minecraft:dirt
execute if score #zs room matches 4 run fill 29 202 47 30 202 47 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 52 1 201 58 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 52 1 202 58 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 54 2 201 58 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 54 2 202 58 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 55 4 201 57 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 55 4 202 57 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 58 3 201 58 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 58 3 202 58 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 23 5 205 25 minecraft:calcite
execute if score #zs room matches 4 run fill 5 206 23 5 206 25 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 24 4 205 24 minecraft:calcite
execute if score #zs room matches 4 run fill 4 206 24 4 206 24 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 24 6 205 24 minecraft:diorite
execute if score #zs room matches 4 run fill 6 206 24 6 206 24 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 21 1 206 21 minecraft:calcite
execute if score #zs room matches 4 run fill 1 207 21 1 207 21 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 26 1 206 26 minecraft:calcite
execute if score #zs room matches 4 run fill 1 207 26 1 207 26 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 42 8 206 43 minecraft:calcite
execute if score #zs room matches 4 run fill 7 207 42 8 207 43 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 22 1 206 25 minecraft:diorite
execute if score #zs room matches 4 run fill 1 207 22 1 207 25 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 41 28 207 41 minecraft:calcite
execute if score #zs room matches 4 run fill 25 208 41 28 208 41 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 42 13 207 43 minecraft:calcite
execute if score #zs room matches 4 run fill 12 208 42 13 208 43 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 42 28 207 42 minecraft:calcite
execute if score #zs room matches 4 run fill 27 208 42 28 208 42 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 47 31 207 47 minecraft:calcite
execute if score #zs room matches 4 run fill 31 208 47 31 208 47 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 42 26 207 42 minecraft:diorite
execute if score #zs room matches 4 run fill 25 208 42 26 208 42 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 48 32 207 48 minecraft:diorite
execute if score #zs room matches 4 run fill 30 208 48 32 208 48 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 49 31 207 49 minecraft:diorite
execute if score #zs room matches 4 run fill 31 208 49 31 208 49 minecraft:podzol
execute if score #zs room matches 4 run fill 9 199 21 11 199 21 minecraft:clay
execute if score #zs room matches 4 run fill 9 200 21 11 200 21 minecraft:water
execute if score #zs room matches 4 run fill 10 199 24 12 199 24 minecraft:clay
execute if score #zs room matches 4 run fill 10 200 24 12 200 24 minecraft:water
execute if score #zs room matches 4 run fill 9 199 25 11 199 31 minecraft:clay
execute if score #zs room matches 4 run fill 9 200 25 11 200 31 minecraft:water
execute if score #zs room matches 4 run fill 8 199 32 10 199 35 minecraft:clay
execute if score #zs room matches 4 run fill 8 200 32 10 200 35 minecraft:water
execute if score #zs room matches 4 run fill 15 199 36 18 199 38 minecraft:clay
execute if score #zs room matches 4 run fill 15 200 36 18 200 38 minecraft:water
execute if score #zs room matches 4 run fill 16 199 39 18 199 39 minecraft:clay
execute if score #zs room matches 4 run fill 16 200 39 18 200 39 minecraft:water
execute if score #zs room matches 4 run fill 21 199 53 35 199 58 minecraft:clay
execute if score #zs room matches 4 run fill 21 200 53 35 200 58 minecraft:water
execute if score #zs room matches 4 run fill 15 199 54 15 199 55 minecraft:clay
execute if score #zs room matches 4 run fill 15 200 54 15 200 55 minecraft:water
execute if score #zs room matches 4 run fill 20 199 54 20 199 58 minecraft:clay
execute if score #zs room matches 4 run fill 20 200 54 20 200 58 minecraft:water
execute if score #zs room matches 4 run fill 36 199 54 36 199 58 minecraft:clay
execute if score #zs room matches 4 run fill 36 200 54 36 200 58 minecraft:water
execute if score #zs room matches 4 run fill 7 199 55 12 199 56 minecraft:clay
execute if score #zs room matches 4 run fill 7 200 55 12 200 56 minecraft:water
execute if score #zs room matches 4 run fill 16 199 55 19 199 56 minecraft:clay
execute if score #zs room matches 4 run fill 16 200 55 19 200 56 minecraft:water
execute if score #zs room matches 4 run fill 9 200 22 11 200 23 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 13 200 55 14 200 56 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 14 200 36 14 200 39 minecraft:sand
execute if score #zs room matches 4 run fill 15 200 39 15 200 39 minecraft:sand
execute if score #zs room matches 4 run fill 19 200 40 19 200 40 minecraft:sand
execute if score #zs room matches 4 run fill 20 200 52 36 200 52 minecraft:sand
execute if score #zs room matches 4 run fill 19 200 53 20 200 53 minecraft:sand
execute if score #zs room matches 4 run fill 36 200 53 37 200 53 minecraft:sand
execute if score #zs room matches 4 run fill 19 200 54 19 200 54 minecraft:sand
execute if score #zs room matches 4 run fill 37 200 54 37 200 58 minecraft:sand
execute if score #zs room matches 4 run fill 19 200 57 19 200 58 minecraft:sand
execute if score #zs room matches 4 run setblock 7 200 55 minecraft:seagrass
execute if score #zs room matches 4 run setblock 7 200 56 minecraft:seagrass
execute if score #zs room matches 4 run setblock 8 200 55 minecraft:seagrass
execute if score #zs room matches 4 run setblock 9 200 25 minecraft:seagrass
execute if score #zs room matches 4 run setblock 9 200 27 minecraft:seagrass
execute if score #zs room matches 4 run setblock 9 200 30 minecraft:seagrass
execute if score #zs room matches 4 run setblock 10 200 21 minecraft:seagrass
execute if score #zs room matches 4 run setblock 10 200 25 minecraft:seagrass
execute if score #zs room matches 4 run setblock 10 200 28 minecraft:seagrass
execute if score #zs room matches 4 run setblock 16 200 39 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 16 200 56 minecraft:seagrass
execute if score #zs room matches 4 run setblock 22 200 53 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 25 200 55 minecraft:seagrass
execute if score #zs room matches 4 run setblock 25 200 57 minecraft:seagrass
execute if score #zs room matches 4 run setblock 27 200 55 minecraft:seagrass
execute if score #zs room matches 4 run setblock 28 200 57 minecraft:seagrass
execute if score #zs room matches 4 run setblock 29 200 53 minecraft:seagrass
execute if score #zs room matches 4 run setblock 29 200 54 minecraft:seagrass
execute if score #zs room matches 4 run setblock 29 200 55 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 30 200 55 minecraft:seagrass
execute if score #zs room matches 4 run setblock 30 200 56 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 31 200 54 minecraft:seagrass
execute if score #zs room matches 4 run setblock 31 200 58 minecraft:seagrass
execute if score #zs room matches 4 run setblock 32 200 58 minecraft:seagrass
execute if score #zs room matches 4 run setblock 33 200 53 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 33 200 54 minecraft:seagrass
execute if score #zs room matches 4 run setblock 33 200 56 minecraft:seagrass
execute if score #zs room matches 4 run setblock 36 200 57 minecraft:seagrass
execute if score #zs room matches 5 positioned 31 203 44 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 5 positioned 38 201 49 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned 36 201 50 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 5 positioned 4 201 30 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 5 positioned 4 201 36 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 5 positioned 35 201 41 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 8 201 46 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 20 201 51 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 11 201 51 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 5 201 46 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 15 201 33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 37 201 52 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 37 201 41 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 28 201 52 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 23 201 52 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 1 201 34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 3 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 10 202 36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 18 201 35 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 7 201 26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 23 201 48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 10 201 46 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 4 201 44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 7 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 34 201 51 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 9 203 39 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 35 201 45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 38 201 49 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 2 203 55 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 20 201 51 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 30 201 51 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 9 201 58 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 10 203 37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 18 201 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 run setblock 1 208 21 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 1 208 22 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 1 208 23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 1 208 24 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 1 208 26 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 4 207 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 5 207 25 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 6 207 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 7 208 43 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 8 208 42 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 12 209 42 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 13 209 43 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 25 209 41 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 27 209 42 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 28 209 41 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 28 209 42 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 31 209 47 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 31 209 49 minecraft:birch_leaves[persistent=true] keep
return 6
