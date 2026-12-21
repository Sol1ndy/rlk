# 구역 건설 (normal25_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 8 200 -10 12 200 -7 minecraft:gravel
execute if score #zs room matches 4 run fill 16 200 -34 18 200 -32 minecraft:calcite
execute if score #zs room matches 4 run fill 0 200 -15 3 200 -12 minecraft:moss_block
execute if score #zs room matches 4 run fill 11 200 -17 13 200 -16 minecraft:calcite
execute if score #zs room matches 4 run fill 14 200 -22 15 200 -19 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -6 200 -4 -2 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -20 210 -13 -20 210 -9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 208 -20 -20 208 -15 minecraft:diorite
execute if score #zs room matches 4 run fill -20 201 -17 -20 203 -13 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 203 -15 -20 203 -15 minecraft:diorite
execute if score #zs room matches 4 run fill -11 210 -20 -8 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -14 206 -20 -11 208 -20 minecraft:prismarine
execute if score #zs room matches 4 run fill -5 210 -20 -3 210 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -19 205 -20 -18 205 -20 minecraft:diorite
execute if score #zs room matches 4 run fill -7 204 -1 -4 204 -1 minecraft:calcite
execute if score #zs room matches 4 run fill -18 210 -1 -14 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -7 203 -1 -4 206 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 -28 0 210 -27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 206 -37 0 206 -35 minecraft:calcite
execute if score #zs room matches 4 run fill 0 209 -31 0 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 203 -25 19 203 -22 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 210 -34 19 210 -34 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 206 -30 19 208 -26 minecraft:diorite
execute if score #zs room matches 4 run fill 19 210 -37 19 210 -33 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 -36 19 201 -31 minecraft:moss_block
execute if score #zs room matches 4 run fill 10 210 -40 15 210 -40 minecraft:calcite
execute if score #zs room matches 4 run fill 16 203 -40 19 205 -40 minecraft:diorite
execute if score #zs room matches 4 run fill 19 203 -13 19 206 -12 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 201 -4 19 204 -4 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 210 -16 19 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 201 -1 16 201 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 3 201 -1 7 202 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 11 201 -1 14 202 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 4 210 -1 5 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 14 208 -1 15 210 -1 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 16 208 -1 17 208 -1 minecraft:diorite
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 13 201 -36 13 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -35 12 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -34 10 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -32 9 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -31 10 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -29 8 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -29 12 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -28 6 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -27 4 201 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -26 5 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -25 3 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -25 13 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -22 5 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -22 12 201 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -21 6 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -21 10 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -20 9 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -20 11 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -13 -10 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -12 -13 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -10 -14 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -10 -8 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -9 -5 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -8 -7 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -7 -13 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -7 -9 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -6 -10 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -5 14 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -4 10 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -4 15 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -3 9 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -3 15 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -10 -5 201 -10 minecraft:calcite
execute if score #zs room matches 4 run fill -5 202 -10 -5 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -34 12 201 -30 minecraft:dirt
execute if score #zs room matches 4 run fill 11 202 -34 12 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -32 10 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 -32 10 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -27 9 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 -27 9 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -26 6 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -26 6 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -26 10 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 -26 10 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -25 5 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 -25 5 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -25 11 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 -25 11 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -11 -10 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -11 -10 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -10 -13 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 -10 -13 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -10 -9 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -10 -9 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -10 -6 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 -10 -6 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -8 -11 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 -8 -11 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -7 -12 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -7 -12 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -7 -10 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -7 -10 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -4 13 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 -4 13 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -3 14 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 14 202 -3 14 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -15 -5 202 -15 minecraft:calcite
execute if score #zs room matches 5 run fill -9 203 -15 -5 203 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 -14 -5 202 -11 minecraft:calcite
execute if score #zs room matches 5 run fill -6 203 -14 -5 203 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -12 -7 202 -11 minecraft:calcite
execute if score #zs room matches 5 run fill -9 203 -12 -7 203 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -14 -7 202 -13 minecraft:diorite
execute if score #zs room matches 5 run fill -9 203 -14 -7 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -36 12 207 -36 minecraft:calcite
execute if score #zs room matches 5 run fill 10 208 -36 12 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -35 11 207 -35 minecraft:calcite
execute if score #zs room matches 5 run fill 10 208 -35 11 208 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -10 -11 207 -9 minecraft:calcite
execute if score #zs room matches 5 run fill -12 208 -10 -11 208 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -9 -13 207 -8 minecraft:calcite
execute if score #zs room matches 5 run fill -13 208 -9 -13 208 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -3 13 207 -2 minecraft:calcite
execute if score #zs room matches 5 run fill 10 208 -3 13 208 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -37 12 207 -37 minecraft:diorite
execute if score #zs room matches 5 run fill 11 208 -37 12 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -8 -12 207 -8 minecraft:diorite
execute if score #zs room matches 5 run fill -12 208 -8 -12 208 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 7 199 -34 8 199 -30 minecraft:clay
execute if score #zs room matches 5 run fill 7 200 -34 8 200 -30 minecraft:water
execute if score #zs room matches 5 run fill 6 199 -33 6 199 -30 minecraft:clay
execute if score #zs room matches 5 run fill 6 200 -33 6 200 -30 minecraft:water
execute if score #zs room matches 5 run fill 5 199 -32 5 199 -30 minecraft:clay
execute if score #zs room matches 5 run fill 5 200 -32 5 200 -30 minecraft:water
execute if score #zs room matches 5 run fill -13 199 -19 -12 199 -15 minecraft:clay
execute if score #zs room matches 5 run fill -13 200 -19 -12 200 -15 minecraft:water
execute if score #zs room matches 5 run fill 13 199 -17 13 199 -16 minecraft:clay
execute if score #zs room matches 5 run fill 13 200 -17 13 200 -16 minecraft:water
execute if score #zs room matches 5 run fill 8 199 -16 12 199 -15 minecraft:clay
execute if score #zs room matches 5 run fill 8 200 -16 12 200 -15 minecraft:water
execute if score #zs room matches 5 run fill -14 199 -14 -13 199 -13 minecraft:clay
execute if score #zs room matches 5 run fill -14 200 -14 -13 200 -13 minecraft:water
execute if score #zs room matches 5 run fill 18 199 -14 18 199 -13 minecraft:clay
execute if score #zs room matches 5 run fill 18 200 -14 18 200 -13 minecraft:water
execute if score #zs room matches 5 run fill 4 199 -7 5 199 -5 minecraft:clay
execute if score #zs room matches 5 run fill 4 200 -7 5 200 -5 minecraft:water
execute if score #zs room matches 5 run fill -14 199 -5 -13 199 -2 minecraft:clay
execute if score #zs room matches 5 run fill -14 200 -5 -13 200 -2 minecraft:water
execute if score #zs room matches 5 run fill -9 199 -5 -6 199 -2 minecraft:clay
execute if score #zs room matches 5 run fill -9 200 -5 -6 200 -2 minecraft:water
execute if score #zs room matches 5 run fill 6 199 -5 8 199 -4 minecraft:clay
execute if score #zs room matches 5 run fill 6 200 -5 8 200 -4 minecraft:water
execute if score #zs room matches 5 run fill -16 199 -4 -15 199 -2 minecraft:clay
execute if score #zs room matches 5 run fill -16 200 -4 -15 200 -2 minecraft:water
execute if score #zs room matches 5 run fill -12 199 -4 -10 199 -2 minecraft:clay
execute if score #zs room matches 5 run fill -12 200 -4 -10 200 -2 minecraft:water
execute if score #zs room matches 5 run fill 5 199 -4 5 199 -4 minecraft:clay
execute if score #zs room matches 5 run fill 5 200 -4 5 200 -4 minecraft:water
execute if score #zs room matches 5 run fill 14 200 -16 16 200 -15 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 17 200 -15 17 200 -14 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 6 200 -35 6 200 -34 minecraft:sand
execute if score #zs room matches 5 run fill 8 200 -35 8 200 -35 minecraft:sand
execute if score #zs room matches 5 run fill 5 200 -34 5 200 -33 minecraft:sand
execute if score #zs room matches 5 run fill 4 200 -33 4 200 -33 minecraft:sand
execute if score #zs room matches 5 run fill 4 200 -31 4 200 -29 minecraft:sand
execute if score #zs room matches 5 run fill 5 200 -29 5 200 -29 minecraft:sand
execute if score #zs room matches 5 run fill -7 200 -6 -5 200 -6 minecraft:sand
execute if score #zs room matches 5 run fill -5 200 -5 -5 200 -2 minecraft:sand
execute if score #zs room matches 5 run fill 3 200 -5 3 200 -4 minecraft:sand
execute if score #zs room matches 5 run fill 9 200 -5 9 200 -5 minecraft:sand
execute if score #zs room matches 5 run fill -17 200 -4 -17 200 -2 minecraft:sand
execute if score #zs room matches 5 run fill 4 200 -4 4 200 -4 minecraft:sand
execute if score #zs room matches 5 run fill 7 200 -3 7 200 -3 minecraft:sand
execute if score #zs room matches 5 run setblock -15 200 -3 minecraft:seagrass
execute if score #zs room matches 5 run setblock -15 200 -2 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -13 200 -19 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -13 200 -16 minecraft:seagrass
execute if score #zs room matches 5 run setblock -11 200 -2 minecraft:seagrass
execute if score #zs room matches 5 run setblock -9 200 -4 minecraft:seagrass
execute if score #zs room matches 5 run setblock -9 200 -3 minecraft:seagrass
execute if score #zs room matches 5 run setblock -7 200 -5 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 5 200 -5 minecraft:seagrass
execute if score #zs room matches 5 run setblock 7 200 -34 minecraft:seagrass
execute if score #zs room matches 5 run setblock 8 200 -33 minecraft:seagrass
execute if score #zs room matches 5 run setblock 8 200 -32 minecraft:seagrass
execute if score #zs room matches 5 run setblock 8 200 -31 minecraft:seagrass
execute if score #zs room matches 5 run setblock 11 200 -16 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock 12 200 -15 minecraft:seagrass
execute if score #zs room matches 5 run setblock 13 200 -17 minecraft:seagrass
execute if score #zs room matches 5 positioned 2 201 -14 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned 4 201 -20 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned 0 201 -8 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned -4 201 -14 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned 5 201 -37 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 5 positioned 1 201 -30 run function rlk:room/prop/fo_crates
execute if score #zs room matches 5 positioned 17 201 -7 run function rlk:room/prop/fo_crates
execute if score #zs room matches 5 positioned 18 201 -19 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 5 positioned -1 201 -10 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned 3 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 10 202 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 15 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 17 201 -28 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 12 201 -9 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned -15 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 14 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -14 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 9 202 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -18 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 14 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 15 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -5 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -15 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -9 201 -19 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 5 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -15 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -5 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -7 204 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -18 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 6 202 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 16 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -8 201 -16 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 run setblock -13 209 -8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -12 209 -9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -12 209 -8 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -11 209 -10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -11 209 -9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 10 209 -36 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 10 209 -35 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 10 209 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 11 209 -35 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 11 209 -3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 11 209 -2 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 12 209 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 13 209 -3 minecraft:short_grass keep
execute if score #zs room matches 6 positioned -1 201 -14 run function rlk:room/prop/fo_tree_b
return 6
