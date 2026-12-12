# 구역 건설 (normal20_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 18 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 40 19 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 59 18 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 40 18 208 58 minecraft:air
execute if score #zs room matches 3 run fill 1 209 40 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 3 200 40 6 200 43 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 15 200 57 16 200 58 minecraft:gravel
execute if score #zs room matches 3 run fill 10 200 39 11 200 42 minecraft:moss_block
execute if score #zs room matches 3 run fill 3 200 34 7 200 36 minecraft:gravel
execute if score #zs room matches 3 run fill 4 200 30 5 200 31 minecraft:calcite
execute if score #zs room matches 3 run fill 2 200 41 6 200 44 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 202 23 0 203 26 minecraft:calcite
execute if score #zs room matches 3 run fill 0 209 30 0 210 33 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 204 25 0 204 29 minecraft:calcite
execute if score #zs room matches 3 run fill 0 210 26 0 210 26 minecraft:prismarine
execute if score #zs room matches 3 run fill 0 209 24 0 210 29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 29 0 210 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 208 38 19 210 39 minecraft:calcite
execute if score #zs room matches 3 run fill 19 201 30 19 201 30 minecraft:diorite
execute if score #zs room matches 3 run fill 19 201 33 19 204 33 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 201 29 19 201 33 minecraft:moss_block
execute if score #zs room matches 3 run fill 13 210 20 15 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 9 207 20 9 207 20 minecraft:moss_block
execute if score #zs room matches 3 run fill 8 210 20 13 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 10 203 20 15 205 20 minecraft:calcite
execute if score #zs room matches 3 run fill 0 209 51 0 210 51 minecraft:diorite
execute if score #zs room matches 3 run fill 0 209 47 0 210 52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 206 45 0 206 48 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 209 57 0 210 57 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 203 44 19 205 47 minecraft:calcite
execute if score #zs room matches 3 run fill 19 210 51 19 210 53 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 209 55 19 210 57 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 209 50 19 210 55 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 3 209 59 8 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 14 201 59 15 204 59 minecraft:prismarine
execute if score #zs room matches 3 run fill 2 202 59 2 202 59 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill 16 202 59 18 205 59 minecraft:calcite
execute if score #zs room matches 3 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 21 18 210 39 minecraft:air
execute if score #zs room matches 3 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 40 18 210 58 minecraft:air
execute if score #zs room matches 3 run fill 13 201 23 14 201 23 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 24 16 201 24 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 25 16 201 25 minecraft:podzol
execute if score #zs room matches 3 run fill 9 201 26 9 201 28 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 26 17 201 29 minecraft:podzol
execute if score #zs room matches 3 run fill 10 201 29 10 201 30 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 29 16 201 29 minecraft:podzol
execute if score #zs room matches 3 run fill 11 201 30 11 201 30 minecraft:podzol
execute if score #zs room matches 3 run fill 18 201 30 18 201 30 minecraft:podzol
execute if score #zs room matches 3 run fill 12 201 31 13 201 33 minecraft:podzol
execute if score #zs room matches 3 run fill 13 201 34 14 201 35 minecraft:podzol
execute if score #zs room matches 3 run fill 18 201 34 18 201 35 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 35 17 201 36 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 44 17 201 47 minecraft:podzol
execute if score #zs room matches 3 run fill 6 201 45 14 201 47 minecraft:podzol
execute if score #zs room matches 3 run fill 6 201 48 12 201 48 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 48 16 201 48 minecraft:podzol
execute if score #zs room matches 3 run fill 6 201 49 6 201 56 minecraft:podzol
execute if score #zs room matches 3 run fill 9 201 49 12 201 49 minecraft:podzol
execute if score #zs room matches 3 run fill 10 201 50 10 201 54 minecraft:podzol
execute if score #zs room matches 3 run fill 9 201 55 9 201 55 minecraft:podzol
execute if score #zs room matches 3 run fill 4 201 56 5 201 56 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 56 8 201 56 minecraft:podzol
execute if score #zs room matches 3 run fill 13 201 24 14 201 24 minecraft:dirt
execute if score #zs room matches 3 run fill 13 202 24 14 202 24 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 25 15 201 25 minecraft:dirt
execute if score #zs room matches 3 run fill 15 202 25 15 202 25 minecraft:podzol
execute if score #zs room matches 3 run fill 10 201 26 10 201 28 minecraft:dirt
execute if score #zs room matches 3 run fill 10 202 26 10 202 28 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 26 16 201 28 minecraft:dirt
execute if score #zs room matches 3 run fill 16 202 26 16 202 28 minecraft:podzol
execute if score #zs room matches 3 run fill 11 201 29 11 201 29 minecraft:dirt
execute if score #zs room matches 3 run fill 11 202 29 11 202 29 minecraft:podzol
execute if score #zs room matches 3 run fill 12 201 30 13 201 30 minecraft:dirt
execute if score #zs room matches 3 run fill 12 202 30 13 202 30 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 30 17 201 34 minecraft:dirt
execute if score #zs room matches 3 run fill 16 202 30 17 202 34 minecraft:podzol
execute if score #zs room matches 3 run fill 14 201 31 15 201 33 minecraft:dirt
execute if score #zs room matches 3 run fill 14 202 31 15 202 33 minecraft:podzol
execute if score #zs room matches 3 run fill 18 201 31 18 201 33 minecraft:dirt
execute if score #zs room matches 3 run fill 18 202 31 18 202 33 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 34 15 201 34 minecraft:dirt
execute if score #zs room matches 3 run fill 15 202 34 15 202 34 minecraft:podzol
execute if score #zs room matches 3 run fill 13 201 48 15 201 48 minecraft:dirt
execute if score #zs room matches 3 run fill 13 202 48 15 202 48 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 49 8 201 50 minecraft:dirt
execute if score #zs room matches 3 run fill 7 202 49 8 202 50 minecraft:podzol
execute if score #zs room matches 3 run fill 9 201 50 9 201 54 minecraft:dirt
execute if score #zs room matches 3 run fill 9 202 50 9 202 54 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 51 7 201 52 minecraft:dirt
execute if score #zs room matches 3 run fill 7 202 51 7 202 52 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 55 8 201 55 minecraft:dirt
execute if score #zs room matches 3 run fill 7 202 55 8 202 55 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 49 15 202 49 minecraft:calcite
execute if score #zs room matches 3 run fill 15 203 49 15 203 49 minecraft:podzol
execute if score #zs room matches 3 run fill 13 201 49 13 202 49 minecraft:diorite
execute if score #zs room matches 3 run fill 13 203 49 13 203 49 minecraft:podzol
execute if score #zs room matches 3 run fill 12 201 25 14 202 28 minecraft:dirt
execute if score #zs room matches 3 run fill 12 203 25 14 203 28 minecraft:podzol
execute if score #zs room matches 3 run fill 11 201 26 11 202 28 minecraft:dirt
execute if score #zs room matches 3 run fill 11 203 26 11 203 28 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 26 15 202 28 minecraft:dirt
execute if score #zs room matches 3 run fill 15 203 26 15 203 28 minecraft:podzol
execute if score #zs room matches 3 run fill 12 201 29 13 202 29 minecraft:dirt
execute if score #zs room matches 3 run fill 12 203 29 13 203 29 minecraft:podzol
execute if score #zs room matches 3 run fill 14 201 49 14 202 49 minecraft:dirt
execute if score #zs room matches 3 run fill 14 203 49 14 203 49 minecraft:podzol
execute if score #zs room matches 3 run fill 8 201 51 8 202 52 minecraft:dirt
execute if score #zs room matches 3 run fill 8 203 51 8 203 52 minecraft:podzol
execute if score #zs room matches 3 run fill 11 201 50 14 203 51 minecraft:calcite
execute if score #zs room matches 3 run fill 11 204 50 14 204 51 minecraft:podzol
execute if score #zs room matches 3 run fill 18 201 50 18 203 56 minecraft:calcite
execute if score #zs room matches 3 run fill 18 204 50 18 204 56 minecraft:podzol
execute if score #zs room matches 3 run fill 12 201 52 14 203 53 minecraft:calcite
execute if score #zs room matches 3 run fill 12 204 52 14 204 53 minecraft:podzol
execute if score #zs room matches 3 run fill 11 201 54 11 203 56 minecraft:calcite
execute if score #zs room matches 3 run fill 11 204 54 11 204 56 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 54 17 203 56 minecraft:calcite
execute if score #zs room matches 3 run fill 15 204 54 17 204 56 minecraft:podzol
execute if score #zs room matches 3 run fill 12 201 56 14 203 56 minecraft:calcite
execute if score #zs room matches 3 run fill 12 204 56 14 204 56 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 50 17 203 53 minecraft:diorite
execute if score #zs room matches 3 run fill 15 204 50 17 204 53 minecraft:podzol
execute if score #zs room matches 3 run fill 11 201 52 11 203 53 minecraft:diorite
execute if score #zs room matches 3 run fill 11 204 52 11 204 53 minecraft:podzol
execute if score #zs room matches 3 run fill 12 201 54 14 203 55 minecraft:diorite
execute if score #zs room matches 3 run fill 12 204 54 14 204 55 minecraft:podzol
execute if score #zs room matches 3 run fill 11 201 23 11 207 25 minecraft:calcite
execute if score #zs room matches 3 run fill 11 208 23 11 208 25 minecraft:podzol
execute if score #zs room matches 3 run fill 10 201 24 10 207 25 minecraft:calcite
execute if score #zs room matches 3 run fill 10 208 24 10 208 25 minecraft:podzol
execute if score #zs room matches 3 run fill 18 201 28 18 207 29 minecraft:calcite
execute if score #zs room matches 3 run fill 18 208 28 18 208 29 minecraft:podzol
execute if score #zs room matches 3 run fill 14 201 29 14 207 29 minecraft:calcite
execute if score #zs room matches 3 run fill 14 208 29 14 208 29 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 30 15 207 30 minecraft:calcite
execute if score #zs room matches 3 run fill 15 208 30 15 208 30 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 54 8 207 54 minecraft:calcite
execute if score #zs room matches 3 run fill 7 208 54 8 208 54 minecraft:podzol
execute if score #zs room matches 3 run fill 12 201 23 12 207 24 minecraft:diorite
execute if score #zs room matches 3 run fill 12 208 23 12 208 24 minecraft:podzol
execute if score #zs room matches 3 run fill 18 201 24 18 207 27 minecraft:diorite
execute if score #zs room matches 3 run fill 18 208 24 18 208 27 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 29 15 207 29 minecraft:diorite
execute if score #zs room matches 3 run fill 15 208 29 15 208 29 minecraft:podzol
execute if score #zs room matches 3 run fill 14 201 30 14 207 30 minecraft:diorite
execute if score #zs room matches 3 run fill 14 208 30 14 208 30 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 53 8 207 53 minecraft:diorite
execute if score #zs room matches 3 run fill 7 208 53 8 208 53 minecraft:podzol
execute if score #zs room matches 3 run fill 1 199 26 3 199 36 minecraft:clay
execute if score #zs room matches 3 run fill 1 200 26 3 200 36 minecraft:water
execute if score #zs room matches 3 run fill 4 199 27 4 199 36 minecraft:clay
execute if score #zs room matches 3 run fill 4 200 27 4 200 36 minecraft:water
execute if score #zs room matches 3 run fill 8 199 32 11 199 35 minecraft:clay
execute if score #zs room matches 3 run fill 8 200 32 11 200 35 minecraft:water
execute if score #zs room matches 3 run fill 12 199 34 12 199 35 minecraft:clay
execute if score #zs room matches 3 run fill 12 200 34 12 200 35 minecraft:water
execute if score #zs room matches 3 run fill 1 199 37 2 199 37 minecraft:clay
execute if score #zs room matches 3 run fill 1 200 37 2 200 37 minecraft:water
execute if score #zs room matches 3 run fill 1 200 25 4 200 25 minecraft:sand
execute if score #zs room matches 3 run fill 4 200 26 5 200 26 minecraft:sand
execute if score #zs room matches 3 run fill 5 200 27 5 200 36 minecraft:sand
execute if score #zs room matches 3 run fill 8 200 31 10 200 31 minecraft:sand
execute if score #zs room matches 3 run fill 7 200 33 7 200 33 minecraft:sand
execute if score #zs room matches 3 run fill 1 200 38 2 200 38 minecraft:sand
execute if score #zs room matches 3 run setblock 1 200 27 minecraft:seagrass
execute if score #zs room matches 3 run setblock 1 200 33 minecraft:seagrass
execute if score #zs room matches 3 run setblock 2 200 27 minecraft:seagrass
execute if score #zs room matches 3 run setblock 2 200 34 minecraft:seagrass
execute if score #zs room matches 3 run setblock 3 200 32 minecraft:seagrass
execute if score #zs room matches 3 run setblock 3 200 34 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 3 run setblock 4 200 28 minecraft:seagrass
execute if score #zs room matches 3 run setblock 4 200 34 minecraft:seagrass
execute if score #zs room matches 3 run setblock 8 200 33 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 3 run setblock 9 200 35 minecraft:seagrass
execute if score #zs room matches 3 run setblock 11 200 35 minecraft:seagrass
execute if score #zs room matches 4 positioned 12 202 46 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 4 positioned 8 202 47 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 4 positioned 3 201 56 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned 14 201 21 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 4 positioned 10 201 39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 5 201 47 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 8 201 21 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 5 201 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 6 202 51 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 18 201 46 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 18 203 32 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 18 205 52 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 9 202 47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 4 202 56 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 16 205 50 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 12 202 49 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 10 202 48 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 1 201 40 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 12 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 4 201 58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 run setblock 7 209 53 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 8 209 53 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 11 209 23 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 11 209 25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 12 209 23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 14 209 30 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 15 209 30 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 18 209 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 18 209 25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 18 209 26 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 18 209 27 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 18 209 28 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 18 209 29 minecraft:birch_leaves[persistent=true] keep
return 5
