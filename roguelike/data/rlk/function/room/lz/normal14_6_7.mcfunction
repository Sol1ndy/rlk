# 구역 건설 (normal14_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -21 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 5 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -35 200 -35 -31 200 -34 minecraft:calcite
execute if score #zs room matches 5 run fill -34 200 -8 -33 200 -7 minecraft:gravel
execute if score #zs room matches 5 run fill -30 200 -21 -28 200 -20 minecraft:calcite
execute if score #zs room matches 5 run fill -38 200 -39 -37 200 -38 minecraft:moss_block
execute if score #zs room matches 5 run fill -30 200 -23 -29 200 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill -24 200 -27 -22 200 -26 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 209 -28 -60 210 -28 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -38 -60 210 -33 minecraft:calcite
execute if score #zs room matches 5 run fill -60 210 -28 -60 210 -24 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -51 203 -40 -50 205 -40 minecraft:calcite
execute if score #zs room matches 5 run fill -54 201 -40 -53 203 -40 minecraft:calcite
execute if score #zs room matches 5 run fill -59 210 -40 -57 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -53 210 -40 -51 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -46 204 -40 -41 207 -40 minecraft:diorite
execute if score #zs room matches 5 run fill -57 204 -21 -55 206 -21 minecraft:diorite
execute if score #zs room matches 5 run fill -60 209 -21 -60 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -48 204 -21 -43 207 -21 minecraft:diorite
execute if score #zs room matches 5 run fill -52 201 -21 -51 203 -21 minecraft:diorite
execute if score #zs room matches 5 run fill -58 204 -21 -54 207 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -59 210 -21 -54 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -36 209 -40 -32 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -25 210 -40 -21 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -39 210 -40 -36 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -29 208 -40 -25 210 -40 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -40 209 -15 -40 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 -17 -40 210 -15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 204 -11 -40 207 -6 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 208 -20 -21 210 -16 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -21 209 -17 -21 210 -15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 -12 -21 210 -7 minecraft:prismarine
execute if score #zs room matches 5 run fill -21 210 -6 -21 210 -6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -37 202 -1 -37 204 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -28 210 -1 -26 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -36 209 -1 -32 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 202 -34 -1 204 -34 minecraft:calcite
execute if score #zs room matches 5 run fill -1 208 -27 -1 209 -27 minecraft:calcite
execute if score #zs room matches 5 run fill -1 204 -28 -1 204 -28 minecraft:calcite
execute if score #zs room matches 5 run fill -1 210 -32 -1 210 -28 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 204 -29 -1 204 -27 minecraft:diorite
execute if score #zs room matches 5 run fill -1 209 -26 -1 210 -25 minecraft:diorite
execute if score #zs room matches 5 run fill -11 209 -40 -11 210 -40 minecraft:diorite
execute if score #zs room matches 5 run fill -17 210 -40 -13 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -17 201 -40 -13 203 -40 minecraft:diorite
execute if score #zs room matches 5 run fill -13 201 -21 -13 201 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -12 210 -21 -10 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -10 210 -21 -7 210 -21 minecraft:diorite
execute if score #zs room matches 5 run fill -13 208 -21 -13 209 -21 minecraft:prismarine
execute if score #zs room matches 5 run fill -5 210 -21 -4 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -39 -41 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 6 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 6 run fill -27 201 -39 -19 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -37 -26 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 -37 -19 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -36 -42 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -36 -26 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -35 -45 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -35 -40 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -35 -24 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -35 -9 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -34 -45 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -34 -7 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -33 -39 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 -33 -21 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -32 -57 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -32 -47 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -32 -11 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 -31 -56 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -31 -46 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -31 -16 201 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -31 -7 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -55 201 -30 -55 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -30 -45 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -30 -40 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -29 -54 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -29 -42 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -29 -17 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -28 -16 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -26 -14 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -26 -8 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -25 -36 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -25 -13 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 -25 -9 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 -24 -50 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -24 -40 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -24 -34 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -24 -10 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -23 -42 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -23 -33 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -22 -58 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -22 -43 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -22 -33 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -21 -32 201 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -17 -33 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -15 -34 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -13 -36 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -13 -27 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -12 -29 201 -12 minecraft:calcite
execute if score #zs room matches 6 run fill -29 202 -12 -29 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -12 -27 201 -12 minecraft:calcite
execute if score #zs room matches 6 run fill -27 202 -12 -27 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -24 -51 201 -24 minecraft:diorite
execute if score #zs room matches 6 run fill -51 202 -24 -51 202 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -34 -42 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -44 202 -34 -42 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -33 -41 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill -41 202 -33 -41 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -32 -45 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill -45 202 -32 -45 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -32 -9 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 -32 -9 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -31 -58 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -59 202 -31 -58 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -31 -11 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 -31 -11 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -31 -8 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -8 202 -31 -8 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 -30 -56 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -57 202 -30 -56 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -56 201 -29 -56 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -56 202 -29 -56 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -29 -13 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill -16 202 -29 -13 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -55 201 -28 -55 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -55 202 -28 -55 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -28 -13 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 -28 -13 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -27 -11 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill -12 202 -27 -11 202 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -26 -13 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -13 202 -26 -13 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -25 -10 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 -25 -10 202 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -24 -58 201 -23 minecraft:dirt
execute if score #zs room matches 6 run fill -59 202 -24 -58 202 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -24 -37 201 -23 minecraft:dirt
execute if score #zs room matches 6 run fill -39 202 -24 -37 202 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -23 -51 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -51 202 -23 -51 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -23 -40 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -41 202 -23 -40 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -23 -35 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -36 202 -23 -35 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -22 -42 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 -22 -42 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -22 -34 201 -16 minecraft:dirt
execute if score #zs room matches 6 run fill -34 202 -22 -34 202 -16 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -21 -35 201 -21 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 -21 -35 202 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -20 -33 201 -18 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 -20 -33 202 -18 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -17 -35 201 -16 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 -17 -35 202 -16 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -16 -36 201 -15 minecraft:dirt
execute if score #zs room matches 6 run fill -36 202 -16 -36 202 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -15 -37 201 -14 minecraft:dirt
execute if score #zs room matches 6 run fill -39 202 -15 -37 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -12 -28 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill -28 202 -12 -28 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -24 -52 202 -22 minecraft:calcite
execute if score #zs room matches 6 run fill -54 203 -24 -52 203 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 -22 -55 202 -22 minecraft:calcite
execute if score #zs room matches 6 run fill -57 203 -22 -55 203 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -11 -29 202 -11 minecraft:calcite
execute if score #zs room matches 6 run fill -29 203 -11 -29 203 -11 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -11 -27 202 -11 minecraft:calcite
execute if score #zs room matches 6 run fill -27 203 -11 -27 203 -11 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 -25 -52 202 -25 minecraft:diorite
execute if score #zs room matches 6 run fill -57 203 -25 -52 203 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 -24 -55 202 -23 minecraft:diorite
execute if score #zs room matches 6 run fill -57 203 -24 -55 203 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -29 -57 202 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -59 203 -29 -57 203 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -25 -58 202 -25 minecraft:dirt
execute if score #zs room matches 6 run fill -59 203 -25 -58 203 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -22 -37 202 -16 minecraft:dirt
execute if score #zs room matches 6 run fill -39 203 -22 -37 203 -16 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -21 -40 202 -21 minecraft:dirt
execute if score #zs room matches 6 run fill -40 203 -21 -40 203 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -21 -36 202 -17 minecraft:dirt
execute if score #zs room matches 6 run fill -36 203 -21 -36 203 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -20 -35 202 -18 minecraft:dirt
execute if score #zs room matches 6 run fill -35 203 -20 -35 203 -18 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -11 -28 202 -11 minecraft:dirt
execute if score #zs room matches 6 run fill -28 203 -11 -28 203 -11 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -10 -25 203 -7 minecraft:calcite
execute if score #zs room matches 6 run fill -29 204 -10 -25 204 -7 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -6 -28 203 -5 minecraft:calcite
execute if score #zs room matches 6 run fill -29 204 -6 -28 204 -5 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -6 -25 203 -5 minecraft:diorite
execute if score #zs room matches 7 run fill -27 204 -6 -25 204 -5 minecraft:podzol
execute if score #zs room matches 7 run fill -17 201 -26 -16 206 -25 minecraft:calcite
execute if score #zs room matches 7 run fill -17 207 -26 -16 207 -25 minecraft:podzol
execute if score #zs room matches 7 run fill -25 201 -37 -24 207 -37 minecraft:calcite
execute if score #zs room matches 7 run fill -25 208 -37 -24 208 -37 minecraft:podzol
execute if score #zs room matches 7 run fill -24 201 -36 -24 207 -36 minecraft:calcite
execute if score #zs room matches 7 run fill -24 208 -36 -24 208 -36 minecraft:podzol
execute if score #zs room matches 7 run fill -46 201 -34 -46 207 -32 minecraft:calcite
execute if score #zs room matches 7 run fill -46 208 -34 -46 208 -32 minecraft:podzol
execute if score #zs room matches 7 run fill -47 201 -33 -47 207 -33 minecraft:calcite
execute if score #zs room matches 7 run fill -47 208 -33 -47 208 -33 minecraft:podzol
execute if score #zs room matches 7 run fill -45 201 -33 -45 207 -33 minecraft:calcite
execute if score #zs room matches 7 run fill -45 208 -33 -45 208 -33 minecraft:podzol
execute if score #zs room matches 7 run fill -12 201 -29 -11 207 -28 minecraft:calcite
execute if score #zs room matches 7 run fill -12 208 -29 -11 208 -28 minecraft:podzol
execute if score #zs room matches 7 run fill -35 201 -15 -35 207 -13 minecraft:calcite
execute if score #zs room matches 7 run fill -35 208 -15 -35 208 -13 minecraft:podzol
execute if score #zs room matches 7 run fill -36 201 -14 -36 207 -14 minecraft:calcite
execute if score #zs room matches 7 run fill -36 208 -14 -36 208 -14 minecraft:podzol
execute if score #zs room matches 7 run fill -34 201 -14 -34 207 -14 minecraft:calcite
execute if score #zs room matches 7 run fill -34 208 -14 -34 208 -14 minecraft:podzol
execute if score #zs room matches 7 run fill -25 201 -36 -25 207 -36 minecraft:diorite
execute if score #zs room matches 7 run fill -25 208 -36 -25 208 -36 minecraft:podzol
execute if score #zs room matches 7 run fill -18 199 -39 -5 199 -37 minecraft:clay
execute if score #zs room matches 7 run fill -18 200 -39 -5 200 -37 minecraft:water
execute if score #zs room matches 7 run fill -18 199 -36 -7 199 -36 minecraft:clay
execute if score #zs room matches 7 run fill -18 200 -36 -7 200 -36 minecraft:water
execute if score #zs room matches 7 run fill -18 199 -35 -11 199 -34 minecraft:clay
execute if score #zs room matches 7 run fill -18 200 -35 -11 200 -34 minecraft:water
execute if score #zs room matches 7 run fill -8 199 -35 -7 199 -35 minecraft:clay
execute if score #zs room matches 7 run fill -8 200 -35 -7 200 -35 minecraft:water
execute if score #zs room matches 7 run fill -17 199 -33 -16 199 -33 minecraft:clay
execute if score #zs room matches 7 run fill -17 200 -33 -16 200 -33 minecraft:water
execute if score #zs room matches 7 run fill -13 199 -33 -11 199 -33 minecraft:clay
execute if score #zs room matches 7 run fill -13 200 -33 -11 200 -33 minecraft:water
execute if score #zs room matches 7 run fill -22 199 -32 -21 199 -25 minecraft:clay
execute if score #zs room matches 7 run fill -22 200 -32 -21 200 -25 minecraft:water
execute if score #zs room matches 7 run fill -51 199 -29 -49 199 -25 minecraft:clay
execute if score #zs room matches 7 run fill -51 200 -29 -49 200 -25 minecraft:water
execute if score #zs room matches 7 run fill -52 199 -28 -52 199 -26 minecraft:clay
execute if score #zs room matches 7 run fill -52 200 -28 -52 200 -26 minecraft:water
execute if score #zs room matches 7 run fill -48 199 -28 -46 199 -25 minecraft:clay
execute if score #zs room matches 7 run fill -48 200 -28 -46 200 -25 minecraft:water
execute if score #zs room matches 7 run fill -53 199 -27 -53 199 -26 minecraft:clay
execute if score #zs room matches 7 run fill -53 200 -27 -53 200 -26 minecraft:water
execute if score #zs room matches 7 run fill -23 199 -26 -23 199 -25 minecraft:clay
execute if score #zs room matches 7 run fill -23 200 -26 -23 200 -25 minecraft:water
execute if score #zs room matches 7 run fill -32 199 -25 -26 199 -24 minecraft:clay
execute if score #zs room matches 7 run fill -32 200 -25 -26 200 -24 minecraft:water
execute if score #zs room matches 7 run fill -49 199 -24 -49 199 -22 minecraft:clay
execute if score #zs room matches 7 run fill -49 200 -24 -49 200 -22 minecraft:water
execute if score #zs room matches 7 run fill -31 199 -23 -27 199 -23 minecraft:clay
execute if score #zs room matches 7 run fill -31 200 -23 -27 200 -23 minecraft:water
execute if score #zs room matches 7 run fill -48 199 -22 -46 199 -22 minecraft:clay
execute if score #zs room matches 7 run fill -48 200 -22 -46 200 -22 minecraft:water
execute if score #zs room matches 7 run fill -48 200 -24 -47 200 -23 minecraft:spruce_planks
execute if score #zs room matches 7 run fill -4 200 -39 -4 200 -37 minecraft:sand
execute if score #zs room matches 7 run fill -20 200 -33 -18 200 -33 minecraft:sand
execute if score #zs room matches 7 run fill -15 200 -33 -14 200 -33 minecraft:sand
execute if score #zs room matches 7 run fill -20 200 -32 -20 200 -24 minecraft:sand
execute if score #zs room matches 7 run fill -52 200 -30 -52 200 -30 minecraft:sand
execute if score #zs room matches 7 run fill -50 200 -30 -50 200 -30 minecraft:sand
execute if score #zs room matches 7 run fill -53 200 -29 -53 200 -28 minecraft:sand
execute if score #zs room matches 7 run fill -48 200 -29 -47 200 -29 minecraft:sand
execute if score #zs room matches 7 run fill -25 200 -26 -24 200 -26 minecraft:sand
execute if score #zs room matches 7 run fill -33 200 -25 -33 200 -24 minecraft:sand
execute if score #zs room matches 7 run fill -24 200 -25 -24 200 -24 minecraft:sand
execute if score #zs room matches 7 run fill -46 200 -24 -46 200 -24 minecraft:sand
execute if score #zs room matches 7 run fill -23 200 -24 -21 200 -24 minecraft:sand
execute if score #zs room matches 7 run fill -32 200 -23 -32 200 -22 minecraft:sand
execute if score #zs room matches 7 run fill -25 200 -23 -25 200 -23 minecraft:sand
execute if score #zs room matches 7 run fill -31 200 -22 -30 200 -22 minecraft:sand
execute if score #zs room matches 7 run fill -28 200 -22 -26 200 -22 minecraft:sand
execute if score #zs room matches 7 run setblock -52 200 -26 minecraft:seagrass
execute if score #zs room matches 7 run setblock -51 200 -27 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock -50 200 -26 minecraft:seagrass
execute if score #zs room matches 7 run setblock -48 200 -22 minecraft:seagrass
execute if score #zs room matches 7 run setblock -46 200 -22 minecraft:seagrass
execute if score #zs room matches 7 run setblock -30 200 -23 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 7 run setblock -28 200 -24 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 7 run setblock -27 200 -25 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 7 run setblock -21 200 -31 minecraft:seagrass
execute if score #zs room matches 7 run setblock -21 200 -30 minecraft:seagrass
execute if score #zs room matches 7 run setblock -17 200 -35 minecraft:seagrass
execute if score #zs room matches 7 run setblock -14 200 -34 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock -12 200 -38 minecraft:seagrass
execute if score #zs room matches 7 run setblock -12 200 -35 minecraft:seagrass
execute if score #zs room matches 7 run setblock -12 200 -33 minecraft:seagrass
execute if score #zs room matches 7 run setblock -11 200 -34 minecraft:seagrass
execute if score #zs room matches 7 run setblock -9 200 -36 minecraft:seagrass
execute if score #zs room matches 7 run setblock -8 200 -38 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 7 run setblock -5 200 -38 minecraft:seagrass
execute if score #zs room matches 7 positioned -32 201 -39 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned -52 201 -37 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -42 202 -24 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -27 201 -35 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned -55 201 -32 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 7 positioned -27 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -39 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -4 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -33 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -32 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -51 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -58 201 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -39 204 -18 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -27 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -32 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -44 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -32 202 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -54 204 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -48 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -56 203 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -28 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -34 201 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -27 204 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -56 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -35 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -59 201 -35 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -57 204 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -20 202 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -15 203 -31 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -36 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -25 205 -5 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -57 201 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -7 202 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -54 202 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -28 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -27 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -35 202 -24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -21 201 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -3 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -38 201 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 run setblock -46 209 -34 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -46 209 -33 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -46 209 -32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -45 209 -33 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -36 209 -14 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -35 209 -15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -35 209 -14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -35 209 -13 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -34 209 -14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -24 209 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -24 209 -36 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -16 208 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -16 208 -25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -12 209 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -11 209 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -11 209 -28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned -49 201 -35 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 8 positioned -31 201 -36 run function rlk:room/prop/fo_tree
execute if score #zs room matches 8 positioned -30 201 -34 run function rlk:room/prop/p_grass
return 8
