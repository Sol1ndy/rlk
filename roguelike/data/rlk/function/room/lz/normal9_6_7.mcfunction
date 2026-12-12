# 구역 건설 (normal9_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 39 -21 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 20 -21 208 38 minecraft:air
execute if score #zs room matches 3 run fill -39 209 20 -21 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 20 -2 209 20 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 21 -2 208 38 minecraft:air
execute if score #zs room matches 4 run fill -20 209 21 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -32 200 26 -28 200 27 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -22 200 32 -20 200 34 minecraft:calcite
execute if score #zs room matches 4 run fill -23 200 32 -20 200 33 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -27 200 5 -24 200 8 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 203 6 -40 205 11 minecraft:prismarine
execute if score #zs room matches 4 run fill -40 209 12 -40 210 14 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 210 1 -40 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 209 15 -40 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 201 11 -21 201 13 minecraft:prismarine
execute if score #zs room matches 4 run fill -21 204 13 -21 206 16 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 201 0 -21 202 1 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -40 201 0 -36 203 0 minecraft:calcite
execute if score #zs room matches 4 run fill -31 203 0 -31 205 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -33 207 0 -28 208 0 minecraft:calcite
execute if score #zs room matches 4 run fill -23 205 0 -23 207 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 209 21 -40 210 26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 201 35 -40 202 38 minecraft:calcite
execute if score #zs room matches 4 run fill -40 210 24 -40 210 29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -30 210 39 -27 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -35 201 39 -33 204 39 minecraft:prismarine
execute if score #zs room matches 4 run fill -29 210 39 -28 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -28 210 39 -26 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -29 206 39 -25 209 39 minecraft:calcite
execute if score #zs room matches 4 run fill -31 208 39 -31 209 39 minecraft:diorite
execute if score #zs room matches 4 run fill -1 202 34 -1 204 39 minecraft:diorite
execute if score #zs room matches 4 run fill -1 210 31 -1 210 35 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -4 208 20 -2 209 20 minecraft:diorite
execute if score #zs room matches 5 run fill -15 209 20 -10 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -13 204 39 -10 207 39 minecraft:diorite
execute if score #zs room matches 5 run fill -10 201 39 -6 201 39 minecraft:diorite
execute if score #zs room matches 5 run fill -18 210 39 -15 210 39 minecraft:prismarine
execute if score #zs room matches 5 run fill -1 201 39 -1 204 39 minecraft:calcite
execute if score #zs room matches 5 run fill -9 207 39 -8 208 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 5 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 39 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 20 -21 210 38 minecraft:air
execute if score #zs room matches 5 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 20 -2 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 21 -2 210 38 minecraft:air
execute if score #zs room matches 5 run fill -32 201 7 -32 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 8 -33 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 8 -30 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 9 -34 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 9 -29 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 10 -35 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 10 -29 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 11 -36 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 11 -28 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 12 -30 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 16 -23 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 17 -26 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 17 -22 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 18 -27 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 19 -28 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 20 -29 201 20 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 21 -30 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 21 -18 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 21 -3 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 22 -31 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 22 -17 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 22 -10 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 22 -2 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 24 -7 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 25 -26 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 25 -19 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 26 -25 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 26 -21 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 26 -11 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 27 -9 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 27 -7 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 28 -13 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 29 -22 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 29 -8 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 30 -23 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 30 -9 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 34 -14 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 35 -26 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 35 -10 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 36 -11 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 9 -31 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 9 -31 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 10 -34 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 10 -34 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 10 -30 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 10 -30 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 18 -22 201 19 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 18 -22 202 19 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 19 -27 201 20 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 19 -27 202 20 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 20 -28 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 20 -28 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 20 -21 201 20 minecraft:dirt
execute if score #zs room matches 5 run fill -21 202 20 -21 202 20 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 21 -29 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 21 -29 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 21 -19 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -20 202 21 -19 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 25 -25 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 25 -25 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 25 -21 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill -21 202 25 -21 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 26 -24 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 26 -24 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 26 -22 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 26 -22 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 27 -23 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 27 -23 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 28 -11 201 34 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 28 -11 202 34 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 30 -10 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 30 -10 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 34 -13 201 34 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 34 -13 202 34 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 20 -22 202 21 minecraft:dirt
execute if score #zs room matches 5 run fill -26 203 20 -22 203 21 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 21 -27 202 22 minecraft:dirt
execute if score #zs room matches 5 run fill -27 203 21 -27 203 22 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 21 -21 202 24 minecraft:dirt
execute if score #zs room matches 5 run fill -21 203 21 -21 203 24 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 22 -22 202 25 minecraft:dirt
execute if score #zs room matches 5 run fill -24 203 22 -22 203 25 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 24 -25 202 24 minecraft:dirt
execute if score #zs room matches 5 run fill -25 203 24 -25 203 24 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 26 -23 202 26 minecraft:dirt
execute if score #zs room matches 5 run fill -23 203 26 -23 203 26 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 8 -35 205 8 minecraft:calcite
execute if score #zs room matches 5 run fill -36 206 8 -35 206 8 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 36 -19 205 38 minecraft:calcite
execute if score #zs room matches 5 run fill -21 206 36 -19 206 38 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 7 -35 205 7 minecraft:diorite
execute if score #zs room matches 5 run fill -36 206 7 -35 206 7 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 36 -22 205 38 minecraft:diorite
execute if score #zs room matches 5 run fill -22 206 36 -22 206 38 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 33 -9 206 35 minecraft:calcite
execute if score #zs room matches 5 run fill -9 207 33 -9 207 35 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 34 -10 206 34 minecraft:calcite
execute if score #zs room matches 5 run fill -10 207 34 -10 207 34 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 34 -8 206 34 minecraft:calcite
execute if score #zs room matches 5 run fill -8 207 34 -8 207 34 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 36 -13 206 37 minecraft:calcite
execute if score #zs room matches 6 run fill -16 207 36 -13 207 37 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 38 -13 206 38 minecraft:calcite
execute if score #zs room matches 6 run fill -15 207 38 -13 207 38 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 38 -16 206 38 minecraft:diorite
execute if score #zs room matches 6 run fill -16 207 38 -16 207 38 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 22 -25 207 23 minecraft:calcite
execute if score #zs room matches 6 run fill -26 208 22 -25 208 23 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 23 -27 207 24 minecraft:calcite
execute if score #zs room matches 6 run fill -27 208 23 -27 208 24 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 24 -26 207 24 minecraft:calcite
execute if score #zs room matches 6 run fill -26 208 24 -26 208 24 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 28 -37 207 29 minecraft:calcite
execute if score #zs room matches 6 run fill -37 208 28 -37 208 29 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 28 -9 207 29 minecraft:calcite
execute if score #zs room matches 6 run fill -10 208 28 -9 208 29 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 28 -36 207 29 minecraft:diorite
execute if score #zs room matches 6 run fill -36 208 28 -36 208 29 minecraft:podzol
execute if score #zs room matches 6 run fill -24 199 4 -22 199 15 minecraft:clay
execute if score #zs room matches 6 run fill -24 200 4 -22 200 15 minecraft:water
execute if score #zs room matches 6 run fill -26 199 6 -25 199 15 minecraft:clay
execute if score #zs room matches 6 run fill -26 200 6 -25 200 15 minecraft:water
execute if score #zs room matches 6 run fill -29 199 7 -27 199 8 minecraft:clay
execute if score #zs room matches 6 run fill -29 200 7 -27 200 8 minecraft:water
execute if score #zs room matches 6 run fill -15 199 21 -11 199 23 minecraft:clay
execute if score #zs room matches 6 run fill -15 200 21 -11 200 23 minecraft:water
execute if score #zs room matches 6 run fill -14 199 24 -11 199 24 minecraft:clay
execute if score #zs room matches 6 run fill -14 200 24 -11 200 24 minecraft:water
execute if score #zs room matches 6 run fill -16 199 27 -14 199 31 minecraft:clay
execute if score #zs room matches 6 run fill -16 200 27 -14 200 31 minecraft:water
execute if score #zs room matches 6 run fill -19 199 28 -19 199 30 minecraft:clay
execute if score #zs room matches 6 run fill -19 200 28 -19 200 30 minecraft:water
execute if score #zs room matches 6 run fill -20 199 29 -20 199 31 minecraft:clay
execute if score #zs room matches 6 run fill -20 200 29 -20 200 31 minecraft:water
execute if score #zs room matches 6 run fill -25 199 31 -23 199 33 minecraft:clay
execute if score #zs room matches 6 run fill -25 200 31 -23 200 33 minecraft:water
execute if score #zs room matches 6 run fill -15 199 32 -14 199 32 minecraft:clay
execute if score #zs room matches 6 run fill -15 200 32 -14 200 32 minecraft:water
execute if score #zs room matches 6 run fill -39 199 35 -33 199 36 minecraft:clay
execute if score #zs room matches 6 run fill -39 200 35 -33 200 36 minecraft:water
execute if score #zs room matches 6 run fill -17 200 26 -17 200 28 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -18 200 27 -18 200 29 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -24 200 3 -22 200 3 minecraft:sand
execute if score #zs room matches 6 run fill -27 200 6 -27 200 6 minecraft:sand
execute if score #zs room matches 6 run fill -27 200 9 -27 200 16 minecraft:sand
execute if score #zs room matches 6 run fill -26 200 16 -26 200 16 minecraft:sand
execute if score #zs room matches 6 run fill -22 200 16 -22 200 16 minecraft:sand
execute if score #zs room matches 6 run fill -16 200 21 -16 200 24 minecraft:sand
execute if score #zs room matches 6 run fill -10 200 21 -10 200 21 minecraft:sand
execute if score #zs room matches 6 run fill -15 200 24 -15 200 25 minecraft:sand
execute if score #zs room matches 6 run fill -14 200 25 -10 200 25 minecraft:sand
execute if score #zs room matches 6 run fill -22 200 30 -22 200 30 minecraft:sand
execute if score #zs room matches 6 run fill -17 200 30 -17 200 30 minecraft:sand
execute if score #zs room matches 6 run fill -22 200 32 -22 200 32 minecraft:sand
execute if score #zs room matches 6 run fill -17 200 32 -17 200 32 minecraft:sand
execute if score #zs room matches 6 run fill -16 200 33 -16 200 33 minecraft:sand
execute if score #zs room matches 6 run fill -14 200 33 -14 200 33 minecraft:sand
execute if score #zs room matches 6 run fill -25 200 34 -24 200 34 minecraft:sand
execute if score #zs room matches 6 run fill -22 200 34 -22 200 34 minecraft:sand
execute if score #zs room matches 6 run setblock -39 200 36 minecraft:seagrass
execute if score #zs room matches 6 run setblock -37 200 35 minecraft:seagrass
execute if score #zs room matches 6 run setblock -35 200 36 minecraft:seagrass
execute if score #zs room matches 6 run setblock -33 200 36 minecraft:seagrass
execute if score #zs room matches 6 run setblock -27 200 8 minecraft:seagrass
execute if score #zs room matches 6 run setblock -26 200 11 minecraft:seagrass
execute if score #zs room matches 6 run setblock -25 200 12 minecraft:seagrass
execute if score #zs room matches 6 run setblock -25 200 13 minecraft:seagrass
execute if score #zs room matches 6 run setblock -23 200 4 minecraft:seagrass
execute if score #zs room matches 6 run setblock -23 200 12 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock -23 200 14 minecraft:seagrass
execute if score #zs room matches 6 run setblock -23 200 31 minecraft:seagrass
execute if score #zs room matches 6 run setblock -22 200 9 minecraft:seagrass
execute if score #zs room matches 6 run setblock -22 200 12 minecraft:seagrass
execute if score #zs room matches 6 run setblock -15 200 22 minecraft:seagrass
execute if score #zs room matches 6 run setblock -14 200 21 minecraft:seagrass
execute if score #zs room matches 6 run setblock -14 200 27 minecraft:seagrass
execute if score #zs room matches 6 run setblock -13 200 21 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 positioned -18 201 34 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -29 203 21 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -27 202 38 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -33 203 9 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -30 202 24 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -36 201 22 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 6 positioned -32 201 16 run function rlk:room/prop/fo_bench
execute if score #zs room matches 6 positioned -36 201 18 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -36 201 14 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -8 202 24 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -39 201 21 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -5 201 38 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -30 202 38 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned -20 201 26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -23 201 35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -36 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -3 201 26 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -38 201 19 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -32 203 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -30 201 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -38 201 26 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -31 201 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -22 203 19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -29 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -3 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -23 202 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -38 201 14 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -23 201 36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -15 202 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -19 203 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -8 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -35 201 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -29 201 4 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -37 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -10 201 37 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -38 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -39 201 32 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -22 201 35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 run setblock -37 209 29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -36 207 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -36 209 28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -36 209 29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -35 207 7 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -35 207 8 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -26 209 24 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -25 209 22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -25 209 23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -22 207 36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -22 207 37 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -21 207 36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -21 207 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -20 207 36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -20 207 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -19 207 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -16 208 36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -16 208 37 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -15 208 36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -15 208 37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -14 208 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -13 208 38 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -10 208 34 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -9 209 28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -9 209 29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -9 208 33 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -9 208 34 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -9 208 35 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -8 208 34 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned -37 201 24 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 7 positioned -6 201 36 run function rlk:room/prop/fo_tree_b
return 7
