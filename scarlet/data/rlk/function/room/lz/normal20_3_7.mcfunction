# 구역 건설 (normal20_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 4 run fill -40 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 4 run fill -40 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -28 200 14 -26 200 16 minecraft:moss_block
execute if score #zs room matches 4 run fill -59 200 -4 -57 200 -3 minecraft:moss_block
execute if score #zs room matches 4 run fill -47 200 0 -46 200 2 minecraft:moss_block
execute if score #zs room matches 4 run fill -57 200 -19 -55 200 -16 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -55 200 -14 -53 200 -11 minecraft:moss_block
execute if score #zs room matches 4 run fill -33 200 3 -31 200 5 minecraft:calcite
execute if score #zs room matches 4 run fill -53 200 15 -50 200 16 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -49 200 11 -47 200 14 minecraft:calcite
execute if score #zs room matches 4 run fill -60 209 -15 -60 209 -11 minecraft:diorite
execute if score #zs room matches 4 run fill -60 207 -20 -60 210 -17 minecraft:diorite
execute if score #zs room matches 4 run fill -60 204 -7 -60 205 -4 minecraft:prismarine
execute if score #zs room matches 4 run fill -41 209 -14 -41 210 -14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 210 -14 -41 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 209 -15 -41 210 -10 minecraft:calcite
execute if score #zs room matches 4 run fill -56 209 -20 -51 210 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -57 208 -20 -55 210 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -51 201 -20 -47 201 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -55 203 -20 -53 204 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -49 210 -20 -44 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 202 0 -60 203 1 minecraft:diorite
execute if score #zs room matches 4 run fill -60 209 10 -60 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 206 9 -60 206 13 minecraft:prismarine
execute if score #zs room matches 4 run fill -60 207 12 -60 207 17 minecraft:prismarine
execute if score #zs room matches 4 run fill -59 201 19 -55 201 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -47 208 19 -44 209 19 minecraft:prismarine
execute if score #zs room matches 4 run fill -50 201 19 -50 202 19 minecraft:diorite
execute if score #zs room matches 4 run fill -56 201 19 -52 203 19 minecraft:prismarine
execute if score #zs room matches 4 run fill -21 202 6 -21 202 7 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -21 209 16 -21 210 18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 203 10 -21 205 14 minecraft:moss_block
execute if score #zs room matches 4 run fill -26 209 0 -21 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -30 209 0 -26 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -29 202 0 -24 204 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -36 209 19 -32 210 19 minecraft:calcite
execute if score #zs room matches 4 run fill -25 206 19 -24 209 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -25 204 19 -23 207 19 minecraft:calcite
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
execute if score #zs room matches 4 run fill -50 201 -18 -49 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -17 -50 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -17 -47 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -16 -46 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 -14 -45 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -11 -49 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -10 -46 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -9 -48 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 1 -24 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 3 -22 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 6 -27 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 7 -41 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 8 -45 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 13 -43 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -41 201 13 -41 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 14 -44 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 14 -37 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 15 -46 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 15 -37 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 17 -44 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -17 -49 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 -17 -49 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -16 -47 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -16 -47 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -14 -46 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 -14 -46 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -12 -47 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 -12 -47 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -11 -48 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -11 -48 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 1 -22 201 2 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 1 -22 202 2 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 13 -42 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 13 -42 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 14 -43 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 14 -43 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 14 -41 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -41 202 14 -41 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 15 -38 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -40 202 15 -38 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 16 -44 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 16 -44 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -14 -48 202 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -48 203 -14 -48 203 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -13 -44 207 -13 minecraft:calcite
execute if score #zs room matches 5 run fill -45 208 -13 -44 208 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -9 -47 207 -7 minecraft:calcite
execute if score #zs room matches 5 run fill -47 208 -9 -47 208 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -8 -48 207 -8 minecraft:calcite
execute if score #zs room matches 5 run fill -48 208 -8 -48 208 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -8 -46 207 -8 minecraft:calcite
execute if score #zs room matches 5 run fill -46 208 -8 -46 208 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 7 -31 207 9 minecraft:calcite
execute if score #zs room matches 5 run fill -31 208 7 -31 208 9 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 8 -32 207 9 minecraft:calcite
execute if score #zs room matches 5 run fill -32 208 8 -32 208 9 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 8 -30 207 8 minecraft:calcite
execute if score #zs room matches 5 run fill -30 208 8 -30 208 8 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -12 -44 207 -12 minecraft:diorite
execute if score #zs room matches 5 run fill -46 208 -12 -44 208 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -11 -45 207 -11 minecraft:diorite
execute if score #zs room matches 5 run fill -46 208 -11 -45 208 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 7 -30 207 7 minecraft:diorite
execute if score #zs room matches 5 run fill -30 208 7 -30 208 7 minecraft:podzol
execute if score #zs room matches 5 run fill -58 186 -20 -52 199 -14 minecraft:stone
execute if score #zs room matches 5 run fill -58 186 -13 -52 199 0 minecraft:stone
execute if score #zs room matches 6 run fill -53 186 -10 -51 199 0 minecraft:stone
execute if score #zs room matches 7 run fill -57 186 -19 -53 186 -15 minecraft:clay
execute if score #zs room matches 7 run fill -57 187 -19 -53 188 -15 minecraft:water
execute if score #zs room matches 7 run fill -57 189 -19 -53 201 -15 minecraft:air
execute if score #zs room matches 7 run fill -57 186 -12 -53 186 -1 minecraft:clay
execute if score #zs room matches 7 run fill -57 187 -12 -53 188 -1 minecraft:water
execute if score #zs room matches 7 run fill -57 189 -12 -53 201 -1 minecraft:air
execute if score #zs room matches 7 run fill -52 186 -9 -52 186 -1 minecraft:clay
execute if score #zs room matches 7 run fill -52 187 -9 -52 188 -1 minecraft:water
execute if score #zs room matches 8 run fill -52 189 -9 -52 201 -1 minecraft:air
execute if score #zs room matches 8 run fill -49 199 -19 -45 199 -19 minecraft:clay
execute if score #zs room matches 8 run fill -49 200 -19 -45 200 -19 minecraft:water
execute if score #zs room matches 8 run fill -48 199 -18 -45 199 -18 minecraft:clay
execute if score #zs room matches 8 run fill -48 200 -18 -45 200 -18 minecraft:water
execute if score #zs room matches 8 run fill -46 199 -17 -45 199 -17 minecraft:clay
execute if score #zs room matches 8 run fill -46 200 -17 -45 200 -17 minecraft:water
execute if score #zs room matches 8 run fill -40 199 1 -37 199 3 minecraft:clay
execute if score #zs room matches 8 run fill -40 200 1 -37 200 3 minecraft:water
execute if score #zs room matches 8 run fill -39 199 4 -37 199 4 minecraft:clay
execute if score #zs room matches 8 run fill -39 200 4 -37 200 4 minecraft:water
execute if score #zs room matches 8 run fill -28 199 11 -27 199 13 minecraft:clay
execute if score #zs room matches 8 run fill -28 200 11 -27 200 13 minecraft:water
execute if score #zs room matches 8 run fill -29 199 12 -29 199 13 minecraft:clay
execute if score #zs room matches 8 run fill -29 200 12 -29 200 13 minecraft:water
execute if score #zs room matches 8 run fill -50 200 -19 -50 200 -19 minecraft:sand
execute if score #zs room matches 8 run fill -44 200 -19 -44 200 -16 minecraft:sand
execute if score #zs room matches 8 run fill -45 200 -16 -45 200 -16 minecraft:sand
execute if score #zs room matches 8 run fill -41 200 0 -41 200 4 minecraft:sand
execute if score #zs room matches 8 run fill -40 200 4 -40 200 5 minecraft:sand
execute if score #zs room matches 8 run fill -39 200 5 -37 200 5 minecraft:sand
execute if score #zs room matches 8 run fill -27 200 10 -27 200 10 minecraft:sand
execute if score #zs room matches 8 run fill -30 200 11 -30 200 13 minecraft:sand
execute if score #zs room matches 8 run setblock -49 200 -19 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 8 run setblock -48 200 -18 minecraft:seagrass
execute if score #zs room matches 8 run setblock -47 200 -18 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 8 run setblock -46 200 -17 minecraft:seagrass
execute if score #zs room matches 8 run setblock -40 200 2 minecraft:seagrass
execute if score #zs room matches 8 run setblock -29 200 13 minecraft:seagrass
execute if score #zs room matches 8 positioned -56 201 2 run function rlk:room/prop/fo_rock
execute if score #zs room matches 8 positioned -44 202 9 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 8 positioned -46 201 4 run function rlk:room/prop/fo_rock
execute if score #zs room matches 8 positioned -44 202 12 run function rlk:room/prop/fo_rock
execute if score #zs room matches 8 positioned -53 201 4 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 8 positioned -57 201 6 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned -40 202 14 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 8 positioned -44 201 -7 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 8 positioned -55 201 8 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 8 positioned -43 203 16 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 8 positioned -47 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -36 201 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -57 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -44 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -58 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -56 201 17 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -35 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -25 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -43 202 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -57 201 -10 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -55 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -54 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -53 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -41 203 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -36 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -57 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -36 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -39 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -42 201 5 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -58 201 -17 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -34 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -46 202 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -49 201 14 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -43 203 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -54 201 3 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -24 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -43 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 run setblock -48 209 -8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -47 209 -9 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -46 209 -11 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -46 209 -8 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -45 209 -13 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -45 209 -12 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -44 209 -13 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -44 209 -12 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -32 209 8 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -32 209 9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -31 209 8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -31 209 9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -30 209 8 minecraft:short_grass keep
return 9
