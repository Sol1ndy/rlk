# 구역 건설 (first8_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -1 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -59 -1 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -1 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -40 -1 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -59 18 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -59 18 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -40 18 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -40 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -13 200 -42 -9 200 -41 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 13 200 -55 15 200 -53 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -8 200 -54 -7 200 -53 minecraft:calcite
execute if score #zs room matches 5 run fill -5 200 -38 -1 200 -35 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 208 -56 -20 210 -55 minecraft:calcite
execute if score #zs room matches 5 run fill -20 210 -54 -20 210 -49 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 201 -53 -20 203 -50 minecraft:diorite
execute if score #zs room matches 5 run fill -20 206 -52 -20 209 -48 minecraft:prismarine
execute if score #zs room matches 5 run fill -15 209 -60 -13 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -9 209 -60 -4 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 209 -29 -20 210 -28 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 201 -31 -20 201 -29 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 209 -28 -20 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -11 210 -21 -9 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -6 209 -21 -3 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 203 -45 19 205 -42 minecraft:calcite
execute if score #zs room matches 5 run fill 19 209 -52 19 210 -47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 201 -52 19 202 -47 minecraft:prismarine
execute if score #zs room matches 5 run fill 19 201 -46 19 203 -42 minecraft:moss_block
execute if score #zs room matches 5 run fill 8 209 -60 12 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 5 209 -60 10 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 203 -60 12 205 -60 minecraft:prismarine
execute if score #zs room matches 5 run fill 19 201 -30 19 201 -29 minecraft:calcite
execute if score #zs room matches 5 run fill 19 209 -33 19 210 -33 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 210 -25 19 210 -22 minecraft:calcite
execute if score #zs room matches 5 run fill 19 203 -27 19 205 -23 minecraft:prismarine
execute if score #zs room matches 5 run fill 7 209 -21 9 210 -21 minecraft:prismarine
execute if score #zs room matches 5 run fill 7 210 -21 10 210 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 13 205 -21 18 208 -21 minecraft:prismarine
execute if score #zs room matches 5 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -60 -1 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -59 -1 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -40 -1 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -59 18 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -40 18 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -13 201 -59 -12 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -59 -9 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -59 2 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -54 -18 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -54 -10 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -53 -16 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -53 -10 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -52 -15 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -52 5 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -51 -15 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -50 -14 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -50 1 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -49 -4 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -49 6 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -48 -15 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -48 4 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -47 -16 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -47 3 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -46 4 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -45 -17 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -45 1 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -44 -18 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -36 10 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -35 -11 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -35 7 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -35 11 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -34 -12 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -34 -10 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -34 4 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -34 12 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -33 -9 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -33 3 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -33 13 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -32 -10 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -32 2 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -32 14 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -31 -13 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -30 -17 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -30 0 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -29 -8 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -29 1 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -29 3 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -28 -16 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -28 -9 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -27 -11 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -27 -5 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -26 -4 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -26 4 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -26 13 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -25 3 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -25 6 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -25 12 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -24 10 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -22 1 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -59 -10 201 -55 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 -59 -10 202 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -53 -18 201 -52 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -53 -18 202 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -52 -17 201 -51 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -52 -17 202 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -51 -16 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 -51 -16 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -50 -15 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -50 -15 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -47 -17 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -47 -17 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -46 -18 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -46 -18 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -35 8 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 -35 8 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -34 -11 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 -34 -11 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -34 7 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 -34 7 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -34 11 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 -34 11 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -33 -10 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -33 -10 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -33 6 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 -33 6 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -33 12 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 -33 12 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -32 -9 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 -32 -9 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -32 5 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 -32 5 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -32 12 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 -32 12 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -31 -12 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill -12 202 -31 -12 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -31 13 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill 12 202 -31 13 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -30 -13 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -16 202 -30 -13 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 -30 13 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill 13 202 -30 13 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -29 -15 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill -16 202 -29 -15 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -29 -10 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill -11 202 -29 -10 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -29 -1 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill -7 202 -29 -1 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -29 4 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 -29 4 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -28 -15 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 -28 -15 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -28 -11 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -12 202 -28 -11 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -28 -5 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -8 202 -28 -5 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 -28 0 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -1 202 -28 0 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -28 5 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill 5 202 -28 5 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -27 -4 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -4 202 -27 -4 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 0 201 -27 1 201 -23 minecraft:dirt
execute if score #zs room matches 6 run fill 0 202 -27 1 202 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -27 6 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill 6 202 -27 6 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -27 12 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill 12 202 -27 12 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 -26 -3 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -3 202 -26 -3 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -26 11 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill 9 202 -26 11 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -25 8 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill 8 202 -25 8 202 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 -22 0 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -1 202 -22 0 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -32 -8 202 -32 minecraft:calcite
execute if score #zs room matches 6 run fill -8 203 -32 -8 203 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -31 -11 202 -30 minecraft:calcite
execute if score #zs room matches 6 run fill -11 203 -31 -11 203 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -30 -8 202 -30 minecraft:diorite
execute if score #zs room matches 6 run fill -8 203 -30 -8 203 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -51 -18 202 -47 minecraft:dirt
execute if score #zs room matches 6 run fill -19 203 -51 -18 203 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -50 -17 202 -48 minecraft:dirt
execute if score #zs room matches 6 run fill -17 203 -50 -17 203 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 -33 9 202 -28 minecraft:dirt
execute if score #zs room matches 6 run fill 7 203 -33 9 203 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -32 6 202 -28 minecraft:dirt
execute if score #zs room matches 6 run fill 6 203 -32 6 203 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 -32 10 202 -27 minecraft:dirt
execute if score #zs room matches 6 run fill 10 203 -32 10 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -31 -8 202 -31 minecraft:dirt
execute if score #zs room matches 6 run fill -8 203 -31 -8 203 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -31 5 202 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 5 203 -31 5 203 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 -31 11 202 -27 minecraft:dirt
execute if score #zs room matches 6 run fill 11 203 -31 11 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -30 -12 202 -29 minecraft:dirt
execute if score #zs room matches 6 run fill -12 203 -30 -12 203 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -30 12 202 -28 minecraft:dirt
execute if score #zs room matches 6 run fill 12 203 -30 12 203 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -28 -2 202 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -4 203 -28 -2 203 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 -27 -1 202 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -3 203 -27 -1 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -27 9 202 -27 minecraft:dirt
execute if score #zs room matches 6 run fill 8 203 -27 9 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 -26 -1 202 -23 minecraft:dirt
execute if score #zs room matches 6 run fill -2 203 -26 -1 203 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 -22 -2 202 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -2 203 -22 -2 203 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 -33 -1 203 -30 minecraft:calcite
execute if score #zs room matches 6 run fill -6 204 -33 -1 204 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -32 -7 203 -31 minecraft:calcite
execute if score #zs room matches 6 run fill -7 204 -32 -7 204 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -33 -7 203 -33 minecraft:diorite
execute if score #zs room matches 6 run fill -7 204 -33 -7 204 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -30 -7 203 -30 minecraft:diorite
execute if score #zs room matches 6 run fill -7 204 -30 -7 204 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -56 -14 205 -56 minecraft:calcite
execute if score #zs room matches 6 run fill -16 206 -56 -14 206 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -55 -15 205 -55 minecraft:calcite
execute if score #zs room matches 6 run fill -15 206 -55 -15 206 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -57 -15 205 -57 minecraft:diorite
execute if score #zs room matches 6 run fill -15 206 -57 -15 206 -57 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 -37 18 206 -37 minecraft:calcite
execute if score #zs room matches 6 run fill 17 207 -37 18 207 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 -36 18 206 -35 minecraft:diorite
execute if score #zs room matches 6 run fill 17 207 -36 18 207 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -46 5 207 -46 minecraft:calcite
execute if score #zs room matches 6 run fill 5 208 -46 5 208 -46 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -31 4 207 -30 minecraft:calcite
execute if score #zs room matches 6 run fill 3 208 -31 4 208 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 -27 7 207 -25 minecraft:calcite
execute if score #zs room matches 6 run fill 7 208 -27 7 208 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -26 6 207 -26 minecraft:calcite
execute if score #zs room matches 6 run fill 6 208 -26 6 208 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -26 8 207 -26 minecraft:calcite
execute if score #zs room matches 6 run fill 8 208 -26 8 208 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -48 5 207 -47 minecraft:diorite
execute if score #zs room matches 6 run fill 5 208 -48 5 208 -47 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -47 4 207 -47 minecraft:diorite
execute if score #zs room matches 6 run fill 4 208 -47 4 208 -47 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -47 6 207 -47 minecraft:diorite
execute if score #zs room matches 6 run fill 6 208 -47 6 208 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -29 -13 207 -28 minecraft:diorite
execute if score #zs room matches 6 run fill -14 208 -29 -13 208 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -7 186 -60 0 199 -52 minecraft:stone
execute if score #zs room matches 7 run fill 9 186 -52 13 199 -40 minecraft:stone
execute if score #zs room matches 8 run fill -14 186 -46 -8 199 -41 minecraft:stone
execute if score #zs room matches 8 run fill -6 186 -59 -1 186 -53 minecraft:clay
execute if score #zs room matches 9 run fill -6 187 -59 -1 188 -53 minecraft:water
execute if score #zs room matches 9 run fill -6 189 -59 -1 201 -53 minecraft:air
execute if score #zs room matches 9 run fill 10 186 -51 12 186 -41 minecraft:clay
execute if score #zs room matches 9 run fill 10 187 -51 12 188 -41 minecraft:water
execute if score #zs room matches 9 run fill 10 189 -51 12 201 -41 minecraft:air
execute if score #zs room matches 9 run fill -13 186 -45 -9 186 -42 minecraft:clay
execute if score #zs room matches 9 run fill -13 187 -45 -9 188 -42 minecraft:water
execute if score #zs room matches 10 run fill -13 189 -45 -9 201 -42 minecraft:air
execute if score #zs room matches 10 run fill 3 199 -56 5 199 -53 minecraft:clay
execute if score #zs room matches 10 run fill 3 200 -56 5 200 -53 minecraft:water
execute if score #zs room matches 10 run fill 6 199 -55 6 199 -51 minecraft:clay
execute if score #zs room matches 10 run fill 6 200 -55 6 200 -51 minecraft:water
execute if score #zs room matches 10 run fill -14 199 -52 -9 199 -51 minecraft:clay
execute if score #zs room matches 10 run fill -14 200 -52 -9 200 -51 minecraft:water
execute if score #zs room matches 10 run fill -7 199 -50 -5 199 -48 minecraft:clay
execute if score #zs room matches 10 run fill -7 200 -50 -5 200 -48 minecraft:water
execute if score #zs room matches 10 run fill -4 199 -48 -4 199 -45 minecraft:clay
execute if score #zs room matches 10 run fill -4 200 -48 -4 200 -45 minecraft:water
execute if score #zs room matches 10 run fill -6 199 -47 -5 199 -42 minecraft:clay
execute if score #zs room matches 10 run fill -6 200 -47 -5 200 -42 minecraft:water
execute if score #zs room matches 10 run fill 6 199 -39 7 199 -37 minecraft:clay
execute if score #zs room matches 10 run fill 6 200 -39 7 200 -37 minecraft:water
execute if score #zs room matches 10 run fill -19 199 -38 -13 199 -37 minecraft:clay
execute if score #zs room matches 10 run fill -19 200 -38 -13 200 -37 minecraft:water
execute if score #zs room matches 10 run fill -7 199 -38 -5 199 -34 minecraft:clay
execute if score #zs room matches 10 run fill -7 200 -38 -5 200 -34 minecraft:water
execute if score #zs room matches 10 run fill 8 199 -38 12 199 -37 minecraft:clay
execute if score #zs room matches 10 run fill 8 200 -38 12 200 -37 minecraft:water
execute if score #zs room matches 10 run fill -12 199 -37 -12 199 -36 minecraft:clay
execute if score #zs room matches 10 run fill -12 200 -37 -12 200 -36 minecraft:water
execute if score #zs room matches 10 run fill 11 199 -36 12 199 -36 minecraft:clay
execute if score #zs room matches 10 run fill 11 200 -36 12 200 -36 minecraft:water
execute if score #zs room matches 10 run fill -4 199 -35 -1 199 -34 minecraft:clay
execute if score #zs room matches 10 run fill -4 200 -35 -1 200 -34 minecraft:water
execute if score #zs room matches 10 run fill 18 199 -27 18 199 -26 minecraft:clay
execute if score #zs room matches 10 run fill 18 200 -27 18 200 -26 minecraft:water
execute if score #zs room matches 10 run fill 13 199 -25 14 199 -24 minecraft:clay
execute if score #zs room matches 10 run fill 13 200 -25 14 200 -24 minecraft:water
execute if score #zs room matches 10 run fill 16 200 -26 17 200 -25 minecraft:spruce_planks
execute if score #zs room matches 10 run fill 15 200 -25 15 200 -24 minecraft:spruce_planks
execute if score #zs room matches 10 run fill 3 200 -57 6 200 -57 minecraft:sand
execute if score #zs room matches 10 run fill 6 200 -56 7 200 -56 minecraft:sand
execute if score #zs room matches 10 run fill 7 200 -55 7 200 -50 minecraft:sand
execute if score #zs room matches 10 run fill -8 200 -50 -8 200 -48 minecraft:sand
execute if score #zs room matches 10 run fill -4 200 -50 -4 200 -50 minecraft:sand
execute if score #zs room matches 10 run fill 6 200 -50 6 200 -50 minecraft:sand
execute if score #zs room matches 10 run fill -3 200 -45 -3 200 -45 minecraft:sand
execute if score #zs room matches 10 run fill -6 200 -41 -5 200 -41 minecraft:sand
execute if score #zs room matches 10 run fill 5 200 -40 6 200 -40 minecraft:sand
execute if score #zs room matches 10 run fill -8 200 -39 -8 200 -38 minecraft:sand
execute if score #zs room matches 10 run fill -6 200 -39 -5 200 -39 minecraft:sand
execute if score #zs room matches 10 run fill 5 200 -38 5 200 -36 minecraft:sand
execute if score #zs room matches 10 run fill 13 200 -38 13 200 -38 minecraft:sand
execute if score #zs room matches 10 run fill -8 200 -35 -8 200 -33 minecraft:sand
execute if score #zs room matches 10 run fill 0 200 -35 0 200 -33 minecraft:sand
execute if score #zs room matches 10 run fill 12 200 -35 12 200 -35 minecraft:sand
execute if score #zs room matches 10 run setblock -17 200 -37 minecraft:seagrass
execute if score #zs room matches 10 run setblock -16 200 -37 minecraft:seagrass
execute if score #zs room matches 10 run setblock -14 200 -38 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 10 run setblock -14 200 -37 minecraft:seagrass
execute if score #zs room matches 10 run setblock -7 200 -49 minecraft:seagrass
execute if score #zs room matches 10 run setblock -6 200 -46 minecraft:seagrass
execute if score #zs room matches 10 run setblock -6 200 -44 minecraft:seagrass
execute if score #zs room matches 10 run setblock -5 200 -45 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 10 run setblock -5 200 -43 minecraft:seagrass
execute if score #zs room matches 10 run setblock -5 200 -38 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 10 run setblock -4 200 -47 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 10 run setblock -4 200 -35 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 10 run setblock 4 200 -54 minecraft:seagrass
execute if score #zs room matches 10 run setblock 6 200 -55 minecraft:seagrass
execute if score #zs room matches 10 run setblock 8 200 -38 minecraft:seagrass
execute if score #zs room matches 10 run setblock 11 200 -37 minecraft:seagrass
execute if score #zs room matches 10 run setblock 18 200 -27 minecraft:seagrass
execute if score #zs room matches 10 positioned 18 201 -40 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned -17 201 -43 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 10 positioned 13 201 -45 run function rlk:room/prop/fo_rock
execute if score #zs room matches 10 positioned 11 201 -57 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned -9 202 -56 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 15 201 -42 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned -19 201 -32 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 0 202 -48 run function rlk:room/prop/fo_rock
execute if score #zs room matches 10 positioned -19 201 -28 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 10 positioned 14 201 -56 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 10 positioned -14 201 -46 run function rlk:room/prop/fo_bench
execute if score #zs room matches 10 positioned 7 201 -59 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 16 201 -59 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 18 201 -54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -3 201 -40 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 9 201 -55 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -16 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 12 201 -41 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -18 201 -57 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 5 201 -41 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 11 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 9 201 -41 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -5 203 -28 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -15 201 -41 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 15 201 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 10 203 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -1 201 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 3 201 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -8 201 -42 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -5 205 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 12 202 -34 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 16 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 5 202 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -19 201 -55 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -7 201 -22 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 8 201 -47 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -18 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 12 203 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 17 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 14 202 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 4 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -14 201 -36 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -13 201 -45 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -16 203 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -4 202 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -12 201 -40 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -19 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 run setblock -15 207 -56 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -15 207 -55 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -14 207 -56 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -14 209 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -14 209 -28 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -13 209 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 3 209 -31 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 4 209 -47 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 4 209 -31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 4 209 -30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 6 209 -47 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 6 209 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 7 209 -27 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 8 209 -26 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 17 208 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 17 208 -36 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 17 208 -35 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 18 208 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 18 208 -35 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 positioned 9 201 -56 run function rlk:room/prop/fo_tree_b
return 11
