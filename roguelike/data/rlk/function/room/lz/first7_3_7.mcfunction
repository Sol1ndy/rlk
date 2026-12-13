# 구역 건설 (first7_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -19 58 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 41 209 -19 58 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 40 201 0 40 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 0 58 208 19 minecraft:air
execute if score #zs room matches 2 run fill 41 209 0 58 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 40 201 20 40 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 20 58 208 38 minecraft:air
execute if score #zs room matches 3 run fill 41 209 20 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 55 200 6 58 200 9 minecraft:moss_block
execute if score #zs room matches 4 run fill 45 200 7 47 200 8 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 46 200 10 49 200 13 minecraft:calcite
execute if score #zs room matches 4 run fill 50 200 15 52 200 17 minecraft:calcite
execute if score #zs room matches 4 run fill 45 200 7 47 200 9 minecraft:moss_block
execute if score #zs room matches 4 run fill 48 200 34 50 200 36 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 40 201 -6 40 202 -5 minecraft:prismarine
execute if score #zs room matches 4 run fill 40 209 -16 40 209 -15 minecraft:calcite
execute if score #zs room matches 4 run fill 40 204 -19 40 204 -17 minecraft:diorite
execute if score #zs room matches 4 run fill 40 205 -14 40 207 -14 minecraft:calcite
execute if score #zs room matches 4 run fill 40 206 -18 40 207 -13 minecraft:calcite
execute if score #zs room matches 4 run fill 40 208 -7 40 210 -3 minecraft:diorite
execute if score #zs room matches 4 run fill 59 210 -9 59 210 -5 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 -7 59 210 -5 minecraft:calcite
execute if score #zs room matches 4 run fill 59 204 -18 59 205 -18 minecraft:prismarine
execute if score #zs room matches 4 run fill 59 204 -5 59 206 -4 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 210 -19 59 210 -19 minecraft:moss_block
execute if score #zs room matches 4 run fill 48 203 -20 50 206 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 48 210 -20 49 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 42 210 -20 45 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 209 5 40 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 209 8 40 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 201 13 40 203 14 minecraft:calcite
execute if score #zs room matches 4 run fill 40 209 17 40 210 18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 210 10 40 210 15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 207 10 59 209 12 minecraft:calcite
execute if score #zs room matches 4 run fill 59 210 5 59 210 7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 205 12 59 206 17 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 207 5 59 210 5 minecraft:calcite
execute if score #zs room matches 4 run fill 59 209 18 59 210 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 210 34 40 210 37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 207 23 40 208 27 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 202 37 40 203 39 minecraft:prismarine
execute if score #zs room matches 4 run fill 40 204 23 40 207 28 minecraft:prismarine
execute if score #zs room matches 4 run fill 40 201 34 40 203 36 minecraft:calcite
execute if score #zs room matches 4 run fill 59 209 28 59 210 30 minecraft:diorite
execute if score #zs room matches 4 run fill 59 207 25 59 209 27 minecraft:calcite
execute if score #zs room matches 4 run fill 59 210 39 59 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 35 59 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 42 210 39 44 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 51 209 39 55 210 39 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 49 209 39 49 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 55 209 39 55 210 39 minecraft:diorite
execute if score #zs room matches 4 run fill 55 201 39 56 202 39 minecraft:diorite
execute if score #zs room matches 4 run fill 48 204 39 50 205 39 minecraft:diorite
execute if score #zs room matches 4 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 -19 58 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 40 210 0 40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 0 58 210 19 minecraft:air
execute if score #zs room matches 4 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 20 58 210 38 minecraft:air
execute if score #zs room matches 4 run fill 42 201 -19 48 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -16 44 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 -16 48 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -15 43 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 -14 43 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -14 47 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 -6 58 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -5 53 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 -3 50 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 -2 43 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -2 51 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -1 42 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 -1 44 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 -1 50 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -1 52 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 0 41 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 3 45 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 4 46 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 5 51 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 20 50 201 20 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 23 55 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 24 56 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 25 57 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 26 58 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 27 54 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 29 53 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 30 53 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 31 53 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 32 54 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 33 55 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 34 58 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 21 48 201 21 minecraft:diorite
execute if score #zs room matches 4 run fill 48 202 21 48 202 21 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 21 50 201 21 minecraft:diorite
execute if score #zs room matches 4 run fill 50 202 21 50 202 21 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 -1 49 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill 45 202 -1 49 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 0 44 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill 44 202 0 44 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 0 50 201 1 minecraft:dirt
execute if score #zs room matches 4 run fill 50 202 0 50 202 1 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 1 43 201 2 minecraft:dirt
execute if score #zs room matches 5 run fill 43 202 1 43 202 2 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 1 51 201 1 minecraft:dirt
execute if score #zs room matches 5 run fill 51 202 1 51 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 3 49 201 3 minecraft:dirt
execute if score #zs room matches 5 run fill 46 202 3 49 202 3 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 4 51 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill 47 202 4 51 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 21 49 201 21 minecraft:dirt
execute if score #zs room matches 5 run fill 49 202 21 49 202 21 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 27 58 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill 56 202 27 58 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 28 55 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill 55 202 28 55 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 29 54 201 31 minecraft:dirt
execute if score #zs room matches 5 run fill 54 202 29 54 202 31 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 22 54 202 23 minecraft:calcite
execute if score #zs room matches 5 run fill 47 203 22 54 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 24 53 202 25 minecraft:calcite
execute if score #zs room matches 5 run fill 48 203 24 53 203 25 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 26 47 202 26 minecraft:calcite
execute if score #zs room matches 5 run fill 47 203 26 47 203 26 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 26 53 202 26 minecraft:calcite
execute if score #zs room matches 5 run fill 51 203 26 53 203 26 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 24 47 202 25 minecraft:diorite
execute if score #zs room matches 5 run fill 47 203 24 47 203 25 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 24 54 202 26 minecraft:diorite
execute if score #zs room matches 5 run fill 54 203 24 54 203 26 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 26 50 202 26 minecraft:diorite
execute if score #zs room matches 5 run fill 48 203 26 50 203 26 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -15 44 206 -14 minecraft:calcite
execute if score #zs room matches 5 run fill 44 207 -15 44 207 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -16 46 206 -15 minecraft:diorite
execute if score #zs room matches 5 run fill 45 207 -16 46 207 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -14 45 206 -14 minecraft:diorite
execute if score #zs room matches 5 run fill 45 207 -14 45 207 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -19 56 207 -19 minecraft:calcite
execute if score #zs room matches 5 run fill 54 208 -19 56 208 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -12 51 207 -11 minecraft:calcite
execute if score #zs room matches 5 run fill 50 208 -12 51 208 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 -11 49 207 -10 minecraft:calcite
execute if score #zs room matches 5 run fill 49 208 -11 49 208 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -10 50 207 -10 minecraft:calcite
execute if score #zs room matches 5 run fill 50 208 -10 50 208 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 2 50 207 3 minecraft:calcite
execute if score #zs room matches 5 run fill 50 208 2 50 208 3 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 30 45 207 31 minecraft:calcite
execute if score #zs room matches 5 run fill 44 208 30 45 208 31 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -19 53 207 -19 minecraft:diorite
execute if score #zs room matches 5 run fill 51 208 -19 53 208 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 2 51 207 3 minecraft:diorite
execute if score #zs room matches 5 run fill 51 208 2 51 208 3 minecraft:podzol
execute if score #zs room matches 5 run fill 49 199 -17 50 199 -15 minecraft:clay
execute if score #zs room matches 5 run fill 49 200 -17 50 200 -15 minecraft:water
execute if score #zs room matches 5 run fill 47 199 -7 56 199 -7 minecraft:clay
execute if score #zs room matches 5 run fill 47 200 -7 56 200 -7 minecraft:water
execute if score #zs room matches 5 run fill 46 199 -6 53 199 -6 minecraft:clay
execute if score #zs room matches 5 run fill 46 200 -6 53 200 -6 minecraft:water
execute if score #zs room matches 5 run fill 46 199 -5 52 199 -4 minecraft:clay
execute if score #zs room matches 5 run fill 46 200 -5 52 200 -4 minecraft:water
execute if score #zs room matches 5 run fill 51 199 -3 52 199 -3 minecraft:clay
execute if score #zs room matches 5 run fill 51 200 -3 52 200 -3 minecraft:water
execute if score #zs room matches 5 run fill 55 199 1 56 199 6 minecraft:clay
execute if score #zs room matches 5 run fill 55 200 1 56 200 6 minecraft:water
execute if score #zs room matches 5 run fill 54 199 4 54 199 5 minecraft:clay
execute if score #zs room matches 5 run fill 54 200 4 54 200 5 minecraft:water
execute if score #zs room matches 5 run fill 57 199 4 58 199 6 minecraft:clay
execute if score #zs room matches 5 run fill 57 200 4 58 200 6 minecraft:water
execute if score #zs room matches 5 run fill 58 199 7 58 199 11 minecraft:clay
execute if score #zs room matches 5 run fill 58 200 7 58 200 11 minecraft:water
execute if score #zs room matches 5 run fill 55 199 14 55 199 16 minecraft:clay
execute if score #zs room matches 5 run fill 55 200 14 55 200 16 minecraft:water
execute if score #zs room matches 5 run fill 53 199 15 54 199 16 minecraft:clay
execute if score #zs room matches 5 run fill 53 200 15 54 200 16 minecraft:water
execute if score #zs room matches 5 run fill 48 199 32 50 199 33 minecraft:clay
execute if score #zs room matches 5 run fill 48 200 32 50 200 33 minecraft:water
execute if score #zs room matches 5 run fill 53 199 34 54 199 35 minecraft:clay
execute if score #zs room matches 5 run fill 53 200 34 54 200 35 minecraft:water
execute if score #zs room matches 5 run fill 55 199 35 58 199 36 minecraft:clay
execute if score #zs room matches 5 run fill 55 200 35 58 200 36 minecraft:water
execute if score #zs room matches 5 run fill 48 199 36 50 199 38 minecraft:clay
execute if score #zs room matches 5 run fill 48 200 36 50 200 38 minecraft:water
execute if score #zs room matches 5 run fill 54 199 36 54 199 36 minecraft:clay
execute if score #zs room matches 5 run fill 54 200 36 54 200 36 minecraft:water
execute if score #zs room matches 5 run fill 48 200 34 50 200 34 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 47 200 35 49 200 35 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 51 200 -17 51 200 -14 minecraft:sand
execute if score #zs room matches 5 run fill 49 200 -14 50 200 -14 minecraft:sand
execute if score #zs room matches 5 run fill 46 200 -8 57 200 -8 minecraft:sand
execute if score #zs room matches 5 run fill 45 200 -7 46 200 -7 minecraft:sand
execute if score #zs room matches 5 run fill 57 200 -7 57 200 -7 minecraft:sand
execute if score #zs room matches 5 run fill 45 200 -6 45 200 -4 minecraft:sand
execute if score #zs room matches 5 run fill 52 200 -2 52 200 -2 minecraft:sand
execute if score #zs room matches 5 run fill 54 200 3 54 200 3 minecraft:sand
execute if score #zs room matches 5 run fill 57 200 3 58 200 3 minecraft:sand
execute if score #zs room matches 5 run fill 58 200 12 58 200 12 minecraft:sand
execute if score #zs room matches 5 run fill 52 200 15 52 200 16 minecraft:sand
execute if score #zs room matches 5 run fill 56 200 15 56 200 17 minecraft:sand
execute if score #zs room matches 5 run fill 53 200 17 53 200 17 minecraft:sand
execute if score #zs room matches 5 run fill 55 200 17 55 200 17 minecraft:sand
execute if score #zs room matches 5 run fill 52 200 33 53 200 33 minecraft:sand
execute if score #zs room matches 5 run fill 52 200 34 52 200 36 minecraft:sand
execute if score #zs room matches 5 run fill 53 200 36 53 200 37 minecraft:sand
execute if score #zs room matches 5 run fill 54 200 37 58 200 37 minecraft:sand
execute if score #zs room matches 5 run setblock 46 200 -4 minecraft:seagrass
execute if score #zs room matches 5 run setblock 49 200 33 minecraft:seagrass
execute if score #zs room matches 5 run setblock 50 200 36 minecraft:seagrass
execute if score #zs room matches 5 run setblock 50 200 37 minecraft:seagrass
execute if score #zs room matches 5 run setblock 50 200 38 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 54 200 5 minecraft:seagrass
execute if score #zs room matches 5 run setblock 55 200 3 minecraft:seagrass
execute if score #zs room matches 5 run setblock 55 200 15 minecraft:seagrass
execute if score #zs room matches 5 run setblock 56 200 3 minecraft:seagrass
execute if score #zs room matches 5 run setblock 58 200 9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 58 200 36 minecraft:seagrass
execute if score #zs room matches 5 positioned 45 201 16 run function rlk:room/prop/fo_crates
execute if score #zs room matches 5 positioned 44 201 21 run function rlk:room/prop/fo_crates
execute if score #zs room matches 5 positioned 43 201 -5 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned 55 203 28 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 5 positioned 41 202 2 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned 49 203 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 56 203 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 58 201 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 55 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 58 203 31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 53 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 53 202 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 45 201 7 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 58 201 -7 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 52 204 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 47 201 12 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 57 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 47 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 56 202 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 42 201 19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 41 201 -4 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 48 202 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 58 202 -6 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 56 201 16 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 41 202 0 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 42 202 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 45 202 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 57 201 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 run setblock 44 209 30 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 44 209 31 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 45 208 -16 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 45 209 30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 45 209 31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 46 208 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 46 208 -15 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 49 209 -11 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 49 209 -10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 50 209 -11 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 50 209 -10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 51 209 -12 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 51 209 -11 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 51 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 53 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 56 209 -19 minecraft:birch_leaves[persistent=true] keep
return 6
