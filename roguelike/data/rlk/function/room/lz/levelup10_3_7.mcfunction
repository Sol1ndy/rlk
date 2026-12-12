# 구역 건설 (levelup10_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -60 39 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -59 39 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -59 39 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -21 39 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -40 39 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -40 39 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -60 59 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -60 59 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -60 58 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -59 58 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -59 58 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -21 58 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -40 58 208 -22 minecraft:air
execute if score #zs room matches 5 run fill 40 209 -40 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 38 200 -43 42 200 -40 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 46 200 -55 49 200 -52 minecraft:calcite
execute if score #zs room matches 5 run fill 50 200 -23 52 200 -22 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 53 200 -25 54 200 -24 minecraft:gravel
execute if score #zs room matches 5 run fill 23 200 -55 25 200 -54 minecraft:moss_block
execute if score #zs room matches 5 run fill 24 200 -44 26 200 -41 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 33 200 -55 36 200 -54 minecraft:calcite
execute if score #zs room matches 5 run fill 33 200 -43 36 200 -42 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 41 200 -58 44 200 -56 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 32 200 -42 33 200 -41 minecraft:calcite
execute if score #zs room matches 5 run fill 20 209 -59 20 210 -57 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -51 20 210 -47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -47 20 210 -45 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -50 20 210 -47 minecraft:diorite
execute if score #zs room matches 5 run fill 33 210 -60 33 210 -60 minecraft:calcite
execute if score #zs room matches 5 run fill 37 210 -60 37 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 210 -60 29 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 22 201 -60 24 204 -60 minecraft:calcite
execute if score #zs room matches 5 run fill 20 208 -33 20 210 -28 minecraft:calcite
execute if score #zs room matches 5 run fill 20 207 -38 20 208 -38 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 203 -39 20 205 -35 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 20 207 -26 20 208 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 203 -34 20 204 -31 minecraft:moss_block
execute if score #zs room matches 5 run fill 34 209 -21 39 210 -21 minecraft:diorite
execute if score #zs room matches 5 run fill 29 209 -21 31 209 -21 minecraft:calcite
execute if score #zs room matches 5 run fill 27 206 -21 28 208 -21 minecraft:prismarine
execute if score #zs room matches 5 run fill 24 209 -21 29 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 21 209 -21 23 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 -46 59 210 -45 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 -57 59 210 -54 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 -43 59 202 -43 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 59 205 -54 59 207 -50 minecraft:calcite
execute if score #zs room matches 5 run fill 57 201 -60 59 204 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill 56 205 -60 59 207 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill 50 210 -60 55 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 -26 59 210 -26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 206 -28 59 208 -25 minecraft:calcite
execute if score #zs room matches 5 run fill 59 210 -31 59 210 -29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 -27 59 210 -27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 44 209 -21 49 210 -21 minecraft:calcite
execute if score #zs room matches 5 run fill 40 205 -21 45 206 -21 minecraft:calcite
execute if score #zs room matches 5 run fill 42 209 -21 47 210 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 55 209 -21 55 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 44 204 -21 49 206 -21 minecraft:calcite
execute if score #zs room matches 5 run fill 44 201 -21 47 204 -21 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -60 39 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -59 39 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -21 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -40 39 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -60 59 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -60 58 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -59 58 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -40 58 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 21 201 -59 29 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -56 29 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -46 55 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -45 54 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -44 52 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 -43 50 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -43 58 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 -42 49 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -42 51 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -41 48 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -41 58 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -37 45 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -36 58 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -35 41 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -34 34 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -34 42 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 56 201 -34 57 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -33 55 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -31 33 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -31 43 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -27 31 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -26 32 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -25 27 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -25 31 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -25 33 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -24 26 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -24 34 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -23 25 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -26 36 201 -26 minecraft:calcite
execute if score #zs room matches 6 run fill 36 202 -26 36 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -26 38 201 -26 minecraft:calcite
execute if score #zs room matches 6 run fill 38 202 -26 38 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -37 46 201 -37 minecraft:diorite
execute if score #zs room matches 6 run fill 46 202 -37 46 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -35 46 201 -35 minecraft:diorite
execute if score #zs room matches 6 run fill 46 202 -35 46 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -45 55 201 -34 minecraft:dirt
execute if score #zs room matches 6 run fill 55 202 -45 55 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -44 54 201 -34 minecraft:dirt
execute if score #zs room matches 6 run fill 53 202 -44 54 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 56 201 -43 57 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill 56 202 -43 57 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -42 52 201 -38 minecraft:dirt
execute if score #zs room matches 6 run fill 52 202 -42 52 202 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -42 58 201 -42 minecraft:dirt
execute if score #zs room matches 6 run fill 58 202 -42 58 202 -42 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -41 51 201 -38 minecraft:dirt
execute if score #zs room matches 6 run fill 51 202 -41 51 202 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 -39 50 201 -38 minecraft:dirt
execute if score #zs room matches 6 run fill 50 202 -39 50 202 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -39 58 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill 58 202 -39 58 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -36 46 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill 46 202 -36 46 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 -26 37 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill 37 202 -26 37 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -25 30 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 -25 30 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -24 27 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -24 27 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -24 31 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 -24 31 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -23 26 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill 26 202 -23 26 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -23 32 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 -23 32 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -37 52 202 -37 minecraft:calcite
execute if score #zs room matches 6 run fill 48 203 -37 52 203 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -36 50 202 -35 minecraft:calcite
execute if score #zs room matches 6 run fill 48 203 -36 50 203 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -34 47 202 -33 minecraft:calcite
execute if score #zs room matches 6 run fill 47 203 -34 47 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -32 52 202 -32 minecraft:calcite
execute if score #zs room matches 6 run fill 48 203 -32 52 203 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -25 39 202 -23 minecraft:calcite
execute if score #zs room matches 6 run fill 36 203 -25 39 203 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -22 38 202 -22 minecraft:calcite
execute if score #zs room matches 6 run fill 35 203 -22 38 203 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -37 47 202 -35 minecraft:diorite
execute if score #zs room matches 6 run fill 47 203 -37 47 203 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -36 52 202 -33 minecraft:diorite
execute if score #zs room matches 6 run fill 51 203 -36 52 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -34 50 202 -33 minecraft:diorite
execute if score #zs room matches 6 run fill 48 203 -34 50 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -32 47 202 -32 minecraft:diorite
execute if score #zs room matches 6 run fill 47 203 -32 47 203 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -25 35 202 -23 minecraft:diorite
execute if score #zs room matches 6 run fill 35 203 -25 35 203 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 -22 39 202 -22 minecraft:diorite
execute if score #zs room matches 6 run fill 39 203 -22 39 203 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -38 34 206 -37 minecraft:calcite
execute if score #zs room matches 6 run fill 33 207 -38 34 207 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -37 32 206 -36 minecraft:calcite
execute if score #zs room matches 6 run fill 32 207 -37 32 207 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -36 33 206 -36 minecraft:calcite
execute if score #zs room matches 6 run fill 33 207 -36 33 207 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -32 31 206 -31 minecraft:calcite
execute if score #zs room matches 6 run fill 30 207 -32 31 207 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -30 56 206 -29 minecraft:calcite
execute if score #zs room matches 6 run fill 55 207 -30 56 207 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -29 54 206 -29 minecraft:calcite
execute if score #zs room matches 6 run fill 54 207 -29 54 207 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -28 55 206 -28 minecraft:diorite
execute if score #zs room matches 6 run fill 54 207 -28 55 207 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 56 201 -48 58 207 -47 minecraft:calcite
execute if score #zs room matches 6 run fill 56 208 -48 58 208 -47 minecraft:podzol
execute if score #zs room matches 6 run fill 56 201 -46 56 207 -45 minecraft:calcite
execute if score #zs room matches 6 run fill 56 208 -46 56 208 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 57 201 -46 58 207 -44 minecraft:diorite
execute if score #zs room matches 6 run fill 57 208 -46 58 208 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 56 201 -44 56 207 -44 minecraft:diorite
execute if score #zs room matches 6 run fill 56 208 -44 56 208 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -40 22 207 -38 minecraft:diorite
execute if score #zs room matches 6 run fill 21 208 -40 22 208 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 31 186 -60 40 199 -53 minecraft:stone
execute if score #zs room matches 7 run fill 26 186 -52 33 199 -44 minecraft:stone
execute if score #zs room matches 8 run fill 32 186 -59 39 186 -54 minecraft:clay
execute if score #zs room matches 8 run fill 32 187 -59 39 188 -54 minecraft:water
execute if score #zs room matches 9 run fill 32 189 -59 39 201 -54 minecraft:air
execute if score #zs room matches 9 run fill 27 186 -51 32 186 -45 minecraft:clay
execute if score #zs room matches 9 run fill 27 187 -51 32 188 -45 minecraft:water
execute if score #zs room matches 9 run fill 27 189 -51 32 201 -45 minecraft:air
execute if score #zs room matches 10 run fill 54 199 -59 56 199 -56 minecraft:clay
execute if score #zs room matches 10 run fill 54 200 -59 56 200 -56 minecraft:water
execute if score #zs room matches 10 run fill 53 199 -55 55 199 -50 minecraft:clay
execute if score #zs room matches 10 run fill 53 200 -55 55 200 -50 minecraft:water
execute if score #zs room matches 10 run fill 36 199 -51 39 199 -45 minecraft:clay
execute if score #zs room matches 10 run fill 36 200 -51 39 200 -45 minecraft:water
execute if score #zs room matches 10 run fill 43 199 -45 50 199 -45 minecraft:clay
execute if score #zs room matches 10 run fill 43 200 -45 50 200 -45 minecraft:water
execute if score #zs room matches 10 run fill 45 199 -44 50 199 -44 minecraft:clay
execute if score #zs room matches 10 run fill 45 200 -44 50 200 -44 minecraft:water
execute if score #zs room matches 10 run fill 45 199 -43 49 199 -43 minecraft:clay
execute if score #zs room matches 10 run fill 45 200 -43 49 200 -43 minecraft:water
execute if score #zs room matches 10 run fill 45 199 -42 48 199 -42 minecraft:clay
execute if score #zs room matches 10 run fill 45 200 -42 48 200 -42 minecraft:water
execute if score #zs room matches 10 run fill 45 199 -41 47 199 -41 minecraft:clay
execute if score #zs room matches 10 run fill 45 200 -41 47 200 -41 minecraft:water
execute if score #zs room matches 10 run fill 45 199 -34 46 199 -32 minecraft:clay
execute if score #zs room matches 10 run fill 45 200 -34 46 200 -32 minecraft:water
execute if score #zs room matches 10 run fill 25 199 -30 28 199 -28 minecraft:clay
execute if score #zs room matches 10 run fill 25 200 -30 28 200 -28 minecraft:water
execute if score #zs room matches 10 run fill 24 199 -29 24 199 -26 minecraft:clay
execute if score #zs room matches 10 run fill 24 200 -29 24 200 -26 minecraft:water
execute if score #zs room matches 10 run fill 45 199 -29 46 199 -28 minecraft:clay
execute if score #zs room matches 10 run fill 45 200 -29 46 200 -28 minecraft:water
execute if score #zs room matches 10 run fill 21 199 -27 23 199 -26 minecraft:clay
execute if score #zs room matches 10 run fill 21 200 -27 23 200 -26 minecraft:water
execute if score #zs room matches 10 run fill 25 199 -27 27 199 -26 minecraft:clay
execute if score #zs room matches 10 run fill 25 200 -27 27 200 -26 minecraft:water
execute if score #zs room matches 10 run fill 44 199 -27 45 199 -27 minecraft:clay
execute if score #zs room matches 10 run fill 44 200 -27 45 200 -27 minecraft:water
execute if score #zs room matches 10 run fill 46 200 -31 47 200 -31 minecraft:spruce_planks
execute if score #zs room matches 10 run fill 45 200 -30 46 200 -30 minecraft:spruce_planks
execute if score #zs room matches 10 run fill 35 200 -51 35 200 -44 minecraft:sand
execute if score #zs room matches 10 run fill 40 200 -51 40 200 -45 minecraft:sand
execute if score #zs room matches 10 run fill 42 200 -46 51 200 -46 minecraft:sand
execute if score #zs room matches 10 run fill 42 200 -45 42 200 -45 minecraft:sand
execute if score #zs room matches 10 run fill 51 200 -45 51 200 -45 minecraft:sand
execute if score #zs room matches 10 run fill 45 200 -40 47 200 -40 minecraft:sand
execute if score #zs room matches 10 run fill 24 200 -31 24 200 -30 minecraft:sand
execute if score #zs room matches 10 run fill 26 200 -31 26 200 -31 minecraft:sand
execute if score #zs room matches 10 run fill 29 200 -29 29 200 -29 minecraft:sand
execute if score #zs room matches 10 run fill 23 200 -28 23 200 -28 minecraft:sand
execute if score #zs room matches 10 run fill 23 200 -25 24 200 -25 minecraft:sand
execute if score #zs room matches 10 run setblock 22 200 -27 minecraft:seagrass
execute if score #zs room matches 10 run setblock 23 200 -27 minecraft:seagrass
execute if score #zs room matches 10 run setblock 25 200 -27 minecraft:seagrass
execute if score #zs room matches 10 run setblock 26 200 -30 minecraft:seagrass
execute if score #zs room matches 10 run setblock 37 200 -50 minecraft:seagrass
execute if score #zs room matches 10 run setblock 45 200 -44 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 10 run setblock 45 200 -34 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 10 run setblock 45 200 -27 minecraft:seagrass
execute if score #zs room matches 10 run setblock 46 200 -43 minecraft:seagrass
execute if score #zs room matches 10 run setblock 46 200 -42 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 10 run setblock 46 200 -41 minecraft:seagrass
execute if score #zs room matches 10 run setblock 50 200 -45 minecraft:seagrass
execute if score #zs room matches 10 run setblock 53 200 -54 minecraft:seagrass
execute if score #zs room matches 10 run setblock 54 200 -52 minecraft:seagrass
execute if score #zs room matches 10 run setblock 55 200 -58 minecraft:seagrass
execute if score #zs room matches 10 run setblock 55 200 -54 minecraft:seagrass
execute if score #zs room matches 10 positioned 54 203 -37 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 46 201 -56 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 27 202 -57 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 31 201 -41 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 10 positioned 42 201 -52 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 46 201 -49 run function rlk:room/prop/fo_rock
execute if score #zs room matches 10 positioned 42 201 -26 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 10 positioned 27 202 -54 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned 40 201 -55 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 33 201 -26 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 49 204 -35 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 10 positioned 41 202 -34 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned 24 201 -34 run function rlk:room/prop/fo_rock
execute if score #zs room matches 10 positioned 26 201 -44 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 33 201 -49 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 48 202 -38 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 48 201 -50 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 51 203 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 33 201 -55 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 53 203 -42 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 52 204 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 42 201 -48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 34 201 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 55 202 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 32 201 -53 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 29 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 46 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 41 201 -55 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 38 201 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 41 201 -42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 37 201 -58 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 21 201 -55 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 43 201 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 29 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 29 201 -45 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 25 202 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 40 201 -57 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 39 201 -54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 33 201 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 34 201 -54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 42 201 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 55 203 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 30 201 -35 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 24 201 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 39 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 42 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 56 201 -26 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 29 201 -49 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 42 201 -50 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 47 204 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 39 201 -42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 run setblock 21 209 -40 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 21 209 -39 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 21 209 -38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 22 209 -39 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 22 209 -38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 30 208 -31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 31 208 -31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 32 208 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 32 208 -36 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 33 208 -38 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 54 208 -28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 55 208 -30 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 55 208 -29 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 55 208 -28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 56 209 -48 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 56 209 -47 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 56 209 -45 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 56 209 -44 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 56 208 -30 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 56 208 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 57 209 -48 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 57 209 -47 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 57 209 -45 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 58 209 -48 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 58 209 -47 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 58 209 -46 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 58 209 -45 minecraft:short_grass keep
execute if score #zs room matches 11 positioned 47 201 -53 run function rlk:room/prop/fo_tree
return 11
