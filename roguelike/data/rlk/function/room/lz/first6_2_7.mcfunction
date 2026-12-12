# 구역 건설 (first6_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 42 200 -13 43 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 22 200 -15 24 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 46 200 -3 48 200 -2 minecraft:moss_block
execute if score #zs room matches 4 run fill 56 200 -5 58 200 -4 minecraft:calcite
execute if score #zs room matches 4 run fill 21 200 1 25 200 4 minecraft:gravel
execute if score #zs room matches 4 run fill 37 200 -13 39 200 -12 minecraft:calcite
execute if score #zs room matches 4 run fill 34 200 -1 36 200 2 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 54 200 -7 57 200 -6 minecraft:calcite
execute if score #zs room matches 4 run fill 20 210 -17 20 210 -17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 -17 20 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 206 -10 20 208 -8 minecraft:moss_block
execute if score #zs room matches 4 run fill 23 210 -20 26 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 25 209 -20 26 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 33 206 -20 36 206 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 34 202 -20 34 204 -20 minecraft:calcite
execute if score #zs room matches 4 run fill 26 210 -20 31 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 208 13 20 209 15 minecraft:calcite
execute if score #zs room matches 4 run fill 20 202 13 20 203 13 minecraft:diorite
execute if score #zs room matches 4 run fill 20 209 0 20 210 3 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 207 2 20 209 4 minecraft:calcite
execute if score #zs room matches 4 run fill 39 209 4 39 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 16 39 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 206 18 39 209 18 minecraft:prismarine
execute if score #zs room matches 4 run fill 39 209 15 39 210 19 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 39 209 16 39 210 17 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 210 4 39 210 7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 27 204 19 32 205 19 minecraft:calcite
execute if score #zs room matches 4 run fill 21 201 19 24 202 19 minecraft:diorite
execute if score #zs room matches 4 run fill 35 207 19 36 209 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 25 202 19 28 205 19 minecraft:diorite
execute if score #zs room matches 4 run fill 59 206 -13 59 207 -11 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 203 -4 59 204 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 59 204 -20 59 207 -19 minecraft:calcite
execute if score #zs room matches 4 run fill 55 204 -20 58 204 -20 minecraft:calcite
execute if score #zs room matches 4 run fill 44 209 -20 47 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 42 205 -20 42 207 -20 minecraft:prismarine
execute if score #zs room matches 4 run fill 43 209 -20 43 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 49 201 -1 49 203 -1 minecraft:diorite
execute if score #zs room matches 4 run fill 40 208 -1 43 210 -1 minecraft:diorite
execute if score #zs room matches 4 run fill 53 205 -1 53 208 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 0 38 210 18 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 53 201 -12 58 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -11 54 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 -9 58 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -5 32 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -4 25 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -4 33 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -2 31 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 -1 25 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 8 31 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 9 27 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 9 31 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 12 30 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 13 30 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 17 26 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 16 24 201 16 minecraft:calcite
execute if score #zs room matches 4 run fill 24 202 16 24 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 16 26 201 16 minecraft:calcite
execute if score #zs room matches 4 run fill 26 202 16 26 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 -11 58 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill 55 202 -11 58 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 9 30 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill 28 202 9 30 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 10 30 201 11 minecraft:dirt
execute if score #zs room matches 4 run fill 30 202 10 30 202 11 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 16 25 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill 25 202 16 25 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 12 23 202 15 minecraft:calcite
execute if score #zs room matches 4 run fill 21 203 12 23 203 15 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 14 26 202 15 minecraft:calcite
execute if score #zs room matches 4 run fill 24 203 14 26 203 15 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 12 26 202 13 minecraft:diorite
execute if score #zs room matches 4 run fill 24 203 12 26 203 13 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 10 29 207 11 minecraft:calcite
execute if score #zs room matches 4 run fill 28 208 10 29 208 11 minecraft:podzol
execute if score #zs room matches 4 run fill 39 186 -7 46 199 -1 minecraft:stone
execute if score #zs room matches 4 run fill 33 186 -1 37 199 12 minecraft:stone
execute if score #zs room matches 4 run fill 20 186 2 24 199 6 minecraft:stone
execute if score #zs room matches 5 run fill 26 186 2 31 199 6 minecraft:stone
execute if score #zs room matches 6 run fill 36 186 2 39 199 6 minecraft:stone
execute if score #zs room matches 7 run fill 33 186 14 37 199 19 minecraft:stone
execute if score #zs room matches 8 run fill 40 186 -6 45 186 -2 minecraft:clay
execute if score #zs room matches 8 run fill 40 187 -6 45 188 -2 minecraft:water
execute if score #zs room matches 8 run fill 40 189 -6 45 201 -2 minecraft:air
execute if score #zs room matches 8 run fill 34 186 0 36 186 11 minecraft:clay
execute if score #zs room matches 8 run fill 34 187 0 36 188 11 minecraft:water
execute if score #zs room matches 8 run fill 34 189 0 36 201 11 minecraft:air
execute if score #zs room matches 8 run fill 21 186 3 23 186 5 minecraft:clay
execute if score #zs room matches 8 run fill 21 187 3 23 188 5 minecraft:water
execute if score #zs room matches 8 run fill 21 189 3 23 201 5 minecraft:air
execute if score #zs room matches 8 run fill 27 186 3 30 186 5 minecraft:clay
execute if score #zs room matches 8 run fill 27 187 3 30 188 5 minecraft:water
execute if score #zs room matches 8 run fill 27 189 3 30 201 5 minecraft:air
execute if score #zs room matches 8 run fill 37 186 3 38 186 5 minecraft:clay
execute if score #zs room matches 8 run fill 37 187 3 38 188 5 minecraft:water
execute if score #zs room matches 9 run fill 37 189 3 38 201 5 minecraft:air
execute if score #zs room matches 9 run fill 34 186 15 36 186 18 minecraft:clay
execute if score #zs room matches 9 run fill 34 187 15 36 188 18 minecraft:water
execute if score #zs room matches 9 run fill 34 189 15 36 201 18 minecraft:air
execute if score #zs room matches 9 run fill 40 199 -13 45 199 -9 minecraft:clay
execute if score #zs room matches 9 run fill 40 200 -13 45 200 -9 minecraft:water
execute if score #zs room matches 9 run fill 21 199 8 24 199 11 minecraft:clay
execute if score #zs room matches 9 run fill 21 200 8 24 200 11 minecraft:water
execute if score #zs room matches 9 run fill 27 199 14 29 199 15 minecraft:clay
execute if score #zs room matches 9 run fill 27 200 14 29 200 15 minecraft:water
execute if score #zs room matches 9 run fill 27 199 16 28 199 16 minecraft:clay
execute if score #zs room matches 9 run fill 27 200 16 28 200 16 minecraft:water
execute if score #zs room matches 9 run fill 39 200 -13 39 200 -9 minecraft:sand
execute if score #zs room matches 9 run fill 46 200 -13 46 200 -9 minecraft:sand
execute if score #zs room matches 9 run fill 25 200 9 25 200 11 minecraft:sand
execute if score #zs room matches 9 run fill 27 200 13 27 200 13 minecraft:sand
execute if score #zs room matches 9 run fill 30 200 16 30 200 16 minecraft:sand
execute if score #zs room matches 9 run fill 27 200 17 29 200 17 minecraft:sand
execute if score #zs room matches 9 run setblock 21 200 9 minecraft:seagrass
execute if score #zs room matches 9 run setblock 22 200 9 minecraft:seagrass
execute if score #zs room matches 9 run setblock 40 200 -13 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 9 run setblock 40 200 -9 minecraft:seagrass
execute if score #zs room matches 9 run setblock 41 200 -11 minecraft:seagrass
execute if score #zs room matches 9 run setblock 44 200 -12 minecraft:seagrass
execute if score #zs room matches 9 run setblock 45 200 -13 minecraft:seagrass
execute if score #zs room matches 9 run setblock 45 200 -12 minecraft:seagrass
execute if score #zs room matches 9 positioned 37 201 -14 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned 32 201 15 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned 34 201 -4 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 29 201 6 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned 36 201 -11 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned 24 204 15 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned 46 201 -6 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 48 201 -12 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 36 201 -3 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 54 201 -6 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned 36 201 -6 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 9 positioned 28 201 -14 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 21 204 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 26 202 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 36 201 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 23 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 37 201 10 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 31 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 29 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 57 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 37 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 33 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 36 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 32 201 -18 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 38 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 38 201 17 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 37 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 46 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 35 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 46 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 36 201 -17 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 26 202 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 33 201 -2 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 run setblock 28 209 10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 28 209 11 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 29 209 11 minecraft:short_grass keep
execute if score #zs room matches 10 positioned 50 201 -5 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 10 positioned 56 201 -5 run function rlk:room/prop/fo_tree_b
return 10
