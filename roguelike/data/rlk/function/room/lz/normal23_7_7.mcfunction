# 구역 건설 (normal23_7, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 2 run fill 20 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 26 200 -52 29 200 -51 minecraft:moss_block
execute if score #zs room matches 4 run fill 21 200 -41 24 200 -39 minecraft:gravel
execute if score #zs room matches 4 run fill 31 200 -26 32 200 -24 minecraft:calcite
execute if score #zs room matches 4 run fill 29 200 -24 33 200 -22 minecraft:gravel
execute if score #zs room matches 4 run fill 10 200 -56 14 200 -53 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 26 200 -43 27 200 -41 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 16 200 -44 20 200 -42 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 24 200 -43 25 200 -41 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 201 -44 0 201 -44 minecraft:diorite
execute if score #zs room matches 4 run fill 0 209 -54 0 210 -51 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 1 209 -60 1 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 9 210 -60 14 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 16 201 -60 18 201 -60 minecraft:diorite
execute if score #zs room matches 4 run fill 1 208 -60 1 208 -60 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 17 210 -41 18 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 10 210 -41 15 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 8 209 -41 10 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -54 39 210 -49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -56 39 210 -55 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -47 39 210 -43 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -44 39 210 -42 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -44 39 210 -42 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 22 207 -60 25 207 -60 minecraft:diorite
execute if score #zs room matches 4 run fill 35 201 -60 38 201 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 28 210 -60 28 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 21 206 -60 23 208 -60 minecraft:calcite
execute if score #zs room matches 4 run fill 20 203 -27 20 204 -26 minecraft:diorite
execute if score #zs room matches 4 run fill 20 210 -29 20 210 -27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 202 -39 20 203 -37 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 210 -33 39 210 -32 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -26 39 210 -25 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -30 39 210 -27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 204 -28 39 206 -24 minecraft:diorite
execute if score #zs room matches 4 run fill 39 208 -28 39 210 -25 minecraft:moss_block
execute if score #zs room matches 4 run fill 29 210 -21 31 210 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 34 203 -21 36 206 -21 minecraft:diorite
execute if score #zs room matches 4 run fill 30 210 -21 32 210 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 6 201 -59 9 201 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -59 25 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -59 35 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -58 6 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -58 9 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -56 6 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -56 26 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 -56 34 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -55 33 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -53 8 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -52 16 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -51 9 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -51 16 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -49 11 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -49 15 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -48 7 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -42 38 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 -41 31 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -40 30 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -40 32 201 -40 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -40 38 201 -40 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -39 27 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -39 29 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -38 24 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -38 28 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 -36 22 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -34 26 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 -33 31 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -32 28 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -32 32 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -32 38 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -31 37 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -30 36 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -48 8 201 -48 minecraft:diorite
execute if score #zs room matches 4 run fill 8 202 -48 8 202 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -46 8 201 -46 minecraft:diorite
execute if score #zs room matches 4 run fill 8 202 -46 8 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -59 27 201 -57 minecraft:dirt
execute if score #zs room matches 4 run fill 26 202 -59 27 202 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -59 34 201 -57 minecraft:dirt
execute if score #zs room matches 4 run fill 33 202 -59 34 202 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -58 8 201 -54 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 -58 8 202 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -56 33 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill 27 202 -56 33 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -52 9 201 -52 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -52 9 202 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -51 14 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -51 14 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -49 12 201 -49 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 -49 12 202 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -47 8 201 -47 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -47 8 202 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -40 37 201 -32 minecraft:dirt
execute if score #zs room matches 4 run fill 33 202 -40 37 202 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -39 32 201 -33 minecraft:dirt
execute if score #zs room matches 4 run fill 32 202 -39 32 202 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -39 38 201 -33 minecraft:dirt
execute if score #zs room matches 4 run fill 38 202 -39 38 202 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 -38 31 201 -34 minecraft:dirt
execute if score #zs room matches 4 run fill 31 202 -38 31 202 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -48 14 202 -47 minecraft:calcite
execute if score #zs room matches 4 run fill 12 203 -48 14 203 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -44 14 202 -43 minecraft:calcite
execute if score #zs room matches 4 run fill 9 203 -44 14 203 -43 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -42 14 202 -42 minecraft:calcite
execute if score #zs room matches 4 run fill 12 203 -42 14 203 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -48 11 202 -45 minecraft:diorite
execute if score #zs room matches 4 run fill 9 203 -48 11 203 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -46 14 202 -45 minecraft:diorite
execute if score #zs room matches 4 run fill 12 203 -46 14 203 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -42 11 202 -42 minecraft:diorite
execute if score #zs room matches 4 run fill 9 203 -42 11 203 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 -59 32 202 -57 minecraft:dirt
execute if score #zs room matches 4 run fill 31 203 -59 32 203 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -58 30 202 -57 minecraft:dirt
execute if score #zs room matches 4 run fill 28 203 -58 30 203 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -57 23 206 -57 minecraft:calcite
execute if score #zs room matches 4 run fill 23 207 -57 23 207 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -56 24 206 -56 minecraft:calcite
execute if score #zs room matches 4 run fill 24 207 -56 24 207 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -57 24 206 -57 minecraft:diorite
execute if score #zs room matches 4 run fill 24 207 -57 24 207 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -56 23 206 -56 minecraft:diorite
execute if score #zs room matches 4 run fill 23 207 -56 23 207 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -59 29 207 -59 minecraft:calcite
execute if score #zs room matches 4 run fill 28 208 -59 29 208 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -34 28 207 -33 minecraft:calcite
execute if score #zs room matches 4 run fill 27 208 -34 28 208 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -30 38 207 -28 minecraft:calcite
execute if score #zs room matches 4 run fill 37 208 -30 38 208 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -59 30 207 -59 minecraft:diorite
execute if score #zs room matches 4 run fill 30 208 -59 30 208 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 12 199 -59 13 199 -59 minecraft:clay
execute if score #zs room matches 4 run fill 12 200 -59 13 200 -59 minecraft:water
execute if score #zs room matches 4 run fill 11 199 -56 12 199 -53 minecraft:clay
execute if score #zs room matches 4 run fill 11 200 -56 12 200 -53 minecraft:water
execute if score #zs room matches 4 run fill 13 199 -55 17 199 -53 minecraft:clay
execute if score #zs room matches 4 run fill 13 200 -55 17 200 -53 minecraft:water
execute if score #zs room matches 4 run fill 17 199 -52 17 199 -52 minecraft:clay
execute if score #zs room matches 4 run fill 17 200 -52 17 200 -52 minecraft:water
execute if score #zs room matches 4 run fill 6 199 -47 6 199 -42 minecraft:clay
execute if score #zs room matches 4 run fill 6 200 -47 6 200 -42 minecraft:water
execute if score #zs room matches 4 run fill 37 199 -46 38 199 -45 minecraft:clay
execute if score #zs room matches 4 run fill 37 200 -46 38 200 -45 minecraft:water
execute if score #zs room matches 4 run fill 7 199 -45 8 199 -42 minecraft:clay
execute if score #zs room matches 4 run fill 7 200 -45 8 200 -42 minecraft:water
execute if score #zs room matches 4 run fill 30 199 -45 36 199 -43 minecraft:clay
execute if score #zs room matches 4 run fill 30 200 -45 36 200 -43 minecraft:water
execute if score #zs room matches 4 run fill 4 199 -44 5 199 -42 minecraft:clay
execute if score #zs room matches 4 run fill 4 200 -44 5 200 -42 minecraft:water
execute if score #zs room matches 4 run fill 27 199 -44 29 199 -41 minecraft:clay
execute if score #zs room matches 4 run fill 27 200 -44 29 200 -41 minecraft:water
execute if score #zs room matches 4 run fill 26 199 -43 26 199 -41 minecraft:clay
execute if score #zs room matches 4 run fill 26 200 -43 26 200 -41 minecraft:water
execute if score #zs room matches 4 run fill 30 199 -42 31 199 -42 minecraft:clay
execute if score #zs room matches 4 run fill 30 200 -42 31 200 -42 minecraft:water
execute if score #zs room matches 4 run fill 30 199 -41 30 199 -41 minecraft:clay
execute if score #zs room matches 4 run fill 30 200 -41 30 200 -41 minecraft:water
execute if score #zs room matches 4 run fill 33 199 -29 34 199 -27 minecraft:clay
execute if score #zs room matches 4 run fill 33 200 -29 34 200 -27 minecraft:water
execute if score #zs room matches 4 run fill 32 199 -26 33 199 -25 minecraft:clay
execute if score #zs room matches 4 run fill 32 200 -26 33 200 -25 minecraft:water
execute if score #zs room matches 4 run fill 33 199 -22 34 199 -22 minecraft:clay
execute if score #zs room matches 4 run fill 33 200 -22 34 200 -22 minecraft:water
execute if score #zs room matches 4 run fill 11 200 -58 12 200 -57 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 33 200 -24 34 200 -24 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 32 200 -23 33 200 -23 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 13 200 -56 16 200 -56 minecraft:sand
execute if score #zs room matches 4 run fill 18 200 -55 18 200 -55 minecraft:sand
execute if score #zs room matches 4 run fill 18 200 -53 18 200 -51 minecraft:sand
execute if score #zs room matches 4 run fill 17 200 -51 17 200 -51 minecraft:sand
execute if score #zs room matches 4 run fill 6 200 -48 6 200 -48 minecraft:sand
execute if score #zs room matches 4 run fill 26 200 -45 29 200 -45 minecraft:sand
execute if score #zs room matches 4 run fill 3 200 -44 3 200 -42 minecraft:sand
execute if score #zs room matches 4 run fill 25 200 -44 26 200 -44 minecraft:sand
execute if score #zs room matches 4 run fill 37 200 -44 37 200 -43 minecraft:sand
execute if score #zs room matches 4 run fill 25 200 -43 25 200 -40 minecraft:sand
execute if score #zs room matches 4 run fill 26 200 -40 29 200 -40 minecraft:sand
execute if score #zs room matches 4 run setblock 5 200 -44 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 5 200 -43 minecraft:seagrass
execute if score #zs room matches 4 run setblock 6 200 -43 minecraft:seagrass
execute if score #zs room matches 4 run setblock 11 200 -54 minecraft:seagrass
execute if score #zs room matches 4 run setblock 11 200 -53 minecraft:seagrass
execute if score #zs room matches 4 run setblock 13 200 -59 minecraft:seagrass
execute if score #zs room matches 4 run setblock 14 200 -54 minecraft:seagrass
execute if score #zs room matches 4 run setblock 14 200 -53 minecraft:seagrass
execute if score #zs room matches 4 run setblock 16 200 -53 minecraft:seagrass
execute if score #zs room matches 4 run setblock 29 200 -42 minecraft:seagrass
execute if score #zs room matches 4 run setblock 29 200 -41 minecraft:seagrass
execute if score #zs room matches 4 run setblock 30 200 -45 minecraft:seagrass
execute if score #zs room matches 4 run setblock 32 200 -43 minecraft:seagrass
execute if score #zs room matches 4 run setblock 32 200 -26 minecraft:seagrass
execute if score #zs room matches 4 run setblock 33 200 -26 minecraft:seagrass
execute if score #zs room matches 5 positioned 22 201 -45 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned 24 201 -30 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 5 positioned 20 201 -44 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned 31 203 -38 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 5 positioned 11 204 -45 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned 20 201 -50 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 5 positioned 23 201 -45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 26 201 -49 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 38 201 -56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 16 202 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 37 203 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 19 201 -44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 33 203 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 26 202 -55 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 12 204 -45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 4 201 -49 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 2 201 -54 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 12 204 -48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 33 203 -58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 28 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 23 201 -44 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 32 202 -55 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 27 201 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 21 201 -46 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 31 203 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 34 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 27 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 24 201 -41 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 38 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 31 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 14 204 -45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 19 201 -49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 19 201 -45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 37 202 -31 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 run setblock 23 208 -57 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 23 208 -56 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 27 209 -34 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 27 209 -33 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 28 209 -33 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 29 209 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 30 209 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 37 209 -30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 37 209 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 37 209 -28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 38 209 -30 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 38 209 -28 minecraft:short_grass keep
return 6
