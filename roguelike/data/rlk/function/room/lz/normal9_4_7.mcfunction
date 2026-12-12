# 구역 건설 (normal9_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 20 38 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 51 200 15 52 200 16 minecraft:moss_block
execute if score #zs room matches 4 run fill 43 200 16 46 200 17 minecraft:calcite
execute if score #zs room matches 4 run fill 49 200 4 52 200 7 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 31 200 5 33 200 6 minecraft:moss_block
execute if score #zs room matches 4 run fill 24 200 20 25 200 21 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 210 6 20 210 8 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 207 0 20 210 5 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 202 5 20 204 8 minecraft:calcite
execute if score #zs room matches 4 run fill 20 202 2 20 202 6 minecraft:prismarine
execute if score #zs room matches 4 run fill 20 209 15 20 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 209 16 20 210 18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 0 25 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 0 22 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 37 205 0 37 206 0 minecraft:diorite
execute if score #zs room matches 4 run fill 20 210 28 20 210 31 minecraft:calcite
execute if score #zs room matches 4 run fill 20 207 38 20 210 38 minecraft:diorite
execute if score #zs room matches 4 run fill 20 202 20 20 204 23 minecraft:calcite
execute if score #zs room matches 4 run fill 20 204 32 20 204 33 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 210 28 39 210 30 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 209 20 39 209 21 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 207 21 39 208 25 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 204 33 39 206 35 minecraft:calcite
execute if score #zs room matches 4 run fill 39 203 33 39 205 34 minecraft:diorite
execute if score #zs room matches 4 run fill 20 210 39 23 210 39 minecraft:prismarine
execute if score #zs room matches 4 run fill 29 205 39 32 207 39 minecraft:prismarine
execute if score #zs room matches 4 run fill 21 203 39 23 206 39 minecraft:calcite
execute if score #zs room matches 4 run fill 30 202 39 35 205 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 207 12 59 210 14 minecraft:diorite
execute if score #zs room matches 4 run fill 59 204 10 59 207 13 minecraft:calcite
execute if score #zs room matches 4 run fill 59 210 17 59 210 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 12 59 210 13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 205 1 59 206 3 minecraft:diorite
execute if score #zs room matches 4 run fill 40 204 0 43 207 0 minecraft:diorite
execute if score #zs room matches 4 run fill 48 210 0 53 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 57 209 0 58 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 44 202 0 44 203 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 49 209 19 52 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 43 205 19 47 208 19 minecraft:prismarine
execute if score #zs room matches 4 run fill 45 210 19 46 210 19 minecraft:calcite
execute if score #zs room matches 4 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 4 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 20 38 210 38 minecraft:air
execute if score #zs room matches 4 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 4 run fill 41 201 1 45 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 2 40 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 3 39 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 3 41 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 3 45 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 4 38 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 7 44 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 7 58 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 8 50 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 8 55 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 9 53 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 9 56 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 11 25 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 11 56 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 12 22 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 15 28 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 17 27 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 18 58 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 20 32 201 20 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 21 28 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 21 33 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 22 33 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 25 32 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 26 31 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 3 44 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill 42 202 3 44 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 4 41 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill 41 202 4 41 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 5 40 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 5 40 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 9 58 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 57 202 9 58 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 10 56 201 10 minecraft:dirt
execute if score #zs room matches 5 run fill 56 202 10 56 202 10 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 21 31 201 21 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 21 31 202 21 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 22 29 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 22 29 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 22 32 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 22 32 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 23 32 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 23 32 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 24 29 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 24 29 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 24 31 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 24 31 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 25 30 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 25 30 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 24 38 205 24 minecraft:calcite
execute if score #zs room matches 5 run fill 37 206 24 38 206 24 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 21 38 205 23 minecraft:diorite
execute if score #zs room matches 5 run fill 37 206 21 38 206 23 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 22 30 207 23 minecraft:calcite
execute if score #zs room matches 5 run fill 30 208 22 30 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 23 29 207 23 minecraft:calcite
execute if score #zs room matches 5 run fill 29 208 23 29 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 23 31 207 23 minecraft:calcite
execute if score #zs room matches 5 run fill 31 208 23 31 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 24 30 207 24 minecraft:diorite
execute if score #zs room matches 5 run fill 30 208 24 30 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 41 186 9 48 199 16 minecraft:stone
execute if score #zs room matches 6 run fill 50 186 12 54 199 19 minecraft:stone
execute if score #zs room matches 6 run fill 42 186 10 47 186 15 minecraft:clay
execute if score #zs room matches 6 run fill 42 187 10 47 188 15 minecraft:water
execute if score #zs room matches 6 run fill 42 189 10 47 201 15 minecraft:air
execute if score #zs room matches 7 run fill 51 186 13 53 186 18 minecraft:clay
execute if score #zs room matches 7 run fill 51 187 13 53 188 18 minecraft:water
execute if score #zs room matches 7 run fill 51 189 13 53 201 18 minecraft:air
execute if score #zs room matches 7 run fill 54 199 1 58 199 6 minecraft:clay
execute if score #zs room matches 7 run fill 54 200 1 58 200 6 minecraft:water
execute if score #zs room matches 7 run fill 52 199 4 53 199 8 minecraft:clay
execute if score #zs room matches 7 run fill 52 200 4 53 200 8 minecraft:water
execute if score #zs room matches 7 run fill 51 199 5 51 199 7 minecraft:clay
execute if score #zs room matches 7 run fill 51 200 5 51 200 7 minecraft:water
execute if score #zs room matches 7 run fill 54 199 7 55 199 7 minecraft:clay
execute if score #zs room matches 7 run fill 54 200 7 55 200 7 minecraft:water
execute if score #zs room matches 7 run fill 35 199 8 37 199 12 minecraft:clay
execute if score #zs room matches 7 run fill 35 200 8 37 200 12 minecraft:water
execute if score #zs room matches 7 run fill 38 199 11 38 199 12 minecraft:clay
execute if score #zs room matches 7 run fill 38 200 11 38 200 12 minecraft:water
execute if score #zs room matches 7 run fill 21 199 15 21 199 19 minecraft:clay
execute if score #zs room matches 7 run fill 21 200 15 21 200 19 minecraft:water
execute if score #zs room matches 7 run fill 29 199 15 33 199 19 minecraft:clay
execute if score #zs room matches 7 run fill 29 200 15 33 200 19 minecraft:water
execute if score #zs room matches 7 run fill 22 199 17 22 199 19 minecraft:clay
execute if score #zs room matches 7 run fill 22 200 17 22 200 19 minecraft:water
execute if score #zs room matches 7 run fill 28 199 17 28 199 19 minecraft:clay
execute if score #zs room matches 7 run fill 28 200 17 28 200 19 minecraft:water
execute if score #zs room matches 7 run fill 23 199 18 27 199 19 minecraft:clay
execute if score #zs room matches 7 run fill 23 200 18 27 200 19 minecraft:water
execute if score #zs room matches 7 run fill 24 199 20 26 199 21 minecraft:clay
execute if score #zs room matches 7 run fill 24 200 20 26 200 21 minecraft:water
execute if score #zs room matches 7 run fill 21 199 23 23 199 29 minecraft:clay
execute if score #zs room matches 7 run fill 21 200 23 23 200 29 minecraft:water
execute if score #zs room matches 7 run fill 24 199 24 27 199 28 minecraft:clay
execute if score #zs room matches 7 run fill 24 200 24 27 200 28 minecraft:water
execute if score #zs room matches 7 run fill 21 199 30 22 199 30 minecraft:clay
execute if score #zs room matches 7 run fill 21 200 30 22 200 30 minecraft:water
execute if score #zs room matches 7 run fill 21 199 31 21 199 31 minecraft:clay
execute if score #zs room matches 7 run fill 21 200 31 21 200 31 minecraft:water
execute if score #zs room matches 7 run fill 23 200 22 25 200 22 minecraft:spruce_planks
execute if score #zs room matches 7 run fill 24 200 23 26 200 23 minecraft:spruce_planks
execute if score #zs room matches 7 run fill 53 200 1 53 200 3 minecraft:sand
execute if score #zs room matches 7 run fill 52 200 3 52 200 3 minecraft:sand
execute if score #zs room matches 7 run fill 50 200 4 50 200 4 minecraft:sand
execute if score #zs room matches 7 run fill 37 200 7 37 200 7 minecraft:sand
execute if score #zs room matches 7 run fill 51 200 8 51 200 8 minecraft:sand
execute if score #zs room matches 7 run fill 39 200 12 39 200 13 minecraft:sand
execute if score #zs room matches 7 run fill 36 200 13 37 200 13 minecraft:sand
execute if score #zs room matches 7 run fill 21 200 14 21 200 14 minecraft:sand
execute if score #zs room matches 7 run fill 34 200 15 34 200 20 minecraft:sand
execute if score #zs room matches 7 run fill 21 200 20 23 200 20 minecraft:sand
execute if score #zs room matches 7 run fill 27 200 20 27 200 20 minecraft:sand
execute if score #zs room matches 7 run fill 33 200 20 33 200 20 minecraft:sand
execute if score #zs room matches 7 run fill 21 200 22 22 200 22 minecraft:sand
execute if score #zs room matches 7 run fill 28 200 28 28 200 28 minecraft:sand
execute if score #zs room matches 7 run fill 21 200 32 21 200 32 minecraft:sand
execute if score #zs room matches 7 run setblock 21 200 16 minecraft:seagrass
execute if score #zs room matches 7 run setblock 21 200 30 minecraft:seagrass
execute if score #zs room matches 7 run setblock 24 200 18 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock 24 200 26 minecraft:seagrass
execute if score #zs room matches 7 run setblock 24 200 27 minecraft:seagrass
execute if score #zs room matches 7 run setblock 25 200 18 minecraft:seagrass
execute if score #zs room matches 7 run setblock 25 200 25 minecraft:seagrass
execute if score #zs room matches 7 run setblock 30 200 17 minecraft:seagrass
execute if score #zs room matches 7 run setblock 33 200 17 minecraft:seagrass
execute if score #zs room matches 7 run setblock 37 200 10 minecraft:seagrass
execute if score #zs room matches 7 run setblock 51 200 6 minecraft:seagrass
execute if score #zs room matches 7 run setblock 51 200 7 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 7 run setblock 52 200 8 minecraft:seagrass
execute if score #zs room matches 7 run setblock 55 200 5 minecraft:seagrass
execute if score #zs room matches 7 run setblock 57 200 4 minecraft:seagrass
execute if score #zs room matches 7 run setblock 58 200 5 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 positioned 47 201 1 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 35 201 27 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 23 202 13 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 56 202 18 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 29 201 29 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 54 201 11 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned 25 201 8 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 41 201 14 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 40 202 7 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 7 positioned 32 201 29 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 40 201 18 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 42 203 3 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned 48 201 8 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned 45 202 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 41 203 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 41 202 7 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 55 202 8 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 33 202 24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 27 201 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 32 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 44 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 42 201 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 42 201 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 57 203 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 33 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 38 201 20 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 28 201 31 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 45 201 18 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 57 203 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 42 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 38 201 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 23 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 30 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 44 201 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 31 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 52 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 27 201 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 53 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 run setblock 29 209 23 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 30 209 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 31 209 23 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 37 207 21 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 37 207 22 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 37 207 23 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 38 207 21 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 38 207 22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 38 207 23 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 38 207 24 minecraft:short_grass keep
execute if score #zs room matches 8 positioned 23 201 3 run function rlk:room/prop/fo_tree_b
return 8
