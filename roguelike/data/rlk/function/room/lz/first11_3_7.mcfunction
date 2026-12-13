# 구역 건설 (first11_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 4 run fill 29 200 30 33 200 33 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 45 200 40 48 200 41 minecraft:moss_block
execute if score #zs room matches 4 run fill 29 200 31 32 200 32 minecraft:gravel
execute if score #zs room matches 4 run fill 28 200 37 32 200 38 minecraft:moss_block
execute if score #zs room matches 4 run fill 47 200 40 49 200 41 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 204 31 20 207 31 minecraft:diorite
execute if score #zs room matches 4 run fill 20 209 29 20 210 34 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 34 20 210 38 minecraft:calcite
execute if score #zs room matches 4 run fill 20 203 31 20 206 31 minecraft:calcite
execute if score #zs room matches 4 run fill 28 210 20 31 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 30 207 20 32 207 20 minecraft:diorite
execute if score #zs room matches 4 run fill 26 210 20 31 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 29 209 39 33 210 39 minecraft:diorite
execute if score #zs room matches 4 run fill 59 210 32 59 210 35 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 201 28 59 202 29 minecraft:calcite
execute if score #zs room matches 4 run fill 59 210 36 59 210 38 minecraft:calcite
execute if score #zs room matches 4 run fill 59 202 37 59 202 37 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 59 206 28 59 209 30 minecraft:prismarine
execute if score #zs room matches 4 run fill 59 209 30 59 210 33 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 43 210 20 48 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 50 207 20 52 209 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 47 210 20 47 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 43 209 20 45 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 201 20 45 203 20 minecraft:calcite
execute if score #zs room matches 4 run fill 40 203 51 40 205 55 minecraft:calcite
execute if score #zs room matches 4 run fill 40 207 53 40 210 56 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 201 52 40 202 55 minecraft:diorite
execute if score #zs room matches 4 run fill 40 210 50 40 210 54 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 209 46 40 210 51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 210 47 59 210 47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 206 41 59 206 41 minecraft:diorite
execute if score #zs room matches 4 run fill 59 202 54 59 202 59 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 59 209 47 59 210 51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 51 210 59 51 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 201 59 41 201 59 minecraft:calcite
execute if score #zs room matches 4 run fill 47 205 59 49 208 59 minecraft:calcite
execute if score #zs room matches 4 run fill 40 210 59 41 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 47 204 59 47 204 59 minecraft:calcite
execute if score #zs room matches 4 run fill 42 203 59 42 204 59 minecraft:moss_block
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
execute if score #zs room matches 4 run fill 22 201 21 32 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 21 54 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 22 21 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 22 33 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 22 53 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 23 28 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 23 32 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 24 28 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 25 30 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 26 31 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 26 58 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 27 29 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 27 41 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 27 58 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 28 40 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 28 42 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 29 39 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 30 38 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 31 37 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 33 39 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 34 41 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 34 43 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 35 41 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 44 58 201 54 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 45 55 201 53 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 46 54 201 55 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 47 53 201 56 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 50 52 201 56 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 51 48 201 51 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 29 30 201 29 minecraft:calcite
execute if score #zs room matches 4 run fill 30 202 29 30 202 29 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 21 58 201 25 minecraft:dirt
execute if score #zs room matches 4 run fill 55 202 21 58 202 25 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 27 30 201 28 minecraft:dirt
execute if score #zs room matches 4 run fill 30 202 27 30 202 28 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 29 41 201 33 minecraft:dirt
execute if score #zs room matches 4 run fill 40 202 29 41 202 33 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 30 39 201 32 minecraft:dirt
execute if score #zs room matches 4 run fill 39 202 30 39 202 32 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 29 31 202 29 minecraft:calcite
execute if score #zs room matches 4 run fill 31 203 29 31 203 29 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 27 31 202 27 minecraft:diorite
execute if score #zs room matches 4 run fill 31 203 27 31 203 27 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 28 31 202 28 minecraft:dirt
execute if score #zs room matches 4 run fill 31 203 28 31 203 28 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 26 35 203 29 minecraft:calcite
execute if score #zs room matches 4 run fill 33 204 26 35 204 29 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 28 32 203 29 minecraft:calcite
execute if score #zs room matches 4 run fill 32 204 28 32 204 29 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 26 32 203 27 minecraft:diorite
execute if score #zs room matches 4 run fill 32 204 26 32 204 27 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 26 38 203 29 minecraft:diorite
execute if score #zs room matches 4 run fill 36 204 26 38 204 29 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 47 52 205 47 minecraft:calcite
execute if score #zs room matches 4 run fill 51 206 47 52 206 47 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 48 52 205 48 minecraft:diorite
execute if score #zs room matches 4 run fill 51 206 48 52 206 48 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 23 30 207 23 minecraft:calcite
execute if score #zs room matches 4 run fill 29 208 23 30 208 23 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 23 48 207 23 minecraft:calcite
execute if score #zs room matches 4 run fill 47 208 23 48 208 23 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 24 29 207 24 minecraft:calcite
execute if score #zs room matches 4 run fill 29 208 24 29 208 24 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 24 48 207 24 minecraft:calcite
execute if score #zs room matches 4 run fill 48 208 24 48 208 24 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 21 38 207 23 minecraft:diorite
execute if score #zs room matches 4 run fill 36 208 21 38 208 23 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 24 30 207 24 minecraft:diorite
execute if score #zs room matches 4 run fill 30 208 24 30 208 24 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 24 47 207 24 minecraft:diorite
execute if score #zs room matches 4 run fill 47 208 24 47 208 24 minecraft:podzol
execute if score #zs room matches 4 run fill 26 199 30 31 199 31 minecraft:clay
execute if score #zs room matches 4 run fill 26 200 30 31 200 31 minecraft:water
execute if score #zs room matches 4 run fill 26 199 32 30 199 32 minecraft:clay
execute if score #zs room matches 4 run fill 26 200 32 30 200 32 minecraft:water
execute if score #zs room matches 4 run fill 27 199 33 29 199 33 minecraft:clay
execute if score #zs room matches 4 run fill 27 200 33 29 200 33 minecraft:water
execute if score #zs room matches 4 run fill 41 199 55 43 199 56 minecraft:clay
execute if score #zs room matches 4 run fill 41 200 55 43 200 56 minecraft:water
execute if score #zs room matches 4 run fill 46 199 55 48 199 56 minecraft:clay
execute if score #zs room matches 4 run fill 46 200 55 48 200 56 minecraft:water
execute if score #zs room matches 4 run fill 45 200 54 45 200 55 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 44 200 55 44 200 56 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 26 200 33 26 200 34 minecraft:sand
execute if score #zs room matches 4 run setblock 26 200 31 minecraft:seagrass
execute if score #zs room matches 4 run setblock 27 200 30 minecraft:seagrass
execute if score #zs room matches 4 run setblock 27 200 31 minecraft:seagrass
execute if score #zs room matches 4 run setblock 28 200 32 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 positioned 34 201 36 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned 28 201 37 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned 46 201 45 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned 45 201 50 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned 40 201 36 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned 55 202 50 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 30 202 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 25 201 24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 23 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 31 201 37 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 33 201 38 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 47 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 35 205 27 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 56 203 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 47 201 42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 47 201 48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 54 202 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 42 201 35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 41 201 58 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 22 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 58 201 41 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 45 201 58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 36 205 29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 29 202 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 44 201 47 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 29 202 26 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 56 201 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 42 201 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 56 201 43 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 22 201 35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 52 201 46 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 51 202 50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 57 202 50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 run setblock 29 209 23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 30 209 23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 36 209 21 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 36 209 22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 37 209 21 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 37 209 23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 47 209 24 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 48 209 23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 48 209 24 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 51 207 48 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned 51 201 41 run function rlk:room/prop/fo_tree_b
return 6
