# 구역 건설 (normal26_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -40 -1 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -16 200 -33 -12 200 -32 minecraft:calcite
execute if score #zs room matches 4 run fill -11 200 -28 -7 200 -25 minecraft:moss_block
execute if score #zs room matches 4 run fill -5 200 -28 -3 200 -27 minecraft:gravel
execute if score #zs room matches 4 run fill -20 204 -57 -20 204 -56 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 209 -46 -20 210 -42 minecraft:prismarine
execute if score #zs room matches 4 run fill -20 209 -44 -20 209 -42 minecraft:calcite
execute if score #zs room matches 4 run fill -20 210 -52 -20 210 -52 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 208 -48 -20 208 -44 minecraft:calcite
execute if score #zs room matches 4 run fill -1 206 -42 -1 207 -42 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 204 -47 -1 206 -46 minecraft:calcite
execute if score #zs room matches 4 run fill -1 210 -60 -1 210 -59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 209 -45 -1 210 -44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -16 209 -60 -16 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 208 -60 -13 210 -60 minecraft:prismarine
execute if score #zs room matches 4 run fill -11 210 -60 -6 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -6 205 -60 -3 206 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -18 209 -60 -14 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -35 -20 210 -31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 -35 -20 210 -35 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 -27 -20 210 -23 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -5 205 -21 -4 208 -21 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -18 203 -21 -13 203 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -12 207 -21 -12 208 -21 minecraft:calcite
execute if score #zs room matches 4 run fill -7 209 -21 -4 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -5 205 -21 -3 206 -21 minecraft:calcite
execute if score #zs room matches 4 run fill -6 209 -21 -4 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -26 19 210 -25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 203 -24 19 206 -23 minecraft:calcite
execute if score #zs room matches 4 run fill 19 207 -34 19 207 -31 minecraft:calcite
execute if score #zs room matches 4 run fill 10 209 -40 11 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 5 209 -40 6 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 208 -40 16 210 -40 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 5 203 -21 9 206 -21 minecraft:diorite
execute if score #zs room matches 4 run fill 16 205 -21 19 206 -21 minecraft:diorite
execute if score #zs room matches 4 run fill 12 209 -21 14 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 -21 4 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 11 207 -21 14 210 -21 minecraft:prismarine
execute if score #zs room matches 4 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -17 201 -59 -11 201 -59 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -58 -16 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -58 -10 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -57 -18 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -57 -9 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -56 -19 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -56 -8 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -54 -8 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -51 -19 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -51 -9 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -49 -18 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -49 -10 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -48 -16 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -48 -11 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -47 -13 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -45 -18 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -45 -12 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -44 -19 201 -40 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -44 -11 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -43 -9 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -42 -8 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -41 -14 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -41 -7 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 -41 -2 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -40 -15 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -40 -7 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -40 -4 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -40 -1 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -38 -6 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -38 5 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -37 -14 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -37 -8 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -37 7 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -36 -9 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -36 6 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -35 -10 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -35 -4 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -31 2 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -31 5 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -30 1 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -30 5 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -29 2 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -29 4 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -28 3 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -58 -13 201 -57 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 -58 -13 202 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -57 -16 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -57 -16 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -57 -11 201 -56 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -57 -11 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -56 -18 201 -50 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 -56 -18 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -56 -10 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -56 -10 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -55 -17 201 -55 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -55 -17 202 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -55 -11 201 -55 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 -55 -11 202 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -54 -19 201 -52 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -54 -19 202 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -54 -9 201 -52 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 -54 -9 202 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -51 -17 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -51 -17 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -50 -16 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 -50 -16 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -50 -10 201 -50 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -50 -10 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -49 -11 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -49 -11 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -48 -13 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -48 -13 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -42 -10 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -42 -10 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -41 -13 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 -41 -13 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -41 -9 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 -41 -9 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -40 -14 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 -40 -14 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -40 -8 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 -40 -8 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -37 -10 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 -37 -10 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -56 -13 202 -50 minecraft:dirt
execute if score #zs room matches 5 run fill -15 203 -56 -13 203 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -55 -16 202 -51 minecraft:dirt
execute if score #zs room matches 5 run fill -16 203 -55 -16 203 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -55 -12 202 -52 minecraft:dirt
execute if score #zs room matches 5 run fill -12 203 -55 -12 203 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -54 -17 202 -52 minecraft:dirt
execute if score #zs room matches 5 run fill -17 203 -54 -17 203 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -54 -11 202 -53 minecraft:dirt
execute if score #zs room matches 5 run fill -11 203 -54 -11 203 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -31 3 206 -29 minecraft:calcite
execute if score #zs room matches 5 run fill 3 207 -31 3 207 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -30 2 206 -30 minecraft:calcite
execute if score #zs room matches 5 run fill 2 207 -30 2 207 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -30 4 206 -30 minecraft:calcite
execute if score #zs room matches 5 run fill 4 207 -30 4 207 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -52 -10 207 -51 minecraft:calcite
execute if score #zs room matches 5 run fill -11 208 -52 -10 208 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -51 -12 207 -50 minecraft:calcite
execute if score #zs room matches 5 run fill -12 208 -51 -12 208 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -50 -11 207 -50 minecraft:calcite
execute if score #zs room matches 5 run fill -11 208 -50 -11 208 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -39 2 207 -39 minecraft:calcite
execute if score #zs room matches 5 run fill 0 208 -39 2 208 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -37 -13 207 -37 minecraft:calcite
execute if score #zs room matches 5 run fill -13 208 -37 -13 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -37 -4 207 -36 minecraft:calcite
execute if score #zs room matches 5 run fill -5 208 -37 -4 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -36 -12 207 -36 minecraft:calcite
execute if score #zs room matches 5 run fill -12 208 -36 -12 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -24 1 207 -23 minecraft:calcite
execute if score #zs room matches 5 run fill -2 208 -24 1 208 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -22 -1 207 -22 minecraft:calcite
execute if score #zs room matches 5 run fill -2 208 -22 -1 208 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -39 3 207 -39 minecraft:diorite
execute if score #zs room matches 5 run fill 3 208 -39 3 208 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -37 -12 207 -37 minecraft:diorite
execute if score #zs room matches 5 run fill -12 208 -37 -12 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -36 -13 207 -36 minecraft:diorite
execute if score #zs room matches 5 run fill -13 208 -36 -13 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -22 1 207 -22 minecraft:diorite
execute if score #zs room matches 5 run fill 0 208 -22 1 208 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -3 199 -46 -2 199 -45 minecraft:clay
execute if score #zs room matches 5 run fill -3 200 -46 -2 200 -45 minecraft:water
execute if score #zs room matches 5 run fill -9 199 -45 -9 199 -44 minecraft:clay
execute if score #zs room matches 5 run fill -9 200 -45 -9 200 -44 minecraft:water
execute if score #zs room matches 5 run fill -4 199 -45 -4 199 -44 minecraft:clay
execute if score #zs room matches 5 run fill -4 200 -45 -4 200 -44 minecraft:water
execute if score #zs room matches 5 run fill -8 199 -44 -5 199 -43 minecraft:clay
execute if score #zs room matches 5 run fill -8 200 -44 -5 200 -43 minecraft:water
execute if score #zs room matches 5 run fill -5 199 -31 -4 199 -29 minecraft:clay
execute if score #zs room matches 5 run fill -5 200 -31 -4 200 -29 minecraft:water
execute if score #zs room matches 5 run fill -3 199 -30 -1 199 -29 minecraft:clay
execute if score #zs room matches 5 run fill -3 200 -30 -1 200 -29 minecraft:water
execute if score #zs room matches 5 run fill 7 199 -30 7 199 -27 minecraft:clay
execute if score #zs room matches 5 run fill 7 200 -30 7 200 -27 minecraft:water
execute if score #zs room matches 5 run fill 6 199 -28 6 199 -27 minecraft:clay
execute if score #zs room matches 5 run fill 6 200 -28 6 200 -27 minecraft:water
execute if score #zs room matches 5 run fill 7 200 -31 7 200 -31 minecraft:sand
execute if score #zs room matches 5 run fill 0 200 -29 0 200 -28 minecraft:sand
execute if score #zs room matches 5 run fill -5 200 -28 -1 200 -28 minecraft:sand
execute if score #zs room matches 5 run fill 5 200 -26 6 200 -26 minecraft:sand
execute if score #zs room matches 5 run setblock -9 200 -45 minecraft:seagrass
execute if score #zs room matches 5 run setblock -6 200 -43 minecraft:seagrass
execute if score #zs room matches 5 run setblock -3 200 -46 minecraft:seagrass
execute if score #zs room matches 5 run setblock -3 200 -30 minecraft:seagrass
execute if score #zs room matches 5 run setblock -1 200 -30 minecraft:seagrass
execute if score #zs room matches 5 run setblock -1 200 -29 minecraft:seagrass
execute if score #zs room matches 5 run setblock 7 200 -30 minecraft:seagrass
execute if score #zs room matches 5 run setblock 7 200 -28 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 positioned -8 201 -47 run function rlk:room/prop/fo_crates
execute if score #zs room matches 5 positioned -17 204 -52 run function rlk:room/prop/fo_crates
execute if score #zs room matches 5 positioned -16 202 -46 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 5 positioned -13 204 -55 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned -12 202 -43 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned -3 201 -57 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned -9 202 -35 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 5 positioned -6 201 -39 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 5 positioned -17 202 -41 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 5 positioned -7 201 -54 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 5 positioned -4 201 -48 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 5 positioned -12 201 -22 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 5 positioned -7 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -15 203 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -1 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -7 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -2 202 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -14 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -3 202 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -10 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 9 201 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -11 201 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 3 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -19 202 -42 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned -3 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 15 201 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -16 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -16 201 -33 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned -8 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 10 201 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 7 201 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 17 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -12 203 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 4 202 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -14 204 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 run setblock -13 209 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -13 209 -36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -12 209 -51 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -12 209 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -11 209 -51 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -10 209 -52 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -10 209 -51 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -5 209 -36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -4 209 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -4 209 -36 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -2 209 -24 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -2 209 -22 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -1 209 -24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -1 209 -23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 0 209 -24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 1 209 -23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 1 209 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 2 209 -39 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 2 208 -30 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 3 208 -31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 3 208 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 4 208 -30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned -6 201 -24 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 6 positioned -6 201 -22 run function rlk:room/prop/fo_flower
return 6
