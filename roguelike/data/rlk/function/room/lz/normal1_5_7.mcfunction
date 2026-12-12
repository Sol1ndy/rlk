# 구역 건설 (normal1_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -20 -42 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -20 -42 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 19 -42 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 0 -42 208 18 minecraft:air
execute if score #zs room matches 3 run fill -59 209 0 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill -40 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 5 run fill -40 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -27 200 -23 -23 200 -22 minecraft:moss_block
execute if score #zs room matches 5 run fill -56 200 -11 -55 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -52 200 -34 -49 200 -33 minecraft:moss_block
execute if score #zs room matches 5 run fill -56 200 8 -54 200 10 minecraft:moss_block
execute if score #zs room matches 5 run fill -47 200 -20 -45 200 -19 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -47 200 9 -45 200 10 minecraft:gravel
execute if score #zs room matches 5 run fill -56 200 -13 -53 200 -12 minecraft:calcite
execute if score #zs room matches 5 run fill -43 200 6 -42 200 8 minecraft:gravel
execute if score #zs room matches 5 run fill -38 200 -33 -37 200 -30 minecraft:moss_block
execute if score #zs room matches 5 run fill -53 200 13 -52 200 16 minecraft:gravel
execute if score #zs room matches 5 run fill -57 200 -12 -55 200 -10 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 201 -35 -60 202 -32 minecraft:calcite
execute if score #zs room matches 5 run fill -60 209 -26 -60 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 -29 -60 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 -39 -60 210 -38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 202 -30 -60 202 -26 minecraft:diorite
execute if score #zs room matches 5 run fill -50 208 -40 -45 209 -40 minecraft:calcite
execute if score #zs room matches 5 run fill -56 209 -40 -51 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -54 209 -40 -52 210 -40 minecraft:diorite
execute if score #zs room matches 5 run fill -57 209 -40 -55 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -40 -56 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 204 -16 -60 206 -11 minecraft:diorite
execute if score #zs room matches 5 run fill -60 209 -16 -60 210 -14 minecraft:diorite
execute if score #zs room matches 5 run fill -60 208 -14 -60 210 -11 minecraft:prismarine
execute if score #zs room matches 5 run fill -60 201 -15 -60 201 -15 minecraft:diorite
execute if score #zs room matches 5 run fill -41 201 -20 -41 203 -17 minecraft:calcite
execute if score #zs room matches 5 run fill -41 210 -9 -41 210 -5 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 208 5 -60 210 7 minecraft:calcite
execute if score #zs room matches 5 run fill -60 210 7 -60 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 201 12 -60 201 12 minecraft:calcite
execute if score #zs room matches 5 run fill -60 210 5 -60 210 10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 10 -60 210 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -41 207 14 -41 207 17 minecraft:calcite
execute if score #zs room matches 5 run fill -41 210 12 -41 210 15 minecraft:moss_block
execute if score #zs room matches 5 run fill -41 203 8 -41 203 12 minecraft:prismarine
execute if score #zs room matches 5 run fill -41 205 12 -41 207 16 minecraft:diorite
execute if score #zs room matches 5 run fill -41 210 5 -41 210 5 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -50 210 19 -46 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -55 204 19 -55 207 19 minecraft:moss_block
execute if score #zs room matches 5 run fill -46 202 19 -43 205 19 minecraft:diorite
execute if score #zs room matches 5 run fill -21 207 -32 -21 207 -29 minecraft:diorite
execute if score #zs room matches 5 run fill -21 203 -29 -21 203 -28 minecraft:calcite
execute if score #zs room matches 5 run fill -21 203 -30 -21 206 -25 minecraft:diorite
execute if score #zs room matches 5 run fill -21 210 -24 -21 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -27 210 -40 -27 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -37 204 -40 -33 206 -40 minecraft:calcite
execute if score #zs room matches 5 run fill -33 210 -40 -28 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -25 201 -40 -24 201 -40 minecraft:diorite
execute if score #zs room matches 5 run fill -32 205 -40 -31 208 -40 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -31 210 -21 -26 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -32 209 -21 -27 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -33 210 -21 -33 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -34 204 -21 -30 206 -21 minecraft:diorite
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -39 -41 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -20 -42 210 -1 minecraft:air
execute if score #zs room matches 5 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 19 -42 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -42 210 18 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -42 201 -39 -41 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -38 -49 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -38 -43 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -38 -31 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -37 -53 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -37 -48 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -37 -42 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -37 -32 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -36 -54 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -36 -48 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -36 -44 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -35 -49 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 -35 -34 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -34 -41 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -33 -33 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 -30 -41 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -28 -58 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -26 -55 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -25 -52 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -24 -51 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -22 -51 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -21 -52 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -20 -53 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -9 -50 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -8 -53 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -8 -49 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -8 -47 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -7 -54 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -7 -48 201 -3 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -7 -46 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -6 -56 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -6 -54 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -5 -58 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -3 -59 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -3 -50 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -3 -45 201 -1 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -2 -58 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -2 -52 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -2 -44 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -1 -51 201 -1 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -1 -43 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 0 -56 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 0 -53 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 1 -55 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 1 -42 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 3 -52 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 3 -44 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 4 -53 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 5 -51 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 5 -45 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 6 -49 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 6 -46 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 7 -48 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 8 -49 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 8 -47 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 -39 -35 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -40 202 -39 -35 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -38 -34 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -38 -34 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -37 -50 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 -37 -50 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 -37 -41 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill -41 202 -37 -41 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -36 -53 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 -36 -53 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -36 -49 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 -36 -49 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -35 -42 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 -35 -42 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -26 -58 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 -26 -58 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -25 -59 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 -25 -59 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -25 -55 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 -25 -55 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -24 -53 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 -24 -53 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -23 -53 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 -23 -53 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -22 -52 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 -22 -52 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -21 -54 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 -21 -54 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -6 -55 201 0 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 -6 -55 202 0 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -5 -56 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 -5 -56 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -5 -53 201 -1 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 -5 -53 202 -1 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -3 -58 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 -3 -58 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -3 -52 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 -3 -52 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -2 -48 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -2 -48 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -1 -56 201 -1 minecraft:dirt
execute if score #zs room matches 5 run fill -56 202 -1 -56 202 -1 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -1 -49 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -1 -49 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -1 -46 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 -1 -46 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 0 -51 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 0 -51 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 0 -45 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill -45 202 0 -45 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 2 -52 201 2 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 2 -52 202 2 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 2 -44 201 2 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 2 -44 202 2 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -25 -58 202 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -58 203 -25 -58 203 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -24 -59 202 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -59 203 -24 -59 203 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -24 -55 202 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -57 203 -24 -55 203 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -23 -54 202 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -54 203 -23 -54 203 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -37 -46 206 -36 minecraft:calcite
execute if score #zs room matches 5 run fill -46 207 -37 -46 207 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -36 -45 206 -36 minecraft:calcite
execute if score #zs room matches 5 run fill -45 207 -36 -45 207 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -37 -45 206 -37 minecraft:diorite
execute if score #zs room matches 5 run fill -45 207 -37 -45 207 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -30 -31 206 -29 minecraft:diorite
execute if score #zs room matches 5 run fill -32 207 -30 -31 207 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -39 -29 207 -39 minecraft:calcite
execute if score #zs room matches 5 run fill -34 208 -39 -29 208 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -36 -55 207 -36 minecraft:calcite
execute if score #zs room matches 5 run fill -57 208 -36 -55 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -35 -56 207 -35 minecraft:calcite
execute if score #zs room matches 5 run fill -57 208 -35 -56 208 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -32 -28 207 -31 minecraft:calcite
execute if score #zs room matches 5 run fill -29 208 -32 -28 208 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -10 -48 207 -8 minecraft:calcite
execute if score #zs room matches 5 run fill -48 208 -10 -48 208 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -9 -47 207 -9 minecraft:calcite
execute if score #zs room matches 5 run fill -47 208 -9 -47 208 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -1 -57 207 -1 minecraft:calcite
execute if score #zs room matches 5 run fill -59 208 -1 -57 208 -1 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 0 -57 207 3 minecraft:calcite
execute if score #zs room matches 5 run fill -57 208 0 -57 208 3 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 2 -58 207 3 minecraft:calcite
execute if score #zs room matches 5 run fill -59 208 2 -58 208 3 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 6 -55 207 7 minecraft:calcite
execute if score #zs room matches 5 run fill -55 208 6 -55 208 7 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -37 -55 207 -37 minecraft:diorite
execute if score #zs room matches 5 run fill -56 208 -37 -55 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -9 -49 207 -9 minecraft:diorite
execute if score #zs room matches 5 run fill -49 208 -9 -49 208 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 0 -58 207 1 minecraft:diorite
execute if score #zs room matches 5 run fill -59 208 0 -58 208 1 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 6 -54 207 7 minecraft:diorite
execute if score #zs room matches 5 run fill -54 208 6 -54 208 7 minecraft:podzol
execute if score #zs room matches 5 run fill -40 199 -34 -36 199 -25 minecraft:clay
execute if score #zs room matches 5 run fill -40 200 -34 -36 200 -25 minecraft:water
execute if score #zs room matches 5 run fill -30 199 -27 -27 199 -26 minecraft:clay
execute if score #zs room matches 5 run fill -30 200 -27 -27 200 -26 minecraft:water
execute if score #zs room matches 5 run fill -45 199 -26 -43 199 -26 minecraft:clay
execute if score #zs room matches 5 run fill -45 200 -26 -43 200 -26 minecraft:water
execute if score #zs room matches 5 run fill -31 199 -26 -31 199 -25 minecraft:clay
execute if score #zs room matches 5 run fill -31 200 -26 -31 200 -25 minecraft:water
execute if score #zs room matches 5 run fill -46 199 -25 -44 199 -24 minecraft:clay
execute if score #zs room matches 5 run fill -46 200 -25 -44 200 -24 minecraft:water
execute if score #zs room matches 5 run fill -35 199 -25 -32 199 -24 minecraft:clay
execute if score #zs room matches 5 run fill -35 200 -25 -32 200 -24 minecraft:water
execute if score #zs room matches 5 run fill -47 199 -21 -45 199 -21 minecraft:clay
execute if score #zs room matches 5 run fill -47 200 -21 -45 200 -21 minecraft:water
execute if score #zs room matches 5 run fill -59 199 -19 -54 199 -9 minecraft:clay
execute if score #zs room matches 5 run fill -59 200 -19 -54 200 -9 minecraft:water
execute if score #zs room matches 5 run fill -59 199 -8 -55 199 -8 minecraft:clay
execute if score #zs room matches 5 run fill -59 200 -8 -55 200 -8 minecraft:water
execute if score #zs room matches 5 run fill -52 199 8 -50 199 10 minecraft:clay
execute if score #zs room matches 5 run fill -52 200 8 -50 200 10 minecraft:water
execute if score #zs room matches 5 run fill -49 199 9 -46 199 9 minecraft:clay
execute if score #zs room matches 5 run fill -49 200 9 -46 200 9 minecraft:water
execute if score #zs room matches 5 run fill -49 199 10 -47 199 10 minecraft:clay
execute if score #zs room matches 5 run fill -49 200 10 -47 200 10 minecraft:water
execute if score #zs room matches 5 run fill -53 199 11 -52 199 13 minecraft:clay
execute if score #zs room matches 5 run fill -53 200 11 -52 200 13 minecraft:water
execute if score #zs room matches 5 run fill -54 199 14 -53 199 14 minecraft:clay
execute if score #zs room matches 5 run fill -54 200 14 -53 200 14 minecraft:water
execute if score #zs room matches 5 run fill -55 199 15 -54 199 18 minecraft:clay
execute if score #zs room matches 5 run fill -55 200 15 -54 200 18 minecraft:water
execute if score #zs room matches 5 run fill -47 200 -23 -45 200 -23 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -46 200 -22 -44 200 -22 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -35 200 -34 -35 200 -26 minecraft:sand
execute if score #zs room matches 5 run fill -41 200 -29 -41 200 -24 minecraft:sand
execute if score #zs room matches 5 run fill -40 200 -24 -36 200 -24 minecraft:sand
execute if score #zs room matches 5 run fill -53 200 -19 -53 200 -9 minecraft:sand
execute if score #zs room matches 5 run fill -54 200 -8 -54 200 -8 minecraft:sand
execute if score #zs room matches 5 run fill -59 200 -7 -58 200 -7 minecraft:sand
execute if score #zs room matches 5 run fill -52 200 7 -52 200 7 minecraft:sand
execute if score #zs room matches 5 run fill -46 200 8 -46 200 8 minecraft:sand
execute if score #zs room matches 5 run fill -45 200 9 -45 200 10 minecraft:sand
execute if score #zs room matches 5 run fill -53 200 10 -53 200 10 minecraft:sand
execute if score #zs room matches 5 run fill -51 200 11 -51 200 11 minecraft:sand
execute if score #zs room matches 5 run fill -49 200 11 -47 200 11 minecraft:sand
execute if score #zs room matches 5 run setblock -59 200 -8 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -58 200 -8 minecraft:seagrass
execute if score #zs room matches 5 run setblock -57 200 -12 minecraft:seagrass
execute if score #zs room matches 5 run setblock -56 200 -18 minecraft:seagrass
execute if score #zs room matches 5 run setblock -55 200 -12 minecraft:seagrass
execute if score #zs room matches 5 run setblock -55 200 -11 minecraft:seagrass
execute if score #zs room matches 5 run setblock -53 200 13 minecraft:seagrass
execute if score #zs room matches 5 run setblock -52 200 10 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -52 200 12 minecraft:seagrass
execute if score #zs room matches 5 run setblock -51 200 9 minecraft:seagrass
execute if score #zs room matches 5 run setblock -51 200 10 minecraft:seagrass
execute if score #zs room matches 5 run setblock -50 200 10 minecraft:seagrass
execute if score #zs room matches 5 run setblock -49 200 10 minecraft:seagrass
execute if score #zs room matches 5 run setblock -47 200 -21 minecraft:seagrass
execute if score #zs room matches 5 run setblock -47 200 10 minecraft:seagrass
execute if score #zs room matches 5 run setblock -44 200 -25 minecraft:seagrass
execute if score #zs room matches 5 run setblock -40 200 -33 minecraft:seagrass
execute if score #zs room matches 5 run setblock -40 200 -28 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -40 200 -26 minecraft:seagrass
execute if score #zs room matches 5 run setblock -39 200 -25 minecraft:seagrass
execute if score #zs room matches 5 run setblock -36 200 -32 minecraft:seagrass
execute if score #zs room matches 5 run setblock -36 200 -27 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -36 200 -26 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 positioned -31 201 -22 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned -56 201 12 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -59 204 -22 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned -56 203 -4 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 7 positioned -50 201 18 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned -59 201 12 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -43 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -45 201 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -38 202 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -43 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -50 201 -20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -58 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -34 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -49 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -53 202 4 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -31 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -52 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -30 201 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -34 202 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -56 202 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -43 202 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -52 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -48 201 13 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -44 201 -21 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -43 202 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -59 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -26 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -42 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -51 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -50 201 13 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -41 202 -39 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -51 202 -20 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -44 201 -20 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -41 201 -21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -46 203 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -34 203 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -45 203 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -23 201 -22 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -47 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -22 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 run setblock -59 209 0 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -59 209 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -59 209 3 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -58 209 0 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -58 209 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -58 209 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -58 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -57 209 -36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -57 209 -35 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -57 209 -1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -57 209 0 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -57 209 1 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -57 209 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -56 209 -37 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -56 209 -36 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -55 209 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -55 209 -36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -55 209 6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -54 209 6 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -54 209 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -49 209 -9 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -48 209 -8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -47 209 -9 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -34 209 -39 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -32 208 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -31 209 -39 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -31 208 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -30 209 -39 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -29 209 -39 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -29 209 -32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned -55 201 10 run function rlk:room/prop/fo_tree_b
return 8
