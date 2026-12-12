# 구역 건설 (levelup7_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 39 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 39 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -20 200 40 -1 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 40 -20 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 59 -1 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 40 -1 208 58 minecraft:air
execute if score #zs room matches 2 run fill -19 209 40 -1 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 21 18 208 39 minecraft:air
execute if score #zs room matches 3 run fill 0 209 21 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 40 19 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 59 18 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 40 18 208 58 minecraft:air
execute if score #zs room matches 4 run fill 0 209 40 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 5 200 39 6 200 41 minecraft:gravel
execute if score #zs room matches 4 run fill -6 200 57 -3 200 58 minecraft:gravel
execute if score #zs room matches 4 run fill 1 200 32 2 200 35 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 200 32 4 200 34 minecraft:calcite
execute if score #zs room matches 4 run fill -15 200 47 -12 200 50 minecraft:gravel
execute if score #zs room matches 4 run fill -3 200 25 0 200 26 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 11 200 31 12 200 33 minecraft:calcite
execute if score #zs room matches 4 run fill -6 200 56 -2 200 58 minecraft:calcite
execute if score #zs room matches 4 run fill -9 200 53 -6 200 55 minecraft:gravel
execute if score #zs room matches 4 run fill 14 200 51 16 200 54 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -7 200 55 -6 200 56 minecraft:gravel
execute if score #zs room matches 4 run fill 1 200 49 5 200 51 minecraft:gravel
execute if score #zs room matches 4 run fill 3 200 56 6 200 58 minecraft:calcite
execute if score #zs room matches 4 run fill -20 208 24 -20 209 28 minecraft:calcite
execute if score #zs room matches 4 run fill -20 209 22 -20 210 26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 23 -20 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -18 208 20 -15 210 20 minecraft:prismarine
execute if score #zs room matches 4 run fill -17 209 20 -15 210 20 minecraft:calcite
execute if score #zs room matches 4 run fill -2 205 20 -1 205 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 209 20 -18 210 20 minecraft:prismarine
execute if score #zs room matches 4 run fill -10 204 20 -5 205 20 minecraft:diorite
execute if score #zs room matches 4 run fill -20 209 40 -20 210 45 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 202 52 -20 203 57 minecraft:calcite
execute if score #zs room matches 4 run fill -20 206 50 -20 209 52 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 207 46 -20 207 46 minecraft:calcite
execute if score #zs room matches 4 run fill -20 210 53 -20 210 53 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -7 201 59 -3 201 59 minecraft:calcite
execute if score #zs room matches 4 run fill -11 202 59 -8 202 59 minecraft:calcite
execute if score #zs room matches 4 run fill -11 201 59 -9 201 59 minecraft:moss_block
execute if score #zs room matches 4 run fill -12 210 59 -12 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 209 59 -17 210 59 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 19 209 21 19 210 24 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 31 19 201 34 minecraft:calcite
execute if score #zs room matches 4 run fill 19 203 31 19 205 35 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 208 26 19 210 27 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 201 28 19 202 32 minecraft:calcite
execute if score #zs room matches 4 run fill 10 210 20 15 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 10 210 20 11 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 9 210 20 12 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 11 210 20 15 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 205 43 19 206 46 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 207 57 19 209 57 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 210 45 19 210 48 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 11 210 59 16 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 17 207 59 19 208 59 minecraft:calcite
execute if score #zs room matches 4 run fill 13 202 59 18 204 59 minecraft:prismarine
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 21 -1 210 39 minecraft:air
execute if score #zs room matches 4 run fill -20 210 40 -20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 59 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 40 -1 210 58 minecraft:air
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 21 18 210 39 minecraft:air
execute if score #zs room matches 4 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 40 18 210 58 minecraft:air
execute if score #zs room matches 4 run fill 3 201 24 3 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 26 -8 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 26 2 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 26 10 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 27 -10 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 27 -7 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 27 10 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 28 -8 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 29 4 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 29 9 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 30 7 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 32 -9 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 42 12 201 43 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 43 -5 201 43 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 43 9 201 44 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 43 13 201 49 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 44 -5 201 44 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 44 5 201 44 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 44 8 201 44 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 44 10 201 44 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 45 -11 201 49 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 45 0 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 45 11 201 50 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 46 0 201 51 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 49 12 201 50 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 50 -10 201 50 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 50 -4 201 51 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 51 -5 201 51 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 52 -14 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 52 0 201 53 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 53 -13 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 56 -15 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 27 -9 201 31 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 27 -9 202 31 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 27 8 201 28 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 27 8 202 28 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 29 7 201 29 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 29 7 202 29 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 44 -6 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill -7 202 44 -6 202 44 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 44 12 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill 11 202 44 12 202 44 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 45 -5 201 45 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 45 -5 202 45 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 45 12 201 48 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 45 12 202 48 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 46 -10 201 49 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 46 -10 202 49 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 46 -4 201 49 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 46 -4 202 49 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 49 -9 201 50 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 49 -9 202 50 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 49 -5 201 50 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 49 -5 202 50 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 50 -6 201 50 minecraft:dirt
execute if score #zs room matches 4 run fill -8 202 50 -6 202 50 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 45 -6 202 47 minecraft:dirt
execute if score #zs room matches 4 run fill -8 203 45 -6 203 47 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 46 -9 202 48 minecraft:dirt
execute if score #zs room matches 4 run fill -9 203 46 -9 203 48 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 46 -5 202 48 minecraft:dirt
execute if score #zs room matches 4 run fill -5 203 46 -5 203 48 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 48 -6 202 49 minecraft:dirt
execute if score #zs room matches 4 run fill -6 203 48 -6 203 49 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 43 -8 207 44 minecraft:calcite
execute if score #zs room matches 4 run fill -9 208 43 -8 208 44 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 44 -10 207 45 minecraft:calcite
execute if score #zs room matches 4 run fill -10 208 44 -10 208 45 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 45 -9 207 45 minecraft:calcite
execute if score #zs room matches 4 run fill -9 208 45 -9 208 45 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 24 -4 207 25 minecraft:diorite
execute if score #zs room matches 4 run fill -5 208 24 -4 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 48 -7 207 49 minecraft:diorite
execute if score #zs room matches 4 run fill -8 208 48 -7 208 49 minecraft:podzol
execute if score #zs room matches 4 run fill -16 186 20 -12 199 30 minecraft:stone
execute if score #zs room matches 4 run fill -16 186 32 -12 199 40 minecraft:stone
execute if score #zs room matches 4 run fill 15 186 39 19 199 50 minecraft:stone
execute if score #zs room matches 4 run fill 2 186 46 9 199 53 minecraft:stone
execute if score #zs room matches 4 run fill -15 186 21 -13 186 29 minecraft:clay
execute if score #zs room matches 4 run fill -15 187 21 -13 188 29 minecraft:water
execute if score #zs room matches 4 run fill -15 189 21 -13 201 29 minecraft:air
execute if score #zs room matches 4 run fill -15 186 33 -13 186 39 minecraft:clay
execute if score #zs room matches 4 run fill -15 187 33 -13 188 39 minecraft:water
execute if score #zs room matches 4 run fill -15 189 33 -13 201 39 minecraft:air
execute if score #zs room matches 4 run fill 16 186 40 18 186 49 minecraft:clay
execute if score #zs room matches 4 run fill 16 187 40 18 188 49 minecraft:water
execute if score #zs room matches 4 run fill 16 189 40 18 201 49 minecraft:air
execute if score #zs room matches 4 run fill 3 186 47 8 186 52 minecraft:clay
execute if score #zs room matches 4 run fill 3 187 47 8 188 52 minecraft:water
execute if score #zs room matches 4 run fill 3 189 47 8 201 52 minecraft:air
execute if score #zs room matches 4 run fill -19 199 23 -18 199 38 minecraft:clay
execute if score #zs room matches 4 run fill -19 200 23 -18 200 38 minecraft:water
execute if score #zs room matches 4 run fill -7 199 29 -5 199 33 minecraft:clay
execute if score #zs room matches 4 run fill -7 200 29 -5 200 33 minecraft:water
execute if score #zs room matches 4 run fill -4 199 30 -4 199 32 minecraft:clay
execute if score #zs room matches 4 run fill -4 200 30 -4 200 32 minecraft:water
execute if score #zs room matches 4 run fill 9 199 32 14 199 37 minecraft:clay
execute if score #zs room matches 4 run fill 9 200 32 14 200 37 minecraft:water
execute if score #zs room matches 4 run fill -8 199 33 -8 199 33 minecraft:clay
execute if score #zs room matches 4 run fill -8 200 33 -8 200 33 minecraft:water
execute if score #zs room matches 4 run fill 1 199 33 8 199 35 minecraft:clay
execute if score #zs room matches 4 run fill 1 200 33 8 200 35 minecraft:water
execute if score #zs room matches 4 run fill 0 199 34 0 199 35 minecraft:clay
execute if score #zs room matches 4 run fill 0 200 34 0 200 35 minecraft:water
execute if score #zs room matches 4 run fill 5 199 36 8 199 43 minecraft:clay
execute if score #zs room matches 4 run fill 5 200 36 8 200 43 minecraft:water
execute if score #zs room matches 4 run fill 15 199 36 15 199 37 minecraft:clay
execute if score #zs room matches 4 run fill 15 200 36 15 200 37 minecraft:water
execute if score #zs room matches 4 run fill 9 199 38 13 199 41 minecraft:clay
execute if score #zs room matches 4 run fill 9 200 38 13 200 41 minecraft:water
execute if score #zs room matches 4 run fill 9 199 42 9 199 42 minecraft:clay
execute if score #zs room matches 4 run fill 9 200 42 9 200 42 minecraft:water
execute if score #zs room matches 4 run fill -6 199 54 -1 199 55 minecraft:clay
execute if score #zs room matches 4 run fill -6 200 54 -1 200 55 minecraft:water
execute if score #zs room matches 4 run fill -12 199 55 -7 199 56 minecraft:clay
execute if score #zs room matches 4 run fill -12 200 55 -7 200 56 minecraft:water
execute if score #zs room matches 4 run fill 2 199 55 7 199 56 minecraft:clay
execute if score #zs room matches 4 run fill 2 200 55 7 200 56 minecraft:water
execute if score #zs room matches 4 run fill -12 199 57 -9 199 58 minecraft:clay
execute if score #zs room matches 4 run fill -12 200 57 -9 200 58 minecraft:water
execute if score #zs room matches 4 run fill -19 200 22 -18 200 22 minecraft:sand
execute if score #zs room matches 4 run fill -7 200 28 -7 200 28 minecraft:sand
execute if score #zs room matches 4 run fill -5 200 28 -5 200 28 minecraft:sand
execute if score #zs room matches 4 run fill -3 200 29 -3 200 31 minecraft:sand
execute if score #zs room matches 4 run fill 0 200 32 8 200 32 minecraft:sand
execute if score #zs room matches 4 run fill -3 200 33 -3 200 33 minecraft:sand
execute if score #zs room matches 4 run fill -1 200 33 0 200 33 minecraft:sand
execute if score #zs room matches 4 run fill -8 200 34 -5 200 34 minecraft:sand
execute if score #zs room matches 4 run fill -1 200 34 -1 200 35 minecraft:sand
execute if score #zs room matches 4 run fill -19 200 39 -18 200 39 minecraft:sand
execute if score #zs room matches 4 run fill 13 200 42 13 200 42 minecraft:sand
execute if score #zs room matches 4 run fill 6 200 44 7 200 44 minecraft:sand
execute if score #zs room matches 4 run fill -12 200 54 -9 200 54 minecraft:sand
execute if score #zs room matches 4 run fill -8 200 57 -8 200 58 minecraft:sand
execute if score #zs room matches 4 run setblock -19 200 29 minecraft:seagrass
execute if score #zs room matches 4 run setblock -19 200 33 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -18 200 27 minecraft:seagrass
execute if score #zs room matches 4 run setblock -18 200 31 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -18 200 38 minecraft:seagrass
execute if score #zs room matches 4 run setblock -12 200 56 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -9 200 56 minecraft:seagrass
execute if score #zs room matches 4 run setblock -6 200 33 minecraft:seagrass
execute if score #zs room matches 4 run setblock -5 200 30 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -5 200 33 minecraft:seagrass
execute if score #zs room matches 4 run setblock -5 200 55 minecraft:seagrass
execute if score #zs room matches 4 run setblock -4 200 32 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock -4 200 55 minecraft:seagrass
execute if score #zs room matches 4 run setblock -1 200 55 minecraft:seagrass
execute if score #zs room matches 4 run setblock 2 200 35 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 4 200 34 minecraft:seagrass
execute if score #zs room matches 4 run setblock 5 200 43 minecraft:seagrass
execute if score #zs room matches 4 run setblock 5 200 55 minecraft:seagrass
execute if score #zs room matches 4 run setblock 5 200 56 minecraft:seagrass
execute if score #zs room matches 4 run setblock 6 200 36 minecraft:seagrass
execute if score #zs room matches 4 run setblock 6 200 38 minecraft:seagrass
execute if score #zs room matches 4 run setblock 6 200 55 minecraft:seagrass
execute if score #zs room matches 4 run setblock 7 200 38 minecraft:seagrass
execute if score #zs room matches 4 run setblock 10 200 34 minecraft:seagrass
execute if score #zs room matches 4 run setblock 10 200 40 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 12 200 39 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 13 200 35 minecraft:seagrass
execute if score #zs room matches 4 run setblock 14 200 32 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 positioned -16 201 41 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -12 201 26 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned -13 201 30 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 8 positioned 2 201 52 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned 16 201 23 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 1 201 21 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned -9 201 38 run function rlk:room/prop/fo_tree_c
execute if score #zs room matches 10 positioned -12 201 35 run function rlk:room/prop/fo_rock
execute if score #zs room matches 10 positioned 14 201 27 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 4 201 46 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 10 positioned 13 202 45 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -6 202 51 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned 3 202 24 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 10 positioned 18 201 37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 15 201 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -5 201 23 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -7 201 58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -2 201 33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 16 201 48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -15 201 49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -19 201 51 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 13 202 48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -15 201 35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 8 201 51 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 1 201 46 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 2 202 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -3 201 21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 8 202 29 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -17 201 48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -12 201 37 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 12 203 44 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 18 201 47 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 8 201 24 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 14 201 25 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -3 202 47 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 3 201 50 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 16 201 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 6 201 44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -17 201 51 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -1 201 39 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 run setblock -9 209 43 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -9 209 44 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -9 209 45 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -8 209 43 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -8 209 48 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -7 209 48 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -7 209 49 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -5 209 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -4 209 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -4 209 25 minecraft:short_grass keep
execute if score #zs room matches 11 positioned 15 201 54 run function rlk:room/prop/fo_tree
execute if score #zs room matches 11 positioned 0 201 30 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 11 positioned 11 201 56 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 11 positioned 14 201 56 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 15 201 56 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 1 201 29 run function rlk:room/prop/p_grass
return 11
