# 구역 건설 (normal4_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -1 -41 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -20 -41 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -20 -41 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -39 -22 208 -21 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -39 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill -40 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 5 run fill -40 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -54 200 -31 -52 200 -30 minecraft:gravel
execute if score #zs room matches 5 run fill -55 200 -9 -52 200 -6 minecraft:moss_block
execute if score #zs room matches 5 run fill -47 200 -18 -45 200 -17 minecraft:calcite
execute if score #zs room matches 5 run fill -32 200 -39 -30 200 -38 minecraft:gravel
execute if score #zs room matches 5 run fill -44 200 -36 -40 200 -35 minecraft:gravel
execute if score #zs room matches 5 run fill -53 200 -37 -50 200 -34 minecraft:moss_block
execute if score #zs room matches 5 run fill -44 200 -16 -41 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -37 200 -38 -34 200 -36 minecraft:moss_block
execute if score #zs room matches 5 run fill -46 200 -34 -42 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -60 210 -33 -60 210 -29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -35 -60 210 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 -24 -60 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -39 -60 210 -35 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -55 201 -40 -54 203 -40 minecraft:calcite
execute if score #zs room matches 5 run fill -60 210 -12 -60 210 -8 minecraft:calcite
execute if score #zs room matches 5 run fill -60 203 -7 -60 203 -5 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 204 -5 -60 204 -2 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 210 -7 -60 210 -6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 205 -1 -59 205 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -58 201 -1 -55 201 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -54 210 -1 -50 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 203 -32 -21 206 -29 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 210 -26 -21 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 201 -29 -21 201 -29 minecraft:moss_block
execute if score #zs room matches 5 run fill -32 209 -40 -28 210 -40 minecraft:diorite
execute if score #zs room matches 5 run fill -32 210 -40 -27 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -30 209 -40 -30 210 -40 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -21 210 -11 -21 210 -10 minecraft:calcite
execute if score #zs room matches 5 run fill -21 206 -19 -21 206 -14 minecraft:diorite
execute if score #zs room matches 5 run fill -21 201 -10 -21 201 -9 minecraft:diorite
execute if score #zs room matches 5 run fill -21 209 -15 -21 210 -11 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 201 -16 -21 203 -15 minecraft:diorite
execute if score #zs room matches 5 run fill -22 208 -1 -21 210 -1 minecraft:calcite
execute if score #zs room matches 5 run fill -21 208 -1 -21 209 -1 minecraft:calcite
execute if score #zs room matches 5 run fill -25 210 -1 -24 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -39 -41 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -1 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -20 -41 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -39 -22 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -36 201 -34 -34 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -33 -37 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -33 -32 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -33 -23 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -32 -39 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -32 -24 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -32 -22 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -31 -38 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -31 -34 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -31 -29 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -31 -24 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -30 -55 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 -30 -40 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -30 -30 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -29 -59 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -29 -54 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -29 -36 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -28 -53 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -28 -31 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -25 -30 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -25 -22 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -24 -32 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -23 -55 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -23 -28 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -23 -23 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -22 -25 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -21 -26 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -19 -30 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -18 -29 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -17 -22 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -16 -56 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -16 -27 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -15 -28 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -14 -57 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -13 -59 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -14 -55 201 -14 minecraft:calcite
execute if score #zs room matches 5 run fill -55 202 -14 -55 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -31 -25 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -31 -25 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -30 -23 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -30 -23 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -29 -29 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 -29 -29 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -29 -27 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -29 -27 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -28 -30 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 -28 -30 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -28 -28 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 -28 -28 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -28 -22 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -28 -22 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -24 -59 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 -24 -59 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -23 -56 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 -23 -56 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -23 -25 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -23 -25 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -22 -55 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 -22 -55 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -21 -55 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill -56 202 -21 -55 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -21 -23 201 -18 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -21 -23 202 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -20 -55 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 -20 -55 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -20 -26 201 -18 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -20 -26 202 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -20 -22 201 -18 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -20 -22 202 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -19 -54 201 -19 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 -19 -54 202 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -18 -28 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 -18 -28 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -17 -56 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill -56 202 -17 -56 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -17 -27 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -17 -27 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -16 -57 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 -16 -57 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -15 -58 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 -15 -58 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -14 -59 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 -14 -59 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -16 -52 202 -13 minecraft:calcite
execute if score #zs room matches 5 run fill -54 203 -16 -52 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -18 -49 202 -17 minecraft:diorite
execute if score #zs room matches 5 run fill -54 203 -18 -49 203 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -16 -49 202 -13 minecraft:diorite
execute if score #zs room matches 5 run fill -51 203 -16 -49 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -22 -58 202 -16 minecraft:dirt
execute if score #zs room matches 5 run fill -59 203 -22 -58 203 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -21 -57 202 -17 minecraft:dirt
execute if score #zs room matches 5 run fill -57 203 -21 -57 203 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -20 -56 202 -18 minecraft:dirt
execute if score #zs room matches 5 run fill -56 203 -20 -56 203 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -37 -46 206 -36 minecraft:calcite
execute if score #zs room matches 5 run fill -46 207 -37 -46 207 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -36 -45 206 -36 minecraft:calcite
execute if score #zs room matches 5 run fill -45 207 -36 -45 207 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -35 -59 206 -30 minecraft:calcite
execute if score #zs room matches 5 run fill -59 207 -35 -59 207 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -31 -36 206 -31 minecraft:calcite
execute if score #zs room matches 5 run fill -37 207 -31 -36 207 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -30 -36 206 -30 minecraft:calcite
execute if score #zs room matches 5 run fill -36 207 -30 -36 207 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -13 -36 206 -13 minecraft:calcite
execute if score #zs room matches 5 run fill -36 207 -13 -36 207 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -12 -37 206 -12 minecraft:calcite
execute if score #zs room matches 5 run fill -37 207 -12 -37 207 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -7 -29 206 -6 minecraft:calcite
execute if score #zs room matches 5 run fill -30 207 -7 -29 207 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -37 -45 206 -37 minecraft:diorite
execute if score #zs room matches 5 run fill -45 207 -37 -45 207 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -30 -37 206 -30 minecraft:diorite
execute if score #zs room matches 5 run fill -37 207 -30 -37 207 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -14 -37 206 -13 minecraft:diorite
execute if score #zs room matches 5 run fill -37 207 -14 -37 207 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -13 -38 206 -13 minecraft:diorite
execute if score #zs room matches 5 run fill -38 207 -13 -38 207 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -31 -28 207 -29 minecraft:calcite
execute if score #zs room matches 5 run fill -28 208 -31 -28 208 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -30 -29 207 -30 minecraft:calcite
execute if score #zs room matches 5 run fill -29 208 -30 -29 208 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -30 -27 207 -30 minecraft:calcite
execute if score #zs room matches 5 run fill -27 208 -30 -27 208 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -11 -43 207 -10 minecraft:diorite
execute if score #zs room matches 5 run fill -44 208 -11 -43 208 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -10 -45 207 -9 minecraft:diorite
execute if score #zs room matches 5 run fill -45 208 -10 -45 208 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -9 -44 207 -9 minecraft:diorite
execute if score #zs room matches 5 run fill -44 208 -9 -44 208 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -57 199 -39 -49 199 -36 minecraft:clay
execute if score #zs room matches 5 run fill -57 200 -39 -49 200 -36 minecraft:water
execute if score #zs room matches 5 run fill -38 199 -39 -25 199 -36 minecraft:clay
execute if score #zs room matches 5 run fill -38 200 -39 -25 200 -36 minecraft:water
execute if score #zs room matches 5 run fill -56 199 -35 -50 199 -35 minecraft:clay
execute if score #zs room matches 5 run fill -56 200 -35 -50 200 -35 minecraft:water
execute if score #zs room matches 5 run fill -37 199 -35 -26 199 -35 minecraft:clay
execute if score #zs room matches 5 run fill -37 200 -35 -26 200 -35 minecraft:water
execute if score #zs room matches 5 run fill -33 199 -34 -29 199 -34 minecraft:clay
execute if score #zs room matches 5 run fill -33 200 -34 -29 200 -34 minecraft:water
execute if score #zs room matches 5 run fill -31 199 -33 -29 199 -33 minecraft:clay
execute if score #zs room matches 5 run fill -31 200 -33 -29 200 -33 minecraft:water
execute if score #zs room matches 5 run fill -52 199 -28 -51 199 -24 minecraft:clay
execute if score #zs room matches 5 run fill -52 200 -28 -51 200 -24 minecraft:water
execute if score #zs room matches 5 run fill -50 199 -27 -50 199 -25 minecraft:clay
execute if score #zs room matches 5 run fill -50 200 -27 -50 200 -25 minecraft:water
execute if score #zs room matches 5 run fill -56 199 -13 -55 199 -7 minecraft:clay
execute if score #zs room matches 5 run fill -56 200 -13 -55 200 -7 minecraft:water
execute if score #zs room matches 5 run fill -59 199 -12 -57 199 -5 minecraft:clay
execute if score #zs room matches 5 run fill -59 200 -12 -57 200 -5 minecraft:water
execute if score #zs room matches 5 run fill -54 199 -12 -50 199 -11 minecraft:clay
execute if score #zs room matches 5 run fill -54 200 -12 -50 200 -11 minecraft:water
execute if score #zs room matches 5 run fill -54 199 -10 -51 199 -10 minecraft:clay
execute if score #zs room matches 5 run fill -54 200 -10 -51 200 -10 minecraft:water
execute if score #zs room matches 5 run fill -54 199 -9 -53 199 -7 minecraft:clay
execute if score #zs room matches 5 run fill -54 200 -9 -53 200 -7 minecraft:water
execute if score #zs room matches 5 run fill -58 200 -39 -58 200 -37 minecraft:sand
execute if score #zs room matches 5 run fill -48 200 -39 -48 200 -35 minecraft:sand
execute if score #zs room matches 5 run fill -39 200 -39 -39 200 -35 minecraft:sand
execute if score #zs room matches 5 run fill -24 200 -39 -24 200 -35 minecraft:sand
execute if score #zs room matches 5 run fill -57 200 -35 -57 200 -34 minecraft:sand
execute if score #zs room matches 5 run fill -49 200 -35 -49 200 -34 minecraft:sand
execute if score #zs room matches 5 run fill -38 200 -35 -38 200 -34 minecraft:sand
execute if score #zs room matches 5 run fill -25 200 -35 -25 200 -34 minecraft:sand
execute if score #zs room matches 5 run fill -56 200 -34 -50 200 -34 minecraft:sand
execute if score #zs room matches 5 run fill -37 200 -34 -37 200 -34 minecraft:sand
execute if score #zs room matches 5 run fill -28 200 -34 -26 200 -34 minecraft:sand
execute if score #zs room matches 5 run fill -52 200 -29 -52 200 -29 minecraft:sand
execute if score #zs room matches 5 run fill -50 200 -29 -50 200 -29 minecraft:sand
execute if score #zs room matches 5 run fill -49 200 -28 -49 200 -27 minecraft:sand
execute if score #zs room matches 5 run fill -49 200 -25 -49 200 -25 minecraft:sand
execute if score #zs room matches 5 run fill -50 200 -24 -50 200 -23 minecraft:sand
execute if score #zs room matches 5 run fill -49 200 -12 -49 200 -12 minecraft:sand
execute if score #zs room matches 5 run fill -50 200 -10 -50 200 -10 minecraft:sand
execute if score #zs room matches 5 run fill -59 200 -4 -57 200 -4 minecraft:sand
execute if score #zs room matches 5 run setblock -59 200 -5 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -58 200 -12 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -58 200 -10 minecraft:seagrass
execute if score #zs room matches 5 run setblock -57 200 -39 minecraft:seagrass
execute if score #zs room matches 5 run setblock -57 200 -38 minecraft:seagrass
execute if score #zs room matches 5 run setblock -57 200 -10 minecraft:seagrass
execute if score #zs room matches 5 run setblock -56 200 -38 minecraft:seagrass
execute if score #zs room matches 5 run setblock -56 200 -10 minecraft:seagrass
execute if score #zs room matches 5 run setblock -55 200 -12 minecraft:seagrass
execute if score #zs room matches 5 run setblock -54 200 -39 minecraft:seagrass
execute if score #zs room matches 5 run setblock -54 200 -12 minecraft:seagrass
execute if score #zs room matches 5 run setblock -54 200 -11 minecraft:seagrass
execute if score #zs room matches 5 run setblock -54 200 -8 minecraft:seagrass
execute if score #zs room matches 5 run setblock -54 200 -7 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -53 200 -35 minecraft:seagrass
execute if score #zs room matches 5 run setblock -53 200 -10 minecraft:seagrass
execute if score #zs room matches 5 run setblock -51 200 -39 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -50 200 -36 minecraft:seagrass
execute if score #zs room matches 5 run setblock -50 200 -12 minecraft:seagrass
execute if score #zs room matches 5 run setblock -38 200 -38 minecraft:seagrass
execute if score #zs room matches 5 run setblock -35 200 -35 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -32 200 -34 minecraft:seagrass
execute if score #zs room matches 5 run setblock -31 200 -36 minecraft:seagrass
execute if score #zs room matches 5 run setblock -31 200 -33 minecraft:seagrass
execute if score #zs room matches 5 run setblock -27 200 -38 minecraft:seagrass
execute if score #zs room matches 5 run setblock -27 200 -36 minecraft:seagrass
execute if score #zs room matches 5 run setblock -26 200 -39 minecraft:seagrass
execute if score #zs room matches 5 run setblock -25 200 -36 minecraft:seagrass
execute if score #zs room matches 6 positioned -49 201 -21 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned -22 201 -35 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -51 201 -32 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned -25 203 -26 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned -25 203 -18 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned -42 201 -35 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned -29 202 -19 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -33 201 -12 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned -37 202 -27 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned -37 201 -7 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned -47 201 -22 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -43 201 -28 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -48 201 -24 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned -29 203 -24 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -31 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -48 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -54 202 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -25 203 -21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -35 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -26 202 -21 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -48 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -50 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -49 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -48 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -59 204 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -35 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -53 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -33 202 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -44 201 -28 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -45 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -35 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -33 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -36 201 -20 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -38 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -37 201 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -58 201 -38 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -29 202 -21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -36 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -25 203 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -40 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -30 202 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -58 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -34 202 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -28 202 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -41 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -50 204 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -39 201 -3 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -33 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -32 202 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -28 201 -11 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 run setblock -59 208 -34 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -59 208 -32 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -46 208 -37 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -46 208 -36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -45 209 -10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -43 209 -10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -37 208 -31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -36 208 -31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -36 208 -13 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -30 208 -7 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -30 208 -6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -29 208 -6 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -28 209 -31 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -28 209 -29 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -27 209 -30 minecraft:short_grass keep
execute if score #zs room matches 8 positioned -47 201 -31 run function rlk:room/prop/fo_tree_b
return 8
