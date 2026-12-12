# 구역 건설 (normal17_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 18 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 20 18 208 39 minecraft:air
execute if score #zs room matches 2 run fill 1 209 20 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 40 19 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 59 18 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 40 18 208 58 minecraft:air
execute if score #zs room matches 4 run fill 1 209 40 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 12 200 40 16 200 41 minecraft:moss_block
execute if score #zs room matches 4 run fill 3 200 10 5 200 11 minecraft:moss_block
execute if score #zs room matches 4 run fill 15 200 52 17 200 55 minecraft:moss_block
execute if score #zs room matches 4 run fill 16 200 38 18 200 41 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 206 5 0 208 7 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 209 11 0 210 13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 202 3 0 205 4 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 204 1 0 205 5 minecraft:prismarine
execute if score #zs room matches 4 run fill 0 203 7 0 203 12 minecraft:calcite
execute if score #zs room matches 4 run fill 0 205 1 0 208 4 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 210 14 19 210 17 minecraft:calcite
execute if score #zs room matches 4 run fill 19 201 3 19 202 8 minecraft:calcite
execute if score #zs room matches 4 run fill 19 201 14 19 202 19 minecraft:diorite
execute if score #zs room matches 4 run fill 19 202 9 19 202 13 minecraft:diorite
execute if score #zs room matches 4 run fill 0 201 0 3 202 0 minecraft:prismarine
execute if score #zs room matches 4 run fill 6 205 0 8 208 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 15 207 0 15 210 0 minecraft:prismarine
execute if score #zs room matches 4 run fill 2 204 0 6 206 0 minecraft:calcite
execute if score #zs room matches 4 run fill 0 202 34 0 204 34 minecraft:prismarine
execute if score #zs room matches 4 run fill 0 210 27 0 210 29 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 209 28 0 210 33 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 206 35 19 209 39 minecraft:diorite
execute if score #zs room matches 4 run fill 19 209 22 19 210 26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 204 27 19 207 31 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 202 34 19 203 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 207 48 0 208 51 minecraft:calcite
execute if score #zs room matches 4 run fill 0 209 44 0 210 48 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 44 0 210 46 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 208 49 0 209 51 minecraft:calcite
execute if score #zs room matches 4 run fill 19 210 58 19 210 58 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 206 56 19 208 58 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 203 47 19 203 52 minecraft:diorite
execute if score #zs room matches 4 run fill 19 203 57 19 205 59 minecraft:diorite
execute if score #zs room matches 4 run fill 19 209 55 19 210 58 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 13 205 59 17 205 59 minecraft:calcite
execute if score #zs room matches 4 run fill 12 210 59 13 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 15 209 59 16 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 18 210 39 minecraft:air
execute if score #zs room matches 4 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 40 18 210 58 minecraft:air
execute if score #zs room matches 4 run fill 7 201 6 9 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 7 6 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 8 7 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 8 9 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 16 5 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 16 7 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 17 8 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 18 5 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 22 18 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 24 15 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 25 14 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 26 16 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 37 8 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 38 7 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 38 9 201 44 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 39 6 201 40 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 41 7 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 42 8 201 43 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 54 9 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 56 8 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 8 8 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 8 8 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 9 7 201 15 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 9 7 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 23 18 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill 15 202 23 18 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 24 18 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 24 18 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 25 16 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 25 16 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 39 8 201 40 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 39 8 202 40 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 41 8 201 41 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 41 8 202 41 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 25 17 207 27 minecraft:calcite
execute if score #zs room matches 5 run fill 17 208 25 17 208 27 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 28 18 207 30 minecraft:calcite
execute if score #zs room matches 5 run fill 18 208 28 18 208 30 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 30 17 207 30 minecraft:calcite
execute if score #zs room matches 5 run fill 17 208 30 17 208 30 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 23 14 207 24 minecraft:diorite
execute if score #zs room matches 5 run fill 13 208 23 14 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 25 18 207 27 minecraft:diorite
execute if score #zs room matches 5 run fill 18 208 25 18 208 27 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 28 17 207 29 minecraft:diorite
execute if score #zs room matches 5 run fill 17 208 28 17 208 29 minecraft:podzol
execute if score #zs room matches 5 run fill 11 186 0 17 199 4 minecraft:stone
execute if score #zs room matches 5 run fill 11 186 6 17 199 12 minecraft:stone
execute if score #zs room matches 6 run fill 11 186 14 17 199 20 minecraft:stone
execute if score #zs room matches 6 run fill 11 186 39 15 199 44 minecraft:stone
execute if score #zs room matches 7 run fill 11 186 46 15 199 59 minecraft:stone
execute if score #zs room matches 8 run fill 14 186 50 19 199 59 minecraft:stone
execute if score #zs room matches 8 run fill 12 186 1 16 186 3 minecraft:clay
execute if score #zs room matches 8 run fill 12 187 1 16 188 3 minecraft:water
execute if score #zs room matches 8 run fill 12 189 1 16 201 3 minecraft:air
execute if score #zs room matches 8 run fill 12 186 7 16 186 11 minecraft:clay
execute if score #zs room matches 8 run fill 12 187 7 16 188 11 minecraft:water
execute if score #zs room matches 8 run fill 12 189 7 16 201 11 minecraft:air
execute if score #zs room matches 9 run fill 12 186 15 16 186 19 minecraft:clay
execute if score #zs room matches 9 run fill 12 187 15 16 188 19 minecraft:water
execute if score #zs room matches 9 run fill 12 189 15 16 201 19 minecraft:air
execute if score #zs room matches 9 run fill 12 186 40 14 186 43 minecraft:clay
execute if score #zs room matches 9 run fill 12 187 40 14 188 43 minecraft:water
execute if score #zs room matches 9 run fill 12 189 40 14 201 43 minecraft:air
execute if score #zs room matches 9 run fill 12 186 47 14 186 58 minecraft:clay
execute if score #zs room matches 9 run fill 12 187 47 14 188 58 minecraft:water
execute if score #zs room matches 9 run fill 12 189 47 14 201 58 minecraft:air
execute if score #zs room matches 9 run fill 15 186 51 18 186 58 minecraft:clay
execute if score #zs room matches 9 run fill 15 187 51 18 188 58 minecraft:water
execute if score #zs room matches 10 run fill 15 189 51 18 201 58 minecraft:air
execute if score #zs room matches 10 run fill 4 199 1 9 199 3 minecraft:clay
execute if score #zs room matches 10 run fill 4 200 1 9 200 3 minecraft:water
execute if score #zs room matches 10 run fill 6 199 4 9 199 5 minecraft:clay
execute if score #zs room matches 10 run fill 6 200 4 9 200 5 minecraft:water
execute if score #zs room matches 10 run fill 15 199 32 16 199 37 minecraft:clay
execute if score #zs room matches 10 run fill 15 200 32 16 200 37 minecraft:water
execute if score #zs room matches 10 run fill 10 199 35 14 199 37 minecraft:clay
execute if score #zs room matches 10 run fill 10 200 35 14 200 37 minecraft:water
execute if score #zs room matches 10 run fill 17 199 42 18 199 48 minecraft:clay
execute if score #zs room matches 10 run fill 17 200 42 18 200 48 minecraft:water
execute if score #zs room matches 10 run fill 8 199 45 9 199 53 minecraft:clay
execute if score #zs room matches 10 run fill 8 200 45 9 200 53 minecraft:water
execute if score #zs room matches 10 run fill 8 199 54 8 199 55 minecraft:clay
execute if score #zs room matches 10 run fill 8 200 54 8 200 55 minecraft:water
execute if score #zs room matches 10 run fill 3 200 1 3 200 3 minecraft:sand
execute if score #zs room matches 10 run fill 6 200 6 6 200 6 minecraft:sand
execute if score #zs room matches 10 run fill 17 200 35 17 200 36 minecraft:sand
execute if score #zs room matches 10 run fill 9 200 36 9 200 37 minecraft:sand
execute if score #zs room matches 10 run fill 17 200 38 17 200 38 minecraft:sand
execute if score #zs room matches 10 run fill 17 200 41 18 200 41 minecraft:sand
execute if score #zs room matches 10 run setblock 4 200 2 minecraft:seagrass
execute if score #zs room matches 10 run setblock 6 200 1 minecraft:seagrass
execute if score #zs room matches 10 run setblock 8 200 1 minecraft:seagrass
execute if score #zs room matches 10 run setblock 9 200 3 minecraft:seagrass
execute if score #zs room matches 10 run setblock 9 200 5 minecraft:seagrass
execute if score #zs room matches 10 run setblock 10 200 35 minecraft:seagrass
execute if score #zs room matches 10 run setblock 12 200 36 minecraft:seagrass
execute if score #zs room matches 10 run setblock 14 200 36 minecraft:seagrass
execute if score #zs room matches 10 run setblock 14 200 37 minecraft:seagrass
execute if score #zs room matches 10 run setblock 15 200 32 minecraft:seagrass
execute if score #zs room matches 10 run setblock 15 200 33 minecraft:seagrass
execute if score #zs room matches 10 run setblock 15 200 34 minecraft:seagrass
execute if score #zs room matches 10 run setblock 16 200 37 minecraft:seagrass
execute if score #zs room matches 10 run setblock 17 200 42 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 10 run setblock 18 200 43 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 10 positioned 15 201 40 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 3 202 16 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 5 201 25 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 10 201 18 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 18 201 12 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 8 202 58 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 7 203 39 run function rlk:room/prop/fo_rock
execute if score #zs room matches 10 positioned 17 201 5 run function rlk:room/prop/fo_rock
execute if score #zs room matches 10 positioned 17 201 16 run function rlk:room/prop/fo_rock
execute if score #zs room matches 10 positioned 8 203 12 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 10 positioned 7 203 9 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 3 201 38 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 10 positioned 8 201 23 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned 16 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 1 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 8 201 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 7 202 19 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 3 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 10 201 3 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 2 201 30 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 11 201 58 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 1 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 9 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 7 202 41 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 11 201 12 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 10 201 43 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 7 201 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 11 201 20 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 15 201 51 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 17 201 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 15 201 39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 2 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 10 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 6 201 36 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 4 201 45 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 11 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 12 201 39 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 16 201 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 12 201 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 10 201 44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 14 201 20 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 14 201 46 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 run setblock 13 209 23 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 13 209 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 14 209 23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 17 209 25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 17 209 26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 17 209 27 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 17 209 28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 17 209 29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 18 209 25 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 18 209 26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 18 209 28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 18 209 30 minecraft:birch_leaves[persistent=true] keep
return 11
