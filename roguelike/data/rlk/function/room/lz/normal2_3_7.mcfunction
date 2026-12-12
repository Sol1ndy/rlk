# 구역 건설 (normal2_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 20 39 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 21 39 208 38 minecraft:air
execute if score #zs room matches 3 run fill 20 209 21 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 21 58 208 38 minecraft:air
execute if score #zs room matches 4 run fill 40 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 23 200 34 24 200 37 minecraft:calcite
execute if score #zs room matches 4 run fill 30 200 29 33 200 32 minecraft:gravel
execute if score #zs room matches 4 run fill 25 200 30 26 200 32 minecraft:gravel
execute if score #zs room matches 4 run fill 10 200 30 14 200 33 minecraft:gravel
execute if score #zs room matches 4 run fill 18 200 27 22 200 29 minecraft:calcite
execute if score #zs room matches 4 run fill 3 200 26 6 200 28 minecraft:calcite
execute if score #zs room matches 4 run fill 25 200 23 29 200 24 minecraft:gravel
execute if score #zs room matches 4 run fill 20 200 37 23 200 38 minecraft:gravel
execute if score #zs room matches 4 run fill 0 209 26 0 210 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 207 25 0 208 28 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 208 24 0 209 28 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 26 0 210 28 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 13 202 20 15 202 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 7 204 20 10 205 20 minecraft:calcite
execute if score #zs room matches 4 run fill 14 209 20 18 210 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 15 208 20 19 210 20 minecraft:calcite
execute if score #zs room matches 4 run fill 8 209 39 9 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 7 209 39 9 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 207 39 1 207 39 minecraft:diorite
execute if score #zs room matches 4 run fill 1 204 39 1 206 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 38 210 20 39 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 29 209 20 33 210 20 minecraft:prismarine
execute if score #zs room matches 4 run fill 38 201 20 38 202 20 minecraft:prismarine
execute if score #zs room matches 4 run fill 20 205 20 23 207 20 minecraft:prismarine
execute if score #zs room matches 4 run fill 34 209 39 38 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 31 202 39 33 204 39 minecraft:calcite
execute if score #zs room matches 4 run fill 31 205 39 36 208 39 minecraft:diorite
execute if score #zs room matches 4 run fill 26 210 39 31 210 39 minecraft:calcite
execute if score #zs room matches 4 run fill 34 203 39 37 203 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 23 205 39 25 208 39 minecraft:calcite
execute if score #zs room matches 4 run fill 59 210 33 59 210 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 20 59 210 25 minecraft:prismarine
execute if score #zs room matches 4 run fill 59 205 31 59 208 31 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 59 209 37 59 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 201 23 59 201 27 minecraft:diorite
execute if score #zs room matches 4 run fill 59 209 27 59 210 27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 41 207 20 44 209 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 52 210 20 55 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 42 208 20 44 210 20 minecraft:diorite
execute if score #zs room matches 4 run fill 47 203 20 49 206 20 minecraft:calcite
execute if score #zs room matches 4 run fill 45 209 39 49 210 39 minecraft:diorite
execute if score #zs room matches 4 run fill 44 210 39 45 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 57 202 39 57 203 39 minecraft:diorite
execute if score #zs room matches 4 run fill 43 204 39 47 206 39 minecraft:calcite
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 4 run fill 20 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 21 39 210 38 minecraft:air
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 21 58 210 38 minecraft:air
execute if score #zs room matches 4 run fill 16 201 21 16 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 21 22 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 21 39 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 22 39 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 23 35 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 24 21 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 24 34 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 20 201 25 20 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 25 33 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 26 15 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 26 19 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 26 35 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 27 53 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 29 45 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 30 36 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 31 39 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 32 44 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 33 43 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 28 51 201 28 minecraft:calcite
execute if score #zs room matches 4 run fill 51 202 28 51 202 28 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 28 53 201 28 minecraft:calcite
execute if score #zs room matches 4 run fill 53 202 28 53 202 28 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 21 20 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 21 20 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 22 38 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill 37 202 22 38 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 23 36 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 36 202 23 36 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 24 35 201 25 minecraft:dirt
execute if score #zs room matches 4 run fill 35 202 24 35 202 25 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 24 38 201 30 minecraft:dirt
execute if score #zs room matches 4 run fill 38 202 24 38 202 30 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 25 19 201 25 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 25 19 202 25 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 26 36 201 29 minecraft:dirt
execute if score #zs room matches 4 run fill 36 202 26 36 202 29 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 28 52 201 28 minecraft:dirt
execute if score #zs room matches 4 run fill 52 202 28 52 202 28 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 29 37 201 30 minecraft:dirt
execute if score #zs room matches 4 run fill 37 202 29 37 202 30 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 29 39 201 30 minecraft:dirt
execute if score #zs room matches 4 run fill 39 202 29 39 202 30 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 29 53 202 33 minecraft:calcite
execute if score #zs room matches 4 run fill 51 203 29 53 203 33 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 30 50 202 33 minecraft:calcite
execute if score #zs room matches 4 run fill 50 203 30 50 203 33 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 30 54 202 31 minecraft:calcite
execute if score #zs room matches 4 run fill 54 203 30 54 203 31 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 29 50 202 29 minecraft:diorite
execute if score #zs room matches 4 run fill 50 203 29 50 203 29 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 29 54 202 29 minecraft:diorite
execute if score #zs room matches 4 run fill 54 203 29 54 203 29 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 32 54 202 34 minecraft:diorite
execute if score #zs room matches 4 run fill 54 203 32 54 203 34 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 34 53 202 34 minecraft:diorite
execute if score #zs room matches 4 run fill 50 203 34 53 203 34 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 24 37 202 28 minecraft:dirt
execute if score #zs room matches 4 run fill 37 203 24 37 203 28 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 25 36 202 25 minecraft:dirt
execute if score #zs room matches 4 run fill 36 203 25 36 203 25 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 34 2 205 36 minecraft:calcite
execute if score #zs room matches 4 run fill 1 206 34 2 206 36 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 31 2 205 33 minecraft:diorite
execute if score #zs room matches 4 run fill 1 206 31 2 206 33 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 21 35 206 22 minecraft:calcite
execute if score #zs room matches 4 run fill 31 207 21 35 207 22 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 23 53 206 24 minecraft:calcite
execute if score #zs room matches 4 run fill 52 207 23 53 207 24 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 24 51 206 25 minecraft:calcite
execute if score #zs room matches 4 run fill 51 207 24 51 207 25 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 25 52 206 25 minecraft:calcite
execute if score #zs room matches 4 run fill 52 207 25 52 207 25 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 21 36 206 22 minecraft:diorite
execute if score #zs room matches 4 run fill 36 207 21 36 207 22 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 24 23 207 25 minecraft:calcite
execute if score #zs room matches 4 run fill 22 208 24 23 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 29 23 207 31 minecraft:calcite
execute if score #zs room matches 4 run fill 23 208 29 23 208 31 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 30 22 207 30 minecraft:calcite
execute if score #zs room matches 4 run fill 22 208 30 22 208 30 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 30 24 207 30 minecraft:calcite
execute if score #zs room matches 4 run fill 24 208 30 24 208 30 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 32 7 207 33 minecraft:diorite
execute if score #zs room matches 4 run fill 6 208 32 7 208 33 minecraft:podzol
execute if score #zs room matches 4 run fill 13 199 27 19 199 33 minecraft:clay
execute if score #zs room matches 4 run fill 13 200 27 19 200 33 minecraft:water
execute if score #zs room matches 4 run fill 12 199 29 12 199 33 minecraft:clay
execute if score #zs room matches 4 run fill 12 200 29 12 200 33 minecraft:water
execute if score #zs room matches 4 run fill 48 199 29 49 199 35 minecraft:clay
execute if score #zs room matches 4 run fill 48 200 29 49 200 35 minecraft:water
execute if score #zs room matches 4 run fill 11 199 30 11 199 32 minecraft:clay
execute if score #zs room matches 4 run fill 11 200 30 11 200 32 minecraft:water
execute if score #zs room matches 4 run fill 35 199 31 36 199 34 minecraft:clay
execute if score #zs room matches 4 run fill 35 200 31 36 200 34 minecraft:water
execute if score #zs room matches 4 run fill 47 199 31 47 199 33 minecraft:clay
execute if score #zs room matches 4 run fill 47 200 31 47 200 33 minecraft:water
execute if score #zs room matches 4 run fill 37 199 32 37 199 34 minecraft:clay
execute if score #zs room matches 4 run fill 37 200 32 37 200 34 minecraft:water
execute if score #zs room matches 4 run fill 20 199 33 20 199 35 minecraft:clay
execute if score #zs room matches 4 run fill 20 200 33 20 200 35 minecraft:water
execute if score #zs room matches 4 run fill 25 199 33 25 199 36 minecraft:clay
execute if score #zs room matches 4 run fill 25 200 33 25 200 36 minecraft:water
execute if score #zs room matches 4 run fill 38 199 33 38 199 34 minecraft:clay
execute if score #zs room matches 4 run fill 38 200 33 38 200 34 minecraft:water
execute if score #zs room matches 4 run fill 16 199 34 17 199 35 minecraft:clay
execute if score #zs room matches 4 run fill 16 200 34 17 200 35 minecraft:water
execute if score #zs room matches 4 run fill 26 199 35 27 199 36 minecraft:clay
execute if score #zs room matches 4 run fill 26 200 35 27 200 36 minecraft:water
execute if score #zs room matches 4 run fill 15 199 36 16 199 38 minecraft:clay
execute if score #zs room matches 4 run fill 15 200 36 16 200 38 minecraft:water
execute if score #zs room matches 4 run fill 22 200 33 24 200 35 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 21 200 34 21 200 36 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 12 200 26 12 200 28 minecraft:sand
execute if score #zs room matches 4 run fill 20 200 27 20 200 32 minecraft:sand
execute if score #zs room matches 4 run fill 49 200 28 50 200 28 minecraft:sand
execute if score #zs room matches 4 run fill 10 200 29 10 200 30 minecraft:sand
execute if score #zs room matches 4 run fill 47 200 29 47 200 30 minecraft:sand
execute if score #zs room matches 4 run fill 46 200 31 46 200 33 minecraft:sand
execute if score #zs room matches 4 run fill 10 200 33 10 200 33 minecraft:sand
execute if score #zs room matches 4 run fill 11 200 34 15 200 34 minecraft:sand
execute if score #zs room matches 4 run fill 18 200 34 19 200 34 minecraft:sand
execute if score #zs room matches 4 run fill 39 200 34 39 200 35 minecraft:sand
execute if score #zs room matches 4 run fill 47 200 34 47 200 34 minecraft:sand
execute if score #zs room matches 4 run fill 28 200 35 28 200 36 minecraft:sand
execute if score #zs room matches 4 run fill 34 200 35 38 200 35 minecraft:sand
execute if score #zs room matches 4 run fill 50 200 35 50 200 36 minecraft:sand
execute if score #zs room matches 4 run fill 49 200 36 49 200 36 minecraft:sand
execute if score #zs room matches 4 run fill 25 200 37 27 200 37 minecraft:sand
execute if score #zs room matches 4 run setblock 12 200 33 minecraft:seagrass
execute if score #zs room matches 4 run setblock 13 200 30 minecraft:seagrass
execute if score #zs room matches 4 run setblock 14 200 31 minecraft:seagrass
execute if score #zs room matches 4 run setblock 15 200 37 minecraft:seagrass
execute if score #zs room matches 4 run setblock 15 200 38 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 16 200 27 minecraft:seagrass
execute if score #zs room matches 4 run setblock 16 200 28 minecraft:seagrass
execute if score #zs room matches 4 run setblock 16 200 30 minecraft:seagrass
execute if score #zs room matches 4 run setblock 17 200 30 minecraft:seagrass
execute if score #zs room matches 4 run setblock 18 200 31 minecraft:seagrass
execute if score #zs room matches 4 run setblock 19 200 28 minecraft:seagrass
execute if score #zs room matches 4 run setblock 19 200 31 minecraft:seagrass
execute if score #zs room matches 4 run setblock 19 200 32 minecraft:seagrass
execute if score #zs room matches 4 run setblock 20 200 34 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 36 200 32 minecraft:seagrass
execute if score #zs room matches 4 run setblock 36 200 33 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 37 200 32 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 37 200 33 minecraft:seagrass
execute if score #zs room matches 4 run setblock 47 200 33 minecraft:seagrass
execute if score #zs room matches 4 run setblock 49 200 32 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 49 200 35 minecraft:seagrass
execute if score #zs room matches 5 positioned 40 201 36 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned 45 201 28 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned 31 201 36 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 26 201 24 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 39 202 24 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 6 positioned 7 201 36 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 6 positioned 54 201 28 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 56 201 23 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned 5 201 28 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned 46 201 38 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 6 positioned 43 201 34 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned 8 201 32 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 50 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 20 203 23 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 51 204 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 17 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 45 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 51 201 35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 53 204 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 2 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 39 202 24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 26 201 34 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 33 201 29 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 29 201 26 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 42 201 24 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 48 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 37 201 36 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 57 201 27 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 54 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 56 201 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 10 201 31 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 33 201 27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 34 201 33 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 run setblock 1 207 31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 1 207 32 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 1 207 33 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 1 207 34 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 2 207 31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 2 207 33 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 2 207 35 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 2 207 36 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 6 209 32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 6 209 33 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 22 209 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 22 209 25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 22 209 30 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 23 209 31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 24 209 30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 31 208 22 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 32 208 21 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 32 208 22 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 33 208 22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 34 208 21 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 35 208 21 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 35 208 22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 36 208 22 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 52 208 23 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 52 208 25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned 7 201 27 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 7 positioned 45 201 25 run function rlk:room/prop/fo_tree
execute if score #zs room matches 7 positioned 6 201 27 run function rlk:room/prop/p_grass
return 7
