# 구역 건설 (boss1_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -21 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 -20 -2 208 -2 minecraft:air
execute if score #zs room matches 5 run fill -20 209 -20 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -10 200 -6 -6 200 -5 minecraft:gravel
execute if score #zs room matches 5 run fill -15 200 -36 -12 200 -33 minecraft:calcite
execute if score #zs room matches 5 run fill -14 200 -32 -10 200 -31 minecraft:gravel
execute if score #zs room matches 5 run fill -35 200 -32 -33 200 -29 minecraft:moss_block
execute if score #zs room matches 5 run fill -11 200 -35 -8 200 -33 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -24 200 -16 -21 200 -13 minecraft:gravel
execute if score #zs room matches 5 run fill -10 200 -15 -6 200 -13 minecraft:calcite
execute if score #zs room matches 5 run fill -32 200 -11 -30 200 -9 minecraft:calcite
execute if score #zs room matches 5 run fill -40 209 -37 -40 210 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 206 -32 -40 209 -32 minecraft:diorite
execute if score #zs room matches 5 run fill -40 202 -40 -40 204 -40 minecraft:calcite
execute if score #zs room matches 5 run fill -40 206 -40 -40 209 -39 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 206 -33 -40 207 -28 minecraft:calcite
execute if score #zs room matches 5 run fill -30 210 -40 -25 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -39 204 -40 -34 205 -40 minecraft:calcite
execute if score #zs room matches 5 run fill -39 206 -40 -34 209 -40 minecraft:diorite
execute if score #zs room matches 5 run fill -40 208 -17 -40 208 -15 minecraft:calcite
execute if score #zs room matches 5 run fill -40 210 -13 -40 210 -8 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 207 -16 -40 208 -16 minecraft:moss_block
execute if score #zs room matches 5 run fill -24 208 -1 -23 210 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -34 209 -1 -34 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -26 206 -1 -24 206 -1 minecraft:diorite
execute if score #zs room matches 5 run fill -1 210 -36 -1 210 -31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 203 -32 -1 204 -28 minecraft:calcite
execute if score #zs room matches 5 run fill -1 209 -27 -1 210 -22 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 202 -36 -1 204 -32 minecraft:diorite
execute if score #zs room matches 5 run fill -6 203 -40 -3 205 -40 minecraft:diorite
execute if score #zs room matches 5 run fill -4 209 -40 -2 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -19 210 -40 -16 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 210 -7 -1 210 -7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 210 -17 -1 210 -14 minecraft:calcite
execute if score #zs room matches 5 run fill -1 210 -18 -1 210 -16 minecraft:diorite
execute if score #zs room matches 5 run fill -15 202 -1 -12 202 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -7 202 -1 -3 205 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -11 209 -1 -7 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -16 209 -1 -16 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -12 201 -1 -8 203 -1 minecraft:diorite
execute if score #zs room matches 5 run fill -4 210 -1 -4 210 -1 minecraft:calcite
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
execute if score #zs room matches 5 run fill -34 199 -39 -33 199 -32 minecraft:clay
execute if score #zs room matches 5 run fill -34 200 -39 -33 200 -32 minecraft:water
execute if score #zs room matches 5 run fill -6 199 -37 -4 199 -35 minecraft:clay
execute if score #zs room matches 5 run fill -6 200 -37 -4 200 -35 minecraft:water
execute if score #zs room matches 5 run fill -9 199 -32 -7 199 -30 minecraft:clay
execute if score #zs room matches 5 run fill -9 200 -32 -7 200 -30 minecraft:water
execute if score #zs room matches 5 run fill -33 199 -31 -32 199 -30 minecraft:clay
execute if score #zs room matches 5 run fill -33 200 -31 -32 200 -30 minecraft:water
execute if score #zs room matches 5 run fill -10 199 -31 -10 199 -29 minecraft:clay
execute if score #zs room matches 5 run fill -10 200 -31 -10 200 -29 minecraft:water
execute if score #zs room matches 5 run fill -6 199 -31 -2 199 -29 minecraft:clay
execute if score #zs room matches 5 run fill -6 200 -31 -2 200 -29 minecraft:water
execute if score #zs room matches 5 run fill -11 199 -30 -11 199 -28 minecraft:clay
execute if score #zs room matches 5 run fill -11 200 -30 -11 200 -28 minecraft:water
execute if score #zs room matches 5 run fill -32 199 -29 -31 199 -21 minecraft:clay
execute if score #zs room matches 5 run fill -32 200 -29 -31 200 -21 minecraft:water
execute if score #zs room matches 5 run fill -34 199 -27 -33 199 -21 minecraft:clay
execute if score #zs room matches 5 run fill -34 200 -27 -33 200 -21 minecraft:water
execute if score #zs room matches 5 run fill -30 199 -27 -30 199 -21 minecraft:clay
execute if score #zs room matches 5 run fill -30 200 -27 -30 200 -21 minecraft:water
execute if score #zs room matches 5 run fill -35 199 -26 -35 199 -21 minecraft:clay
execute if score #zs room matches 5 run fill -35 200 -26 -35 200 -21 minecraft:water
execute if score #zs room matches 5 run fill -36 199 -24 -36 199 -21 minecraft:clay
execute if score #zs room matches 5 run fill -36 200 -24 -36 200 -21 minecraft:water
execute if score #zs room matches 5 run fill -11 199 -20 -9 199 -15 minecraft:clay
execute if score #zs room matches 5 run fill -11 200 -20 -9 200 -15 minecraft:water
execute if score #zs room matches 5 run fill -4 199 -18 -2 199 -16 minecraft:clay
execute if score #zs room matches 5 run fill -4 200 -18 -2 200 -16 minecraft:water
execute if score #zs room matches 5 run fill -8 199 -17 -5 199 -15 minecraft:clay
execute if score #zs room matches 5 run fill -8 200 -17 -5 200 -15 minecraft:water
execute if score #zs room matches 5 run fill -30 199 -11 -28 199 -11 minecraft:clay
execute if score #zs room matches 5 run fill -30 200 -11 -28 200 -11 minecraft:water
execute if score #zs room matches 5 run fill -29 199 -8 -27 199 -5 minecraft:clay
execute if score #zs room matches 5 run fill -29 200 -8 -27 200 -5 minecraft:water
execute if score #zs room matches 5 run fill -28 199 -4 -26 199 -2 minecraft:clay
execute if score #zs room matches 5 run fill -28 200 -4 -26 200 -2 minecraft:water
execute if score #zs room matches 5 run fill -31 200 -10 -29 200 -10 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -30 200 -9 -28 200 -9 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -7 200 -38 -7 200 -37 minecraft:sand
execute if score #zs room matches 5 run fill -5 200 -38 -4 200 -38 minecraft:sand
execute if score #zs room matches 5 run fill -7 200 -35 -7 200 -35 minecraft:sand
execute if score #zs room matches 5 run fill -6 200 -34 -6 200 -34 minecraft:sand
execute if score #zs room matches 5 run fill -35 200 -28 -35 200 -27 minecraft:sand
execute if score #zs room matches 5 run fill -36 200 -27 -36 200 -25 minecraft:sand
execute if score #zs room matches 5 run fill -37 200 -25 -37 200 -20 minecraft:sand
execute if score #zs room matches 5 run fill -11 200 -21 -8 200 -21 minecraft:sand
execute if score #zs room matches 5 run fill -36 200 -20 -30 200 -20 minecraft:sand
execute if score #zs room matches 5 run fill -8 200 -20 -8 200 -18 minecraft:sand
execute if score #zs room matches 5 run fill -11 200 -14 -9 200 -14 minecraft:sand
execute if score #zs room matches 5 run setblock -35 200 -25 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -34 200 -38 minecraft:seagrass
execute if score #zs room matches 5 run setblock -34 200 -36 minecraft:seagrass
execute if score #zs room matches 5 run setblock -34 200 -26 minecraft:seagrass
execute if score #zs room matches 5 run setblock -33 200 -39 minecraft:seagrass
execute if score #zs room matches 5 run setblock -33 200 -37 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -33 200 -30 minecraft:seagrass
execute if score #zs room matches 5 run setblock -33 200 -24 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -31 200 -28 minecraft:seagrass
execute if score #zs room matches 5 run setblock -31 200 -27 minecraft:seagrass
execute if score #zs room matches 5 run setblock -30 200 -27 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -30 200 -23 minecraft:seagrass
execute if score #zs room matches 5 run setblock -29 200 -8 minecraft:seagrass
execute if score #zs room matches 5 run setblock -29 200 -6 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -28 200 -11 minecraft:seagrass
execute if score #zs room matches 5 run setblock -28 200 -5 minecraft:seagrass
execute if score #zs room matches 5 run setblock -27 200 -5 minecraft:seagrass
execute if score #zs room matches 5 run setblock -26 200 -3 minecraft:seagrass
execute if score #zs room matches 5 run setblock -11 200 -29 minecraft:seagrass
execute if score #zs room matches 5 run setblock -10 200 -30 minecraft:seagrass
execute if score #zs room matches 5 run setblock -10 200 -29 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -10 200 -17 minecraft:seagrass
execute if score #zs room matches 5 run setblock -9 200 -30 minecraft:seagrass
execute if score #zs room matches 5 run setblock -9 200 -19 minecraft:seagrass
execute if score #zs room matches 5 run setblock -8 200 -17 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -8 200 -16 minecraft:seagrass
execute if score #zs room matches 5 run setblock -6 200 -17 minecraft:seagrass
execute if score #zs room matches 5 run setblock -5 200 -37 minecraft:seagrass
execute if score #zs room matches 5 run setblock -2 200 -31 minecraft:seagrass
execute if score #zs room matches 6 positioned -27 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -3 201 -34 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -4 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -17 201 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -8 201 -36 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -17 201 -5 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -24 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -37 201 -35 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -23 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -18 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -37 201 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -21 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -31 201 -19 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -3 201 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -20 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -30 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -30 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -27 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -38 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -32 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -10 201 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -5 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -22 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -35 201 -7 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -5 201 -5 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -39 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -7 201 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -38 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -15 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -9 201 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -28 201 -20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -11 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -19 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -21 201 -15 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -32 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -36 201 -14 run function rlk:room/prop/p_grass
return 7
