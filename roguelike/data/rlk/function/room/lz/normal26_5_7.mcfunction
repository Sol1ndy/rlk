# 구역 건설 (normal26_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 20 39 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 21 39 208 38 minecraft:air
execute if score #zs room matches 1 run fill 21 209 21 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 21 58 208 39 minecraft:air
execute if score #zs room matches 2 run fill 40 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 41 201 40 58 208 58 minecraft:air
execute if score #zs room matches 4 run fill 41 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 51 200 36 52 200 38 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 27 200 33 31 200 35 minecraft:gravel
execute if score #zs room matches 4 run fill 56 200 52 57 200 55 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 48 200 32 50 200 35 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 31 200 21 35 200 22 minecraft:gravel
execute if score #zs room matches 4 run fill 47 200 38 50 200 40 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 49 200 49 51 200 51 minecraft:calcite
execute if score #zs room matches 4 run fill 47 200 42 48 200 45 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 207 23 20 209 25 minecraft:calcite
execute if score #zs room matches 4 run fill 20 210 28 20 210 28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 204 21 20 206 21 minecraft:calcite
execute if score #zs room matches 4 run fill 20 209 32 20 210 34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 30 209 20 35 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 22 210 20 24 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 33 209 20 38 210 20 minecraft:calcite
execute if score #zs room matches 4 run fill 27 202 20 32 205 20 minecraft:diorite
execute if score #zs room matches 4 run fill 31 210 39 36 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 32 209 39 36 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 30 205 39 31 205 39 minecraft:calcite
execute if score #zs room matches 4 run fill 22 209 39 27 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 24 210 39 24 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 34 210 39 34 210 39 minecraft:calcite
execute if score #zs room matches 4 run fill 59 202 32 59 204 36 minecraft:prismarine
execute if score #zs room matches 4 run fill 59 208 21 59 210 26 minecraft:diorite
execute if score #zs room matches 4 run fill 59 210 36 59 210 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 201 32 59 202 36 minecraft:calcite
execute if score #zs room matches 4 run fill 41 209 20 42 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 54 210 20 59 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 41 210 20 45 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 42 209 20 43 210 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 207 49 40 208 52 minecraft:calcite
execute if score #zs room matches 4 run fill 40 210 49 40 210 52 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 201 54 40 201 55 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 210 47 40 210 49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 202 41 40 203 42 minecraft:calcite
execute if score #zs room matches 4 run fill 40 205 42 40 207 46 minecraft:diorite
execute if score #zs room matches 4 run fill 59 201 40 59 202 43 minecraft:diorite
execute if score #zs room matches 4 run fill 59 209 46 59 210 48 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 208 57 59 208 57 minecraft:calcite
execute if score #zs room matches 4 run fill 45 204 59 46 207 59 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 43 210 59 43 210 59 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 58 204 59 58 206 59 minecraft:calcite
execute if score #zs room matches 4 run fill 48 202 59 53 205 59 minecraft:calcite
execute if score #zs room matches 4 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 21 58 210 39 minecraft:air
execute if score #zs room matches 4 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 40 58 210 58 minecraft:air
execute if score #zs room matches 4 run fill 23 201 21 23 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 21 41 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 21 49 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 24 42 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 24 48 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 25 47 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 26 28 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 27 28 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 28 22 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 28 27 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 29 26 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 32 41 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 33 43 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 34 39 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 34 44 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 35 37 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 35 43 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 36 45 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 37 43 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 38 42 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 41 41 201 42 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 47 42 201 48 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 49 42 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 58 41 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 21 22 201 27 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 21 22 202 27 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 21 42 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill 42 202 21 42 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 21 48 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill 48 202 21 48 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 23 43 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 43 202 23 43 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 23 47 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 47 202 23 47 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 24 44 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 44 202 24 44 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 26 23 201 26 minecraft:dirt
execute if score #zs room matches 4 run fill 23 202 26 23 202 26 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 27 25 201 27 minecraft:dirt
execute if score #zs room matches 4 run fill 25 202 27 25 202 27 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 34 41 201 39 minecraft:dirt
execute if score #zs room matches 4 run fill 40 202 34 41 202 39 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 35 39 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill 38 202 35 39 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 35 42 201 37 minecraft:dirt
execute if score #zs room matches 4 run fill 42 202 35 42 202 37 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 36 43 201 36 minecraft:dirt
execute if score #zs room matches 4 run fill 43 202 36 43 202 36 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 40 41 201 40 minecraft:dirt
execute if score #zs room matches 4 run fill 41 202 40 41 202 40 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 49 41 201 57 minecraft:dirt
execute if score #zs room matches 4 run fill 41 202 49 41 202 57 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 21 47 202 22 minecraft:dirt
execute if score #zs room matches 4 run fill 43 203 21 47 203 22 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 23 44 202 23 minecraft:dirt
execute if score #zs room matches 4 run fill 44 203 23 44 203 23 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 47 53 206 47 minecraft:calcite
execute if score #zs room matches 4 run fill 52 207 47 53 207 47 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 48 53 206 48 minecraft:diorite
execute if score #zs room matches 4 run fill 52 207 48 53 207 48 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 23 46 207 23 minecraft:calcite
execute if score #zs room matches 4 run fill 45 208 23 46 208 23 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 27 23 207 28 minecraft:calcite
execute if score #zs room matches 4 run fill 23 208 27 23 208 28 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 27 29 207 28 minecraft:calcite
execute if score #zs room matches 4 run fill 29 208 27 29 208 28 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 28 30 207 28 minecraft:calcite
execute if score #zs room matches 4 run fill 30 208 28 30 208 28 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 36 37 207 38 minecraft:calcite
execute if score #zs room matches 4 run fill 36 208 36 37 208 38 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 38 35 207 38 minecraft:calcite
execute if score #zs room matches 4 run fill 34 208 38 35 208 38 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 42 58 207 44 minecraft:calcite
execute if score #zs room matches 4 run fill 57 208 42 58 208 44 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 44 56 207 44 minecraft:calcite
execute if score #zs room matches 4 run fill 56 208 44 56 208 44 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 24 46 207 24 minecraft:diorite
execute if score #zs room matches 4 run fill 45 208 24 46 208 24 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 27 24 207 28 minecraft:diorite
execute if score #zs room matches 4 run fill 24 208 27 24 208 28 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 27 30 207 27 minecraft:diorite
execute if score #zs room matches 4 run fill 30 208 27 30 208 27 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 36 35 207 37 minecraft:diorite
execute if score #zs room matches 4 run fill 34 208 36 35 208 37 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 40 58 207 41 minecraft:diorite
execute if score #zs room matches 4 run fill 56 208 40 58 208 41 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 42 56 207 43 minecraft:diorite
execute if score #zs room matches 4 run fill 56 208 42 56 208 43 minecraft:podzol
execute if score #zs room matches 4 run fill 20 186 31 27 199 39 minecraft:stone
execute if score #zs room matches 4 run fill 44 186 39 49 199 48 minecraft:stone
execute if score #zs room matches 4 run fill 44 186 47 48 199 50 minecraft:stone
execute if score #zs room matches 4 run fill 44 186 52 48 199 59 minecraft:stone
execute if score #zs room matches 4 run fill 21 186 32 26 186 38 minecraft:clay
execute if score #zs room matches 4 run fill 21 187 32 26 188 38 minecraft:water
execute if score #zs room matches 4 run fill 21 189 32 26 201 38 minecraft:air
execute if score #zs room matches 4 run fill 45 186 40 48 186 47 minecraft:clay
execute if score #zs room matches 4 run fill 45 187 40 48 188 47 minecraft:water
execute if score #zs room matches 4 run fill 45 189 40 48 201 47 minecraft:air
execute if score #zs room matches 4 run fill 45 186 48 47 186 49 minecraft:clay
execute if score #zs room matches 4 run fill 45 187 48 47 188 49 minecraft:water
execute if score #zs room matches 4 run fill 45 189 48 47 201 49 minecraft:air
execute if score #zs room matches 4 run fill 45 186 53 47 186 58 minecraft:clay
execute if score #zs room matches 4 run fill 45 187 53 47 188 58 minecraft:water
execute if score #zs room matches 4 run fill 45 189 53 47 201 58 minecraft:air
execute if score #zs room matches 4 run fill 36 199 21 37 199 33 minecraft:clay
execute if score #zs room matches 4 run fill 36 200 21 37 200 33 minecraft:water
execute if score #zs room matches 4 run fill 53 199 23 55 199 25 minecraft:clay
execute if score #zs room matches 4 run fill 53 200 23 55 200 25 minecraft:water
execute if score #zs room matches 4 run fill 38 199 24 39 199 32 minecraft:clay
execute if score #zs room matches 4 run fill 38 200 24 39 200 32 minecraft:water
execute if score #zs room matches 4 run fill 52 199 24 52 199 25 minecraft:clay
execute if score #zs room matches 4 run fill 52 200 24 52 200 25 minecraft:water
execute if score #zs room matches 4 run fill 56 199 24 56 199 33 minecraft:clay
execute if score #zs room matches 4 run fill 56 200 24 56 200 33 minecraft:water
execute if score #zs room matches 4 run fill 57 199 25 58 199 33 minecraft:clay
execute if score #zs room matches 4 run fill 57 200 25 58 200 33 minecraft:water
execute if score #zs room matches 4 run fill 35 199 26 35 199 31 minecraft:clay
execute if score #zs room matches 4 run fill 35 200 26 35 200 31 minecraft:water
execute if score #zs room matches 4 run fill 55 199 26 55 199 33 minecraft:clay
execute if score #zs room matches 4 run fill 55 200 26 55 200 33 minecraft:water
execute if score #zs room matches 4 run fill 40 199 28 40 199 30 minecraft:clay
execute if score #zs room matches 4 run fill 40 200 28 40 200 30 minecraft:water
execute if score #zs room matches 4 run fill 43 199 29 45 199 31 minecraft:clay
execute if score #zs room matches 4 run fill 43 200 29 45 200 31 minecraft:water
execute if score #zs room matches 4 run fill 29 199 32 30 199 36 minecraft:clay
execute if score #zs room matches 4 run fill 29 200 32 30 200 36 minecraft:water
execute if score #zs room matches 4 run fill 31 199 33 32 199 35 minecraft:clay
execute if score #zs room matches 4 run fill 31 200 33 32 200 35 minecraft:water
execute if score #zs room matches 4 run fill 41 200 29 42 200 31 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 52 200 22 53 200 22 minecraft:sand
execute if score #zs room matches 4 run fill 55 200 22 55 200 22 minecraft:sand
execute if score #zs room matches 4 run fill 38 200 23 40 200 23 minecraft:sand
execute if score #zs room matches 4 run fill 51 200 23 51 200 25 minecraft:sand
execute if score #zs room matches 4 run fill 57 200 23 57 200 24 minecraft:sand
execute if score #zs room matches 4 run fill 40 200 24 40 200 27 minecraft:sand
execute if score #zs room matches 4 run fill 58 200 24 58 200 24 minecraft:sand
execute if score #zs room matches 4 run fill 34 200 26 34 200 32 minecraft:sand
execute if score #zs room matches 4 run fill 29 200 31 30 200 31 minecraft:sand
execute if score #zs room matches 4 run fill 40 200 31 40 200 31 minecraft:sand
execute if score #zs room matches 4 run fill 32 200 32 33 200 32 minecraft:sand
execute if score #zs room matches 4 run fill 35 200 32 35 200 33 minecraft:sand
execute if score #zs room matches 4 run fill 38 200 33 39 200 33 minecraft:sand
execute if score #zs room matches 4 run fill 33 200 34 33 200 34 minecraft:sand
execute if score #zs room matches 4 run fill 55 200 34 58 200 34 minecraft:sand
execute if score #zs room matches 4 run fill 32 200 36 32 200 36 minecraft:sand
execute if score #zs room matches 4 run fill 29 200 37 31 200 37 minecraft:sand
execute if score #zs room matches 4 run setblock 31 200 33 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 36 200 21 minecraft:seagrass
execute if score #zs room matches 4 run setblock 36 200 27 minecraft:seagrass
execute if score #zs room matches 4 run setblock 37 200 26 minecraft:seagrass
execute if score #zs room matches 4 run setblock 37 200 30 minecraft:seagrass
execute if score #zs room matches 4 run setblock 38 200 27 minecraft:seagrass
execute if score #zs room matches 4 run setblock 38 200 29 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 39 200 29 minecraft:seagrass
execute if score #zs room matches 4 run setblock 40 200 30 minecraft:seagrass
execute if score #zs room matches 4 run setblock 45 200 29 minecraft:seagrass
execute if score #zs room matches 4 run setblock 45 200 31 minecraft:seagrass
execute if score #zs room matches 4 run setblock 54 200 24 minecraft:seagrass
execute if score #zs room matches 4 run setblock 54 200 25 minecraft:seagrass
execute if score #zs room matches 4 run setblock 55 200 27 minecraft:seagrass
execute if score #zs room matches 4 run setblock 55 200 29 minecraft:seagrass
execute if score #zs room matches 4 run setblock 55 200 31 minecraft:seagrass
execute if score #zs room matches 4 run setblock 55 200 32 minecraft:seagrass
execute if score #zs room matches 4 run setblock 56 200 26 minecraft:seagrass
execute if score #zs room matches 4 run setblock 57 200 25 minecraft:seagrass
execute if score #zs room matches 4 run setblock 57 200 27 minecraft:seagrass
execute if score #zs room matches 4 run setblock 58 200 29 minecraft:seagrass
execute if score #zs room matches 5 positioned 50 201 58 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 6 positioned 21 203 25 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 48 201 52 run function rlk:room/prop/fo_bench
execute if score #zs room matches 8 positioned 51 201 40 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned 52 201 55 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned 44 201 39 run function rlk:room/prop/fo_bench
execute if score #zs room matches 9 positioned 43 201 42 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned 23 201 31 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned 50 201 37 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned 26 202 26 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned 41 203 36 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 49 201 24 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned 49 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 54 201 58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 44 201 48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 47 201 40 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 29 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 50 201 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 33 201 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 40 201 26 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 44 201 28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 57 201 53 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 56 201 39 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 33 201 36 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 57 201 48 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 58 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 49 201 55 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 40 203 37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 33 201 32 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 42 202 48 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 28 201 21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 42 202 48 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 46 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 44 201 43 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 52 201 49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 46 201 58 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 run setblock 24 209 27 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 30 209 27 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 30 209 28 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 34 209 36 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 34 209 37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 35 209 36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 35 209 37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 36 209 36 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 36 209 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 37 209 36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 37 209 37 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 37 209 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 45 209 23 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 45 209 24 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 46 209 23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 46 209 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 52 208 47 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 53 208 47 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 56 209 41 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 56 209 42 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 56 209 43 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 57 209 40 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 57 209 42 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 57 209 44 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 58 209 40 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 58 209 41 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 58 209 43 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 58 209 44 minecraft:birch_leaves[persistent=true] keep
return 10
