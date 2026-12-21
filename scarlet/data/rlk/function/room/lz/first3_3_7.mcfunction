# 구역 건설 (first3_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -40 -1 208 -21 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -1 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 -20 -2 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -19 209 -20 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill 0 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 5 run fill 0 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 6 200 -35 9 200 -34 minecraft:gravel
execute if score #zs room matches 5 run fill -6 200 -37 -4 200 -35 minecraft:moss_block
execute if score #zs room matches 5 run fill -8 200 -28 -7 200 -27 minecraft:calcite
execute if score #zs room matches 5 run fill 13 200 -37 14 200 -36 minecraft:calcite
execute if score #zs room matches 5 run fill -5 200 -50 -4 200 -47 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 208 -60 -20 208 -56 minecraft:calcite
execute if score #zs room matches 5 run fill -20 207 -51 -20 207 -47 minecraft:diorite
execute if score #zs room matches 5 run fill -20 210 -60 -20 210 -56 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 207 -42 -20 209 -42 minecraft:calcite
execute if score #zs room matches 5 run fill -20 204 -52 -20 205 -52 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -20 210 -48 -20 210 -44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 203 -60 -1 206 -58 minecraft:calcite
execute if score #zs room matches 5 run fill -1 208 -53 -1 209 -52 minecraft:calcite
execute if score #zs room matches 5 run fill -1 207 -53 -1 209 -51 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 204 -45 -1 207 -43 minecraft:moss_block
execute if score #zs room matches 5 run fill -6 204 -60 -4 205 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -19 209 -60 -19 210 -60 minecraft:diorite
execute if score #zs room matches 5 run fill -7 201 -60 -5 203 -60 minecraft:diorite
execute if score #zs room matches 5 run fill -20 210 -35 -20 210 -31 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 205 -36 -20 208 -34 minecraft:diorite
execute if score #zs room matches 5 run fill -20 210 -33 -20 210 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 210 -21 -20 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 201 -9 -20 201 -7 minecraft:prismarine
execute if score #zs room matches 5 run fill -20 201 -8 -20 204 -4 minecraft:diorite
execute if score #zs room matches 5 run fill -20 210 -12 -20 210 -7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 207 -13 -20 209 -9 minecraft:diorite
execute if score #zs room matches 5 run fill -20 202 -14 -20 205 -12 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -1 210 -9 -1 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 205 -10 -1 206 -9 minecraft:prismarine
execute if score #zs room matches 5 run fill -1 210 -9 -1 210 -6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 202 -17 -1 203 -14 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 203 -14 -1 206 -9 minecraft:calcite
execute if score #zs room matches 5 run fill -1 207 -8 -1 209 -5 minecraft:calcite
execute if score #zs room matches 5 run fill -5 210 -1 -5 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -11 210 -1 -6 210 -1 minecraft:calcite
execute if score #zs room matches 5 run fill -10 202 -1 -10 204 -1 minecraft:diorite
execute if score #zs room matches 5 run fill 19 204 -26 19 207 -26 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 210 -28 19 210 -24 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 209 -39 19 210 -36 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 210 -28 19 210 -25 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 209 -23 19 210 -22 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 2 206 -40 6 208 -40 minecraft:diorite
execute if score #zs room matches 5 run fill 12 210 -40 13 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 15 207 -40 18 210 -40 minecraft:calcite
execute if score #zs room matches 5 run fill 1 204 -21 1 206 -21 minecraft:diorite
execute if score #zs room matches 5 run fill 12 202 -21 15 202 -21 minecraft:diorite
execute if score #zs room matches 5 run fill 1 209 -21 5 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 7 207 -21 12 208 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 4 209 -21 6 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 3 210 -21 3 210 -21 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -40 -1 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -20 -2 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -19 201 -59 -13 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -58 -12 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -56 -14 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -56 -11 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -55 -14 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -54 -12 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -52 -12 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -51 -13 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -49 -15 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -48 -14 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -47 -16 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -46 -18 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -45 -17 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -39 -14 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -38 -17 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -38 -12 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -37 -19 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -37 -11 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -37 0 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -36 -1 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -35 -12 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -35 -10 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -35 -3 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -34 -15 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -34 -2 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -33 -4 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -32 -19 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -32 6 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -31 6 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -30 -17 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -30 -2 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -30 5 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -29 -16 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 -29 -1 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -29 3 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -28 2 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -28 4 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -27 -15 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -26 -18 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -25 -12 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -24 -19 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -24 -12 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -23 -8 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -22 -6 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -21 -12 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 -21 -5 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -20 -19 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -20 -13 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -20 -4 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -19 -16 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -19 -14 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -18 -15 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -14 -13 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -13 -12 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -13 -5 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -12 -9 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -11 -8 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -10 -8 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -8 -7 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 -7 -4 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -7 -2 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -6 -3 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -55 -18 201 -54 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -55 -18 202 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -54 -16 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -54 -16 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -53 -18 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 -53 -18 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -52 -15 201 -50 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -52 -15 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -49 -19 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -49 -19 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -38 -14 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 -38 -14 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -37 -17 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 -37 -17 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -37 -12 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 -37 -12 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -36 -14 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 -36 -14 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -35 -18 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -35 -18 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -35 -15 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -35 -15 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -34 -16 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 -34 -16 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 -34 -1 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill -1 202 -34 -1 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -33 -2 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -2 202 -33 -2 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -32 -17 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 -32 -17 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -32 0 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill 0 202 -32 0 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -31 4 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -31 4 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -30 3 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -30 3 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -29 2 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -29 2 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -25 -15 201 -20 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -25 -15 202 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -24 -18 201 -20 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 -24 -18 202 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -24 -14 201 -20 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 -24 -14 202 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -23 -19 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -23 -19 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -23 -13 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 -23 -13 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -21 -7 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 -21 -7 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -20 -11 201 -20 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -20 -11 202 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -20 -6 201 -20 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 -20 -6 202 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -19 -15 201 -19 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -19 -15 202 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -19 -12 201 -19 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 -19 -12 202 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -18 -13 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 -18 -13 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -14 -11 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -14 -11 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -14 -5 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 -14 -5 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -13 -8 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 -13 -8 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -12 -7 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 -12 -7 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -11 -7 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 -11 -7 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 -10 -6 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill -6 202 -10 -6 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -9 -5 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill -5 202 -9 -5 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -8 -2 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill -4 202 -8 -2 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -7 -3 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -3 202 -7 -3 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 -19 -2 202 -15 minecraft:calcite
execute if score #zs room matches 5 run fill -6 203 -19 -2 203 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -18 -7 202 -15 minecraft:calcite
execute if score #zs room matches 5 run fill -7 203 -18 -7 203 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -13 -4 202 -13 minecraft:calcite
execute if score #zs room matches 5 run fill -4 203 -13 -4 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 -12 -5 202 -12 minecraft:calcite
execute if score #zs room matches 5 run fill -6 203 -12 -5 203 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -19 -7 202 -19 minecraft:diorite
execute if score #zs room matches 5 run fill -7 203 -19 -7 203 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -36 -15 202 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -16 203 -36 -15 203 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -35 -16 202 -35 minecraft:dirt
execute if score #zs room matches 5 run fill -17 203 -35 -16 203 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -34 -17 202 -33 minecraft:dirt
execute if score #zs room matches 5 run fill -17 203 -34 -17 203 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -20 -8 202 -14 minecraft:dirt
execute if score #zs room matches 5 run fill -10 203 -20 -8 203 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -19 -11 202 -18 minecraft:dirt
execute if score #zs room matches 5 run fill -11 203 -19 -11 203 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -18 -12 202 -18 minecraft:dirt
execute if score #zs room matches 5 run fill -12 203 -18 -12 203 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -15 -11 202 -15 minecraft:dirt
execute if score #zs room matches 5 run fill -11 203 -15 -11 203 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -14 -2 202 -14 minecraft:dirt
execute if score #zs room matches 5 run fill -4 203 -14 -2 203 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -13 -2 202 -9 minecraft:dirt
execute if score #zs room matches 5 run fill -3 203 -13 -2 203 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -12 -4 202 -9 minecraft:dirt
execute if score #zs room matches 5 run fill -4 203 -12 -4 203 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 -11 -5 202 -11 minecraft:dirt
execute if score #zs room matches 5 run fill -6 203 -11 -5 203 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -10 -5 202 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -5 203 -10 -5 203 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -46 -13 205 -45 minecraft:calcite
execute if score #zs room matches 5 run fill -14 206 -46 -13 206 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -30 9 205 -29 minecraft:calcite
execute if score #zs room matches 5 run fill 8 206 -30 9 206 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -26 4 205 -25 minecraft:diorite
execute if score #zs room matches 5 run fill 3 206 -26 4 206 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -56 -12 207 -55 minecraft:calcite
execute if score #zs room matches 5 run fill -13 208 -56 -12 208 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -53 -19 207 -53 minecraft:calcite
execute if score #zs room matches 5 run fill -19 208 -53 -19 208 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -50 -19 207 -50 minecraft:calcite
execute if score #zs room matches 5 run fill -19 208 -50 -19 208 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -17 -11 207 -16 minecraft:calcite
execute if score #zs room matches 5 run fill -12 208 -17 -11 208 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -15 -12 207 -15 minecraft:calcite
execute if score #zs room matches 5 run fill -12 208 -15 -12 208 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -52 -19 207 -51 minecraft:diorite
execute if score #zs room matches 5 run fill -19 208 -52 -19 208 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -16 -13 207 -15 minecraft:diorite
execute if score #zs room matches 5 run fill -13 208 -16 -13 208 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -7 186 -60 -1 199 -53 minecraft:stone
execute if score #zs room matches 5 run fill 12 186 -40 16 199 -30 minecraft:stone
execute if score #zs room matches 5 run fill 12 186 -28 16 199 -21 minecraft:stone
execute if score #zs room matches 5 run fill -6 186 -59 -2 186 -54 minecraft:clay
execute if score #zs room matches 5 run fill -6 187 -59 -2 188 -54 minecraft:water
execute if score #zs room matches 5 run fill -6 189 -59 -2 201 -54 minecraft:air
execute if score #zs room matches 5 run fill 13 186 -39 15 186 -31 minecraft:clay
execute if score #zs room matches 5 run fill 13 187 -39 15 188 -31 minecraft:water
execute if score #zs room matches 5 run fill 13 189 -39 15 201 -31 minecraft:air
execute if score #zs room matches 5 run fill 13 186 -27 15 186 -22 minecraft:clay
execute if score #zs room matches 5 run fill 13 187 -27 15 188 -22 minecraft:water
execute if score #zs room matches 5 run fill 13 189 -27 15 201 -22 minecraft:air
execute if score #zs room matches 5 run fill -12 199 -51 -10 199 -50 minecraft:clay
execute if score #zs room matches 5 run fill -12 200 -51 -10 200 -50 minecraft:water
execute if score #zs room matches 5 run fill -7 199 -51 -2 199 -45 minecraft:clay
execute if score #zs room matches 5 run fill -7 200 -51 -2 200 -45 minecraft:water
execute if score #zs room matches 5 run fill -9 199 -50 -8 199 -46 minecraft:clay
execute if score #zs room matches 5 run fill -9 200 -50 -8 200 -46 minecraft:water
execute if score #zs room matches 5 run fill -6 199 -44 -2 199 -44 minecraft:clay
execute if score #zs room matches 5 run fill -6 200 -44 -2 200 -44 minecraft:water
execute if score #zs room matches 5 run fill 3 199 -39 5 199 -35 minecraft:clay
execute if score #zs room matches 5 run fill 3 200 -39 5 200 -35 minecraft:water
execute if score #zs room matches 5 run fill 9 199 -37 10 199 -33 minecraft:clay
execute if score #zs room matches 5 run fill 9 200 -37 10 200 -33 minecraft:water
execute if score #zs room matches 5 run fill 8 199 -36 8 199 -34 minecraft:clay
execute if score #zs room matches 5 run fill 8 200 -36 8 200 -34 minecraft:water
execute if score #zs room matches 5 run fill 2 199 -34 4 199 -33 minecraft:clay
execute if score #zs room matches 5 run fill 2 200 -34 4 200 -33 minecraft:water
execute if score #zs room matches 5 run fill -19 199 -28 -16 199 -28 minecraft:clay
execute if score #zs room matches 5 run fill -19 200 -28 -16 200 -28 minecraft:water
execute if score #zs room matches 5 run fill -19 199 -27 -18 199 -27 minecraft:clay
execute if score #zs room matches 5 run fill -19 200 -27 -18 200 -27 minecraft:water
execute if score #zs room matches 5 run fill -4 199 -25 -1 199 -24 minecraft:clay
execute if score #zs room matches 5 run fill -4 200 -25 -1 200 -24 minecraft:water
execute if score #zs room matches 5 run fill -7 199 -24 -5 199 -23 minecraft:clay
execute if score #zs room matches 5 run fill -7 200 -24 -5 200 -23 minecraft:water
execute if score #zs room matches 5 run fill -15 199 -9 -9 199 -7 minecraft:clay
execute if score #zs room matches 5 run fill -15 200 -9 -9 200 -7 minecraft:water
execute if score #zs room matches 5 run fill -8 200 -51 -8 200 -51 minecraft:sand
execute if score #zs room matches 5 run fill -10 200 -49 -10 200 -49 minecraft:sand
execute if score #zs room matches 5 run fill -10 200 -46 -10 200 -45 minecraft:sand
execute if score #zs room matches 5 run fill -8 200 -45 -8 200 -44 minecraft:sand
execute if score #zs room matches 5 run fill -7 200 -44 -7 200 -43 minecraft:sand
execute if score #zs room matches 5 run fill -6 200 -43 -2 200 -43 minecraft:sand
execute if score #zs room matches 5 run fill 7 200 -37 7 200 -33 minecraft:sand
execute if score #zs room matches 5 run fill 8 200 -33 8 200 -33 minecraft:sand
execute if score #zs room matches 5 run fill 9 200 -32 9 200 -32 minecraft:sand
execute if score #zs room matches 5 run fill -19 200 -29 -19 200 -29 minecraft:sand
execute if score #zs room matches 5 run fill -17 200 -29 -17 200 -29 minecraft:sand
execute if score #zs room matches 5 run setblock -18 200 -28 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -15 200 -9 minecraft:seagrass
execute if score #zs room matches 5 run setblock -15 200 -8 minecraft:seagrass
execute if score #zs room matches 5 run setblock -12 200 -9 minecraft:seagrass
execute if score #zs room matches 5 run setblock -11 200 -50 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -10 200 -51 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -9 200 -50 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -9 200 -48 minecraft:seagrass
execute if score #zs room matches 5 run setblock -9 200 -9 minecraft:seagrass
execute if score #zs room matches 5 run setblock -8 200 -50 minecraft:seagrass
execute if score #zs room matches 5 run setblock -8 200 -46 minecraft:seagrass
execute if score #zs room matches 5 run setblock -7 200 -45 minecraft:seagrass
execute if score #zs room matches 5 run setblock -6 200 -46 minecraft:seagrass
execute if score #zs room matches 5 run setblock -3 200 -24 minecraft:seagrass
execute if score #zs room matches 5 run setblock -2 200 -47 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -1 200 -24 minecraft:seagrass
execute if score #zs room matches 5 run setblock 3 200 -39 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 3 200 -34 minecraft:seagrass
execute if score #zs room matches 5 run setblock 4 200 -37 minecraft:seagrass
execute if score #zs room matches 5 run setblock 9 200 -36 minecraft:seagrass
execute if score #zs room matches 5 run setblock 10 200 -35 minecraft:seagrass
execute if score #zs room matches 6 positioned 13 201 -28 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned -9 201 -41 run function rlk:room/prop/fo_tree_c
execute if score #zs room matches 8 positioned 18 201 -25 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -4 202 -31 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 0 203 -29 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned -15 203 -23 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 8 201 -25 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 18 201 -32 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned -10 201 -44 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned -15 203 -20 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -4 201 -40 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned -7 204 -17 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -15 202 -34 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -9 201 -25 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -8 201 -37 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned -8 201 -41 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -9 202 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -11 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -16 203 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 6 201 -24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -15 201 -44 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 9 201 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 9 201 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -17 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 14 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 13 201 -23 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -5 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -17 202 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -7 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -17 203 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -9 203 -21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -12 202 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -16 201 -40 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 6 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -16 203 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -18 202 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -13 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 11 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -15 202 -57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -12 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 14 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 11 201 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 3 202 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -3 201 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 13 201 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -8 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 6 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -13 202 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 0 202 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 run setblock -19 209 -53 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -19 209 -52 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -19 209 -51 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -14 207 -45 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -13 209 -56 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -13 209 -55 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -13 207 -46 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -13 207 -45 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -13 209 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -12 209 -56 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -12 209 -55 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -12 209 -17 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -12 209 -16 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -12 209 -15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 3 207 -26 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 3 207 -25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 4 207 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 8 207 -30 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 8 207 -29 minecraft:short_grass keep
return 11
