# 구역 건설 (first4_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 19 -42 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 0 -42 208 18 minecraft:air
execute if score #zs room matches 3 run fill -59 209 0 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -54 200 -5 -53 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -56 200 -3 -52 200 -2 minecraft:gravel
execute if score #zs room matches 4 run fill -28 200 -17 -27 200 -14 minecraft:moss_block
execute if score #zs room matches 4 run fill -45 200 -11 -44 200 -8 minecraft:moss_block
execute if score #zs room matches 4 run fill -48 200 10 -45 200 11 minecraft:moss_block
execute if score #zs room matches 4 run fill -31 200 -19 -30 200 -17 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -47 200 15 -46 200 18 minecraft:gravel
execute if score #zs room matches 4 run fill -50 200 -10 -48 200 -9 minecraft:gravel
execute if score #zs room matches 4 run fill -27 200 -6 -25 200 -5 minecraft:gravel
execute if score #zs room matches 4 run fill -45 200 -7 -43 200 -4 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 210 -4 -60 210 -2 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 209 -11 -60 210 -6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 201 -10 -60 201 -7 minecraft:calcite
execute if score #zs room matches 4 run fill -60 206 -8 -60 209 -7 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 210 -14 -60 210 -14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 205 -14 -60 205 -12 minecraft:diorite
execute if score #zs room matches 4 run fill -56 201 -20 -54 201 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -48 209 -20 -46 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -56 210 -20 -51 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 208 13 -60 210 14 minecraft:prismarine
execute if score #zs room matches 4 run fill -60 210 1 -60 210 1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 204 11 -60 206 15 minecraft:diorite
execute if score #zs room matches 4 run fill -60 210 5 -60 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 209 15 -60 210 18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 5 -60 210 9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 207 5 -41 208 10 minecraft:calcite
execute if score #zs room matches 4 run fill -41 209 9 -41 210 13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 201 2 -41 202 6 minecraft:moss_block
execute if score #zs room matches 4 run fill -53 209 19 -51 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -50 202 19 -50 203 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -48 205 19 -45 208 19 minecraft:diorite
execute if score #zs room matches 4 run fill -21 203 -4 -21 203 -3 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 201 -13 -21 204 -11 minecraft:prismarine
execute if score #zs room matches 4 run fill -21 210 -18 -21 210 -13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 204 -12 -21 207 -12 minecraft:moss_block
execute if score #zs room matches 4 run fill -32 206 -20 -31 208 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -33 201 -20 -29 201 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -24 202 -20 -22 203 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -37 210 -20 -36 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -35 204 -1 -35 204 -1 minecraft:prismarine
execute if score #zs room matches 4 run fill -34 201 -1 -29 203 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -37 202 -1 -36 205 -1 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -38 206 -1 -34 208 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -34 203 -1 -34 203 -1 minecraft:calcite
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -19 -41 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -42 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -42 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -54 201 -19 -53 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 -19 -44 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -19 -36 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -18 -55 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -18 -36 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -17 -35 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -16 -56 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -16 -46 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -16 -36 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -16 -34 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -15 -47 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 -15 -45 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -15 -37 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 -15 -33 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -14 -55 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 -14 -43 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 -14 -32 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 -13 -42 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 -13 -31 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 -12 -40 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -41 201 -11 -41 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 -8 -33 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -1 -52 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 0 -55 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 0 -50 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 1 -56 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 1 -49 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 2 -57 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 2 -49 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 3 -58 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 3 -48 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 6 -57 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 6 -49 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 7 -56 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 7 -50 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 8 -55 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 8 -51 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 13 -50 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -6 -34 201 -6 minecraft:calcite
execute if score #zs room matches 4 run fill -34 202 -6 -34 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 13 -51 201 13 minecraft:calcite
execute if score #zs room matches 4 run fill -51 202 13 -51 202 13 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 15 -51 201 15 minecraft:diorite
execute if score #zs room matches 4 run fill -51 202 15 -51 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 -19 -50 201 -18 minecraft:dirt
execute if score #zs room matches 4 run fill -52 202 -19 -50 202 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 -19 -39 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill -43 202 -19 -39 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -18 -53 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -54 202 -18 -53 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 -18 -44 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill -44 202 -18 -44 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -18 -38 201 -11 minecraft:dirt
execute if score #zs room matches 4 run fill -38 202 -18 -38 202 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -16 -55 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill -55 202 -16 -55 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 -16 -47 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -52 202 -16 -47 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 -16 -45 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -45 202 -16 -45 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -16 -37 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -37 202 -16 -37 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 -14 -39 201 -14 minecraft:dirt
execute if score #zs room matches 4 run fill -42 202 -14 -39 202 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -14 -34 201 -11 minecraft:dirt
execute if score #zs room matches 4 run fill -37 202 -14 -34 202 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -41 201 -13 -39 201 -13 minecraft:dirt
execute if score #zs room matches 4 run fill -41 202 -13 -39 202 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 -13 -33 201 -9 minecraft:dirt
execute if score #zs room matches 4 run fill -33 202 -13 -33 202 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -41 201 -12 -41 201 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -41 202 -12 -41 202 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -12 -39 201 -11 minecraft:dirt
execute if score #zs room matches 4 run fill -39 202 -12 -39 202 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -10 -34 201 -7 minecraft:dirt
execute if score #zs room matches 4 run fill -34 202 -10 -34 202 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 0 -52 201 1 minecraft:dirt
execute if score #zs room matches 4 run fill -54 202 0 -52 202 1 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 1 -55 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -55 202 1 -55 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 1 -51 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -51 202 1 -51 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 2 -56 201 6 minecraft:dirt
execute if score #zs room matches 4 run fill -56 202 2 -56 202 6 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 2 -50 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -50 202 2 -50 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 3 -57 201 5 minecraft:dirt
execute if score #zs room matches 4 run fill -57 202 3 -57 202 5 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 3 -49 201 5 minecraft:dirt
execute if score #zs room matches 4 run fill -49 202 3 -49 202 5 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 6 -55 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -55 202 6 -55 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 7 -53 201 8 minecraft:dirt
execute if score #zs room matches 4 run fill -54 202 7 -53 202 8 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 8 -52 201 8 minecraft:dirt
execute if score #zs room matches 4 run fill -52 202 8 -52 202 8 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 14 -51 201 14 minecraft:dirt
execute if score #zs room matches 4 run fill -51 202 14 -51 202 14 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -10 -35 202 -7 minecraft:calcite
execute if score #zs room matches 4 run fill -39 203 -10 -35 203 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -6 -35 202 -6 minecraft:calcite
execute if score #zs room matches 4 run fill -36 203 -6 -35 203 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 9 -52 202 9 minecraft:calcite
execute if score #zs room matches 4 run fill -57 203 9 -52 203 9 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 10 -55 202 15 minecraft:calcite
execute if score #zs room matches 4 run fill -57 203 10 -55 203 15 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 12 -58 202 15 minecraft:calcite
execute if score #zs room matches 4 run fill -59 203 12 -58 203 15 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 14 -52 202 15 minecraft:calcite
execute if score #zs room matches 4 run fill -54 203 14 -52 203 15 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -6 -37 202 -6 minecraft:diorite
execute if score #zs room matches 4 run fill -39 203 -6 -37 203 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 9 -58 202 11 minecraft:diorite
execute if score #zs room matches 4 run fill -59 203 9 -58 203 11 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 10 -52 202 13 minecraft:diorite
execute if score #zs room matches 4 run fill -54 203 10 -52 203 13 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 -17 -50 202 -17 minecraft:dirt
execute if score #zs room matches 4 run fill -52 203 -17 -50 203 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 2 -52 202 5 minecraft:dirt
execute if score #zs room matches 4 run fill -54 203 2 -52 203 5 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 3 -55 202 5 minecraft:dirt
execute if score #zs room matches 4 run fill -55 203 3 -55 203 5 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 3 -51 202 4 minecraft:dirt
execute if score #zs room matches 4 run fill -51 203 3 -51 203 4 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 6 -53 202 6 minecraft:dirt
execute if score #zs room matches 4 run fill -54 203 6 -53 203 6 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 -6 -22 205 -2 minecraft:calcite
execute if score #zs room matches 4 run fill -22 206 -6 -22 206 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -19 -49 207 -19 minecraft:calcite
execute if score #zs room matches 4 run fill -49 208 -19 -49 208 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 -19 -45 207 -19 minecraft:calcite
execute if score #zs room matches 4 run fill -45 208 -19 -45 208 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -18 -46 207 -17 minecraft:calcite
execute if score #zs room matches 4 run fill -48 208 -18 -46 208 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 5 -50 207 5 minecraft:calcite
execute if score #zs room matches 4 run fill -51 208 5 -50 208 5 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -19 -46 207 -19 minecraft:diorite
execute if score #zs room matches 4 run fill -48 208 -19 -46 208 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -18 -49 207 -17 minecraft:diorite
execute if score #zs room matches 4 run fill -49 208 -18 -49 208 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 -18 -45 207 -17 minecraft:diorite
execute if score #zs room matches 4 run fill -45 208 -18 -45 208 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 6 -50 207 6 minecraft:diorite
execute if score #zs room matches 4 run fill -52 208 6 -50 208 6 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 7 -51 207 7 minecraft:diorite
execute if score #zs room matches 4 run fill -52 208 7 -51 208 7 minecraft:podzol
execute if score #zs room matches 4 run fill -32 199 -16 -30 199 -15 minecraft:clay
execute if score #zs room matches 4 run fill -32 200 -16 -30 200 -15 minecraft:water
execute if score #zs room matches 4 run fill -31 199 -14 -29 199 -14 minecraft:clay
execute if score #zs room matches 4 run fill -31 200 -14 -29 200 -14 minecraft:water
execute if score #zs room matches 4 run fill -30 199 -13 -29 199 -12 minecraft:clay
execute if score #zs room matches 4 run fill -30 200 -13 -29 200 -12 minecraft:water
execute if score #zs room matches 4 run fill -30 199 -11 -30 199 -11 minecraft:clay
execute if score #zs room matches 4 run fill -30 200 -11 -30 200 -11 minecraft:water
execute if score #zs room matches 4 run fill -32 199 -7 -30 199 -5 minecraft:clay
execute if score #zs room matches 4 run fill -32 200 -7 -30 200 -5 minecraft:water
execute if score #zs room matches 4 run fill -45 199 -6 -42 199 -1 minecraft:clay
execute if score #zs room matches 4 run fill -45 200 -6 -42 200 -1 minecraft:water
execute if score #zs room matches 4 run fill -56 199 -5 -46 199 -2 minecraft:clay
execute if score #zs room matches 4 run fill -56 200 -5 -46 200 -2 minecraft:water
execute if score #zs room matches 4 run fill -41 199 -5 -41 199 -1 minecraft:clay
execute if score #zs room matches 4 run fill -41 200 -5 -41 200 -1 minecraft:water
execute if score #zs room matches 4 run fill -33 199 -2 -31 199 -2 minecraft:clay
execute if score #zs room matches 4 run fill -33 200 -2 -31 200 -2 minecraft:water
execute if score #zs room matches 4 run fill -56 199 -1 -55 199 -1 minecraft:clay
execute if score #zs room matches 4 run fill -56 200 -1 -55 200 -1 minecraft:water
execute if score #zs room matches 4 run fill -51 199 -1 -46 199 -1 minecraft:clay
execute if score #zs room matches 4 run fill -51 200 -1 -46 200 -1 minecraft:water
execute if score #zs room matches 4 run fill -51 199 11 -50 199 12 minecraft:clay
execute if score #zs room matches 4 run fill -51 200 11 -50 200 12 minecraft:water
execute if score #zs room matches 4 run fill -49 199 12 -49 199 13 minecraft:clay
execute if score #zs room matches 4 run fill -49 200 12 -49 200 13 minecraft:water
execute if score #zs room matches 4 run fill -33 200 -4 -31 200 -4 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -34 200 -3 -32 200 -3 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -33 200 -17 -33 200 -16 minecraft:sand
execute if score #zs room matches 4 run fill -31 200 -17 -29 200 -17 minecraft:sand
execute if score #zs room matches 4 run fill -28 200 -15 -28 200 -13 minecraft:sand
execute if score #zs room matches 4 run fill -29 200 -11 -29 200 -10 minecraft:sand
execute if score #zs room matches 4 run fill -42 200 -7 -41 200 -7 minecraft:sand
execute if score #zs room matches 4 run fill -57 200 -6 -55 200 -6 minecraft:sand
execute if score #zs room matches 4 run fill -41 200 -6 -40 200 -6 minecraft:sand
execute if score #zs room matches 4 run fill -57 200 -5 -57 200 0 minecraft:sand
execute if score #zs room matches 4 run fill -40 200 -5 -40 200 -2 minecraft:sand
execute if score #zs room matches 4 run fill -49 200 0 -42 200 0 minecraft:sand
execute if score #zs room matches 4 run fill -50 200 10 -49 200 10 minecraft:sand
execute if score #zs room matches 4 run fill -48 200 11 -48 200 12 minecraft:sand
execute if score #zs room matches 4 run fill -49 200 14 -48 200 14 minecraft:sand
execute if score #zs room matches 4 run setblock -55 200 -2 minecraft:seagrass
execute if score #zs room matches 4 run setblock -49 200 13 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -48 200 -5 minecraft:seagrass
execute if score #zs room matches 4 run setblock -46 200 -1 minecraft:seagrass
execute if score #zs room matches 4 run setblock -45 200 -5 minecraft:seagrass
execute if score #zs room matches 4 run setblock -44 200 -2 minecraft:seagrass
execute if score #zs room matches 4 run setblock -43 200 -3 minecraft:seagrass
execute if score #zs room matches 4 run setblock -42 200 -1 minecraft:seagrass
execute if score #zs room matches 4 run setblock -41 200 -4 minecraft:seagrass
execute if score #zs room matches 4 run setblock -32 200 -15 minecraft:seagrass
execute if score #zs room matches 4 run setblock -32 200 -7 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -30 200 -16 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock -30 200 -11 minecraft:seagrass
execute if score #zs room matches 4 run setblock -29 200 -14 minecraft:seagrass
execute if score #zs room matches 5 positioned -54 204 4 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -27 201 -17 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned -35 202 -15 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -35 204 -8 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -59 201 1 run function rlk:room/prop/fo_rock
execute if score #zs room matches 6 positioned -56 204 9 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned -57 201 -2 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -47 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -36 202 -15 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -47 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -50 203 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -42 201 12 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -58 201 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -51 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -43 201 -11 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -47 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -45 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -54 203 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -38 203 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -47 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -31 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -23 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -43 203 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -27 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -31 202 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -48 201 8 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -37 202 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -28 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -54 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -48 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 run setblock -52 209 6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -52 209 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -51 209 6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -51 209 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -50 209 6 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -49 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -49 209 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -48 209 -19 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -47 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -47 209 -17 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -46 209 -18 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -46 209 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -45 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -45 209 -18 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -45 209 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -22 207 -5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -22 207 -4 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -22 207 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned -27 201 -11 run function rlk:room/prop/fo_tree
return 7
