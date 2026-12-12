# 구역 건설 (normal26_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 19 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 19 208 18 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 19 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 19 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 1 39 208 18 minecraft:air
execute if score #zs room matches 2 run fill 20 209 1 39 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 13 200 15 17 200 16 minecraft:moss_block
execute if score #zs room matches 4 run fill 5 200 12 9 200 13 minecraft:calcite
execute if score #zs room matches 4 run fill 56 200 3 57 200 5 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 47 200 10 49 200 11 minecraft:moss_block
execute if score #zs room matches 4 run fill 49 200 3 50 200 4 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 209 11 0 210 12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 208 2 0 210 6 minecraft:calcite
execute if score #zs room matches 4 run fill 0 204 10 0 207 13 minecraft:calcite
execute if score #zs room matches 4 run fill 0 206 5 0 209 9 minecraft:diorite
execute if score #zs room matches 4 run fill 0 209 15 0 210 18 minecraft:calcite
execute if score #zs room matches 4 run fill 0 209 8 0 210 8 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 11 208 0 16 210 0 minecraft:calcite
execute if score #zs room matches 4 run fill 15 210 0 18 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 5 201 0 8 201 0 minecraft:prismarine
execute if score #zs room matches 4 run fill 6 210 0 9 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 10 210 19 14 210 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 206 19 14 208 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 8 210 19 9 210 19 minecraft:calcite
execute if score #zs room matches 4 run fill 20 208 0 21 210 0 minecraft:calcite
execute if score #zs room matches 4 run fill 32 209 0 36 210 0 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 33 201 0 35 203 0 minecraft:calcite
execute if score #zs room matches 4 run fill 30 201 19 34 201 19 minecraft:diorite
execute if score #zs room matches 4 run fill 33 205 19 33 208 19 minecraft:calcite
execute if score #zs room matches 4 run fill 28 209 19 28 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 23 205 19 25 206 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 203 14 59 206 19 minecraft:prismarine
execute if score #zs room matches 4 run fill 59 210 11 59 210 11 minecraft:calcite
execute if score #zs room matches 4 run fill 59 208 7 59 209 11 minecraft:moss_block
execute if score #zs room matches 4 run fill 43 205 0 44 208 0 minecraft:diorite
execute if score #zs room matches 4 run fill 52 201 0 56 202 0 minecraft:prismarine
execute if score #zs room matches 4 run fill 53 207 0 56 210 0 minecraft:calcite
execute if score #zs room matches 4 run fill 51 208 0 56 208 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 55 208 0 59 210 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 52 206 19 53 208 19 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 45 210 19 49 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 205 19 42 205 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 47 203 19 52 203 19 minecraft:calcite
execute if score #zs room matches 4 run fill 48 204 19 49 206 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 1 19 210 18 minecraft:air
execute if score #zs room matches 4 run fill 20 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 1 39 210 18 minecraft:air
execute if score #zs room matches 4 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 5 run fill 23 201 1 24 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 1 35 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 2 35 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 5 19 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 5 33 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 6 15 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 6 21 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 6 25 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 7 12 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 7 19 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 7 22 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 8 25 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 9 11 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 9 21 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 9 23 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 11 18 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 12 19 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 12 24 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 13 21 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 14 20 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 17 57 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 18 51 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 18 57 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 1 32 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 1 32 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 2 33 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 2 33 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 4 29 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 4 29 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 7 18 201 10 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 7 18 202 10 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 8 15 201 10 minecraft:dirt
execute if score #zs room matches 5 run fill 15 202 8 15 202 10 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 8 19 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 8 19 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 9 20 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 9 20 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 10 14 201 10 minecraft:dirt
execute if score #zs room matches 5 run fill 14 202 10 14 202 10 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 10 21 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 10 21 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 18 56 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 52 202 18 56 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 1 26 207 1 minecraft:calcite
execute if score #zs room matches 5 run fill 25 208 1 26 208 1 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 2 29 207 3 minecraft:calcite
execute if score #zs room matches 5 run fill 27 208 2 29 208 3 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 1 29 207 1 minecraft:diorite
execute if score #zs room matches 5 run fill 27 208 1 29 208 1 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 2 26 207 3 minecraft:diorite
execute if score #zs room matches 5 run fill 25 208 2 26 208 3 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 8 14 207 9 minecraft:diorite
execute if score #zs room matches 5 run fill 13 208 8 14 208 9 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 9 12 207 10 minecraft:diorite
execute if score #zs room matches 5 run fill 12 208 9 12 208 10 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 10 13 207 10 minecraft:diorite
execute if score #zs room matches 5 run fill 13 208 10 13 208 10 minecraft:podzol
execute if score #zs room matches 5 run fill 39 186 2 46 199 8 minecraft:stone
execute if score #zs room matches 6 run fill 48 186 2 59 199 8 minecraft:stone
execute if score #zs room matches 7 run fill 3 186 8 8 199 19 minecraft:stone
execute if score #zs room matches 8 run fill 39 186 10 50 199 15 minecraft:stone
execute if score #zs room matches 9 run fill 40 186 3 45 186 7 minecraft:clay
execute if score #zs room matches 9 run fill 40 187 3 45 188 7 minecraft:water
execute if score #zs room matches 9 run fill 40 189 3 45 201 7 minecraft:air
execute if score #zs room matches 9 run fill 49 186 3 58 186 7 minecraft:clay
execute if score #zs room matches 9 run fill 49 187 3 58 188 7 minecraft:water
execute if score #zs room matches 9 run fill 49 189 3 58 201 7 minecraft:air
execute if score #zs room matches 10 run fill 4 186 9 7 186 18 minecraft:clay
execute if score #zs room matches 10 run fill 4 187 9 7 188 18 minecraft:water
execute if score #zs room matches 10 run fill 4 189 9 7 201 18 minecraft:air
execute if score #zs room matches 10 run fill 40 186 11 49 186 14 minecraft:clay
execute if score #zs room matches 10 run fill 40 187 11 49 188 14 minecraft:water
execute if score #zs room matches 10 run fill 40 189 11 49 201 14 minecraft:air
execute if score #zs room matches 11 run fill 36 199 1 37 199 16 minecraft:clay
execute if score #zs room matches 11 run fill 36 200 1 37 200 16 minecraft:water
execute if score #zs room matches 11 run fill 21 199 5 22 199 5 minecraft:clay
execute if score #zs room matches 11 run fill 21 200 5 22 200 5 minecraft:water
execute if score #zs room matches 11 run fill 22 199 6 23 199 6 minecraft:clay
execute if score #zs room matches 11 run fill 22 200 6 23 200 6 minecraft:water
execute if score #zs room matches 11 run fill 35 199 6 35 199 13 minecraft:clay
execute if score #zs room matches 11 run fill 35 200 6 35 200 13 minecraft:water
execute if score #zs room matches 11 run fill 23 199 7 23 199 8 minecraft:clay
execute if score #zs room matches 11 run fill 23 200 7 23 200 8 minecraft:water
execute if score #zs room matches 11 run fill 54 199 10 56 199 14 minecraft:clay
execute if score #zs room matches 11 run fill 54 200 10 56 200 14 minecraft:water
execute if score #zs room matches 11 run fill 16 199 12 17 199 12 minecraft:clay
execute if score #zs room matches 11 run fill 16 200 12 17 200 12 minecraft:water
execute if score #zs room matches 11 run fill 15 199 13 16 199 13 minecraft:clay
execute if score #zs room matches 11 run fill 15 200 13 16 200 13 minecraft:water
execute if score #zs room matches 11 run fill 10 199 15 14 199 18 minecraft:clay
execute if score #zs room matches 11 run fill 10 200 15 14 200 18 minecraft:water
execute if score #zs room matches 11 run fill 54 199 15 55 199 16 minecraft:clay
execute if score #zs room matches 11 run fill 54 200 15 55 200 16 minecraft:water
execute if score #zs room matches 11 run fill 17 199 17 17 199 18 minecraft:clay
execute if score #zs room matches 11 run fill 17 200 17 17 200 18 minecraft:water
execute if score #zs room matches 11 run fill 15 199 18 16 199 18 minecraft:clay
execute if score #zs room matches 11 run fill 15 200 18 16 200 18 minecraft:water
execute if score #zs room matches 11 run fill 15 200 14 16 200 17 minecraft:spruce_planks
execute if score #zs room matches 11 run fill 21 200 4 22 200 4 minecraft:sand
execute if score #zs room matches 11 run fill 20 200 5 20 200 5 minecraft:sand
execute if score #zs room matches 11 run fill 24 200 8 24 200 8 minecraft:sand
execute if score #zs room matches 11 run fill 53 200 10 53 200 13 minecraft:sand
execute if score #zs room matches 11 run fill 10 200 14 14 200 14 minecraft:sand
execute if score #zs room matches 11 run fill 53 200 15 53 200 15 minecraft:sand
execute if score #zs room matches 11 run fill 17 200 16 18 200 16 minecraft:sand
execute if score #zs room matches 11 run fill 18 200 17 18 200 18 minecraft:sand
execute if score #zs room matches 11 run fill 36 200 17 38 200 17 minecraft:sand
execute if score #zs room matches 11 run setblock 13 200 15 minecraft:seagrass
execute if score #zs room matches 11 run setblock 17 200 18 minecraft:seagrass
execute if score #zs room matches 11 run setblock 23 200 6 minecraft:seagrass
execute if score #zs room matches 11 run setblock 35 200 12 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 11 run setblock 36 200 1 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 11 run setblock 36 200 2 minecraft:seagrass
execute if score #zs room matches 11 run setblock 36 200 14 minecraft:seagrass
execute if score #zs room matches 11 run setblock 36 200 15 minecraft:seagrass
execute if score #zs room matches 11 run setblock 36 200 16 minecraft:seagrass
execute if score #zs room matches 11 run setblock 37 200 4 minecraft:seagrass
execute if score #zs room matches 11 run setblock 37 200 5 minecraft:seagrass
execute if score #zs room matches 11 run setblock 37 200 10 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 11 run setblock 37 200 15 minecraft:seagrass
execute if score #zs room matches 11 run setblock 55 200 16 minecraft:seagrass
execute if score #zs room matches 11 run setblock 56 200 11 minecraft:seagrass
execute if score #zs room matches 11 run setblock 56 200 13 minecraft:seagrass
execute if score #zs room matches 11 run setblock 56 200 14 minecraft:seagrass
execute if score #zs room matches 11 positioned 11 201 6 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 11 positioned 57 201 1 run function rlk:room/prop/fo_rock
execute if score #zs room matches 11 positioned 48 201 4 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 11 positioned 1 201 6 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 11 positioned 47 201 10 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 11 positioned 50 201 14 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 11 positioned 5 201 6 run function rlk:room/prop/fo_bench
execute if score #zs room matches 11 positioned 19 201 1 run function rlk:room/prop/fo_rock
execute if score #zs room matches 11 positioned 38 201 18 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 11 positioned 1 201 1 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 11 positioned 3 201 3 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 11 positioned 10 201 11 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 11 positioned 3 201 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 5 201 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 20 203 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 19 203 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 9 201 15 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 40 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 15 201 4 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 16 202 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 8 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 25 201 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 50 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 20 202 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 30 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 2 201 16 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 21 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 55 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 40 201 3 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 9 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 31 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 15 201 16 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 15 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 4 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 20 203 13 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 17 202 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 51 202 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 run setblock 12 209 10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 13 209 8 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 14 209 9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 25 209 1 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 25 209 3 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 26 209 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 26 209 2 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 26 209 3 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 27 209 1 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 29 209 1 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 29 209 3 minecraft:birch_leaves[persistent=true] keep
return 12
