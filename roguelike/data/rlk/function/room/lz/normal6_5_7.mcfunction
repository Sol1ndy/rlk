# 구역 건설 (normal6_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -19 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 3 run fill -19 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 12 200 -52 14 200 -50 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 12 200 -51 16 200 -50 minecraft:calcite
execute if score #zs room matches 4 run fill -17 200 -23 -13 200 -22 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -11 200 -46 -10 200 -45 minecraft:gravel
execute if score #zs room matches 4 run fill -8 200 -54 -7 200 -51 minecraft:moss_block
execute if score #zs room matches 4 run fill 1 200 -56 5 200 -55 minecraft:moss_block
execute if score #zs room matches 4 run fill 11 200 -57 15 200 -56 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -20 201 -53 -20 203 -53 minecraft:calcite
execute if score #zs room matches 4 run fill -20 210 -53 -20 210 -53 minecraft:prismarine
execute if score #zs room matches 4 run fill -20 209 -47 -20 210 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -19 210 -60 -19 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -6 201 -60 -6 204 -60 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -20 201 -29 -20 201 -29 minecraft:calcite
execute if score #zs room matches 4 run fill -20 206 -32 -20 206 -28 minecraft:calcite
execute if score #zs room matches 4 run fill -20 201 -35 -20 202 -35 minecraft:calcite
execute if score #zs room matches 4 run fill -20 209 -22 -20 210 -22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 201 -37 -1 201 -32 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -1 209 -28 -1 210 -28 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -15 207 -21 -12 210 -21 minecraft:calcite
execute if score #zs room matches 4 run fill -5 205 -21 -5 206 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -5 209 -21 -4 210 -21 minecraft:diorite
execute if score #zs room matches 4 run fill 19 206 -47 19 206 -46 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 208 -59 19 209 -57 minecraft:calcite
execute if score #zs room matches 5 run fill 19 208 -60 19 208 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill 6 210 -60 7 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 7 202 -60 11 202 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill 9 208 -41 11 209 -41 minecraft:calcite
execute if score #zs room matches 5 run fill 4 210 -41 7 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 12 210 -41 13 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 5 210 -41 6 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 13 210 -41 14 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 210 -41 9 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -60 -1 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -59 -1 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 5 run fill -9 201 -59 -9 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 -59 -1 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -58 -8 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -58 -2 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -56 -6 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -56 -3 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -55 -5 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -54 -17 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -53 -16 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -52 -15 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -51 3 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 -50 0 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -50 5 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 -49 -1 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -49 5 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -48 -2 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -48 6 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -47 5 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -46 3 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 -45 -1 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -44 0 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -43 2 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -38 -4 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -37 -9 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -37 -3 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -36 -10 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -34 -2 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -32 -11 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -31 -14 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -31 -11 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -31 -9 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -31 -3 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -30 -15 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -30 -4 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -29 -12 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -29 -8 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -28 -13 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -25 -15 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -22 -2 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -23 -4 201 -23 minecraft:calcite
execute if score #zs room matches 5 run fill -4 202 -23 -4 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -59 -2 201 -59 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 -59 -2 202 -59 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -58 -3 201 -57 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 -58 -3 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -56 -5 201 -56 minecraft:dirt
execute if score #zs room matches 5 run fill -5 202 -56 -5 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -50 3 201 -50 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -50 3 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -49 0 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 0 202 -49 0 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -49 4 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 -49 4 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 -48 -1 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -1 202 -48 -1 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -48 5 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 -48 5 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -47 3 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 -47 3 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -46 2 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -46 2 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -45 0 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill 0 202 -45 0 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -44 1 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -44 1 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -37 -4 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 -37 -4 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -36 -8 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 -36 -8 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -36 -3 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -4 202 -36 -3 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -35 -9 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 -35 -9 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -35 -3 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill -3 202 -35 -3 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -32 -8 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 -32 -8 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -32 -4 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -4 202 -32 -4 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -31 -5 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 -31 -5 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -23 -2 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -3 202 -23 -2 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 -27 -2 202 -24 minecraft:calcite
execute if score #zs room matches 5 run fill -6 203 -27 -2 203 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -26 -7 202 -24 minecraft:calcite
execute if score #zs room matches 5 run fill -9 203 -26 -7 203 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -27 -7 202 -27 minecraft:diorite
execute if score #zs room matches 5 run fill -9 203 -27 -7 203 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -49 3 202 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 1 203 -49 3 203 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -48 0 202 -46 minecraft:dirt
execute if score #zs room matches 5 run fill 0 203 -48 0 203 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -47 2 202 -47 minecraft:dirt
execute if score #zs room matches 5 run fill 1 203 -47 2 203 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -46 1 202 -45 minecraft:dirt
execute if score #zs room matches 5 run fill 1 203 -46 1 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -36 -5 202 -32 minecraft:dirt
execute if score #zs room matches 5 run fill -7 203 -36 -5 203 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -35 -8 202 -33 minecraft:dirt
execute if score #zs room matches 5 run fill -8 203 -35 -8 203 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -35 -4 202 -33 minecraft:dirt
execute if score #zs room matches 5 run fill -4 203 -35 -4 203 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -56 -13 205 -56 minecraft:calcite
execute if score #zs room matches 5 run fill -14 206 -56 -13 206 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -57 -13 205 -57 minecraft:diorite
execute if score #zs room matches 5 run fill -14 206 -57 -13 206 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -50 18 207 -47 minecraft:calcite
execute if score #zs room matches 6 run fill 18 208 -50 18 208 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 -39 -2 207 -35 minecraft:calcite
execute if score #zs room matches 6 run fill -2 208 -39 -2 208 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -31 -12 207 -31 minecraft:calcite
execute if score #zs room matches 6 run fill -13 208 -31 -12 208 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -30 -12 207 -30 minecraft:calcite
execute if score #zs room matches 6 run fill -12 208 -30 -12 208 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 -51 18 207 -51 minecraft:diorite
execute if score #zs room matches 6 run fill 18 208 -51 18 208 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -30 -13 207 -29 minecraft:diorite
execute if score #zs room matches 6 run fill -14 208 -30 -13 208 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 2 199 -59 16 199 -58 minecraft:clay
execute if score #zs room matches 6 run fill 2 200 -59 16 200 -58 minecraft:water
execute if score #zs room matches 6 run fill 4 199 -57 16 199 -56 minecraft:clay
execute if score #zs room matches 6 run fill 4 200 -57 16 200 -56 minecraft:water
execute if score #zs room matches 6 run fill -2 199 -55 -1 199 -51 minecraft:clay
execute if score #zs room matches 6 run fill -2 200 -55 -1 200 -51 minecraft:water
execute if score #zs room matches 6 run fill 5 199 -55 15 199 -55 minecraft:clay
execute if score #zs room matches 6 run fill 5 200 -55 15 200 -55 minecraft:water
execute if score #zs room matches 6 run fill -4 199 -54 -3 199 -42 minecraft:clay
execute if score #zs room matches 6 run fill -4 200 -54 -3 200 -42 minecraft:water
execute if score #zs room matches 6 run fill 3 199 -53 4 199 -53 minecraft:clay
execute if score #zs room matches 6 run fill 3 200 -53 4 200 -53 minecraft:water
execute if score #zs room matches 6 run fill 4 199 -52 5 199 -51 minecraft:clay
execute if score #zs room matches 6 run fill 4 200 -52 5 200 -51 minecraft:water
execute if score #zs room matches 6 run fill -5 199 -50 -5 199 -47 minecraft:clay
execute if score #zs room matches 6 run fill -5 200 -50 -5 200 -47 minecraft:water
execute if score #zs room matches 6 run fill -2 199 -50 -2 199 -49 minecraft:clay
execute if score #zs room matches 6 run fill -2 200 -50 -2 200 -49 minecraft:water
execute if score #zs room matches 6 run fill -15 199 -45 -12 199 -44 minecraft:clay
execute if score #zs room matches 6 run fill -15 200 -45 -12 200 -44 minecraft:water
execute if score #zs room matches 6 run fill -2 199 -45 -2 199 -43 minecraft:clay
execute if score #zs room matches 6 run fill -2 200 -45 -2 200 -43 minecraft:water
execute if score #zs room matches 6 run fill -5 199 -41 -4 199 -41 minecraft:clay
execute if score #zs room matches 6 run fill -5 200 -41 -4 200 -41 minecraft:water
execute if score #zs room matches 6 run fill -10 199 -40 -6 199 -39 minecraft:clay
execute if score #zs room matches 6 run fill -10 200 -40 -6 200 -39 minecraft:water
execute if score #zs room matches 6 run fill -11 199 -38 -9 199 -38 minecraft:clay
execute if score #zs room matches 6 run fill -11 200 -38 -9 200 -38 minecraft:water
execute if score #zs room matches 6 run fill -11 199 -37 -10 199 -37 minecraft:clay
execute if score #zs room matches 6 run fill -11 200 -37 -10 200 -37 minecraft:water
execute if score #zs room matches 6 run fill -12 199 -36 -11 199 -35 minecraft:clay
execute if score #zs room matches 6 run fill -12 200 -36 -11 200 -35 minecraft:water
execute if score #zs room matches 6 run fill 2 200 -57 3 200 -56 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 3 200 -55 4 200 -55 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 2 200 -54 3 200 -54 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 1 200 -59 1 200 -57 minecraft:sand
execute if score #zs room matches 6 run fill 17 200 -59 17 200 -55 minecraft:sand
execute if score #zs room matches 6 run fill -1 200 -56 0 200 -56 minecraft:sand
execute if score #zs room matches 6 run fill 0 200 -55 0 200 -51 minecraft:sand
execute if score #zs room matches 6 run fill 16 200 -55 16 200 -54 minecraft:sand
execute if score #zs room matches 6 run fill -5 200 -54 -5 200 -51 minecraft:sand
execute if score #zs room matches 6 run fill 4 200 -54 15 200 -54 minecraft:sand
execute if score #zs room matches 6 run fill -5 200 -46 -5 200 -43 minecraft:sand
execute if score #zs room matches 6 run fill -11 200 -45 -11 200 -44 minecraft:sand
execute if score #zs room matches 6 run fill -16 200 -43 -16 200 -43 minecraft:sand
execute if score #zs room matches 6 run fill -14 200 -43 -13 200 -43 minecraft:sand
execute if score #zs room matches 6 run fill -1 200 -43 -1 200 -42 minecraft:sand
execute if score #zs room matches 6 run fill -2 200 -42 -2 200 -42 minecraft:sand
execute if score #zs room matches 6 run fill -11 200 -41 -11 200 -41 minecraft:sand
execute if score #zs room matches 6 run fill -9 200 -41 -7 200 -41 minecraft:sand
execute if score #zs room matches 6 run fill -5 200 -40 -5 200 -39 minecraft:sand
execute if score #zs room matches 6 run fill -12 200 -38 -12 200 -37 minecraft:sand
execute if score #zs room matches 6 run setblock -12 200 -45 minecraft:seagrass
execute if score #zs room matches 6 run setblock -10 200 -38 minecraft:seagrass
execute if score #zs room matches 6 run setblock -6 200 -39 minecraft:seagrass
execute if score #zs room matches 6 run setblock -5 200 -50 minecraft:seagrass
execute if score #zs room matches 6 run setblock -4 200 -49 minecraft:seagrass
execute if score #zs room matches 6 run setblock -4 200 -43 minecraft:seagrass
execute if score #zs room matches 6 run setblock -3 200 -48 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock -3 200 -42 minecraft:seagrass
execute if score #zs room matches 6 run setblock -2 200 -49 minecraft:seagrass
execute if score #zs room matches 6 run setblock -1 200 -54 minecraft:seagrass
execute if score #zs room matches 6 run setblock -1 200 -52 minecraft:seagrass
execute if score #zs room matches 6 run setblock 2 200 -59 minecraft:seagrass
execute if score #zs room matches 6 run setblock 2 200 -58 minecraft:seagrass
execute if score #zs room matches 6 run setblock 4 200 -57 minecraft:seagrass
execute if score #zs room matches 6 run setblock 10 200 -56 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock 11 200 -58 minecraft:seagrass
execute if score #zs room matches 6 run setblock 11 200 -57 minecraft:seagrass
execute if score #zs room matches 6 run setblock 12 200 -57 minecraft:seagrass
execute if score #zs room matches 6 run setblock 13 200 -58 minecraft:seagrass
execute if score #zs room matches 6 positioned -10 202 -29 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned -17 201 -41 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 6 positioned -16 201 -38 run function rlk:room/prop/fo_rock
execute if score #zs room matches 6 positioned -5 204 -35 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned -16 202 -28 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -19 202 -53 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 6 positioned 5 203 -48 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 2 204 -49 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -19 201 -36 run function rlk:room/prop/fo_rock
execute if score #zs room matches 6 positioned -3 201 -28 run function rlk:room/prop/fo_crates
execute if score #zs room matches 6 positioned -15 202 -51 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 10 201 -52 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 6 positioned -17 202 -48 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -15 202 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -3 204 -24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -6 201 -45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 17 201 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -12 201 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 17 201 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -6 201 -51 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -2 202 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 4 202 -50 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -16 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -17 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -19 201 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -5 201 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 5 201 -42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 16 201 -49 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -3 204 -26 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -14 201 -49 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 2 201 -53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -19 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -15 201 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -10 201 -55 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -13 201 -33 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -1 202 -59 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 run setblock -14 207 -57 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -14 207 -56 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -14 209 -29 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -13 209 -31 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -12 209 -31 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -2 209 -39 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -2 209 -38 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -2 209 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -2 209 -35 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 18 209 -51 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 18 209 -50 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 18 209 -49 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 18 209 -48 minecraft:short_grass keep
return 7
