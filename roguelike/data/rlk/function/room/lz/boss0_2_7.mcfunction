# 구역 건설 (boss0_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -21 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -1 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -20 -21 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -20 -21 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -39 -2 208 -21 minecraft:air
execute if score #zs room matches 3 run fill -20 209 -39 -2 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -20 -2 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -20 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -37 200 -8 -34 200 -7 minecraft:calcite
execute if score #zs room matches 5 run fill -13 200 -22 -10 200 -21 minecraft:gravel
execute if score #zs room matches 5 run fill -19 200 -9 -18 200 -8 minecraft:moss_block
execute if score #zs room matches 5 run fill -4 200 -21 -3 200 -19 minecraft:calcite
execute if score #zs room matches 5 run fill -10 200 -37 -6 200 -34 minecraft:gravel
execute if score #zs room matches 5 run fill -21 200 -27 -19 200 -24 minecraft:moss_block
execute if score #zs room matches 5 run fill -26 200 -17 -23 200 -14 minecraft:gravel
execute if score #zs room matches 5 run fill -22 200 -17 -20 200 -16 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -18 200 -39 -14 200 -36 minecraft:moss_block
execute if score #zs room matches 5 run fill -31 200 -20 -28 200 -17 minecraft:moss_block
execute if score #zs room matches 5 run fill -8 200 -35 -6 200 -33 minecraft:gravel
execute if score #zs room matches 5 run fill -28 200 -32 -25 200 -30 minecraft:moss_block
execute if score #zs room matches 5 run fill -23 200 -37 -20 200 -34 minecraft:gravel
execute if score #zs room matches 5 run fill -40 204 -26 -40 207 -26 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 207 -27 -40 207 -24 minecraft:calcite
execute if score #zs room matches 5 run fill -40 206 -36 -40 206 -32 minecraft:diorite
execute if score #zs room matches 5 run fill -28 209 -40 -23 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -29 209 -40 -29 209 -40 minecraft:diorite
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -29 207 -40 -29 210 -40 minecraft:calcite
execute if score #zs room matches 5 run fill -40 201 -3 -40 201 -1 minecraft:prismarine
execute if score #zs room matches 5 run fill -40 206 -12 -40 209 -7 minecraft:calcite
execute if score #zs room matches 5 run fill -40 204 -13 -40 204 -10 minecraft:calcite
execute if score #zs room matches 5 run fill -40 210 -13 -40 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -28 209 -1 -23 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -37 210 -1 -37 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -22 208 -1 -22 209 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 205 -23 -1 208 -21 minecraft:prismarine
execute if score #zs room matches 5 run fill -1 210 -35 -1 210 -31 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 208 -31 -1 209 -26 minecraft:diorite
execute if score #zs room matches 5 run fill -18 204 -40 -15 207 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 210 -40 -17 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -17 209 -40 -14 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 203 -40 -18 206 -40 minecraft:diorite
execute if score #zs room matches 5 run fill -5 210 -40 -5 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -4 201 -40 -3 201 -40 minecraft:calcite
execute if score #zs room matches 5 run fill -1 202 -6 -1 202 -3 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 208 -20 -1 208 -20 minecraft:calcite
execute if score #zs room matches 5 run fill -1 210 -14 -1 210 -14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 207 -3 -1 207 -3 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 209 -6 -1 210 -3 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -12 209 -1 -10 210 -1 minecraft:calcite
execute if score #zs room matches 5 run fill -16 210 -1 -14 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -19 210 -1 -15 210 -1 minecraft:prismarine
execute if score #zs room matches 5 run fill -14 209 -1 -11 210 -1 minecraft:calcite
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -20 -21 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -39 -2 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -20 -2 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -39 199 -31 -34 199 -21 minecraft:clay
execute if score #zs room matches 5 run fill -39 200 -31 -34 200 -21 minecraft:water
execute if score #zs room matches 5 run fill -33 199 -30 -33 199 -22 minecraft:clay
execute if score #zs room matches 5 run fill -33 200 -30 -33 200 -22 minecraft:water
execute if score #zs room matches 5 run fill -32 199 -28 -30 199 -22 minecraft:clay
execute if score #zs room matches 5 run fill -32 200 -28 -30 200 -22 minecraft:water
execute if score #zs room matches 5 run fill -11 199 -27 -6 199 -21 minecraft:clay
execute if score #zs room matches 5 run fill -11 200 -27 -6 200 -21 minecraft:water
execute if score #zs room matches 5 run fill -5 199 -26 -5 199 -21 minecraft:clay
execute if score #zs room matches 5 run fill -5 200 -26 -5 200 -21 minecraft:water
execute if score #zs room matches 5 run fill -4 199 -19 -2 199 -4 minecraft:clay
execute if score #zs room matches 5 run fill -4 200 -19 -2 200 -4 minecraft:water
execute if score #zs room matches 5 run fill -5 199 -18 -5 199 -7 minecraft:clay
execute if score #zs room matches 5 run fill -5 200 -18 -5 200 -7 minecraft:water
execute if score #zs room matches 5 run fill -34 199 -15 -30 199 -9 minecraft:clay
execute if score #zs room matches 5 run fill -34 200 -15 -30 200 -9 minecraft:water
execute if score #zs room matches 5 run fill -35 199 -14 -35 199 -9 minecraft:clay
execute if score #zs room matches 5 run fill -35 200 -14 -35 200 -9 minecraft:water
execute if score #zs room matches 5 run fill -29 199 -11 -28 199 -10 minecraft:clay
execute if score #zs room matches 5 run fill -29 200 -11 -28 200 -10 minecraft:water
execute if score #zs room matches 5 run fill -39 199 -10 -36 199 -9 minecraft:clay
execute if score #zs room matches 5 run fill -39 200 -10 -36 200 -9 minecraft:water
execute if score #zs room matches 5 run fill -27 199 -10 -27 199 -9 minecraft:clay
execute if score #zs room matches 5 run fill -27 200 -10 -27 200 -9 minecraft:water
execute if score #zs room matches 5 run fill -24 199 -10 -21 199 -9 minecraft:clay
execute if score #zs room matches 5 run fill -24 200 -10 -21 200 -9 minecraft:water
execute if score #zs room matches 5 run fill -26 199 -9 -25 199 -8 minecraft:clay
execute if score #zs room matches 5 run fill -26 200 -9 -25 200 -8 minecraft:water
execute if score #zs room matches 5 run fill -36 199 -5 -23 199 -2 minecraft:clay
execute if score #zs room matches 5 run fill -36 200 -5 -23 200 -2 minecraft:water
execute if score #zs room matches 5 run fill -37 199 -4 -37 199 -2 minecraft:clay
execute if score #zs room matches 5 run fill -37 200 -4 -37 200 -2 minecraft:water
execute if score #zs room matches 5 run fill -22 199 -4 -22 199 -2 minecraft:clay
execute if score #zs room matches 5 run fill -22 200 -4 -22 200 -2 minecraft:water
execute if score #zs room matches 5 run fill -39 200 -32 -33 200 -32 minecraft:sand
execute if score #zs room matches 5 run fill -33 200 -31 -32 200 -31 minecraft:sand
execute if score #zs room matches 5 run fill -32 200 -30 -32 200 -29 minecraft:sand
execute if score #zs room matches 5 run fill -31 200 -29 -31 200 -29 minecraft:sand
execute if score #zs room matches 5 run fill -11 200 -28 -5 200 -28 minecraft:sand
execute if score #zs room matches 5 run fill -5 200 -27 -4 200 -27 minecraft:sand
execute if score #zs room matches 5 run fill -4 200 -26 -4 200 -20 minecraft:sand
execute if score #zs room matches 5 run fill -33 200 -21 -32 200 -21 minecraft:sand
execute if score #zs room matches 5 run fill -30 200 -21 -30 200 -21 minecraft:sand
execute if score #zs room matches 5 run fill -39 200 -20 -33 200 -20 minecraft:sand
execute if score #zs room matches 5 run fill -11 200 -20 -5 200 -20 minecraft:sand
execute if score #zs room matches 5 run fill -3 200 -20 -2 200 -20 minecraft:sand
execute if score #zs room matches 5 run fill -6 200 -19 -5 200 -19 minecraft:sand
execute if score #zs room matches 5 run fill -6 200 -18 -6 200 -7 minecraft:sand
execute if score #zs room matches 5 run fill -35 200 -16 -35 200 -16 minecraft:sand
execute if score #zs room matches 5 run fill -33 200 -16 -33 200 -16 minecraft:sand
execute if score #zs room matches 5 run fill -30 200 -16 -30 200 -16 minecraft:sand
execute if score #zs room matches 5 run fill -36 200 -15 -36 200 -12 minecraft:sand
execute if score #zs room matches 5 run fill -28 200 -9 -28 200 -9 minecraft:sand
execute if score #zs room matches 5 run fill -34 200 -8 -29 200 -8 minecraft:sand
execute if score #zs room matches 5 run fill -37 200 -6 -22 200 -6 minecraft:sand
execute if score #zs room matches 5 run fill -38 200 -5 -37 200 -5 minecraft:sand
execute if score #zs room matches 5 run fill -22 200 -5 -21 200 -5 minecraft:sand
execute if score #zs room matches 5 run fill -38 200 -4 -38 200 -2 minecraft:sand
execute if score #zs room matches 5 run fill -21 200 -4 -21 200 -2 minecraft:sand
execute if score #zs room matches 5 run fill -4 200 -3 -2 200 -3 minecraft:sand
execute if score #zs room matches 5 run setblock -39 200 -30 minecraft:seagrass
execute if score #zs room matches 5 run setblock -39 200 -29 minecraft:seagrass
execute if score #zs room matches 5 run setblock -39 200 -9 minecraft:seagrass
execute if score #zs room matches 5 run setblock -38 200 -30 minecraft:seagrass
execute if score #zs room matches 5 run setblock -37 200 -27 minecraft:seagrass
execute if score #zs room matches 5 run setblock -37 200 -26 minecraft:seagrass
execute if score #zs room matches 5 run setblock -37 200 -22 minecraft:seagrass
execute if score #zs room matches 5 run setblock -37 200 -9 minecraft:seagrass
execute if score #zs room matches 5 run setblock -36 200 -28 minecraft:seagrass
execute if score #zs room matches 5 run setblock -36 200 -26 minecraft:seagrass
execute if score #zs room matches 5 run setblock -36 200 -24 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -35 200 -29 minecraft:seagrass
execute if score #zs room matches 5 run setblock -35 200 -26 minecraft:seagrass
execute if score #zs room matches 5 run setblock -35 200 -14 minecraft:seagrass
execute if score #zs room matches 5 run setblock -35 200 -11 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -34 200 -31 minecraft:seagrass
execute if score #zs room matches 5 run setblock -34 200 -30 minecraft:seagrass
execute if score #zs room matches 5 run setblock -34 200 -28 minecraft:seagrass
execute if score #zs room matches 5 run setblock -34 200 -23 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -33 200 -29 minecraft:seagrass
execute if score #zs room matches 5 run setblock -33 200 -13 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -33 200 -10 minecraft:seagrass
execute if score #zs room matches 5 run setblock -32 200 -27 minecraft:seagrass
execute if score #zs room matches 5 run setblock -32 200 -25 minecraft:seagrass
execute if score #zs room matches 5 run setblock -32 200 -14 minecraft:seagrass
execute if score #zs room matches 5 run setblock -31 200 -28 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -31 200 -26 minecraft:seagrass
execute if score #zs room matches 5 run setblock -31 200 -25 minecraft:seagrass
execute if score #zs room matches 5 run setblock -31 200 -5 minecraft:seagrass
execute if score #zs room matches 5 run setblock -30 200 -11 minecraft:seagrass
execute if score #zs room matches 5 run setblock -29 200 -4 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -29 200 -3 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -28 200 -11 minecraft:seagrass
execute if score #zs room matches 5 run setblock -26 200 -5 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -24 200 -10 minecraft:seagrass
execute if score #zs room matches 5 run setblock -24 200 -3 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -23 200 -2 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -11 200 -25 minecraft:seagrass
execute if score #zs room matches 5 run setblock -11 200 -23 minecraft:seagrass
execute if score #zs room matches 5 run setblock -10 200 -24 minecraft:seagrass
execute if score #zs room matches 5 run setblock -10 200 -21 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -8 200 -23 minecraft:seagrass
execute if score #zs room matches 5 run setblock -5 200 -17 minecraft:seagrass
execute if score #zs room matches 5 run setblock -5 200 -14 minecraft:seagrass
execute if score #zs room matches 5 run setblock -5 200 -13 minecraft:seagrass
execute if score #zs room matches 5 run setblock -4 200 -12 minecraft:seagrass
execute if score #zs room matches 5 run setblock -4 200 -10 minecraft:seagrass
execute if score #zs room matches 5 run setblock -3 200 -19 minecraft:seagrass
execute if score #zs room matches 5 run setblock -3 200 -14 minecraft:seagrass
execute if score #zs room matches 5 run setblock -3 200 -8 minecraft:seagrass
execute if score #zs room matches 5 run setblock -3 200 -6 minecraft:seagrass
execute if score #zs room matches 5 run setblock -3 200 -4 minecraft:seagrass
execute if score #zs room matches 5 run setblock -2 200 -17 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -2 200 -5 minecraft:seagrass
execute if score #zs room matches 6 positioned -12 201 -3 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -33 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -30 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -15 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -33 201 -34 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -36 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -28 201 -14 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -27 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -30 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -29 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -17 201 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -20 201 -2 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -9 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -28 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -6 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -13 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -18 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -29 201 -20 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -17 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -24 201 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -13 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -21 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -11 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -20 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -30 201 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -11 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -30 201 -39 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -16 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -13 201 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -9 201 -6 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -12 201 -21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -28 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -17 201 -20 run function rlk:room/prop/p_grass
return 7
