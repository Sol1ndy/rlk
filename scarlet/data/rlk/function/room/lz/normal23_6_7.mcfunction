# 구역 건설 (normal23_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -41 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -42 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -60 -21 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -41 -21 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -59 -21 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -59 -21 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 3 run fill -20 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill -19 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 5 run fill -19 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -16 200 -27 -12 200 -24 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -30 200 -54 -29 200 -53 minecraft:gravel
execute if score #zs room matches 5 run fill -7 200 -27 -3 200 -24 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 200 -59 -18 200 -58 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 200 -58 -20 200 -57 minecraft:calcite
execute if score #zs room matches 5 run fill -4 200 -41 -3 200 -38 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -60 209 -59 -60 210 -58 minecraft:diorite
execute if score #zs room matches 5 run fill -60 210 -50 -60 210 -45 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 202 -49 -60 203 -47 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 206 -52 -60 208 -52 minecraft:diorite
execute if score #zs room matches 5 run fill -54 203 -60 -50 206 -60 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -47 210 -60 -46 210 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -53 203 -60 -48 203 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -57 210 -60 -53 210 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -59 208 -60 -58 210 -60 minecraft:diorite
execute if score #zs room matches 5 run fill -51 210 -41 -50 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -59 204 -41 -55 205 -41 minecraft:calcite
execute if score #zs room matches 5 run fill -55 209 -41 -52 210 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill -49 201 -41 -47 204 -41 minecraft:calcite
execute if score #zs room matches 5 run fill -38 207 -60 -34 209 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -35 207 -60 -33 208 -60 minecraft:prismarine
execute if score #zs room matches 5 run fill -25 209 -60 -21 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -33 209 -60 -29 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -24 204 -60 -21 205 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -34 209 -41 -32 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -29 205 -41 -27 206 -41 minecraft:calcite
execute if score #zs room matches 5 run fill -29 209 -41 -24 210 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill -37 209 -41 -35 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -29 209 -41 -28 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 206 -55 -1 208 -55 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -1 202 -43 -1 204 -42 minecraft:diorite
execute if score #zs room matches 5 run fill -1 207 -46 -1 207 -41 minecraft:diorite
execute if score #zs room matches 5 run fill -10 202 -60 -5 202 -60 minecraft:diorite
execute if score #zs room matches 5 run fill -19 210 -60 -16 210 -60 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -18 210 -60 -15 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 209 -60 -20 210 -60 minecraft:prismarine
execute if score #zs room matches 5 run fill -20 209 -21 -20 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 201 -40 -20 202 -38 minecraft:calcite
execute if score #zs room matches 5 run fill -20 210 -30 -20 210 -27 minecraft:diorite
execute if score #zs room matches 5 run fill -1 210 -30 -1 210 -29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 210 -33 -1 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 210 -27 -1 210 -23 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 203 -33 -1 204 -29 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 210 -30 -1 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 209 -27 -1 210 -25 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -17 204 -21 -13 207 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -15 208 -21 -13 209 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -8 208 -21 -8 208 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -11 210 -21 -11 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -19 209 -21 -16 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -41 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -59 -21 210 -42 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -43 201 -59 -37 201 -59 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -59 -34 201 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -59 -24 201 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -58 -48 201 -58 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -58 -43 201 -58 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -58 -36 201 -58 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -57 -51 201 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -57 -47 201 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -57 -44 201 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -57 -35 201 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -56 -45 201 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -56 -35 201 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -56 -33 201 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -56 -25 201 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -55 -46 201 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -55 -26 201 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 -55 -17 201 -54 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -54 -35 201 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 -54 -22 201 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -54 -16 201 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 -53 -23 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 -53 -21 201 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -53 -17 201 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -53 -15 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -52 -52 201 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -52 -47 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -52 -24 201 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -52 -14 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -53 201 -51 -52 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -51 -48 201 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -51 -25 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -51 -13 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -50 -58 201 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 -50 -49 201 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -50 -45 201 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -58 201 -49 -56 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -49 -44 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -49 -36 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -55 201 -48 -55 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -48 -43 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -48 -37 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 -48 -15 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -48 -12 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -47 -38 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 -47 -23 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 -47 -21 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -47 -9 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -58 201 -46 -57 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 -46 -22 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 -46 -9 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -44 -8 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -43 -59 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -42 -7 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 -41 -6 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -40 -13 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -39 -17 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -36 -16 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -36 -8 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -34 -17 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -34 -14 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -33 -11 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 -33 -9 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -32 -10 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -59 -32 201 -57 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 -59 -32 202 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -59 -25 201 -57 minecraft:dirt
execute if score #zs room matches 6 run fill -26 202 -59 -25 202 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -58 -38 201 -57 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 -58 -38 202 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 -57 -49 201 -51 minecraft:dirt
execute if score #zs room matches 6 run fill -50 202 -57 -49 202 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -57 -43 201 -55 minecraft:dirt
execute if score #zs room matches 6 run fill -43 202 -57 -43 202 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -57 -37 201 -57 minecraft:dirt
execute if score #zs room matches 6 run fill -37 202 -57 -37 202 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -56 -48 201 -52 minecraft:dirt
execute if score #zs room matches 6 run fill -48 202 -56 -48 202 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -56 -44 201 -50 minecraft:dirt
execute if score #zs room matches 6 run fill -44 202 -56 -44 202 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -56 -42 201 -56 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 -56 -42 202 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -56 -38 201 -56 minecraft:dirt
execute if score #zs room matches 6 run fill -38 202 -56 -38 202 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -56 -26 201 -56 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 -56 -26 202 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -55 -47 201 -53 minecraft:dirt
execute if score #zs room matches 6 run fill -47 202 -55 -47 202 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -55 -45 201 -51 minecraft:dirt
execute if score #zs room matches 6 run fill -45 202 -55 -45 202 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -55 -35 201 -55 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 -55 -35 202 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -54 -36 201 -50 minecraft:dirt
execute if score #zs room matches 6 run fill -36 202 -54 -36 202 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 -53 -18 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill -20 202 -53 -18 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -52 -51 201 -51 minecraft:dirt
execute if score #zs room matches 6 run fill -51 202 -52 -51 202 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 -52 -21 201 -48 minecraft:dirt
execute if score #zs room matches 6 run fill -21 202 -52 -21 202 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -52 -17 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill -17 202 -52 -17 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -51 -43 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill -43 202 -51 -43 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -51 -37 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill -37 202 -51 -37 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 -51 -22 201 -47 minecraft:dirt
execute if score #zs room matches 6 run fill -22 202 -51 -22 202 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -51 -16 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill -16 202 -51 -16 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -50 -42 201 -48 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 -50 -42 202 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -50 -38 201 -48 minecraft:dirt
execute if score #zs room matches 6 run fill -38 202 -50 -38 202 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 -50 -23 201 -48 minecraft:dirt
execute if score #zs room matches 6 run fill -23 202 -50 -23 202 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -50 -15 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 -50 -15 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -49 -39 201 -48 minecraft:dirt
execute if score #zs room matches 6 run fill -41 202 -49 -39 202 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -46 -10 201 -45 minecraft:dirt
execute if score #zs room matches 6 run fill -11 202 -46 -10 202 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -44 -11 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill -11 202 -44 -11 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 -44 -9 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill -9 202 -44 -9 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -41 -10 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 -41 -10 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -40 -12 201 -34 minecraft:dirt
execute if score #zs room matches 6 run fill -12 202 -40 -12 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -39 -13 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -16 202 -39 -13 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -39 -8 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -8 202 -39 -8 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -36 -13 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 -36 -13 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -34 -13 201 -34 minecraft:dirt
execute if score #zs room matches 6 run fill -13 202 -34 -13 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -59 -30 202 -57 minecraft:dirt
execute if score #zs room matches 6 run fill -31 203 -59 -30 203 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -57 -27 202 -57 minecraft:dirt
execute if score #zs room matches 6 run fill -29 203 -57 -27 203 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -56 -39 202 -50 minecraft:dirt
execute if score #zs room matches 6 run fill -41 203 -56 -39 203 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -55 -42 202 -51 minecraft:dirt
execute if score #zs room matches 6 run fill -42 203 -55 -42 203 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -54 -43 202 -52 minecraft:dirt
execute if score #zs room matches 6 run fill -43 203 -54 -43 203 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -53 -37 202 -52 minecraft:dirt
execute if score #zs room matches 6 run fill -38 203 -53 -37 203 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -51 -38 202 -51 minecraft:dirt
execute if score #zs room matches 6 run fill -38 203 -51 -38 203 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -44 -10 202 -42 minecraft:dirt
execute if score #zs room matches 6 run fill -10 203 -44 -10 203 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -24 -19 205 -22 minecraft:diorite
execute if score #zs room matches 6 run fill -19 206 -24 -19 206 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -59 -27 207 -59 minecraft:calcite
execute if score #zs room matches 6 run fill -27 208 -59 -27 208 -59 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -56 -37 207 -54 minecraft:calcite
execute if score #zs room matches 6 run fill -37 208 -56 -37 208 -54 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -56 -14 207 -55 minecraft:calcite
execute if score #zs room matches 7 run fill -15 208 -56 -14 208 -55 minecraft:podzol
execute if score #zs room matches 7 run fill -38 201 -55 -38 207 -54 minecraft:calcite
execute if score #zs room matches 7 run fill -38 208 -55 -38 208 -54 minecraft:podzol
execute if score #zs room matches 7 run fill -59 201 -49 -59 207 -49 minecraft:calcite
execute if score #zs room matches 7 run fill -59 208 -49 -59 208 -49 minecraft:podzol
execute if score #zs room matches 7 run fill -59 201 -44 -59 207 -44 minecraft:calcite
execute if score #zs room matches 7 run fill -59 208 -44 -59 208 -44 minecraft:podzol
execute if score #zs room matches 7 run fill -10 201 -35 -10 207 -33 minecraft:calcite
execute if score #zs room matches 7 run fill -10 208 -35 -10 208 -33 minecraft:podzol
execute if score #zs room matches 7 run fill -11 201 -34 -11 207 -34 minecraft:calcite
execute if score #zs room matches 7 run fill -11 208 -34 -11 208 -34 minecraft:podzol
execute if score #zs room matches 7 run fill -13 201 -31 -12 207 -31 minecraft:calcite
execute if score #zs room matches 7 run fill -13 208 -31 -12 208 -31 minecraft:podzol
execute if score #zs room matches 7 run fill -12 201 -30 -12 207 -30 minecraft:calcite
execute if score #zs room matches 7 run fill -12 208 -30 -12 208 -30 minecraft:podzol
execute if score #zs room matches 7 run fill -29 201 -59 -28 207 -58 minecraft:diorite
execute if score #zs room matches 7 run fill -29 208 -59 -28 208 -58 minecraft:podzol
execute if score #zs room matches 7 run fill -27 201 -58 -27 207 -58 minecraft:diorite
execute if score #zs room matches 7 run fill -27 208 -58 -27 208 -58 minecraft:podzol
execute if score #zs room matches 7 run fill -36 201 -56 -36 207 -55 minecraft:diorite
execute if score #zs room matches 7 run fill -36 208 -56 -36 208 -55 minecraft:podzol
execute if score #zs room matches 7 run fill -59 201 -48 -59 207 -45 minecraft:diorite
execute if score #zs room matches 7 run fill -59 208 -48 -59 208 -45 minecraft:podzol
execute if score #zs room matches 7 run fill -9 201 -34 -9 207 -34 minecraft:diorite
execute if score #zs room matches 7 run fill -9 208 -34 -9 208 -34 minecraft:podzol
execute if score #zs room matches 7 run fill -14 201 -30 -13 207 -29 minecraft:diorite
execute if score #zs room matches 7 run fill -14 208 -30 -13 208 -29 minecraft:podzol
execute if score #zs room matches 7 run fill -20 199 -47 -17 199 -42 minecraft:clay
execute if score #zs room matches 7 run fill -20 200 -47 -17 200 -42 minecraft:water
execute if score #zs room matches 7 run fill -24 199 -44 -23 199 -42 minecraft:clay
execute if score #zs room matches 7 run fill -24 200 -44 -23 200 -42 minecraft:water
execute if score #zs room matches 7 run fill -20 199 -41 -18 199 -41 minecraft:clay
execute if score #zs room matches 7 run fill -20 200 -41 -18 200 -41 minecraft:water
execute if score #zs room matches 7 run fill -4 199 -39 -2 199 -26 minecraft:clay
execute if score #zs room matches 7 run fill -4 200 -39 -2 200 -26 minecraft:water
execute if score #zs room matches 7 run fill -5 199 -38 -5 199 -27 minecraft:clay
execute if score #zs room matches 7 run fill -5 200 -38 -5 200 -27 minecraft:water
execute if score #zs room matches 7 run fill -6 199 -34 -6 199 -29 minecraft:clay
execute if score #zs room matches 7 run fill -6 200 -34 -6 200 -29 minecraft:water
execute if score #zs room matches 7 run fill -7 199 -33 -7 199 -30 minecraft:clay
execute if score #zs room matches 7 run fill -7 200 -33 -7 200 -30 minecraft:water
execute if score #zs room matches 7 run fill -12 199 -27 -10 199 -27 minecraft:clay
execute if score #zs room matches 7 run fill -12 200 -27 -10 200 -27 minecraft:water
execute if score #zs room matches 7 run fill -13 199 -26 -11 199 -22 minecraft:clay
execute if score #zs room matches 7 run fill -13 200 -26 -11 200 -22 minecraft:water
execute if score #zs room matches 7 run fill -16 200 -47 -16 200 -41 minecraft:sand
execute if score #zs room matches 7 run fill -24 200 -45 -24 200 -45 minecraft:sand
execute if score #zs room matches 7 run fill -22 200 -43 -22 200 -42 minecraft:sand
execute if score #zs room matches 7 run fill -21 200 -42 -21 200 -42 minecraft:sand
execute if score #zs room matches 7 run fill -17 200 -41 -17 200 -41 minecraft:sand
execute if score #zs room matches 7 run fill -19 200 -40 -19 200 -40 minecraft:sand
execute if score #zs room matches 7 run fill -5 200 -40 -2 200 -40 minecraft:sand
execute if score #zs room matches 7 run fill -5 200 -39 -5 200 -39 minecraft:sand
execute if score #zs room matches 7 run fill -8 200 -32 -8 200 -29 minecraft:sand
execute if score #zs room matches 7 run fill -7 200 -29 -7 200 -29 minecraft:sand
execute if score #zs room matches 7 run fill -6 200 -28 -6 200 -26 minecraft:sand
execute if score #zs room matches 7 run fill -5 200 -26 -5 200 -25 minecraft:sand
execute if score #zs room matches 7 run fill -4 200 -25 -2 200 -25 minecraft:sand
execute if score #zs room matches 7 run setblock -24 200 -42 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 7 run setblock -19 200 -44 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 7 run setblock -17 200 -47 minecraft:seagrass
execute if score #zs room matches 7 run setblock -11 200 -27 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock -10 200 -27 minecraft:seagrass
execute if score #zs room matches 7 run setblock -6 200 -31 minecraft:seagrass
execute if score #zs room matches 7 run setblock -5 200 -34 minecraft:seagrass
execute if score #zs room matches 7 run setblock -5 200 -33 minecraft:seagrass
execute if score #zs room matches 7 run setblock -5 200 -30 minecraft:seagrass
execute if score #zs room matches 7 run setblock -4 200 -39 minecraft:seagrass
execute if score #zs room matches 7 run setblock -4 200 -26 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 7 run setblock -3 200 -37 minecraft:seagrass
execute if score #zs room matches 7 run setblock -3 200 -36 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock -3 200 -27 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 positioned -54 201 -51 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 7 positioned -48 201 -48 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned -16 203 -37 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -8 203 -38 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -22 203 -51 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned -9 201 -50 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned -42 203 -57 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned -35 201 -47 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -59 201 -52 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 7 positioned -15 201 -41 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned -26 202 -55 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned -22 202 -54 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 7 positioned -12 203 -38 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -56 201 -59 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 7 positioned -25 202 -47 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned -51 203 -52 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned -51 202 -54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -13 203 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -35 202 -54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -31 201 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -7 202 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -56 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -51 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -17 202 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -10 201 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -46 201 -47 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -35 201 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -8 202 -42 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -47 201 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -57 201 -52 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -14 201 -53 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -24 201 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -15 203 -49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -10 201 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -30 204 -57 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -30 201 -53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -15 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -7 202 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -6 201 -44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -51 201 -59 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -33 201 -45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -24 202 -57 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -49 203 -54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -43 202 -47 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -4 201 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -46 201 -42 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -19 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -38 201 -43 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -29 201 -47 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -3 201 -56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -50 201 -45 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -9 203 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 run setblock -59 209 -47 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -59 209 -46 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -38 209 -54 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -37 209 -56 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -37 209 -55 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -37 209 -54 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -29 209 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -28 209 -58 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -27 209 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -27 209 -58 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -19 207 -22 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -15 209 -55 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -14 209 -56 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -14 209 -55 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -14 209 -30 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -14 209 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -13 209 -31 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -12 209 -31 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -12 209 -30 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -10 209 -35 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -10 209 -33 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -9 209 -34 minecraft:short_grass keep
return 8
