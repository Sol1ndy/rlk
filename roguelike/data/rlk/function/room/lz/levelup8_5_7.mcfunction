# 구역 건설 (levelup8_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -40 -41 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -40 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -41 200 -39 -37 200 -36 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -33 200 -47 -32 200 -45 minecraft:moss_block
execute if score #zs room matches 5 run fill -46 200 -24 -45 200 -23 minecraft:gravel
execute if score #zs room matches 5 run fill -44 200 -41 -43 200 -40 minecraft:gravel
execute if score #zs room matches 5 run fill -32 200 -44 -28 200 -42 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -36 200 -49 -34 200 -47 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -41 200 -51 -39 200 -50 minecraft:gravel
execute if score #zs room matches 5 run fill -37 200 -58 -35 200 -57 minecraft:calcite
execute if score #zs room matches 5 run fill -32 200 -47 -28 200 -44 minecraft:calcite
execute if score #zs room matches 5 run fill -40 200 -42 -37 200 -39 minecraft:gravel
execute if score #zs room matches 5 run fill -48 200 -32 -45 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -54 200 -52 -52 200 -51 minecraft:calcite
execute if score #zs room matches 5 run fill -26 200 -57 -22 200 -56 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 210 -57 -60 210 -54 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -57 -60 210 -56 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -44 -60 210 -43 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -59 209 -60 -59 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -49 207 -60 -47 210 -60 minecraft:prismarine
execute if score #zs room matches 5 run fill -58 210 -60 -58 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -57 209 -60 -53 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 201 -34 -60 202 -34 minecraft:diorite
execute if score #zs room matches 5 run fill -60 209 -35 -60 210 -30 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -34 -60 210 -31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 -26 -60 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 -23 -60 209 -22 minecraft:diorite
execute if score #zs room matches 5 run fill -60 209 -38 -60 210 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -42 205 -21 -42 206 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -53 209 -21 -53 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -42 210 -21 -41 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 204 -51 -21 207 -50 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 210 -53 -21 210 -50 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 -49 -21 210 -48 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 209 -59 -21 210 -59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -37 210 -60 -36 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -36 207 -60 -36 208 -60 minecraft:prismarine
execute if score #zs room matches 5 run fill -40 207 -60 -40 207 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -25 210 -60 -22 210 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -39 209 -60 -34 210 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -31 210 -60 -31 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 202 -27 -21 202 -23 minecraft:diorite
execute if score #zs room matches 5 run fill -21 204 -29 -21 205 -29 minecraft:prismarine
execute if score #zs room matches 5 run fill -21 209 -34 -21 210 -29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -36 210 -21 -35 210 -21 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -38 207 -21 -35 208 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -34 210 -21 -29 210 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -35 210 -21 -30 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -39 206 -21 -38 206 -21 minecraft:prismarine
execute if score #zs room matches 5 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -59 -41 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -51 201 -59 -51 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -59 -46 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -58 -45 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -56 -46 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -55 -27 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -55 -23 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -54 -47 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -54 -28 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -54 -22 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -53 -48 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -53 -25 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -52 -49 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -46 -55 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -45 -58 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -45 -53 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -45 -48 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -44 -51 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -44 -45 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -43 -52 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -43 -49 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -43 -45 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -41 -31 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -40 -35 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -38 -53 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -37 -51 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -36 -32 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -35 -46 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -35 -42 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -35 -36 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -34 -49 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -33 -36 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -32 -37 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -32 -32 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -31 -55 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -31 -38 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -31 -34 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -30 -53 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -30 -33 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -29 -55 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -29 -52 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -28 -53 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -27 -54 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -27 -51 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -26 -57 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -24 -31 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -23 -32 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -22 -34 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -59 -50 201 -58 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -59 -50 202 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -59 -47 201 -59 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -59 -47 202 -59 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -58 -47 201 -55 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 -58 -47 202 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -57 -46 201 -57 minecraft:dirt
execute if score #zs room matches 5 run fill -46 202 -57 -46 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -55 -50 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -55 -50 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -55 -48 201 -54 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -55 -48 202 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -54 -49 201 -54 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 -54 -49 202 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -43 -46 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -43 -46 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -42 -49 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -42 -49 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -40 -51 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 -40 -51 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -32 -33 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -32 -33 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -31 -33 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 -31 -33 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -29 -56 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 -29 -56 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -28 -54 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 -28 -54 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -27 -57 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 -27 -57 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -26 -58 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 -26 -58 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -25 -59 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 -25 -59 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -24 -32 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 -24 -32 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -59 -49 202 -58 minecraft:dirt
execute if score #zs room matches 5 run fill -49 203 -59 -49 203 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -58 -48 202 -56 minecraft:dirt
execute if score #zs room matches 5 run fill -48 203 -58 -48 203 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -55 -49 202 -55 minecraft:dirt
execute if score #zs room matches 5 run fill -49 203 -55 -49 203 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -47 -51 205 -47 minecraft:calcite
execute if score #zs room matches 5 run fill -52 206 -47 -51 206 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -46 -52 205 -46 minecraft:calcite
execute if score #zs room matches 5 run fill -52 206 -46 -52 206 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -33 -52 205 -32 minecraft:calcite
execute if score #zs room matches 5 run fill -53 206 -33 -52 206 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -46 -51 205 -46 minecraft:diorite
execute if score #zs room matches 5 run fill -51 206 -46 -51 206 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -57 -49 207 -56 minecraft:calcite
execute if score #zs room matches 5 run fill -50 208 -57 -49 208 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -55 -25 207 -54 minecraft:calcite
execute if score #zs room matches 5 run fill -26 208 -55 -25 208 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -29 -59 207 -26 minecraft:calcite
execute if score #zs room matches 5 run fill -59 208 -29 -59 208 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -52 -31 207 -51 minecraft:diorite
execute if score #zs room matches 5 run fill -32 208 -52 -31 208 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -60 186 -60 -53 199 -51 minecraft:stone
execute if score #zs room matches 5 run fill -47 186 -33 -42 199 -27 minecraft:stone
execute if score #zs room matches 5 run fill -59 186 -59 -54 186 -52 minecraft:clay
execute if score #zs room matches 5 run fill -59 187 -59 -54 188 -52 minecraft:water
execute if score #zs room matches 5 run fill -59 189 -59 -54 201 -52 minecraft:air
execute if score #zs room matches 5 run fill -46 186 -32 -43 186 -28 minecraft:clay
execute if score #zs room matches 5 run fill -46 187 -32 -43 188 -28 minecraft:water
execute if score #zs room matches 5 run fill -46 189 -32 -43 201 -28 minecraft:air
execute if score #zs room matches 5 run fill -38 199 -59 -37 199 -45 minecraft:clay
execute if score #zs room matches 5 run fill -38 200 -59 -37 200 -45 minecraft:water
execute if score #zs room matches 5 run fill -43 199 -57 -41 199 -45 minecraft:clay
execute if score #zs room matches 5 run fill -43 200 -57 -41 200 -45 minecraft:water
execute if score #zs room matches 5 run fill -44 199 -56 -44 199 -45 minecraft:clay
execute if score #zs room matches 5 run fill -44 200 -56 -44 200 -45 minecraft:water
execute if score #zs room matches 5 run fill -45 199 -47 -45 199 -45 minecraft:clay
execute if score #zs room matches 5 run fill -45 200 -47 -45 200 -45 minecraft:water
execute if score #zs room matches 5 run fill -32 199 -44 -28 199 -43 minecraft:clay
execute if score #zs room matches 5 run fill -32 200 -44 -28 200 -43 minecraft:water
execute if score #zs room matches 5 run fill -33 199 -43 -33 199 -42 minecraft:clay
execute if score #zs room matches 5 run fill -33 200 -43 -33 200 -42 minecraft:water
execute if score #zs room matches 5 run fill -32 199 -42 -29 199 -42 minecraft:clay
execute if score #zs room matches 5 run fill -32 200 -42 -29 200 -42 minecraft:water
execute if score #zs room matches 5 run fill -30 199 -41 -29 199 -41 minecraft:clay
execute if score #zs room matches 5 run fill -30 200 -41 -29 200 -41 minecraft:water
execute if score #zs room matches 5 run fill -59 199 -37 -56 199 -32 minecraft:clay
execute if score #zs room matches 5 run fill -59 200 -37 -56 200 -32 minecraft:water
execute if score #zs room matches 5 run fill -40 199 -35 -37 199 -33 minecraft:clay
execute if score #zs room matches 5 run fill -40 200 -35 -37 200 -33 minecraft:water
execute if score #zs room matches 5 run fill -40 199 -32 -38 199 -32 minecraft:clay
execute if score #zs room matches 5 run fill -40 200 -32 -38 200 -32 minecraft:water
execute if score #zs room matches 5 run fill -40 199 -31 -39 199 -30 minecraft:clay
execute if score #zs room matches 5 run fill -40 200 -31 -39 200 -30 minecraft:water
execute if score #zs room matches 5 run fill -51 199 -29 -49 199 -28 minecraft:clay
execute if score #zs room matches 5 run fill -51 200 -29 -49 200 -28 minecraft:water
execute if score #zs room matches 5 run fill -50 199 -27 -49 199 -27 minecraft:clay
execute if score #zs room matches 5 run fill -50 200 -27 -49 200 -27 minecraft:water
execute if score #zs room matches 5 run fill -36 199 -26 -34 199 -25 minecraft:clay
execute if score #zs room matches 5 run fill -36 200 -26 -34 200 -25 minecraft:water
execute if score #zs room matches 5 run fill -40 199 -25 -37 199 -24 minecraft:clay
execute if score #zs room matches 5 run fill -40 200 -25 -37 200 -24 minecraft:water
execute if score #zs room matches 5 run fill -44 200 -58 -40 200 -58 minecraft:sand
execute if score #zs room matches 5 run fill -44 200 -57 -44 200 -57 minecraft:sand
execute if score #zs room matches 5 run fill -40 200 -57 -40 200 -45 minecraft:sand
execute if score #zs room matches 5 run fill -45 200 -55 -45 200 -48 minecraft:sand
execute if score #zs room matches 5 run fill -33 200 -45 -27 200 -45 minecraft:sand
execute if score #zs room matches 5 run fill -34 200 -44 -33 200 -44 minecraft:sand
execute if score #zs room matches 5 run fill -27 200 -44 -27 200 -44 minecraft:sand
execute if score #zs room matches 5 run fill -34 200 -43 -34 200 -42 minecraft:sand
execute if score #zs room matches 5 run fill -30 200 -40 -30 200 -40 minecraft:sand
execute if score #zs room matches 5 run fill -59 200 -38 -58 200 -38 minecraft:sand
execute if score #zs room matches 5 run fill -55 200 -37 -55 200 -32 minecraft:sand
execute if score #zs room matches 5 run fill -41 200 -35 -41 200 -35 minecraft:sand
execute if score #zs room matches 5 run fill -36 200 -34 -36 200 -34 minecraft:sand
execute if score #zs room matches 5 run fill -51 200 -30 -49 200 -30 minecraft:sand
execute if score #zs room matches 5 run fill -38 200 -30 -38 200 -29 minecraft:sand
execute if score #zs room matches 5 run fill -40 200 -29 -39 200 -29 minecraft:sand
execute if score #zs room matches 5 run setblock -57 200 -33 minecraft:seagrass
execute if score #zs room matches 5 run setblock -56 200 -37 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -56 200 -36 minecraft:seagrass
execute if score #zs room matches 5 run setblock -56 200 -32 minecraft:seagrass
execute if score #zs room matches 5 run setblock -50 200 -27 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -45 200 -46 minecraft:seagrass
execute if score #zs room matches 5 run setblock -44 200 -47 minecraft:seagrass
execute if score #zs room matches 5 run setblock -43 200 -57 minecraft:seagrass
execute if score #zs room matches 5 run setblock -43 200 -45 minecraft:seagrass
execute if score #zs room matches 5 run setblock -42 200 -50 minecraft:seagrass
execute if score #zs room matches 5 run setblock -41 200 -52 minecraft:seagrass
execute if score #zs room matches 5 run setblock -38 200 -54 minecraft:seagrass
execute if score #zs room matches 5 run setblock -38 200 -33 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -37 200 -58 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -37 200 -47 minecraft:seagrass
execute if score #zs room matches 5 run setblock -36 200 -26 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock -35 200 -25 minecraft:seagrass
execute if score #zs room matches 5 run setblock -32 200 -42 minecraft:seagrass
execute if score #zs room matches 5 run setblock -31 200 -44 minecraft:seagrass
execute if score #zs room matches 5 run setblock -30 200 -42 minecraft:seagrass
execute if score #zs room matches 5 run setblock -28 200 -44 minecraft:seagrass
execute if score #zs room matches 6 positioned -49 203 -41 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 7 positioned -45 202 -38 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 8 positioned -34 201 -56 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned -27 201 -47 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -47 202 -53 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -24 201 -48 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -29 201 -24 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -53 201 -50 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned -32 202 -39 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -31 201 -57 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned -55 202 -42 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -54 202 -39 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -31 201 -35 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned -30 201 -28 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned -53 202 -37 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned -56 201 -51 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -47 201 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -32 202 -35 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -53 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -46 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -58 203 -29 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -24 201 -57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -41 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -35 202 -34 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -49 204 -55 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -46 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -53 202 -37 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -31 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -26 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -47 202 -44 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -48 204 -58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -26 201 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -50 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -26 201 -33 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -27 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -53 202 -36 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -45 202 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -50 202 -45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -45 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -34 202 -34 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -48 201 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -59 201 -58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -32 202 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -46 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -41 201 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -51 202 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -57 201 -55 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -47 201 -52 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -45 201 -32 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 run setblock -59 209 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -59 209 -28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -59 209 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -53 207 -32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -52 207 -47 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -52 207 -46 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -52 207 -33 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -52 207 -32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -51 207 -47 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -50 209 -57 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -50 209 -56 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -49 209 -57 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -32 209 -52 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -31 209 -52 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -31 209 -51 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -25 209 -55 minecraft:short_grass keep
return 10
