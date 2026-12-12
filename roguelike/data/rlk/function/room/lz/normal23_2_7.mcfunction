# 구역 건설 (normal23_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -20 -21 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -1 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -19 -21 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -19 -21 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -42 200 -7 -40 200 -6 minecraft:moss_block
execute if score #zs room matches 4 run fill -56 200 -16 -53 200 -15 minecraft:calcite
execute if score #zs room matches 4 run fill -47 200 -15 -45 200 -14 minecraft:moss_block
execute if score #zs room matches 4 run fill -35 200 -6 -34 200 -4 minecraft:gravel
execute if score #zs room matches 4 run fill -25 200 -16 -22 200 -15 minecraft:moss_block
execute if score #zs room matches 4 run fill -28 200 -8 -27 200 -6 minecraft:calcite
execute if score #zs room matches 4 run fill -33 200 -6 -32 200 -5 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -22 200 -15 -19 200 -12 minecraft:gravel
execute if score #zs room matches 4 run fill -60 203 -2 -60 205 -2 minecraft:calcite
execute if score #zs room matches 4 run fill -60 207 -5 -60 208 -5 minecraft:diorite
execute if score #zs room matches 4 run fill -60 202 -6 -60 205 -2 minecraft:prismarine
execute if score #zs room matches 4 run fill -60 209 -1 -60 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -51 210 -20 -46 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -56 201 -20 -53 201 -20 minecraft:diorite
execute if score #zs room matches 4 run fill -53 202 -20 -48 203 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -49 206 -20 -45 207 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -52 203 -20 -50 206 -20 minecraft:diorite
execute if score #zs room matches 4 run fill -46 202 -20 -41 202 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -59 210 -1 -55 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -52 209 -1 -50 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -1 -58 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -56 204 -1 -53 204 -1 minecraft:calcite
execute if score #zs room matches 4 run fill -56 204 -1 -55 206 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -29 205 -20 -26 208 -20 minecraft:prismarine
execute if score #zs room matches 4 run fill -40 210 -20 -39 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 -20 -35 210 -20 minecraft:diorite
execute if score #zs room matches 4 run fill -39 202 -20 -37 204 -20 minecraft:diorite
execute if score #zs room matches 4 run fill -24 210 -20 -21 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -23 210 -1 -22 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -26 204 -1 -21 207 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -38 207 -1 -34 207 -1 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -26 201 -1 -26 201 -1 minecraft:calcite
execute if score #zs room matches 4 run fill -21 210 -1 -21 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 203 -4 -1 205 -1 minecraft:calcite
execute if score #zs room matches 4 run fill -1 210 -14 -1 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 209 -9 -1 210 -6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -5 209 -20 -4 210 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -6 210 -20 -2 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -10 206 -20 -9 207 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -15 206 -20 -11 209 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -18 210 -1 -14 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 201 -1 -12 202 -1 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -12 205 -1 -10 207 -1 minecraft:calcite
execute if score #zs room matches 4 run fill -19 210 -1 -18 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -1 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -19 -41 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -20 -21 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -1 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -19 -21 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -15 201 -17 -14 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -16 -16 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -14 -5 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -13 -51 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -13 -13 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -13 -5 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -11 -54 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -11 -51 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 -10 -21 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -9 -52 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 -9 -24 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -9 -6 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 -8 -25 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -8 -21 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -8 -7 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -7 -14 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -7 -8 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -6 -17 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 -5 -26 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 -2 -24 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -2 -18 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -13 -6 201 -13 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 -13 -6 202 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -12 -12 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 -12 -12 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -12 -6 201 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -7 202 -12 -6 202 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -11 -52 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill -53 202 -11 -52 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -11 -7 201 -9 minecraft:dirt
execute if score #zs room matches 4 run fill -7 202 -11 -7 202 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -10 -8 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill -8 202 -10 -8 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -9 -9 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 -9 -9 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 -8 -22 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -23 202 -8 -22 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -8 -10 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -8 -10 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 -7 -24 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -24 202 -7 -24 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -7 -21 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -21 202 -7 -21 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -6 -18 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -20 202 -6 -18 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -2 -19 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -20 202 -2 -19 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -12 -11 202 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -11 203 -12 -11 203 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -12 -8 202 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -9 203 -12 -8 203 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -11 -8 202 -11 minecraft:dirt
execute if score #zs room matches 4 run fill -8 203 -11 -8 203 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -10 -11 202 -9 minecraft:dirt
execute if score #zs room matches 4 run fill -11 203 -10 -11 203 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -10 -9 202 -10 minecraft:dirt
execute if score #zs room matches 4 run fill -9 203 -10 -9 203 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -9 -10 202 -9 minecraft:dirt
execute if score #zs room matches 4 run fill -10 203 -9 -10 203 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -10 -37 206 -9 minecraft:calcite
execute if score #zs room matches 4 run fill -38 207 -10 -37 207 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -3 -32 206 -2 minecraft:calcite
execute if score #zs room matches 4 run fill -34 207 -3 -32 207 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -12 -10 207 -10 minecraft:calcite
execute if score #zs room matches 4 run fill -10 208 -12 -10 208 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -11 -11 207 -11 minecraft:calcite
execute if score #zs room matches 4 run fill -11 208 -11 -11 208 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -11 -9 207 -11 minecraft:calcite
execute if score #zs room matches 4 run fill -9 208 -11 -9 208 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -11 -5 207 -10 minecraft:calcite
execute if score #zs room matches 4 run fill -6 208 -11 -5 208 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -11 -2 207 -9 minecraft:calcite
execute if score #zs room matches 4 run fill -2 208 -11 -2 208 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -60 186 -20 -56 199 -10 minecraft:stone
execute if score #zs room matches 4 run fill -49 186 -20 -45 199 -14 minecraft:stone
execute if score #zs room matches 4 run fill -12 186 -20 -1 199 -16 minecraft:stone
execute if score #zs room matches 4 run fill -49 186 -12 -45 199 -7 minecraft:stone
execute if score #zs room matches 4 run fill -49 186 -5 -45 199 -1 minecraft:stone
execute if score #zs room matches 4 run fill -59 186 -19 -57 186 -11 minecraft:clay
execute if score #zs room matches 4 run fill -59 187 -19 -57 188 -11 minecraft:water
execute if score #zs room matches 4 run fill -59 189 -19 -57 201 -11 minecraft:air
execute if score #zs room matches 4 run fill -48 186 -19 -46 186 -15 minecraft:clay
execute if score #zs room matches 4 run fill -48 187 -19 -46 188 -15 minecraft:water
execute if score #zs room matches 4 run fill -48 189 -19 -46 201 -15 minecraft:air
execute if score #zs room matches 4 run fill -11 186 -19 -2 186 -17 minecraft:clay
execute if score #zs room matches 4 run fill -11 187 -19 -2 188 -17 minecraft:water
execute if score #zs room matches 4 run fill -11 189 -19 -2 201 -17 minecraft:air
execute if score #zs room matches 4 run fill -48 186 -11 -46 186 -8 minecraft:clay
execute if score #zs room matches 4 run fill -48 187 -11 -46 188 -8 minecraft:water
execute if score #zs room matches 4 run fill -48 189 -11 -46 201 -8 minecraft:air
execute if score #zs room matches 4 run fill -48 186 -4 -46 186 -2 minecraft:clay
execute if score #zs room matches 4 run fill -48 187 -4 -46 188 -2 minecraft:water
execute if score #zs room matches 4 run fill -48 189 -4 -46 201 -2 minecraft:air
execute if score #zs room matches 4 run fill -54 199 -19 -51 199 -16 minecraft:clay
execute if score #zs room matches 4 run fill -54 200 -19 -51 200 -16 minecraft:water
execute if score #zs room matches 4 run fill -24 199 -15 -24 199 -12 minecraft:clay
execute if score #zs room matches 4 run fill -24 200 -15 -24 200 -12 minecraft:water
execute if score #zs room matches 4 run fill -20 199 -15 -16 199 -8 minecraft:clay
execute if score #zs room matches 4 run fill -20 200 -15 -16 200 -8 minecraft:water
execute if score #zs room matches 4 run fill -25 199 -14 -25 199 -12 minecraft:clay
execute if score #zs room matches 4 run fill -25 200 -14 -25 200 -12 minecraft:water
execute if score #zs room matches 4 run fill -15 199 -14 -14 199 -12 minecraft:clay
execute if score #zs room matches 4 run fill -15 200 -14 -14 200 -12 minecraft:water
execute if score #zs room matches 4 run fill -15 199 -11 -15 199 -8 minecraft:clay
execute if score #zs room matches 4 run fill -15 200 -11 -15 200 -8 minecraft:water
execute if score #zs room matches 4 run fill -54 199 -8 -52 199 -7 minecraft:clay
execute if score #zs room matches 4 run fill -54 200 -8 -52 200 -7 minecraft:water
execute if score #zs room matches 4 run fill -40 199 -7 -39 199 -6 minecraft:clay
execute if score #zs room matches 4 run fill -40 200 -7 -39 200 -6 minecraft:water
execute if score #zs room matches 4 run fill -55 199 -6 -53 199 -6 minecraft:clay
execute if score #zs room matches 4 run fill -55 200 -6 -53 200 -6 minecraft:water
execute if score #zs room matches 4 run fill -38 199 -6 -38 199 -5 minecraft:clay
execute if score #zs room matches 4 run fill -38 200 -6 -38 200 -5 minecraft:water
execute if score #zs room matches 4 run fill -35 199 -6 -35 199 -5 minecraft:clay
execute if score #zs room matches 4 run fill -35 200 -6 -35 200 -5 minecraft:water
execute if score #zs room matches 4 run fill -56 199 -5 -54 199 -2 minecraft:clay
execute if score #zs room matches 4 run fill -56 200 -5 -54 200 -2 minecraft:water
execute if score #zs room matches 4 run fill -37 200 -6 -37 200 -5 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -36 200 -5 -36 200 -4 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -24 200 -16 -23 200 -16 minecraft:sand
execute if score #zs room matches 4 run fill -21 200 -16 -17 200 -16 minecraft:sand
execute if score #zs room matches 4 run fill -54 200 -15 -51 200 -15 minecraft:sand
execute if score #zs room matches 4 run fill -21 200 -15 -21 200 -11 minecraft:sand
execute if score #zs room matches 4 run fill -15 200 -15 -14 200 -15 minecraft:sand
execute if score #zs room matches 4 run fill -23 200 -14 -23 200 -12 minecraft:sand
execute if score #zs room matches 4 run fill -25 200 -11 -24 200 -11 minecraft:sand
execute if score #zs room matches 4 run fill -14 200 -11 -14 200 -8 minecraft:sand
execute if score #zs room matches 4 run setblock -56 200 -3 minecraft:seagrass
execute if score #zs room matches 4 run setblock -56 200 -2 minecraft:seagrass
execute if score #zs room matches 4 run setblock -53 200 -19 minecraft:seagrass
execute if score #zs room matches 4 run setblock -51 200 -18 minecraft:seagrass
execute if score #zs room matches 4 run setblock -35 200 -6 minecraft:seagrass
execute if score #zs room matches 4 run setblock -19 200 -14 minecraft:seagrass
execute if score #zs room matches 4 run setblock -18 200 -9 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -16 200 -13 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -16 200 -12 minecraft:seagrass
execute if score #zs room matches 4 run setblock -16 200 -8 minecraft:seagrass
execute if score #zs room matches 4 run setblock -15 200 -10 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock -15 200 -8 minecraft:seagrass
execute if score #zs room matches 5 positioned -8 203 -8 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -47 201 -14 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -13 201 -16 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned -43 201 -9 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -45 201 -12 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -56 201 -14 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -45 201 -15 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -41 201 -15 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned -54 202 -11 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -59 201 -8 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned -43 201 -19 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned -23 203 -5 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 9 positioned -48 201 -12 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -25 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -43 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -41 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -48 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -50 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -55 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -31 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -53 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -55 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -58 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -51 202 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -29 201 -9 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -49 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -29 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -53 203 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -43 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -24 203 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -31 201 -17 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -14 202 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -39 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -45 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -7 202 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -35 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -56 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -59 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -14 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -41 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 run setblock -38 208 -9 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -34 208 -2 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -33 208 -3 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -32 208 -2 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -10 209 -12 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -10 209 -11 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -10 209 -10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -9 209 -11 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -5 209 -10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -2 209 -10 minecraft:birch_leaves[persistent=true] keep
return 10
