# 구역 건설 (normal7_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -2 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -2 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -20 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -20 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -12 200 -11 -10 200 -8 minecraft:gravel
execute if score #zs room matches 4 run fill -7 200 -16 -6 200 -15 minecraft:gravel
execute if score #zs room matches 4 run fill -9 200 -13 -7 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -20 201 -35 -20 201 -32 minecraft:calcite
execute if score #zs room matches 4 run fill -20 210 -34 -20 210 -32 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 -39 -20 210 -34 minecraft:calcite
execute if score #zs room matches 4 run fill -20 205 -31 -20 207 -26 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 209 -37 -1 210 -32 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 202 -25 -1 204 -25 minecraft:prismarine
execute if score #zs room matches 4 run fill -1 205 -27 -1 206 -25 minecraft:diorite
execute if score #zs room matches 4 run fill -18 209 -40 -17 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 205 -40 -19 205 -40 minecraft:calcite
execute if score #zs room matches 4 run fill -9 209 -40 -5 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -16 201 -40 -12 201 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -14 210 -40 -11 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 210 -40 -12 210 -40 minecraft:calcite
execute if score #zs room matches 4 run fill -20 208 -20 -20 208 -16 minecraft:prismarine
execute if score #zs room matches 4 run fill -20 209 -17 -20 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 207 -19 -20 209 -14 minecraft:prismarine
execute if score #zs room matches 4 run fill -1 209 -7 -1 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 207 -18 -1 210 -16 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -1 208 -9 -1 210 -6 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 209 6 -20 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 205 4 -20 207 8 minecraft:diorite
execute if score #zs room matches 4 run fill -20 209 3 -20 209 8 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 206 6 -20 209 8 minecraft:calcite
execute if score #zs room matches 4 run fill -20 209 7 -20 210 7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 207 12 -1 210 15 minecraft:prismarine
execute if score #zs room matches 4 run fill -1 203 11 -1 203 16 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -1 209 16 -1 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -9 210 19 -9 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -7 202 19 -4 204 19 minecraft:prismarine
execute if score #zs room matches 4 run fill -8 201 19 -4 204 19 minecraft:calcite
execute if score #zs room matches 4 run fill -20 209 19 -17 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -10 210 19 -7 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -39 -2 210 -21 minecraft:air
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -3 201 -36 -3 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -35 -2 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -32 -4 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -31 -6 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -30 -2 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -22 -3 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -21 -11 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -21 -3 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -20 -5 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -19 -19 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -19 -10 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -19 -6 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -19 -4 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -18 -12 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -18 -9 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -17 -12 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -16 -12 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -15 -19 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -15 -13 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -14 -15 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -13 -17 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -12 -16 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -9 -15 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -8 -16 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -6 -17 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -6 -5 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -5 -6 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -4 -15 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -4 -6 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -3 -16 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -2 -14 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -2 -8 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -1 -12 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 0 -13 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 0 -5 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 1 -6 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 4 -12 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 4 -7 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 5 -8 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 6 -9 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -34 -2 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill -2 202 -34 -2 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 -32 -3 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 -32 -3 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -31 -4 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 -31 -4 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -21 -5 201 -21 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 -21 -5 202 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -20 -6 201 -20 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 -20 -6 202 -20 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -19 -7 201 -19 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 -19 -7 202 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -17 -14 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -17 -14 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -16 -19 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -16 -19 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -16 -13 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -13 202 -16 -13 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -15 -15 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -15 -15 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -14 -16 201 -14 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -14 -16 202 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -13 -16 201 -13 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -13 -16 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -5 -15 201 -5 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -5 -15 202 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -4 -8 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 -4 -8 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -2 -9 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 -2 -9 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -1 -9 201 2 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 -1 -9 202 2 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 0 -12 201 3 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 0 -12 202 3 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 0 -8 201 2 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 0 -8 202 2 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 1 -7 201 3 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 1 -7 202 3 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 3 -10 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 3 -10 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 5 -9 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 5 -9 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -9 -2 205 -9 minecraft:calcite
execute if score #zs room matches 5 run fill -3 206 -9 -2 206 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -8 -2 205 -5 minecraft:diorite
execute if score #zs room matches 5 run fill -3 206 -8 -2 206 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -18 -7 206 -17 minecraft:calcite
execute if score #zs room matches 5 run fill -8 207 -18 -7 207 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -17 -9 206 -16 minecraft:calcite
execute if score #zs room matches 5 run fill -9 207 -17 -9 207 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -16 -8 206 -16 minecraft:calcite
execute if score #zs room matches 5 run fill -8 207 -16 -8 207 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -4 -16 206 -4 minecraft:calcite
execute if score #zs room matches 5 run fill -17 207 -4 -16 207 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -5 -16 206 -5 minecraft:diorite
execute if score #zs room matches 5 run fill -17 207 -5 -16 207 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 3 -8 207 4 minecraft:calcite
execute if score #zs room matches 5 run fill -9 208 3 -8 208 4 minecraft:podzol
execute if score #zs room matches 5 run fill -17 186 -40 -13 199 -34 minecraft:stone
execute if score #zs room matches 5 run fill -17 186 -32 -13 199 -20 minecraft:stone
execute if score #zs room matches 6 run fill -20 186 -28 -16 199 -24 minecraft:stone
execute if score #zs room matches 6 run fill -14 186 -28 -10 199 -24 minecraft:stone
execute if score #zs room matches 6 run fill -8 186 -28 -1 199 -24 minecraft:stone
execute if score #zs room matches 7 run fill -16 186 -39 -14 186 -35 minecraft:clay
execute if score #zs room matches 7 run fill -16 187 -39 -14 188 -35 minecraft:water
execute if score #zs room matches 7 run fill -16 189 -39 -14 201 -35 minecraft:air
execute if score #zs room matches 7 run fill -16 186 -31 -14 186 -21 minecraft:clay
execute if score #zs room matches 7 run fill -16 187 -31 -14 188 -21 minecraft:water
execute if score #zs room matches 7 run fill -16 189 -31 -14 201 -21 minecraft:air
execute if score #zs room matches 7 run fill -19 186 -27 -17 186 -25 minecraft:clay
execute if score #zs room matches 7 run fill -19 187 -27 -17 188 -25 minecraft:water
execute if score #zs room matches 7 run fill -19 189 -27 -17 201 -25 minecraft:air
execute if score #zs room matches 7 run fill -13 186 -27 -11 186 -25 minecraft:clay
execute if score #zs room matches 7 run fill -13 187 -27 -11 188 -25 minecraft:water
execute if score #zs room matches 8 run fill -13 189 -27 -11 201 -25 minecraft:air
execute if score #zs room matches 8 run fill -7 186 -27 -2 186 -25 minecraft:clay
execute if score #zs room matches 8 run fill -7 187 -27 -2 188 -25 minecraft:water
execute if score #zs room matches 8 run fill -7 189 -27 -2 201 -25 minecraft:air
execute if score #zs room matches 8 run fill -11 199 -39 -5 199 -36 minecraft:clay
execute if score #zs room matches 8 run fill -11 200 -39 -5 200 -36 minecraft:water
execute if score #zs room matches 8 run fill -4 199 -37 -4 199 -36 minecraft:clay
execute if score #zs room matches 8 run fill -4 200 -37 -4 200 -36 minecraft:water
execute if score #zs room matches 8 run fill -11 199 -35 -6 199 -35 minecraft:clay
execute if score #zs room matches 8 run fill -11 200 -35 -6 200 -35 minecraft:water
execute if score #zs room matches 8 run fill -19 199 -11 -15 199 -10 minecraft:clay
execute if score #zs room matches 8 run fill -19 200 -11 -15 200 -10 minecraft:water
execute if score #zs room matches 8 run fill -19 199 -9 -16 199 -9 minecraft:clay
execute if score #zs room matches 8 run fill -19 200 -9 -16 200 -9 minecraft:water
execute if score #zs room matches 8 run fill -12 199 8 -10 199 18 minecraft:clay
execute if score #zs room matches 8 run fill -12 200 8 -10 200 18 minecraft:water
execute if score #zs room matches 8 run fill -13 199 9 -13 199 18 minecraft:clay
execute if score #zs room matches 8 run fill -13 200 9 -13 200 18 minecraft:water
execute if score #zs room matches 8 run fill -9 199 10 -9 199 18 minecraft:clay
execute if score #zs room matches 8 run fill -9 200 10 -9 200 18 minecraft:water
execute if score #zs room matches 8 run fill -8 199 13 -8 199 18 minecraft:clay
execute if score #zs room matches 8 run fill -8 200 13 -8 200 18 minecraft:water
execute if score #zs room matches 8 run fill -14 199 15 -14 199 18 minecraft:clay
execute if score #zs room matches 8 run fill -14 200 15 -14 200 18 minecraft:water
execute if score #zs room matches 8 run fill -15 199 17 -15 199 18 minecraft:clay
execute if score #zs room matches 8 run fill -15 200 17 -15 200 18 minecraft:water
execute if score #zs room matches 8 run fill -4 200 -39 -4 200 -38 minecraft:sand
execute if score #zs room matches 8 run fill -5 200 -35 -4 200 -35 minecraft:sand
execute if score #zs room matches 8 run fill -11 200 -34 -5 200 -34 minecraft:sand
execute if score #zs room matches 8 run fill -19 200 -12 -19 200 -12 minecraft:sand
execute if score #zs room matches 8 run fill -19 200 -8 -17 200 -8 minecraft:sand
execute if score #zs room matches 8 run fill -13 200 8 -13 200 8 minecraft:sand
execute if score #zs room matches 8 run fill -8 200 11 -8 200 12 minecraft:sand
execute if score #zs room matches 8 run fill -7 200 12 -7 200 18 minecraft:sand
execute if score #zs room matches 8 run fill -16 200 18 -16 200 18 minecraft:sand
execute if score #zs room matches 8 run setblock -15 200 17 minecraft:seagrass
execute if score #zs room matches 8 run setblock -14 200 16 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 8 run setblock -13 200 9 minecraft:seagrass
execute if score #zs room matches 8 run setblock -13 200 16 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 8 run setblock -11 200 10 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 8 run setblock -11 200 15 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 8 run setblock -10 200 10 minecraft:seagrass
execute if score #zs room matches 8 run setblock -10 200 15 minecraft:seagrass
execute if score #zs room matches 8 run setblock -9 200 15 minecraft:seagrass
execute if score #zs room matches 8 run setblock -8 200 -37 minecraft:seagrass
execute if score #zs room matches 8 run setblock -8 200 -36 minecraft:seagrass
execute if score #zs room matches 8 run setblock -8 200 14 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 8 run setblock -8 200 18 minecraft:seagrass
execute if score #zs room matches 8 run setblock -5 200 -39 minecraft:seagrass
execute if score #zs room matches 8 run setblock -4 200 -36 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 8 positioned -9 201 -31 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned -13 203 -16 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned -4 201 -24 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 8 positioned -12 201 -19 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned -13 203 -3 run function rlk:room/prop/fo_bench
execute if score #zs room matches 8 positioned -6 201 -28 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 8 positioned -13 201 -24 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 8 positioned -17 203 -17 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 8 positioned -2 201 -18 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 8 positioned -19 201 -30 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned -15 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -10 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -2 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -7 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -3 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -18 203 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -9 203 -20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -17 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -11 203 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -8 202 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -7 202 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -3 201 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -4 201 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -15 203 -5 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -5 201 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -15 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -16 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -12 202 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -18 203 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -6 202 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -3 202 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -19 202 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -7 203 -20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -8 203 2 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -16 201 14 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -10 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 run setblock -17 208 -5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -17 208 -4 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -16 208 -5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -16 208 -4 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -9 208 -17 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -9 208 -16 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -8 208 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -8 208 -16 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -8 209 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -3 207 -9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -3 207 -8 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -3 207 -7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -3 207 -6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -3 207 -5 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -2 207 -9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -2 207 -8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -2 207 -7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -2 207 -6 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -2 207 -5 minecraft:short_grass keep
execute if score #zs room matches 9 positioned -5 201 -13 run function rlk:room/prop/fo_tree
return 9
