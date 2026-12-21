# 구역 건설 (normal22_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 18 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 18 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -40 18 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -40 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 7 200 -40 11 200 -39 minecraft:gravel
execute if score #zs room matches 4 run fill 11 200 -17 12 200 -16 minecraft:gravel
execute if score #zs room matches 4 run fill 5 200 -30 9 200 -27 minecraft:gravel
execute if score #zs room matches 4 run fill 9 200 -18 13 200 -15 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 13 200 -47 14 200 -44 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 7 200 -39 9 200 -36 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 207 -49 0 208 -45 minecraft:prismarine
execute if score #zs room matches 4 run fill 0 210 -44 0 210 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 203 -53 0 205 -52 minecraft:calcite
execute if score #zs room matches 4 run fill 19 207 -59 19 209 -59 minecraft:diorite
execute if score #zs room matches 4 run fill 19 209 -44 19 210 -43 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 207 -47 19 208 -46 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 210 -47 19 210 -45 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 13 210 -60 15 210 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 17 208 -60 19 210 -60 minecraft:prismarine
execute if score #zs room matches 4 run fill 2 202 -60 7 205 -60 minecraft:prismarine
execute if score #zs room matches 4 run fill 8 210 -60 13 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 2 202 -60 4 205 -60 minecraft:calcite
execute if score #zs room matches 4 run fill 0 201 -26 0 202 -23 minecraft:calcite
execute if score #zs room matches 4 run fill 0 201 -28 0 202 -23 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 204 -23 0 207 -21 minecraft:diorite
execute if score #zs room matches 4 run fill 0 209 -22 0 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 -30 0 210 -25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 201 -29 0 204 -25 minecraft:calcite
execute if score #zs room matches 4 run fill 19 210 -37 19 210 -36 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 203 -31 19 204 -31 minecraft:calcite
execute if score #zs room matches 4 run fill 19 209 -38 19 210 -36 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 201 -6 0 201 -4 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 203 -16 0 203 -11 minecraft:prismarine
execute if score #zs room matches 4 run fill 0 206 -9 0 209 -5 minecraft:prismarine
execute if score #zs room matches 4 run fill 0 209 -7 0 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 208 -13 0 210 -10 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 208 -19 0 210 -16 minecraft:calcite
execute if score #zs room matches 4 run fill 19 210 -4 19 210 -4 minecraft:calcite
execute if score #zs room matches 4 run fill 19 203 -20 19 206 -17 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 202 -6 19 204 -4 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 206 -3 19 209 -2 minecraft:prismarine
execute if score #zs room matches 4 run fill 6 209 -1 8 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 4 209 -1 4 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 2 209 -1 6 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 203 -1 5 205 -1 minecraft:prismarine
execute if score #zs room matches 4 run fill 9 207 -1 13 208 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 10 205 -1 11 207 -1 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -59 18 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 18 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 1 201 -51 18 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -50 1 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -50 9 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -49 6 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -49 18 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -26 18 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -25 14 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -24 12 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -21 6 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -20 3 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -20 8 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -20 18 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -19 1 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -19 5 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -18 2 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -14 2 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -13 3 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -12 4 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -11 3 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -10 2 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -8 1 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -50 6 201 -50 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -50 6 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -50 18 201 -50 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 -50 18 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -25 18 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill 15 202 -25 18 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -24 14 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill 13 202 -24 14 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -24 18 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill 18 202 -24 18 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -23 13 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill 13 202 -23 13 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -21 18 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill 14 202 -21 18 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -19 4 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 -19 4 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -18 3 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 -18 3 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -17 2 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -17 2 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -13 1 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -13 1 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -12 3 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -12 3 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -11 2 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -11 2 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -24 17 202 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 15 203 -24 17 203 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -23 14 202 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 14 203 -23 14 203 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -23 18 202 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 18 203 -23 18 203 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -36 11 205 -36 minecraft:calcite
execute if score #zs room matches 5 run fill 10 206 -36 11 206 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -37 11 205 -37 minecraft:diorite
execute if score #zs room matches 5 run fill 10 206 -37 11 206 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 0 186 -57 4 199 -53 minecraft:stone
execute if score #zs room matches 5 run fill 6 186 -57 12 199 -53 minecraft:stone
execute if score #zs room matches 6 run fill 14 186 -57 19 199 -53 minecraft:stone
execute if score #zs room matches 6 run fill 0 186 -47 6 199 -43 minecraft:stone
execute if score #zs room matches 7 run fill 8 186 -47 13 199 -43 minecraft:stone
execute if score #zs room matches 7 run fill 15 186 -47 19 199 -43 minecraft:stone
execute if score #zs room matches 7 run fill 7 186 -18 19 199 -13 minecraft:stone
execute if score #zs room matches 8 run fill 1 186 -56 3 186 -54 minecraft:clay
execute if score #zs room matches 8 run fill 1 187 -56 3 188 -54 minecraft:water
execute if score #zs room matches 8 run fill 1 189 -56 3 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 7 186 -56 11 186 -54 minecraft:clay
execute if score #zs room matches 8 run fill 7 187 -56 11 188 -54 minecraft:water
execute if score #zs room matches 9 run fill 7 189 -56 11 201 -54 minecraft:air
execute if score #zs room matches 9 run fill 15 186 -56 18 186 -54 minecraft:clay
execute if score #zs room matches 9 run fill 15 187 -56 18 188 -54 minecraft:water
execute if score #zs room matches 9 run fill 15 189 -56 18 201 -54 minecraft:air
execute if score #zs room matches 9 run fill 1 186 -46 5 186 -44 minecraft:clay
execute if score #zs room matches 9 run fill 1 187 -46 5 188 -44 minecraft:water
execute if score #zs room matches 9 run fill 1 189 -46 5 201 -44 minecraft:air
execute if score #zs room matches 9 run fill 9 186 -46 12 186 -44 minecraft:clay
execute if score #zs room matches 9 run fill 9 187 -46 12 188 -44 minecraft:water
execute if score #zs room matches 9 run fill 9 189 -46 12 201 -44 minecraft:air
execute if score #zs room matches 9 run fill 16 186 -46 18 186 -44 minecraft:clay
execute if score #zs room matches 9 run fill 16 187 -46 18 188 -44 minecraft:water
execute if score #zs room matches 9 run fill 16 189 -46 18 201 -44 minecraft:air
execute if score #zs room matches 9 run fill 8 186 -17 18 186 -14 minecraft:clay
execute if score #zs room matches 9 run fill 8 187 -17 18 188 -14 minecraft:water
execute if score #zs room matches 10 run fill 8 189 -17 18 201 -14 minecraft:air
execute if score #zs room matches 10 run fill 4 199 -41 16 199 -41 minecraft:clay
execute if score #zs room matches 10 run fill 4 200 -41 16 200 -41 minecraft:water
execute if score #zs room matches 10 run fill 15 199 -40 18 199 -27 minecraft:clay
execute if score #zs room matches 10 run fill 15 200 -40 18 200 -27 minecraft:water
execute if score #zs room matches 10 run fill 9 199 -25 11 199 -24 minecraft:clay
execute if score #zs room matches 10 run fill 9 200 -25 11 200 -24 minecraft:water
execute if score #zs room matches 10 run fill 3 200 -41 3 200 -40 minecraft:sand
execute if score #zs room matches 10 run fill 17 200 -41 18 200 -41 minecraft:sand
execute if score #zs room matches 10 run fill 4 200 -40 14 200 -40 minecraft:sand
execute if score #zs room matches 10 run fill 14 200 -39 14 200 -35 minecraft:sand
execute if score #zs room matches 10 run fill 8 200 -24 8 200 -24 minecraft:sand
execute if score #zs room matches 10 run fill 10 200 -23 10 200 -23 minecraft:sand
execute if score #zs room matches 10 run setblock 9 200 -41 minecraft:seagrass
execute if score #zs room matches 10 run setblock 11 200 -41 minecraft:seagrass
execute if score #zs room matches 10 run setblock 11 200 -25 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 10 run setblock 14 200 -41 minecraft:seagrass
execute if score #zs room matches 10 run setblock 15 200 -41 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 10 run setblock 16 200 -35 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 10 run setblock 16 200 -34 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 10 run setblock 16 200 -30 minecraft:seagrass
execute if score #zs room matches 10 run setblock 17 200 -40 minecraft:seagrass
execute if score #zs room matches 10 run setblock 17 200 -36 minecraft:seagrass
execute if score #zs room matches 10 run setblock 17 200 -32 minecraft:seagrass
execute if score #zs room matches 10 run setblock 17 200 -29 minecraft:seagrass
execute if score #zs room matches 10 run setblock 18 200 -36 minecraft:seagrass
execute if score #zs room matches 10 run setblock 18 200 -33 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 10 run setblock 18 200 -32 minecraft:seagrass
execute if score #zs room matches 10 positioned 12 201 -56 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 10 positioned 6 201 -59 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 7 201 -17 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 10 positioned 5 202 -21 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 6 201 -36 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned 4 203 -50 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 15 204 -23 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 11 201 -47 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 1 201 -20 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 14 202 -49 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned 17 202 -49 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 17 201 -45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 5 201 -47 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 1 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 17 201 -15 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 16 202 -49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 16 201 -59 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 16 203 -50 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 4 201 -3 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 12 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 18 201 -11 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 7 201 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 13 202 -49 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 3 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 2 201 -40 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 10 201 -22 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 11 201 -42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 3 203 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 15 201 -42 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 5 201 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 16 201 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 4 203 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 4 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 7 201 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 3 201 -56 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 run setblock 10 207 -37 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 10 207 -36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 11 207 -37 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 11 207 -36 minecraft:short_grass keep
return 11
