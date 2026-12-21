# 구역 건설 (normal0_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -1 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -1 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 0 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 9 200 -6 13 200 -4 minecraft:gravel
execute if score #zs room matches 4 run fill 11 200 -25 13 200 -22 minecraft:calcite
execute if score #zs room matches 4 run fill -16 200 -34 -15 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -15 200 -39 -11 200 -36 minecraft:gravel
execute if score #zs room matches 4 run fill -3 200 -29 -2 200 -28 minecraft:gravel
execute if score #zs room matches 4 run fill 11 200 -29 13 200 -26 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 7 200 -27 11 200 -24 minecraft:gravel
execute if score #zs room matches 4 run fill -20 210 -39 -20 210 -35 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 203 -27 -20 203 -24 minecraft:diorite
execute if score #zs room matches 4 run fill -20 210 -33 -20 210 -30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 201 -35 -20 201 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 205 -33 -20 208 -30 minecraft:prismarine
execute if score #zs room matches 4 run fill -20 209 -23 -20 209 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -14 203 -40 -14 203 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -14 210 -40 -10 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -16 209 -40 -16 209 -40 minecraft:prismarine
execute if score #zs room matches 4 run fill -15 210 -40 -10 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -11 209 -40 -8 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -15 210 -40 -11 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 207 -21 -19 207 -21 minecraft:diorite
execute if score #zs room matches 4 run fill -20 210 -21 -15 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -12 203 -21 -8 205 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -12 203 -21 -7 205 -21 minecraft:calcite
execute if score #zs room matches 4 run fill -6 203 -21 -3 205 -21 minecraft:diorite
execute if score #zs room matches 4 run fill -11 210 -21 -9 210 -21 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 209 -32 19 210 -29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 207 -36 19 210 -31 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 204 -23 19 206 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 19 209 -32 19 210 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -38 19 210 -34 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 202 -40 14 204 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 1 209 -40 3 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 5 210 -40 5 210 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 6 210 -40 9 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 16 208 -40 16 210 -40 minecraft:diorite
execute if score #zs room matches 4 run fill 0 208 -12 0 210 -7 minecraft:calcite
execute if score #zs room matches 4 run fill 0 209 -7 0 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 207 -20 0 207 -16 minecraft:calcite
execute if score #zs room matches 4 run fill 0 209 -13 0 210 -9 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 208 -15 0 208 -10 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 209 -10 19 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 203 -17 19 205 -15 minecraft:calcite
execute if score #zs room matches 4 run fill 19 210 -17 19 210 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 207 -16 19 207 -11 minecraft:diorite
execute if score #zs room matches 4 run fill 19 204 -18 19 206 -15 minecraft:diorite
execute if score #zs room matches 4 run fill 19 206 -6 19 206 -6 minecraft:moss_block
execute if score #zs room matches 4 run fill 6 209 -1 11 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 5 209 -1 9 210 -1 minecraft:diorite
execute if score #zs room matches 4 run fill 15 210 -1 19 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 11 210 -1 15 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 11 203 -1 14 206 -1 minecraft:diorite
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 7 201 -39 8 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -39 13 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -38 7 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -38 13 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -35 12 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -33 -12 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -32 -11 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -31 -13 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -31 -10 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -25 -12 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -24 -19 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -23 -18 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -10 12 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -9 2 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -9 12 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -7 1 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -7 11 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -6 3 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -39 11 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -39 11 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -38 8 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -38 8 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -38 12 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 -38 12 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -30 -12 201 -29 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -30 -12 202 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -28 -17 201 -25 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -28 -17 202 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -28 -12 201 -26 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 -28 -12 202 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -26 -15 201 -25 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -26 -15 202 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -25 -13 201 -25 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 -25 -13 202 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -24 -18 201 -24 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -24 -18 202 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -9 11 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 -9 11 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -7 3 201 -7 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 -7 3 202 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -37 4 207 -37 minecraft:calcite
execute if score #zs room matches 4 run fill 3 208 -37 4 208 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -28 -16 207 -27 minecraft:calcite
execute if score #zs room matches 4 run fill -16 208 -28 -16 208 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -24 -12 207 -23 minecraft:calcite
execute if score #zs room matches 4 run fill -17 208 -24 -12 208 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -22 -16 207 -22 minecraft:calcite
execute if score #zs room matches 4 run fill -17 208 -22 -16 208 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -36 4 207 -36 minecraft:diorite
execute if score #zs room matches 4 run fill 3 208 -36 4 208 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -28 -15 207 -27 minecraft:diorite
execute if score #zs room matches 4 run fill -15 208 -28 -15 208 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -22 -12 207 -22 minecraft:diorite
execute if score #zs room matches 4 run fill -15 208 -22 -12 208 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -12 186 -40 0 199 -35 minecraft:stone
execute if score #zs room matches 4 run fill -8 186 -30 0 199 -21 minecraft:stone
execute if score #zs room matches 4 run fill 0 186 -18 7 199 -12 minecraft:stone
execute if score #zs room matches 4 run fill 9 186 -18 19 199 -12 minecraft:stone
execute if score #zs room matches 4 run fill -11 186 -39 -1 186 -36 minecraft:clay
execute if score #zs room matches 4 run fill -11 187 -39 -1 188 -36 minecraft:water
execute if score #zs room matches 4 run fill -11 189 -39 -1 201 -36 minecraft:air
execute if score #zs room matches 4 run fill -7 186 -29 -1 186 -22 minecraft:clay
execute if score #zs room matches 4 run fill -7 187 -29 -1 188 -22 minecraft:water
execute if score #zs room matches 4 run fill -7 189 -29 -1 201 -22 minecraft:air
execute if score #zs room matches 4 run fill 1 186 -17 6 186 -13 minecraft:clay
execute if score #zs room matches 4 run fill 1 187 -17 6 188 -13 minecraft:water
execute if score #zs room matches 4 run fill 1 189 -17 6 201 -13 minecraft:air
execute if score #zs room matches 4 run fill 10 186 -17 18 186 -13 minecraft:clay
execute if score #zs room matches 4 run fill 10 187 -17 18 188 -13 minecraft:water
execute if score #zs room matches 4 run fill 10 189 -17 18 201 -13 minecraft:air
execute if score #zs room matches 4 run fill -19 199 -35 -17 199 -34 minecraft:clay
execute if score #zs room matches 4 run fill -19 200 -35 -17 200 -34 minecraft:water
execute if score #zs room matches 4 run fill -16 199 -34 -15 199 -33 minecraft:clay
execute if score #zs room matches 4 run fill -16 200 -34 -15 200 -33 minecraft:water
execute if score #zs room matches 4 run fill -14 199 -33 -13 199 -32 minecraft:clay
execute if score #zs room matches 4 run fill -14 200 -33 -13 200 -32 minecraft:water
execute if score #zs room matches 4 run fill -10 199 -33 -8 199 -32 minecraft:clay
execute if score #zs room matches 4 run fill -10 200 -33 -8 200 -32 minecraft:water
execute if score #zs room matches 4 run fill 2 199 -25 12 199 -21 minecraft:clay
execute if score #zs room matches 4 run fill 2 200 -25 12 200 -21 minecraft:water
execute if score #zs room matches 4 run fill 13 199 -24 13 199 -21 minecraft:clay
execute if score #zs room matches 4 run fill 13 200 -24 13 200 -21 minecraft:water
execute if score #zs room matches 4 run fill 13 199 -10 18 199 -9 minecraft:clay
execute if score #zs room matches 4 run fill 13 200 -10 18 200 -9 minecraft:water
execute if score #zs room matches 4 run fill 17 199 -8 18 199 -8 minecraft:clay
execute if score #zs room matches 4 run fill 17 200 -8 18 200 -8 minecraft:water
execute if score #zs room matches 4 run fill -7 200 -33 -7 200 -33 minecraft:sand
execute if score #zs room matches 4 run fill 2 200 -26 5 200 -26 minecraft:sand
execute if score #zs room matches 4 run fill 13 200 -25 14 200 -25 minecraft:sand
execute if score #zs room matches 4 run fill 14 200 -24 14 200 -20 minecraft:sand
execute if score #zs room matches 4 run fill 2 200 -20 13 200 -20 minecraft:sand
execute if score #zs room matches 4 run fill 13 200 -8 16 200 -8 minecraft:sand
execute if score #zs room matches 4 run setblock 2 200 -21 minecraft:seagrass
execute if score #zs room matches 4 run setblock 3 200 -24 minecraft:seagrass
execute if score #zs room matches 4 run setblock 3 200 -22 minecraft:seagrass
execute if score #zs room matches 4 run setblock 5 200 -25 minecraft:seagrass
execute if score #zs room matches 4 run setblock 7 200 -22 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 8 200 -22 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 9 200 -25 minecraft:seagrass
execute if score #zs room matches 4 run setblock 9 200 -22 minecraft:seagrass
execute if score #zs room matches 4 run setblock 10 200 -21 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 13 200 -22 minecraft:seagrass
execute if score #zs room matches 4 run setblock 13 200 -9 minecraft:seagrass
execute if score #zs room matches 4 run setblock 15 200 -10 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 17 200 -8 minecraft:seagrass
execute if score #zs room matches 5 positioned 7 201 -12 run function rlk:room/prop/fo_crates
execute if score #zs room matches 6 positioned -4 201 -30 run function rlk:room/prop/fo_bench
execute if score #zs room matches 7 positioned -19 201 -39 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 8 positioned -10 202 -25 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 10 202 -35 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 10 positioned 2 201 -39 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 11 positioned 1 202 -7 run function rlk:room/prop/fo_crates
execute if score #zs room matches 11 positioned 18 201 -37 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 11 positioned 9 201 -15 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 11 positioned -2 201 -35 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 11 positioned 7 203 -9 run function rlk:room/prop/fo_crates
execute if score #zs room matches 11 positioned 16 201 -21 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 11 positioned 4 201 -30 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 11 positioned 12 202 -7 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 11 positioned 8 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned -1 201 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned -11 202 -24 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 15 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 18 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 5 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned -12 203 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 7 202 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 10 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 6 201 -29 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned -18 202 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 15 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned -14 201 -38 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned 17 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 2 201 -19 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned -9 201 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 3 203 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 18 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned -19 202 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 3 201 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned 14 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 11 positioned -17 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 8 201 -28 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 positioned -17 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 13 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 8 201 -19 run function rlk:room/prop/fo_white
execute if score #zs room matches 11 run setblock -17 209 -22 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -16 209 -23 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -16 209 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -15 209 -27 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -15 209 -24 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -14 209 -22 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -13 209 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -12 209 -23 minecraft:birch_leaves[persistent=true] keep
return 12
