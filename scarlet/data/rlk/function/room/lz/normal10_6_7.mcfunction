# 구역 건설 (normal10_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -40 -22 208 -21 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -40 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 5 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -38 200 -58 -35 200 -57 minecraft:moss_block
execute if score #zs room matches 5 run fill -24 200 -5 -22 200 -2 minecraft:gravel
execute if score #zs room matches 5 run fill -34 200 -19 -30 200 -16 minecraft:gravel
execute if score #zs room matches 5 run fill -30 200 -3 -29 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -29 200 -18 -28 200 -17 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -37 200 -30 -35 200 -27 minecraft:moss_block
execute if score #zs room matches 5 run fill -33 200 -17 -31 200 -16 minecraft:moss_block
execute if score #zs room matches 5 run fill -25 200 -51 -24 200 -50 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -35 200 -29 -34 200 -27 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 201 -37 -60 203 -33 minecraft:prismarine
execute if score #zs room matches 5 run fill -60 202 -36 -60 205 -34 minecraft:diorite
execute if score #zs room matches 5 run fill -60 210 -32 -60 210 -27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -43 210 -40 -43 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -49 209 -40 -45 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -48 206 -40 -45 207 -40 minecraft:prismarine
execute if score #zs room matches 5 run fill -54 203 -21 -50 203 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -45 210 -21 -42 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -56 209 -21 -51 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 -46 -40 210 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 -46 -40 210 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 209 -48 -40 210 -46 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 208 -50 -21 210 -45 minecraft:calcite
execute if score #zs room matches 5 run fill -21 201 -49 -21 204 -46 minecraft:calcite
execute if score #zs room matches 5 run fill -21 210 -54 -21 210 -54 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 209 -60 -21 210 -58 minecraft:calcite
execute if score #zs room matches 5 run fill -21 210 -58 -21 210 -55 minecraft:calcite
execute if score #zs room matches 5 run fill -21 210 -49 -21 210 -47 minecraft:diorite
execute if score #zs room matches 5 run fill -24 210 -60 -23 210 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -35 205 -60 -35 206 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -34 207 -60 -33 210 -60 minecraft:diorite
execute if score #zs room matches 5 run fill -28 204 -60 -25 206 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 210 -39 -21 210 -39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 207 -37 -21 207 -37 minecraft:prismarine
execute if score #zs room matches 5 run fill -21 202 -40 -21 204 -38 minecraft:calcite
execute if score #zs room matches 5 run fill -21 210 -36 -21 210 -33 minecraft:prismarine
execute if score #zs room matches 5 run fill -40 208 -12 -40 210 -7 minecraft:diorite
execute if score #zs room matches 5 run fill -40 210 -13 -40 210 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 -8 -40 209 -5 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 210 -5 -40 210 -2 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 -15 -40 210 -11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 210 -12 -40 210 -9 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -21 202 -11 -21 205 -10 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 206 -7 -21 208 -4 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -21 203 -6 -21 203 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 209 -14 -21 210 -12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -32 205 -1 -27 208 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -33 210 -1 -29 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -26 205 -1 -26 208 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -39 -41 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -27 201 -59 -26 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -58 -28 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -57 -27 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -56 -22 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -47 -22 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -46 -31 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -46 -27 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -45 -34 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -45 -29 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -44 -35 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -44 -28 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -44 -26 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -43 -36 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -43 -27 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -43 -22 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -42 -37 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -42 -27 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -41 -38 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -41 -26 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 -40 -40 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -39 -52 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -39 -41 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -38 -51 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -37 -50 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -37 -41 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -37 -39 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -37 -36 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -37 -28 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -35 -29 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -34 -52 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -34 -35 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -31 -44 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 -21 -38 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -20 -39 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -15 -30 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -12 -31 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -11 -36 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -11 -28 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -10 -28 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -9 -29 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -8 -31 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -7 -32 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -32 -46 201 -32 minecraft:calcite
execute if score #zs room matches 5 run fill -46 202 -32 -46 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -32 -44 201 -32 minecraft:diorite
execute if score #zs room matches 5 run fill -44 202 -32 -44 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -59 -22 201 -57 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -59 -22 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -57 -26 201 -57 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -57 -26 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -46 -22 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -46 -22 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -45 -25 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -45 -25 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -44 -30 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -44 -30 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -44 -22 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -44 -22 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -43 -34 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -43 -34 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -43 -29 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 -43 -29 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -42 -35 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 -42 -35 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -42 -28 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 -42 -28 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -41 -36 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 -41 -36 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -41 -28 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 -41 -28 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -38 -35 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -38 -35 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -38 -29 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 -38 -29 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -37 -34 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -37 -34 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -36 -30 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 -36 -30 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -32 -45 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill -45 202 -32 -45 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -11 -30 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -11 -30 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -10 -29 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 -10 -29 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -9 -31 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 -9 -31 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -8 -32 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 -8 -32 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -37 -46 202 -33 minecraft:calcite
execute if score #zs room matches 5 run fill -48 203 -37 -46 203 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -36 -49 202 -33 minecraft:calcite
execute if score #zs room matches 5 run fill -49 203 -36 -49 203 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -36 -43 202 -33 minecraft:calcite
execute if score #zs room matches 5 run fill -45 203 -36 -43 203 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -10 -35 202 -10 minecraft:calcite
execute if score #zs room matches 5 run fill -35 203 -10 -35 203 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -37 -49 202 -37 minecraft:diorite
execute if score #zs room matches 5 run fill -49 203 -37 -49 203 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -37 -43 202 -37 minecraft:diorite
execute if score #zs room matches 5 run fill -45 203 -37 -43 203 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -45 -22 202 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -24 203 -45 -22 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -43 -31 202 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -33 203 -43 -31 203 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -42 -34 202 -38 minecraft:dirt
execute if score #zs room matches 5 run fill -34 203 -42 -34 203 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -42 -30 202 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -30 203 -42 -30 203 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -41 -35 202 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -35 203 -41 -35 203 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -41 -29 202 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -29 203 -41 -29 203 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -10 -31 202 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -34 203 -10 -31 203 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -9 -32 202 -9 minecraft:dirt
execute if score #zs room matches 5 run fill -32 203 -9 -32 203 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -9 -33 203 -7 minecraft:calcite
execute if score #zs room matches 5 run fill -39 204 -9 -33 204 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -6 -34 203 -4 minecraft:calcite
execute if score #zs room matches 5 run fill -36 204 -6 -34 204 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -4 -37 203 -4 minecraft:calcite
execute if score #zs room matches 5 run fill -39 204 -4 -37 204 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -4 -33 203 -4 minecraft:calcite
execute if score #zs room matches 5 run fill -33 204 -4 -33 204 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -6 -37 203 -5 minecraft:diorite
execute if score #zs room matches 5 run fill -39 204 -6 -37 204 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -6 -33 203 -5 minecraft:diorite
execute if score #zs room matches 5 run fill -33 204 -6 -33 204 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -55 -32 206 -54 minecraft:calcite
execute if score #zs room matches 5 run fill -33 207 -55 -32 207 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -51 -30 206 -51 minecraft:calcite
execute if score #zs room matches 5 run fill -30 207 -51 -30 207 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -50 -31 206 -50 minecraft:calcite
execute if score #zs room matches 5 run fill -31 207 -50 -31 207 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -46 -38 206 -45 minecraft:calcite
execute if score #zs room matches 5 run fill -39 207 -46 -38 207 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -33 -36 206 -32 minecraft:calcite
execute if score #zs room matches 5 run fill -36 207 -33 -36 207 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -32 -37 206 -31 minecraft:calcite
execute if score #zs room matches 5 run fill -38 207 -32 -37 207 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -27 -48 206 -27 minecraft:calcite
execute if score #zs room matches 5 run fill -49 207 -27 -48 207 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -26 -48 206 -26 minecraft:calcite
execute if score #zs room matches 5 run fill -48 207 -26 -48 207 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -24 -53 206 -22 minecraft:calcite
execute if score #zs room matches 5 run fill -54 207 -24 -53 207 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -22 -55 206 -22 minecraft:calcite
execute if score #zs room matches 5 run fill -55 207 -22 -55 207 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -52 -31 206 -51 minecraft:diorite
execute if score #zs room matches 5 run fill -31 207 -52 -31 207 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -51 -32 206 -51 minecraft:diorite
execute if score #zs room matches 5 run fill -32 207 -51 -32 207 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -44 -38 206 -43 minecraft:diorite
execute if score #zs room matches 5 run fill -39 207 -44 -38 207 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -33 -37 206 -33 minecraft:diorite
execute if score #zs room matches 5 run fill -37 207 -33 -37 207 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -26 -49 206 -25 minecraft:diorite
execute if score #zs room matches 5 run fill -50 207 -26 -49 207 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -24 -55 206 -23 minecraft:diorite
execute if score #zs room matches 5 run fill -55 207 -24 -55 207 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -28 186 -21 -21 199 -13 minecraft:stone
execute if score #zs room matches 5 run fill -37 186 -19 -32 199 -14 minecraft:stone
execute if score #zs room matches 6 run fill -27 186 -20 -22 186 -14 minecraft:clay
execute if score #zs room matches 7 run fill -27 187 -20 -22 188 -14 minecraft:water
execute if score #zs room matches 8 run fill -27 189 -20 -22 201 -14 minecraft:air
execute if score #zs room matches 9 run fill -36 186 -18 -33 186 -15 minecraft:clay
execute if score #zs room matches 9 run fill -36 187 -18 -33 188 -15 minecraft:water
execute if score #zs room matches 9 run fill -36 189 -18 -33 201 -15 minecraft:air
execute if score #zs room matches 9 run fill -27 199 -55 -22 199 -52 minecraft:clay
execute if score #zs room matches 9 run fill -27 200 -55 -22 200 -52 minecraft:water
execute if score #zs room matches 9 run fill -27 199 -51 -26 199 -51 minecraft:clay
execute if score #zs room matches 9 run fill -27 200 -51 -26 200 -51 minecraft:water
execute if score #zs room matches 9 run fill -23 199 -51 -22 199 -50 minecraft:clay
execute if score #zs room matches 9 run fill -23 200 -51 -22 200 -50 minecraft:water
execute if score #zs room matches 9 run fill -25 199 -49 -24 199 -48 minecraft:clay
execute if score #zs room matches 9 run fill -25 200 -49 -24 200 -48 minecraft:water
execute if score #zs room matches 9 run fill -25 199 -40 -24 199 -38 minecraft:clay
execute if score #zs room matches 9 run fill -25 200 -40 -24 200 -38 minecraft:water
execute if score #zs room matches 9 run fill -50 199 -39 -45 199 -38 minecraft:clay
execute if score #zs room matches 9 run fill -50 200 -39 -45 200 -38 minecraft:water
execute if score #zs room matches 9 run fill -26 199 -38 -26 199 -37 minecraft:clay
execute if score #zs room matches 9 run fill -26 200 -38 -26 200 -37 minecraft:water
execute if score #zs room matches 9 run fill -27 199 -37 -27 199 -36 minecraft:clay
execute if score #zs room matches 9 run fill -27 200 -37 -27 200 -36 minecraft:water
execute if score #zs room matches 9 run fill -57 199 -34 -53 199 -32 minecraft:clay
execute if score #zs room matches 9 run fill -57 200 -34 -53 200 -32 minecraft:water
execute if score #zs room matches 9 run fill -56 199 -31 -54 199 -31 minecraft:clay
execute if score #zs room matches 9 run fill -56 200 -31 -54 200 -31 minecraft:water
execute if score #zs room matches 9 run fill -27 199 -11 -26 199 -7 minecraft:clay
execute if score #zs room matches 9 run fill -27 200 -11 -26 200 -7 minecraft:water
execute if score #zs room matches 9 run fill -26 199 -6 -25 199 -4 minecraft:clay
execute if score #zs room matches 9 run fill -26 200 -6 -25 200 -4 minecraft:water
execute if score #zs room matches 9 run fill -27 199 -3 -26 199 -2 minecraft:clay
execute if score #zs room matches 9 run fill -27 200 -3 -26 200 -2 minecraft:water
execute if score #zs room matches 9 run fill -25 200 -51 -24 200 -51 minecraft:spruce_planks
execute if score #zs room matches 9 run fill -26 200 -50 -25 200 -50 minecraft:spruce_planks
execute if score #zs room matches 9 run fill -28 200 -55 -28 200 -50 minecraft:sand
execute if score #zs room matches 9 run fill -27 200 -50 -27 200 -50 minecraft:sand
execute if score #zs room matches 9 run fill -24 200 -50 -24 200 -50 minecraft:sand
execute if score #zs room matches 9 run fill -23 200 -49 -22 200 -49 minecraft:sand
execute if score #zs room matches 9 run fill -25 200 -41 -23 200 -41 minecraft:sand
execute if score #zs room matches 9 run fill -23 200 -40 -23 200 -38 minecraft:sand
execute if score #zs room matches 9 run fill -51 200 -39 -51 200 -39 minecraft:sand
execute if score #zs room matches 9 run fill -27 200 -35 -27 200 -35 minecraft:sand
execute if score #zs room matches 9 run fill -58 200 -34 -58 200 -34 minecraft:sand
execute if score #zs room matches 9 run fill -58 200 -32 -58 200 -31 minecraft:sand
execute if score #zs room matches 9 run fill -57 200 -31 -57 200 -31 minecraft:sand
execute if score #zs room matches 9 run fill -53 200 -31 -53 200 -30 minecraft:sand
execute if score #zs room matches 9 run fill -56 200 -30 -54 200 -30 minecraft:sand
execute if score #zs room matches 9 run fill -25 200 -11 -25 200 -11 minecraft:sand
execute if score #zs room matches 9 run fill -28 200 -8 -28 200 -8 minecraft:sand
execute if score #zs room matches 9 run fill -25 200 -8 -25 200 -8 minecraft:sand
execute if score #zs room matches 9 run setblock -55 200 -34 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 9 run setblock -54 200 -33 minecraft:seagrass
execute if score #zs room matches 9 run setblock -49 200 -39 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock -27 200 -51 minecraft:seagrass
execute if score #zs room matches 9 run setblock -26 200 -55 minecraft:seagrass
execute if score #zs room matches 9 run setblock -26 200 -53 minecraft:seagrass
execute if score #zs room matches 9 run setblock -26 200 -51 minecraft:seagrass
execute if score #zs room matches 9 run setblock -26 200 -38 minecraft:seagrass
execute if score #zs room matches 9 run setblock -26 200 -8 minecraft:seagrass
execute if score #zs room matches 9 run setblock -26 200 -6 minecraft:seagrass
execute if score #zs room matches 9 run setblock -26 200 -5 minecraft:seagrass
execute if score #zs room matches 9 run setblock -25 200 -53 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 9 run setblock -25 200 -49 minecraft:seagrass
execute if score #zs room matches 9 run setblock -25 200 -40 minecraft:seagrass
execute if score #zs room matches 9 run setblock -25 200 -6 minecraft:seagrass
execute if score #zs room matches 9 run setblock -25 200 -5 minecraft:seagrass
execute if score #zs room matches 9 run setblock -24 200 -55 minecraft:seagrass
execute if score #zs room matches 9 run setblock -23 200 -55 minecraft:seagrass
execute if score #zs room matches 9 run setblock -22 200 -50 minecraft:seagrass
execute if score #zs room matches 9 positioned -46 204 -35 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -27 201 -25 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned -38 202 -21 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -41 201 -27 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -33 201 -21 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -37 205 -4 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -32 204 -40 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -44 201 -22 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned -43 201 -32 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned -53 202 -39 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -37 201 -13 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -57 202 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -39 202 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -41 201 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -35 203 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -48 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -36 203 -42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -36 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -23 202 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -28 203 -41 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -52 202 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -33 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -25 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -30 201 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -32 201 -59 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -24 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -45 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -58 201 -34 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -30 201 -47 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -27 201 -44 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -32 202 -12 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -27 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -34 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -32 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -28 201 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -26 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -53 202 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -50 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -36 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -54 202 -35 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -54 201 -28 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -29 204 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -37 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -54 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -25 201 -24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 run setblock -55 208 -24 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -55 208 -23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -54 208 -24 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -54 208 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -53 208 -24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -53 208 -22 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -50 208 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -49 208 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -49 208 -25 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -48 208 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -39 208 -46 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -39 208 -45 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -39 208 -44 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -38 208 -46 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -38 208 -44 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -38 208 -43 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -38 208 -32 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -38 208 -31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -36 208 -32 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -32 208 -55 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -32 208 -54 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -30 208 -51 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 positioned -37 201 -53 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 10 positioned -30 201 -21 run function rlk:room/prop/fo_tree_b
return 10
