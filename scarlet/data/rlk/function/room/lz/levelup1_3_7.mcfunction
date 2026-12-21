# 구역 건설 (levelup1_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -39 38 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -39 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -1 39 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -20 39 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -20 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 29 200 -9 31 200 -8 minecraft:moss_block
execute if score #zs room matches 4 run fill 24 200 -16 25 200 -13 minecraft:gravel
execute if score #zs room matches 4 run fill 47 200 -17 51 200 -15 minecraft:calcite
execute if score #zs room matches 4 run fill 36 200 -25 37 200 -24 minecraft:gravel
execute if score #zs room matches 4 run fill 25 200 -26 26 200 -23 minecraft:moss_block
execute if score #zs room matches 4 run fill 46 200 -15 47 200 -12 minecraft:calcite
execute if score #zs room matches 4 run fill 53 200 -9 57 200 -7 minecraft:moss_block
execute if score #zs room matches 4 run fill 54 200 -12 55 200 -10 minecraft:gravel
execute if score #zs room matches 4 run fill 23 200 -23 24 200 -21 minecraft:gravel
execute if score #zs room matches 4 run fill 24 200 -8 25 200 -6 minecraft:gravel
execute if score #zs room matches 4 run fill 20 201 -37 20 201 -34 minecraft:prismarine
execute if score #zs room matches 4 run fill 20 201 -34 20 201 -30 minecraft:diorite
execute if score #zs room matches 4 run fill 20 210 -37 20 210 -34 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 201 -36 20 204 -34 minecraft:calcite
execute if score #zs room matches 4 run fill 39 210 -35 39 210 -31 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -29 39 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 207 -30 39 208 -27 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 207 -33 39 210 -30 minecraft:diorite
execute if score #zs room matches 4 run fill 37 208 -40 37 208 -40 minecraft:calcite
execute if score #zs room matches 4 run fill 36 204 -40 36 207 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 31 210 -40 33 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 208 -15 20 208 -13 minecraft:diorite
execute if score #zs room matches 4 run fill 20 210 -14 20 210 -11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 202 -4 20 202 -1 minecraft:prismarine
execute if score #zs room matches 4 run fill 20 209 -4 20 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 209 -5 20 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 34 209 -1 38 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 27 202 -1 30 205 -1 minecraft:diorite
execute if score #zs room matches 4 run fill 30 209 -1 33 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 207 -7 59 209 -5 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 210 -7 59 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 -3 59 210 -3 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 -13 59 210 -12 minecraft:calcite
execute if score #zs room matches 4 run fill 41 208 -20 46 209 -20 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 55 209 -20 56 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 43 201 -20 45 202 -20 minecraft:diorite
execute if score #zs room matches 4 run fill 48 210 -20 49 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 48 210 -1 49 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 44 205 -1 44 208 -1 minecraft:diorite
execute if score #zs room matches 4 run fill 59 204 -1 59 205 -1 minecraft:prismarine
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -39 38 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -20 39 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 26 201 -39 26 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -39 36 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -38 27 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -38 36 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -36 28 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -33 35 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 -32 34 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -31 33 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -30 32 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -9 37 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -8 36 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -8 40 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -7 35 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -7 41 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -6 36 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -6 41 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 -5 41 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 -4 58 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 -3 50 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -2 40 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -39 28 201 -39 minecraft:dirt
execute if score #zs room matches 4 run fill 27 202 -39 28 202 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -39 34 201 -39 minecraft:dirt
execute if score #zs room matches 4 run fill 32 202 -39 34 202 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -38 28 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill 28 202 -38 28 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -38 35 201 -38 minecraft:dirt
execute if score #zs room matches 4 run fill 33 202 -38 35 202 -38 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 -37 35 201 -34 minecraft:dirt
execute if score #zs room matches 4 run fill 34 202 -37 35 202 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -36 29 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill 29 202 -36 29 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -34 33 201 -32 minecraft:dirt
execute if score #zs room matches 4 run fill 33 202 -34 33 202 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -33 32 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill 32 202 -33 32 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 -33 34 201 -33 minecraft:dirt
execute if score #zs room matches 4 run fill 34 202 -33 34 202 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -32 31 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill 30 202 -32 31 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -7 38 201 -7 minecraft:dirt
execute if score #zs room matches 4 run fill 36 202 -7 38 202 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -6 39 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 37 202 -6 39 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -5 40 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill 40 202 -5 40 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -3 58 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill 51 202 -3 58 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -2 52 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 51 202 -2 52 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 -2 58 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 58 202 -2 58 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -39 31 202 -37 minecraft:dirt
execute if score #zs room matches 4 run fill 29 203 -39 31 203 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -38 32 202 -34 minecraft:dirt
execute if score #zs room matches 4 run fill 32 203 -38 32 203 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -37 33 202 -35 minecraft:dirt
execute if score #zs room matches 4 run fill 33 203 -37 33 203 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -36 31 202 -33 minecraft:dirt
execute if score #zs room matches 4 run fill 30 203 -36 31 203 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -2 57 202 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 53 203 -2 57 203 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -39 38 206 -37 minecraft:calcite
execute if score #zs room matches 4 run fill 38 207 -39 38 207 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 -18 35 206 -17 minecraft:diorite
execute if score #zs room matches 4 run fill 34 207 -18 35 207 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -14 23 207 -13 minecraft:calcite
execute if score #zs room matches 4 run fill 21 208 -14 23 208 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -30 34 207 -29 minecraft:diorite
execute if score #zs room matches 4 run fill 33 208 -30 34 208 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -15 23 207 -15 minecraft:diorite
execute if score #zs room matches 4 run fill 21 208 -15 23 208 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -12 23 207 -10 minecraft:diorite
execute if score #zs room matches 4 run fill 21 208 -12 23 208 -10 minecraft:podzol
execute if score #zs room matches 4 run fill 43 186 -20 47 199 -8 minecraft:stone
execute if score #zs room matches 4 run fill 39 186 -18 44 199 -12 minecraft:stone
execute if score #zs room matches 4 run fill 46 186 -18 48 199 -12 minecraft:stone
execute if score #zs room matches 4 run fill 50 186 -18 59 199 -12 minecraft:stone
execute if score #zs room matches 4 run fill 50 186 -13 57 199 -6 minecraft:stone
execute if score #zs room matches 4 run fill 43 186 -6 47 199 -1 minecraft:stone
execute if score #zs room matches 4 run fill 44 186 -19 46 186 -9 minecraft:clay
execute if score #zs room matches 4 run fill 44 187 -19 46 188 -9 minecraft:water
execute if score #zs room matches 4 run fill 44 189 -19 46 201 -9 minecraft:air
execute if score #zs room matches 4 run fill 40 186 -17 43 186 -13 minecraft:clay
execute if score #zs room matches 4 run fill 40 187 -17 43 188 -13 minecraft:water
execute if score #zs room matches 4 run fill 40 189 -17 43 201 -13 minecraft:air
execute if score #zs room matches 4 run fill 47 186 -17 47 186 -13 minecraft:clay
execute if score #zs room matches 4 run fill 47 187 -17 47 188 -13 minecraft:water
execute if score #zs room matches 4 run fill 47 189 -17 47 201 -13 minecraft:air
execute if score #zs room matches 4 run fill 51 186 -17 58 186 -13 minecraft:clay
execute if score #zs room matches 4 run fill 51 187 -17 58 188 -13 minecraft:water
execute if score #zs room matches 4 run fill 51 189 -17 58 201 -13 minecraft:air
execute if score #zs room matches 4 run fill 51 186 -12 56 186 -7 minecraft:clay
execute if score #zs room matches 4 run fill 51 187 -12 56 188 -7 minecraft:water
execute if score #zs room matches 4 run fill 51 189 -12 56 201 -7 minecraft:air
execute if score #zs room matches 4 run fill 44 186 -5 46 186 -2 minecraft:clay
execute if score #zs room matches 4 run fill 44 187 -5 46 188 -2 minecraft:water
execute if score #zs room matches 4 run fill 44 189 -5 46 201 -2 minecraft:air
execute if score #zs room matches 4 run fill 35 199 -27 36 199 -25 minecraft:clay
execute if score #zs room matches 5 run fill 35 200 -27 36 200 -25 minecraft:water
execute if score #zs room matches 5 run fill 34 199 -24 35 199 -22 minecraft:clay
execute if score #zs room matches 5 run fill 34 200 -24 35 200 -22 minecraft:water
execute if score #zs room matches 5 run fill 35 199 -21 36 199 -21 minecraft:clay
execute if score #zs room matches 5 run fill 35 200 -21 36 200 -21 minecraft:water
execute if score #zs room matches 5 run fill 26 199 -20 27 199 -19 minecraft:clay
execute if score #zs room matches 5 run fill 26 200 -20 27 200 -19 minecraft:water
execute if score #zs room matches 5 run fill 27 199 -18 28 199 -18 minecraft:clay
execute if score #zs room matches 5 run fill 27 200 -18 28 200 -18 minecraft:water
execute if score #zs room matches 5 run fill 28 199 -17 29 199 -15 minecraft:clay
execute if score #zs room matches 5 run fill 28 200 -17 29 200 -15 minecraft:water
execute if score #zs room matches 5 run fill 35 199 -14 36 199 -10 minecraft:clay
execute if score #zs room matches 5 run fill 35 200 -14 36 200 -10 minecraft:water
execute if score #zs room matches 5 run fill 34 200 -15 35 200 -15 minecraft:sand
execute if score #zs room matches 5 run fill 37 200 -15 37 200 -12 minecraft:sand
execute if score #zs room matches 5 run fill 36 200 -9 36 200 -9 minecraft:sand
execute if score #zs room matches 5 run setblock 29 200 -15 minecraft:seagrass
execute if score #zs room matches 5 run setblock 34 200 -24 minecraft:seagrass
execute if score #zs room matches 5 run setblock 35 200 -13 minecraft:seagrass
execute if score #zs room matches 5 run setblock 35 200 -12 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 36 200 -26 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 36 200 -21 minecraft:seagrass
execute if score #zs room matches 5 run setblock 36 200 -11 minecraft:seagrass
execute if score #zs room matches 6 positioned 26 201 -34 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned 42 201 -9 run function rlk:room/prop/fo_crates
execute if score #zs room matches 8 positioned 30 201 -26 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned 28 201 -29 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned 23 201 -18 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 32 204 -37 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned 47 201 -8 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 25 201 -37 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 32 201 -16 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 42 201 -6 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 55 202 -4 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 35 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 24 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 24 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 32 201 -20 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 44 201 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 35 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 40 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 26 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 41 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 47 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 34 201 -3 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 35 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 57 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 30 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 54 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 39 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 32 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 33 203 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 21 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 52 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 31 204 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 36 202 -39 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 run setblock 21 209 -15 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 21 209 -14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 21 209 -13 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 21 209 -11 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 22 209 -15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 22 209 -14 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 22 209 -13 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 22 209 -11 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 22 209 -10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 23 209 -15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 23 209 -14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 23 209 -12 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 23 209 -10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 33 209 -30 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 33 209 -29 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 34 209 -30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 34 209 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 35 208 -18 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 35 208 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 38 208 -38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 38 208 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 positioned 23 201 -7 run function rlk:room/prop/fo_tree_b
return 11
