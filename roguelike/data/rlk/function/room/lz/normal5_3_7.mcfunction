# 구역 건설 (normal5_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 2 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 20 18 208 38 minecraft:air
execute if score #zs room matches 3 run fill 1 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 7 200 28 10 200 31 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 7 200 27 10 200 28 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 10 200 32 13 200 35 minecraft:calcite
execute if score #zs room matches 3 run fill 9 200 26 12 200 27 minecraft:gravel
execute if score #zs room matches 3 run fill 11 200 25 13 200 27 minecraft:calcite
execute if score #zs room matches 3 run fill 8 200 25 12 200 26 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 203 3 0 206 4 minecraft:prismarine
execute if score #zs room matches 3 run fill 0 210 4 0 210 8 minecraft:prismarine
execute if score #zs room matches 3 run fill 0 209 12 0 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 203 13 0 205 13 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 210 15 0 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 16 0 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 208 10 19 209 15 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 210 6 19 210 11 minecraft:calcite
execute if score #zs room matches 3 run fill 19 210 18 19 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 206 12 19 206 12 minecraft:calcite
execute if score #zs room matches 3 run fill 19 210 2 19 210 7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 209 1 19 210 1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 8 208 0 11 208 0 minecraft:prismarine
execute if score #zs room matches 3 run fill 14 207 0 14 209 0 minecraft:moss_block
execute if score #zs room matches 3 run fill 13 201 0 14 204 0 minecraft:calcite
execute if score #zs room matches 3 run fill 0 201 28 0 202 28 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 209 35 0 210 37 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 205 35 0 208 37 minecraft:calcite
execute if score #zs room matches 3 run fill 0 209 24 0 210 24 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 205 25 19 207 26 minecraft:calcite
execute if score #zs room matches 3 run fill 19 201 25 19 201 25 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 204 31 19 204 32 minecraft:diorite
execute if score #zs room matches 3 run fill 1 205 39 4 205 39 minecraft:diorite
execute if score #zs room matches 3 run fill 13 205 39 14 205 39 minecraft:calcite
execute if score #zs room matches 3 run fill 11 204 39 13 204 39 minecraft:diorite
execute if score #zs room matches 3 run fill 6 209 39 11 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 9 210 39 13 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 3 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 20 18 210 38 minecraft:air
execute if score #zs room matches 3 run fill 1 201 3 3 201 4 minecraft:podzol
execute if score #zs room matches 3 run fill 1 201 5 2 201 13 minecraft:podzol
execute if score #zs room matches 3 run fill 13 201 12 13 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill 3 201 13 3 201 13 minecraft:podzol
execute if score #zs room matches 3 run fill 12 201 13 12 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill 11 201 15 11 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 16 18 201 20 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 21 15 201 24 minecraft:podzol
execute if score #zs room matches 3 run fill 14 201 25 14 201 26 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 27 15 201 27 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 28 18 201 28 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 21 16 201 24 minecraft:dirt
execute if score #zs room matches 3 run fill 16 202 21 16 202 24 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 25 15 201 26 minecraft:dirt
execute if score #zs room matches 3 run fill 15 202 25 15 202 26 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 26 16 201 27 minecraft:dirt
execute if score #zs room matches 3 run fill 16 202 26 16 202 27 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 27 18 201 27 minecraft:dirt
execute if score #zs room matches 3 run fill 17 202 27 18 202 27 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 25 16 202 25 minecraft:dirt
execute if score #zs room matches 3 run fill 16 203 25 16 203 25 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 26 18 202 26 minecraft:dirt
execute if score #zs room matches 3 run fill 17 203 26 18 203 26 minecraft:podzol
execute if score #zs room matches 3 run fill 1 201 20 1 206 21 minecraft:calcite
execute if score #zs room matches 3 run fill 1 207 20 1 207 21 minecraft:podzol
execute if score #zs room matches 3 run fill 1 201 17 1 206 19 minecraft:diorite
execute if score #zs room matches 3 run fill 1 207 17 1 207 19 minecraft:podzol
execute if score #zs room matches 3 run fill 1 201 22 1 206 22 minecraft:diorite
execute if score #zs room matches 3 run fill 1 207 22 1 207 22 minecraft:podzol
execute if score #zs room matches 3 run fill 18 201 21 18 207 23 minecraft:calcite
execute if score #zs room matches 3 run fill 18 208 21 18 208 23 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 22 17 207 25 minecraft:calcite
execute if score #zs room matches 3 run fill 17 208 22 17 208 25 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 21 17 207 21 minecraft:diorite
execute if score #zs room matches 3 run fill 17 208 21 17 208 21 minecraft:podzol
execute if score #zs room matches 3 run fill 18 201 24 18 207 25 minecraft:diorite
execute if score #zs room matches 3 run fill 18 208 24 18 208 25 minecraft:podzol
execute if score #zs room matches 3 run fill 4 186 6 11 199 11 minecraft:stone
execute if score #zs room matches 3 run fill 0 186 31 12 199 35 minecraft:stone
execute if score #zs room matches 3 run fill 14 186 31 19 199 35 minecraft:stone
execute if score #zs room matches 3 run fill 5 186 7 10 186 10 minecraft:clay
execute if score #zs room matches 3 run fill 5 187 7 10 188 10 minecraft:water
execute if score #zs room matches 3 run fill 5 189 7 10 201 10 minecraft:air
execute if score #zs room matches 3 run fill 1 186 32 11 186 34 minecraft:clay
execute if score #zs room matches 3 run fill 1 187 32 11 188 34 minecraft:water
execute if score #zs room matches 3 run fill 1 189 32 11 201 34 minecraft:air
execute if score #zs room matches 3 run fill 15 186 32 18 186 34 minecraft:clay
execute if score #zs room matches 3 run fill 15 187 32 18 188 34 minecraft:water
execute if score #zs room matches 3 run fill 15 189 32 18 201 34 minecraft:air
execute if score #zs room matches 3 run fill 9 199 13 11 199 14 minecraft:clay
execute if score #zs room matches 3 run fill 9 200 13 11 200 14 minecraft:water
execute if score #zs room matches 3 run fill 3 199 14 4 199 16 minecraft:clay
execute if score #zs room matches 3 run fill 3 200 14 4 200 16 minecraft:water
execute if score #zs room matches 3 run fill 5 199 15 10 199 15 minecraft:clay
execute if score #zs room matches 3 run fill 5 200 15 10 200 15 minecraft:water
execute if score #zs room matches 3 run fill 5 199 16 5 199 16 minecraft:clay
execute if score #zs room matches 3 run fill 5 200 16 5 200 16 minecraft:water
execute if score #zs room matches 3 run fill 4 199 19 5 199 19 minecraft:clay
execute if score #zs room matches 3 run fill 4 200 19 5 200 19 minecraft:water
execute if score #zs room matches 3 run fill 13 199 25 13 199 26 minecraft:clay
execute if score #zs room matches 3 run fill 13 200 25 13 200 26 minecraft:water
execute if score #zs room matches 3 run fill 3 199 26 12 199 27 minecraft:clay
execute if score #zs room matches 3 run fill 3 200 26 12 200 27 minecraft:water
execute if score #zs room matches 3 run fill 1 199 27 2 199 28 minecraft:clay
execute if score #zs room matches 3 run fill 1 200 27 2 200 28 minecraft:water
execute if score #zs room matches 3 run fill 5 199 28 7 199 29 minecraft:clay
execute if score #zs room matches 3 run fill 5 200 28 7 200 29 minecraft:water
execute if score #zs room matches 3 run fill 7 199 37 18 199 38 minecraft:clay
execute if score #zs room matches 3 run fill 7 200 37 18 200 38 minecraft:water
execute if score #zs room matches 3 run fill 3 200 17 4 200 17 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 4 200 18 5 200 18 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 8 200 13 8 200 14 minecraft:sand
execute if score #zs room matches 3 run fill 2 200 14 2 200 15 minecraft:sand
execute if score #zs room matches 3 run fill 5 200 14 7 200 14 minecraft:sand
execute if score #zs room matches 3 run fill 5 200 17 5 200 17 minecraft:sand
execute if score #zs room matches 3 run fill 4 200 28 4 200 29 minecraft:sand
execute if score #zs room matches 3 run fill 8 200 28 8 200 28 minecraft:sand
execute if score #zs room matches 3 run fill 6 200 37 6 200 38 minecraft:sand
execute if score #zs room matches 3 run setblock 3 200 14 minecraft:seagrass
execute if score #zs room matches 3 run setblock 3 200 16 minecraft:seagrass
execute if score #zs room matches 3 run setblock 4 200 16 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 3 run setblock 5 200 26 minecraft:seagrass
execute if score #zs room matches 3 run setblock 5 200 28 minecraft:seagrass
execute if score #zs room matches 3 run setblock 6 200 15 minecraft:seagrass
execute if score #zs room matches 3 run setblock 10 200 14 minecraft:seagrass
execute if score #zs room matches 3 run setblock 10 200 38 minecraft:seagrass
execute if score #zs room matches 3 run setblock 13 200 25 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 3 run setblock 14 200 38 minecraft:seagrass
execute if score #zs room matches 3 run setblock 17 200 38 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 positioned 5 201 11 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned 4 201 38 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned 4 201 23 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned 1 201 35 run function rlk:room/prop/fo_crates
execute if score #zs room matches 6 positioned 11 201 31 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned 1 202 9 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 6 positioned 16 203 27 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 12 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 17 201 29 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 7 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 5 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 16 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 13 201 21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 12 201 20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 4 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 11 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 4 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 7 201 3 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 6 201 12 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 1 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 7 201 19 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 run setblock 1 208 18 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 1 208 20 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 1 208 21 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 1 208 22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 17 209 21 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 17 209 22 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 17 209 23 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 17 209 25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 18 209 22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 18 209 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 18 209 25 minecraft:short_grass keep
return 7
