# 구역 건설 (levelup9_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -60 -21 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -59 -21 208 -41 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -59 -21 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 5 run fill -20 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -54 200 -39 -53 200 -36 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -36 200 -32 -33 200 -31 minecraft:moss_block
execute if score #zs room matches 5 run fill -26 200 -59 -23 200 -58 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -39 200 -58 -38 200 -56 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 209 -26 -60 210 -25 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 208 -26 -60 210 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -60 204 -25 -60 207 -24 minecraft:calcite
execute if score #zs room matches 5 run fill -46 210 -40 -41 210 -40 minecraft:calcite
execute if score #zs room matches 5 run fill -52 209 -40 -50 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -56 209 -40 -51 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -42 201 -40 -42 201 -40 minecraft:calcite
execute if score #zs room matches 5 run fill -55 206 -21 -51 207 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -56 202 -21 -53 204 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -59 209 -21 -57 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -52 207 -21 -48 210 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -59 201 -21 -55 201 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -40 209 -50 -40 210 -48 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 207 -56 -40 208 -52 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 209 -60 -40 210 -58 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 203 -46 -40 203 -41 minecraft:calcite
execute if score #zs room matches 5 run fill -40 210 -59 -40 210 -56 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 207 -50 -40 210 -46 minecraft:moss_block
execute if score #zs room matches 5 run fill -32 210 -60 -28 210 -60 minecraft:diorite
execute if score #zs room matches 5 run fill -21 201 -60 -21 202 -60 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -28 201 -60 -27 204 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -28 210 -60 -26 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -28 204 -60 -23 205 -60 minecraft:prismarine
execute if score #zs room matches 5 run fill -21 210 -28 -21 210 -23 minecraft:calcite
execute if score #zs room matches 5 run fill -21 210 -27 -21 210 -26 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 201 -38 -21 201 -34 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -21 209 -36 -21 210 -32 minecraft:diorite
execute if score #zs room matches 5 run fill -21 209 -35 -21 210 -35 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -25 210 -21 -24 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -27 209 -21 -26 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -32 201 -21 -29 204 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 202 -45 -1 204 -45 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 201 -45 -1 202 -44 minecraft:diorite
execute if score #zs room matches 5 run fill -1 208 -51 -1 210 -48 minecraft:calcite
execute if score #zs room matches 5 run fill -1 203 -60 -1 206 -56 minecraft:moss_block
execute if score #zs room matches 5 run fill -13 209 -60 -9 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -10 201 -60 -6 201 -60 minecraft:diorite
execute if score #zs room matches 5 run fill -9 201 -60 -6 202 -60 minecraft:diorite
execute if score #zs room matches 5 run fill -18 201 -60 -16 201 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -17 207 -41 -13 208 -41 minecraft:diorite
execute if score #zs room matches 5 run fill -16 209 -41 -15 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -6 207 -41 -6 210 -41 minecraft:calcite
execute if score #zs room matches 5 run fill -6 209 -41 -1 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -4 210 -41 -4 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -39 -41 210 -22 minecraft:air
execute if score #zs room matches 6 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 -59 -21 210 -41 minecraft:air
execute if score #zs room matches 6 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 6 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 6 run fill -11 201 -58 -5 201 -58 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -57 -8 201 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -56 -11 201 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -56 -8 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -55 -12 201 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -54 -22 201 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 -53 -21 201 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -50 -11 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -49 -23 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 -49 -14 201 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -49 -12 201 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -49 -9 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -48 -14 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 -46 -22 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -46 -15 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -45 -26 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 -45 -21 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -45 -17 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -44 -26 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 -44 -18 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -44 -16 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -43 -26 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -42 -28 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -41 -30 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -41 -23 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -40 -31 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -40 -29 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 -40 -23 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 -36 -23 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -35 -24 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 -34 -52 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -34 -25 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -33 -51 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -32 -40 201 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -32 -27 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -31 -53 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -31 -39 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -31 -26 201 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -30 -28 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -53 201 -29 -53 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -29 -41 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -29 -30 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -28 -54 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -28 -46 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -27 -59 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -56 201 -27 -55 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -27 -47 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -27 -45 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -58 201 -26 -57 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -26 -44 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -26 -29 201 -26 minecraft:calcite
execute if score #zs room matches 6 run fill -29 202 -26 -29 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -56 -9 201 -50 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 -56 -9 202 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -55 -11 201 -51 minecraft:dirt
execute if score #zs room matches 6 run fill -11 202 -55 -11 202 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 -49 -21 201 -47 minecraft:dirt
execute if score #zs room matches 6 run fill -22 202 -49 -21 202 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 -48 -16 201 -47 minecraft:dirt
execute if score #zs room matches 6 run fill -20 202 -48 -16 202 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 -46 -17 201 -46 minecraft:dirt
execute if score #zs room matches 6 run fill -21 202 -46 -17 202 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 -45 -18 201 -45 minecraft:dirt
execute if score #zs room matches 6 run fill -20 202 -45 -18 202 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -41 -25 201 -38 minecraft:dirt
execute if score #zs room matches 6 run fill -27 202 -41 -25 202 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -40 -28 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill -28 202 -40 -28 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -40 -24 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -24 202 -40 -24 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -39 -29 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill -29 202 -39 -29 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 -39 -23 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -23 202 -39 -23 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -38 -30 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -30 202 -38 -30 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -37 -27 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -27 202 -37 -27 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -37 -25 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -25 202 -37 -25 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -35 -27 201 -33 minecraft:dirt
execute if score #zs room matches 6 run fill -27 202 -35 -27 202 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -35 -25 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill -25 202 -35 -25 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -30 -53 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -59 202 -30 -53 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -29 -54 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill -59 202 -29 -54 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -29 -40 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -40 202 -29 -40 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -28 -55 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -59 202 -28 -55 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -28 -41 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -45 202 -28 -41 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -28 -29 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -29 202 -28 -29 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -58 201 -27 -57 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -58 202 -27 -57 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -27 -44 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -44 202 -27 -44 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -26 -43 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -43 202 -26 -43 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -22 -41 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 -22 -41 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -28 -28 202 -24 minecraft:calcite
execute if score #zs room matches 6 run fill -28 203 -28 -28 203 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -28 -24 202 -27 minecraft:calcite
execute if score #zs room matches 6 run fill -24 203 -28 -24 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -26 -25 202 -24 minecraft:calcite
execute if score #zs room matches 6 run fill -27 203 -26 -25 203 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -24 -24 202 -24 minecraft:calcite
execute if score #zs room matches 6 run fill -24 203 -24 -24 203 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -28 -25 202 -27 minecraft:diorite
execute if score #zs room matches 6 run fill -27 203 -28 -25 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -26 -24 202 -25 minecraft:diorite
execute if score #zs room matches 6 run fill -24 203 -26 -24 203 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -27 -41 202 -27 minecraft:dirt
execute if score #zs room matches 7 run fill -43 203 -27 -41 203 -27 minecraft:podzol
execute if score #zs room matches 7 run fill -42 201 -26 -41 202 -23 minecraft:dirt
execute if score #zs room matches 7 run fill -42 203 -26 -41 203 -23 minecraft:podzol
execute if score #zs room matches 7 run fill -39 201 -53 -39 205 -53 minecraft:calcite
execute if score #zs room matches 7 run fill -39 206 -53 -39 206 -53 minecraft:podzol
execute if score #zs room matches 7 run fill -51 201 -35 -50 205 -34 minecraft:calcite
execute if score #zs room matches 7 run fill -51 206 -35 -50 206 -34 minecraft:podzol
execute if score #zs room matches 7 run fill -39 201 -52 -39 205 -49 minecraft:diorite
execute if score #zs room matches 7 run fill -39 206 -52 -39 206 -49 minecraft:podzol
execute if score #zs room matches 7 run fill -37 201 -45 -36 206 -45 minecraft:calcite
execute if score #zs room matches 7 run fill -37 207 -45 -36 207 -45 minecraft:podzol
execute if score #zs room matches 7 run fill -36 201 -44 -36 206 -44 minecraft:calcite
execute if score #zs room matches 7 run fill -36 207 -44 -36 207 -44 minecraft:podzol
execute if score #zs room matches 7 run fill -37 201 -44 -37 206 -44 minecraft:diorite
execute if score #zs room matches 7 run fill -37 207 -44 -37 207 -44 minecraft:podzol
execute if score #zs room matches 7 run fill -26 201 -37 -26 207 -37 minecraft:calcite
execute if score #zs room matches 7 run fill -26 208 -37 -26 208 -37 minecraft:podzol
execute if score #zs room matches 7 run fill -27 201 -36 -25 207 -36 minecraft:diorite
execute if score #zs room matches 7 run fill -27 208 -36 -25 208 -36 minecraft:podzol
execute if score #zs room matches 7 run fill -26 201 -35 -26 207 -35 minecraft:diorite
execute if score #zs room matches 7 run fill -26 208 -35 -26 208 -35 minecraft:podzol
execute if score #zs room matches 7 run fill -37 186 -41 -33 199 -29 minecraft:stone
execute if score #zs room matches 8 run fill -60 186 -40 -54 199 -33 minecraft:stone
execute if score #zs room matches 8 run fill -37 186 -27 -33 199 -21 minecraft:stone
execute if score #zs room matches 9 run fill -36 186 -40 -34 186 -30 minecraft:clay
execute if score #zs room matches 9 run fill -36 187 -40 -34 188 -30 minecraft:water
execute if score #zs room matches 9 run fill -36 189 -40 -34 201 -30 minecraft:air
execute if score #zs room matches 9 run fill -59 186 -39 -55 186 -34 minecraft:clay
execute if score #zs room matches 9 run fill -59 187 -39 -55 188 -34 minecraft:water
execute if score #zs room matches 9 run fill -59 189 -39 -55 201 -34 minecraft:air
execute if score #zs room matches 10 run fill -36 186 -26 -34 186 -22 minecraft:clay
execute if score #zs room matches 10 run fill -36 187 -26 -34 188 -22 minecraft:water
execute if score #zs room matches 10 run fill -36 189 -26 -34 201 -22 minecraft:air
execute if score #zs room matches 10 run fill -36 199 -59 -35 199 -58 minecraft:clay
execute if score #zs room matches 10 run fill -36 200 -59 -35 200 -58 minecraft:water
execute if score #zs room matches 10 run fill -37 199 -57 -36 199 -55 minecraft:clay
execute if score #zs room matches 10 run fill -37 200 -57 -36 200 -55 minecraft:water
execute if score #zs room matches 10 run fill -36 199 -54 -35 199 -50 minecraft:clay
execute if score #zs room matches 10 run fill -36 200 -54 -35 200 -50 minecraft:water
execute if score #zs room matches 10 run fill -7 199 -53 -7 199 -45 minecraft:clay
execute if score #zs room matches 10 run fill -7 200 -53 -7 200 -45 minecraft:water
execute if score #zs room matches 10 run fill -9 199 -47 -8 199 -46 minecraft:clay
execute if score #zs room matches 10 run fill -9 200 -47 -8 200 -46 minecraft:water
execute if score #zs room matches 10 run fill -8 199 -45 -8 199 -45 minecraft:clay
execute if score #zs room matches 10 run fill -8 200 -45 -8 200 -45 minecraft:water
execute if score #zs room matches 10 run fill -46 199 -36 -41 199 -30 minecraft:clay
execute if score #zs room matches 10 run fill -46 200 -36 -41 200 -30 minecraft:water
execute if score #zs room matches 10 run fill -47 199 -35 -47 199 -28 minecraft:clay
execute if score #zs room matches 10 run fill -47 200 -35 -47 200 -28 minecraft:water
execute if score #zs room matches 10 run fill -48 199 -33 -48 199 -32 minecraft:clay
execute if score #zs room matches 10 run fill -48 200 -33 -48 200 -32 minecraft:water
execute if score #zs room matches 10 run fill -50 199 -29 -48 199 -27 minecraft:clay
execute if score #zs room matches 10 run fill -50 200 -29 -48 200 -27 minecraft:water
execute if score #zs room matches 10 run fill -51 199 -28 -51 199 -27 minecraft:clay
execute if score #zs room matches 10 run fill -51 200 -28 -51 200 -27 minecraft:water
execute if score #zs room matches 10 run fill -7 200 -54 -7 200 -54 minecraft:sand
execute if score #zs room matches 10 run fill -10 200 -47 -10 200 -47 minecraft:sand
execute if score #zs room matches 10 run fill -9 200 -45 -9 200 -45 minecraft:sand
execute if score #zs room matches 10 run fill -7 200 -44 -7 200 -44 minecraft:sand
execute if score #zs room matches 10 run fill -47 200 -37 -40 200 -37 minecraft:sand
execute if score #zs room matches 10 run fill -48 200 -36 -47 200 -36 minecraft:sand
execute if score #zs room matches 10 run fill -40 200 -36 -40 200 -33 minecraft:sand
execute if score #zs room matches 10 run fill -48 200 -35 -48 200 -34 minecraft:sand
execute if score #zs room matches 10 run fill -48 200 -31 -48 200 -30 minecraft:sand
execute if score #zs room matches 10 run fill -50 200 -30 -50 200 -30 minecraft:sand
execute if score #zs room matches 10 run setblock -49 200 -28 minecraft:seagrass
execute if score #zs room matches 10 run setblock -48 200 -32 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 10 run setblock -48 200 -29 minecraft:seagrass
execute if score #zs room matches 10 run setblock -48 200 -27 minecraft:seagrass
execute if score #zs room matches 10 run setblock -47 200 -34 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 10 run setblock -45 200 -30 minecraft:seagrass
execute if score #zs room matches 10 run setblock -44 200 -30 minecraft:seagrass
execute if score #zs room matches 10 run setblock -43 200 -35 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 10 run setblock -43 200 -33 minecraft:seagrass
execute if score #zs room matches 10 run setblock -41 200 -34 minecraft:seagrass
execute if score #zs room matches 10 run setblock -36 200 -58 minecraft:seagrass
execute if score #zs room matches 10 run setblock -36 200 -50 minecraft:seagrass
execute if score #zs room matches 10 run setblock -8 200 -47 minecraft:seagrass
execute if score #zs room matches 10 run setblock -8 200 -45 minecraft:seagrass
execute if score #zs room matches 10 run setblock -7 200 -50 minecraft:seagrass
execute if score #zs room matches 10 run setblock -7 200 -47 minecraft:seagrass
execute if score #zs room matches 10 positioned -16 201 -55 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 10 positioned -9 202 -57 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -24 201 -55 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned -32 201 -42 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned -24 202 -50 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 10 positioned -23 202 -41 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -55 202 -31 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned -29 202 -42 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned -21 203 -48 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned -7 201 -42 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -26 203 -41 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned -16 201 -59 run function rlk:room/prop/fo_bench
execute if score #zs room matches 10 positioned -18 201 -42 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -13 202 -53 run function rlk:room/prop/fo_rock
execute if score #zs room matches 10 positioned -32 201 -45 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned -21 201 -41 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -23 203 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -40 201 -40 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -24 202 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -6 201 -52 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -6 201 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -33 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -58 202 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -36 201 -24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -13 201 -57 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -32 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -56 201 -26 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -14 201 -51 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -22 201 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -37 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -18 203 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -30 201 -52 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -23 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -20 202 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -17 202 -49 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -20 201 -53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -25 201 -56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -33 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -50 201 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -40 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -59 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -26 203 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -11 201 -59 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -35 201 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -13 201 -44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -38 201 -49 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -25 204 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -53 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -27 201 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -29 203 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 run setblock -51 207 -34 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -50 207 -35 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -50 207 -34 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -39 207 -53 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -39 207 -52 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -39 207 -51 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -39 207 -50 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -36 208 -44 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -27 209 -36 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -26 209 -36 minecraft:birch_leaves[persistent=true] keep
return 11
