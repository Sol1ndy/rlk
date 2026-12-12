# 구역 건설 (normal29_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -41 200 -9 -40 200 -6 minecraft:calcite
execute if score #zs room matches 3 run fill -38 200 -6 -36 200 -5 minecraft:moss_block
execute if score #zs room matches 3 run fill -27 200 -18 -25 200 -16 minecraft:moss_block
execute if score #zs room matches 3 run fill -28 200 -16 -24 200 -15 minecraft:gravel
execute if score #zs room matches 3 run fill -52 200 -16 -48 200 -13 minecraft:gravel
execute if score #zs room matches 3 run fill -60 201 -18 -60 204 -16 minecraft:prismarine
execute if score #zs room matches 3 run fill -60 210 -8 -60 210 -7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 -12 -60 210 -7 minecraft:prismarine
execute if score #zs room matches 3 run fill -60 209 -18 -60 210 -16 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -53 206 -20 -48 208 -20 minecraft:prismarine
execute if score #zs room matches 3 run fill -50 201 -20 -47 202 -20 minecraft:prismarine
execute if score #zs room matches 3 run fill -57 205 -20 -57 205 -20 minecraft:diorite
execute if score #zs room matches 3 run fill -54 208 -20 -52 210 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -56 203 -20 -51 206 -20 minecraft:prismarine
execute if score #zs room matches 3 run fill -55 201 -20 -54 202 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -50 204 -1 -45 207 -1 minecraft:calcite
execute if score #zs room matches 3 run fill -46 202 -1 -45 203 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -58 210 -1 -54 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -47 209 -1 -44 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 209 -8 -21 210 -3 minecraft:diorite
execute if score #zs room matches 3 run fill -21 207 -14 -21 209 -11 minecraft:calcite
execute if score #zs room matches 3 run fill -21 209 -20 -21 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 201 -10 -21 202 -8 minecraft:calcite
execute if score #zs room matches 3 run fill -21 209 -12 -21 210 -10 minecraft:moss_block
execute if score #zs room matches 3 run fill -35 205 -20 -31 207 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -37 209 -20 -34 210 -20 minecraft:diorite
execute if score #zs room matches 3 run fill -37 209 -20 -32 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -38 202 -20 -36 205 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -28 201 -20 -27 201 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -36 206 -20 -32 207 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -31 209 -1 -31 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -25 209 -1 -25 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -29 209 -1 -29 210 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -29 204 -1 -27 207 -1 minecraft:calcite
execute if score #zs room matches 3 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -1 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -19 -41 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -24 201 -18 -24 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -23 201 -17 -23 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 -14 -59 201 -4 minecraft:podzol
execute if score #zs room matches 3 run fill -33 201 -14 -27 201 -11 minecraft:podzol
execute if score #zs room matches 3 run fill -32 201 -10 -31 201 -10 minecraft:podzol
execute if score #zs room matches 3 run fill -28 201 -10 -27 201 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -31 201 -9 -31 201 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -48 201 -10 -46 205 -10 minecraft:calcite
execute if score #zs room matches 3 run fill -48 206 -10 -46 206 -10 minecraft:podzol
execute if score #zs room matches 3 run fill -48 201 -9 -47 205 -9 minecraft:calcite
execute if score #zs room matches 3 run fill -48 206 -9 -47 206 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -47 201 -11 -46 205 -11 minecraft:diorite
execute if score #zs room matches 3 run fill -47 206 -11 -46 206 -11 minecraft:podzol
execute if score #zs room matches 3 run fill -30 201 -10 -29 206 -9 minecraft:calcite
execute if score #zs room matches 3 run fill -30 207 -10 -29 207 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -42 201 -19 -40 207 -19 minecraft:calcite
execute if score #zs room matches 3 run fill -42 208 -19 -40 208 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -33 201 -2 -31 207 -2 minecraft:calcite
execute if score #zs room matches 3 run fill -33 208 -2 -31 208 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -19 -39 207 -19 minecraft:diorite
execute if score #zs room matches 3 run fill -39 208 -19 -39 208 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -30 201 -2 -30 207 -2 minecraft:diorite
execute if score #zs room matches 3 run fill -30 208 -2 -30 208 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -57 186 -20 -52 199 -15 minecraft:stone
execute if score #zs room matches 3 run fill -57 186 -13 -52 199 -9 minecraft:stone
execute if score #zs room matches 3 run fill -57 186 -7 -52 199 -1 minecraft:stone
execute if score #zs room matches 3 run fill -47 186 -5 -40 199 -1 minecraft:stone
execute if score #zs room matches 3 run fill -56 186 -19 -53 186 -16 minecraft:clay
execute if score #zs room matches 3 run fill -56 187 -19 -53 188 -16 minecraft:water
execute if score #zs room matches 3 run fill -56 189 -19 -53 201 -16 minecraft:air
execute if score #zs room matches 3 run fill -56 186 -12 -53 186 -10 minecraft:clay
execute if score #zs room matches 3 run fill -56 187 -12 -53 188 -10 minecraft:water
execute if score #zs room matches 3 run fill -56 189 -12 -53 201 -10 minecraft:air
execute if score #zs room matches 3 run fill -56 186 -6 -53 186 -2 minecraft:clay
execute if score #zs room matches 3 run fill -56 187 -6 -53 188 -2 minecraft:water
execute if score #zs room matches 3 run fill -56 189 -6 -53 201 -2 minecraft:air
execute if score #zs room matches 3 run fill -46 186 -4 -41 186 -2 minecraft:clay
execute if score #zs room matches 3 run fill -46 187 -4 -41 188 -2 minecraft:water
execute if score #zs room matches 3 run fill -46 189 -4 -41 201 -2 minecraft:air
execute if score #zs room matches 3 run fill -50 199 -19 -45 199 -17 minecraft:clay
execute if score #zs room matches 3 run fill -50 200 -19 -45 200 -17 minecraft:water
execute if score #zs room matches 3 run fill -50 199 -16 -46 199 -14 minecraft:clay
execute if score #zs room matches 3 run fill -50 200 -16 -46 200 -14 minecraft:water
execute if score #zs room matches 3 run fill -35 199 -14 -34 199 -5 minecraft:clay
execute if score #zs room matches 3 run fill -35 200 -14 -34 200 -5 minecraft:water
execute if score #zs room matches 3 run fill -38 199 -5 -36 199 -4 minecraft:clay
execute if score #zs room matches 3 run fill -38 200 -5 -36 200 -4 minecraft:water
execute if score #zs room matches 3 run fill -35 199 -4 -35 199 -4 minecraft:clay
execute if score #zs room matches 3 run fill -35 200 -4 -35 200 -4 minecraft:water
execute if score #zs room matches 3 run fill -44 200 -19 -44 200 -16 minecraft:sand
execute if score #zs room matches 3 run fill -45 200 -16 -45 200 -15 minecraft:sand
execute if score #zs room matches 3 run fill -50 200 -13 -50 200 -13 minecraft:sand
execute if score #zs room matches 3 run fill -48 200 -13 -48 200 -13 minecraft:sand
execute if score #zs room matches 3 run fill -46 200 -13 -45 200 -13 minecraft:sand
execute if score #zs room matches 3 run fill -33 200 -10 -33 200 -4 minecraft:sand
execute if score #zs room matches 3 run fill -34 200 -4 -34 200 -4 minecraft:sand
execute if score #zs room matches 3 run fill -38 200 -3 -35 200 -3 minecraft:sand
execute if score #zs room matches 3 run setblock -50 200 -16 minecraft:seagrass
execute if score #zs room matches 3 run setblock -49 200 -15 minecraft:seagrass
execute if score #zs room matches 3 run setblock -48 200 -16 minecraft:seagrass
execute if score #zs room matches 3 run setblock -45 200 -18 minecraft:seagrass
execute if score #zs room matches 3 run setblock -45 200 -17 minecraft:seagrass
execute if score #zs room matches 3 run setblock -35 200 -13 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 3 run setblock -35 200 -9 minecraft:seagrass
execute if score #zs room matches 3 run setblock -34 200 -14 minecraft:seagrass
execute if score #zs room matches 3 run setblock -34 200 -8 minecraft:seagrass
execute if score #zs room matches 3 run setblock -34 200 -7 minecraft:seagrass
execute if score #zs room matches 3 run setblock -34 200 -6 minecraft:seagrass
execute if score #zs room matches 4 positioned -50 201 -2 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned -56 201 -13 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -47 201 -5 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -38 201 -16 run function rlk:room/prop/fo_crates
execute if score #zs room matches 6 positioned -41 201 -16 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -22 201 -17 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -50 201 -11 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -57 201 -16 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -29 202 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -46 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -58 201 -16 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -39 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -30 202 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -22 201 -13 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -32 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -53 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -47 201 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -32 202 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -22 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -40 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -28 202 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -27 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -23 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -43 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -41 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -27 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 run setblock -48 207 -9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -47 207 -10 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -46 207 -11 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -42 209 -19 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -40 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -39 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -33 209 -2 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -31 209 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -30 208 -10 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -30 209 -2 minecraft:short_grass keep
return 7
