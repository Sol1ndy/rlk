# 구역 건설 (first1_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -1 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -1 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -40 19 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -21 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -39 19 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 0 209 -39 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -39 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -39 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -5 200 -34 -1 200 -32 minecraft:gravel
execute if score #zs room matches 4 run fill -9 200 -26 -5 200 -24 minecraft:moss_block
execute if score #zs room matches 4 run fill 6 200 -26 8 200 -24 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -20 209 -38 -20 210 -36 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 -36 -20 210 -33 minecraft:calcite
execute if score #zs room matches 4 run fill -20 210 -29 -20 210 -26 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 204 -37 -20 204 -34 minecraft:diorite
execute if score #zs room matches 4 run fill -20 203 -33 -20 203 -30 minecraft:calcite
execute if score #zs room matches 4 run fill -4 201 -40 -2 201 -40 minecraft:calcite
execute if score #zs room matches 4 run fill -8 207 -40 -4 207 -40 minecraft:diorite
execute if score #zs room matches 4 run fill -12 210 -40 -10 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -9 209 -40 -6 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -6 201 -40 -3 204 -40 minecraft:calcite
execute if score #zs room matches 4 run fill -4 209 -21 -3 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -16 210 -21 -11 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -14 207 -21 -9 210 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 13 210 -40 16 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 7 201 -40 8 202 -40 minecraft:diorite
execute if score #zs room matches 4 run fill 0 210 -40 4 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 13 202 -40 17 203 -40 minecraft:calcite
execute if score #zs room matches 4 run fill 13 206 -40 17 206 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 16 207 -21 17 207 -21 minecraft:diorite
execute if score #zs room matches 4 run fill 5 210 -21 7 210 -21 minecraft:diorite
execute if score #zs room matches 4 run fill 4 202 -21 9 202 -21 minecraft:diorite
execute if score #zs room matches 4 run fill 7 203 -21 9 205 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 5 210 -21 6 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -40 39 210 -37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 203 -35 39 203 -35 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 209 -39 39 210 -37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 24 210 -40 24 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 204 -40 20 204 -40 minecraft:diorite
execute if score #zs room matches 4 run fill 21 210 -40 22 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 25 205 -40 30 206 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 22 206 -21 26 206 -21 minecraft:diorite
execute if score #zs room matches 4 run fill 31 210 -21 33 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 21 210 -21 24 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -39 19 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -39 38 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -19 201 -36 -19 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -35 -17 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -34 -17 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -33 -16 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -32 -15 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -32 5 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -32 20 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -32 38 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -31 -14 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -31 1 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -31 15 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -31 20 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -30 17 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -29 -13 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -29 5 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -28 -16 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -27 3 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -27 16 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -34 -18 201 -28 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -34 -18 202 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -33 -17 201 -22 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -33 -17 202 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -32 -16 201 -29 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -32 -16 202 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -31 17 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -31 17 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -30 16 201 -28 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -30 16 202 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -22 -18 201 -22 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -22 -18 202 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -27 -18 202 -23 minecraft:dirt
execute if score #zs room matches 4 run fill -19 203 -27 -18 203 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -29 3 207 -29 minecraft:calcite
execute if score #zs room matches 4 run fill 2 208 -29 3 208 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -28 2 207 -28 minecraft:calcite
execute if score #zs room matches 4 run fill 2 208 -28 2 208 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -28 3 207 -28 minecraft:diorite
execute if score #zs room matches 4 run fill 3 208 -28 3 208 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 22 186 -32 28 199 -27 minecraft:stone
execute if score #zs room matches 4 run fill 19 186 -29 23 199 -23 minecraft:stone
execute if score #zs room matches 4 run fill 27 186 -29 39 199 -23 minecraft:stone
execute if score #zs room matches 4 run fill 22 186 -28 25 199 -25 minecraft:stone
execute if score #zs room matches 4 run fill 26 186 -28 28 199 -23 minecraft:stone
execute if score #zs room matches 4 run fill 22 186 -26 24 199 -23 minecraft:stone
execute if score #zs room matches 4 run fill 23 186 -31 27 186 -28 minecraft:clay
execute if score #zs room matches 4 run fill 23 187 -31 27 188 -28 minecraft:water
execute if score #zs room matches 4 run fill 23 189 -31 27 201 -28 minecraft:air
execute if score #zs room matches 4 run fill 20 186 -28 22 186 -24 minecraft:clay
execute if score #zs room matches 4 run fill 20 187 -28 22 188 -24 minecraft:water
execute if score #zs room matches 4 run fill 20 189 -28 22 201 -24 minecraft:air
execute if score #zs room matches 4 run fill 28 186 -28 38 186 -24 minecraft:clay
execute if score #zs room matches 4 run fill 28 187 -28 38 188 -24 minecraft:water
execute if score #zs room matches 4 run fill 28 189 -28 38 201 -24 minecraft:air
execute if score #zs room matches 4 run fill 23 186 -27 24 186 -26 minecraft:clay
execute if score #zs room matches 4 run fill 23 187 -27 24 188 -26 minecraft:water
execute if score #zs room matches 4 run fill 23 189 -27 24 201 -26 minecraft:air
execute if score #zs room matches 4 run fill 27 186 -27 27 186 -24 minecraft:clay
execute if score #zs room matches 4 run fill 27 187 -27 27 188 -24 minecraft:water
execute if score #zs room matches 4 run fill 27 189 -27 27 201 -24 minecraft:air
execute if score #zs room matches 4 run fill 23 186 -25 23 186 -24 minecraft:clay
execute if score #zs room matches 4 run fill 23 187 -25 23 188 -24 minecraft:water
execute if score #zs room matches 4 run fill 23 189 -25 23 201 -24 minecraft:air
execute if score #zs room matches 4 run fill -7 199 -33 -1 199 -27 minecraft:clay
execute if score #zs room matches 5 run fill -7 200 -33 -1 200 -27 minecraft:water
execute if score #zs room matches 5 run fill -6 199 -26 -1 199 -26 minecraft:clay
execute if score #zs room matches 5 run fill -6 200 -26 -1 200 -26 minecraft:water
execute if score #zs room matches 5 run fill 2 199 -25 3 199 -22 minecraft:clay
execute if score #zs room matches 5 run fill 2 200 -25 3 200 -22 minecraft:water
execute if score #zs room matches 5 run fill 1 199 -24 1 199 -22 minecraft:clay
execute if score #zs room matches 5 run fill 1 200 -24 1 200 -22 minecraft:water
execute if score #zs room matches 5 run fill -8 200 -33 -8 200 -26 minecraft:sand
execute if score #zs room matches 5 run fill 0 200 -33 0 200 -22 minecraft:sand
execute if score #zs room matches 5 run fill -7 200 -26 -7 200 -25 minecraft:sand
execute if score #zs room matches 5 run fill 1 200 -26 1 200 -25 minecraft:sand
execute if score #zs room matches 5 run fill -6 200 -25 -1 200 -25 minecraft:sand
execute if score #zs room matches 5 run setblock -7 200 -27 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -6 200 -30 minecraft:seagrass
execute if score #zs room matches 5 run setblock -6 200 -27 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -6 200 -26 minecraft:seagrass
execute if score #zs room matches 5 run setblock -5 200 -33 minecraft:seagrass
execute if score #zs room matches 5 run setblock -4 200 -29 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -4 200 -26 minecraft:seagrass
execute if score #zs room matches 6 positioned -13 201 -26 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned -11 201 -30 run function rlk:room/prop/fo_rock
execute if score #zs room matches 8 positioned -19 201 -39 run function rlk:room/prop/fo_rock
execute if score #zs room matches 8 positioned -19 203 -33 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 8 positioned -14 202 -29 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned -11 201 -23 run function rlk:room/prop/fo_rock
execute if score #zs room matches 8 positioned 38 202 -32 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 8 positioned 33 201 -33 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned 16 201 -33 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 8 positioned 27 201 -32 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 8 positioned 19 201 -34 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 8 positioned 35 202 -32 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 8 positioned -6 201 -22 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned 26 201 -24 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned 28 201 -36 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -14 201 -24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 35 201 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 1 201 -35 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -18 201 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 11 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 37 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 37 201 -24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 23 201 -32 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 19 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 9 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 37 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 23 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 36 201 -36 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 6 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 30 201 -30 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -7 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 29 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -8 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 15 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 35 201 -35 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -15 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 27 201 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 30 201 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 run setblock 2 209 -28 minecraft:birch_leaves[persistent=true] keep
return 9
