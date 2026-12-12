# 구역 건설 (normal15_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 4 run fill 7 200 -29 8 200 -27 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 200 -25 22 200 -23 minecraft:calcite
execute if score #zs room matches 4 run fill -8 200 -23 -6 200 -22 minecraft:gravel
execute if score #zs room matches 4 run fill 28 200 -33 30 200 -32 minecraft:gravel
execute if score #zs room matches 4 run fill 2 200 -34 4 200 -31 minecraft:gravel
execute if score #zs room matches 4 run fill 14 200 -36 15 200 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 205 -39 -20 208 -37 minecraft:calcite
execute if score #zs room matches 4 run fill -20 210 -32 -20 210 -28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -26 -20 210 -22 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 209 -40 -14 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -18 201 -40 -13 202 -40 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -9 210 -40 -4 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -7 209 -40 -2 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -3 205 -21 -2 207 -21 minecraft:diorite
execute if score #zs room matches 4 run fill -18 209 -21 -16 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -8 201 -21 -6 204 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 5 201 -40 6 201 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 16 201 -40 18 202 -40 minecraft:diorite
execute if score #zs room matches 4 run fill 4 209 -40 7 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 11 207 -40 14 207 -40 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 10 201 -21 14 202 -21 minecraft:diorite
execute if score #zs room matches 4 run fill 4 208 -21 8 208 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 14 210 -21 15 210 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 39 205 -32 39 205 -29 minecraft:diorite
execute if score #zs room matches 4 run fill 39 202 -37 39 202 -32 minecraft:prismarine
execute if score #zs room matches 4 run fill 39 209 -21 39 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -22 39 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 35 209 -40 39 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 33 206 -40 33 206 -40 minecraft:prismarine
execute if score #zs room matches 4 run fill 34 201 -40 39 201 -40 minecraft:diorite
execute if score #zs room matches 4 run fill 25 208 -40 30 210 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 27 210 -21 28 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 26 209 -21 26 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 28 210 -21 33 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 34 202 -21 35 205 -21 minecraft:calcite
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
execute if score #zs room matches 4 run fill -18 201 -30 -8 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -29 -17 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -29 -8 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -28 -18 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -28 -7 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 -28 37 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -27 -9 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -27 30 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -27 38 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -26 -17 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -26 29 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -26 37 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -25 -18 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -25 6 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -25 28 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -24 2 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -24 7 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -23 1 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -23 7 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -23 29 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -29 -12 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 -29 -12 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -28 -17 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -28 -17 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -28 -9 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 -28 -9 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -26 36 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -26 36 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -25 37 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 -25 37 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -24 5 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 -24 5 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -24 31 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -24 31 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -24 38 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -24 38 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -23 2 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -23 2 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -23 6 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -23 6 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -23 30 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -23 30 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -29 -10 207 -28 minecraft:calcite
execute if score #zs room matches 5 run fill -11 208 -29 -10 208 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -28 2 207 -27 minecraft:calcite
execute if score #zs room matches 5 run fill 2 208 -28 2 208 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -26 31 207 -25 minecraft:calcite
execute if score #zs room matches 5 run fill 30 208 -26 31 208 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -24 30 207 -24 minecraft:calcite
execute if score #zs room matches 5 run fill 30 208 -24 30 208 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -39 11 207 -38 minecraft:diorite
execute if score #zs room matches 5 run fill 9 208 -39 11 208 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -28 3 207 -27 minecraft:diorite
execute if score #zs room matches 5 run fill 3 208 -28 3 208 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -25 29 207 -24 minecraft:diorite
execute if score #zs room matches 5 run fill 29 208 -25 29 208 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -11 186 -40 0 199 -32 minecraft:stone
execute if score #zs room matches 6 run fill -20 186 -36 -14 199 -32 minecraft:stone
execute if score #zs room matches 7 run fill -12 186 -36 -10 199 -32 minecraft:stone
execute if score #zs room matches 7 run fill -10 186 -39 -1 186 -33 minecraft:clay
execute if score #zs room matches 7 run fill -10 187 -39 -1 188 -33 minecraft:water
execute if score #zs room matches 7 run fill -10 189 -39 -1 201 -33 minecraft:air
execute if score #zs room matches 7 run fill -19 186 -35 -15 186 -33 minecraft:clay
execute if score #zs room matches 7 run fill -19 187 -35 -15 188 -33 minecraft:water
execute if score #zs room matches 7 run fill -19 189 -35 -15 201 -33 minecraft:air
execute if score #zs room matches 7 run fill -11 186 -35 -11 186 -33 minecraft:clay
execute if score #zs room matches 7 run fill -11 187 -35 -11 188 -33 minecraft:water
execute if score #zs room matches 8 run fill -11 189 -35 -11 201 -33 minecraft:air
execute if score #zs room matches 8 run fill 22 199 -36 23 199 -30 minecraft:clay
execute if score #zs room matches 8 run fill 22 200 -36 23 200 -30 minecraft:water
execute if score #zs room matches 8 run fill 15 199 -33 16 199 -31 minecraft:clay
execute if score #zs room matches 8 run fill 15 200 -33 16 200 -31 minecraft:water
execute if score #zs room matches 8 run fill 32 199 -32 38 199 -31 minecraft:clay
execute if score #zs room matches 8 run fill 32 200 -32 38 200 -31 minecraft:water
execute if score #zs room matches 8 run fill -7 199 -30 -1 199 -29 minecraft:clay
execute if score #zs room matches 8 run fill -7 200 -30 -1 200 -29 minecraft:water
execute if score #zs room matches 8 run fill 33 199 -30 38 199 -30 minecraft:clay
execute if score #zs room matches 8 run fill 33 200 -30 38 200 -30 minecraft:water
execute if score #zs room matches 8 run fill 23 199 -29 24 199 -26 minecraft:clay
execute if score #zs room matches 8 run fill 23 200 -29 24 200 -26 minecraft:water
execute if score #zs room matches 8 run fill -6 199 -28 -1 199 -27 minecraft:clay
execute if score #zs room matches 8 run fill -6 200 -28 -1 200 -27 minecraft:water
execute if score #zs room matches 8 run fill -4 199 -26 -1 199 -22 minecraft:clay
execute if score #zs room matches 8 run fill -4 200 -26 -1 200 -22 minecraft:water
execute if score #zs room matches 8 run fill 22 199 -25 23 199 -22 minecraft:clay
execute if score #zs room matches 8 run fill 22 200 -25 23 200 -22 minecraft:water
execute if score #zs room matches 8 run fill 16 200 -34 17 200 -34 minecraft:sand
execute if score #zs room matches 8 run fill 17 200 -32 17 200 -32 minecraft:sand
execute if score #zs room matches 8 run fill 31 200 -32 31 200 -30 minecraft:sand
execute if score #zs room matches 8 run fill 0 200 -30 0 200 -22 minecraft:sand
execute if score #zs room matches 8 run fill 15 200 -30 15 200 -30 minecraft:sand
execute if score #zs room matches 8 run fill 32 200 -30 32 200 -29 minecraft:sand
execute if score #zs room matches 8 run fill 33 200 -29 38 200 -29 minecraft:sand
execute if score #zs room matches 8 run setblock -7 200 -29 minecraft:seagrass
execute if score #zs room matches 8 run setblock -6 200 -29 minecraft:seagrass
execute if score #zs room matches 8 run setblock -4 200 -25 minecraft:seagrass
execute if score #zs room matches 8 run setblock -4 200 -23 minecraft:seagrass
execute if score #zs room matches 8 run setblock -3 200 -28 minecraft:seagrass
execute if score #zs room matches 8 run setblock -2 200 -27 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 8 run setblock -2 200 -24 minecraft:seagrass
execute if score #zs room matches 8 run setblock -1 200 -29 minecraft:seagrass
execute if score #zs room matches 8 run setblock 16 200 -33 minecraft:seagrass
execute if score #zs room matches 8 run setblock 16 200 -31 minecraft:seagrass
execute if score #zs room matches 8 run setblock 22 200 -25 minecraft:seagrass
execute if score #zs room matches 8 run setblock 22 200 -22 minecraft:seagrass
execute if score #zs room matches 8 run setblock 23 200 -23 minecraft:seagrass
execute if score #zs room matches 8 run setblock 24 200 -28 minecraft:seagrass
execute if score #zs room matches 8 run setblock 34 200 -30 minecraft:seagrass
execute if score #zs room matches 8 run setblock 36 200 -31 minecraft:seagrass
execute if score #zs room matches 8 positioned 2 201 -32 run function rlk:room/prop/fo_rock
execute if score #zs room matches 8 positioned -16 203 -29 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 8 positioned 11 201 -35 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 8 positioned -13 201 -36 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned -16 201 -36 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 8 positioned -17 201 -32 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned 9 201 -25 run function rlk:room/prop/fo_bench
execute if score #zs room matches 8 positioned -8 201 -32 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 8 positioned 2 201 -35 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 8 positioned 26 201 -25 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned 15 201 -36 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned 37 203 -24 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 8 positioned 21 201 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -12 202 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -7 201 -37 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 24 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 5 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 33 201 -39 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 28 201 -33 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 36 201 -36 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 37 203 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 8 201 -29 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 30 201 -30 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -7 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -10 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 9 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 20 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -10 202 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -13 201 -24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 27 201 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 17 201 -37 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 8 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 9 201 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 7 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 8 201 -26 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -5 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -15 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 run setblock -11 209 -28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -10 209 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 2 209 -27 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 3 209 -27 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 9 209 -39 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 9 209 -38 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 10 209 -38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 11 209 -39 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 11 209 -38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 29 209 -25 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 29 209 -24 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 30 209 -24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 31 209 -26 minecraft:short_grass keep
execute if score #zs room matches 9 positioned 16 201 -27 run function rlk:room/prop/fo_tree
execute if score #zs room matches 9 positioned 19 201 -26 run function rlk:room/prop/fo_tree_b
return 9
