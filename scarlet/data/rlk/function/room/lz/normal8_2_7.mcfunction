# 구역 건설 (normal8_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -20 18 208 -1 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -20 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 4 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 2 200 -17 5 200 -14 minecraft:calcite
execute if score #zs room matches 4 run fill 8 200 9 12 200 11 minecraft:gravel
execute if score #zs room matches 4 run fill 13 200 -31 16 200 -30 minecraft:calcite
execute if score #zs room matches 4 run fill 3 200 -23 4 200 -21 minecraft:gravel
execute if score #zs room matches 4 run fill 1 200 -18 3 200 -16 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 -30 0 210 -25 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 204 -28 0 206 -24 minecraft:calcite
execute if score #zs room matches 4 run fill 0 208 -30 0 210 -30 minecraft:calcite
execute if score #zs room matches 4 run fill 0 202 -38 0 204 -37 minecraft:calcite
execute if score #zs room matches 4 run fill 0 210 -28 0 210 -28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 -30 19 210 -29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -26 19 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 204 -28 19 206 -26 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 207 -28 19 209 -26 minecraft:calcite
execute if score #zs room matches 4 run fill 4 209 -40 6 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 210 -40 13 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 8 203 -40 12 205 -40 minecraft:diorite
execute if score #zs room matches 4 run fill 4 210 -40 8 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 1 210 -40 2 210 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 209 -3 0 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -19 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 207 -8 0 208 -6 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 207 -5 19 208 -2 minecraft:calcite
execute if score #zs room matches 4 run fill 19 201 -9 19 201 -4 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 19 203 -8 19 203 -3 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 210 -17 19 210 -14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 202 4 0 205 8 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 209 11 0 210 16 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 203 18 0 206 19 minecraft:calcite
execute if score #zs room matches 4 run fill 0 201 13 0 202 15 minecraft:diorite
execute if score #zs room matches 4 run fill 0 210 1 0 210 1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 208 5 0 210 10 minecraft:diorite
execute if score #zs room matches 4 run fill 19 210 7 19 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 207 15 19 208 15 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 203 2 19 205 5 minecraft:diorite
execute if score #zs room matches 4 run fill 12 210 19 16 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 3 203 19 4 205 19 minecraft:diorite
execute if score #zs room matches 4 run fill 6 202 19 8 204 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill 1 201 -39 1 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -39 7 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -37 10 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -36 2 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -36 6 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -36 11 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -35 4 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -35 11 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -33 3 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -30 10 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -13 18 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -11 15 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -11 18 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -5 14 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -4 9 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -3 18 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -2 17 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -1 9 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 0 12 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 0 16 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 1 10 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 1 17 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 3 17 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 4 16 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 5 10 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 5 15 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 6 11 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 7 11 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -39 6 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 -39 6 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -36 5 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 -36 5 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -36 9 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 -36 9 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -35 5 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -35 5 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -35 10 201 -35 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -35 10 202 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -34 10 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -34 10 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -33 4 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 -33 4 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -31 9 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill 6 202 -31 9 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -11 17 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -11 17 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -10 18 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill 18 202 -10 18 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -5 15 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -5 15 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -4 14 201 -1 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -4 14 202 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 0 13 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill 13 202 0 13 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 1 12 201 1 minecraft:dirt
execute if score #zs room matches 4 run fill 11 202 1 12 202 1 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 1 15 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 1 15 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 2 12 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 2 12 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 3 16 201 3 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 3 16 202 3 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 4 11 201 5 minecraft:dirt
execute if score #zs room matches 4 run fill 11 202 4 11 202 5 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -34 9 202 -32 minecraft:dirt
execute if score #zs room matches 4 run fill 8 203 -34 9 203 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -33 7 202 -32 minecraft:dirt
execute if score #zs room matches 4 run fill 6 203 -33 7 203 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -35 7 207 -34 minecraft:calcite
execute if score #zs room matches 4 run fill 6 208 -35 7 208 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -17 8 207 -16 minecraft:calcite
execute if score #zs room matches 4 run fill 8 208 -17 8 208 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 2 11 207 3 minecraft:calcite
execute if score #zs room matches 4 run fill 10 208 2 11 208 3 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 3 9 207 4 minecraft:calcite
execute if score #zs room matches 4 run fill 9 208 3 9 208 4 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 4 10 207 4 minecraft:calcite
execute if score #zs room matches 4 run fill 10 208 4 10 208 4 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 18 11 207 18 minecraft:calcite
execute if score #zs room matches 4 run fill 10 208 18 11 208 18 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -17 9 207 -16 minecraft:diorite
execute if score #zs room matches 4 run fill 9 208 -17 9 208 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 18 14 207 18 minecraft:diorite
execute if score #zs room matches 4 run fill 12 208 18 14 208 18 minecraft:podzol
execute if score #zs room matches 4 run fill 0 186 -28 6 199 -22 minecraft:stone
execute if score #zs room matches 4 run fill 8 186 -28 12 199 -22 minecraft:stone
execute if score #zs room matches 4 run fill 14 186 -28 19 199 -22 minecraft:stone
execute if score #zs room matches 4 run fill 5 186 -27 9 199 -23 minecraft:stone
execute if score #zs room matches 4 run fill 1 186 -27 5 186 -23 minecraft:clay
execute if score #zs room matches 4 run fill 1 187 -27 5 188 -23 minecraft:water
execute if score #zs room matches 4 run fill 1 189 -27 5 201 -23 minecraft:air
execute if score #zs room matches 4 run fill 9 186 -27 11 186 -23 minecraft:clay
execute if score #zs room matches 4 run fill 9 187 -27 11 188 -23 minecraft:water
execute if score #zs room matches 4 run fill 9 189 -27 11 201 -23 minecraft:air
execute if score #zs room matches 4 run fill 15 186 -27 18 186 -23 minecraft:clay
execute if score #zs room matches 4 run fill 15 187 -27 18 188 -23 minecraft:water
execute if score #zs room matches 4 run fill 15 189 -27 18 201 -23 minecraft:air
execute if score #zs room matches 4 run fill 6 186 -26 8 186 -24 minecraft:clay
execute if score #zs room matches 4 run fill 6 187 -26 8 188 -24 minecraft:water
execute if score #zs room matches 4 run fill 6 189 -26 8 201 -24 minecraft:air
execute if score #zs room matches 4 run fill 12 199 -35 13 199 -31 minecraft:clay
execute if score #zs room matches 4 run fill 12 200 -35 13 200 -31 minecraft:water
execute if score #zs room matches 4 run fill 1 199 -34 2 199 -30 minecraft:clay
execute if score #zs room matches 4 run fill 1 200 -34 2 200 -30 minecraft:water
execute if score #zs room matches 4 run fill 14 199 -34 14 199 -32 minecraft:clay
execute if score #zs room matches 4 run fill 14 200 -34 14 200 -32 minecraft:water
execute if score #zs room matches 4 run fill 13 199 -19 15 199 -15 minecraft:clay
execute if score #zs room matches 4 run fill 13 200 -19 15 200 -15 minecraft:water
execute if score #zs room matches 4 run fill 12 199 -18 12 199 -16 minecraft:clay
execute if score #zs room matches 4 run fill 12 200 -18 12 200 -16 minecraft:water
execute if score #zs room matches 4 run fill 16 199 -18 16 199 -16 minecraft:clay
execute if score #zs room matches 4 run fill 16 200 -18 16 200 -16 minecraft:water
execute if score #zs room matches 4 run fill 6 199 -5 7 199 -1 minecraft:clay
execute if score #zs room matches 4 run fill 6 200 -5 7 200 -1 minecraft:water
execute if score #zs room matches 4 run fill 3 199 -4 5 199 -1 minecraft:clay
execute if score #zs room matches 4 run fill 3 200 -4 5 200 -1 minecraft:water
execute if score #zs room matches 4 run fill 18 199 3 18 199 15 minecraft:clay
execute if score #zs room matches 4 run fill 18 200 3 18 200 15 minecraft:water
execute if score #zs room matches 4 run fill 12 199 6 17 199 14 minecraft:clay
execute if score #zs room matches 4 run fill 12 200 6 17 200 14 minecraft:water
execute if score #zs room matches 4 run fill 13 199 15 17 199 15 minecraft:clay
execute if score #zs room matches 4 run fill 13 200 15 17 200 15 minecraft:water
execute if score #zs room matches 4 run fill 12 200 -36 13 200 -36 minecraft:sand
execute if score #zs room matches 4 run fill 1 200 -35 1 200 -35 minecraft:sand
execute if score #zs room matches 4 run fill 15 200 -34 15 200 -34 minecraft:sand
execute if score #zs room matches 4 run fill 15 200 -32 15 200 -32 minecraft:sand
execute if score #zs room matches 4 run fill 14 200 -31 14 200 -30 minecraft:sand
execute if score #zs room matches 4 run fill 12 200 -20 12 200 -19 minecraft:sand
execute if score #zs room matches 4 run fill 14 200 -20 14 200 -20 minecraft:sand
execute if score #zs room matches 4 run fill 11 200 -18 11 200 -17 minecraft:sand
execute if score #zs room matches 4 run fill 11 200 -15 12 200 -15 minecraft:sand
execute if score #zs room matches 4 run fill 15 200 -14 15 200 -14 minecraft:sand
execute if score #zs room matches 4 run fill 8 200 -5 8 200 -5 minecraft:sand
execute if score #zs room matches 4 run fill 2 200 -4 2 200 0 minecraft:sand
execute if score #zs room matches 4 run fill 8 200 -1 8 200 0 minecraft:sand
execute if score #zs room matches 4 run fill 3 200 0 7 200 0 minecraft:sand
execute if score #zs room matches 4 run fill 18 200 2 18 200 2 minecraft:sand
execute if score #zs room matches 4 run fill 11 200 8 11 200 15 minecraft:sand
execute if score #zs room matches 4 run fill 12 200 15 12 200 16 minecraft:sand
execute if score #zs room matches 4 run fill 13 200 16 18 200 16 minecraft:sand
execute if score #zs room matches 4 run setblock 1 200 -34 minecraft:seagrass
execute if score #zs room matches 4 run setblock 3 200 -1 minecraft:seagrass
execute if score #zs room matches 4 run setblock 4 200 -1 minecraft:seagrass
execute if score #zs room matches 4 run setblock 6 200 -5 minecraft:seagrass
execute if score #zs room matches 4 run setblock 7 200 -1 minecraft:seagrass
execute if score #zs room matches 4 run setblock 12 200 -34 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 12 200 -31 minecraft:seagrass
execute if score #zs room matches 4 run setblock 12 200 11 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 13 200 -17 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 13 200 13 minecraft:seagrass
execute if score #zs room matches 4 run setblock 13 200 15 minecraft:seagrass
execute if score #zs room matches 4 run setblock 14 200 -32 minecraft:seagrass
execute if score #zs room matches 4 run setblock 14 200 -16 minecraft:seagrass
execute if score #zs room matches 4 run setblock 14 200 6 minecraft:seagrass
execute if score #zs room matches 4 run setblock 15 200 6 minecraft:seagrass
execute if score #zs room matches 4 run setblock 15 200 8 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 15 200 15 minecraft:seagrass
execute if score #zs room matches 4 run setblock 16 200 -18 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 16 200 -16 minecraft:seagrass
execute if score #zs room matches 4 run setblock 17 200 10 minecraft:seagrass
execute if score #zs room matches 4 run setblock 17 200 12 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 18 200 4 minecraft:seagrass
execute if score #zs room matches 5 positioned 15 203 -4 run function rlk:room/prop/fo_rock
execute if score #zs room matches 6 positioned 14 202 0 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 10 201 -28 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 8 positioned 18 201 0 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 8 positioned 14 203 3 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 8 positioned 9 201 -39 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 8 positioned 18 203 -9 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned 18 203 -5 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 8 positioned 4 201 18 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned 3 201 -22 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 8 positioned 16 202 -13 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned 15 202 -10 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 8 positioned 7 201 15 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 8 positioned 3 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 8 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 10 201 -26 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 12 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 12 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 9 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 6 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 6 203 -39 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 8 201 -28 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 7 201 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 17 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 14 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 10 203 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 13 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 10 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 2 201 -22 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 9 202 1 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 16 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 11 202 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 3 202 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 15 203 3 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned 10 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned 12 203 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 8 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 run setblock 7 209 -35 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 8 209 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 8 209 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 9 209 -16 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 10 209 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 10 209 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 11 209 3 minecraft:short_grass keep
execute if score #zs room matches 9 positioned 4 201 -20 run function rlk:room/prop/fo_tree_b
return 9
