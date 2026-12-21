# 구역 건설 (normal13_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -21 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -21 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -39 -21 208 -22 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -39 -21 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -42 200 -23 -40 200 -22 minecraft:moss_block
execute if score #zs room matches 4 run fill -46 200 -34 -44 200 -32 minecraft:gravel
execute if score #zs room matches 4 run fill -35 200 -26 -32 200 -24 minecraft:moss_block
execute if score #zs room matches 4 run fill -45 200 -35 -41 200 -32 minecraft:moss_block
execute if score #zs room matches 4 run fill -46 200 -39 -44 200 -36 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -60 202 -23 -60 202 -21 minecraft:diorite
execute if score #zs room matches 4 run fill -60 203 -38 -60 206 -35 minecraft:prismarine
execute if score #zs room matches 4 run fill -60 209 -33 -60 210 -28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -30 -60 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 201 -32 -60 204 -27 minecraft:prismarine
execute if score #zs room matches 4 run fill -56 209 -40 -54 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -50 201 -40 -47 203 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -48 210 -40 -48 210 -40 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -58 210 -40 -55 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -45 209 -40 -43 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -49 210 -21 -46 210 -21 minecraft:prismarine
execute if score #zs room matches 4 run fill -49 209 -21 -46 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -51 205 -21 -51 208 -21 minecraft:prismarine
execute if score #zs room matches 4 run fill -60 210 -21 -57 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 201 -21 -55 203 -21 minecraft:prismarine
execute if score #zs room matches 4 run fill -28 210 -40 -26 210 -40 minecraft:diorite
execute if score #zs room matches 4 run fill -28 209 -40 -27 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -26 210 -40 -26 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -30 203 -21 -26 205 -21 minecraft:prismarine
execute if score #zs room matches 4 run fill -28 206 -21 -23 206 -21 minecraft:calcite
execute if score #zs room matches 4 run fill -33 209 -21 -29 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -38 207 -21 -37 210 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -35 205 -21 -34 206 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 209 -27 -1 210 -22 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 209 -34 -1 210 -33 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 210 -36 -1 210 -36 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 209 -29 -1 210 -24 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -16 209 -40 -11 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -18 209 -40 -16 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -12 210 -40 -10 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -15 210 -40 -14 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -6 201 -21 -3 203 -21 minecraft:calcite
execute if score #zs room matches 4 run fill -11 210 -21 -6 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -9 204 -21 -5 204 -21 minecraft:calcite
execute if score #zs room matches 4 run fill -20 209 -21 -20 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 209 -21 -14 210 -21 minecraft:prismarine
execute if score #zs room matches 4 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -39 -41 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -21 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -39 -21 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -52 201 -39 -52 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -39 -25 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -39 -18 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -38 -53 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -38 -27 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -37 -54 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -37 -26 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -36 -55 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -35 -56 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -35 -19 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -35 -17 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -34 -25 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -34 -21 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -33 -54 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -32 -53 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -32 -50 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -30 -24 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -29 -48 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -29 -23 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -28 -47 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -28 -22 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -27 -46 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -26 -49 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -26 -45 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -26 -22 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -26 -17 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -24 -24 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -23 -50 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -22 -52 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -39 -19 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -39 -19 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -37 -53 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 -37 -53 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -37 -25 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -37 -25 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -36 -54 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 -36 -54 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -35 -21 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -35 -21 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -34 -22 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -34 -22 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -33 -24 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -33 -24 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -33 -22 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -33 -22 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -30 -23 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 -30 -23 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -26 -48 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -26 -48 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -25 -47 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 -25 -47 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -23 -49 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 -23 -49 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -22 -50 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 -22 -50 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -33 -23 202 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -23 203 -33 -23 203 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -35 -36 205 -35 minecraft:calcite
execute if score #zs room matches 5 run fill -36 206 -35 -36 206 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -36 -37 205 -34 minecraft:diorite
execute if score #zs room matches 5 run fill -37 206 -36 -37 206 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -35 -38 205 -35 minecraft:diorite
execute if score #zs room matches 5 run fill -38 206 -35 -38 206 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -29 -36 206 -28 minecraft:calcite
execute if score #zs room matches 5 run fill -36 207 -29 -36 207 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -22 -24 206 -22 minecraft:calcite
execute if score #zs room matches 5 run fill -24 207 -22 -24 207 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -29 -37 206 -27 minecraft:diorite
execute if score #zs room matches 5 run fill -37 207 -29 -37 207 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -28 -38 206 -27 minecraft:diorite
execute if score #zs room matches 5 run fill -38 207 -28 -38 207 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -22 -25 206 -22 minecraft:diorite
execute if score #zs room matches 5 run fill -26 207 -22 -25 207 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -30 -44 207 -30 minecraft:calcite
execute if score #zs room matches 5 run fill -46 208 -30 -44 208 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -29 -45 207 -29 minecraft:calcite
execute if score #zs room matches 5 run fill -46 208 -29 -45 208 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -31 -44 207 -31 minecraft:diorite
execute if score #zs room matches 5 run fill -45 208 -31 -44 208 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -60 186 -30 -51 199 -25 minecraft:stone
execute if score #zs room matches 6 run fill -60 186 -26 -54 199 -21 minecraft:stone
execute if score #zs room matches 6 run fill -59 186 -29 -52 186 -26 minecraft:clay
execute if score #zs room matches 6 run fill -59 187 -29 -52 188 -26 minecraft:water
execute if score #zs room matches 6 run fill -59 189 -29 -52 201 -26 minecraft:air
execute if score #zs room matches 6 run fill -59 186 -25 -55 186 -22 minecraft:clay
execute if score #zs room matches 6 run fill -59 187 -25 -55 188 -22 minecraft:water
execute if score #zs room matches 7 run fill -59 189 -25 -55 201 -22 minecraft:air
execute if score #zs room matches 7 run fill -34 199 -37 -28 199 -36 minecraft:clay
execute if score #zs room matches 7 run fill -34 200 -37 -28 200 -36 minecraft:water
execute if score #zs room matches 7 run fill -16 199 -35 -15 199 -35 minecraft:clay
execute if score #zs room matches 7 run fill -16 200 -35 -15 200 -35 minecraft:water
execute if score #zs room matches 7 run fill -17 199 -34 -16 199 -34 minecraft:clay
execute if score #zs room matches 7 run fill -17 200 -34 -16 200 -34 minecraft:water
execute if score #zs room matches 7 run fill -18 199 -31 -17 199 -31 minecraft:clay
execute if score #zs room matches 7 run fill -18 200 -31 -17 200 -31 minecraft:water
execute if score #zs room matches 7 run fill -17 199 -30 -16 199 -28 minecraft:clay
execute if score #zs room matches 7 run fill -17 200 -30 -16 200 -28 minecraft:water
execute if score #zs room matches 7 run fill -18 199 -27 -17 199 -27 minecraft:clay
execute if score #zs room matches 7 run fill -18 200 -27 -17 200 -27 minecraft:water
execute if score #zs room matches 7 run fill -33 199 -25 -31 199 -24 minecraft:clay
execute if score #zs room matches 7 run fill -33 200 -25 -31 200 -24 minecraft:water
execute if score #zs room matches 7 run fill -17 200 -33 -16 200 -32 minecraft:spruce_planks
execute if score #zs room matches 7 run fill -30 200 -25 -30 200 -25 minecraft:sand
execute if score #zs room matches 7 run fill -34 200 -24 -34 200 -23 minecraft:sand
execute if score #zs room matches 7 run fill -33 200 -23 -33 200 -23 minecraft:sand
execute if score #zs room matches 7 run fill -31 200 -23 -30 200 -23 minecraft:sand
execute if score #zs room matches 7 run setblock -34 200 -36 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock -30 200 -36 minecraft:seagrass
execute if score #zs room matches 7 run setblock -29 200 -37 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock -18 200 -27 minecraft:seagrass
execute if score #zs room matches 7 run setblock -17 200 -29 minecraft:seagrass
execute if score #zs room matches 7 run setblock -16 200 -28 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock -15 200 -35 minecraft:seagrass
execute if score #zs room matches 7 positioned -10 201 -30 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -9 201 -33 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned -55 202 -34 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned -50 201 -30 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned -42 201 -32 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -13 201 -32 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned -39 201 -31 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -51 201 -35 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned -44 201 -35 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned -59 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -36 201 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -56 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -56 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -57 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -54 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -24 203 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -6 201 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -25 203 -36 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -32 201 -38 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -23 202 -25 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -35 201 -30 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -47 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -3 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -34 201 -24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -58 201 -34 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -31 201 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -48 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -45 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -52 202 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -18 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -56 201 -24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -47 201 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -6 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -50 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 run setblock -46 209 -30 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -45 209 -31 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -45 209 -30 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -45 209 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -38 208 -28 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -38 208 -27 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -37 207 -34 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -37 208 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -37 208 -28 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -37 208 -27 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -36 207 -35 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -36 208 -29 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -36 208 -28 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -25 208 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -24 208 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned -12 201 -29 run function rlk:room/prop/fo_tree_b
return 8
