# 구역 건설 (normal8_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 1 -2 208 19 minecraft:air
execute if score #zs room matches 2 run fill -20 209 1 -2 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -19 201 20 -2 208 38 minecraft:air
execute if score #zs room matches 4 run fill -19 209 20 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -19 200 19 -17 200 20 minecraft:gravel
execute if score #zs room matches 4 run fill -4 200 1 -3 200 2 minecraft:gravel
execute if score #zs room matches 4 run fill -9 200 36 -8 200 37 minecraft:gravel
execute if score #zs room matches 4 run fill -7 200 30 -4 200 32 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -40 210 18 -40 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 207 0 -40 208 2 minecraft:calcite
execute if score #zs room matches 4 run fill -40 209 14 -40 210 16 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -32 210 0 -27 210 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -28 204 0 -23 204 0 minecraft:calcite
execute if score #zs room matches 4 run fill -38 209 0 -37 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -39 205 19 -38 207 19 minecraft:prismarine
execute if score #zs room matches 4 run fill -30 209 19 -26 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -33 205 19 -30 205 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -29 201 19 -24 201 19 minecraft:diorite
execute if score #zs room matches 4 run fill -1 210 3 -1 210 8 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -1 209 10 -1 210 14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 210 9 -1 210 13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -9 202 0 -9 204 0 minecraft:prismarine
execute if score #zs room matches 4 run fill -19 210 0 -19 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -8 210 0 -3 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -12 209 0 -12 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 208 34 -20 208 36 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 209 26 -20 210 28 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 210 26 -20 210 30 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 208 29 -20 210 33 minecraft:prismarine
execute if score #zs room matches 4 run fill -1 210 34 -1 210 36 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 206 25 -1 209 25 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 208 23 -1 210 26 minecraft:calcite
execute if score #zs room matches 4 run fill -1 207 23 -1 207 23 minecraft:calcite
execute if score #zs room matches 4 run fill -1 207 33 -1 209 38 minecraft:calcite
execute if score #zs room matches 4 run fill -1 202 34 -1 204 39 minecraft:calcite
execute if score #zs room matches 4 run fill -7 209 39 -3 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -12 209 39 -10 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -4 209 39 -4 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 1 -2 210 19 minecraft:air
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -2 210 38 minecraft:air
execute if score #zs room matches 4 run fill -39 201 1 -33 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 1 -13 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 1 -6 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 2 -31 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 3 -33 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 4 -31 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 4 -7 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 5 -35 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 5 -8 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 6 -36 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 8 -26 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 9 -36 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 9 -26 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 10 -27 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 16 -12 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 17 -10 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 18 -13 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 18 -9 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 19 -10 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 20 -8 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 22 -14 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 23 -15 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 23 -13 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 24 -14 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 26 -11 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 30 -9 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 1 -8 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 1 -8 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 4 -32 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill -32 202 4 -32 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 5 -33 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill -34 202 5 -33 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 6 -35 201 6 minecraft:dirt
execute if score #zs room matches 4 run fill -35 202 6 -35 202 6 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 8 -31 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill -31 202 8 -31 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 9 -35 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill -35 202 9 -35 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 9 -29 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill -30 202 9 -29 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 18 -12 201 25 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 18 -12 202 25 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 19 -11 201 22 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 19 -11 202 22 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 20 -10 201 22 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 20 -10 202 22 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 22 -13 201 22 minecraft:dirt
execute if score #zs room matches 4 run fill -13 202 22 -13 202 22 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 23 -14 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 23 -14 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 25 -11 202 25 minecraft:diorite
execute if score #zs room matches 4 run fill -11 203 25 -11 203 25 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 23 -11 202 24 minecraft:dirt
execute if score #zs room matches 4 run fill -11 203 23 -11 203 24 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 23 -7 203 29 minecraft:calcite
execute if score #zs room matches 4 run fill -9 204 23 -7 204 29 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 26 -10 203 29 minecraft:calcite
execute if score #zs room matches 4 run fill -10 204 26 -10 204 29 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 26 -5 203 27 minecraft:calcite
execute if score #zs room matches 4 run fill -6 204 26 -5 204 27 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 23 -10 203 25 minecraft:diorite
execute if score #zs room matches 4 run fill -10 204 23 -10 204 25 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 23 -5 203 25 minecraft:diorite
execute if score #zs room matches 4 run fill -6 204 23 -5 204 25 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 28 -5 203 29 minecraft:diorite
execute if score #zs room matches 4 run fill -6 204 28 -5 204 29 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 3 -37 207 8 minecraft:calcite
execute if score #zs room matches 4 run fill -39 208 3 -37 208 8 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 8 -35 207 8 minecraft:calcite
execute if score #zs room matches 4 run fill -36 208 8 -35 208 8 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 26 -2 207 27 minecraft:calcite
execute if score #zs room matches 4 run fill -2 208 26 -2 208 27 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 7 -35 207 7 minecraft:diorite
execute if score #zs room matches 4 run fill -36 208 7 -35 208 7 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 28 -2 207 28 minecraft:diorite
execute if score #zs room matches 4 run fill -2 208 28 -2 208 28 minecraft:podzol
execute if score #zs room matches 4 run fill -19 186 0 -15 199 12 minecraft:stone
execute if score #zs room matches 4 run fill -40 186 12 -35 199 16 minecraft:stone
execute if score #zs room matches 4 run fill -33 186 12 -27 199 16 minecraft:stone
execute if score #zs room matches 4 run fill -25 186 12 -20 199 16 minecraft:stone
execute if score #zs room matches 4 run fill -19 186 14 -15 199 20 minecraft:stone
execute if score #zs room matches 4 run fill -18 186 1 -16 186 11 minecraft:clay
execute if score #zs room matches 4 run fill -18 187 1 -16 188 11 minecraft:water
execute if score #zs room matches 4 run fill -18 189 1 -16 201 11 minecraft:air
execute if score #zs room matches 4 run fill -39 186 13 -36 186 15 minecraft:clay
execute if score #zs room matches 4 run fill -39 187 13 -36 188 15 minecraft:water
execute if score #zs room matches 4 run fill -39 189 13 -36 201 15 minecraft:air
execute if score #zs room matches 4 run fill -32 186 13 -28 186 15 minecraft:clay
execute if score #zs room matches 4 run fill -32 187 13 -28 188 15 minecraft:water
execute if score #zs room matches 4 run fill -32 189 13 -28 201 15 minecraft:air
execute if score #zs room matches 4 run fill -24 186 13 -21 186 15 minecraft:clay
execute if score #zs room matches 4 run fill -24 187 13 -21 188 15 minecraft:water
execute if score #zs room matches 4 run fill -24 189 13 -21 201 15 minecraft:air
execute if score #zs room matches 4 run fill -18 186 15 -16 186 19 minecraft:clay
execute if score #zs room matches 4 run fill -18 187 15 -16 188 19 minecraft:water
execute if score #zs room matches 4 run fill -18 189 15 -16 201 19 minecraft:air
execute if score #zs room matches 4 run fill -30 199 1 -21 199 3 minecraft:clay
execute if score #zs room matches 4 run fill -30 200 1 -21 200 3 minecraft:water
execute if score #zs room matches 4 run fill -30 199 4 -22 199 4 minecraft:clay
execute if score #zs room matches 4 run fill -30 200 4 -22 200 4 minecraft:water
execute if score #zs room matches 4 run fill -30 199 5 -27 199 7 minecraft:clay
execute if score #zs room matches 4 run fill -30 200 5 -27 200 7 minecraft:water
execute if score #zs room matches 4 run fill -26 199 7 -26 199 7 minecraft:clay
execute if score #zs room matches 4 run fill -26 200 7 -26 200 7 minecraft:water
execute if score #zs room matches 4 run fill -8 199 30 -5 199 36 minecraft:clay
execute if score #zs room matches 4 run fill -8 200 30 -5 200 36 minecraft:water
execute if score #zs room matches 4 run fill -4 199 31 -4 199 35 minecraft:clay
execute if score #zs room matches 4 run fill -4 200 31 -4 200 35 minecraft:water
execute if score #zs room matches 4 run fill -9 199 33 -9 199 38 minecraft:clay
execute if score #zs room matches 4 run fill -9 200 33 -9 200 38 minecraft:water
execute if score #zs room matches 4 run fill -10 199 34 -10 199 38 minecraft:clay
execute if score #zs room matches 4 run fill -10 200 34 -10 200 38 minecraft:water
execute if score #zs room matches 4 run fill -14 199 35 -11 199 38 minecraft:clay
execute if score #zs room matches 4 run fill -14 200 35 -11 200 38 minecraft:water
execute if score #zs room matches 4 run fill -19 199 36 -15 199 38 minecraft:clay
execute if score #zs room matches 4 run fill -19 200 36 -15 200 38 minecraft:water
execute if score #zs room matches 4 run fill -8 199 37 -7 199 38 minecraft:clay
execute if score #zs room matches 4 run fill -8 200 37 -7 200 38 minecraft:water
execute if score #zs room matches 4 run fill -31 200 1 -31 200 1 minecraft:sand
execute if score #zs room matches 4 run fill -21 200 4 -21 200 5 minecraft:sand
execute if score #zs room matches 4 run fill -26 200 5 -22 200 5 minecraft:sand
execute if score #zs room matches 4 run fill -4 200 29 -4 200 29 minecraft:sand
execute if score #zs room matches 4 run fill -3 200 30 -3 200 30 minecraft:sand
execute if score #zs room matches 4 run fill -10 200 33 -10 200 33 minecraft:sand
execute if score #zs room matches 4 run fill -3 200 33 -3 200 36 minecraft:sand
execute if score #zs room matches 4 run fill -6 200 37 -5 200 37 minecraft:sand
execute if score #zs room matches 4 run setblock -30 200 6 minecraft:seagrass
execute if score #zs room matches 4 run setblock -29 200 5 minecraft:seagrass
execute if score #zs room matches 4 run setblock -29 200 7 minecraft:seagrass
execute if score #zs room matches 4 run setblock -28 200 3 minecraft:seagrass
execute if score #zs room matches 4 run setblock -26 200 7 minecraft:seagrass
execute if score #zs room matches 4 run setblock -22 200 1 minecraft:seagrass
execute if score #zs room matches 4 run setblock -22 200 2 minecraft:seagrass
execute if score #zs room matches 4 run setblock -19 200 36 minecraft:seagrass
execute if score #zs room matches 4 run setblock -19 200 37 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -19 200 38 minecraft:seagrass
execute if score #zs room matches 4 run setblock -15 200 37 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock -14 200 38 minecraft:seagrass
execute if score #zs room matches 4 run setblock -12 200 38 minecraft:seagrass
execute if score #zs room matches 4 run setblock -10 200 35 minecraft:seagrass
execute if score #zs room matches 4 run setblock -9 200 33 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock -9 200 34 minecraft:seagrass
execute if score #zs room matches 4 run setblock -8 200 35 minecraft:seagrass
execute if score #zs room matches 4 run setblock -7 200 33 minecraft:seagrass
execute if score #zs room matches 4 run setblock -7 200 36 minecraft:seagrass
execute if score #zs room matches 4 run setblock -6 200 34 minecraft:seagrass
execute if score #zs room matches 4 run setblock -6 200 35 minecraft:seagrass
execute if score #zs room matches 4 run setblock -4 200 33 minecraft:seagrass
execute if score #zs room matches 5 positioned -23 201 12 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 6 positioned -9 203 3 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned -7 201 19 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 8 positioned -36 201 18 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -30 201 18 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned -21 201 7 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -33 201 16 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned -5 201 3 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned -13 202 32 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -17 201 20 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -31 202 10 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -14 202 25 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 9 positioned -12 203 19 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned -29 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -21 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -36 201 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -2 201 22 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -13 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -35 201 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -31 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -2 201 37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -10 203 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -17 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -3 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -10 202 31 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -3 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -18 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -11 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -33 203 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -19 201 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -14 202 31 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -6 201 8 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -29 202 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -10 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -13 202 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -19 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -18 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -13 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -26 201 17 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -19 201 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -4 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -2 201 34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -6 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 run setblock -39 209 5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -39 209 6 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -39 209 7 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -38 209 3 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -38 209 6 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -38 209 7 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -38 209 8 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -37 209 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -37 209 5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -37 209 6 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -37 209 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -36 209 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -35 209 8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -2 209 26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -2 209 28 minecraft:birch_leaves[persistent=true] keep
return 10
