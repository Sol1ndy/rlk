# 구역 건설 (normal7_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -1 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -20 19 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -20 19 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 11 200 -17 15 200 -16 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 6 200 -11 9 200 -9 minecraft:calcite
execute if score #zs room matches 4 run fill 33 200 -18 37 200 -16 minecraft:calcite
execute if score #zs room matches 4 run fill 27 200 -10 29 200 -8 minecraft:calcite
execute if score #zs room matches 4 run fill 0 203 -31 0 205 -30 minecraft:diorite
execute if score #zs room matches 4 run fill 0 209 -38 0 210 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 204 -33 0 205 -31 minecraft:calcite
execute if score #zs room matches 4 run fill 19 201 -35 19 202 -34 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 210 -27 19 210 -23 minecraft:diorite
execute if score #zs room matches 4 run fill 19 202 -29 19 205 -29 minecraft:moss_block
execute if score #zs room matches 4 run fill 12 210 -40 17 210 -40 minecraft:diorite
execute if score #zs room matches 4 run fill 1 201 -40 5 201 -40 minecraft:prismarine
execute if score #zs room matches 4 run fill 11 207 -40 16 210 -40 minecraft:prismarine
execute if score #zs room matches 4 run fill 0 202 -11 0 205 -11 minecraft:calcite
execute if score #zs room matches 4 run fill 0 210 -7 0 210 -7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 208 -12 0 210 -12 minecraft:diorite
execute if score #zs room matches 4 run fill 0 210 -5 0 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 206 -9 0 208 -7 minecraft:diorite
execute if score #zs room matches 4 run fill 0 209 -1 0 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 1 201 -1 3 202 -1 minecraft:diorite
execute if score #zs room matches 4 run fill 5 202 -1 9 202 -1 minecraft:prismarine
execute if score #zs room matches 4 run fill 39 208 -18 39 210 -13 minecraft:diorite
execute if score #zs room matches 4 run fill 39 201 -14 39 201 -10 minecraft:diorite
execute if score #zs room matches 4 run fill 39 210 -15 39 210 -14 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 209 -15 39 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 27 210 -20 32 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 33 209 -20 36 210 -20 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 37 210 -20 38 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 25 210 -20 25 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 36 209 -1 38 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 22 207 -1 25 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 30 209 -1 35 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 16 201 -34 18 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -33 15 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -20 7 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -19 2 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -19 8 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -18 9 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -17 4 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -17 7 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -17 10 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -15 6 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -15 17 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -14 5 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -14 19 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -13 15 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -13 19 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -12 1 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -12 19 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -9 21 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -7 19 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -7 24 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -6 16 201 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -6 26 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -5 18 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -4 27 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -13 16 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 -13 16 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -12 18 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 -12 18 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -9 19 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 -9 19 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -5 24 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 -5 24 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -4 19 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 -4 19 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -4 25 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 -4 25 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -18 1 206 -15 minecraft:calcite
execute if score #zs room matches 5 run fill 1 207 -18 1 207 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -17 6 206 -16 minecraft:calcite
execute if score #zs room matches 5 run fill 5 207 -17 6 207 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -14 1 206 -13 minecraft:diorite
execute if score #zs room matches 5 run fill 1 207 -14 1 207 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -3 36 206 -2 minecraft:diorite
execute if score #zs room matches 5 run fill 31 207 -3 36 207 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 10 186 -28 19 199 -20 minecraft:stone
execute if score #zs room matches 6 run fill 11 186 -27 18 186 -21 minecraft:clay
execute if score #zs room matches 6 run fill 11 187 -27 18 188 -21 minecraft:water
execute if score #zs room matches 6 run fill 11 189 -27 18 201 -21 minecraft:air
execute if score #zs room matches 7 run fill 13 199 -39 14 199 -32 minecraft:clay
execute if score #zs room matches 7 run fill 13 200 -39 14 200 -32 minecraft:water
execute if score #zs room matches 7 run fill 1 199 -36 4 199 -21 minecraft:clay
execute if score #zs room matches 7 run fill 1 200 -36 4 200 -21 minecraft:water
execute if score #zs room matches 7 run fill 5 199 -35 5 199 -22 minecraft:clay
execute if score #zs room matches 7 run fill 5 200 -35 5 200 -22 minecraft:water
execute if score #zs room matches 7 run fill 11 199 -18 19 199 -17 minecraft:clay
execute if score #zs room matches 7 run fill 11 200 -18 19 200 -17 minecraft:water
execute if score #zs room matches 7 run fill 30 199 -11 34 199 -7 minecraft:clay
execute if score #zs room matches 7 run fill 30 200 -11 34 200 -7 minecraft:water
execute if score #zs room matches 7 run fill 29 199 -10 29 199 -8 minecraft:clay
execute if score #zs room matches 7 run fill 29 200 -10 29 200 -8 minecraft:water
execute if score #zs room matches 7 run fill 35 199 -10 35 199 -8 minecraft:clay
execute if score #zs room matches 7 run fill 35 200 -10 35 200 -8 minecraft:water
execute if score #zs room matches 7 run fill 4 199 -9 5 199 -7 minecraft:clay
execute if score #zs room matches 7 run fill 4 200 -9 5 200 -7 minecraft:water
execute if score #zs room matches 7 run fill 3 199 -8 3 199 -7 minecraft:clay
execute if score #zs room matches 7 run fill 3 200 -8 3 200 -7 minecraft:water
execute if score #zs room matches 7 run fill 1 200 -37 5 200 -37 minecraft:sand
execute if score #zs room matches 7 run fill 5 200 -36 6 200 -36 minecraft:sand
execute if score #zs room matches 7 run fill 6 200 -35 6 200 -21 minecraft:sand
execute if score #zs room matches 7 run fill 5 200 -21 5 200 -21 minecraft:sand
execute if score #zs room matches 7 run fill 1 200 -20 2 200 -20 minecraft:sand
execute if score #zs room matches 7 run fill 31 200 -12 32 200 -12 minecraft:sand
execute if score #zs room matches 7 run fill 28 200 -11 29 200 -11 minecraft:sand
execute if score #zs room matches 7 run fill 35 200 -11 35 200 -11 minecraft:sand
execute if score #zs room matches 7 run fill 28 200 -10 28 200 -9 minecraft:sand
execute if score #zs room matches 7 run fill 2 200 -8 2 200 -8 minecraft:sand
execute if score #zs room matches 7 run fill 36 200 -8 36 200 -7 minecraft:sand
execute if score #zs room matches 7 run fill 28 200 -7 28 200 -7 minecraft:sand
execute if score #zs room matches 7 run fill 2 200 -6 3 200 -6 minecraft:sand
execute if score #zs room matches 7 run fill 29 200 -6 31 200 -6 minecraft:sand
execute if score #zs room matches 7 run fill 33 200 -6 33 200 -6 minecraft:sand
execute if score #zs room matches 7 run fill 35 200 -6 35 200 -6 minecraft:sand
execute if score #zs room matches 7 run setblock 1 200 -33 minecraft:seagrass
execute if score #zs room matches 7 run setblock 1 200 -24 minecraft:seagrass
execute if score #zs room matches 7 run setblock 2 200 -32 minecraft:seagrass
execute if score #zs room matches 7 run setblock 2 200 -31 minecraft:seagrass
execute if score #zs room matches 7 run setblock 2 200 -30 minecraft:seagrass
execute if score #zs room matches 7 run setblock 3 200 -35 minecraft:seagrass
execute if score #zs room matches 7 run setblock 3 200 -34 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 7 run setblock 3 200 -24 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 7 run setblock 3 200 -8 minecraft:seagrass
execute if score #zs room matches 7 run setblock 4 200 -36 minecraft:seagrass
execute if score #zs room matches 7 run setblock 4 200 -21 minecraft:seagrass
execute if score #zs room matches 7 run setblock 5 200 -24 minecraft:seagrass
execute if score #zs room matches 7 run setblock 12 200 -18 minecraft:seagrass
execute if score #zs room matches 7 run setblock 13 200 -39 minecraft:seagrass
execute if score #zs room matches 7 run setblock 13 200 -35 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 7 run setblock 15 200 -17 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 7 run setblock 18 200 -17 minecraft:seagrass
execute if score #zs room matches 7 run setblock 19 200 -17 minecraft:seagrass
execute if score #zs room matches 7 run setblock 31 200 -9 minecraft:seagrass
execute if score #zs room matches 7 run setblock 33 200 -8 minecraft:seagrass
execute if score #zs room matches 7 run setblock 34 200 -8 minecraft:seagrass
execute if score #zs room matches 7 positioned 14 201 -29 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned 16 203 -7 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 8 201 -35 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 1 201 -5 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned 21 203 -5 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 7 positioned 16 202 -31 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 22 201 -16 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 7 positioned 37 201 -12 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned 16 203 -13 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 9 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 22 202 -6 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 32 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 17 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 12 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 10 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 17 201 -39 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 21 203 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 35 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 36 201 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 16 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 27 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 32 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 37 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 12 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 38 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 13 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 5 202 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 32 201 -5 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 14 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 22 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 run setblock 1 208 -18 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 1 208 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 1 208 -15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 1 208 -13 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 5 208 -17 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 5 208 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 6 208 -16 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 31 208 -2 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 33 208 -3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 33 208 -2 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 35 208 -3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 36 208 -3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned 8 201 -25 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 8 positioned 9 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 13 201 -25 run function rlk:room/prop/p_grass
return 8
