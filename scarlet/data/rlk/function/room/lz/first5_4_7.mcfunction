# 구역 건설 (first5_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 20 38 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 21 38 208 39 minecraft:air
execute if score #zs room matches 2 run fill 20 209 21 38 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 40 38 208 58 minecraft:air
execute if score #zs room matches 4 run fill 21 209 40 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 30 200 35 32 200 37 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 14 200 21 15 200 23 minecraft:calcite
execute if score #zs room matches 4 run fill 4 200 34 6 200 36 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 200 30 13 200 33 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 205 35 0 208 35 minecraft:prismarine
execute if score #zs room matches 4 run fill 0 209 30 0 210 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 20 0 210 21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 20 0 210 23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 206 33 0 207 38 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 201 24 0 204 29 minecraft:calcite
execute if score #zs room matches 4 run fill 5 206 20 7 207 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 15 203 20 17 204 20 minecraft:calcite
execute if score #zs room matches 4 run fill 6 204 20 11 207 20 minecraft:calcite
execute if score #zs room matches 4 run fill 1 209 20 4 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 5 210 20 6 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 10 209 20 15 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 15 209 39 17 210 39 minecraft:calcite
execute if score #zs room matches 4 run fill 3 209 39 7 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 17 210 39 18 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 10 209 39 14 210 39 minecraft:prismarine
execute if score #zs room matches 4 run fill 39 204 31 39 204 31 minecraft:calcite
execute if score #zs room matches 4 run fill 39 209 36 39 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 28 39 210 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 31 39 210 36 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 23 210 20 25 210 20 minecraft:calcite
execute if score #zs room matches 4 run fill 28 207 20 33 208 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 34 201 20 36 203 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 203 47 20 206 50 minecraft:diorite
execute if score #zs room matches 4 run fill 20 210 48 20 210 52 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 202 47 20 203 52 minecraft:calcite
execute if score #zs room matches 4 run fill 20 203 41 20 206 46 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 209 57 20 210 57 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 209 53 20 210 54 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 41 39 210 41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 202 47 39 204 47 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 210 53 39 210 54 minecraft:diorite
execute if score #zs room matches 4 run fill 23 210 59 27 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 27 209 59 29 210 59 minecraft:diorite
execute if score #zs room matches 4 run fill 23 209 59 28 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 4 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 21 38 210 39 minecraft:air
execute if score #zs room matches 4 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 40 38 210 58 minecraft:air
execute if score #zs room matches 4 run fill 1 201 22 5 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 23 6 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 24 7 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 24 38 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 25 8 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 25 37 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 26 21 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 26 35 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 27 6 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 27 18 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 27 22 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 27 38 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 28 17 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 29 16 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 33 21 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 34 21 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 43 23 201 43 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 53 31 201 55 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 54 29 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 55 28 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 56 31 201 57 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 58 27 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 58 38 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 44 23 201 44 minecraft:diorite
execute if score #zs room matches 5 run fill 23 202 44 23 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 24 5 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 24 5 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 25 6 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 25 6 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 25 38 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 25 38 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 28 21 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill 18 202 28 21 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 44 22 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 44 22 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 56 30 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 56 30 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 58 31 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 58 31 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 45 25 202 48 minecraft:calcite
execute if score #zs room matches 5 run fill 24 203 45 25 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 48 23 202 48 minecraft:calcite
execute if score #zs room matches 5 run fill 21 203 48 23 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 45 23 202 47 minecraft:diorite
execute if score #zs room matches 5 run fill 21 203 45 23 203 47 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 51 25 206 52 minecraft:calcite
execute if score #zs room matches 5 run fill 24 207 51 25 207 52 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 53 24 206 53 minecraft:calcite
execute if score #zs room matches 5 run fill 24 207 53 24 207 53 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 52 23 206 53 minecraft:diorite
execute if score #zs room matches 5 run fill 23 207 52 23 207 53 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 24 10 207 26 minecraft:calcite
execute if score #zs room matches 5 run fill 10 208 24 10 208 26 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 25 9 207 25 minecraft:calcite
execute if score #zs room matches 5 run fill 9 208 25 9 208 25 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 25 11 207 25 minecraft:calcite
execute if score #zs room matches 5 run fill 11 208 25 11 208 25 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 27 14 207 28 minecraft:calcite
execute if score #zs room matches 5 run fill 13 208 27 14 208 28 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 38 15 207 38 minecraft:calcite
execute if score #zs room matches 5 run fill 15 208 38 15 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 41 38 207 41 minecraft:calcite
execute if score #zs room matches 5 run fill 38 208 41 38 208 41 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 44 38 207 46 minecraft:calcite
execute if score #zs room matches 5 run fill 38 208 44 38 208 46 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 38 14 207 38 minecraft:diorite
execute if score #zs room matches 5 run fill 10 208 38 14 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 42 38 207 43 minecraft:diorite
execute if score #zs room matches 5 run fill 38 208 42 38 208 43 minecraft:podzol
execute if score #zs room matches 5 run fill 21 199 21 23 199 24 minecraft:clay
execute if score #zs room matches 5 run fill 21 200 21 23 200 24 minecraft:water
execute if score #zs room matches 5 run fill 22 199 25 23 199 25 minecraft:clay
execute if score #zs room matches 5 run fill 22 200 25 23 200 25 minecraft:water
execute if score #zs room matches 5 run fill 1 199 28 5 199 33 minecraft:clay
execute if score #zs room matches 5 run fill 1 200 28 5 200 33 minecraft:water
execute if score #zs room matches 5 run fill 6 199 29 7 199 30 minecraft:clay
execute if score #zs room matches 5 run fill 6 200 29 7 200 30 minecraft:water
execute if score #zs room matches 5 run fill 8 199 30 11 199 31 minecraft:clay
execute if score #zs room matches 5 run fill 8 200 30 11 200 31 minecraft:water
execute if score #zs room matches 5 run fill 1 199 34 4 199 34 minecraft:clay
execute if score #zs room matches 5 run fill 1 200 34 4 200 34 minecraft:water
execute if score #zs room matches 5 run fill 23 199 34 24 199 35 minecraft:clay
execute if score #zs room matches 5 run fill 23 200 34 24 200 35 minecraft:water
execute if score #zs room matches 5 run fill 24 199 36 25 199 39 minecraft:clay
execute if score #zs room matches 5 run fill 24 200 36 25 200 39 minecraft:water
execute if score #zs room matches 5 run fill 26 199 44 30 199 48 minecraft:clay
execute if score #zs room matches 5 run fill 26 200 44 30 200 48 minecraft:water
execute if score #zs room matches 5 run fill 20 200 21 20 200 25 minecraft:sand
execute if score #zs room matches 5 run fill 21 200 25 21 200 25 minecraft:sand
execute if score #zs room matches 5 run fill 22 200 26 24 200 26 minecraft:sand
execute if score #zs room matches 5 run fill 6 200 28 6 200 28 minecraft:sand
execute if score #zs room matches 5 run fill 6 200 31 6 200 34 minecraft:sand
execute if score #zs room matches 5 run fill 5 200 34 5 200 35 minecraft:sand
execute if score #zs room matches 5 run fill 1 200 35 4 200 35 minecraft:sand
execute if score #zs room matches 5 run fill 27 200 43 27 200 43 minecraft:sand
execute if score #zs room matches 5 run fill 29 200 43 30 200 43 minecraft:sand
execute if score #zs room matches 5 run fill 25 200 44 25 200 44 minecraft:sand
execute if score #zs room matches 5 run fill 31 200 44 31 200 46 minecraft:sand
execute if score #zs room matches 5 run fill 31 200 48 31 200 49 minecraft:sand
execute if score #zs room matches 5 run fill 25 200 49 27 200 49 minecraft:sand
execute if score #zs room matches 5 run setblock 1 200 28 minecraft:seagrass
execute if score #zs room matches 5 run setblock 1 200 33 minecraft:seagrass
execute if score #zs room matches 5 run setblock 2 200 30 minecraft:seagrass
execute if score #zs room matches 5 run setblock 2 200 32 minecraft:seagrass
execute if score #zs room matches 5 run setblock 3 200 28 minecraft:seagrass
execute if score #zs room matches 5 run setblock 4 200 32 minecraft:seagrass
execute if score #zs room matches 5 run setblock 5 200 33 minecraft:seagrass
execute if score #zs room matches 5 run setblock 8 200 31 minecraft:seagrass
execute if score #zs room matches 5 run setblock 22 200 23 minecraft:seagrass
execute if score #zs room matches 5 run setblock 23 200 21 minecraft:seagrass
execute if score #zs room matches 5 run setblock 23 200 25 minecraft:seagrass
execute if score #zs room matches 5 run setblock 23 200 35 minecraft:seagrass
execute if score #zs room matches 5 run setblock 24 200 37 minecraft:seagrass
execute if score #zs room matches 5 run setblock 26 200 44 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 26 200 48 minecraft:seagrass
execute if score #zs room matches 5 run setblock 27 200 44 minecraft:seagrass
execute if score #zs room matches 5 run setblock 27 200 45 minecraft:seagrass
execute if score #zs room matches 5 run setblock 27 200 48 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 28 200 44 minecraft:seagrass
execute if score #zs room matches 5 positioned 21 201 56 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 5 positioned 34 201 46 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned 5 201 21 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 5 positioned 17 201 35 run function rlk:room/prop/fo_crates
execute if score #zs room matches 5 positioned 32 201 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 33 201 41 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 11 201 37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 16 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 27 201 36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 4 202 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 27 201 50 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 25 201 57 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 32 201 23 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 22 201 49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 33 201 49 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 27 201 24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 8 202 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 37 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 23 201 40 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 13 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 15 201 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 20 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 37 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 37 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 33 201 55 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 25 201 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 4 201 35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 run setblock 9 209 25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 10 209 26 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 10 209 38 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 11 209 25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 11 209 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 12 209 38 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 13 209 27 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 13 209 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 14 209 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 15 209 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 23 208 52 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 23 208 53 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 24 208 51 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 25 208 51 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 38 209 44 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 38 209 45 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 38 209 46 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned 34 201 38 run function rlk:room/prop/fo_tree
execute if score #zs room matches 6 positioned 35 201 39 run function rlk:room/prop/fo_white
return 6
