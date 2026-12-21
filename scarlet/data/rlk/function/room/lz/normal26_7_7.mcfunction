# 구역 건설 (normal26_7, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -40 39 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -39 39 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -39 39 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -60 59 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 40 201 -60 40 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 59 201 -60 59 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill 41 201 -60 58 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill 41 201 -59 58 208 -41 minecraft:air
execute if score #zs room matches 4 run fill 41 209 -59 58 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 -21 58 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 -40 58 208 -22 minecraft:air
execute if score #zs room matches 5 run fill 40 209 -40 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 43 200 -46 44 200 -43 minecraft:moss_block
execute if score #zs room matches 5 run fill 45 200 -52 47 200 -49 minecraft:gravel
execute if score #zs room matches 5 run fill 53 200 -32 57 200 -31 minecraft:gravel
execute if score #zs room matches 5 run fill 32 200 -20 33 200 -19 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 25 200 -25 28 200 -22 minecraft:calcite
execute if score #zs room matches 5 run fill 23 200 -35 26 200 -33 minecraft:gravel
execute if score #zs room matches 5 run fill 43 200 -39 44 200 -38 minecraft:calcite
execute if score #zs room matches 5 run fill 20 204 -31 20 204 -27 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 205 -26 20 205 -22 minecraft:calcite
execute if score #zs room matches 5 run fill 20 210 -36 20 210 -35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -25 20 210 -23 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 203 -28 20 206 -28 minecraft:moss_block
execute if score #zs room matches 5 run fill 28 206 -40 33 206 -40 minecraft:prismarine
execute if score #zs room matches 5 run fill 31 209 -40 32 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 29 201 -40 31 201 -40 minecraft:prismarine
execute if score #zs room matches 5 run fill 20 209 -8 20 210 -3 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -5 20 210 -4 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 39 201 -10 39 203 -10 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 202 -12 39 204 -10 minecraft:prismarine
execute if score #zs room matches 5 run fill 35 209 -1 36 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 28 202 -1 32 204 -1 minecraft:prismarine
execute if score #zs room matches 5 run fill 22 201 -1 23 201 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 30 209 -1 31 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 23 210 -1 23 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 36 209 -1 39 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 40 205 -47 40 206 -46 minecraft:moss_block
execute if score #zs room matches 5 run fill 40 204 -46 40 204 -42 minecraft:diorite
execute if score #zs room matches 5 run fill 40 207 -46 40 208 -46 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 59 202 -51 59 203 -46 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 209 -52 59 210 -49 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 -51 59 210 -47 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 -51 59 204 -48 minecraft:calcite
execute if score #zs room matches 5 run fill 55 209 -60 59 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 45 209 -60 50 210 -60 minecraft:prismarine
execute if score #zs room matches 6 run fill 56 208 -60 56 210 -60 minecraft:diorite
execute if score #zs room matches 6 run fill 53 202 -60 57 202 -60 minecraft:diorite
execute if score #zs room matches 6 run fill 59 210 -28 59 210 -23 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 6 run fill 59 209 -34 59 210 -33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 59 209 -27 59 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 59 209 -23 59 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 59 206 -26 59 208 -24 minecraft:calcite
execute if score #zs room matches 6 run fill 47 209 -21 49 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 6 run fill 42 201 -21 46 201 -21 minecraft:calcite
execute if score #zs room matches 6 run fill 43 203 -21 45 204 -21 minecraft:prismarine
execute if score #zs room matches 6 run fill 48 210 -21 52 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 6 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 -40 39 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 -39 39 210 -21 minecraft:air
execute if score #zs room matches 6 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 6 run fill 40 210 -60 40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 59 210 -60 59 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 41 210 -60 58 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 41 210 -59 58 210 -41 minecraft:air
execute if score #zs room matches 6 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -40 58 210 -22 minecraft:air
execute if score #zs room matches 6 run fill 52 201 -46 53 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -45 51 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -45 55 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 -44 50 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -44 56 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 -43 49 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 56 201 -43 57 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -40 41 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -40 51 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -40 56 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -39 34 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -39 42 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -39 55 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -38 33 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 -38 39 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -38 54 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -37 32 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -35 31 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -35 34 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -34 37 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -33 38 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -33 47 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -32 48 201 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 -31 49 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -30 46 201 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 -30 50 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -27 51 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -24 40 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -24 48 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 -23 41 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -23 47 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -22 46 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -12 22 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -12 36 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -11 24 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -11 35 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -10 24 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -10 34 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -9 25 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -7 35 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -6 24 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -6 38 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -5 23 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -4 22 201 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -44 54 201 -40 minecraft:dirt
execute if score #zs room matches 6 run fill 52 202 -44 54 202 -40 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -43 51 201 -41 minecraft:dirt
execute if score #zs room matches 6 run fill 51 202 -43 51 202 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -43 55 201 -41 minecraft:dirt
execute if score #zs room matches 6 run fill 55 202 -43 55 202 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -39 39 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 -39 39 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -38 38 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 -38 38 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -37 33 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -37 33 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -35 38 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 -35 38 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -34 38 201 -34 minecraft:dirt
execute if score #zs room matches 6 run fill 38 202 -34 38 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -30 47 201 -24 minecraft:dirt
execute if score #zs room matches 6 run fill 47 202 -30 47 202 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -29 46 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill 40 202 -29 46 202 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -29 48 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill 48 202 -29 48 202 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 -24 46 201 -24 minecraft:dirt
execute if score #zs room matches 6 run fill 41 202 -24 46 202 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -23 46 201 -23 minecraft:dirt
execute if score #zs room matches 6 run fill 42 202 -23 46 202 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -11 22 201 -11 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 -11 22 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -11 36 201 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 -11 36 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -10 23 201 -10 minecraft:dirt
execute if score #zs room matches 6 run fill 23 202 -10 23 202 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -10 35 201 -8 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 -10 35 202 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 -10 38 201 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 37 202 -10 38 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -9 24 201 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 24 202 -9 24 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -6 23 201 -6 minecraft:dirt
execute if score #zs room matches 6 run fill 23 202 -6 23 202 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -5 22 201 -5 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 -5 22 202 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -10 22 202 -6 minecraft:dirt
execute if score #zs room matches 6 run fill 21 203 -10 22 203 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -9 23 202 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 23 203 -9 23 203 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -23 56 205 -23 minecraft:calcite
execute if score #zs room matches 6 run fill 52 206 -23 56 206 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -22 56 205 -22 minecraft:calcite
execute if score #zs room matches 6 run fill 54 206 -22 56 206 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -22 53 205 -22 minecraft:diorite
execute if score #zs room matches 6 run fill 52 206 -22 53 206 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 -48 50 206 -48 minecraft:calcite
execute if score #zs room matches 6 run fill 49 207 -48 50 207 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -37 31 206 -36 minecraft:calcite
execute if score #zs room matches 7 run fill 30 207 -37 31 207 -36 minecraft:podzol
execute if score #zs room matches 7 run fill 49 201 -49 50 206 -49 minecraft:diorite
execute if score #zs room matches 7 run fill 49 207 -49 50 207 -49 minecraft:podzol
execute if score #zs room matches 7 run fill 28 201 -9 29 206 -8 minecraft:diorite
execute if score #zs room matches 7 run fill 28 207 -9 29 207 -8 minecraft:podzol
execute if score #zs room matches 7 run fill 54 201 -48 54 207 -46 minecraft:calcite
execute if score #zs room matches 7 run fill 54 208 -48 54 208 -46 minecraft:podzol
execute if score #zs room matches 7 run fill 53 201 -47 53 207 -47 minecraft:calcite
execute if score #zs room matches 7 run fill 53 208 -47 53 208 -47 minecraft:podzol
execute if score #zs room matches 7 run fill 55 201 -47 55 207 -47 minecraft:calcite
execute if score #zs room matches 7 run fill 55 208 -47 55 208 -47 minecraft:podzol
execute if score #zs room matches 7 run fill 37 201 -14 38 207 -13 minecraft:calcite
execute if score #zs room matches 7 run fill 37 208 -14 38 208 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 37 201 -12 38 207 -11 minecraft:diorite
execute if score #zs room matches 7 run fill 37 208 -12 38 208 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 44 199 -44 48 199 -41 minecraft:clay
execute if score #zs room matches 7 run fill 44 200 -44 48 200 -41 minecraft:water
execute if score #zs room matches 7 run fill 43 199 -43 43 199 -41 minecraft:clay
execute if score #zs room matches 7 run fill 43 200 -43 43 200 -41 minecraft:water
execute if score #zs room matches 7 run fill 42 199 -38 44 199 -36 minecraft:clay
execute if score #zs room matches 7 run fill 42 200 -38 44 200 -36 minecraft:water
execute if score #zs room matches 7 run fill 44 199 -33 46 199 -33 minecraft:clay
execute if score #zs room matches 7 run fill 44 200 -33 46 200 -33 minecraft:water
execute if score #zs room matches 7 run fill 43 199 -32 45 199 -31 minecraft:clay
execute if score #zs room matches 7 run fill 43 200 -32 45 200 -31 minecraft:water
execute if score #zs room matches 7 run fill 21 199 -24 25 199 -23 minecraft:clay
execute if score #zs room matches 7 run fill 21 200 -24 25 200 -23 minecraft:water
execute if score #zs room matches 7 run fill 21 199 -22 24 199 -22 minecraft:clay
execute if score #zs room matches 7 run fill 21 200 -22 24 200 -22 minecraft:water
execute if score #zs room matches 7 run fill 29 199 -20 30 199 -20 minecraft:clay
execute if score #zs room matches 7 run fill 29 200 -20 30 200 -20 minecraft:water
execute if score #zs room matches 7 run fill 28 199 -19 29 199 -18 minecraft:clay
execute if score #zs room matches 7 run fill 28 200 -19 29 200 -18 minecraft:water
execute if score #zs room matches 7 run fill 23 199 -18 25 199 -12 minecraft:clay
execute if score #zs room matches 7 run fill 23 200 -18 25 200 -12 minecraft:water
execute if score #zs room matches 7 run fill 21 199 -17 22 199 -13 minecraft:clay
execute if score #zs room matches 7 run fill 21 200 -17 22 200 -13 minecraft:water
execute if score #zs room matches 7 run fill 26 199 -15 27 199 -13 minecraft:clay
execute if score #zs room matches 7 run fill 26 200 -15 27 200 -13 minecraft:water
execute if score #zs room matches 7 run fill 25 199 -11 25 199 -10 minecraft:clay
execute if score #zs room matches 7 run fill 25 200 -11 25 200 -10 minecraft:water
execute if score #zs room matches 7 run fill 26 199 -10 26 199 -10 minecraft:clay
execute if score #zs room matches 7 run fill 26 200 -10 26 200 -10 minecraft:water
execute if score #zs room matches 7 run fill 42 200 -35 44 200 -35 minecraft:spruce_planks
execute if score #zs room matches 7 run fill 43 200 -34 45 200 -34 minecraft:spruce_planks
execute if score #zs room matches 7 run fill 27 200 -17 28 200 -17 minecraft:spruce_planks
execute if score #zs room matches 7 run fill 26 200 -16 27 200 -16 minecraft:spruce_planks
execute if score #zs room matches 7 run fill 26 200 -12 27 200 -11 minecraft:spruce_planks
execute if score #zs room matches 7 run fill 43 200 -45 49 200 -45 minecraft:sand
execute if score #zs room matches 7 run fill 42 200 -44 43 200 -44 minecraft:sand
execute if score #zs room matches 7 run fill 49 200 -44 49 200 -44 minecraft:sand
execute if score #zs room matches 7 run fill 42 200 -43 42 200 -40 minecraft:sand
execute if score #zs room matches 7 run fill 43 200 -40 49 200 -40 minecraft:sand
execute if score #zs room matches 7 run fill 26 200 -25 26 200 -22 minecraft:sand
execute if score #zs room matches 7 run fill 25 200 -22 25 200 -21 minecraft:sand
execute if score #zs room matches 7 run fill 21 200 -21 24 200 -21 minecraft:sand
execute if score #zs room matches 7 run fill 22 200 -19 22 200 -18 minecraft:sand
execute if score #zs room matches 7 run fill 25 200 -19 26 200 -19 minecraft:sand
execute if score #zs room matches 7 run fill 21 200 -18 21 200 -18 minecraft:sand
execute if score #zs room matches 7 run fill 26 200 -18 26 200 -17 minecraft:sand
execute if score #zs room matches 7 run setblock 21 200 -13 minecraft:seagrass
execute if score #zs room matches 7 run setblock 23 200 -18 minecraft:seagrass
execute if score #zs room matches 7 run setblock 24 200 -17 minecraft:seagrass
execute if score #zs room matches 7 run setblock 24 200 -16 minecraft:seagrass
execute if score #zs room matches 7 run setblock 25 200 -24 minecraft:seagrass
execute if score #zs room matches 7 run setblock 25 200 -23 minecraft:seagrass
execute if score #zs room matches 7 run setblock 25 200 -17 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 7 run setblock 28 200 -18 minecraft:seagrass
execute if score #zs room matches 7 run setblock 30 200 -20 minecraft:seagrass
execute if score #zs room matches 7 run setblock 43 200 -42 minecraft:seagrass
execute if score #zs room matches 7 run setblock 44 200 -42 minecraft:seagrass
execute if score #zs room matches 7 run setblock 44 200 -38 minecraft:seagrass
execute if score #zs room matches 7 run setblock 45 200 -32 minecraft:seagrass
execute if score #zs room matches 7 run setblock 46 200 -33 minecraft:seagrass
execute if score #zs room matches 7 positioned 54 201 -55 run function rlk:room/prop/fo_tree_c
execute if score #zs room matches 7 positioned 47 203 -25 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 35 201 -23 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 45 201 -55 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 32 201 -8 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 49 202 -29 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 24 201 -2 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 7 positioned 53 201 -54 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 56 201 -35 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 21 201 -39 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 37 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 21 201 -29 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 37 202 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 52 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 36 202 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 25 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 46 203 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 52 201 -47 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 28 201 -35 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 30 201 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 47 201 -37 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 32 202 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 46 201 -37 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 54 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 48 201 -58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 34 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 24 202 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 50 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 25 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 32 201 -30 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 34 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 28 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 31 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 22 204 -7 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 25 202 -9 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 58 201 -57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 45 201 -58 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 run setblock 28 208 -9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 28 208 -8 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 29 208 -9 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 29 208 -8 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 31 208 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 31 208 -36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 37 209 -14 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 37 209 -11 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 38 209 -11 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 49 208 -48 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 50 208 -49 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 52 207 -23 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 52 207 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 53 209 -47 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 53 207 -22 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 54 209 -48 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 54 209 -47 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 54 207 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 55 209 -47 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 55 207 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned 34 201 -21 run function rlk:room/prop/fo_tree
return 8
