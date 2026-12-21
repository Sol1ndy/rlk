# 구역 건설 (levelup2_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -60 -21 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -59 -21 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -59 -21 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -40 -22 208 -21 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -40 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 5 run fill -20 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -15 200 -56 -12 200 -54 minecraft:moss_block
execute if score #zs room matches 5 run fill -36 200 -8 -34 200 -6 minecraft:gravel
execute if score #zs room matches 5 run fill -31 200 -59 -28 200 -58 minecraft:gravel
execute if score #zs room matches 5 run fill -33 200 -13 -32 200 -12 minecraft:gravel
execute if score #zs room matches 5 run fill -24 200 -48 -22 200 -45 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -19 200 -56 -17 200 -53 minecraft:calcite
execute if score #zs room matches 5 run fill -29 200 -18 -28 200 -17 minecraft:gravel
execute if score #zs room matches 5 run fill -29 200 -48 -25 200 -47 minecraft:calcite
execute if score #zs room matches 5 run fill -34 200 -58 -30 200 -55 minecraft:calcite
execute if score #zs room matches 5 run fill -40 201 -52 -40 204 -48 minecraft:calcite
execute if score #zs room matches 5 run fill -40 209 -60 -40 210 -58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 201 -59 -40 203 -54 minecraft:calcite
execute if score #zs room matches 5 run fill -40 204 -54 -40 206 -54 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 209 -57 -40 210 -57 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -33 201 -60 -31 202 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -27 201 -60 -27 203 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -40 208 -60 -36 210 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -33 205 -60 -31 208 -60 minecraft:diorite
execute if score #zs room matches 5 run fill -36 209 -60 -31 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 210 -30 -40 210 -29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 206 -35 -40 209 -33 minecraft:calcite
execute if score #zs room matches 5 run fill -40 210 -35 -40 210 -33 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 -22 -40 209 -22 minecraft:calcite
execute if score #zs room matches 5 run fill -40 201 -34 -40 203 -32 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 207 -31 -21 209 -26 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 209 -23 -21 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 205 -18 -40 205 -16 minecraft:diorite
execute if score #zs room matches 5 run fill -40 202 -10 -40 205 -6 minecraft:prismarine
execute if score #zs room matches 5 run fill -40 201 -12 -40 202 -8 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 209 -15 -40 210 -12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 210 -11 -40 210 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 209 -13 -21 210 -9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 -19 -21 210 -18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 -16 -21 210 -11 minecraft:diorite
execute if score #zs room matches 5 run fill -39 204 -1 -34 204 -1 minecraft:prismarine
execute if score #zs room matches 5 run fill -30 210 -1 -26 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -30 201 -1 -28 201 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -29 202 -1 -24 202 -1 minecraft:diorite
execute if score #zs room matches 5 run fill -35 210 -1 -31 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -35 206 -1 -35 209 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 204 -56 -1 204 -54 minecraft:calcite
execute if score #zs room matches 5 run fill -1 206 -58 -1 206 -55 minecraft:diorite
execute if score #zs room matches 5 run fill -1 209 -46 -1 210 -43 minecraft:calcite
execute if score #zs room matches 5 run fill -1 209 -57 -1 210 -56 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -6 207 -60 -4 207 -60 minecraft:prismarine
execute if score #zs room matches 5 run fill -14 207 -60 -14 207 -60 minecraft:diorite
execute if score #zs room matches 5 run fill -8 209 -60 -8 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -6 206 -41 -4 208 -41 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -6 203 -41 -2 203 -41 minecraft:calcite
execute if score #zs room matches 5 run fill -18 210 -41 -16 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -10 209 -41 -6 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -17 210 -41 -15 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -19 203 -41 -19 206 -41 minecraft:calcite
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -21 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -22 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 5 run fill -18 201 -59 -18 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -59 -12 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -57 -13 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -54 -35 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -52 -35 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -52 -10 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -51 -11 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -51 -8 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -50 -9 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -46 -12 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -45 -33 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -45 -10 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -44 -33 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -44 -10 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -43 -34 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -42 -39 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -42 -35 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -41 -36 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -30 -33 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -29 -31 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -28 -34 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -28 -30 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -27 -31 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -26 -29 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -23 -35 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -23 -31 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -22 -36 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -22 -32 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -21 -33 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -20 -33 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -8 -37 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -59 -13 201 -58 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -59 -13 202 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -52 -36 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 -52 -36 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -50 -10 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -50 -10 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -46 -11 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 -46 -11 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -45 -35 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -45 -35 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -44 -34 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -44 -34 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -42 -36 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -42 -36 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -28 -33 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 -28 -33 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -27 -32 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 -27 -32 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -26 -31 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 -26 -31 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -23 -33 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -23 -33 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -22 -35 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -22 -35 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -57 -7 205 -56 minecraft:calcite
execute if score #zs room matches 5 run fill -8 206 -57 -7 206 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -56 -9 205 -55 minecraft:calcite
execute if score #zs room matches 5 run fill -9 206 -56 -9 206 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -55 -8 205 -55 minecraft:calcite
execute if score #zs room matches 5 run fill -8 206 -55 -8 206 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -7 -26 205 -7 minecraft:calcite
execute if score #zs room matches 5 run fill -26 206 -7 -26 206 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -21 -38 205 -19 minecraft:diorite
execute if score #zs room matches 5 run fill -39 206 -21 -38 206 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -6 -25 205 -6 minecraft:diorite
execute if score #zs room matches 5 run fill -27 206 -6 -25 206 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -5 -26 205 -5 minecraft:diorite
execute if score #zs room matches 5 run fill -26 206 -5 -26 206 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -25 -32 207 -25 minecraft:calcite
execute if score #zs room matches 5 run fill -32 208 -25 -32 208 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -16 -35 207 -14 minecraft:calcite
execute if score #zs room matches 5 run fill -35 208 -16 -35 208 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -15 -36 207 -15 minecraft:calcite
execute if score #zs room matches 5 run fill -36 208 -15 -36 208 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -15 -34 207 -15 minecraft:calcite
execute if score #zs room matches 5 run fill -34 208 -15 -34 208 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -24 -31 207 -24 minecraft:diorite
execute if score #zs room matches 5 run fill -33 208 -24 -31 208 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -23 -32 207 -23 minecraft:diorite
execute if score #zs room matches 5 run fill -32 208 -23 -32 208 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -21 186 -55 -13 199 -48 minecraft:stone
execute if score #zs room matches 5 run fill -35 186 -10 -31 199 -1 minecraft:stone
execute if score #zs room matches 6 run fill -20 186 -54 -14 186 -49 minecraft:clay
execute if score #zs room matches 7 run fill -20 187 -54 -14 188 -49 minecraft:water
execute if score #zs room matches 8 run fill -20 189 -54 -14 201 -49 minecraft:air
execute if score #zs room matches 8 run fill -34 186 -9 -32 186 -2 minecraft:clay
execute if score #zs room matches 8 run fill -34 187 -9 -32 188 -2 minecraft:water
execute if score #zs room matches 8 run fill -34 189 -9 -32 201 -2 minecraft:air
execute if score #zs room matches 9 run fill -20 199 -46 -16 199 -45 minecraft:clay
execute if score #zs room matches 9 run fill -20 200 -46 -16 200 -45 minecraft:water
execute if score #zs room matches 9 run fill -31 199 -45 -27 199 -43 minecraft:clay
execute if score #zs room matches 9 run fill -31 200 -45 -27 200 -43 minecraft:water
execute if score #zs room matches 9 run fill -30 199 -42 -28 199 -36 minecraft:clay
execute if score #zs room matches 9 run fill -30 200 -42 -28 200 -36 minecraft:water
execute if score #zs room matches 9 run fill -39 199 -40 -31 199 -39 minecraft:clay
execute if score #zs room matches 9 run fill -39 200 -40 -31 200 -39 minecraft:water
execute if score #zs room matches 9 run fill -27 199 -40 -26 199 -37 minecraft:clay
execute if score #zs room matches 9 run fill -27 200 -40 -26 200 -37 minecraft:water
execute if score #zs room matches 9 run fill -36 199 -38 -31 199 -38 minecraft:clay
execute if score #zs room matches 9 run fill -36 200 -38 -31 200 -38 minecraft:water
execute if score #zs room matches 9 run fill -35 199 -37 -31 199 -36 minecraft:clay
execute if score #zs room matches 9 run fill -35 200 -37 -31 200 -36 minecraft:water
execute if score #zs room matches 9 run fill -27 199 -36 -27 199 -36 minecraft:clay
execute if score #zs room matches 9 run fill -27 200 -36 -27 200 -36 minecraft:water
execute if score #zs room matches 9 run fill -35 199 -35 -32 199 -35 minecraft:clay
execute if score #zs room matches 9 run fill -35 200 -35 -32 200 -35 minecraft:water
execute if score #zs room matches 9 run fill -28 199 -20 -26 199 -20 minecraft:clay
execute if score #zs room matches 9 run fill -28 200 -20 -26 200 -20 minecraft:water
execute if score #zs room matches 9 run fill -27 199 -19 -25 199 -14 minecraft:clay
execute if score #zs room matches 9 run fill -27 200 -19 -25 200 -14 minecraft:water
execute if score #zs room matches 9 run fill -28 199 -13 -26 199 -12 minecraft:clay
execute if score #zs room matches 9 run fill -28 200 -13 -26 200 -12 minecraft:water
execute if score #zs room matches 9 run fill -29 199 -11 -27 199 -11 minecraft:clay
execute if score #zs room matches 9 run fill -29 200 -11 -27 200 -11 minecraft:water
execute if score #zs room matches 9 run fill -21 200 -46 -21 200 -44 minecraft:sand
execute if score #zs room matches 9 run fill -15 200 -46 -15 200 -44 minecraft:sand
execute if score #zs room matches 9 run fill -32 200 -45 -32 200 -45 minecraft:sand
execute if score #zs room matches 9 run fill -26 200 -45 -26 200 -43 minecraft:sand
execute if score #zs room matches 9 run fill -20 200 -44 -16 200 -44 minecraft:sand
execute if score #zs room matches 9 run fill -32 200 -42 -31 200 -41 minecraft:sand
execute if score #zs room matches 9 run fill -27 200 -42 -27 200 -41 minecraft:sand
execute if score #zs room matches 9 run fill -34 200 -41 -33 200 -41 minecraft:sand
execute if score #zs room matches 9 run fill -26 200 -41 -25 200 -41 minecraft:sand
execute if score #zs room matches 9 run fill -25 200 -40 -25 200 -37 minecraft:sand
execute if score #zs room matches 9 run fill -31 200 -35 -27 200 -35 minecraft:sand
execute if score #zs room matches 9 run setblock -39 200 -40 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock -38 200 -39 minecraft:seagrass
execute if score #zs room matches 9 run setblock -35 200 -36 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock -33 200 -38 minecraft:seagrass
execute if score #zs room matches 9 run setblock -31 200 -39 minecraft:seagrass
execute if score #zs room matches 9 run setblock -29 200 -44 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock -29 200 -39 minecraft:seagrass
execute if score #zs room matches 9 run setblock -29 200 -36 minecraft:seagrass
execute if score #zs room matches 9 run setblock -28 200 -11 minecraft:seagrass
execute if score #zs room matches 9 run setblock -27 200 -38 minecraft:seagrass
execute if score #zs room matches 9 run setblock -27 200 -18 minecraft:seagrass
execute if score #zs room matches 9 run setblock -26 200 -40 minecraft:seagrass
execute if score #zs room matches 9 run setblock -26 200 -37 minecraft:seagrass
execute if score #zs room matches 9 run setblock -26 200 -14 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 9 run setblock -26 200 -12 minecraft:seagrass
execute if score #zs room matches 9 run setblock -16 200 -46 minecraft:seagrass
execute if score #zs room matches 9 positioned -16 203 -59 run function rlk:room/prop/fo_bench
execute if score #zs room matches 9 positioned -35 201 -19 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 9 positioned -33 201 -59 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 9 positioned -26 201 -56 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -37 202 -23 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -35 201 -32 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -3 201 -43 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned -36 201 -29 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -24 201 -11 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -22 201 -13 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -21 201 -50 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned -31 201 -30 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -23 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -34 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -34 202 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -34 202 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -10 202 -44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -28 201 -56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -34 201 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -27 201 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -33 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -34 201 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -39 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -24 201 -44 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -29 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -13 202 -46 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -37 201 -24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -22 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -31 201 -55 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -25 201 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -33 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -22 201 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -33 201 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -24 201 -56 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -22 201 -54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -36 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -24 201 -9 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -30 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -22 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -26 201 -57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -15 201 -53 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -15 201 -52 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -14 201 -48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 run setblock -39 207 -20 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -39 207 -19 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -38 207 -21 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -38 207 -20 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -38 207 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -36 209 -15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -35 209 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -35 209 -15 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -35 209 -14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -33 209 -24 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -32 209 -25 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -32 209 -23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -26 207 -7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -26 207 -6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -26 207 -5 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -25 207 -6 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -9 207 -55 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -8 207 -57 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -8 207 -55 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -7 207 -57 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -7 207 -56 minecraft:short_grass keep
execute if score #zs room matches 10 positioned -25 201 -53 run function rlk:room/prop/fo_tree
execute if score #zs room matches 10 positioned -24 201 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -22 201 -48 run function rlk:room/prop/p_grass
return 10
