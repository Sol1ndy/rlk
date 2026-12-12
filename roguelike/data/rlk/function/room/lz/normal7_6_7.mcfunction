# 구역 건설 (normal7_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill 40 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 21 58 208 38 minecraft:air
execute if score #zs room matches 3 run fill 40 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 31 200 29 34 200 32 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 40 200 34 44 200 36 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 25 200 33 28 200 35 minecraft:gravel
execute if score #zs room matches 3 run fill 41 200 23 45 200 24 minecraft:calcite
execute if score #zs room matches 3 run fill 51 200 23 52 200 24 minecraft:calcite
execute if score #zs room matches 3 run fill 22 200 27 25 200 30 minecraft:calcite
execute if score #zs room matches 3 run fill 20 207 35 20 208 35 minecraft:diorite
execute if score #zs room matches 3 run fill 20 209 33 20 210 37 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 20 209 25 20 210 28 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 20 201 22 20 203 23 minecraft:diorite
execute if score #zs room matches 3 run fill 20 209 26 20 210 27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 27 201 20 31 201 20 minecraft:moss_block
execute if score #zs room matches 3 run fill 32 208 20 35 208 20 minecraft:calcite
execute if score #zs room matches 3 run fill 27 204 20 32 206 20 minecraft:diorite
execute if score #zs room matches 3 run fill 31 210 20 35 210 20 minecraft:diorite
execute if score #zs room matches 3 run fill 33 204 20 34 205 20 minecraft:moss_block
execute if score #zs room matches 3 run fill 26 207 20 28 209 20 minecraft:moss_block
execute if score #zs room matches 3 run fill 35 202 39 38 203 39 minecraft:moss_block
execute if score #zs room matches 3 run fill 29 210 39 34 210 39 minecraft:calcite
execute if score #zs room matches 3 run fill 33 210 39 34 210 39 minecraft:calcite
execute if score #zs room matches 3 run fill 25 210 39 28 210 39 minecraft:prismarine
execute if score #zs room matches 3 run fill 59 210 24 59 210 27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 207 32 59 208 36 minecraft:moss_block
execute if score #zs room matches 3 run fill 59 203 30 59 204 34 minecraft:diorite
execute if score #zs room matches 3 run fill 59 210 26 59 210 29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 209 25 59 209 29 minecraft:moss_block
execute if score #zs room matches 3 run fill 52 201 20 57 202 20 minecraft:moss_block
execute if score #zs room matches 3 run fill 45 208 20 49 210 20 minecraft:moss_block
execute if score #zs room matches 3 run fill 43 209 20 43 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 47 209 39 48 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 49 210 39 53 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 45 202 39 47 204 39 minecraft:calcite
execute if score #zs room matches 3 run fill 47 202 39 50 204 39 minecraft:calcite
execute if score #zs room matches 3 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 21 58 210 38 minecraft:air
execute if score #zs room matches 4 run fill 26 201 21 32 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 22 26 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 22 32 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 23 25 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 23 33 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 23 58 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 24 55 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 26 54 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 27 31 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 27 52 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 28 30 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 28 49 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 29 48 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 29 51 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 29 55 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 30 58 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 32 58 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 34 47 201 36 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 35 49 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 35 57 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 37 51 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 37 56 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 38 54 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 22 31 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill 27 202 22 31 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 24 28 201 26 minecraft:dirt
execute if score #zs room matches 4 run fill 27 202 24 28 202 26 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 24 31 201 26 minecraft:dirt
execute if score #zs room matches 4 run fill 31 202 24 31 202 26 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 25 58 201 29 minecraft:dirt
execute if score #zs room matches 4 run fill 56 202 25 58 202 29 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 26 30 201 26 minecraft:dirt
execute if score #zs room matches 4 run fill 29 202 26 30 202 26 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 26 55 201 28 minecraft:dirt
execute if score #zs room matches 4 run fill 55 202 26 55 202 28 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 29 54 201 37 minecraft:dirt
execute if score #zs room matches 4 run fill 52 202 29 54 202 37 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 30 51 201 31 minecraft:dirt
execute if score #zs room matches 4 run fill 50 202 30 51 202 31 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 30 56 201 36 minecraft:dirt
execute if score #zs room matches 4 run fill 55 202 30 56 202 36 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 32 49 201 34 minecraft:dirt
execute if score #zs room matches 4 run fill 49 202 32 49 202 34 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 32 57 201 34 minecraft:dirt
execute if score #zs room matches 4 run fill 57 202 32 57 202 34 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 34 51 201 36 minecraft:dirt
execute if score #zs room matches 4 run fill 50 202 34 51 202 36 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 24 29 207 25 minecraft:calcite
execute if score #zs room matches 4 run fill 29 208 24 29 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 24 53 207 25 minecraft:calcite
execute if score #zs room matches 4 run fill 53 208 24 53 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 32 51 207 33 minecraft:calcite
execute if score #zs room matches 4 run fill 50 208 32 51 208 33 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 24 30 207 25 minecraft:diorite
execute if score #zs room matches 4 run fill 30 208 24 30 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 24 54 207 25 minecraft:diorite
execute if score #zs room matches 4 run fill 54 208 24 54 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill 43 199 24 45 199 25 minecraft:clay
execute if score #zs room matches 4 run fill 43 200 24 45 200 25 minecraft:water
execute if score #zs room matches 4 run fill 46 199 25 46 199 26 minecraft:clay
execute if score #zs room matches 4 run fill 46 200 25 46 200 26 minecraft:water
execute if score #zs room matches 4 run fill 45 199 26 45 199 26 minecraft:clay
execute if score #zs room matches 4 run fill 45 200 26 45 200 26 minecraft:water
execute if score #zs room matches 4 run fill 27 199 29 31 199 29 minecraft:clay
execute if score #zs room matches 4 run fill 27 200 29 31 200 29 minecraft:water
execute if score #zs room matches 4 run fill 28 199 30 30 199 30 minecraft:clay
execute if score #zs room matches 4 run fill 28 200 30 30 200 30 minecraft:water
execute if score #zs room matches 4 run fill 31 199 33 32 199 35 minecraft:clay
execute if score #zs room matches 4 run fill 31 200 33 32 200 35 minecraft:water
execute if score #zs room matches 4 run fill 45 199 34 46 199 38 minecraft:clay
execute if score #zs room matches 4 run fill 45 200 34 46 200 38 minecraft:water
execute if score #zs room matches 4 run fill 40 199 35 44 199 38 minecraft:clay
execute if score #zs room matches 4 run fill 40 200 35 44 200 38 minecraft:water
execute if score #zs room matches 4 run fill 47 199 37 47 199 38 minecraft:clay
execute if score #zs room matches 4 run fill 47 200 37 47 200 38 minecraft:water
execute if score #zs room matches 4 run fill 32 199 38 33 199 38 minecraft:clay
execute if score #zs room matches 4 run fill 32 200 38 33 200 38 minecraft:water
execute if score #zs room matches 4 run fill 31 200 36 32 200 37 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 43 200 23 46 200 23 minecraft:sand
execute if score #zs room matches 4 run fill 42 200 24 42 200 25 minecraft:sand
execute if score #zs room matches 4 run fill 26 200 28 26 200 29 minecraft:sand
execute if score #zs room matches 4 run fill 32 200 28 32 200 30 minecraft:sand
execute if score #zs room matches 4 run fill 27 200 30 27 200 31 minecraft:sand
execute if score #zs room matches 4 run fill 28 200 31 28 200 31 minecraft:sand
execute if score #zs room matches 4 run fill 30 200 31 30 200 31 minecraft:sand
execute if score #zs room matches 4 run fill 39 200 35 39 200 38 minecraft:sand
execute if score #zs room matches 4 run fill 48 200 38 48 200 38 minecraft:sand
execute if score #zs room matches 4 run setblock 28 200 29 minecraft:seagrass
execute if score #zs room matches 4 run setblock 31 200 34 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 43 200 25 minecraft:seagrass
execute if score #zs room matches 4 run setblock 43 200 37 minecraft:seagrass
execute if score #zs room matches 4 run setblock 46 200 34 minecraft:seagrass
execute if score #zs room matches 4 run setblock 46 200 36 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 positioned 57 203 29 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 4 positioned 26 202 26 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 4 positioned 53 203 29 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 4 positioned 25 201 21 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 43 201 28 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 51 202 28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 37 201 24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 22 201 28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 51 201 25 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 22 201 22 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 29 201 34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 36 201 32 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 41 201 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 48 201 22 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 57 203 28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 33 201 31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 24 201 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 23 201 34 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 21 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 32 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 run setblock 29 209 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 29 209 25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 30 209 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 30 209 25 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 50 209 32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 50 209 33 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 53 209 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 53 209 25 minecraft:birch_leaves[persistent=true] keep
return 5
