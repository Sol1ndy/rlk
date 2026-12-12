# 구역 건설 (levelup5_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 39 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 40 -1 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 40 -20 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 40 -1 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 59 -2 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 40 -2 208 58 minecraft:air
execute if score #zs room matches 2 run fill -19 209 40 -2 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 21 18 208 38 minecraft:air
execute if score #zs room matches 3 run fill 0 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 16 200 31 17 200 32 minecraft:gravel
execute if score #zs room matches 4 run fill -3 200 53 -2 200 55 minecraft:gravel
execute if score #zs room matches 4 run fill 9 200 22 11 200 24 minecraft:calcite
execute if score #zs room matches 4 run fill -12 200 21 -10 200 22 minecraft:gravel
execute if score #zs room matches 4 run fill -12 200 36 -9 200 38 minecraft:gravel
execute if score #zs room matches 4 run fill -2 200 26 0 200 29 minecraft:moss_block
execute if score #zs room matches 4 run fill -11 200 27 -9 200 30 minecraft:calcite
execute if score #zs room matches 4 run fill -10 200 40 -7 200 43 minecraft:moss_block
execute if score #zs room matches 4 run fill -6 200 50 -5 200 53 minecraft:gravel
execute if score #zs room matches 4 run fill -10 200 35 -8 200 38 minecraft:gravel
execute if score #zs room matches 4 run fill -20 209 20 -20 209 22 minecraft:diorite
execute if score #zs room matches 4 run fill -20 209 30 -20 210 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 202 34 -20 203 39 minecraft:diorite
execute if score #zs room matches 4 run fill -20 209 29 -20 210 30 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 38 -20 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -9 210 20 -9 210 20 minecraft:calcite
execute if score #zs room matches 4 run fill -18 201 20 -14 203 20 minecraft:calcite
execute if score #zs room matches 4 run fill -18 204 20 -13 206 20 minecraft:diorite
execute if score #zs room matches 4 run fill -13 210 20 -13 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -18 203 20 -17 203 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 207 55 -20 209 56 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 208 45 -20 210 49 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 204 51 -20 205 53 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 208 42 -20 209 43 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 210 47 -1 210 48 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 210 57 -1 210 57 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 209 51 -1 210 52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 207 47 -1 210 49 minecraft:diorite
execute if score #zs room matches 4 run fill -1 209 47 -1 210 51 minecraft:calcite
execute if score #zs room matches 4 run fill -19 207 59 -18 208 59 minecraft:diorite
execute if score #zs room matches 4 run fill -15 206 59 -15 207 59 minecraft:prismarine
execute if score #zs room matches 4 run fill -10 209 59 -8 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 207 59 -17 208 59 minecraft:diorite
execute if score #zs room matches 4 run fill -18 209 59 -16 209 59 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 206 22 19 207 25 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 204 37 19 206 37 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 210 23 19 210 26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 27 19 210 31 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 3 210 20 7 210 20 minecraft:diorite
execute if score #zs room matches 4 run fill 9 205 20 12 206 20 minecraft:diorite
execute if score #zs room matches 4 run fill 7 209 20 12 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 208 20 13 210 20 minecraft:calcite
execute if score #zs room matches 4 run fill 3 207 39 8 208 39 minecraft:diorite
execute if score #zs room matches 4 run fill 9 210 39 14 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 39 2 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 14 210 39 14 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 15 207 39 16 210 39 minecraft:prismarine
execute if score #zs room matches 4 run fill 7 207 39 7 210 39 minecraft:calcite
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 21 -1 210 39 minecraft:air
execute if score #zs room matches 4 run fill -20 210 40 -20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 40 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 59 -2 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 40 -2 210 58 minecraft:air
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 21 18 210 38 minecraft:air
execute if score #zs room matches 4 run fill -3 201 29 -3 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 30 -4 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 30 2 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 31 -5 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 31 3 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 31 10 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 32 7 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 32 11 201 36 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 33 3 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 34 -4 201 36 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 34 2 201 36 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 34 6 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 35 5 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 36 -2 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 36 1 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 37 -1 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 37 14 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 38 6 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 38 13 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 44 -16 201 50 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 46 -15 201 48 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 50 -17 201 50 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 51 -18 201 51 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 51 -13 201 53 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 52 -14 201 53 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 52 -11 201 53 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 53 -17 201 55 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 54 -18 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 54 -16 201 54 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 54 -11 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 55 -19 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 31 1 201 35 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 31 1 202 35 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 33 -4 201 33 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 33 -4 202 33 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 33 2 201 33 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 33 2 202 33 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 33 10 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 33 10 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 34 7 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 34 7 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 35 6 201 37 minecraft:dirt
execute if score #zs room matches 4 run fill 6 202 35 6 202 37 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 36 -1 201 36 minecraft:dirt
execute if score #zs room matches 4 run fill -1 202 36 -1 202 36 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 37 11 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill 11 202 37 11 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 46 -17 201 49 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 46 -17 202 49 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 54 -12 201 58 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 54 -12 202 58 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 55 -16 201 58 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 55 -16 202 58 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 56 -17 201 58 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 56 -17 202 58 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 25 11 207 27 minecraft:calcite
execute if score #zs room matches 4 run fill 11 208 25 11 208 27 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 26 10 207 27 minecraft:calcite
execute if score #zs room matches 4 run fill 10 208 26 10 208 27 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 26 12 207 26 minecraft:calcite
execute if score #zs room matches 4 run fill 12 208 26 12 208 26 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 33 5 207 33 minecraft:calcite
execute if score #zs room matches 4 run fill 4 208 33 5 208 33 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 42 -17 207 45 minecraft:calcite
execute if score #zs room matches 4 run fill -19 208 42 -17 208 45 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 25 12 207 25 minecraft:diorite
execute if score #zs room matches 4 run fill 12 208 25 12 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 34 5 207 34 minecraft:diorite
execute if score #zs room matches 4 run fill 4 208 34 5 208 34 minecraft:podzol
execute if score #zs room matches 4 run fill -1 186 20 5 199 28 minecraft:stone
execute if score #zs room matches 4 run fill -9 186 39 -3 199 44 minecraft:stone
execute if score #zs room matches 4 run fill -11 186 42 -8 199 50 minecraft:stone
execute if score #zs room matches 4 run fill -9 186 43 -6 199 51 minecraft:stone
execute if score #zs room matches 4 run fill -7 186 46 -3 199 51 minecraft:stone
execute if score #zs room matches 4 run fill -9 186 53 -3 199 59 minecraft:stone
execute if score #zs room matches 4 run fill 0 186 21 4 186 27 minecraft:clay
execute if score #zs room matches 4 run fill 0 187 21 4 188 27 minecraft:water
execute if score #zs room matches 4 run fill 0 189 21 4 201 27 minecraft:air
execute if score #zs room matches 4 run fill -8 186 40 -4 186 43 minecraft:clay
execute if score #zs room matches 4 run fill -8 187 40 -4 188 43 minecraft:water
execute if score #zs room matches 4 run fill -8 189 40 -4 201 43 minecraft:air
execute if score #zs room matches 4 run fill -10 186 43 -9 186 49 minecraft:clay
execute if score #zs room matches 4 run fill -10 187 43 -9 188 49 minecraft:water
execute if score #zs room matches 4 run fill -10 189 43 -9 201 49 minecraft:air
execute if score #zs room matches 4 run fill -8 186 44 -7 186 50 minecraft:clay
execute if score #zs room matches 4 run fill -8 187 44 -7 188 50 minecraft:water
execute if score #zs room matches 4 run fill -8 189 44 -7 201 50 minecraft:air
execute if score #zs room matches 4 run fill -6 186 47 -4 186 50 minecraft:clay
execute if score #zs room matches 4 run fill -6 187 47 -4 188 50 minecraft:water
execute if score #zs room matches 4 run fill -6 189 47 -4 201 50 minecraft:air
execute if score #zs room matches 4 run fill -8 186 54 -4 186 58 minecraft:clay
execute if score #zs room matches 4 run fill -8 187 54 -4 188 58 minecraft:water
execute if score #zs room matches 4 run fill -8 189 54 -4 201 58 minecraft:air
execute if score #zs room matches 4 run fill 7 199 29 9 199 30 minecraft:clay
execute if score #zs room matches 4 run fill 7 200 29 9 200 30 minecraft:water
execute if score #zs room matches 4 run fill 13 199 29 15 199 31 minecraft:clay
execute if score #zs room matches 4 run fill 13 200 29 15 200 31 minecraft:water
execute if score #zs room matches 4 run fill 7 199 31 7 199 31 minecraft:clay
execute if score #zs room matches 4 run fill 7 200 31 7 200 31 minecraft:water
execute if score #zs room matches 4 run fill 12 199 32 14 199 35 minecraft:clay
execute if score #zs room matches 4 run fill 12 200 32 14 200 35 minecraft:water
execute if score #zs room matches 4 run fill -11 199 35 -7 199 36 minecraft:clay
execute if score #zs room matches 4 run fill -11 200 35 -7 200 36 minecraft:water
execute if score #zs room matches 4 run fill -6 199 36 -5 199 37 minecraft:clay
execute if score #zs room matches 4 run fill -6 200 36 -5 200 37 minecraft:water
execute if score #zs room matches 4 run fill -10 199 37 -7 199 37 minecraft:clay
execute if score #zs room matches 4 run fill -10 200 37 -7 200 37 minecraft:water
execute if score #zs room matches 4 run fill -14 199 47 -14 199 51 minecraft:clay
execute if score #zs room matches 4 run fill -14 200 47 -14 200 51 minecraft:water
execute if score #zs room matches 4 run fill -15 199 49 -15 199 51 minecraft:clay
execute if score #zs room matches 4 run fill -15 200 49 -15 200 51 minecraft:water
execute if score #zs room matches 4 run fill -17 199 51 -16 199 51 minecraft:clay
execute if score #zs room matches 4 run fill -17 200 51 -16 200 51 minecraft:water
execute if score #zs room matches 4 run fill -19 199 52 -17 199 52 minecraft:clay
execute if score #zs room matches 4 run fill -19 200 52 -17 200 52 minecraft:water
execute if score #zs room matches 4 run fill -19 199 53 -18 199 53 minecraft:clay
execute if score #zs room matches 4 run fill -19 200 53 -18 200 53 minecraft:water
execute if score #zs room matches 4 run fill 7 200 28 7 200 28 minecraft:sand
execute if score #zs room matches 4 run fill 10 200 29 10 200 30 minecraft:sand
execute if score #zs room matches 4 run fill 6 200 31 6 200 31 minecraft:sand
execute if score #zs room matches 4 run fill -12 200 35 -12 200 37 minecraft:sand
execute if score #zs room matches 4 run fill -6 200 35 -6 200 35 minecraft:sand
execute if score #zs room matches 4 run fill -11 200 37 -11 200 37 minecraft:sand
execute if score #zs room matches 4 run fill -4 200 37 -4 200 37 minecraft:sand
execute if score #zs room matches 4 run fill -14 200 46 -13 200 46 minecraft:sand
execute if score #zs room matches 4 run fill -13 200 47 -13 200 50 minecraft:sand
execute if score #zs room matches 4 run fill -19 200 54 -19 200 54 minecraft:sand
execute if score #zs room matches 4 run setblock -17 200 51 minecraft:seagrass
execute if score #zs room matches 4 run setblock -15 200 50 minecraft:seagrass
execute if score #zs room matches 4 run setblock -14 200 49 minecraft:seagrass
execute if score #zs room matches 4 run setblock -14 200 51 minecraft:seagrass
execute if score #zs room matches 4 run setblock -10 200 37 minecraft:seagrass
execute if score #zs room matches 4 run setblock -9 200 37 minecraft:seagrass
execute if score #zs room matches 4 run setblock -8 200 35 minecraft:seagrass
execute if score #zs room matches 4 run setblock -7 200 37 minecraft:seagrass
execute if score #zs room matches 4 run setblock 8 200 29 minecraft:seagrass
execute if score #zs room matches 4 run setblock 13 200 29 minecraft:seagrass
execute if score #zs room matches 4 run setblock 13 200 31 minecraft:seagrass
execute if score #zs room matches 4 run setblock 14 200 31 minecraft:seagrass
execute if score #zs room matches 4 run setblock 15 200 29 minecraft:seagrass
execute if score #zs room matches 5 positioned -11 201 44 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -13 203 56 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned -16 203 56 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned 8 201 21 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned -14 201 36 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 9 positioned -3 202 30 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned -4 201 25 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 9 positioned 5 201 24 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned -8 201 51 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned 16 201 24 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -9 201 58 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -4 201 39 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned 17 201 32 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned -13 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 9 203 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -1 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -6 201 42 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -19 201 27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -13 201 48 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -11 201 42 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 17 201 28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -10 201 47 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 3 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 4 201 28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -9 201 54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -3 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 5 201 21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -8 201 43 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -5 201 38 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 13 202 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -2 203 34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -16 202 44 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -14 201 36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -10 201 46 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -11 201 29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -12 201 47 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -8 201 28 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -8 201 54 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -4 201 54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 17 201 36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 run setblock -19 209 42 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -19 209 43 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -19 209 44 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -19 209 45 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -18 209 43 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -18 209 44 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -17 209 42 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -17 209 44 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -17 209 45 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 4 209 34 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 5 209 34 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 10 209 26 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 10 209 27 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 11 209 25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 11 209 26 minecraft:birch_leaves[persistent=true] keep
return 10
