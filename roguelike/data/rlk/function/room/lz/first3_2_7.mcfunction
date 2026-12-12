# 구역 건설 (first3_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 39 -1 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 38 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 19 minecraft:air
execute if score #zs room matches 3 run fill 1 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 20 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 0 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 10 200 30 14 200 31 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 7 200 27 10 200 29 minecraft:calcite
execute if score #zs room matches 4 run fill -16 200 33 -12 200 35 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 4 200 4 5 200 5 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 6 200 26 9 200 28 minecraft:moss_block
execute if score #zs room matches 4 run fill 7 200 7 9 200 8 minecraft:gravel
execute if score #zs room matches 4 run fill -3 200 29 1 200 30 minecraft:gravel
execute if score #zs room matches 4 run fill -5 200 28 -2 200 29 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 6 200 29 8 200 32 minecraft:gravel
execute if score #zs room matches 4 run fill 1 200 25 4 200 28 minecraft:calcite
execute if score #zs room matches 4 run fill -3 200 28 1 200 31 minecraft:gravel
execute if score #zs room matches 4 run fill -20 203 23 -20 205 28 minecraft:diorite
execute if score #zs room matches 4 run fill -20 204 23 -20 204 27 minecraft:calcite
execute if score #zs room matches 4 run fill -20 210 23 -20 210 27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 202 29 -20 205 29 minecraft:calcite
execute if score #zs room matches 4 run fill -17 209 20 -13 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -11 210 20 -7 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -19 203 20 -19 205 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -5 210 20 -4 210 20 minecraft:prismarine
execute if score #zs room matches 4 run fill -18 207 39 -14 208 39 minecraft:calcite
execute if score #zs room matches 4 run fill -13 202 39 -13 205 39 minecraft:diorite
execute if score #zs room matches 4 run fill -9 205 39 -8 205 39 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -10 208 39 -7 210 39 minecraft:diorite
execute if score #zs room matches 4 run fill 0 210 5 0 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 9 0 210 13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 0 0 210 5 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 210 4 19 210 4 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 12 19 209 13 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 206 8 19 206 8 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 205 7 19 205 10 minecraft:diorite
execute if score #zs room matches 4 run fill 19 208 4 19 210 4 minecraft:calcite
execute if score #zs room matches 4 run fill 19 209 15 19 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 9 209 0 10 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 0 2 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 5 206 0 10 206 0 minecraft:diorite
execute if score #zs room matches 4 run fill 2 208 0 5 210 0 minecraft:calcite
execute if score #zs room matches 4 run fill 8 205 0 12 207 0 minecraft:calcite
execute if score #zs room matches 4 run fill 1 208 0 5 209 0 minecraft:diorite
execute if score #zs room matches 4 run fill 19 209 28 19 210 33 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 202 31 19 203 36 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 208 23 19 210 23 minecraft:moss_block
execute if score #zs room matches 4 run fill 13 209 39 15 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 10 204 39 13 207 39 minecraft:diorite
execute if score #zs room matches 4 run fill 8 208 39 13 209 39 minecraft:diorite
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 39 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 21 -1 210 38 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 20 18 210 38 minecraft:air
execute if score #zs room matches 4 run fill 15 201 1 15 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 7 16 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 8 14 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 8 18 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 9 11 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 10 17 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 26 17 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 27 18 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 28 15 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 31 5 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 32 -5 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 32 4 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 33 -4 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 33 18 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 34 -3 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 34 3 201 36 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 34 17 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 35 13 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 37 12 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 38 12 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 1 18 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 1 18 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 7 18 201 7 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 7 18 202 7 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 28 18 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 28 18 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 28 -7 206 29 minecraft:calcite
execute if score #zs room matches 5 run fill -7 207 28 -7 207 29 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 28 -6 206 29 minecraft:diorite
execute if score #zs room matches 5 run fill -6 207 28 -6 207 29 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 23 11 207 24 minecraft:calcite
execute if score #zs room matches 5 run fill 11 208 23 11 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 38 5 207 38 minecraft:calcite
execute if score #zs room matches 5 run fill 3 208 38 5 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 23 12 207 24 minecraft:diorite
execute if score #zs room matches 5 run fill 12 208 23 12 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 38 7 207 38 minecraft:diorite
execute if score #zs room matches 5 run fill 6 208 38 7 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill 12 186 12 19 199 20 minecraft:stone
execute if score #zs room matches 6 run fill -18 186 20 -12 199 25 minecraft:stone
execute if score #zs room matches 6 run fill -18 186 27 -12 199 33 minecraft:stone
execute if score #zs room matches 7 run fill -20 186 34 -10 199 39 minecraft:stone
execute if score #zs room matches 7 run fill 13 186 13 18 186 19 minecraft:clay
execute if score #zs room matches 8 run fill 13 187 13 18 188 19 minecraft:water
execute if score #zs room matches 8 run fill 13 189 13 18 201 19 minecraft:air
execute if score #zs room matches 8 run fill -17 186 21 -13 186 24 minecraft:clay
execute if score #zs room matches 8 run fill -17 187 21 -13 188 24 minecraft:water
execute if score #zs room matches 8 run fill -17 189 21 -13 201 24 minecraft:air
execute if score #zs room matches 8 run fill -17 186 28 -13 186 32 minecraft:clay
execute if score #zs room matches 8 run fill -17 187 28 -13 188 32 minecraft:water
execute if score #zs room matches 8 run fill -17 189 28 -13 201 32 minecraft:air
execute if score #zs room matches 9 run fill -19 186 35 -11 186 38 minecraft:clay
execute if score #zs room matches 9 run fill -19 187 35 -11 188 38 minecraft:water
execute if score #zs room matches 9 run fill -19 189 35 -11 201 38 minecraft:air
execute if score #zs room matches 9 run fill 10 199 1 11 199 2 minecraft:clay
execute if score #zs room matches 9 run fill 10 200 1 11 200 2 minecraft:water
execute if score #zs room matches 9 run fill 9 199 3 10 199 6 minecraft:clay
execute if score #zs room matches 9 run fill 9 200 3 10 200 6 minecraft:water
execute if score #zs room matches 9 run fill 10 199 7 11 199 8 minecraft:clay
execute if score #zs room matches 9 run fill 10 200 7 11 200 8 minecraft:water
execute if score #zs room matches 9 run fill 6 199 14 10 199 16 minecraft:clay
execute if score #zs room matches 9 run fill 6 200 14 10 200 16 minecraft:water
execute if score #zs room matches 9 run fill -5 199 21 -3 199 21 minecraft:clay
execute if score #zs room matches 9 run fill -5 200 21 -3 200 21 minecraft:water
execute if score #zs room matches 9 run fill -5 199 24 -3 199 26 minecraft:clay
execute if score #zs room matches 9 run fill -5 200 24 -3 200 26 minecraft:water
execute if score #zs room matches 9 run fill 4 199 26 5 199 30 minecraft:clay
execute if score #zs room matches 9 run fill 4 200 26 5 200 30 minecraft:water
execute if score #zs room matches 9 run fill 3 199 27 3 199 29 minecraft:clay
execute if score #zs room matches 9 run fill 3 200 27 3 200 29 minecraft:water
execute if score #zs room matches 9 run fill -6 200 22 -4 200 23 minecraft:spruce_planks
execute if score #zs room matches 9 run fill 8 200 13 10 200 13 minecraft:sand
execute if score #zs room matches 9 run fill 5 200 17 6 200 17 minecraft:sand
execute if score #zs room matches 9 run fill 9 200 17 10 200 17 minecraft:sand
execute if score #zs room matches 9 run fill 3 200 25 6 200 25 minecraft:sand
execute if score #zs room matches 9 run fill 3 200 26 3 200 26 minecraft:sand
execute if score #zs room matches 9 run fill 2 200 28 2 200 28 minecraft:sand
execute if score #zs room matches 9 run fill 2 200 30 2 200 30 minecraft:sand
execute if score #zs room matches 9 run setblock -3 200 24 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 9 run setblock -3 200 26 minecraft:seagrass
execute if score #zs room matches 9 run setblock 11 200 7 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 9 positioned -1 201 23 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 16 202 7 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned 18 203 6 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 15 202 10 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -2 201 29 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned 9 202 36 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -8 202 38 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned 18 201 23 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 1 201 1 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned 4 201 20 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned -10 201 36 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -8 202 35 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -8 201 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -18 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 4 201 19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 13 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 1 201 20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 15 202 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 10 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 7 202 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 8 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 18 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 4 201 19 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -1 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -15 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 10 202 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -18 201 24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 5 202 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 4 202 33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 3 201 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 16 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 run setblock -7 208 29 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -6 208 29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 3 209 38 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 4 209 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 7 209 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 11 209 23 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 11 209 24 minecraft:short_grass keep
execute if score #zs room matches 10 positioned 6 201 9 run function rlk:room/prop/fo_tree_b
return 10
