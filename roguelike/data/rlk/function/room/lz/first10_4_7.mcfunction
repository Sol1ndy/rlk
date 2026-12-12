# 구역 건설 (first10_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 21 58 208 39 minecraft:air
execute if score #zs room matches 2 run fill 41 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 40 58 208 58 minecraft:air
execute if score #zs room matches 3 run fill 41 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 47 200 35 50 200 36 minecraft:moss_block
execute if score #zs room matches 3 run fill 44 200 29 45 200 30 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 210 30 40 210 34 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 40 202 36 40 203 39 minecraft:prismarine
execute if score #zs room matches 3 run fill 40 210 32 40 210 37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 40 209 26 40 210 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 209 23 59 210 27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 210 36 59 210 37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 209 24 59 210 29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 210 35 59 210 39 minecraft:calcite
execute if score #zs room matches 3 run fill 59 204 26 59 206 29 minecraft:diorite
execute if score #zs room matches 3 run fill 47 201 20 48 204 20 minecraft:moss_block
execute if score #zs room matches 3 run fill 54 210 20 57 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 50 202 20 51 203 20 minecraft:diorite
execute if score #zs room matches 3 run fill 40 210 50 40 210 51 minecraft:diorite
execute if score #zs room matches 3 run fill 40 209 51 40 210 51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 40 210 49 40 210 53 minecraft:diorite
execute if score #zs room matches 3 run fill 40 210 52 40 210 56 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 40 205 41 40 206 44 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 210 41 40 210 41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 204 41 59 205 44 minecraft:moss_block
execute if score #zs room matches 3 run fill 59 201 48 59 201 53 minecraft:calcite
execute if score #zs room matches 3 run fill 59 203 50 59 205 51 minecraft:calcite
execute if score #zs room matches 3 run fill 52 210 59 57 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 56 202 59 58 205 59 minecraft:moss_block
execute if score #zs room matches 3 run fill 54 206 59 58 209 59 minecraft:diorite
execute if score #zs room matches 3 run fill 49 205 59 51 208 59 minecraft:moss_block
execute if score #zs room matches 3 run fill 44 208 59 48 210 59 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 21 58 210 39 minecraft:air
execute if score #zs room matches 4 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 40 58 210 58 minecraft:air
execute if score #zs room matches 4 run fill 55 201 31 58 201 36 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 32 54 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 33 53 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 37 58 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 48 48 201 51 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 49 49 201 51 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 51 51 201 52 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 52 46 201 57 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 53 51 201 57 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 56 45 201 57 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 56 50 201 57 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 57 49 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 52 49 201 56 minecraft:dirt
execute if score #zs room matches 4 run fill 47 202 52 49 202 56 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 53 50 201 55 minecraft:dirt
execute if score #zs room matches 4 run fill 50 202 53 50 202 55 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 30 51 205 32 minecraft:calcite
execute if score #zs room matches 4 run fill 51 206 30 51 206 32 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 31 50 205 31 minecraft:calcite
execute if score #zs room matches 4 run fill 50 206 31 50 206 31 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 31 52 205 31 minecraft:calcite
execute if score #zs room matches 4 run fill 52 206 31 52 206 31 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 47 54 205 47 minecraft:calcite
execute if score #zs room matches 4 run fill 53 206 47 54 206 47 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 48 54 205 48 minecraft:diorite
execute if score #zs room matches 4 run fill 52 206 48 54 206 48 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 49 53 205 49 minecraft:diorite
execute if score #zs room matches 4 run fill 52 206 49 53 206 49 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 24 41 206 25 minecraft:calcite
execute if score #zs room matches 4 run fill 41 207 24 41 207 25 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 24 42 206 27 minecraft:diorite
execute if score #zs room matches 4 run fill 42 207 24 42 207 27 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 26 41 206 27 minecraft:diorite
execute if score #zs room matches 4 run fill 41 207 26 41 207 27 minecraft:podzol
execute if score #zs room matches 4 run fill 50 199 21 51 199 27 minecraft:clay
execute if score #zs room matches 4 run fill 50 200 21 51 200 27 minecraft:water
execute if score #zs room matches 4 run fill 49 199 23 49 199 28 minecraft:clay
execute if score #zs room matches 4 run fill 49 200 23 49 200 28 minecraft:water
execute if score #zs room matches 4 run fill 52 199 23 53 199 27 minecraft:clay
execute if score #zs room matches 4 run fill 52 200 23 53 200 27 minecraft:water
execute if score #zs room matches 4 run fill 50 199 28 50 199 28 minecraft:clay
execute if score #zs room matches 4 run fill 50 200 28 50 200 28 minecraft:water
execute if score #zs room matches 4 run fill 41 199 30 46 199 35 minecraft:clay
execute if score #zs room matches 4 run fill 41 200 30 46 200 35 minecraft:water
execute if score #zs room matches 4 run fill 47 199 31 47 199 35 minecraft:clay
execute if score #zs room matches 4 run fill 47 200 31 47 200 35 minecraft:water
execute if score #zs room matches 4 run fill 41 199 36 45 199 36 minecraft:clay
execute if score #zs room matches 4 run fill 41 200 36 45 200 36 minecraft:water
execute if score #zs room matches 4 run fill 41 199 37 42 199 39 minecraft:clay
execute if score #zs room matches 4 run fill 41 200 37 42 200 39 minecraft:water
execute if score #zs room matches 4 run fill 52 199 54 53 199 55 minecraft:clay
execute if score #zs room matches 4 run fill 52 200 54 53 200 55 minecraft:water
execute if score #zs room matches 4 run fill 54 199 55 58 199 56 minecraft:clay
execute if score #zs room matches 4 run fill 54 200 55 58 200 56 minecraft:water
execute if score #zs room matches 4 run fill 48 200 22 49 200 22 minecraft:sand
execute if score #zs room matches 4 run fill 53 200 22 53 200 22 minecraft:sand
execute if score #zs room matches 4 run fill 48 200 23 48 200 23 minecraft:sand
execute if score #zs room matches 4 run fill 54 200 23 54 200 26 minecraft:sand
execute if score #zs room matches 4 run fill 48 200 25 48 200 26 minecraft:sand
execute if score #zs room matches 4 run fill 52 200 28 54 200 28 minecraft:sand
execute if score #zs room matches 4 run fill 41 200 29 47 200 29 minecraft:sand
execute if score #zs room matches 4 run fill 47 200 30 48 200 30 minecraft:sand
execute if score #zs room matches 4 run fill 48 200 31 48 200 35 minecraft:sand
execute if score #zs room matches 4 run fill 41 200 40 42 200 40 minecraft:sand
execute if score #zs room matches 4 run setblock 42 200 30 minecraft:seagrass
execute if score #zs room matches 4 run setblock 44 200 34 minecraft:seagrass
execute if score #zs room matches 4 run setblock 45 200 30 minecraft:seagrass
execute if score #zs room matches 4 run setblock 46 200 33 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 49 200 24 minecraft:seagrass
execute if score #zs room matches 4 run setblock 50 200 21 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 50 200 22 minecraft:seagrass
execute if score #zs room matches 4 run setblock 50 200 24 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 50 200 25 minecraft:seagrass
execute if score #zs room matches 4 run setblock 50 200 26 minecraft:seagrass
execute if score #zs room matches 4 run setblock 51 200 21 minecraft:seagrass
execute if score #zs room matches 4 run setblock 51 200 22 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 51 200 24 minecraft:seagrass
execute if score #zs room matches 4 run setblock 52 200 27 minecraft:seagrass
execute if score #zs room matches 4 run setblock 52 200 54 minecraft:seagrass
execute if score #zs room matches 4 run setblock 53 200 24 minecraft:seagrass
execute if score #zs room matches 4 positioned 58 201 28 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned 47 202 58 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 4 positioned 58 201 51 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned 55 201 21 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 4 positioned 55 201 41 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 50 202 57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 57 201 44 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 53 201 39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 52 201 35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 52 201 30 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 47 201 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 42 201 48 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 56 201 54 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 52 201 39 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 58 202 39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 57 201 37 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 50 201 34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 54 202 34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 55 201 51 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 42 201 53 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 56 201 58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 48 201 41 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 run setblock 41 208 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 41 208 26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 41 208 27 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 42 208 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 42 208 27 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 50 207 31 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 51 207 30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 51 207 31 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 52 207 31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 52 207 48 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 52 207 49 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 53 207 48 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 53 207 49 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 54 207 47 minecraft:birch_leaves[persistent=true] keep
return 5
