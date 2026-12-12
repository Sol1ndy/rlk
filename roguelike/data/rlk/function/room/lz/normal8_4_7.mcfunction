# 구역 건설 (normal8_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -60 -21 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -59 -21 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -59 -21 209 -41 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -21 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -40 -21 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -40 -21 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 3 run fill -20 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -39 200 -56 -37 200 -55 minecraft:calcite
execute if score #zs room matches 4 run fill -36 200 -42 -33 200 -39 minecraft:calcite
execute if score #zs room matches 4 run fill -38 200 -39 -36 200 -38 minecraft:gravel
execute if score #zs room matches 4 run fill -3 200 -24 -2 200 -22 minecraft:gravel
execute if score #zs room matches 4 run fill -6 200 -39 -4 200 -37 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -21 200 -56 -18 200 -53 minecraft:calcite
execute if score #zs room matches 5 run fill -8 200 -35 -7 200 -34 minecraft:calcite
execute if score #zs room matches 5 run fill -17 200 -24 -15 200 -22 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 210 -42 -40 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 203 -48 -40 206 -43 minecraft:diorite
execute if score #zs room matches 5 run fill -40 209 -53 -40 210 -48 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -38 209 -60 -33 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 -60 -40 210 -60 minecraft:diorite
execute if score #zs room matches 5 run fill -40 201 -60 -38 201 -60 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -32 209 -60 -31 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -32 209 -60 -31 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -26 201 -60 -26 202 -60 minecraft:diorite
execute if score #zs room matches 5 run fill -40 201 -36 -40 202 -35 minecraft:diorite
execute if score #zs room matches 5 run fill -40 210 -26 -40 210 -23 minecraft:calcite
execute if score #zs room matches 5 run fill -40 210 -31 -40 210 -28 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 205 -37 -40 208 -34 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 201 -31 -40 203 -26 minecraft:diorite
execute if score #zs room matches 5 run fill -31 210 -21 -27 210 -21 minecraft:prismarine
execute if score #zs room matches 5 run fill -40 209 -21 -35 210 -21 minecraft:diorite
execute if score #zs room matches 5 run fill -31 201 -21 -26 204 -21 minecraft:diorite
execute if score #zs room matches 5 run fill -24 201 -21 -23 203 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -31 209 -21 -27 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -24 209 -21 -23 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 205 -49 -1 208 -45 minecraft:prismarine
execute if score #zs room matches 5 run fill -1 206 -49 -1 208 -49 minecraft:calcite
execute if score #zs room matches 5 run fill -1 203 -43 -1 205 -43 minecraft:prismarine
execute if score #zs room matches 5 run fill -1 209 -47 -1 210 -42 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 203 -51 -1 204 -47 minecraft:diorite
execute if score #zs room matches 5 run fill -1 209 -44 -1 210 -42 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -13 205 -60 -9 207 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -18 210 -60 -13 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -5 210 -60 -3 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 207 -37 -1 209 -35 minecraft:calcite
execute if score #zs room matches 5 run fill -1 207 -28 -1 210 -23 minecraft:prismarine
execute if score #zs room matches 5 run fill -1 209 -35 -1 209 -30 minecraft:calcite
execute if score #zs room matches 5 run fill -16 201 -21 -13 202 -21 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -18 210 -21 -17 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -12 205 -21 -11 205 -21 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -9 208 -21 -6 209 -21 minecraft:diorite
execute if score #zs room matches 5 run fill -13 210 -21 -10 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -2 204 -21 -1 207 -21 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -21 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -21 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -21 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -18 201 -52 -16 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -51 -15 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -50 -19 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -50 -16 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -50 -14 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -49 -29 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -49 -20 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -48 -32 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -48 -21 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -48 -13 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -47 -25 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -47 -11 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -46 -16 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -46 -14 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -45 -17 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -45 -11 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -44 -25 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -44 -15 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -44 -10 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -43 -9 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -42 -27 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -42 -7 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -41 -28 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -41 -26 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -41 -8 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -40 -10 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -39 -31 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -38 -32 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -38 -28 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -38 -11 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -37 -35 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -37 -27 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -36 -36 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -36 -34 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -36 -28 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -36 -26 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -36 -13 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -35 -12 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -34 -13 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -34 -10 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -33 -37 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -33 -25 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -33 -10 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -30 -34 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -29 -33 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -29 -9 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -28 -11 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -27 -12 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -27 -32 201 -27 minecraft:diorite
execute if score #zs room matches 5 run fill -32 202 -27 -32 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -50 -17 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 -50 -17 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -49 -19 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -49 -19 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -49 -16 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 -49 -16 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -48 -29 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 -48 -29 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -48 -20 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -20 202 -48 -20 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -47 -31 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 -47 -31 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -47 -27 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 -47 -27 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -47 -21 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -47 -21 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -46 -25 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -46 -25 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -45 -12 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -45 -12 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -44 -26 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -44 -26 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -44 -11 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 -44 -11 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -43 -28 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 -43 -28 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -43 -10 201 -41 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -43 -10 202 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -42 -29 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 -42 -29 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -42 -26 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -42 -26 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -36 -29 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 -36 -29 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -35 -34 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill -34 202 -35 -34 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -35 -28 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill -28 202 -35 -28 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -33 -11 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill -12 202 -33 -11 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -30 -32 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 -30 -32 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -29 -32 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 -29 -32 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -30 -25 202 -29 minecraft:calcite
execute if score #zs room matches 6 run fill -30 203 -30 -25 203 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -28 -28 202 -27 minecraft:calcite
execute if score #zs room matches 6 run fill -30 203 -28 -28 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -30 -31 202 -27 minecraft:diorite
execute if score #zs room matches 6 run fill -31 203 -30 -31 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -28 -25 202 -27 minecraft:diorite
execute if score #zs room matches 6 run fill -27 203 -28 -25 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -47 -29 202 -43 minecraft:dirt
execute if score #zs room matches 6 run fill -30 203 -47 -29 203 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -46 -28 202 -44 minecraft:dirt
execute if score #zs room matches 6 run fill -28 203 -46 -28 203 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -48 -15 207 -46 minecraft:calcite
execute if score #zs room matches 6 run fill -15 208 -48 -15 208 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -47 -16 207 -47 minecraft:calcite
execute if score #zs room matches 6 run fill -16 208 -47 -16 208 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -47 -14 207 -47 minecraft:calcite
execute if score #zs room matches 6 run fill -14 208 -47 -14 208 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -32 -38 207 -31 minecraft:calcite
execute if score #zs room matches 6 run fill -39 208 -32 -38 208 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -30 -38 207 -27 minecraft:diorite
execute if score #zs room matches 6 run fill -39 208 -30 -38 208 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -40 186 -58 -35 199 -52 minecraft:stone
execute if score #zs room matches 6 run fill -33 186 -58 -20 199 -52 minecraft:stone
execute if score #zs room matches 7 run fill -27 186 -53 -22 199 -50 minecraft:stone
execute if score #zs room matches 8 run fill -8 186 -39 -3 199 -31 minecraft:stone
execute if score #zs room matches 8 run fill -39 186 -57 -36 186 -53 minecraft:clay
execute if score #zs room matches 8 run fill -39 187 -57 -36 188 -53 minecraft:water
execute if score #zs room matches 8 run fill -39 189 -57 -36 201 -53 minecraft:air
execute if score #zs room matches 8 run fill -32 186 -57 -21 186 -53 minecraft:clay
execute if score #zs room matches 9 run fill -32 187 -57 -21 188 -53 minecraft:water
execute if score #zs room matches 9 run fill -32 189 -57 -21 201 -53 minecraft:air
execute if score #zs room matches 9 run fill -26 186 -52 -23 186 -51 minecraft:clay
execute if score #zs room matches 9 run fill -26 187 -52 -23 188 -51 minecraft:water
execute if score #zs room matches 9 run fill -26 189 -52 -23 201 -51 minecraft:air
execute if score #zs room matches 9 run fill -7 186 -38 -4 186 -32 minecraft:clay
execute if score #zs room matches 9 run fill -7 187 -38 -4 188 -32 minecraft:water
execute if score #zs room matches 9 run fill -7 189 -38 -4 201 -32 minecraft:air
execute if score #zs room matches 10 run fill -18 199 -59 -7 199 -59 minecraft:clay
execute if score #zs room matches 10 run fill -18 200 -59 -7 200 -59 minecraft:water
execute if score #zs room matches 10 run fill -18 199 -58 -8 199 -58 minecraft:clay
execute if score #zs room matches 10 run fill -18 200 -58 -8 200 -58 minecraft:water
execute if score #zs room matches 10 run fill -18 199 -57 -9 199 -56 minecraft:clay
execute if score #zs room matches 10 run fill -18 200 -57 -9 200 -56 minecraft:water
execute if score #zs room matches 10 run fill -18 199 -55 -10 199 -55 minecraft:clay
execute if score #zs room matches 10 run fill -18 200 -55 -10 200 -55 minecraft:water
execute if score #zs room matches 10 run fill -13 199 -54 -10 199 -54 minecraft:clay
execute if score #zs room matches 10 run fill -13 200 -54 -10 200 -54 minecraft:water
execute if score #zs room matches 10 run fill -12 199 -53 -10 199 -53 minecraft:clay
execute if score #zs room matches 10 run fill -12 200 -53 -10 200 -53 minecraft:water
execute if score #zs room matches 10 run fill -10 199 -52 -10 199 -52 minecraft:clay
execute if score #zs room matches 10 run fill -10 200 -52 -10 200 -52 minecraft:water
execute if score #zs room matches 10 run fill -39 199 -50 -36 199 -42 minecraft:clay
execute if score #zs room matches 10 run fill -39 200 -50 -36 200 -42 minecraft:water
execute if score #zs room matches 10 run fill -35 199 -44 -33 199 -43 minecraft:clay
execute if score #zs room matches 10 run fill -35 200 -44 -33 200 -43 minecraft:water
execute if score #zs room matches 10 run fill -39 199 -41 -37 199 -41 minecraft:clay
execute if score #zs room matches 10 run fill -39 200 -41 -37 200 -41 minecraft:water
execute if score #zs room matches 10 run fill -32 199 -40 -25 199 -40 minecraft:clay
execute if score #zs room matches 10 run fill -32 200 -40 -25 200 -40 minecraft:water
execute if score #zs room matches 10 run fill -30 199 -39 -25 199 -39 minecraft:clay
execute if score #zs room matches 10 run fill -30 200 -39 -25 200 -39 minecraft:water
execute if score #zs room matches 10 run fill -27 199 -38 -25 199 -38 minecraft:clay
execute if score #zs room matches 10 run fill -27 200 -38 -25 200 -38 minecraft:water
execute if score #zs room matches 10 run fill -26 199 -37 -25 199 -37 minecraft:clay
execute if score #zs room matches 10 run fill -26 200 -37 -25 200 -37 minecraft:water
execute if score #zs room matches 10 run fill -25 199 -36 -25 199 -34 minecraft:clay
execute if score #zs room matches 10 run fill -25 200 -36 -25 200 -34 minecraft:water
execute if score #zs room matches 10 run fill -24 199 -35 -24 199 -34 minecraft:clay
execute if score #zs room matches 10 run fill -24 200 -35 -24 200 -34 minecraft:water
execute if score #zs room matches 10 run fill -24 199 -29 -24 199 -26 minecraft:clay
execute if score #zs room matches 10 run fill -24 200 -29 -24 200 -26 minecraft:water
execute if score #zs room matches 10 run fill -8 199 -29 -2 199 -27 minecraft:clay
execute if score #zs room matches 10 run fill -8 200 -29 -2 200 -27 minecraft:water
execute if score #zs room matches 10 run fill -35 199 -27 -34 199 -27 minecraft:clay
execute if score #zs room matches 10 run fill -35 200 -27 -34 200 -27 minecraft:water
execute if score #zs room matches 10 run fill -34 199 -26 -33 199 -26 minecraft:clay
execute if score #zs room matches 10 run fill -34 200 -26 -33 200 -26 minecraft:water
execute if score #zs room matches 10 run fill -27 199 -26 -25 199 -25 minecraft:clay
execute if score #zs room matches 10 run fill -27 200 -26 -25 200 -25 minecraft:water
execute if score #zs room matches 10 run fill -4 199 -26 -2 199 -26 minecraft:clay
execute if score #zs room matches 10 run fill -4 200 -26 -2 200 -26 minecraft:water
execute if score #zs room matches 10 run fill -33 199 -22 -32 199 -22 minecraft:clay
execute if score #zs room matches 10 run fill -33 200 -22 -32 200 -22 minecraft:water
execute if score #zs room matches 10 run fill -33 200 -25 -32 200 -23 minecraft:spruce_planks
execute if score #zs room matches 10 run fill -6 200 -59 -6 200 -59 minecraft:sand
execute if score #zs room matches 10 run fill -18 200 -54 -14 200 -54 minecraft:sand
execute if score #zs room matches 10 run fill -35 200 -50 -35 200 -45 minecraft:sand
execute if score #zs room matches 10 run fill -35 200 -42 -35 200 -41 minecraft:sand
execute if score #zs room matches 10 run fill -36 200 -41 -36 200 -40 minecraft:sand
execute if score #zs room matches 10 run fill -33 200 -41 -33 200 -39 minecraft:sand
execute if score #zs room matches 10 run fill -39 200 -40 -37 200 -40 minecraft:sand
execute if score #zs room matches 10 run fill -32 200 -39 -32 200 -39 minecraft:sand
execute if score #zs room matches 10 run fill -23 200 -35 -23 200 -33 minecraft:sand
execute if score #zs room matches 10 run fill -24 200 -33 -24 200 -33 minecraft:sand
execute if score #zs room matches 10 run fill -23 200 -30 -23 200 -30 minecraft:sand
execute if score #zs room matches 10 run fill -23 200 -28 -23 200 -28 minecraft:sand
execute if score #zs room matches 10 run fill -28 200 -26 -28 200 -26 minecraft:sand
execute if score #zs room matches 10 run fill -23 200 -26 -23 200 -25 minecraft:sand
execute if score #zs room matches 10 run fill -24 200 -25 -24 200 -25 minecraft:sand
execute if score #zs room matches 10 run fill -28 200 -24 -28 200 -24 minecraft:sand
execute if score #zs room matches 10 run setblock -39 200 -47 minecraft:seagrass
execute if score #zs room matches 10 run setblock -38 200 -47 minecraft:seagrass
execute if score #zs room matches 10 run setblock -36 200 -49 minecraft:seagrass
execute if score #zs room matches 10 run setblock -36 200 -45 minecraft:seagrass
execute if score #zs room matches 10 run setblock -34 200 -27 minecraft:seagrass
execute if score #zs room matches 10 run setblock -28 200 -40 minecraft:seagrass
execute if score #zs room matches 10 run setblock -26 200 -39 minecraft:seagrass
execute if score #zs room matches 10 run setblock -26 200 -26 minecraft:seagrass
execute if score #zs room matches 10 run setblock -25 200 -37 minecraft:seagrass
execute if score #zs room matches 10 run setblock -17 200 -58 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 10 run setblock -16 200 -55 minecraft:seagrass
execute if score #zs room matches 10 run setblock -15 200 -57 minecraft:seagrass
execute if score #zs room matches 10 run setblock -13 200 -54 minecraft:seagrass
execute if score #zs room matches 10 run setblock -12 200 -57 minecraft:seagrass
execute if score #zs room matches 10 run setblock -11 200 -56 minecraft:seagrass
execute if score #zs room matches 10 run setblock -9 200 -59 minecraft:seagrass
execute if score #zs room matches 10 run setblock -9 200 -56 minecraft:seagrass
execute if score #zs room matches 10 run setblock -7 200 -29 minecraft:seagrass
execute if score #zs room matches 10 run setblock -2 200 -28 minecraft:seagrass
execute if score #zs room matches 10 positioned -8 201 -44 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned -25 201 -50 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned -33 203 -30 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -6 201 -41 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned -21 202 -45 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned -9 201 -33 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned -13 202 -28 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned -39 201 -37 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -22 201 -52 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -11 201 -49 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -11 201 -36 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned -18 201 -34 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned -24 201 -59 run function rlk:room/prop/fo_rock
execute if score #zs room matches 10 positioned -39 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -21 201 -28 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -8 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -32 202 -41 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -16 201 -33 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -36 202 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -2 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -23 201 -58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -22 202 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -33 203 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -7 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -22 202 -45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -26 204 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -22 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -24 203 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -22 201 -59 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -6 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -29 201 -56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -17 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -35 202 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -37 201 -58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -9 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -13 201 -35 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -19 203 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -11 201 -50 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -31 203 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -36 201 -55 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -35 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -5 201 -40 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -12 201 -50 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 run setblock -39 209 -32 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -39 209 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -39 209 -28 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -39 209 -27 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -38 209 -32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -38 209 -30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -38 209 -29 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -38 209 -28 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -38 209 -27 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 positioned -21 201 -26 run function rlk:room/prop/fo_tree
execute if score #zs room matches 11 positioned -18 201 -27 run function rlk:room/prop/fo_tree_c
execute if score #zs room matches 11 positioned -19 201 -30 run function rlk:room/prop/fo_lamp
return 11
