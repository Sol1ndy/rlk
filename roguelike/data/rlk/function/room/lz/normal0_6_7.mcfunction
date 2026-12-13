# 구역 건설 (normal0_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -40 201 -59 -21 208 -42 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -59 -21 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -34 200 -58 -33 200 -56 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -32 200 -48 -28 200 -46 minecraft:calcite
execute if score #zs room matches 4 run fill -45 200 -57 -41 200 -54 minecraft:gravel
execute if score #zs room matches 4 run fill -44 200 -56 -41 200 -54 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -4 200 -50 -3 200 -47 minecraft:gravel
execute if score #zs room matches 4 run fill -31 200 -50 -27 200 -47 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 209 -52 -60 210 -48 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 209 -55 -60 210 -51 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -56 210 -60 -52 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -44 210 -60 -42 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 209 -60 -60 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -57 209 -60 -56 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 209 -41 -57 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -51 209 -41 -48 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -53 201 -41 -50 203 -41 minecraft:diorite
execute if score #zs room matches 4 run fill -47 210 -41 -43 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -56 201 -41 -51 203 -41 minecraft:calcite
execute if score #zs room matches 4 run fill -52 202 -41 -50 205 -41 minecraft:diorite
execute if score #zs room matches 4 run fill -39 205 -60 -36 208 -60 minecraft:prismarine
execute if score #zs room matches 4 run fill -40 210 -60 -36 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -36 202 -60 -33 202 -60 minecraft:calcite
execute if score #zs room matches 4 run fill -29 210 -60 -24 210 -60 minecraft:prismarine
execute if score #zs room matches 4 run fill -38 210 -60 -38 210 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -27 209 -41 -26 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -31 210 -41 -27 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 203 -56 -1 203 -55 minecraft:diorite
execute if score #zs room matches 4 run fill -1 206 -54 -1 209 -52 minecraft:prismarine
execute if score #zs room matches 4 run fill -1 201 -54 -1 201 -52 minecraft:calcite
execute if score #zs room matches 4 run fill -11 205 -60 -9 205 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -10 209 -60 -9 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 207 -60 -15 209 -60 minecraft:diorite
execute if score #zs room matches 4 run fill -11 207 -60 -8 209 -60 minecraft:diorite
execute if score #zs room matches 4 run fill -8 209 -41 -6 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -16 201 -41 -16 202 -41 minecraft:diorite
execute if score #zs room matches 4 run fill -17 209 -41 -14 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -6 210 -41 -3 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 208 -41 -8 209 -41 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -17 202 -41 -14 205 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -41 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -59 -21 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -54 201 -59 -53 201 -59 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -58 -52 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 -57 -52 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -54 -51 201 -54 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 -54 -16 201 -54 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 -53 -21 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -53 -16 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -52 -53 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 -52 -22 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -52 -13 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -51 -48 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -51 -13 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -50 -56 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -50 -48 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -50 -38 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 -49 -56 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -49 -49 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 -49 -45 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -49 -39 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -48 -45 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 -48 -40 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 -47 -44 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -46 -35 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 -46 -23 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -46 -14 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -45 -53 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -45 -32 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 -45 -21 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -45 -15 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -44 -52 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -44 -45 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 -44 -32 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -44 -16 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -43 -51 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 -43 -47 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -43 -39 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 -43 -33 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 -42 -52 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -42 -48 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -42 -46 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -42 -34 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -59 -55 201 -59 minecraft:dirt
execute if score #zs room matches 4 run fill -59 202 -59 -55 202 -59 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -58 -59 201 -58 minecraft:dirt
execute if score #zs room matches 4 run fill -59 202 -58 -59 202 -58 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -58 -54 201 -58 minecraft:dirt
execute if score #zs room matches 4 run fill -55 202 -58 -54 202 -58 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -57 -53 201 -57 minecraft:dirt
execute if score #zs room matches 4 run fill -54 202 -57 -53 202 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -56 -53 201 -53 minecraft:dirt
execute if score #zs room matches 4 run fill -53 202 -56 -53 202 -53 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -53 -54 201 -52 minecraft:dirt
execute if score #zs room matches 4 run fill -54 202 -53 -54 202 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -53 -17 201 -53 minecraft:dirt
execute if score #zs room matches 4 run fill -20 202 -53 -17 202 -53 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -52 -59 201 -51 minecraft:dirt
execute if score #zs room matches 4 run fill -59 202 -52 -59 202 -51 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -52 -55 201 -52 minecraft:dirt
execute if score #zs room matches 4 run fill -55 202 -52 -55 202 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -52 -19 201 -52 minecraft:dirt
execute if score #zs room matches 4 run fill -21 202 -52 -19 202 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -52 -16 201 -52 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -52 -16 202 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 -51 -56 201 -51 minecraft:dirt
execute if score #zs room matches 4 run fill -58 202 -51 -56 202 -51 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -51 -21 201 -46 minecraft:dirt
execute if score #zs room matches 4 run fill -21 202 -51 -21 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -51 -14 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 -51 -14 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -50 -50 201 -43 minecraft:dirt
execute if score #zs room matches 4 run fill -50 202 -50 -50 202 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -49 -48 201 -43 minecraft:dirt
execute if score #zs room matches 4 run fill -48 202 -49 -48 202 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -49 -14 201 -47 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 -49 -14 202 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 -48 -47 201 -44 minecraft:dirt
execute if score #zs room matches 4 run fill -47 202 -48 -47 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -48 -39 201 -44 minecraft:dirt
execute if score #zs room matches 4 run fill -39 202 -48 -39 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -48 -15 201 -46 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 -48 -15 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -47 -49 201 -43 minecraft:dirt
execute if score #zs room matches 4 run fill -49 202 -47 -49 202 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -47 -46 201 -45 minecraft:dirt
execute if score #zs room matches 4 run fill -46 202 -47 -46 202 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -46 -38 201 -46 minecraft:dirt
execute if score #zs room matches 4 run fill -38 202 -46 -38 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 -46 -22 201 -46 minecraft:dirt
execute if score #zs room matches 4 run fill -22 202 -46 -22 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -46 -19 201 -45 minecraft:dirt
execute if score #zs room matches 4 run fill -20 202 -46 -19 202 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -46 -16 201 -45 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -46 -16 202 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 -45 -51 201 -45 minecraft:dirt
execute if score #zs room matches 4 run fill -52 202 -45 -51 202 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -45 -35 201 -45 minecraft:dirt
execute if score #zs room matches 4 run fill -37 202 -45 -35 202 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -45 -18 201 -45 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -45 -18 202 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -44 -51 201 -44 minecraft:dirt
execute if score #zs room matches 4 run fill -51 202 -44 -51 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -44 -38 201 -43 minecraft:dirt
execute if score #zs room matches 4 run fill -38 202 -44 -38 202 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -44 -33 201 -44 minecraft:dirt
execute if score #zs room matches 4 run fill -34 202 -44 -33 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -43 -34 201 -43 minecraft:dirt
execute if score #zs room matches 4 run fill -37 202 -43 -34 202 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -51 -51 202 -51 minecraft:calcite
execute if score #zs room matches 4 run fill -55 203 -51 -51 203 -51 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -50 -55 202 -49 minecraft:calcite
execute if score #zs room matches 4 run fill -55 203 -50 -55 203 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -50 -51 202 -47 minecraft:calcite
execute if score #zs room matches 4 run fill -51 203 -50 -51 203 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -48 -52 202 -46 minecraft:calcite
execute if score #zs room matches 4 run fill -54 203 -48 -52 203 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -50 -52 202 -49 minecraft:diorite
execute if score #zs room matches 4 run fill -54 203 -50 -52 203 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -48 -55 202 -46 minecraft:diorite
execute if score #zs room matches 4 run fill -55 203 -48 -55 203 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -46 -51 202 -46 minecraft:diorite
execute if score #zs room matches 4 run fill -51 203 -46 -51 203 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 -58 -56 202 -52 minecraft:dirt
execute if score #zs room matches 4 run fill -58 203 -58 -56 203 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -57 -59 202 -53 minecraft:dirt
execute if score #zs room matches 4 run fill -59 203 -57 -59 203 -53 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -57 -55 202 -53 minecraft:dirt
execute if score #zs room matches 4 run fill -55 203 -57 -55 203 -53 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -56 -54 202 -54 minecraft:dirt
execute if score #zs room matches 4 run fill -54 203 -56 -54 203 -54 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -52 -18 202 -46 minecraft:dirt
execute if score #zs room matches 4 run fill -18 203 -52 -18 203 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -51 -19 202 -47 minecraft:dirt
execute if score #zs room matches 4 run fill -20 203 -51 -19 203 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -51 -16 202 -47 minecraft:dirt
execute if score #zs room matches 4 run fill -17 203 -51 -16 203 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -49 -15 202 -49 minecraft:dirt
execute if score #zs room matches 4 run fill -15 203 -49 -15 203 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -45 -38 202 -45 minecraft:dirt
execute if score #zs room matches 4 run fill -38 203 -45 -38 203 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -44 -35 202 -44 minecraft:dirt
execute if score #zs room matches 4 run fill -37 203 -44 -35 203 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -56 -50 206 -55 minecraft:calcite
execute if score #zs room matches 4 run fill -51 207 -56 -50 207 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 -57 -29 206 -56 minecraft:diorite
execute if score #zs room matches 4 run fill -30 207 -57 -29 207 -56 minecraft:podzol
execute if score #zs room matches 4 run fill -17 199 -59 -6 199 -57 minecraft:clay
execute if score #zs room matches 4 run fill -17 200 -59 -6 200 -57 minecraft:water
execute if score #zs room matches 4 run fill -23 199 -57 -21 199 -55 minecraft:clay
execute if score #zs room matches 4 run fill -23 200 -57 -21 200 -55 minecraft:water
execute if score #zs room matches 4 run fill -45 199 -56 -41 199 -50 minecraft:clay
execute if score #zs room matches 4 run fill -45 200 -56 -41 200 -50 minecraft:water
execute if score #zs room matches 4 run fill -24 199 -56 -24 199 -54 minecraft:clay
execute if score #zs room matches 4 run fill -24 200 -56 -24 200 -54 minecraft:water
execute if score #zs room matches 4 run fill -17 199 -56 -7 199 -56 minecraft:clay
execute if score #zs room matches 4 run fill -17 200 -56 -7 200 -56 minecraft:water
execute if score #zs room matches 4 run fill -46 199 -55 -46 199 -50 minecraft:clay
execute if score #zs room matches 4 run fill -46 200 -55 -46 200 -50 minecraft:water
execute if score #zs room matches 4 run fill -40 199 -55 -35 199 -54 minecraft:clay
execute if score #zs room matches 4 run fill -40 200 -55 -35 200 -54 minecraft:water
execute if score #zs room matches 4 run fill -16 199 -55 -7 199 -55 minecraft:clay
execute if score #zs room matches 4 run fill -16 200 -55 -7 200 -55 minecraft:water
execute if score #zs room matches 4 run fill -23 199 -54 -23 199 -54 minecraft:clay
execute if score #zs room matches 4 run fill -23 200 -54 -23 200 -54 minecraft:water
execute if score #zs room matches 4 run fill -48 199 -53 -47 199 -52 minecraft:clay
execute if score #zs room matches 4 run fill -48 200 -53 -47 200 -52 minecraft:water
execute if score #zs room matches 4 run fill -44 199 -49 -41 199 -48 minecraft:clay
execute if score #zs room matches 4 run fill -44 200 -49 -41 200 -48 minecraft:water
execute if score #zs room matches 4 run fill -18 200 -59 -18 200 -55 minecraft:sand
execute if score #zs room matches 4 run fill -5 200 -59 -5 200 -57 minecraft:sand
execute if score #zs room matches 4 run fill -24 200 -58 -20 200 -58 minecraft:sand
execute if score #zs room matches 4 run fill -46 200 -57 -40 200 -57 minecraft:sand
execute if score #zs room matches 4 run fill -25 200 -57 -24 200 -57 minecraft:sand
execute if score #zs room matches 4 run fill -20 200 -57 -20 200 -55 minecraft:sand
execute if score #zs room matches 4 run fill -47 200 -56 -46 200 -56 minecraft:sand
execute if score #zs room matches 4 run fill -40 200 -56 -40 200 -56 minecraft:sand
execute if score #zs room matches 4 run fill -25 200 -56 -25 200 -54 minecraft:sand
execute if score #zs room matches 4 run fill -47 200 -55 -47 200 -54 minecraft:sand
execute if score #zs room matches 4 run fill -17 200 -55 -17 200 -55 minecraft:sand
execute if score #zs room matches 4 run fill -15 200 -54 -7 200 -54 minecraft:sand
execute if score #zs room matches 4 run fill -40 200 -53 -40 200 -49 minecraft:sand
execute if score #zs room matches 4 run fill -47 200 -51 -47 200 -50 minecraft:sand
execute if score #zs room matches 4 run fill -43 200 -47 -41 200 -47 minecraft:sand
execute if score #zs room matches 4 run setblock -46 200 -51 minecraft:seagrass
execute if score #zs room matches 4 run setblock -45 200 -50 minecraft:seagrass
execute if score #zs room matches 4 run setblock -44 200 -55 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock -44 200 -50 minecraft:seagrass
execute if score #zs room matches 4 run setblock -44 200 -49 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -43 200 -51 minecraft:seagrass
execute if score #zs room matches 4 run setblock -42 200 -56 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -42 200 -49 minecraft:seagrass
execute if score #zs room matches 4 run setblock -41 200 -54 minecraft:seagrass
execute if score #zs room matches 4 run setblock -41 200 -51 minecraft:seagrass
execute if score #zs room matches 4 run setblock -35 200 -54 minecraft:seagrass
execute if score #zs room matches 4 run setblock -10 200 -55 minecraft:seagrass
execute if score #zs room matches 4 run setblock -9 200 -55 minecraft:seagrass
execute if score #zs room matches 4 run setblock -6 200 -57 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 positioned -55 204 -55 run function rlk:room/prop/fo_rock
execute if score #zs room matches 6 positioned -9 201 -44 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 6 positioned -28 201 -59 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -12 201 -48 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -20 204 -50 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -18 203 -53 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -50 201 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -16 203 -45 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -28 201 -43 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -36 201 -56 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -19 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -18 204 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -34 201 -57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -14 203 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -42 201 -46 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -6 201 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -55 204 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -34 201 -55 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -9 201 -42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -47 202 -49 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -56 201 -48 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -3 201 -59 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -59 203 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -11 201 -54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -35 204 -44 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -57 202 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -10 201 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -50 203 -46 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -4 201 -58 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 run setblock -51 208 -56 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -50 208 -56 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -30 208 -57 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -30 208 -56 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -29 208 -57 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -29 208 -56 minecraft:short_grass keep
execute if score #zs room matches 7 positioned -7 201 -46 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 7 positioned -7 201 -44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -8 201 -46 run function rlk:room/prop/p_grass
return 7
