# 구역 건설 (first2_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 18 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 2 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 3 run fill -39 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -50 200 2 -46 200 4 minecraft:gravel
execute if score #zs room matches 4 run fill -51 200 1 -49 200 4 minecraft:calcite
execute if score #zs room matches 4 run fill -29 200 35 -28 200 37 minecraft:calcite
execute if score #zs room matches 4 run fill -32 200 33 -28 200 34 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -32 200 32 -29 200 34 minecraft:moss_block
execute if score #zs room matches 4 run fill -39 200 34 -37 200 37 minecraft:gravel
execute if score #zs room matches 4 run fill -60 210 10 -60 210 12 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 206 8 -60 207 9 minecraft:calcite
execute if score #zs room matches 4 run fill -60 210 12 -60 210 17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 201 5 -60 204 7 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -57 209 0 -53 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -53 209 0 -49 210 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -43 209 0 -43 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -53 204 0 -52 206 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -42 210 19 -41 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -51 208 19 -51 209 19 minecraft:calcite
execute if score #zs room matches 4 run fill -58 210 19 -55 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 210 7 -21 210 10 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -21 202 2 -21 205 6 minecraft:calcite
execute if score #zs room matches 4 run fill -21 209 10 -21 210 15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 209 3 -21 210 5 minecraft:calcite
execute if score #zs room matches 4 run fill -21 210 8 -21 210 13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -39 210 0 -35 210 0 minecraft:calcite
execute if score #zs room matches 4 run fill -32 210 0 -28 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -26 209 0 -22 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -32 207 0 -30 210 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 205 34 -40 208 37 minecraft:prismarine
execute if score #zs room matches 4 run fill -40 210 34 -40 210 39 minecraft:calcite
execute if score #zs room matches 4 run fill -40 207 23 -40 210 23 minecraft:calcite
execute if score #zs room matches 4 run fill -21 209 28 -21 210 28 minecraft:calcite
execute if score #zs room matches 4 run fill -21 201 36 -21 201 38 minecraft:prismarine
execute if score #zs room matches 4 run fill -21 202 37 -21 205 38 minecraft:diorite
execute if score #zs room matches 4 run fill -21 209 31 -21 210 32 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 204 23 -21 206 28 minecraft:prismarine
execute if score #zs room matches 4 run fill -26 209 39 -26 209 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -29 204 39 -29 207 39 minecraft:diorite
execute if score #zs room matches 4 run fill -36 210 39 -33 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -25 204 39 -23 206 39 minecraft:prismarine
execute if score #zs room matches 4 run fill -25 209 39 -24 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 4 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 4 run fill -53 201 6 -47 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 8 -54 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 8 -46 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 11 -37 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 12 -43 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 12 -36 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 13 -49 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 13 -44 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 13 -35 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 14 -45 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 14 -35 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 16 -36 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 17 -44 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 17 -38 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 17 -26 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 18 -43 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 18 -39 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 18 -31 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 18 -25 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 19 -40 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 19 -37 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 19 -32 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 19 -24 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 24 -31 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 24 -25 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 25 -26 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 12 -40 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -42 202 12 -40 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 13 -43 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill -43 202 13 -43 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 13 -39 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill -39 202 13 -39 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 14 -44 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill -44 202 14 -44 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 14 -38 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill -38 202 14 -38 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 18 -26 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 18 -26 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 19 -30 201 19 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 19 -30 202 19 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 19 -25 201 19 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 19 -25 202 19 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 20 -31 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 20 -31 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 20 -25 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 20 -25 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 23 -30 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 23 -30 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 23 -26 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 23 -26 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 24 -27 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 24 -27 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 19 -27 202 23 minecraft:dirt
execute if score #zs room matches 5 run fill -29 203 19 -27 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 20 -30 202 22 minecraft:dirt
execute if score #zs room matches 5 run fill -30 203 20 -30 203 22 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 20 -26 202 22 minecraft:dirt
execute if score #zs room matches 5 run fill -26 203 20 -26 203 22 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 1 -37 205 1 minecraft:calcite
execute if score #zs room matches 5 run fill -40 206 1 -37 206 1 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 5 -59 206 7 minecraft:calcite
execute if score #zs room matches 5 run fill -59 207 5 -59 207 7 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 8 -37 206 10 minecraft:calcite
execute if score #zs room matches 5 run fill -37 207 8 -37 207 10 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 9 -38 206 9 minecraft:calcite
execute if score #zs room matches 5 run fill -38 207 9 -38 207 9 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 9 -36 206 9 minecraft:calcite
execute if score #zs room matches 5 run fill -36 207 9 -36 207 9 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 13 -55 206 15 minecraft:calcite
execute if score #zs room matches 5 run fill -55 207 13 -55 207 15 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 14 -56 206 14 minecraft:calcite
execute if score #zs room matches 5 run fill -56 207 14 -56 207 14 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 14 -54 206 14 minecraft:calcite
execute if score #zs room matches 5 run fill -54 207 14 -54 207 14 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 22 -39 206 25 minecraft:calcite
execute if score #zs room matches 5 run fill -39 207 22 -39 207 25 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 8 -59 206 8 minecraft:diorite
execute if score #zs room matches 5 run fill -59 207 8 -59 207 8 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 26 -39 206 26 minecraft:diorite
execute if score #zs room matches 5 run fill -39 207 26 -39 207 26 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 14 -37 207 15 minecraft:calcite
execute if score #zs room matches 5 run fill -37 208 14 -37 208 15 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 14 -36 207 15 minecraft:diorite
execute if score #zs room matches 5 run fill -36 208 14 -36 208 15 minecraft:podzol
execute if score #zs room matches 5 run fill -32 199 3 -27 199 5 minecraft:clay
execute if score #zs room matches 5 run fill -32 200 3 -27 200 5 minecraft:water
execute if score #zs room matches 5 run fill -44 199 4 -41 199 10 minecraft:clay
execute if score #zs room matches 5 run fill -44 200 4 -41 200 10 minecraft:water
execute if score #zs room matches 5 run fill -46 199 6 -45 199 7 minecraft:clay
execute if score #zs room matches 5 run fill -46 200 6 -45 200 7 minecraft:water
execute if score #zs room matches 5 run fill -45 199 8 -45 199 11 minecraft:clay
execute if score #zs room matches 5 run fill -45 200 8 -45 200 11 minecraft:water
execute if score #zs room matches 5 run fill -44 199 11 -44 199 11 minecraft:clay
execute if score #zs room matches 5 run fill -44 200 11 -44 200 11 minecraft:water
execute if score #zs room matches 5 run fill -30 199 15 -27 199 16 minecraft:clay
execute if score #zs room matches 5 run fill -30 200 15 -27 200 16 minecraft:water
execute if score #zs room matches 5 run fill -26 199 16 -22 199 16 minecraft:clay
execute if score #zs room matches 5 run fill -26 200 16 -22 200 16 minecraft:water
execute if score #zs room matches 5 run fill -25 199 17 -22 199 17 minecraft:clay
execute if score #zs room matches 5 run fill -25 200 17 -22 200 17 minecraft:water
execute if score #zs room matches 5 run fill -24 199 18 -22 199 18 minecraft:clay
execute if score #zs room matches 5 run fill -24 200 18 -22 200 18 minecraft:water
execute if score #zs room matches 5 run fill -23 199 19 -22 199 19 minecraft:clay
execute if score #zs room matches 5 run fill -23 200 19 -22 200 19 minecraft:water
execute if score #zs room matches 5 run fill -34 199 20 -33 199 24 minecraft:clay
execute if score #zs room matches 5 run fill -34 200 20 -33 200 24 minecraft:water
execute if score #zs room matches 5 run fill -32 199 24 -32 199 25 minecraft:clay
execute if score #zs room matches 5 run fill -32 200 24 -32 200 25 minecraft:water
execute if score #zs room matches 5 run fill -33 199 25 -33 199 25 minecraft:clay
execute if score #zs room matches 5 run fill -33 200 25 -33 200 25 minecraft:water
execute if score #zs room matches 5 run fill -27 199 26 -26 199 26 minecraft:clay
execute if score #zs room matches 5 run fill -27 200 26 -26 200 26 minecraft:water
execute if score #zs room matches 5 run fill -25 199 29 -24 199 29 minecraft:clay
execute if score #zs room matches 5 run fill -25 200 29 -24 200 29 minecraft:water
execute if score #zs room matches 5 run fill -26 199 30 -25 199 32 minecraft:clay
execute if score #zs room matches 5 run fill -26 200 30 -25 200 32 minecraft:water
execute if score #zs room matches 5 run fill -25 199 35 -24 199 38 minecraft:clay
execute if score #zs room matches 5 run fill -25 200 35 -24 200 38 minecraft:water
execute if score #zs room matches 5 run fill -26 200 27 -25 200 28 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -26 200 33 -25 200 33 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -25 200 34 -24 200 34 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -44 200 3 -40 200 3 minecraft:sand
execute if score #zs room matches 5 run fill -40 200 4 -40 200 10 minecraft:sand
execute if score #zs room matches 5 run fill -46 200 11 -46 200 12 minecraft:sand
execute if score #zs room matches 5 run fill -45 200 12 -45 200 12 minecraft:sand
execute if score #zs room matches 5 run fill -31 200 15 -31 200 15 minecraft:sand
execute if score #zs room matches 5 run fill -31 200 17 -31 200 17 minecraft:sand
execute if score #zs room matches 5 run fill -35 200 19 -33 200 19 minecraft:sand
execute if score #zs room matches 5 run fill -35 200 20 -35 200 25 minecraft:sand
execute if score #zs room matches 5 run fill -23 200 20 -22 200 20 minecraft:sand
execute if score #zs room matches 5 run fill -34 200 25 -34 200 26 minecraft:sand
execute if score #zs room matches 5 run fill -31 200 25 -31 200 26 minecraft:sand
execute if score #zs room matches 5 run fill -33 200 26 -32 200 26 minecraft:sand
execute if score #zs room matches 5 run setblock -46 200 7 minecraft:seagrass
execute if score #zs room matches 5 run setblock -45 200 10 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -41 200 6 minecraft:seagrass
execute if score #zs room matches 5 run setblock -34 200 21 minecraft:seagrass
execute if score #zs room matches 5 run setblock -34 200 23 minecraft:seagrass
execute if score #zs room matches 5 run setblock -33 200 23 minecraft:seagrass
execute if score #zs room matches 5 run setblock -33 200 24 minecraft:seagrass
execute if score #zs room matches 5 run setblock -32 200 5 minecraft:seagrass
execute if score #zs room matches 5 run setblock -32 200 24 minecraft:seagrass
execute if score #zs room matches 5 run setblock -29 200 16 minecraft:seagrass
execute if score #zs room matches 5 run setblock -24 200 17 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 positioned -32 201 28 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned -52 202 9 run function rlk:room/prop/fo_bench
execute if score #zs room matches 5 positioned -38 201 5 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned -37 201 27 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned -32 201 34 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned -33 201 1 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 5 positioned -37 201 33 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned -49 201 15 run function rlk:room/prop/fo_bench
execute if score #zs room matches 5 positioned -39 201 35 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned -28 201 28 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 5 positioned -37 201 21 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 5 positioned -30 204 20 run function rlk:room/prop/fo_crates
execute if score #zs room matches 5 positioned -35 201 30 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned -22 201 33 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned -33 201 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -36 201 24 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -26 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -50 202 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -31 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -28 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -50 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -28 201 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -43 203 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -46 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -26 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -28 201 31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -35 201 31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -59 201 17 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned -28 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -36 201 24 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -54 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -35 202 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -45 202 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -37 201 24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -46 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -57 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -32 201 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -27 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -48 202 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 run setblock -59 208 5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -59 208 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -59 208 8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -55 208 13 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -55 208 14 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -55 208 15 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -54 208 14 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -40 207 1 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -39 208 22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -39 208 23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -38 208 9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -37 208 9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -37 209 14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -36 208 9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -36 209 14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -36 209 15 minecraft:birch_leaves[persistent=true] keep
return 6
