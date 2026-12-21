# 구역 건설 (boss5_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 39 -41 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 20 -41 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 20 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -40 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -25 200 26 -23 200 29 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -59 200 27 -56 200 28 minecraft:moss_block
execute if score #zs room matches 5 run fill -37 200 30 -35 200 32 minecraft:gravel
execute if score #zs room matches 5 run fill -58 200 35 -55 200 38 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -54 200 20 -52 200 21 minecraft:calcite
execute if score #zs room matches 5 run fill -30 200 21 -29 200 22 minecraft:moss_block
execute if score #zs room matches 5 run fill -31 200 15 -28 200 18 minecraft:gravel
execute if score #zs room matches 5 run fill -57 200 28 -53 200 29 minecraft:gravel
execute if score #zs room matches 5 run fill -35 200 4 -31 200 6 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -27 200 10 -23 200 13 minecraft:calcite
execute if score #zs room matches 5 run fill -35 200 12 -31 200 13 minecraft:calcite
execute if score #zs room matches 5 run fill -30 200 1 -29 200 2 minecraft:gravel
execute if score #zs room matches 5 run fill -60 206 11 -60 207 12 minecraft:calcite
execute if score #zs room matches 5 run fill -60 204 8 -60 207 13 minecraft:diorite
execute if score #zs room matches 5 run fill -60 209 3 -60 210 3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 11 -60 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 9 -60 210 9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -55 209 0 -53 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -58 201 0 -56 202 0 minecraft:calcite
execute if score #zs room matches 5 run fill -54 201 0 -50 201 0 minecraft:calcite
execute if score #zs room matches 5 run fill -48 208 0 -44 210 0 minecraft:calcite
execute if score #zs room matches 5 run fill -47 209 0 -47 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 30 -60 210 35 minecraft:calcite
execute if score #zs room matches 5 run fill -60 210 27 -60 210 29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 208 23 -60 210 23 minecraft:calcite
execute if score #zs room matches 5 run fill -58 207 39 -55 209 39 minecraft:diorite
execute if score #zs room matches 5 run fill -54 203 39 -52 206 39 minecraft:calcite
execute if score #zs room matches 5 run fill -52 203 39 -51 206 39 minecraft:calcite
execute if score #zs room matches 5 run fill -60 205 39 -55 207 39 minecraft:calcite
execute if score #zs room matches 5 run fill -53 210 39 -50 210 39 minecraft:diorite
execute if score #zs room matches 5 run fill -51 209 39 -51 210 39 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -21 210 11 -21 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 12 -21 210 13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 205 10 -21 207 11 minecraft:calcite
execute if score #zs room matches 5 run fill -21 209 3 -21 210 8 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -23 209 0 -21 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -33 209 0 -29 210 0 minecraft:calcite
execute if score #zs room matches 5 run fill -35 209 0 -32 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -30 209 0 -29 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -35 209 0 -35 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -38 209 0 -36 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 28 -21 210 32 minecraft:calcite
execute if score #zs room matches 5 run fill -21 202 35 -21 204 39 minecraft:diorite
execute if score #zs room matches 5 run fill -21 206 37 -21 208 38 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 207 28 -21 209 29 minecraft:prismarine
execute if score #zs room matches 5 run fill -25 207 39 -25 209 39 minecraft:diorite
execute if score #zs room matches 5 run fill -38 205 39 -36 205 39 minecraft:calcite
execute if score #zs room matches 5 run fill -21 209 39 -21 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -32 209 39 -27 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -36 209 39 -31 210 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 1 -41 210 19 minecraft:air
execute if score #zs room matches 5 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 20 -41 210 38 minecraft:air
execute if score #zs room matches 5 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 5 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 5 run fill -57 199 1 -43 199 3 minecraft:clay
execute if score #zs room matches 5 run fill -57 200 1 -43 200 3 minecraft:water
execute if score #zs room matches 5 run fill -56 199 4 -43 199 5 minecraft:clay
execute if score #zs room matches 5 run fill -56 200 4 -43 200 5 minecraft:water
execute if score #zs room matches 5 run fill -38 199 5 -35 199 6 minecraft:clay
execute if score #zs room matches 5 run fill -38 200 5 -35 200 6 minecraft:water
execute if score #zs room matches 5 run fill -32 199 5 -31 199 6 minecraft:clay
execute if score #zs room matches 5 run fill -32 200 5 -31 200 6 minecraft:water
execute if score #zs room matches 5 run fill -28 199 5 -27 199 6 minecraft:clay
execute if score #zs room matches 5 run fill -28 200 5 -27 200 6 minecraft:water
execute if score #zs room matches 5 run fill -56 199 6 -44 199 6 minecraft:clay
execute if score #zs room matches 5 run fill -56 200 6 -44 200 6 minecraft:water
execute if score #zs room matches 5 run fill -39 199 6 -39 199 7 minecraft:clay
execute if score #zs room matches 5 run fill -39 200 6 -39 200 7 minecraft:water
execute if score #zs room matches 5 run fill -34 199 6 -33 199 7 minecraft:clay
execute if score #zs room matches 5 run fill -34 200 6 -33 200 7 minecraft:water
execute if score #zs room matches 5 run fill -56 199 7 -55 199 8 minecraft:clay
execute if score #zs room matches 5 run fill -56 200 7 -55 200 8 minecraft:water
execute if score #zs room matches 5 run fill -40 199 7 -40 199 8 minecraft:clay
execute if score #zs room matches 5 run fill -40 200 7 -40 200 8 minecraft:water
execute if score #zs room matches 5 run fill -55 199 9 -54 199 10 minecraft:clay
execute if score #zs room matches 5 run fill -55 200 9 -54 200 10 minecraft:water
execute if score #zs room matches 5 run fill -30 199 9 -28 199 25 minecraft:clay
execute if score #zs room matches 5 run fill -30 200 9 -28 200 25 minecraft:water
execute if score #zs room matches 5 run fill -31 199 10 -31 199 25 minecraft:clay
execute if score #zs room matches 5 run fill -31 200 10 -31 200 25 minecraft:water
execute if score #zs room matches 5 run fill -27 199 10 -27 199 25 minecraft:clay
execute if score #zs room matches 5 run fill -27 200 10 -27 200 25 minecraft:water
execute if score #zs room matches 5 run fill -54 199 11 -53 199 11 minecraft:clay
execute if score #zs room matches 5 run fill -54 200 11 -53 200 11 minecraft:water
execute if score #zs room matches 5 run fill -53 199 12 -52 199 15 minecraft:clay
execute if score #zs room matches 5 run fill -53 200 12 -52 200 15 minecraft:water
execute if score #zs room matches 5 run fill -54 199 16 -53 199 19 minecraft:clay
execute if score #zs room matches 5 run fill -54 200 16 -53 200 19 minecraft:water
execute if score #zs room matches 5 run fill -26 199 16 -24 199 24 minecraft:clay
execute if score #zs room matches 5 run fill -26 200 16 -24 200 24 minecraft:water
execute if score #zs room matches 5 run fill -26 199 25 -25 199 25 minecraft:clay
execute if score #zs room matches 5 run fill -26 200 25 -25 200 25 minecraft:water
execute if score #zs room matches 5 run fill -49 199 29 -47 199 29 minecraft:clay
execute if score #zs room matches 5 run fill -49 200 29 -47 200 29 minecraft:water
execute if score #zs room matches 5 run fill -48 199 30 -46 199 31 minecraft:clay
execute if score #zs room matches 5 run fill -48 200 30 -46 200 31 minecraft:water
execute if score #zs room matches 5 run fill -55 199 33 -49 199 38 minecraft:clay
execute if score #zs room matches 5 run fill -55 200 33 -49 200 38 minecraft:water
execute if score #zs room matches 5 run fill -45 199 33 -44 199 38 minecraft:clay
execute if score #zs room matches 5 run fill -45 200 33 -44 200 38 minecraft:water
execute if score #zs room matches 5 run fill -56 199 34 -56 199 38 minecraft:clay
execute if score #zs room matches 5 run fill -56 200 34 -56 200 38 minecraft:water
execute if score #zs room matches 5 run fill -48 199 34 -46 199 38 minecraft:clay
execute if score #zs room matches 5 run fill -48 200 34 -46 200 38 minecraft:water
execute if score #zs room matches 5 run fill -43 199 34 -43 199 38 minecraft:clay
execute if score #zs room matches 5 run fill -43 200 34 -43 200 38 minecraft:water
execute if score #zs room matches 5 run fill -29 200 5 -29 200 6 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -30 200 6 -30 200 7 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -47 200 32 -45 200 32 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -48 200 33 -46 200 33 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -42 200 1 -42 200 6 minecraft:sand
execute if score #zs room matches 5 run fill -57 200 4 -57 200 6 minecraft:sand
execute if score #zs room matches 5 run fill -43 200 6 -43 200 7 minecraft:sand
execute if score #zs room matches 5 run fill -54 200 7 -44 200 7 minecraft:sand
execute if score #zs room matches 5 run fill -31 200 8 -29 200 8 minecraft:sand
execute if score #zs room matches 5 run fill -32 200 9 -32 200 10 minecraft:sand
execute if score #zs room matches 5 run fill -27 200 9 -27 200 9 minecraft:sand
execute if score #zs room matches 5 run fill -23 200 16 -23 200 25 minecraft:sand
execute if score #zs room matches 5 run fill -24 200 25 -24 200 26 minecraft:sand
execute if score #zs room matches 5 run fill -31 200 26 -25 200 26 minecraft:sand
execute if score #zs room matches 5 run fill -56 200 32 -48 200 32 minecraft:sand
execute if score #zs room matches 5 run fill -44 200 32 -43 200 32 minecraft:sand
execute if score #zs room matches 5 run fill -57 200 33 -56 200 33 minecraft:sand
execute if score #zs room matches 5 run fill -43 200 33 -42 200 33 minecraft:sand
execute if score #zs room matches 5 run fill -57 200 34 -57 200 38 minecraft:sand
execute if score #zs room matches 5 run fill -42 200 34 -42 200 38 minecraft:sand
execute if score #zs room matches 5 run setblock -57 200 3 minecraft:seagrass
execute if score #zs room matches 5 run setblock -56 200 1 minecraft:seagrass
execute if score #zs room matches 5 run setblock -56 200 4 minecraft:seagrass
execute if score #zs room matches 5 run setblock -55 200 6 minecraft:seagrass
execute if score #zs room matches 5 run setblock -55 200 7 minecraft:seagrass
execute if score #zs room matches 5 run setblock -55 200 36 minecraft:seagrass
execute if score #zs room matches 5 run setblock -54 200 10 minecraft:seagrass
execute if score #zs room matches 5 run setblock -54 200 37 minecraft:seagrass
execute if score #zs room matches 5 run setblock -53 200 3 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -53 200 11 minecraft:seagrass
execute if score #zs room matches 5 run setblock -53 200 17 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -52 200 36 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -51 200 2 minecraft:seagrass
execute if score #zs room matches 5 run setblock -51 200 6 minecraft:seagrass
execute if score #zs room matches 5 run setblock -51 200 38 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -50 200 37 minecraft:seagrass
execute if score #zs room matches 5 run setblock -49 200 2 minecraft:seagrass
execute if score #zs room matches 5 run setblock -49 200 3 minecraft:seagrass
execute if score #zs room matches 5 run setblock -49 200 5 minecraft:seagrass
execute if score #zs room matches 5 run setblock -49 200 37 minecraft:seagrass
execute if score #zs room matches 5 run setblock -48 200 5 minecraft:seagrass
execute if score #zs room matches 5 run setblock -46 200 35 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -44 200 3 minecraft:seagrass
execute if score #zs room matches 5 run setblock -44 200 4 minecraft:seagrass
execute if score #zs room matches 5 run setblock -43 200 2 minecraft:seagrass
execute if score #zs room matches 5 run setblock -43 200 4 minecraft:seagrass
execute if score #zs room matches 5 run setblock -40 200 8 minecraft:seagrass
execute if score #zs room matches 5 run setblock -36 200 5 minecraft:seagrass
execute if score #zs room matches 5 run setblock -35 200 5 minecraft:seagrass
execute if score #zs room matches 5 run setblock -33 200 7 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -31 200 13 minecraft:seagrass
execute if score #zs room matches 5 run setblock -31 200 23 minecraft:seagrass
execute if score #zs room matches 5 run setblock -30 200 15 minecraft:seagrass
execute if score #zs room matches 5 run setblock -29 200 21 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -28 200 19 minecraft:seagrass
execute if score #zs room matches 5 run setblock -27 200 14 minecraft:seagrass
execute if score #zs room matches 5 run setblock -26 200 20 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -25 200 18 minecraft:seagrass
execute if score #zs room matches 5 run setblock -24 200 24 minecraft:seagrass
execute if score #zs room matches 6 positioned -58 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -53 201 28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -36 201 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -55 201 20 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -56 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -33 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -59 201 27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -50 201 21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -45 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -41 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -34 201 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -24 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -49 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -38 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -50 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -51 201 24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -47 201 19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -48 201 24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -23 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -36 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -30 201 4 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -32 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -44 201 30 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -47 201 26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -41 201 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -42 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -34 201 19 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -25 201 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -37 201 23 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -31 201 31 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -48 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -58 201 28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -32 201 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -25 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -25 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -29 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -33 201 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -59 201 13 run function rlk:room/prop/fo_white
return 7
