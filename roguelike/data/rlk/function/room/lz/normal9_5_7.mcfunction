# 구역 건설 (normal9_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 18 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 59 19 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 40 19 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 40 19 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 40 38 209 40 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 41 38 208 58 minecraft:air
execute if score #zs room matches 4 run fill 20 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 36 200 43 37 200 46 minecraft:moss_block
execute if score #zs room matches 4 run fill 7 200 21 9 200 24 minecraft:moss_block
execute if score #zs room matches 4 run fill 2 200 41 6 200 44 minecraft:moss_block
execute if score #zs room matches 4 run fill 23 200 43 24 200 46 minecraft:moss_block
execute if score #zs room matches 4 run fill 12 200 50 14 200 52 minecraft:calcite
execute if score #zs room matches 4 run fill 6 200 51 9 200 54 minecraft:gravel
execute if score #zs room matches 4 run fill 18 200 46 19 200 49 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 207 33 0 207 36 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 202 28 0 204 32 minecraft:calcite
execute if score #zs room matches 4 run fill 0 201 28 0 201 28 minecraft:calcite
execute if score #zs room matches 4 run fill 19 201 35 19 202 35 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 206 23 19 209 23 minecraft:diorite
execute if score #zs room matches 4 run fill 19 209 32 19 210 35 minecraft:moss_block
execute if score #zs room matches 4 run fill 14 209 20 18 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 7 207 20 9 210 20 minecraft:calcite
execute if score #zs room matches 4 run fill 0 210 51 0 210 55 minecraft:diorite
execute if score #zs room matches 4 run fill 0 209 59 0 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 202 46 0 205 46 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 0 206 45 0 209 47 minecraft:moss_block
execute if score #zs room matches 4 run fill 6 204 59 10 204 59 minecraft:calcite
execute if score #zs room matches 4 run fill 7 207 59 9 209 59 minecraft:moss_block
execute if score #zs room matches 4 run fill 17 201 59 17 204 59 minecraft:calcite
execute if score #zs room matches 4 run fill 8 205 59 12 207 59 minecraft:calcite
execute if score #zs room matches 4 run fill 13 201 59 13 201 59 minecraft:diorite
execute if score #zs room matches 4 run fill 39 201 47 39 202 52 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 209 52 39 210 53 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 58 39 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 22 209 40 26 210 40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 24 202 40 25 204 40 minecraft:calcite
execute if score #zs room matches 4 run fill 28 201 40 33 201 40 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 202 40 25 202 40 minecraft:calcite
execute if score #zs room matches 4 run fill 34 210 59 36 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 36 201 59 39 201 59 minecraft:calcite
execute if score #zs room matches 4 run fill 27 203 59 28 203 59 minecraft:diorite
execute if score #zs room matches 4 run fill 31 210 59 32 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 22 209 59 25 210 59 minecraft:diorite
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 21 18 210 39 minecraft:air
execute if score #zs room matches 4 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 59 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 40 19 210 58 minecraft:air
execute if score #zs room matches 4 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 41 38 210 58 minecraft:air
execute if score #zs room matches 4 run fill 6 201 21 6 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 23 4 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 24 5 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 41 13 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 42 8 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 42 14 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 45 13 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 46 27 201 46 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 47 31 201 47 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 48 31 201 57 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 49 22 201 49 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 50 20 201 50 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 51 19 201 51 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 52 18 201 56 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 52 29 201 56 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 55 35 201 55 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 56 34 201 56 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 57 19 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 57 27 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 57 29 201 57 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 57 33 201 57 minecraft:podzol
execute if score #zs room matches 4 run fill 20 201 58 20 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 58 26 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 47 25 201 47 minecraft:calcite
execute if score #zs room matches 4 run fill 25 202 47 25 202 47 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 47 27 201 47 minecraft:diorite
execute if score #zs room matches 4 run fill 27 202 47 27 202 47 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 21 5 201 22 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 21 5 202 22 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 22 3 201 22 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 22 3 202 22 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 23 5 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 23 5 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 42 13 201 42 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 42 13 202 42 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 43 9 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 43 9 202 44 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 44 11 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 44 11 202 44 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 47 26 201 47 minecraft:dirt
execute if score #zs room matches 4 run fill 26 202 47 26 202 47 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 50 22 201 51 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 50 22 202 51 minecraft:podzol
execute if score #zs room matches 4 run fill 20 201 51 20 201 57 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 51 20 202 57 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 52 19 201 56 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 52 19 202 56 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 52 27 201 56 minecraft:dirt
execute if score #zs room matches 5 run fill 26 202 52 27 202 56 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 57 26 201 57 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 57 26 202 57 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 58 25 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 58 25 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 48 29 202 49 minecraft:calcite
execute if score #zs room matches 5 run fill 23 203 48 29 203 49 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 50 29 202 51 minecraft:calcite
execute if score #zs room matches 5 run fill 24 203 50 29 203 51 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 50 23 202 51 minecraft:diorite
execute if score #zs room matches 5 run fill 23 203 50 23 203 51 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 21 3 202 21 minecraft:dirt
execute if score #zs room matches 5 run fill 1 203 21 3 203 21 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 43 11 202 43 minecraft:dirt
execute if score #zs room matches 5 run fill 10 203 43 11 203 43 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 52 25 202 56 minecraft:dirt
execute if score #zs room matches 5 run fill 21 203 52 25 203 56 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 31 18 205 31 minecraft:calcite
execute if score #zs room matches 5 run fill 18 206 31 18 206 31 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 34 18 205 35 minecraft:calcite
execute if score #zs room matches 5 run fill 18 206 34 18 206 35 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 32 18 205 33 minecraft:diorite
execute if score #zs room matches 5 run fill 18 206 32 18 206 33 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 43 13 207 44 minecraft:calcite
execute if score #zs room matches 5 run fill 12 208 43 13 208 44 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 58 17 207 58 minecraft:diorite
execute if score #zs room matches 5 run fill 15 208 58 17 208 58 minecraft:podzol
execute if score #zs room matches 5 run fill 10 186 20 19 199 26 minecraft:stone
execute if score #zs room matches 6 run fill 8 186 27 13 199 32 minecraft:stone
execute if score #zs room matches 6 run fill 11 186 21 18 186 25 minecraft:clay
execute if score #zs room matches 6 run fill 11 187 21 18 188 25 minecraft:water
execute if score #zs room matches 6 run fill 11 189 21 18 201 25 minecraft:air
execute if score #zs room matches 7 run fill 9 186 28 12 186 31 minecraft:clay
execute if score #zs room matches 7 run fill 9 187 28 12 188 31 minecraft:water
execute if score #zs room matches 7 run fill 9 189 28 12 201 31 minecraft:air
execute if score #zs room matches 7 run fill 5 199 34 6 199 35 minecraft:clay
execute if score #zs room matches 7 run fill 5 200 34 6 200 35 minecraft:water
execute if score #zs room matches 7 run fill 11 199 34 13 199 36 minecraft:clay
execute if score #zs room matches 7 run fill 11 200 34 13 200 36 minecraft:water
execute if score #zs room matches 7 run fill 6 199 36 7 199 37 minecraft:clay
execute if score #zs room matches 7 run fill 6 200 36 7 200 37 minecraft:water
execute if score #zs room matches 7 run fill 7 199 38 8 199 39 minecraft:clay
execute if score #zs room matches 7 run fill 7 200 38 8 200 39 minecraft:water
execute if score #zs room matches 7 run fill 5 199 42 7 199 43 minecraft:clay
execute if score #zs room matches 7 run fill 5 200 42 7 200 43 minecraft:water
execute if score #zs room matches 7 run fill 1 199 43 4 199 44 minecraft:clay
execute if score #zs room matches 7 run fill 1 200 43 4 200 44 minecraft:water
execute if score #zs room matches 7 run fill 32 199 47 34 199 49 minecraft:clay
execute if score #zs room matches 7 run fill 32 200 47 34 200 49 minecraft:water
execute if score #zs room matches 7 run fill 37 199 47 38 199 49 minecraft:clay
execute if score #zs room matches 7 run fill 37 200 47 38 200 49 minecraft:water
execute if score #zs room matches 7 run fill 1 199 48 5 199 56 minecraft:clay
execute if score #zs room matches 7 run fill 1 200 48 5 200 56 minecraft:water
execute if score #zs room matches 7 run fill 35 199 48 36 199 50 minecraft:clay
execute if score #zs room matches 7 run fill 35 200 48 36 200 50 minecraft:water
execute if score #zs room matches 7 run fill 6 199 55 6 199 56 minecraft:clay
execute if score #zs room matches 7 run fill 6 200 55 6 200 56 minecraft:water
execute if score #zs room matches 7 run fill 35 199 56 36 199 58 minecraft:clay
execute if score #zs room matches 7 run fill 35 200 56 36 200 58 minecraft:water
execute if score #zs room matches 7 run fill 34 199 57 34 199 58 minecraft:clay
execute if score #zs room matches 7 run fill 34 200 57 34 200 58 minecraft:water
execute if score #zs room matches 7 run fill 28 199 58 33 199 58 minecraft:clay
execute if score #zs room matches 7 run fill 28 200 58 33 200 58 minecraft:water
execute if score #zs room matches 7 run fill 10 200 34 10 200 34 minecraft:sand
execute if score #zs room matches 7 run fill 14 200 35 14 200 36 minecraft:sand
execute if score #zs room matches 7 run fill 10 200 36 10 200 37 minecraft:sand
execute if score #zs room matches 7 run fill 11 200 37 11 200 37 minecraft:sand
execute if score #zs room matches 7 run fill 13 200 37 13 200 37 minecraft:sand
execute if score #zs room matches 7 run fill 1 200 47 5 200 47 minecraft:sand
execute if score #zs room matches 7 run fill 7 200 55 7 200 57 minecraft:sand
execute if score #zs room matches 7 run fill 36 200 55 37 200 55 minecraft:sand
execute if score #zs room matches 7 run fill 37 200 56 37 200 58 minecraft:sand
execute if score #zs room matches 7 run fill 1 200 57 6 200 57 minecraft:sand
execute if score #zs room matches 7 run fill 28 200 57 28 200 57 minecraft:sand
execute if score #zs room matches 7 run setblock 1 200 54 minecraft:seagrass
execute if score #zs room matches 7 run setblock 2 200 48 minecraft:seagrass
execute if score #zs room matches 7 run setblock 2 200 49 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 7 run setblock 3 200 50 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 7 run setblock 4 200 43 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock 5 200 49 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 7 run setblock 6 200 55 minecraft:seagrass
execute if score #zs room matches 7 run setblock 34 200 47 minecraft:seagrass
execute if score #zs room matches 7 run setblock 34 200 48 minecraft:seagrass
execute if score #zs room matches 7 run setblock 35 200 48 minecraft:seagrass
execute if score #zs room matches 7 run setblock 35 200 57 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock 38 200 47 minecraft:seagrass
execute if score #zs room matches 7 positioned 14 201 32 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 6 201 27 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 7 positioned 4 201 24 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 7 positioned 29 204 51 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 7 201 23 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned 1 201 36 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 17 201 53 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 17 201 49 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 22 201 43 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 15 201 29 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 22 203 58 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 36 201 45 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 37 201 53 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 12 201 48 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 7 201 45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 26 201 43 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 4 201 47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 3 201 40 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 7 201 51 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 9 201 31 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 12 201 53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 9 203 43 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 5 201 26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 19 202 50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 8 201 52 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 16 201 56 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 6 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 14 201 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 7 201 21 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 37 201 51 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 12 201 53 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 2 201 33 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 17 201 41 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 12 201 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 16 201 49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 32 201 43 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 2 201 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 21 204 52 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 run setblock 12 209 43 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 12 209 44 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 13 209 43 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 16 209 58 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 17 209 58 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 18 207 31 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 18 207 32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 18 207 33 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 18 207 34 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 18 207 35 minecraft:short_grass keep
return 8
