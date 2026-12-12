# 구역 건설 (levelup9_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 0 -41 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 0 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -19 -22 208 -1 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -19 -22 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 0 -22 208 18 minecraft:air
execute if score #zs room matches 4 run fill -40 209 0 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -43 200 -19 -41 200 -16 minecraft:calcite
execute if score #zs room matches 5 run fill -24 200 4 -22 200 5 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -31 200 12 -28 200 15 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -58 200 10 -55 200 11 minecraft:gravel
execute if score #zs room matches 5 run fill -57 200 16 -54 200 17 minecraft:moss_block
execute if score #zs room matches 5 run fill -51 200 -7 -50 200 -5 minecraft:gravel
execute if score #zs room matches 5 run fill -31 200 -8 -29 200 -6 minecraft:moss_block
execute if score #zs room matches 5 run fill -27 200 -4 -26 200 -1 minecraft:gravel
execute if score #zs room matches 5 run fill -26 200 -7 -25 200 -6 minecraft:calcite
execute if score #zs room matches 5 run fill -47 200 -15 -46 200 -14 minecraft:gravel
execute if score #zs room matches 5 run fill -60 209 -6 -60 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 201 -10 -60 201 -8 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 207 -16 -60 207 -13 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 201 -20 -60 201 -20 minecraft:calcite
execute if score #zs room matches 5 run fill -60 210 -14 -60 210 -11 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -59 210 -20 -59 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -56 203 -20 -52 206 -20 minecraft:calcite
execute if score #zs room matches 5 run fill -43 203 -20 -43 205 -20 minecraft:diorite
execute if score #zs room matches 5 run fill -53 209 -20 -49 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 207 8 -60 209 13 minecraft:calcite
execute if score #zs room matches 5 run fill -60 210 15 -60 210 16 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 1 -60 210 4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 1 -60 210 4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 1 -60 210 2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 6 -60 210 6 minecraft:prismarine
execute if score #zs room matches 5 run fill -56 207 19 -53 210 19 minecraft:calcite
execute if score #zs room matches 5 run fill -46 210 19 -41 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -51 210 19 -50 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -51 209 19 -50 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -55 209 19 -51 210 19 minecraft:prismarine
execute if score #zs room matches 5 run fill -57 201 19 -52 201 19 minecraft:prismarine
execute if score #zs room matches 5 run fill -21 210 -7 -21 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 208 -17 -21 209 -14 minecraft:diorite
execute if score #zs room matches 5 run fill -21 209 -7 -21 210 -7 minecraft:calcite
execute if score #zs room matches 5 run fill -21 209 -12 -21 210 -7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 201 -13 -21 202 -11 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 203 -18 -21 203 -14 minecraft:diorite
execute if score #zs room matches 5 run fill -27 205 -20 -27 207 -20 minecraft:calcite
execute if score #zs room matches 5 run fill -39 209 -20 -35 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -30 202 -20 -27 204 -20 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -40 206 -20 -40 208 -20 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -40 210 -20 -37 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 205 5 -21 205 5 minecraft:calcite
execute if score #zs room matches 5 run fill -21 205 6 -21 207 9 minecraft:prismarine
execute if score #zs room matches 5 run fill -21 210 0 -21 210 5 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -26 208 19 -22 210 19 minecraft:diorite
execute if score #zs room matches 5 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -19 -41 210 -1 minecraft:air
execute if score #zs room matches 5 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -41 210 18 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -19 -22 210 -1 minecraft:air
execute if score #zs room matches 5 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 0 -22 210 18 minecraft:air
execute if score #zs room matches 5 run fill -36 201 -19 -34 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -19 -22 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -18 -37 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -18 -32 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -17 -39 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -17 -31 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -16 -38 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -16 -32 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -15 -57 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 -15 -40 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -15 -30 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -14 -48 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -13 -55 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -13 -48 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -12 -38 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -12 -32 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -11 -54 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -11 -37 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -11 -33 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -10 -55 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -10 -49 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -10 -34 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -8 -50 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 0 -30 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 1 -45 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 1 -32 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 2 -52 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 2 -33 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 2 -27 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 3 -53 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 3 -51 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 3 -45 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 3 -34 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 3 -26 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 4 -54 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 4 -27 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 5 -42 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 6 -41 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 6 -32 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 6 -28 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 7 -48 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 7 -41 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 7 -29 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 8 -47 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 8 -40 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 11 -41 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 12 -43 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 13 -44 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 13 -42 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -17 -34 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 -17 -34 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -16 -37 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -16 -37 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -16 -33 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 -16 -33 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -15 -38 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -15 -38 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -15 -32 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 -15 -32 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -13 -49 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 -13 -49 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -11 -49 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 -11 -49 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 2 -30 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 2 -30 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 3 -46 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 3 -46 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 3 -32 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 3 -32 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 3 -28 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 3 -28 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 4 -51 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 4 -51 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 5 -52 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 5 -52 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 5 -45 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill -45 202 5 -45 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 6 -44 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 6 -44 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 6 -29 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 6 -29 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 7 -46 201 7 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 7 -46 202 7 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 7 -43 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 7 -43 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 8 -46 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill -46 202 8 -46 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 8 -42 201 10 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 8 -42 202 10 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 18 -49 206 18 minecraft:calcite
execute if score #zs room matches 5 run fill -50 207 18 -49 207 18 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 18 -48 206 18 minecraft:diorite
execute if score #zs room matches 5 run fill -48 207 18 -48 207 18 minecraft:podzol
execute if score #zs room matches 5 run fill -28 186 -20 -24 199 -8 minecraft:stone
execute if score #zs room matches 5 run fill -28 186 -6 -24 199 0 minecraft:stone
execute if score #zs room matches 5 run fill -55 186 9 -49 199 14 minecraft:stone
execute if score #zs room matches 5 run fill -27 186 -19 -25 186 -9 minecraft:clay
execute if score #zs room matches 5 run fill -27 187 -19 -25 188 -9 minecraft:water
execute if score #zs room matches 5 run fill -27 189 -19 -25 201 -9 minecraft:air
execute if score #zs room matches 5 run fill -27 186 -5 -25 186 -1 minecraft:clay
execute if score #zs room matches 5 run fill -27 187 -5 -25 188 -1 minecraft:water
execute if score #zs room matches 5 run fill -27 189 -5 -25 201 -1 minecraft:air
execute if score #zs room matches 5 run fill -54 186 10 -50 186 13 minecraft:clay
execute if score #zs room matches 5 run fill -54 187 10 -50 188 13 minecraft:water
execute if score #zs room matches 5 run fill -54 189 10 -50 201 13 minecraft:air
execute if score #zs room matches 5 run fill -47 199 -14 -45 199 -13 minecraft:clay
execute if score #zs room matches 6 run fill -47 200 -14 -45 200 -13 minecraft:water
execute if score #zs room matches 6 run fill -47 199 -12 -46 199 -11 minecraft:clay
execute if score #zs room matches 6 run fill -47 200 -12 -46 200 -11 minecraft:water
execute if score #zs room matches 6 run fill -36 199 -8 -35 199 -7 minecraft:clay
execute if score #zs room matches 6 run fill -36 200 -8 -35 200 -7 minecraft:water
execute if score #zs room matches 6 run fill -34 199 -7 -30 199 -1 minecraft:clay
execute if score #zs room matches 6 run fill -34 200 -7 -30 200 -1 minecraft:water
execute if score #zs room matches 6 run fill -35 199 -6 -35 199 5 minecraft:clay
execute if score #zs room matches 6 run fill -35 200 -6 -35 200 5 minecraft:water
execute if score #zs room matches 6 run fill -57 199 0 -46 199 0 minecraft:clay
execute if score #zs room matches 6 run fill -57 200 0 -46 200 0 minecraft:water
execute if score #zs room matches 6 run fill -34 199 0 -33 199 1 minecraft:clay
execute if score #zs room matches 6 run fill -34 200 0 -33 200 1 minecraft:water
execute if score #zs room matches 6 run fill -57 199 1 -52 199 1 minecraft:clay
execute if score #zs room matches 6 run fill -57 200 1 -52 200 1 minecraft:water
execute if score #zs room matches 6 run fill -57 199 2 -53 199 2 minecraft:clay
execute if score #zs room matches 6 run fill -57 200 2 -53 200 2 minecraft:water
execute if score #zs room matches 6 run fill -34 199 2 -34 199 2 minecraft:clay
execute if score #zs room matches 6 run fill -34 200 2 -34 200 2 minecraft:water
execute if score #zs room matches 6 run fill -57 199 3 -54 199 3 minecraft:clay
execute if score #zs room matches 6 run fill -57 200 3 -54 200 3 minecraft:water
execute if score #zs room matches 6 run fill -56 199 6 -55 199 7 minecraft:clay
execute if score #zs room matches 6 run fill -56 200 6 -55 200 7 minecraft:water
execute if score #zs room matches 6 run fill -33 199 9 -32 199 12 minecraft:clay
execute if score #zs room matches 6 run fill -33 200 9 -32 200 12 minecraft:water
execute if score #zs room matches 6 run fill -34 199 13 -33 199 14 minecraft:clay
execute if score #zs room matches 6 run fill -34 200 13 -33 200 14 minecraft:water
execute if score #zs room matches 6 run fill -34 199 18 -33 199 18 minecraft:clay
execute if score #zs room matches 6 run fill -34 200 18 -33 200 18 minecraft:water
execute if score #zs room matches 6 run fill -56 200 4 -55 200 4 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -57 200 5 -56 200 5 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -34 200 15 -33 200 15 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -33 200 16 -32 200 17 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -44 200 -15 -44 200 -15 minecraft:sand
execute if score #zs room matches 6 run fill -44 200 -13 -44 200 -12 minecraft:sand
execute if score #zs room matches 6 run fill -45 200 -12 -45 200 -10 minecraft:sand
execute if score #zs room matches 6 run fill -34 200 -8 -30 200 -8 minecraft:sand
execute if score #zs room matches 6 run fill -36 200 -6 -36 200 -5 minecraft:sand
execute if score #zs room matches 6 run fill -58 200 -1 -45 200 -1 minecraft:sand
execute if score #zs room matches 6 run fill -58 200 0 -58 200 4 minecraft:sand
execute if score #zs room matches 6 run fill -45 200 0 -45 200 0 minecraft:sand
execute if score #zs room matches 6 run fill -32 200 0 -32 200 0 minecraft:sand
execute if score #zs room matches 6 run fill -57 200 4 -57 200 4 minecraft:sand
execute if score #zs room matches 6 run fill -36 200 5 -36 200 6 minecraft:sand
execute if score #zs room matches 6 run fill -35 200 6 -34 200 6 minecraft:sand
execute if score #zs room matches 6 run setblock -57 200 0 minecraft:seagrass
execute if score #zs room matches 6 run setblock -57 200 1 minecraft:seagrass
execute if score #zs room matches 6 run setblock -56 200 0 minecraft:seagrass
execute if score #zs room matches 6 run setblock -55 200 0 minecraft:seagrass
execute if score #zs room matches 6 run setblock -54 200 0 minecraft:seagrass
execute if score #zs room matches 6 run setblock -46 200 -11 minecraft:seagrass
execute if score #zs room matches 6 run setblock -35 200 -8 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock -35 200 -3 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock -34 200 -3 minecraft:seagrass
execute if score #zs room matches 6 run setblock -33 200 -3 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock -33 200 0 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock -33 200 10 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock -33 200 11 minecraft:seagrass
execute if score #zs room matches 6 run setblock -32 200 -6 minecraft:seagrass
execute if score #zs room matches 6 run setblock -32 200 11 minecraft:seagrass
execute if score #zs room matches 6 run setblock -32 200 12 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock -30 200 -6 minecraft:seagrass
execute if score #zs room matches 6 run setblock -30 200 -1 minecraft:seagrass
execute if score #zs room matches 7 positioned -31 201 -19 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 8 positioned -59 201 -14 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -24 201 -19 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 9 positioned -42 201 -8 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -36 203 -13 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned -32 203 4 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned -53 201 -7 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 9 positioned -28 201 10 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 9 positioned -42 202 6 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned -51 201 9 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -44 201 -7 run function rlk:room/prop/fo_tree_c
execute if score #zs room matches 9 positioned -36 201 12 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned -50 201 -3 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned -59 201 -8 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -45 201 -4 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -57 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -47 203 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -53 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -55 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -51 202 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -59 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -35 203 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -47 202 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -41 201 0 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -56 201 -5 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -44 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -24 201 -6 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -54 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -40 202 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -55 202 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -42 202 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -26 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -58 201 18 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -27 201 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -26 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -37 201 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -51 203 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -37 201 -6 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -56 201 5 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -29 201 1 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -27 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -32 202 -18 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -47 203 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -42 203 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -38 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -22 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -46 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -55 201 13 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -42 202 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -26 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 run setblock -50 208 18 minecraft:short_grass keep
execute if score #zs room matches 10 positioned -37 201 14 run function rlk:room/prop/fo_tree
execute if score #zs room matches 10 positioned -36 201 14 run function rlk:room/prop/fo_flower
return 10
