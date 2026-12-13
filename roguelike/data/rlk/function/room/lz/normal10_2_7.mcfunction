# 구역 건설 (normal10_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 18 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 4 run fill -20 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -33 200 6 -31 200 9 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -18 200 11 -17 200 12 minecraft:moss_block
execute if score #zs room matches 4 run fill -35 200 7 -32 200 8 minecraft:moss_block
execute if score #zs room matches 4 run fill -6 200 15 -3 200 18 minecraft:gravel
execute if score #zs room matches 4 run fill -60 202 12 -60 205 15 minecraft:prismarine
execute if score #zs room matches 4 run fill -60 202 14 -60 203 19 minecraft:calcite
execute if score #zs room matches 4 run fill -60 206 10 -60 207 12 minecraft:prismarine
execute if score #zs room matches 4 run fill -60 207 1 -60 209 1 minecraft:diorite
execute if score #zs room matches 4 run fill -60 210 7 -60 210 10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 209 16 -60 210 17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -55 209 0 -54 209 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -57 208 0 -53 209 0 minecraft:diorite
execute if score #zs room matches 4 run fill -41 210 0 -41 210 0 minecraft:calcite
execute if score #zs room matches 4 run fill -49 202 0 -44 204 0 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -53 209 19 -53 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -49 209 19 -44 210 19 minecraft:prismarine
execute if score #zs room matches 4 run fill -49 209 19 -48 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 19 -60 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -35 208 0 -31 210 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -39 209 0 -37 210 0 minecraft:calcite
execute if score #zs room matches 4 run fill -24 210 0 -24 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -34 210 0 -32 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -37 210 19 -32 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -38 210 19 -37 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -22 209 19 -21 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 206 0 -1 207 1 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 209 3 -1 209 7 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 209 7 -1 210 10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 209 0 -1 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 0 -16 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -15 201 0 -10 204 0 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -12 203 0 -12 205 0 minecraft:calcite
execute if score #zs room matches 4 run fill -12 202 0 -11 204 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -16 204 0 -15 207 0 minecraft:calcite
execute if score #zs room matches 4 run fill -2 208 0 -1 208 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -9 209 19 -6 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -8 202 19 -8 202 19 minecraft:diorite
execute if score #zs room matches 4 run fill -12 210 19 -7 210 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -18 205 19 -17 206 19 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 5 run fill -40 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 5 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 5 run fill -49 201 1 -48 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 1 -36 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 2 -35 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 4 -47 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 5 -48 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 5 -46 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 6 -45 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 7 -44 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 7 -36 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 8 -43 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 8 -37 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 9 -38 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 10 -50 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 12 -52 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 12 -16 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 13 -17 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 14 -46 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 14 -18 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 14 -8 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 15 -12 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 16 -47 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 16 -19 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 16 -7 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 17 -47 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 17 -9 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 18 -53 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 18 -48 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 18 -12 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 1 -44 201 2 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 1 -44 202 2 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 1 -37 201 1 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 1 -37 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 2 -43 201 7 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 2 -43 202 7 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 2 -36 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 2 -36 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 3 -47 201 3 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 3 -47 202 3 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 3 -44 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 3 -44 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 5 -45 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -45 202 5 -45 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 7 -37 201 7 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 7 -37 202 7 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 8 -38 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 8 -38 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 12 -50 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 12 -50 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 15 -47 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 15 -47 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 16 -9 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 16 -9 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 17 -48 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 17 -48 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 18 -52 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 18 -52 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 18 -49 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 18 -49 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 14 -47 202 14 minecraft:calcite
execute if score #zs room matches 5 run fill -47 203 14 -47 203 14 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 15 -11 202 15 minecraft:calcite
execute if score #zs room matches 5 run fill -11 203 15 -11 203 15 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 15 -9 202 15 minecraft:calcite
execute if score #zs room matches 5 run fill -9 203 15 -9 203 15 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 2 -38 202 6 minecraft:dirt
execute if score #zs room matches 5 run fill -42 203 2 -38 203 6 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 14 -48 202 14 minecraft:dirt
execute if score #zs room matches 5 run fill -49 203 14 -48 203 14 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 15 -10 202 15 minecraft:dirt
execute if score #zs room matches 5 run fill -10 203 15 -10 203 15 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 7 -46 203 9 minecraft:calcite
execute if score #zs room matches 5 run fill -48 204 7 -46 204 9 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 8 -49 203 13 minecraft:calcite
execute if score #zs room matches 5 run fill -49 204 8 -49 204 13 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 8 -45 203 13 minecraft:calcite
execute if score #zs room matches 5 run fill -45 204 8 -45 204 13 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 11 -9 203 14 minecraft:calcite
execute if score #zs room matches 5 run fill -9 204 11 -9 204 14 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 12 -10 203 14 minecraft:calcite
execute if score #zs room matches 5 run fill -15 204 12 -10 204 14 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 7 -49 203 7 minecraft:diorite
execute if score #zs room matches 5 run fill -49 204 7 -49 204 7 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 7 -45 203 7 minecraft:diorite
execute if score #zs room matches 5 run fill -45 204 7 -45 204 7 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 10 -46 203 13 minecraft:diorite
execute if score #zs room matches 5 run fill -48 204 10 -46 204 13 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 11 -10 203 11 minecraft:diorite
execute if score #zs room matches 5 run fill -15 204 11 -10 204 11 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 12 -37 205 13 minecraft:calcite
execute if score #zs room matches 5 run fill -37 206 12 -37 206 13 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 12 -36 205 13 minecraft:diorite
execute if score #zs room matches 5 run fill -36 206 12 -36 206 13 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 18 -16 206 18 minecraft:calcite
execute if score #zs room matches 5 run fill -16 207 18 -16 207 18 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 18 -14 206 18 minecraft:diorite
execute if score #zs room matches 5 run fill -15 207 18 -14 207 18 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 1 -40 207 1 minecraft:calcite
execute if score #zs room matches 5 run fill -43 208 1 -40 208 1 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 3 -55 207 5 minecraft:calcite
execute if score #zs room matches 6 run fill -55 208 3 -55 208 5 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 3 -45 207 4 minecraft:calcite
execute if score #zs room matches 6 run fill -45 208 3 -45 208 4 minecraft:podzol
execute if score #zs room matches 6 run fill -56 201 4 -56 207 4 minecraft:calcite
execute if score #zs room matches 6 run fill -56 208 4 -56 208 4 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 5 -36 207 5 minecraft:calcite
execute if score #zs room matches 6 run fill -37 208 5 -36 208 5 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 6 -37 207 6 minecraft:calcite
execute if score #zs room matches 6 run fill -37 208 6 -37 208 6 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 7 -12 207 7 minecraft:calcite
execute if score #zs room matches 6 run fill -13 208 7 -12 208 7 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 8 -13 207 8 minecraft:calcite
execute if score #zs room matches 6 run fill -13 208 8 -13 208 8 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 3 -46 207 4 minecraft:diorite
execute if score #zs room matches 6 run fill -46 208 3 -46 208 4 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 4 -54 207 4 minecraft:diorite
execute if score #zs room matches 6 run fill -54 208 4 -54 208 4 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 6 -36 207 6 minecraft:diorite
execute if score #zs room matches 6 run fill -36 208 6 -36 208 6 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 8 -12 207 8 minecraft:diorite
execute if score #zs room matches 6 run fill -12 208 8 -12 208 8 minecraft:podzol
execute if score #zs room matches 6 run fill -18 199 1 -17 199 5 minecraft:clay
execute if score #zs room matches 6 run fill -18 200 1 -17 200 5 minecraft:water
execute if score #zs room matches 6 run fill -34 199 3 -26 199 4 minecraft:clay
execute if score #zs room matches 6 run fill -34 200 3 -26 200 4 minecraft:water
execute if score #zs room matches 6 run fill -25 199 4 -25 199 5 minecraft:clay
execute if score #zs room matches 6 run fill -25 200 4 -25 200 5 minecraft:water
execute if score #zs room matches 6 run fill -22 199 4 -21 199 5 minecraft:clay
execute if score #zs room matches 6 run fill -22 200 4 -21 200 5 minecraft:water
execute if score #zs room matches 6 run fill -51 199 5 -49 199 6 minecraft:clay
execute if score #zs room matches 6 run fill -51 200 5 -49 200 6 minecraft:water
execute if score #zs room matches 6 run fill -17 199 6 -16 199 6 minecraft:clay
execute if score #zs room matches 6 run fill -17 200 6 -16 200 6 minecraft:water
execute if score #zs room matches 6 run fill -51 199 7 -50 199 7 minecraft:clay
execute if score #zs room matches 6 run fill -51 200 7 -50 200 7 minecraft:water
execute if score #zs room matches 6 run fill -56 199 8 -56 199 10 minecraft:clay
execute if score #zs room matches 6 run fill -56 200 8 -56 200 10 minecraft:water
execute if score #zs room matches 6 run fill -59 199 9 -57 199 11 minecraft:clay
execute if score #zs room matches 6 run fill -59 200 9 -57 200 11 minecraft:water
execute if score #zs room matches 6 run fill -44 199 9 -43 199 13 minecraft:clay
execute if score #zs room matches 6 run fill -44 200 9 -43 200 13 minecraft:water
execute if score #zs room matches 6 run fill -53 199 10 -53 199 12 minecraft:clay
execute if score #zs room matches 6 run fill -53 200 10 -53 200 12 minecraft:water
execute if score #zs room matches 6 run fill -42 199 10 -41 199 13 minecraft:clay
execute if score #zs room matches 6 run fill -42 200 10 -41 200 13 minecraft:water
execute if score #zs room matches 6 run fill -8 199 10 -7 199 12 minecraft:clay
execute if score #zs room matches 6 run fill -8 200 10 -7 200 12 minecraft:water
execute if score #zs room matches 6 run fill -25 199 12 -23 199 16 minecraft:clay
execute if score #zs room matches 6 run fill -25 200 12 -23 200 16 minecraft:water
execute if score #zs room matches 6 run fill -22 199 13 -22 199 15 minecraft:clay
execute if score #zs room matches 6 run fill -22 200 13 -22 200 15 minecraft:water
execute if score #zs room matches 6 run fill -34 199 15 -26 199 18 minecraft:clay
execute if score #zs room matches 6 run fill -34 200 15 -26 200 18 minecraft:water
execute if score #zs room matches 6 run fill -35 199 16 -35 199 18 minecraft:clay
execute if score #zs room matches 6 run fill -35 200 16 -35 200 18 minecraft:water
execute if score #zs room matches 6 run fill -25 199 17 -24 199 18 minecraft:clay
execute if score #zs room matches 6 run fill -25 200 17 -24 200 18 minecraft:water
execute if score #zs room matches 6 run fill -24 200 3 -24 200 4 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -23 200 4 -23 200 5 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -55 200 9 -55 200 11 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -54 200 10 -54 200 12 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -19 200 1 -19 200 6 minecraft:sand
execute if score #zs room matches 6 run fill -51 200 4 -50 200 4 minecraft:sand
execute if score #zs room matches 6 run fill -52 200 6 -52 200 8 minecraft:sand
execute if score #zs room matches 6 run fill -18 200 6 -18 200 7 minecraft:sand
execute if score #zs room matches 6 run fill -15 200 6 -15 200 7 minecraft:sand
execute if score #zs room matches 6 run fill -17 200 7 -16 200 7 minecraft:sand
execute if score #zs room matches 6 run fill -8 200 9 -7 200 9 minecraft:sand
execute if score #zs room matches 6 run fill -40 200 10 -40 200 14 minecraft:sand
execute if score #zs room matches 6 run fill -22 200 11 -22 200 12 minecraft:sand
execute if score #zs room matches 6 run fill -21 200 12 -21 200 12 minecraft:sand
execute if score #zs room matches 6 run fill -8 200 13 -7 200 13 minecraft:sand
execute if score #zs room matches 6 run fill -45 200 14 -41 200 14 minecraft:sand
execute if score #zs room matches 6 run fill -21 200 14 -21 200 16 minecraft:sand
execute if score #zs room matches 6 run fill -36 200 15 -35 200 15 minecraft:sand
execute if score #zs room matches 6 run fill -36 200 16 -36 200 18 minecraft:sand
execute if score #zs room matches 6 run fill -23 200 17 -22 200 17 minecraft:sand
execute if score #zs room matches 6 run fill -23 200 18 -23 200 18 minecraft:sand
execute if score #zs room matches 6 run setblock -56 200 9 minecraft:seagrass
execute if score #zs room matches 6 run setblock -49 200 6 minecraft:seagrass
execute if score #zs room matches 6 run setblock -44 200 12 minecraft:seagrass
execute if score #zs room matches 6 run setblock -43 200 9 minecraft:seagrass
execute if score #zs room matches 6 run setblock -41 200 10 minecraft:seagrass
execute if score #zs room matches 6 run setblock -32 200 4 minecraft:seagrass
execute if score #zs room matches 6 run setblock -31 200 4 minecraft:seagrass
execute if score #zs room matches 6 run setblock -30 200 18 minecraft:seagrass
execute if score #zs room matches 6 run setblock -27 200 3 minecraft:seagrass
execute if score #zs room matches 6 run setblock -27 200 4 minecraft:seagrass
execute if score #zs room matches 6 run setblock -26 200 18 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock -25 200 5 minecraft:seagrass
execute if score #zs room matches 6 run setblock -25 200 14 minecraft:seagrass
execute if score #zs room matches 6 run setblock -24 200 14 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock -24 200 18 minecraft:seagrass
execute if score #zs room matches 6 run setblock -23 200 12 minecraft:seagrass
execute if score #zs room matches 6 run setblock -23 200 14 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock -22 200 4 minecraft:seagrass
execute if score #zs room matches 6 run setblock -22 200 13 minecraft:seagrass
execute if score #zs room matches 6 run setblock -18 200 3 minecraft:seagrass
execute if score #zs room matches 6 run setblock -17 200 2 minecraft:seagrass
execute if score #zs room matches 6 run setblock -17 200 5 minecraft:seagrass
execute if score #zs room matches 6 run setblock -16 200 6 minecraft:seagrass
execute if score #zs room matches 6 positioned -22 201 10 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned -52 201 3 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -15 205 11 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -50 201 1 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -42 204 6 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -48 202 18 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -15 202 15 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -11 205 11 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -11 202 18 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -47 205 11 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -49 205 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -8 202 15 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -46 202 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -22 201 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -52 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -42 204 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -13 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -20 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -43 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -50 203 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -38 204 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -44 203 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -40 204 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -33 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -7 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -41 202 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -39 203 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -24 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -30 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -20 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -25 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -16 202 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -56 201 6 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -41 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -19 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -9 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -40 204 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 run setblock -56 209 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -55 209 3 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -55 209 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -46 209 4 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -45 209 3 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -42 209 1 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -41 209 1 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -40 209 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -37 209 5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -36 209 5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -16 208 18 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -15 208 18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -14 208 18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -13 209 8 minecraft:short_grass keep
execute if score #zs room matches 7 positioned -38 201 16 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 7 positioned -8 201 7 run function rlk:room/prop/fo_tree_b
return 7
