# 구역 건설 (normal17_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -42 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -42 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 0 -41 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 0 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -57 200 11 -55 200 12 minecraft:gravel
execute if score #zs room matches 4 run fill -49 200 -5 -47 200 -2 minecraft:calcite
execute if score #zs room matches 4 run fill -44 200 4 -42 200 6 minecraft:moss_block
execute if score #zs room matches 4 run fill -58 200 -5 -55 200 -2 minecraft:moss_block
execute if score #zs room matches 4 run fill -51 200 15 -50 200 16 minecraft:moss_block
execute if score #zs room matches 4 run fill -38 200 13 -34 200 15 minecraft:gravel
execute if score #zs room matches 4 run fill -36 200 7 -32 200 8 minecraft:gravel
execute if score #zs room matches 4 run fill -31 200 14 -27 200 16 minecraft:gravel
execute if score #zs room matches 4 run fill -55 200 -19 -54 200 -16 minecraft:gravel
execute if score #zs room matches 4 run fill -60 209 -5 -60 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 208 -16 -60 210 -16 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 201 -11 -60 202 -6 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 210 -12 -41 210 -11 minecraft:prismarine
execute if score #zs room matches 4 run fill -41 204 -10 -41 204 -10 minecraft:prismarine
execute if score #zs room matches 4 run fill -41 208 -7 -41 209 -4 minecraft:diorite
execute if score #zs room matches 4 run fill -41 203 -1 -41 203 -1 minecraft:calcite
execute if score #zs room matches 4 run fill -44 205 -20 -44 206 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -57 205 -20 -57 205 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -51 210 -20 -49 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 201 5 -60 201 7 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 210 4 -60 210 6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 14 -60 210 16 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -49 203 19 -44 203 19 minecraft:diorite
execute if score #zs room matches 4 run fill -51 209 19 -50 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -48 210 19 -45 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -58 209 19 -53 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -52 206 19 -52 206 19 minecraft:diorite
execute if score #zs room matches 4 run fill -21 210 16 -21 210 16 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 204 4 -21 207 7 minecraft:prismarine
execute if score #zs room matches 4 run fill -21 203 12 -21 206 15 minecraft:diorite
execute if score #zs room matches 4 run fill -21 210 1 -21 210 5 minecraft:moss_block
execute if score #zs room matches 4 run fill -23 208 0 -23 209 0 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -32 202 0 -29 204 0 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -26 201 19 -25 203 19 minecraft:calcite
execute if score #zs room matches 4 run fill -23 203 19 -23 203 19 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -34 210 19 -30 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -19 -42 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 4 run fill -44 201 -17 -44 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 -16 -42 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -14 -45 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 -14 -42 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -13 -49 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -10 -48 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 -9 -42 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 10 -24 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 11 -33 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 11 -25 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 12 -32 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 12 -26 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 13 -45 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 13 -27 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 14 -42 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 15 -46 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 15 -41 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 16 -49 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -41 201 16 -41 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 18 -40 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 -14 -43 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill -44 202 -14 -43 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -13 -45 201 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -48 202 -13 -45 202 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 -13 -42 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill -42 202 -13 -42 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -11 -47 201 -11 minecraft:dirt
execute if score #zs room matches 4 run fill -48 202 -11 -47 202 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 -10 -47 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill -47 202 -10 -47 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 11 -26 201 11 minecraft:dirt
execute if score #zs room matches 4 run fill -32 202 11 -26 202 11 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 12 -27 201 12 minecraft:dirt
execute if score #zs room matches 4 run fill -31 202 12 -27 202 12 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 15 -43 201 15 minecraft:dirt
execute if score #zs room matches 4 run fill -45 202 15 -43 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 16 -46 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill -48 202 16 -46 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 16 -42 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill -43 202 16 -42 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 17 -48 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -48 202 17 -48 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 17 -42 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -42 202 17 -42 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -41 201 18 -41 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -41 202 18 -41 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 16 -44 202 18 minecraft:dirt
execute if score #zs room matches 4 run fill -45 203 16 -44 203 18 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 17 -46 202 18 minecraft:dirt
execute if score #zs room matches 4 run fill -47 203 17 -46 203 18 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 17 -43 202 18 minecraft:dirt
execute if score #zs room matches 4 run fill -43 203 17 -43 203 18 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -10 -46 207 -10 minecraft:calcite
execute if score #zs room matches 4 run fill -46 208 -10 -46 208 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 18 -49 207 18 minecraft:calcite
execute if score #zs room matches 4 run fill -51 208 18 -49 208 18 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -11 -45 207 -11 minecraft:diorite
execute if score #zs room matches 4 run fill -46 208 -11 -45 208 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 -10 -45 207 -10 minecraft:diorite
execute if score #zs room matches 4 run fill -45 208 -10 -45 208 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -50 186 -7 -41 199 0 minecraft:stone
execute if score #zs room matches 4 run fill -41 186 2 -35 199 8 minecraft:stone
execute if score #zs room matches 4 run fill -33 186 2 -27 199 8 minecraft:stone
execute if score #zs room matches 4 run fill -25 186 2 -21 199 8 minecraft:stone
execute if score #zs room matches 4 run fill -28 186 4 -24 199 8 minecraft:stone
execute if score #zs room matches 4 run fill -49 186 -6 -42 186 -1 minecraft:clay
execute if score #zs room matches 4 run fill -49 187 -6 -42 188 -1 minecraft:water
execute if score #zs room matches 4 run fill -49 189 -6 -42 201 -1 minecraft:air
execute if score #zs room matches 4 run fill -40 186 3 -36 186 7 minecraft:clay
execute if score #zs room matches 4 run fill -40 187 3 -36 188 7 minecraft:water
execute if score #zs room matches 4 run fill -40 189 3 -36 201 7 minecraft:air
execute if score #zs room matches 4 run fill -32 186 3 -28 186 7 minecraft:clay
execute if score #zs room matches 4 run fill -32 187 3 -28 188 7 minecraft:water
execute if score #zs room matches 4 run fill -32 189 3 -28 201 7 minecraft:air
execute if score #zs room matches 4 run fill -24 186 3 -22 186 7 minecraft:clay
execute if score #zs room matches 4 run fill -24 187 3 -22 188 7 minecraft:water
execute if score #zs room matches 4 run fill -24 189 3 -22 201 7 minecraft:air
execute if score #zs room matches 4 run fill -27 186 5 -25 186 7 minecraft:clay
execute if score #zs room matches 4 run fill -27 187 5 -25 188 7 minecraft:water
execute if score #zs room matches 4 run fill -27 189 5 -25 201 7 minecraft:air
execute if score #zs room matches 4 run fill -59 199 -17 -57 199 -1 minecraft:clay
execute if score #zs room matches 4 run fill -59 200 -17 -57 200 -1 minecraft:water
execute if score #zs room matches 4 run fill -56 199 -14 -53 199 -2 minecraft:clay
execute if score #zs room matches 4 run fill -56 200 -14 -53 200 -2 minecraft:water
execute if score #zs room matches 4 run fill -56 199 -1 -54 199 -1 minecraft:clay
execute if score #zs room matches 4 run fill -56 200 -1 -54 200 -1 minecraft:water
execute if score #zs room matches 4 run fill -47 199 2 -43 199 5 minecraft:clay
execute if score #zs room matches 4 run fill -47 200 2 -43 200 5 minecraft:water
execute if score #zs room matches 4 run fill -45 199 6 -43 199 12 minecraft:clay
execute if score #zs room matches 4 run fill -45 200 6 -43 200 12 minecraft:water
execute if score #zs room matches 4 run fill -42 199 10 -41 199 13 minecraft:clay
execute if score #zs room matches 4 run fill -42 200 10 -41 200 13 minecraft:water
execute if score #zs room matches 4 run fill -38 199 10 -37 199 11 minecraft:clay
execute if score #zs room matches 4 run fill -38 200 10 -37 200 11 minecraft:water
execute if score #zs room matches 4 run fill -23 199 10 -22 199 15 minecraft:clay
execute if score #zs room matches 4 run fill -23 200 10 -22 200 15 minecraft:water
execute if score #zs room matches 4 run fill -24 199 11 -24 199 15 minecraft:clay
execute if score #zs room matches 4 run fill -24 200 11 -24 200 15 minecraft:water
execute if score #zs room matches 4 run fill -37 199 12 -36 199 13 minecraft:clay
execute if score #zs room matches 4 run fill -37 200 12 -36 200 13 minecraft:water
execute if score #zs room matches 4 run fill -44 199 13 -43 199 13 minecraft:clay
execute if score #zs room matches 4 run fill -44 200 13 -43 200 13 minecraft:water
execute if score #zs room matches 4 run fill -38 199 14 -37 199 18 minecraft:clay
execute if score #zs room matches 4 run fill -38 200 14 -37 200 18 minecraft:water
execute if score #zs room matches 4 run fill -59 200 -18 -57 200 -18 minecraft:sand
execute if score #zs room matches 4 run fill -52 200 -14 -52 200 -1 minecraft:sand
execute if score #zs room matches 4 run fill -53 200 -1 -53 200 0 minecraft:sand
execute if score #zs room matches 4 run fill -59 200 0 -54 200 0 minecraft:sand
execute if score #zs room matches 4 run fill -48 200 2 -48 200 5 minecraft:sand
execute if score #zs room matches 4 run fill -40 200 10 -40 200 14 minecraft:sand
execute if score #zs room matches 4 run fill -41 200 14 -41 200 14 minecraft:sand
execute if score #zs room matches 4 run fill -24 200 16 -22 200 16 minecraft:sand
execute if score #zs room matches 4 run setblock -59 200 -11 minecraft:seagrass
execute if score #zs room matches 4 run setblock -59 200 -10 minecraft:seagrass
execute if score #zs room matches 4 run setblock -58 200 -16 minecraft:seagrass
execute if score #zs room matches 4 run setblock -58 200 -1 minecraft:seagrass
execute if score #zs room matches 4 run setblock -57 200 -8 minecraft:seagrass
execute if score #zs room matches 4 run setblock -57 200 -7 minecraft:seagrass
execute if score #zs room matches 4 run setblock -56 200 -14 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -56 200 -8 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock -55 200 -13 minecraft:seagrass
execute if score #zs room matches 4 run setblock -55 200 -12 minecraft:seagrass
execute if score #zs room matches 4 run setblock -55 200 -2 minecraft:seagrass
execute if score #zs room matches 4 run setblock -55 200 -1 minecraft:seagrass
execute if score #zs room matches 4 run setblock -54 200 -11 minecraft:seagrass
execute if score #zs room matches 4 run setblock -54 200 -5 minecraft:seagrass
execute if score #zs room matches 4 run setblock -53 200 -14 minecraft:seagrass
execute if score #zs room matches 4 run setblock -53 200 -3 minecraft:seagrass
execute if score #zs room matches 4 run setblock -47 200 5 minecraft:seagrass
execute if score #zs room matches 4 run setblock -45 200 4 minecraft:seagrass
execute if score #zs room matches 4 run setblock -45 200 5 minecraft:seagrass
execute if score #zs room matches 4 run setblock -45 200 10 minecraft:seagrass
execute if score #zs room matches 4 run setblock -44 200 5 minecraft:seagrass
execute if score #zs room matches 4 run setblock -43 200 2 minecraft:seagrass
execute if score #zs room matches 4 run setblock -43 200 4 minecraft:seagrass
execute if score #zs room matches 4 run setblock -43 200 5 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -43 200 7 minecraft:seagrass
execute if score #zs room matches 4 run setblock -37 200 14 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock -37 200 15 minecraft:seagrass
execute if score #zs room matches 4 run setblock -37 200 16 minecraft:seagrass
execute if score #zs room matches 4 run setblock -23 200 10 minecraft:seagrass
execute if score #zs room matches 4 run setblock -22 200 15 minecraft:seagrass
execute if score #zs room matches 5 positioned -55 201 15 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 6 positioned -41 202 16 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned -50 201 -3 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 8 positioned -59 201 13 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -47 203 -13 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -59 201 4 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 9 positioned -27 202 10 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -32 203 11 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned -51 201 4 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -56 201 10 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -48 201 -7 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned -45 204 16 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned -43 203 -12 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned -23 201 1 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -53 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -29 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -43 201 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -42 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -33 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -43 201 -2 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -35 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -33 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -40 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -27 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -46 201 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -51 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -42 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -51 201 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -24 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -43 203 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -33 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -50 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -47 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -52 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -52 201 2 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -44 202 14 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -52 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -43 202 -16 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -48 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -35 201 2 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -53 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 run setblock -51 209 18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -50 209 18 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -49 209 18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -46 209 -11 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -45 209 -10 minecraft:short_grass keep
return 10
