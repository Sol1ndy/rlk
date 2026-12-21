# 구역 건설 (levelup9_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -1 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -2 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 40 201 -40 40 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 46 200 -5 47 200 -4 minecraft:gravel
execute if score #zs room matches 4 run fill 49 200 -12 52 200 -10 minecraft:moss_block
execute if score #zs room matches 4 run fill 48 200 -5 49 200 -4 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 22 200 -6 26 200 -5 minecraft:moss_block
execute if score #zs room matches 4 run fill 36 200 -9 39 200 -6 minecraft:moss_block
execute if score #zs room matches 4 run fill 42 200 -37 45 200 -36 minecraft:moss_block
execute if score #zs room matches 4 run fill 51 200 -28 53 200 -25 minecraft:gravel
execute if score #zs room matches 4 run fill 44 200 -12 48 200 -9 minecraft:calcite
execute if score #zs room matches 4 run fill 46 200 -4 49 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 20 210 -9 20 210 -9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 209 -4 20 209 -1 minecraft:diorite
execute if score #zs room matches 4 run fill 20 207 -12 20 209 -10 minecraft:calcite
execute if score #zs room matches 4 run fill 26 204 -20 29 204 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 32 210 -20 34 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 22 203 -20 26 206 -20 minecraft:prismarine
execute if score #zs room matches 4 run fill 24 201 -1 27 203 -1 minecraft:diorite
execute if score #zs room matches 4 run fill 32 209 -1 32 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 25 210 -1 30 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 22 209 -1 25 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 27 209 -1 31 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 202 -24 40 202 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 40 206 -34 40 207 -31 minecraft:prismarine
execute if score #zs room matches 4 run fill 40 210 -37 40 210 -33 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 210 -27 59 210 -22 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 201 -36 59 203 -34 minecraft:diorite
execute if score #zs room matches 4 run fill 59 209 -31 59 210 -30 minecraft:moss_block
execute if score #zs room matches 4 run fill 49 201 -40 53 201 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 47 203 -40 51 203 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 53 209 -40 56 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 55 207 -40 59 209 -40 minecraft:calcite
execute if score #zs room matches 4 run fill 43 209 -40 48 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 -3 59 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 202 -6 59 203 -3 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 59 210 -18 59 210 -18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 -17 59 210 -12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 210 -1 59 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 43 206 -1 47 209 -1 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 54 210 -1 55 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -19 39 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 51 201 -39 52 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -38 48 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 -38 50 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -37 51 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -36 52 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -34 53 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 -33 55 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 -33 58 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 -32 56 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 -31 55 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 -31 57 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -19 23 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -15 22 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -14 25 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 -8 58 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 -6 57 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -5 54 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -4 53 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -3 54 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 -3 58 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 -2 57 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 -37 48 201 -37 minecraft:calcite
execute if score #zs room matches 4 run fill 48 202 -37 48 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -37 46 201 -37 minecraft:diorite
execute if score #zs room matches 4 run fill 46 202 -37 46 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -39 58 201 -35 minecraft:dirt
execute if score #zs room matches 4 run fill 53 202 -39 58 202 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 -37 47 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill 47 202 -37 47 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -37 52 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill 52 202 -37 52 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 -34 58 201 -34 minecraft:dirt
execute if score #zs room matches 4 run fill 54 202 -34 58 202 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 -33 56 201 -33 minecraft:dirt
execute if score #zs room matches 4 run fill 56 202 -33 56 202 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -19 22 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 -19 22 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 -6 58 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill 58 202 -6 58 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 -5 57 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill 55 202 -5 57 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 -4 54 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill 54 202 -4 54 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 -36 48 202 -36 minecraft:calcite
execute if score #zs room matches 4 run fill 48 203 -36 48 203 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -36 46 202 -36 minecraft:diorite
execute if score #zs room matches 4 run fill 46 203 -36 46 203 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 -36 47 202 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 47 203 -36 47 203 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 -35 50 203 -35 minecraft:calcite
execute if score #zs room matches 4 run fill 48 204 -35 50 204 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -34 47 203 -33 minecraft:calcite
execute if score #zs room matches 4 run fill 46 204 -34 47 204 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 -32 52 203 -29 minecraft:calcite
execute if score #zs room matches 4 run fill 48 204 -32 52 204 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -35 47 203 -35 minecraft:diorite
execute if score #zs room matches 4 run fill 46 204 -35 47 204 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -35 52 203 -33 minecraft:diorite
execute if score #zs room matches 4 run fill 51 204 -35 52 204 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 -34 50 203 -33 minecraft:diorite
execute if score #zs room matches 4 run fill 48 204 -34 50 204 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -32 47 203 -29 minecraft:diorite
execute if score #zs room matches 4 run fill 46 204 -32 47 204 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 -18 43 206 -16 minecraft:calcite
execute if score #zs room matches 4 run fill 43 207 -18 43 207 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -17 42 206 -17 minecraft:calcite
execute if score #zs room matches 4 run fill 42 207 -17 42 207 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 -17 44 206 -17 minecraft:calcite
execute if score #zs room matches 4 run fill 44 207 -17 44 207 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 44 199 -31 45 199 -29 minecraft:clay
execute if score #zs room matches 4 run fill 44 200 -31 45 200 -29 minecraft:water
execute if score #zs room matches 4 run fill 45 199 -28 48 199 -28 minecraft:clay
execute if score #zs room matches 4 run fill 45 200 -28 48 200 -28 minecraft:water
execute if score #zs room matches 4 run fill 46 199 -27 47 199 -21 minecraft:clay
execute if score #zs room matches 4 run fill 46 200 -27 47 200 -21 minecraft:water
execute if score #zs room matches 4 run fill 48 199 -25 55 199 -21 minecraft:clay
execute if score #zs room matches 4 run fill 48 200 -25 55 200 -21 minecraft:water
execute if score #zs room matches 4 run fill 45 199 -24 45 199 -21 minecraft:clay
execute if score #zs room matches 4 run fill 45 200 -24 45 200 -21 minecraft:water
execute if score #zs room matches 4 run fill 56 199 -24 56 199 -21 minecraft:clay
execute if score #zs room matches 4 run fill 56 200 -24 56 200 -21 minecraft:water
execute if score #zs room matches 4 run fill 53 199 -18 54 199 -15 minecraft:clay
execute if score #zs room matches 4 run fill 53 200 -18 54 200 -15 minecraft:water
execute if score #zs room matches 4 run fill 52 199 -17 52 199 -15 minecraft:clay
execute if score #zs room matches 4 run fill 52 200 -17 52 200 -15 minecraft:water
execute if score #zs room matches 4 run fill 55 199 -17 58 199 -14 minecraft:clay
execute if score #zs room matches 4 run fill 55 200 -17 58 200 -14 minecraft:water
execute if score #zs room matches 4 run fill 50 199 -16 51 199 -15 minecraft:clay
execute if score #zs room matches 4 run fill 50 200 -16 51 200 -15 minecraft:water
execute if score #zs room matches 4 run fill 33 199 -14 34 199 -14 minecraft:clay
execute if score #zs room matches 4 run fill 33 200 -14 34 200 -14 minecraft:water
execute if score #zs room matches 4 run fill 34 199 -13 35 199 -4 minecraft:clay
execute if score #zs room matches 4 run fill 34 200 -13 35 200 -4 minecraft:water
execute if score #zs room matches 4 run fill 58 199 -13 58 199 -10 minecraft:clay
execute if score #zs room matches 4 run fill 58 200 -13 58 200 -10 minecraft:water
execute if score #zs room matches 4 run fill 25 199 -11 27 199 -7 minecraft:clay
execute if score #zs room matches 4 run fill 25 200 -11 27 200 -7 minecraft:water
execute if score #zs room matches 4 run fill 24 199 -10 24 199 -8 minecraft:clay
execute if score #zs room matches 4 run fill 24 200 -10 24 200 -8 minecraft:water
execute if score #zs room matches 4 run fill 28 199 -10 28 199 -8 minecraft:clay
execute if score #zs room matches 4 run fill 28 200 -10 28 200 -8 minecraft:water
execute if score #zs room matches 4 run fill 49 199 -5 51 199 -4 minecraft:clay
execute if score #zs room matches 4 run fill 49 200 -5 51 200 -4 minecraft:water
execute if score #zs room matches 4 run fill 35 199 -3 36 199 -2 minecraft:clay
execute if score #zs room matches 4 run fill 35 200 -3 36 200 -2 minecraft:water
execute if score #zs room matches 4 run fill 45 200 -32 45 200 -32 minecraft:sand
execute if score #zs room matches 4 run fill 43 200 -31 43 200 -28 minecraft:sand
execute if score #zs room matches 4 run fill 44 200 -28 44 200 -27 minecraft:sand
execute if score #zs room matches 4 run fill 45 200 -27 45 200 -25 minecraft:sand
execute if score #zs room matches 4 run fill 48 200 -27 48 200 -26 minecraft:sand
execute if score #zs room matches 4 run fill 49 200 -26 56 200 -26 minecraft:sand
execute if score #zs room matches 4 run fill 44 200 -25 44 200 -20 minecraft:sand
execute if score #zs room matches 4 run fill 56 200 -25 57 200 -25 minecraft:sand
execute if score #zs room matches 4 run fill 57 200 -24 57 200 -20 minecraft:sand
execute if score #zs room matches 4 run fill 45 200 -20 56 200 -20 minecraft:sand
execute if score #zs room matches 4 run fill 52 200 -18 52 200 -18 minecraft:sand
execute if score #zs room matches 4 run fill 55 200 -18 58 200 -18 minecraft:sand
execute if score #zs room matches 4 run fill 51 200 -17 51 200 -17 minecraft:sand
execute if score #zs room matches 4 run fill 24 200 -12 26 200 -12 minecraft:sand
execute if score #zs room matches 4 run fill 24 200 -11 24 200 -11 minecraft:sand
execute if score #zs room matches 4 run fill 28 200 -11 29 200 -11 minecraft:sand
execute if score #zs room matches 4 run fill 23 200 -10 23 200 -7 minecraft:sand
execute if score #zs room matches 4 run fill 29 200 -10 29 200 -8 minecraft:sand
execute if score #zs room matches 4 run fill 58 200 -9 58 200 -9 minecraft:sand
execute if score #zs room matches 4 run fill 24 200 -7 24 200 -7 minecraft:sand
execute if score #zs room matches 4 run fill 28 200 -7 28 200 -7 minecraft:sand
execute if score #zs room matches 4 run fill 25 200 -6 26 200 -6 minecraft:sand
execute if score #zs room matches 4 run fill 48 200 -5 48 200 -5 minecraft:sand
execute if score #zs room matches 4 run fill 48 200 -3 49 200 -3 minecraft:sand
execute if score #zs room matches 4 run fill 52 200 -3 52 200 -3 minecraft:sand
execute if score #zs room matches 4 run setblock 24 200 -10 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 24 200 -9 minecraft:seagrass
execute if score #zs room matches 4 run setblock 25 200 -10 minecraft:seagrass
execute if score #zs room matches 4 run setblock 25 200 -8 minecraft:seagrass
execute if score #zs room matches 4 run setblock 27 200 -8 minecraft:seagrass
execute if score #zs room matches 4 run setblock 27 200 -7 minecraft:seagrass
execute if score #zs room matches 4 run setblock 34 200 -7 minecraft:seagrass
execute if score #zs room matches 4 run setblock 35 200 -8 minecraft:seagrass
execute if score #zs room matches 4 run setblock 35 200 -4 minecraft:seagrass
execute if score #zs room matches 4 run setblock 45 200 -30 minecraft:seagrass
execute if score #zs room matches 4 run setblock 45 200 -29 minecraft:seagrass
execute if score #zs room matches 4 run setblock 45 200 -24 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 45 200 -22 minecraft:seagrass
execute if score #zs room matches 4 run setblock 46 200 -27 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 46 200 -25 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 46 200 -24 minecraft:seagrass
execute if score #zs room matches 4 run setblock 47 200 -21 minecraft:seagrass
execute if score #zs room matches 4 run setblock 48 200 -28 minecraft:seagrass
execute if score #zs room matches 4 run setblock 48 200 -25 minecraft:seagrass
execute if score #zs room matches 4 run setblock 49 200 -24 minecraft:seagrass
execute if score #zs room matches 4 run setblock 50 200 -15 minecraft:seagrass
execute if score #zs room matches 4 run setblock 51 200 -4 minecraft:seagrass
execute if score #zs room matches 4 run setblock 52 200 -21 minecraft:seagrass
execute if score #zs room matches 4 run setblock 53 200 -22 minecraft:seagrass
execute if score #zs room matches 4 run setblock 53 200 -18 minecraft:seagrass
execute if score #zs room matches 4 run setblock 54 200 -23 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 54 200 -21 minecraft:seagrass
execute if score #zs room matches 4 run setblock 54 200 -15 minecraft:seagrass
execute if score #zs room matches 4 run setblock 55 200 -25 minecraft:seagrass
execute if score #zs room matches 4 run setblock 55 200 -24 minecraft:seagrass
execute if score #zs room matches 4 run setblock 55 200 -23 minecraft:seagrass
execute if score #zs room matches 4 run setblock 55 200 -16 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 56 200 -17 minecraft:seagrass
execute if score #zs room matches 5 positioned 28 201 -5 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned 39 201 -9 run function rlk:room/prop/fo_bench
execute if score #zs room matches 5 positioned 21 203 -17 run function rlk:room/prop/fo_crates
execute if score #zs room matches 5 positioned 30 201 -7 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 5 positioned 37 201 -14 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 5 positioned 52 202 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 29 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 54 203 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 48 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 57 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 52 202 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 44 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 45 201 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 25 201 -2 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 54 201 -20 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 41 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 51 201 -14 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 57 201 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 21 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 42 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 48 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 42 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 36 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 54 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 50 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 53 203 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 45 201 -20 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 51 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 51 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 41 201 -28 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 35 201 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 run setblock 43 208 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 44 208 -17 minecraft:birch_leaves[persistent=true] keep
return 6
