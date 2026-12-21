# 구역 건설 (normal16_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -40 -1 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 11 200 -21 14 200 -19 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -18 200 -56 -15 200 -55 minecraft:gravel
execute if score #zs room matches 5 run fill -13 200 -23 -10 200 -22 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 9 200 -38 12 200 -35 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -6 200 -49 -5 200 -46 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 5 200 -21 8 200 -18 minecraft:calcite
execute if score #zs room matches 5 run fill -10 200 -35 -7 200 -34 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 12 200 -34 15 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 14 200 -11 16 200 -10 minecraft:calcite
execute if score #zs room matches 5 run fill -20 207 -52 -20 209 -51 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 209 -57 -20 210 -54 minecraft:prismarine
execute if score #zs room matches 5 run fill -20 208 -57 -20 210 -53 minecraft:diorite
execute if score #zs room matches 5 run fill -20 210 -54 -20 210 -50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 206 -56 -1 207 -56 minecraft:diorite
execute if score #zs room matches 5 run fill -1 208 -44 -1 210 -41 minecraft:calcite
execute if score #zs room matches 5 run fill -1 206 -50 -1 207 -46 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 210 -58 -1 210 -53 minecraft:diorite
execute if score #zs room matches 5 run fill -1 207 -42 -1 210 -42 minecraft:moss_block
execute if score #zs room matches 5 run fill -12 206 -60 -12 207 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -7 210 -60 -3 210 -60 minecraft:diorite
execute if score #zs room matches 5 run fill -14 210 -60 -9 210 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill -6 210 -60 -2 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 209 -25 -20 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 207 -27 -20 210 -27 minecraft:prismarine
execute if score #zs room matches 5 run fill -20 205 -32 -20 205 -27 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 209 -38 -20 210 -37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 201 -35 -20 203 -32 minecraft:calcite
execute if score #zs room matches 5 run fill -20 208 -34 -20 208 -33 minecraft:diorite
execute if score #zs room matches 5 run fill -11 204 -21 -9 204 -21 minecraft:diorite
execute if score #zs room matches 5 run fill -11 203 -21 -8 206 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -12 209 -21 -12 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -7 207 -21 -2 210 -21 minecraft:calcite
execute if score #zs room matches 5 run fill 19 204 -28 19 206 -24 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 209 -37 19 210 -36 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 201 -37 19 201 -32 minecraft:calcite
execute if score #zs room matches 5 run fill 19 201 -26 19 202 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 10 203 -40 12 205 -40 minecraft:diorite
execute if score #zs room matches 5 run fill 15 201 -40 18 202 -40 minecraft:diorite
execute if score #zs room matches 5 run fill 0 208 -12 0 210 -12 minecraft:diorite
execute if score #zs room matches 5 run fill 0 210 -13 0 210 -11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 -9 0 210 -8 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 201 -11 19 202 -7 minecraft:prismarine
execute if score #zs room matches 5 run fill 19 210 -9 19 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 210 -5 19 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 9 209 -1 10 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 6 run fill 6 209 -1 6 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 6 run fill 13 209 -1 18 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 6 run fill 3 209 -1 4 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 6 run fill 2 201 -1 2 203 -1 minecraft:diorite
execute if score #zs room matches 6 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 6 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -40 -1 210 -22 minecraft:air
execute if score #zs room matches 6 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 0 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 6 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 6 run fill -9 201 -46 -9 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -45 -10 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -45 -7 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -44 -11 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -44 -6 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -43 -12 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 -43 -6 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -42 -16 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -42 -12 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 -42 -5 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -41 -18 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -41 -12 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -40 -11 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -40 -7 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -39 -19 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -39 -8 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -38 -18 201 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -38 -12 201 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 -38 -9 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -36 -16 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -36 -13 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -35 -15 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -33 4 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 0 201 -32 3 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -32 6 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 -31 2 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -31 7 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 -30 -2 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -30 3 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -30 5 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -30 8 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -29 4 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -28 9 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 -26 -3 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 0 201 -22 2 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -21 2 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -17 10 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 -16 12 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 -15 13 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -13 8 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -10 8 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -8 8 201 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -7 8 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 -4 16 201 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 -2 15 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -44 -8 201 -40 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 -44 -8 202 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -43 -11 201 -41 minecraft:dirt
execute if score #zs room matches 6 run fill -11 202 -43 -11 202 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -43 -7 201 -41 minecraft:dirt
execute if score #zs room matches 6 run fill -7 202 -43 -7 202 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -42 -15 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 -42 -15 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -41 -16 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -17 202 -41 -16 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -41 -13 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -14 202 -41 -13 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -39 -18 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill -18 202 -39 -18 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -39 -12 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill -12 202 -39 -12 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -51 -2 205 -46 minecraft:calcite
execute if score #zs room matches 6 run fill -4 206 -51 -2 206 -46 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -39 2 205 -39 minecraft:calcite
execute if score #zs room matches 6 run fill 2 206 -39 2 206 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -38 4 205 -37 minecraft:calcite
execute if score #zs room matches 6 run fill 3 206 -38 4 206 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -39 4 205 -39 minecraft:diorite
execute if score #zs room matches 6 run fill 3 206 -39 4 206 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -38 2 205 -37 minecraft:diorite
execute if score #zs room matches 6 run fill 2 206 -38 2 206 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -32 4 206 -30 minecraft:calcite
execute if score #zs room matches 6 run fill 4 207 -32 4 207 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -31 3 206 -31 minecraft:calcite
execute if score #zs room matches 6 run fill 3 207 -31 3 207 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -31 5 206 -31 minecraft:calcite
execute if score #zs room matches 6 run fill 5 207 -31 5 207 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -4 8 206 -2 minecraft:calcite
execute if score #zs room matches 6 run fill 6 207 -4 8 207 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -4 5 206 -2 minecraft:diorite
execute if score #zs room matches 6 run fill 5 207 -4 5 207 -2 minecraft:podzol
execute if score #zs room matches 7 run fill -13 201 -51 -13 207 -51 minecraft:calcite
execute if score #zs room matches 7 run fill -13 208 -51 -13 208 -51 minecraft:podzol
execute if score #zs room matches 7 run fill -12 201 -50 -12 207 -50 minecraft:calcite
execute if score #zs room matches 7 run fill -12 208 -50 -12 208 -50 minecraft:podzol
execute if score #zs room matches 7 run fill -15 201 -45 -14 207 -44 minecraft:calcite
execute if score #zs room matches 7 run fill -15 208 -45 -14 208 -44 minecraft:podzol
execute if score #zs room matches 7 run fill 5 201 -6 6 207 -5 minecraft:calcite
execute if score #zs room matches 7 run fill 5 208 -6 6 208 -5 minecraft:podzol
execute if score #zs room matches 7 run fill -14 201 -50 -13 207 -50 minecraft:diorite
execute if score #zs room matches 7 run fill -14 208 -50 -13 208 -50 minecraft:podzol
execute if score #zs room matches 7 run fill -13 201 -49 -13 207 -49 minecraft:diorite
execute if score #zs room matches 7 run fill -13 208 -49 -13 208 -49 minecraft:podzol
execute if score #zs room matches 7 run fill -12 199 -59 -11 199 -58 minecraft:clay
execute if score #zs room matches 7 run fill -12 200 -59 -11 200 -58 minecraft:water
execute if score #zs room matches 7 run fill -13 199 -55 -12 199 -55 minecraft:clay
execute if score #zs room matches 7 run fill -13 200 -55 -12 200 -55 minecraft:water
execute if score #zs room matches 7 run fill -12 199 -54 -11 199 -53 minecraft:clay
execute if score #zs room matches 7 run fill -12 200 -54 -11 200 -53 minecraft:water
execute if score #zs room matches 7 run fill -5 199 -40 -3 199 -34 minecraft:clay
execute if score #zs room matches 7 run fill -5 200 -40 -3 200 -34 minecraft:water
execute if score #zs room matches 7 run fill 12 199 -39 14 199 -35 minecraft:clay
execute if score #zs room matches 7 run fill 12 200 -39 14 200 -35 minecraft:water
execute if score #zs room matches 7 run fill -2 199 -37 -1 199 -32 minecraft:clay
execute if score #zs room matches 7 run fill -2 200 -37 -1 200 -32 minecraft:water
execute if score #zs room matches 7 run fill -11 199 -36 -9 199 -35 minecraft:clay
execute if score #zs room matches 7 run fill -11 200 -36 -9 200 -35 minecraft:water
execute if score #zs room matches 7 run fill -6 199 -36 -6 199 -35 minecraft:clay
execute if score #zs room matches 7 run fill -6 200 -36 -6 200 -35 minecraft:water
execute if score #zs room matches 7 run fill 13 199 -34 15 199 -32 minecraft:clay
execute if score #zs room matches 7 run fill 13 200 -34 15 200 -32 minecraft:water
execute if score #zs room matches 7 run fill 14 199 -31 16 199 -27 minecraft:clay
execute if score #zs room matches 7 run fill 14 200 -31 16 200 -27 minecraft:water
execute if score #zs room matches 7 run fill 9 199 -26 15 199 -24 minecraft:clay
execute if score #zs room matches 7 run fill 9 200 -26 15 200 -24 minecraft:water
execute if score #zs room matches 7 run fill 13 199 -23 15 199 -21 minecraft:clay
execute if score #zs room matches 7 run fill 13 200 -23 15 200 -21 minecraft:water
execute if score #zs room matches 7 run fill 7 199 -20 8 199 -17 minecraft:clay
execute if score #zs room matches 7 run fill 7 200 -20 8 200 -17 minecraft:water
execute if score #zs room matches 7 run fill 13 199 -18 18 199 -17 minecraft:clay
execute if score #zs room matches 7 run fill 13 200 -18 18 200 -17 minecraft:water
execute if score #zs room matches 7 run fill 6 199 -16 7 199 -15 minecraft:clay
execute if score #zs room matches 7 run fill 6 200 -16 7 200 -15 minecraft:water
execute if score #zs room matches 7 run fill 5 199 -14 6 199 -14 minecraft:clay
execute if score #zs room matches 7 run fill 5 200 -14 6 200 -14 minecraft:water
execute if score #zs room matches 7 run fill -12 200 -57 -11 200 -56 minecraft:spruce_planks
execute if score #zs room matches 7 run fill -6 200 -38 -6 200 -37 minecraft:sand
execute if score #zs room matches 7 run fill -2 200 -38 0 200 -38 minecraft:sand
execute if score #zs room matches 7 run fill -10 200 -37 -10 200 -37 minecraft:sand
execute if score #zs room matches 7 run fill -7 200 -37 -7 200 -35 minecraft:sand
execute if score #zs room matches 7 run fill 0 200 -37 0 200 -33 minecraft:sand
execute if score #zs room matches 7 run fill -12 200 -35 -12 200 -35 minecraft:sand
execute if score #zs room matches 7 run fill -2 200 -31 -2 200 -31 minecraft:sand
execute if score #zs room matches 7 run fill 8 200 -27 8 200 -25 minecraft:sand
execute if score #zs room matches 7 run fill 10 200 -27 13 200 -27 minecraft:sand
execute if score #zs room matches 7 run fill 8 200 -23 8 200 -23 minecraft:sand
execute if score #zs room matches 7 run fill 10 200 -23 12 200 -23 minecraft:sand
execute if score #zs room matches 7 run fill 12 200 -19 18 200 -19 minecraft:sand
execute if score #zs room matches 7 run fill 12 200 -18 12 200 -17 minecraft:sand
execute if score #zs room matches 7 run fill 13 200 -16 13 200 -16 minecraft:sand
execute if score #zs room matches 7 run setblock -12 200 -58 minecraft:seagrass
execute if score #zs room matches 7 run setblock -11 200 -35 minecraft:seagrass
execute if score #zs room matches 7 run setblock -10 200 -35 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock -6 200 -35 minecraft:seagrass
execute if score #zs room matches 7 run setblock -5 200 -37 minecraft:seagrass
execute if score #zs room matches 7 run setblock -5 200 -36 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock -5 200 -34 minecraft:seagrass
execute if score #zs room matches 7 run setblock -4 200 -40 minecraft:seagrass
execute if score #zs room matches 7 run setblock -3 200 -37 minecraft:seagrass
execute if score #zs room matches 7 run setblock -3 200 -35 minecraft:seagrass
execute if score #zs room matches 7 run setblock -3 200 -34 minecraft:seagrass
execute if score #zs room matches 7 run setblock -2 200 -35 minecraft:seagrass
execute if score #zs room matches 7 run setblock 7 200 -19 minecraft:seagrass
execute if score #zs room matches 7 run setblock 12 200 -39 minecraft:seagrass
execute if score #zs room matches 7 run setblock 13 200 -38 minecraft:seagrass
execute if score #zs room matches 7 run setblock 13 200 -36 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock 13 200 -34 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 7 run setblock 13 200 -25 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 7 run setblock 13 200 -17 minecraft:seagrass
execute if score #zs room matches 7 run setblock 14 200 -31 minecraft:seagrass
execute if score #zs room matches 7 run setblock 14 200 -30 minecraft:seagrass
execute if score #zs room matches 7 run setblock 14 200 -28 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock 14 200 -26 minecraft:seagrass
execute if score #zs room matches 7 run setblock 15 200 -34 minecraft:seagrass
execute if score #zs room matches 7 run setblock 15 200 -29 minecraft:seagrass
execute if score #zs room matches 7 run setblock 15 200 -25 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 7 run setblock 16 200 -31 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock 18 200 -18 minecraft:seagrass
execute if score #zs room matches 7 positioned -7 201 -59 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned -1 202 -26 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned 3 202 -25 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -17 203 -37 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -11 202 -39 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned -18 201 -57 run function rlk:room/prop/fo_bench
execute if score #zs room matches 7 positioned -19 201 -26 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned 10 202 -15 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned 2 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -16 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 9 202 -4 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -10 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -7 203 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -11 201 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 10 201 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 1 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -18 201 -58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -18 201 -58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -11 201 -52 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 5 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 18 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 8 202 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -13 201 -46 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 17 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -7 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -5 201 -24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -10 201 -57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -10 201 -58 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -14 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -7 201 -49 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 5 202 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 3 202 -24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -15 201 -57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 3 201 -2 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -8 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -7 201 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 10 202 -4 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -5 201 -49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 16 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -9 201 -23 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -8 203 -42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 14 201 -10 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 7 201 -23 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 run setblock -15 209 -44 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -14 209 -50 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -14 209 -44 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -13 209 -51 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -13 209 -50 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -13 209 -49 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -12 209 -50 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -4 207 -51 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -4 207 -50 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -4 207 -49 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -4 207 -46 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -3 207 -51 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -3 207 -50 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -3 207 -47 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -2 207 -49 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -2 207 -47 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 2 207 -39 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 2 207 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 3 207 -39 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 3 207 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 4 207 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 5 209 -5 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 5 208 -4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 5 208 -3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 5 208 -2 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 6 209 -6 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 6 209 -5 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 6 208 -3 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 7 208 -4 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 7 208 -3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 7 208 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 8 208 -4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 8 208 -3 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 8 208 -2 minecraft:short_grass keep
return 8
