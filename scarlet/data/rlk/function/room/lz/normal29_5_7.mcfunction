# 구역 건설 (normal29_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -1 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -59 -1 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -1 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -16 200 -54 -12 200 -51 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 4 200 -45 5 200 -44 minecraft:calcite
execute if score #zs room matches 4 run fill -19 200 -48 -16 200 -46 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -12 200 -47 -10 200 -46 minecraft:calcite
execute if score #zs room matches 4 run fill -20 209 -50 -20 210 -45 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 -49 -20 210 -44 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 206 -53 -20 207 -49 minecraft:moss_block
execute if score #zs room matches 4 run fill -7 210 -60 -7 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 208 -60 -16 210 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -18 203 -60 -13 204 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 209 -30 -20 210 -30 minecraft:prismarine
execute if score #zs room matches 4 run fill -20 208 -39 -20 210 -38 minecraft:diorite
execute if score #zs room matches 4 run fill -20 209 -35 -20 210 -30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -36 -20 210 -32 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 209 -27 -1 210 -26 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 209 -29 -1 210 -29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 204 -28 -1 207 -23 minecraft:calcite
execute if score #zs room matches 4 run fill -1 210 -35 -1 210 -33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -6 208 -21 -5 210 -21 minecraft:calcite
execute if score #zs room matches 4 run fill -7 210 -21 -5 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 208 -21 -10 209 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -15 206 -21 -12 209 -21 minecraft:diorite
execute if score #zs room matches 4 run fill -18 209 -21 -16 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -51 19 210 -49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 202 -58 19 203 -56 minecraft:diorite
execute if score #zs room matches 4 run fill 19 204 -49 19 204 -48 minecraft:diorite
execute if score #zs room matches 4 run fill 19 210 -58 19 210 -57 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -52 19 210 -51 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 4 209 -60 6 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 3 210 -60 4 210 -60 minecraft:diorite
execute if score #zs room matches 4 run fill 2 204 -60 6 206 -60 minecraft:calcite
execute if score #zs room matches 4 run fill 12 209 -60 15 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 17 201 -60 19 203 -60 minecraft:calcite
execute if score #zs room matches 4 run fill 3 209 -60 4 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 11 210 -41 15 210 -41 minecraft:calcite
execute if score #zs room matches 4 run fill 4 207 -41 4 207 -41 minecraft:diorite
execute if score #zs room matches 4 run fill 12 210 -41 14 210 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 3 209 -41 7 209 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 210 -41 14 210 -41 minecraft:diorite
execute if score #zs room matches 4 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -60 -1 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -59 -1 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 3 201 -59 9 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -57 6 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -57 9 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -55 2 201 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -55 8 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -54 8 201 -54 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -53 -2 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -53 1 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -52 -5 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -52 -1 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -52 8 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -51 7 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -49 1 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -48 2 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -47 6 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -46 0 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -45 -6 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -45 -1 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -44 -6 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -44 -2 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -26 -12 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -25 -17 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -25 -11 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -24 -18 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -24 -10 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -54 7 201 -52 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 -54 7 202 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -53 2 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -53 2 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -53 8 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 -53 8 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -51 -2 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -4 202 -51 -2 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -51 6 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 -51 6 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 -50 -1 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -1 202 -50 -1 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -49 0 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill 0 202 -49 0 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -24 -12 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 -24 -12 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -43 5 205 -43 minecraft:calcite
execute if score #zs room matches 5 run fill 3 206 -43 5 206 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -42 2 205 -42 minecraft:calcite
execute if score #zs room matches 5 run fill 2 206 -42 2 206 -42 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -43 2 205 -43 minecraft:diorite
execute if score #zs room matches 5 run fill 2 206 -43 2 206 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -42 5 205 -42 minecraft:diorite
execute if score #zs room matches 5 run fill 3 206 -42 5 206 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 -59 -3 206 -58 minecraft:calcite
execute if score #zs room matches 5 run fill -6 207 -59 -3 207 -58 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -57 8 207 -57 minecraft:calcite
execute if score #zs room matches 5 run fill 7 208 -57 8 208 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -26 -19 207 -25 minecraft:calcite
execute if score #zs room matches 5 run fill -19 208 -26 -19 208 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -56 8 207 -56 minecraft:diorite
execute if score #zs room matches 5 run fill 7 208 -56 8 208 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -24 -19 207 -24 minecraft:diorite
execute if score #zs room matches 5 run fill -19 208 -24 -19 208 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 11 186 -60 19 199 -53 minecraft:stone
execute if score #zs room matches 6 run fill 9 186 -50 17 199 -43 minecraft:stone
execute if score #zs room matches 7 run fill -9 186 -32 -1 199 -26 minecraft:stone
execute if score #zs room matches 7 run fill 12 186 -59 18 186 -54 minecraft:clay
execute if score #zs room matches 7 run fill 12 187 -59 18 188 -54 minecraft:water
execute if score #zs room matches 8 run fill 12 189 -59 18 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 10 186 -49 16 186 -44 minecraft:clay
execute if score #zs room matches 8 run fill 10 187 -49 16 188 -44 minecraft:water
execute if score #zs room matches 8 run fill 10 189 -49 16 201 -44 minecraft:air
execute if score #zs room matches 9 run fill -8 186 -31 -2 186 -27 minecraft:clay
execute if score #zs room matches 9 run fill -8 187 -31 -2 188 -27 minecraft:water
execute if score #zs room matches 9 run fill -8 189 -31 -2 201 -27 minecraft:air
execute if score #zs room matches 9 run fill 0 199 -59 2 199 -56 minecraft:clay
execute if score #zs room matches 9 run fill 0 200 -59 2 200 -56 minecraft:water
execute if score #zs room matches 9 run fill 0 199 -55 0 199 -55 minecraft:clay
execute if score #zs room matches 9 run fill 0 200 -55 0 200 -55 minecraft:water
execute if score #zs room matches 9 run fill -9 199 -24 -4 199 -22 minecraft:clay
execute if score #zs room matches 9 run fill -9 200 -24 -4 200 -22 minecraft:water
execute if score #zs room matches 9 run fill -1 200 -59 -1 200 -54 minecraft:sand
execute if score #zs room matches 9 run fill 0 200 -54 0 200 -54 minecraft:sand
execute if score #zs room matches 9 run fill -3 200 -24 -3 200 -22 minecraft:sand
execute if score #zs room matches 9 run setblock -8 200 -22 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 9 run setblock -7 200 -24 minecraft:seagrass
execute if score #zs room matches 9 run setblock -7 200 -23 minecraft:seagrass
execute if score #zs room matches 9 run setblock 0 200 -59 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 9 run setblock 0 200 -56 minecraft:seagrass
execute if score #zs room matches 9 run setblock 2 200 -56 minecraft:seagrass
execute if score #zs room matches 9 positioned -5 201 -43 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 9 positioned -3 202 -53 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -14 201 -59 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -19 201 -43 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 9 positioned -16 201 -30 run function rlk:room/prop/fo_tree_c
execute if score #zs room matches 9 positioned 13 201 -53 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 9 positioned 9 201 -51 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned -12 201 -55 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -3 201 -55 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 9 202 -53 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -18 201 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -2 201 -28 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -3 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -12 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 17 201 -51 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -15 201 -52 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -10 201 -46 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -6 201 -49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -8 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 9 202 -57 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -5 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -17 201 -55 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -8 201 -48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 8 203 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -9 201 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -17 201 -51 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -18 201 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -3 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 18 201 -53 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -14 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -4 202 -43 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 18 201 -58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -3 201 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 1 201 -44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -17 201 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 run setblock -19 209 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -19 209 -25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -19 209 -24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -6 208 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -6 208 -58 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -5 208 -59 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -4 208 -59 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -4 208 -58 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -3 208 -59 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -3 208 -58 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 2 207 -42 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 3 207 -43 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 4 207 -43 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 5 207 -42 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 7 209 -57 minecraft:short_grass keep
execute if score #zs room matches 10 positioned -11 201 -43 run function rlk:room/prop/fo_tree
execute if score #zs room matches 10 positioned -8 201 -39 run function rlk:room/prop/fo_tree
return 10
