# 구역 건설 (normal3_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 15 200 -33 18 200 -30 minecraft:gravel
execute if score #zs room matches 4 run fill -18 200 -8 -16 200 -7 minecraft:calcite
execute if score #zs room matches 4 run fill -11 200 -19 -7 200 -17 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -14 200 -10 -13 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -1 200 -5 1 200 -4 minecraft:gravel
execute if score #zs room matches 4 run fill -20 210 -12 -20 210 -8 minecraft:calcite
execute if score #zs room matches 4 run fill -20 203 -15 -20 205 -11 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -20 208 -10 -20 210 -7 minecraft:prismarine
execute if score #zs room matches 4 run fill -20 207 -5 -20 207 -2 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 207 -17 -20 210 -12 minecraft:prismarine
execute if score #zs room matches 4 run fill -6 209 -20 -1 209 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -5 201 -20 -4 201 -20 minecraft:diorite
execute if score #zs room matches 4 run fill -14 207 -20 -9 209 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -7 207 -20 -2 209 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -5 209 -1 -4 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 210 -1 -12 210 -1 minecraft:calcite
execute if score #zs room matches 4 run fill -6 210 -1 -1 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -12 210 -1 -10 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 -28 0 210 -28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 204 -31 0 206 -28 minecraft:diorite
execute if score #zs room matches 4 run fill 0 204 -32 0 206 -28 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 202 -31 19 203 -31 minecraft:diorite
execute if score #zs room matches 4 run fill 19 210 -30 19 210 -25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 -37 19 210 -33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 205 -39 19 207 -34 minecraft:calcite
execute if score #zs room matches 4 run fill 11 205 -40 14 208 -40 minecraft:prismarine
execute if score #zs room matches 4 run fill 12 209 -40 12 210 -40 minecraft:prismarine
execute if score #zs room matches 4 run fill 18 201 -40 18 202 -40 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 16 209 -40 18 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 11 204 -40 16 207 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 209 -6 19 210 -3 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 210 -13 19 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 207 -15 19 210 -13 minecraft:calcite
execute if score #zs room matches 4 run fill 19 209 -17 19 210 -16 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 209 -6 19 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 203 -1 13 206 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 0 203 -1 3 205 -1 minecraft:diorite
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
execute if score #zs room matches 4 run fill 10 201 -36 11 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -35 12 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -34 4 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -34 13 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -33 3 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -33 9 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -33 13 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -32 2 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -32 14 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -31 12 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -30 3 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -30 11 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -28 4 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -27 5 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -26 10 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -25 9 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -23 11 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -22 6 201 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -22 13 201 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -21 4 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -21 7 201 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -21 11 201 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -21 14 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -20 5 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -20 13 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -19 3 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -19 15 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -15 13 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -14 5 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -5 2 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -3 3 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -2 1 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -35 10 201 -34 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -35 10 202 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -34 9 201 -34 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -34 9 202 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -34 11 201 -33 minecraft:dirt
execute if score #zs room matches 4 run fill 11 202 -34 11 202 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -33 5 201 -33 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 -33 5 202 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -33 12 201 -32 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 -33 12 202 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -31 11 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill 11 202 -31 11 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -30 4 201 -29 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 -30 4 202 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -30 10 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -30 10 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -29 5 201 -28 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -29 5 202 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -28 6 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill 6 202 -28 6 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -27 9 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 -27 9 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -21 10 201 -19 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -21 10 202 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -20 7 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 6 202 -20 7 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -20 12 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 11 202 -20 12 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -18 5 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -18 5 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -18 10 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -18 10 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -18 13 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 13 202 -18 13 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -16 9 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -16 9 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -39 8 202 -35 minecraft:calcite
execute if score #zs room matches 4 run fill 6 203 -39 8 203 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -38 5 202 -37 minecraft:calcite
execute if score #zs room matches 4 run fill 4 203 -38 5 203 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -36 9 202 -35 minecraft:calcite
execute if score #zs room matches 4 run fill 9 203 -36 9 203 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -33 6 202 -33 minecraft:calcite
execute if score #zs room matches 4 run fill 6 203 -33 6 203 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -32 8 202 -32 minecraft:calcite
execute if score #zs room matches 4 run fill 7 203 -32 8 203 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -39 5 202 -39 minecraft:diorite
execute if score #zs room matches 4 run fill 4 203 -39 5 203 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -39 9 202 -37 minecraft:diorite
execute if score #zs room matches 4 run fill 9 203 -39 9 203 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -36 5 202 -35 minecraft:diorite
execute if score #zs room matches 4 run fill 4 203 -36 5 203 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -33 10 202 -33 minecraft:diorite
execute if score #zs room matches 4 run fill 10 203 -33 10 203 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -32 9 202 -32 minecraft:diorite
execute if score #zs room matches 4 run fill 9 203 -32 9 203 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -32 6 202 -30 minecraft:dirt
execute if score #zs room matches 4 run fill 5 203 -32 6 203 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -32 11 202 -32 minecraft:dirt
execute if score #zs room matches 4 run fill 10 203 -32 11 203 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -31 10 202 -31 minecraft:dirt
execute if score #zs room matches 4 run fill 7 203 -31 10 203 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -30 9 202 -28 minecraft:dirt
execute if score #zs room matches 4 run fill 7 203 -30 9 203 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -29 6 202 -29 minecraft:dirt
execute if score #zs room matches 4 run fill 6 203 -29 6 203 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -7 18 205 -5 minecraft:calcite
execute if score #zs room matches 4 run fill 18 206 -7 18 206 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -32 4 207 -31 minecraft:calcite
execute if score #zs room matches 4 run fill 3 208 -32 4 208 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -18 8 207 -17 minecraft:calcite
execute if score #zs room matches 4 run fill 8 208 -18 8 208 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -18 9 207 -17 minecraft:diorite
execute if score #zs room matches 4 run fill 9 208 -18 9 208 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -20 186 -17 -9 199 -12 minecraft:stone
execute if score #zs room matches 4 run fill -7 186 -17 0 199 -12 minecraft:stone
execute if score #zs room matches 4 run fill -20 186 -9 -11 199 -4 minecraft:stone
execute if score #zs room matches 4 run fill -9 186 -9 0 199 -4 minecraft:stone
execute if score #zs room matches 4 run fill -19 186 -16 -10 186 -13 minecraft:clay
execute if score #zs room matches 4 run fill -19 187 -16 -10 188 -13 minecraft:water
execute if score #zs room matches 4 run fill -19 189 -16 -10 201 -13 minecraft:air
execute if score #zs room matches 4 run fill -6 186 -16 -1 186 -13 minecraft:clay
execute if score #zs room matches 4 run fill -6 187 -16 -1 188 -13 minecraft:water
execute if score #zs room matches 4 run fill -6 189 -16 -1 201 -13 minecraft:air
execute if score #zs room matches 4 run fill -19 186 -8 -12 186 -5 minecraft:clay
execute if score #zs room matches 4 run fill -19 187 -8 -12 188 -5 minecraft:water
execute if score #zs room matches 4 run fill -19 189 -8 -12 201 -5 minecraft:air
execute if score #zs room matches 4 run fill -8 186 -8 -1 186 -5 minecraft:clay
execute if score #zs room matches 4 run fill -8 187 -8 -1 188 -5 minecraft:water
execute if score #zs room matches 4 run fill -8 189 -8 -1 201 -5 minecraft:air
execute if score #zs room matches 4 run fill 1 199 -39 3 199 -35 minecraft:clay
execute if score #zs room matches 4 run fill 1 200 -39 3 200 -35 minecraft:water
execute if score #zs room matches 4 run fill 13 199 -39 15 199 -36 minecraft:clay
execute if score #zs room matches 4 run fill 13 200 -39 15 200 -36 minecraft:water
execute if score #zs room matches 4 run fill 14 199 -35 16 199 -33 minecraft:clay
execute if score #zs room matches 4 run fill 14 200 -35 16 200 -33 minecraft:water
execute if score #zs room matches 4 run fill 1 199 -34 2 199 -34 minecraft:clay
execute if score #zs room matches 4 run fill 1 200 -34 2 200 -34 minecraft:water
execute if score #zs room matches 4 run fill 2 199 -15 2 199 -8 minecraft:clay
execute if score #zs room matches 4 run fill 2 200 -15 2 200 -8 minecraft:water
execute if score #zs room matches 4 run fill 3 199 -14 3 199 -8 minecraft:clay
execute if score #zs room matches 4 run fill 3 200 -14 3 200 -8 minecraft:water
execute if score #zs room matches 4 run fill 4 199 -12 4 199 -9 minecraft:clay
execute if score #zs room matches 4 run fill 4 200 -12 4 200 -9 minecraft:water
execute if score #zs room matches 4 run fill 1 200 -33 1 200 -33 minecraft:sand
execute if score #zs room matches 4 run fill 2 200 -16 2 200 -16 minecraft:sand
execute if score #zs room matches 4 run fill 5 200 -11 5 200 -8 minecraft:sand
execute if score #zs room matches 4 run fill 4 200 -8 4 200 -7 minecraft:sand
execute if score #zs room matches 4 run fill 2 200 -7 3 200 -7 minecraft:sand
execute if score #zs room matches 4 run setblock 1 200 -36 minecraft:seagrass
execute if score #zs room matches 4 run setblock 2 200 -38 minecraft:seagrass
execute if score #zs room matches 4 run setblock 2 200 -35 minecraft:seagrass
execute if score #zs room matches 4 run setblock 2 200 -13 minecraft:seagrass
execute if score #zs room matches 4 run setblock 3 200 -35 minecraft:seagrass
execute if score #zs room matches 4 run setblock 3 200 -10 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 4 200 -10 minecraft:seagrass
execute if score #zs room matches 4 run setblock 14 200 -37 minecraft:seagrass
execute if score #zs room matches 4 run setblock 15 200 -39 minecraft:seagrass
execute if score #zs room matches 4 run setblock 16 200 -35 minecraft:seagrass
execute if score #zs room matches 5 positioned 17 201 -19 run function rlk:room/prop/fo_crates
execute if score #zs room matches 6 positioned 18 201 -15 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 7 positioned 6 204 -39 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 8 positioned 6 204 -33 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 9 204 -32 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 10 positioned -11 201 -10 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 4 201 -23 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned 14 201 -26 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 1 201 -26 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 10 positioned 15 201 -29 run function rlk:room/prop/fo_rock
execute if score #zs room matches 10 positioned 18 201 -39 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 15 202 -16 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 5 203 -34 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 6 204 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 17 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 14 202 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -5 202 -2 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 17 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 12 201 -3 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -3 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 14 201 -26 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 16 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -19 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 16 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 10 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -7 201 -10 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 7 204 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 2 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 14 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 12 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -14 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 4 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 8 204 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 13 202 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 17 201 -23 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 15 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -16 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 3 202 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 18 201 -34 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 11 201 -38 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 run setblock 4 209 -32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 9 209 -18 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 9 209 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 18 207 -7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 18 207 -5 minecraft:birch_leaves[persistent=true] keep
return 11
