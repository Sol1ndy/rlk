# 구역 건설 (normal19_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -1 -42 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -20 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -20 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill -39 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 4 run fill -39 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill -40 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 5 run fill -40 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -53 200 -9 -51 200 -6 minecraft:gravel
execute if score #zs room matches 5 run fill -54 200 -26 -53 200 -23 minecraft:calcite
execute if score #zs room matches 5 run fill -57 200 -24 -53 200 -21 minecraft:gravel
execute if score #zs room matches 5 run fill -24 200 -58 -22 200 -57 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -50 200 -26 -49 200 -25 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -60 209 -37 -60 210 -34 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 202 -29 -60 203 -27 minecraft:calcite
execute if score #zs room matches 5 run fill -60 204 -22 -60 207 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -60 209 -26 -60 210 -23 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 -40 -60 210 -35 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -47 210 -40 -45 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -48 203 -40 -43 205 -40 minecraft:prismarine
execute if score #zs room matches 5 run fill -54 210 -40 -51 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -54 203 -40 -51 203 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 209 -40 -56 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 -40 -57 210 -40 minecraft:prismarine
execute if score #zs room matches 5 run fill -60 210 -5 -60 210 -2 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -14 -60 210 -14 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -60 201 -3 -60 203 -3 minecraft:diorite
execute if score #zs room matches 5 run fill -60 210 -19 -60 210 -18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 -19 -60 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 203 -7 -60 206 -6 minecraft:moss_block
execute if score #zs room matches 5 run fill -41 204 -13 -41 204 -12 minecraft:moss_block
execute if score #zs room matches 5 run fill -41 207 -5 -41 210 -3 minecraft:moss_block
execute if score #zs room matches 5 run fill -41 205 -8 -41 205 -4 minecraft:prismarine
execute if score #zs room matches 5 run fill -54 201 -1 -52 203 -1 minecraft:prismarine
execute if score #zs room matches 5 run fill -53 206 -1 -52 209 -1 minecraft:calcite
execute if score #zs room matches 5 run fill -58 209 -1 -53 210 -1 minecraft:prismarine
execute if score #zs room matches 5 run fill -47 209 -1 -44 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -49 209 -1 -45 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -45 201 -1 -42 203 -1 minecraft:calcite
execute if score #zs room matches 5 run fill -40 210 -58 -40 210 -53 minecraft:calcite
execute if score #zs room matches 5 run fill -40 205 -60 -40 207 -56 minecraft:prismarine
execute if score #zs room matches 5 run fill -40 208 -60 -40 210 -60 minecraft:diorite
execute if score #zs room matches 5 run fill -40 208 -52 -40 210 -47 minecraft:calcite
execute if score #zs room matches 5 run fill -40 204 -41 -40 205 -41 minecraft:prismarine
execute if score #zs room matches 5 run fill -40 206 -57 -40 207 -56 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -21 210 -49 -21 210 -44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 205 -51 -21 205 -47 minecraft:prismarine
execute if score #zs room matches 5 run fill -21 209 -58 -21 210 -55 minecraft:calcite
execute if score #zs room matches 5 run fill -21 205 -60 -21 208 -59 minecraft:prismarine
execute if score #zs room matches 5 run fill -21 209 -59 -21 210 -56 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 209 -46 -21 210 -45 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -37 207 -60 -34 210 -60 minecraft:diorite
execute if score #zs room matches 5 run fill -25 202 -60 -23 203 -60 minecraft:diorite
execute if score #zs room matches 5 run fill -27 209 -60 -27 210 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill -32 206 -60 -29 208 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 204 -34 -21 204 -31 minecraft:calcite
execute if score #zs room matches 5 run fill -21 210 -24 -21 210 -22 minecraft:calcite
execute if score #zs room matches 5 run fill -21 209 -38 -21 210 -33 minecraft:prismarine
execute if score #zs room matches 5 run fill -21 206 -30 -21 207 -26 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -21 201 -25 -21 203 -25 minecraft:calcite
execute if score #zs room matches 5 run fill -39 210 -21 -34 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -29 201 -21 -24 204 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 210 -21 -38 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -33 204 -21 -31 206 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -35 209 -21 -35 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -34 206 -21 -33 209 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -39 -41 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -20 -42 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -39 201 -59 -36 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -57 -36 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -54 -38 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -43 -28 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -42 -31 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -42 -27 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -41 -33 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -41 -26 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -39 -34 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -39 -26 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -38 -33 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -38 -27 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -36 -31 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -36 -28 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -35 -44 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -35 -29 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -34 -45 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -34 -42 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -33 -41 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 -32 -41 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -27 -44 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 -27 -39 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -27 -24 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -26 -40 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -25 -41 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -20 -42 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -19 -45 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -18 -47 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -17 -48 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -28 -24 201 -28 minecraft:calcite
execute if score #zs room matches 5 run fill -24 202 -28 -24 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -28 -26 201 -28 minecraft:diorite
execute if score #zs room matches 5 run fill -26 202 -28 -26 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -42 -30 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 -42 -30 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -41 -31 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 -41 -31 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -41 -28 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 -41 -28 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -39 -33 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 -39 -33 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -39 -27 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -39 -27 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -37 -28 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 -37 -28 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -33 -43 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 -33 -43 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -32 -42 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 -32 -42 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -28 -25 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -28 -25 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -27 -43 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 -27 -43 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 -27 -41 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill -41 202 -27 -41 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -32 -22 202 -29 minecraft:calcite
execute if score #zs room matches 5 run fill -27 203 -32 -22 203 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -33 -22 202 -33 minecraft:diorite
execute if score #zs room matches 5 run fill -27 203 -33 -22 203 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -2 -46 205 -2 minecraft:diorite
execute if score #zs room matches 5 run fill -48 206 -2 -46 206 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -28 -58 206 -23 minecraft:calcite
execute if score #zs room matches 5 run fill -59 207 -28 -58 207 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -56 -38 207 -55 minecraft:calcite
execute if score #zs room matches 5 run fill -39 208 -56 -38 208 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -37 -29 207 -36 minecraft:calcite
execute if score #zs room matches 5 run fill -30 208 -37 -29 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -57 -38 207 -57 minecraft:diorite
execute if score #zs room matches 5 run fill -39 208 -57 -38 208 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -40 186 -51 -30 199 -46 minecraft:stone
execute if score #zs room matches 5 run fill -54 186 -21 -50 199 -11 minecraft:stone
execute if score #zs room matches 5 run fill -39 186 -50 -31 186 -47 minecraft:clay
execute if score #zs room matches 5 run fill -39 187 -50 -31 188 -47 minecraft:water
execute if score #zs room matches 5 run fill -39 189 -50 -31 201 -47 minecraft:air
execute if score #zs room matches 5 run fill -53 186 -20 -51 186 -12 minecraft:clay
execute if score #zs room matches 5 run fill -53 187 -20 -51 188 -12 minecraft:water
execute if score #zs room matches 5 run fill -53 189 -20 -51 201 -12 minecraft:air
execute if score #zs room matches 5 run fill -32 199 -59 -30 199 -57 minecraft:clay
execute if score #zs room matches 5 run fill -32 200 -59 -30 200 -57 minecraft:water
execute if score #zs room matches 5 run fill -31 199 -56 -29 199 -53 minecraft:clay
execute if score #zs room matches 5 run fill -31 200 -56 -29 200 -53 minecraft:water
execute if score #zs room matches 5 run fill -28 199 -45 -26 199 -44 minecraft:clay
execute if score #zs room matches 5 run fill -28 200 -45 -26 200 -44 minecraft:water
execute if score #zs room matches 5 run fill -35 199 -44 -29 199 -44 minecraft:clay
execute if score #zs room matches 5 run fill -35 200 -44 -29 200 -44 minecraft:water
execute if score #zs room matches 5 run fill -25 199 -44 -25 199 -34 minecraft:clay
execute if score #zs room matches 5 run fill -25 200 -44 -25 200 -34 minecraft:water
execute if score #zs room matches 5 run fill -35 199 -43 -33 199 -43 minecraft:clay
execute if score #zs room matches 5 run fill -35 200 -43 -33 200 -43 minecraft:water
execute if score #zs room matches 5 run fill -27 199 -43 -26 199 -43 minecraft:clay
execute if score #zs room matches 5 run fill -27 200 -43 -26 200 -43 minecraft:water
execute if score #zs room matches 5 run fill -24 199 -43 -22 199 -34 minecraft:clay
execute if score #zs room matches 5 run fill -24 200 -43 -22 200 -34 minecraft:water
execute if score #zs room matches 5 run fill -35 199 -42 -34 199 -42 minecraft:clay
execute if score #zs room matches 5 run fill -35 200 -42 -34 200 -42 minecraft:water
execute if score #zs room matches 5 run fill -26 199 -42 -26 199 -42 minecraft:clay
execute if score #zs room matches 5 run fill -26 200 -42 -26 200 -42 minecraft:water
execute if score #zs room matches 5 run fill -26 199 -36 -26 199 -34 minecraft:clay
execute if score #zs room matches 5 run fill -26 200 -36 -26 200 -34 minecraft:water
execute if score #zs room matches 5 run fill -27 199 -35 -27 199 -34 minecraft:clay
execute if score #zs room matches 5 run fill -27 200 -35 -27 200 -34 minecraft:water
execute if score #zs room matches 5 run fill -40 199 -33 -36 199 -32 minecraft:clay
execute if score #zs room matches 5 run fill -40 200 -33 -36 200 -32 minecraft:water
execute if score #zs room matches 5 run fill -33 199 -33 -32 199 -32 minecraft:clay
execute if score #zs room matches 5 run fill -33 200 -33 -32 200 -32 minecraft:water
execute if score #zs room matches 5 run fill -29 199 -33 -28 199 -32 minecraft:clay
execute if score #zs room matches 5 run fill -29 200 -33 -28 200 -32 minecraft:water
execute if score #zs room matches 5 run fill -55 199 -26 -55 199 -23 minecraft:clay
execute if score #zs room matches 5 run fill -55 200 -26 -55 200 -23 minecraft:water
execute if score #zs room matches 5 run fill -54 199 -25 -44 199 -23 minecraft:clay
execute if score #zs room matches 5 run fill -54 200 -25 -44 200 -23 minecraft:water
execute if score #zs room matches 5 run fill -43 199 -24 -43 199 -21 minecraft:clay
execute if score #zs room matches 5 run fill -43 200 -24 -43 200 -21 minecraft:water
execute if score #zs room matches 5 run fill -48 199 -22 -44 199 -21 minecraft:clay
execute if score #zs room matches 5 run fill -48 200 -22 -44 200 -21 minecraft:water
execute if score #zs room matches 5 run fill -49 199 -9 -47 199 -5 minecraft:clay
execute if score #zs room matches 5 run fill -49 200 -9 -47 200 -5 minecraft:water
execute if score #zs room matches 5 run fill -46 199 -8 -45 199 -5 minecraft:clay
execute if score #zs room matches 5 run fill -46 200 -8 -45 200 -5 minecraft:water
execute if score #zs room matches 5 run fill -30 200 -34 -30 200 -33 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -35 200 -33 -34 200 -32 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -31 200 -33 -31 200 -32 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -28 200 -46 -26 200 -46 minecraft:sand
execute if score #zs room matches 5 run fill -36 200 -44 -36 200 -41 minecraft:sand
execute if score #zs room matches 5 run fill -35 200 -41 -35 200 -41 minecraft:sand
execute if score #zs room matches 5 run fill -28 200 -34 -28 200 -34 minecraft:sand
execute if score #zs room matches 5 run fill -56 200 -27 -55 200 -27 minecraft:sand
execute if score #zs room matches 5 run fill -45 200 -26 -45 200 -26 minecraft:sand
execute if score #zs room matches 5 run fill -56 200 -25 -56 200 -22 minecraft:sand
execute if score #zs room matches 5 run fill -42 200 -24 -42 200 -21 minecraft:sand
execute if score #zs room matches 5 run fill -48 200 -20 -45 200 -20 minecraft:sand
execute if score #zs room matches 5 run fill -50 200 -8 -50 200 -7 minecraft:sand
execute if score #zs room matches 5 run fill -44 200 -7 -44 200 -6 minecraft:sand
execute if score #zs room matches 5 run fill -50 200 -5 -50 200 -4 minecraft:sand
execute if score #zs room matches 5 run fill -47 200 -4 -47 200 -4 minecraft:sand
execute if score #zs room matches 5 run fill -44 200 -4 -44 200 -4 minecraft:sand
execute if score #zs room matches 5 run setblock -52 200 -24 minecraft:seagrass
execute if score #zs room matches 5 run setblock -50 200 -23 minecraft:seagrass
execute if score #zs room matches 5 run setblock -49 200 -24 minecraft:seagrass
execute if score #zs room matches 5 run setblock -48 200 -23 minecraft:seagrass
execute if score #zs room matches 5 run setblock -48 200 -22 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -48 200 -8 minecraft:seagrass
execute if score #zs room matches 5 run setblock -47 200 -5 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -46 200 -24 minecraft:seagrass
execute if score #zs room matches 5 run setblock -44 200 -21 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -36 200 -33 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -34 200 -44 minecraft:seagrass
execute if score #zs room matches 5 run setblock -34 200 -43 minecraft:seagrass
execute if score #zs room matches 5 run setblock -33 200 -32 minecraft:seagrass
execute if score #zs room matches 5 run setblock -32 200 -58 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -32 200 -57 minecraft:seagrass
execute if score #zs room matches 5 run setblock -29 200 -32 minecraft:seagrass
execute if score #zs room matches 5 run setblock -28 200 -45 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -27 200 -44 minecraft:seagrass
execute if score #zs room matches 5 run setblock -25 200 -43 minecraft:seagrass
execute if score #zs room matches 5 run setblock -25 200 -36 minecraft:seagrass
execute if score #zs room matches 5 run setblock -24 200 -43 minecraft:seagrass
execute if score #zs room matches 5 run setblock -24 200 -40 minecraft:seagrass
execute if score #zs room matches 5 run setblock -23 200 -43 minecraft:seagrass
execute if score #zs room matches 5 run setblock -23 200 -38 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -23 200 -34 minecraft:seagrass
execute if score #zs room matches 5 run setblock -22 200 -43 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -22 200 -42 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -22 200 -39 minecraft:seagrass
execute if score #zs room matches 6 positioned -57 201 -34 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned -56 201 -20 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 8 positioned -41 201 -35 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -56 201 -2 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned -57 201 -17 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned -59 201 -8 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 9 positioned -34 201 -29 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -45 202 -33 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -55 201 -15 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned -31 203 -39 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned -23 201 -26 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned -55 201 -10 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -32 201 -27 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned -25 204 -30 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -37 201 -46 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned -59 201 -15 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned -36 202 -56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -29 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -23 204 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -34 201 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -59 201 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -33 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -25 201 -56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -54 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -31 202 -42 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -37 201 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -49 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -53 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -40 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -39 201 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -36 202 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -24 204 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -36 202 -56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -58 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -51 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -51 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -37 201 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -22 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -36 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -44 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -30 203 -41 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -42 202 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -46 202 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -23 201 -48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -59 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -26 202 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -38 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -56 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -59 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -48 202 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -23 201 -45 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -28 203 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 run setblock -59 208 -28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -59 208 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -59 208 -25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -59 208 -24 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -58 208 -28 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -58 208 -27 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -58 208 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -58 208 -25 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -58 208 -24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -58 208 -23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -48 207 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -47 207 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -46 207 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -39 209 -57 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -39 209 -56 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -38 209 -57 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -38 209 -55 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -29 209 -37 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -29 209 -36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 positioned -53 201 -6 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 10 positioned -45 202 -16 run function rlk:room/prop/fo_tree_b
return 10
