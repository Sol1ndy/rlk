# 구역 건설 (normal17_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -39 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -38 200 -41 -34 200 -40 minecraft:calcite
execute if score #zs room matches 4 run fill -34 200 -28 -32 200 -26 minecraft:moss_block
execute if score #zs room matches 4 run fill -58 200 -37 -54 200 -36 minecraft:moss_block
execute if score #zs room matches 4 run fill -35 200 -29 -31 200 -28 minecraft:gravel
execute if score #zs room matches 4 run fill -37 200 -27 -34 200 -26 minecraft:gravel
execute if score #zs room matches 4 run fill -38 200 -28 -36 200 -26 minecraft:calcite
execute if score #zs room matches 4 run fill -60 210 -31 -60 210 -27 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -60 209 -40 -60 210 -39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -29 -60 210 -27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 209 -24 -60 210 -22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -26 -60 210 -22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -47 203 -40 -44 205 -40 minecraft:calcite
execute if score #zs room matches 4 run fill -52 210 -40 -52 210 -40 minecraft:diorite
execute if score #zs room matches 4 run fill -59 208 -40 -56 210 -40 minecraft:diorite
execute if score #zs room matches 4 run fill -53 209 -40 -49 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -57 201 -21 -56 202 -21 minecraft:calcite
execute if score #zs room matches 4 run fill -57 210 -21 -56 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -52 204 -21 -51 205 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 207 -49 -40 210 -45 minecraft:calcite
execute if score #zs room matches 4 run fill -40 209 -43 -40 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 208 -47 -21 210 -45 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 210 -50 -21 210 -47 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 210 -47 -21 210 -44 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 209 -56 -21 210 -56 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -37 201 -60 -36 201 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -34 208 -60 -33 208 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -39 202 -60 -34 204 -60 minecraft:diorite
execute if score #zs room matches 4 run fill -30 208 -60 -28 208 -60 minecraft:calcite
execute if score #zs room matches 4 run fill -23 201 -60 -21 202 -60 minecraft:calcite
execute if score #zs room matches 4 run fill -21 210 -38 -21 210 -35 minecraft:calcite
execute if score #zs room matches 4 run fill -21 209 -38 -21 210 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 209 -38 -21 210 -35 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 204 -39 -21 207 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 210 -27 -21 210 -26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 201 -38 -21 204 -34 minecraft:calcite
execute if score #zs room matches 4 run fill -39 205 -21 -37 206 -21 minecraft:diorite
execute if score #zs room matches 4 run fill -26 210 -21 -26 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -36 201 -21 -34 203 -21 minecraft:prismarine
execute if score #zs room matches 5 run fill -30 210 -21 -30 210 -21 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -39 -41 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -39 201 -59 -36 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -59 -24 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -58 -35 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -57 -34 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -54 -25 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -53 -24 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -52 -36 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -50 -35 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -50 -23 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -48 -29 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -47 -28 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -47 -25 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -43 -22 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -42 -25 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -41 -26 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -40 -28 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -39 -48 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -39 -29 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -38 -51 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -38 -46 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -38 -30 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -38 -22 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -37 -52 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -37 -46 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -36 -45 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -36 -30 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -35 -39 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -35 -26 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -35 -23 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -34 -24 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -32 -51 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -31 -48 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 -35 -40 201 -35 minecraft:calcite
execute if score #zs room matches 5 run fill -40 202 -35 -40 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -57 -25 201 -57 minecraft:diorite
execute if score #zs room matches 5 run fill -25 202 -57 -25 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 -33 -40 201 -33 minecraft:diorite
execute if score #zs room matches 5 run fill -40 202 -33 -40 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -59 -25 201 -58 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -59 -25 202 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -57 -36 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 -57 -36 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -52 -32 201 -51 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 -52 -32 202 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -52 -25 201 -51 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -52 -25 202 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -50 -33 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 -50 -33 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -50 -25 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -50 -25 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -49 -29 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 -49 -29 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -49 -26 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -49 -26 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -48 -28 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 -48 -28 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -47 -27 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -47 -27 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -39 -25 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -39 -25 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -38 -48 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -38 -48 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -38 -28 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 -38 -28 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -38 -24 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -38 -24 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -37 -51 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 -37 -51 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -37 -47 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 -37 -47 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -36 -46 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -46 202 -36 -46 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -35 -25 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -35 -25 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 -34 -40 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill -40 202 -34 -40 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -32 -48 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -32 -48 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -59 -26 202 -59 minecraft:calcite
execute if score #zs room matches 5 run fill -27 203 -59 -26 203 -59 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -56 -31 202 -53 minecraft:calcite
execute if score #zs room matches 5 run fill -33 203 -56 -31 203 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -56 -26 202 -53 minecraft:calcite
execute if score #zs room matches 5 run fill -27 203 -56 -26 203 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -54 -28 202 -53 minecraft:calcite
execute if score #zs room matches 5 run fill -30 203 -54 -28 203 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -35 -41 202 -35 minecraft:calcite
execute if score #zs room matches 5 run fill -47 203 -35 -41 203 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -34 -43 202 -33 minecraft:calcite
execute if score #zs room matches 5 run fill -47 203 -34 -43 203 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -32 -46 202 -31 minecraft:calcite
execute if score #zs room matches 5 run fill -47 203 -32 -46 203 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -32 -41 202 -31 minecraft:calcite
execute if score #zs room matches 5 run fill -42 203 -32 -41 203 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -59 -28 202 -57 minecraft:diorite
execute if score #zs room matches 5 run fill -33 203 -59 -28 203 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -58 -26 202 -57 minecraft:diorite
execute if score #zs room matches 5 run fill -27 203 -58 -26 203 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -56 -28 202 -55 minecraft:diorite
execute if score #zs room matches 5 run fill -30 203 -56 -28 203 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -34 -41 202 -33 minecraft:diorite
execute if score #zs room matches 5 run fill -42 203 -34 -41 203 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -32 -43 202 -31 minecraft:diorite
execute if score #zs room matches 5 run fill -45 203 -32 -43 203 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -52 -27 202 -52 minecraft:dirt
execute if score #zs room matches 5 run fill -31 203 -52 -27 203 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -51 -30 202 -50 minecraft:dirt
execute if score #zs room matches 5 run fill -31 203 -51 -30 203 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -51 -27 202 -48 minecraft:dirt
execute if score #zs room matches 5 run fill -27 203 -51 -27 203 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -50 -32 202 -50 minecraft:dirt
execute if score #zs room matches 5 run fill -32 203 -50 -32 203 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -50 -26 202 -50 minecraft:dirt
execute if score #zs room matches 5 run fill -26 203 -50 -26 203 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -49 -28 202 -49 minecraft:dirt
execute if score #zs room matches 5 run fill -28 203 -49 -28 203 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -37 -48 202 -33 minecraft:dirt
execute if score #zs room matches 6 run fill -50 203 -37 -48 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -36 -47 202 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -47 203 -36 -47 203 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -28 -50 205 -28 minecraft:calcite
execute if score #zs room matches 6 run fill -51 206 -28 -50 206 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -24 -59 205 -22 minecraft:calcite
execute if score #zs room matches 6 run fill -59 206 -24 -59 206 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -29 -50 205 -29 minecraft:diorite
execute if score #zs room matches 6 run fill -51 206 -29 -50 206 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -46 -26 206 -45 minecraft:calcite
execute if score #zs room matches 6 run fill -26 207 -46 -26 207 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -45 -27 206 -45 minecraft:calcite
execute if score #zs room matches 6 run fill -27 207 -45 -27 207 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -45 -25 206 -45 minecraft:calcite
execute if score #zs room matches 6 run fill -25 207 -45 -25 207 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -44 -26 206 -44 minecraft:diorite
execute if score #zs room matches 6 run fill -26 207 -44 -26 207 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -51 -28 207 -51 minecraft:calcite
execute if score #zs room matches 6 run fill -29 208 -51 -28 208 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -37 -30 207 -37 minecraft:calcite
execute if score #zs room matches 6 run fill -30 208 -37 -30 208 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -50 -28 207 -50 minecraft:diorite
execute if score #zs room matches 6 run fill -29 208 -50 -28 208 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -38 -31 207 -36 minecraft:diorite
execute if score #zs room matches 6 run fill -31 208 -38 -31 208 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -37 -32 207 -37 minecraft:diorite
execute if score #zs room matches 6 run fill -32 208 -37 -32 208 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -39 199 -50 -37 199 -36 minecraft:clay
execute if score #zs room matches 6 run fill -39 200 -50 -37 200 -36 minecraft:water
execute if score #zs room matches 6 run fill -36 199 -49 -36 199 -42 minecraft:clay
execute if score #zs room matches 6 run fill -36 200 -49 -36 200 -42 minecraft:water
execute if score #zs room matches 6 run fill -32 199 -47 -30 199 -44 minecraft:clay
execute if score #zs room matches 6 run fill -32 200 -47 -30 200 -44 minecraft:water
execute if score #zs room matches 6 run fill -33 199 -43 -31 199 -41 minecraft:clay
execute if score #zs room matches 6 run fill -33 200 -43 -31 200 -41 minecraft:water
execute if score #zs room matches 6 run fill -40 199 -40 -40 199 -36 minecraft:clay
execute if score #zs room matches 6 run fill -40 200 -40 -40 200 -36 minecraft:water
execute if score #zs room matches 6 run fill -36 199 -39 -36 199 -34 minecraft:clay
execute if score #zs room matches 6 run fill -36 200 -39 -36 200 -34 minecraft:water
execute if score #zs room matches 6 run fill -38 199 -35 -37 199 -34 minecraft:clay
execute if score #zs room matches 6 run fill -38 200 -35 -37 200 -34 minecraft:water
execute if score #zs room matches 6 run fill -38 199 -33 -38 199 -28 minecraft:clay
execute if score #zs room matches 6 run fill -38 200 -33 -38 200 -28 minecraft:water
execute if score #zs room matches 6 run fill -40 199 -32 -39 199 -28 minecraft:clay
execute if score #zs room matches 6 run fill -40 200 -32 -39 200 -28 minecraft:water
execute if score #zs room matches 6 run fill -54 199 -31 -53 199 -31 minecraft:clay
execute if score #zs room matches 6 run fill -54 200 -31 -53 200 -31 minecraft:water
execute if score #zs room matches 6 run fill -55 199 -30 -54 199 -27 minecraft:clay
execute if score #zs room matches 6 run fill -55 200 -30 -54 200 -27 minecraft:water
execute if score #zs room matches 6 run fill -47 199 -30 -41 199 -27 minecraft:clay
execute if score #zs room matches 6 run fill -47 200 -30 -41 200 -27 minecraft:water
execute if score #zs room matches 6 run fill -54 199 -26 -53 199 -26 minecraft:clay
execute if score #zs room matches 6 run fill -54 200 -26 -53 200 -26 minecraft:water
execute if score #zs room matches 6 run fill -46 199 -26 -42 199 -26 minecraft:clay
execute if score #zs room matches 6 run fill -46 200 -26 -42 200 -26 minecraft:water
execute if score #zs room matches 6 run fill -36 200 -50 -36 200 -50 minecraft:sand
execute if score #zs room matches 6 run fill -35 200 -49 -35 200 -34 minecraft:sand
execute if score #zs room matches 6 run fill -36 200 -41 -36 200 -40 minecraft:sand
execute if score #zs room matches 6 run fill -41 200 -39 -41 200 -36 minecraft:sand
execute if score #zs room matches 6 run fill -48 200 -30 -48 200 -30 minecraft:sand
execute if score #zs room matches 6 run fill -48 200 -28 -48 200 -27 minecraft:sand
execute if score #zs room matches 6 run fill -40 200 -27 -38 200 -27 minecraft:sand
execute if score #zs room matches 6 run setblock -55 200 -30 minecraft:seagrass
execute if score #zs room matches 6 run setblock -54 200 -30 minecraft:seagrass
execute if score #zs room matches 6 run setblock -54 200 -26 minecraft:seagrass
execute if score #zs room matches 6 run setblock -47 200 -30 minecraft:seagrass
execute if score #zs room matches 6 run setblock -46 200 -30 minecraft:seagrass
execute if score #zs room matches 6 run setblock -46 200 -29 minecraft:seagrass
execute if score #zs room matches 6 run setblock -45 200 -30 minecraft:seagrass
execute if score #zs room matches 6 run setblock -43 200 -30 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock -40 200 -39 minecraft:seagrass
execute if score #zs room matches 6 run setblock -40 200 -38 minecraft:seagrass
execute if score #zs room matches 6 run setblock -40 200 -32 minecraft:seagrass
execute if score #zs room matches 6 run setblock -39 200 -46 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock -39 200 -30 minecraft:seagrass
execute if score #zs room matches 6 run setblock -38 200 -49 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock -38 200 -48 minecraft:seagrass
execute if score #zs room matches 6 run setblock -38 200 -33 minecraft:seagrass
execute if score #zs room matches 6 run setblock -38 200 -32 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock -38 200 -31 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock -37 200 -37 minecraft:seagrass
execute if score #zs room matches 6 run setblock -37 200 -35 minecraft:seagrass
execute if score #zs room matches 6 run setblock -36 200 -49 minecraft:seagrass
execute if score #zs room matches 6 run setblock -36 200 -45 minecraft:seagrass
execute if score #zs room matches 6 run setblock -31 200 -46 minecraft:seagrass
execute if score #zs room matches 6 positioned -59 201 -37 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 6 positioned -27 203 -36 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -27 204 -57 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -22 201 -51 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -50 204 -36 run function rlk:room/prop/fo_rock
execute if score #zs room matches 6 positioned -50 202 -39 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -23 201 -58 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -30 204 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -44 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -45 204 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -28 204 -54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -51 201 -26 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -27 202 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -33 203 -52 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -27 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -50 204 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -23 202 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -54 201 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -52 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -24 202 -52 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -51 203 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -40 201 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -39 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -52 201 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -27 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -34 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -25 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -51 202 -38 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -29 201 -40 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -46 204 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -36 201 -50 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -52 201 -29 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -36 201 -33 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -37 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 run setblock -59 207 -23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -51 207 -29 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -50 207 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -50 207 -28 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -32 209 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -31 209 -38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -31 209 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -30 209 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -29 209 -51 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -27 208 -45 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -26 208 -46 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -26 208 -45 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -25 208 -45 minecraft:short_grass keep
return 7
