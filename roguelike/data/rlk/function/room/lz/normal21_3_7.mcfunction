# 구역 건설 (normal21_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 19 -1 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 2 run fill -20 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 4 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 5 run fill 0 201 0 18 208 18 minecraft:air
execute if score #zs room matches 5 run fill 0 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 6 200 16 7 200 18 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -26 200 2 -23 200 4 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -40 205 8 -40 206 9 minecraft:diorite
execute if score #zs room matches 5 run fill -40 210 13 -40 210 13 minecraft:diorite
execute if score #zs room matches 5 run fill -40 210 11 -40 210 13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 210 10 -40 210 12 minecraft:moss_block
execute if score #zs room matches 5 run fill -33 207 0 -28 207 0 minecraft:prismarine
execute if score #zs room matches 5 run fill -35 203 0 -33 204 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -27 209 0 -24 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -34 203 0 -34 205 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -39 203 0 -35 204 0 minecraft:calcite
execute if score #zs room matches 5 run fill -39 201 19 -37 203 19 minecraft:calcite
execute if score #zs room matches 5 run fill -23 210 19 -22 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -28 205 19 -26 207 19 minecraft:diorite
execute if score #zs room matches 5 run fill -20 210 0 -18 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -17 204 0 -16 205 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -9 202 0 -7 203 0 minecraft:calcite
execute if score #zs room matches 5 run fill -13 210 19 -9 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -3 205 19 -2 206 19 minecraft:prismarine
execute if score #zs room matches 5 run fill -15 209 19 -12 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -18 204 19 -17 204 19 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill 0 204 -5 0 207 -2 minecraft:diorite
execute if score #zs room matches 5 run fill 0 205 -10 0 205 -8 minecraft:diorite
execute if score #zs room matches 5 run fill 0 209 -11 0 210 -6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 203 -1 0 205 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 0 210 -4 0 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -6 0 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 209 -13 19 210 -9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 208 -5 19 210 -3 minecraft:diorite
execute if score #zs room matches 5 run fill 19 210 -12 19 210 -10 minecraft:calcite
execute if score #zs room matches 5 run fill 19 202 -16 19 203 -13 minecraft:diorite
execute if score #zs room matches 5 run fill 7 210 -20 10 210 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 14 201 -20 16 202 -20 minecraft:prismarine
execute if score #zs room matches 5 run fill 8 202 -20 13 202 -20 minecraft:diorite
execute if score #zs room matches 5 run fill 0 208 -20 3 208 -20 minecraft:prismarine
execute if score #zs room matches 5 run fill 19 208 5 19 210 10 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 206 1 19 207 6 minecraft:calcite
execute if score #zs room matches 5 run fill 19 209 17 19 210 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 11 204 19 11 207 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 14 207 19 16 208 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 3 207 19 4 207 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 10 209 19 13 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 7 210 19 11 210 19 minecraft:calcite
execute if score #zs room matches 5 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 5 run fill -20 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 0 210 0 18 210 18 minecraft:air
execute if score #zs room matches 6 run fill 3 201 -18 3 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -16 2 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -14 1 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -14 12 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 -13 12 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -11 4 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 -11 11 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -10 9 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 1 -2 201 1 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 2 6 201 2 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 3 -20 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 3 -8 201 3 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 3 6 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 4 -21 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 4 -18 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 4 -7 201 4 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 4 4 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 5 -23 201 9 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 5 -17 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 5 -4 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 6 -29 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 6 -2 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 6 3 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 6 5 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 7 -33 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 7 -28 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 7 -24 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 7 -19 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 7 1 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 8 -28 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 8 1 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 9 -34 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 9 -17 201 9 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 10 -18 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 11 -29 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 12 18 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -13 6 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 -13 6 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -13 10 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 9 202 -13 10 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -11 9 201 -11 minecraft:dirt
execute if score #zs room matches 6 run fill 5 202 -11 9 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 1 -3 201 3 minecraft:dirt
execute if score #zs room matches 6 run fill -7 202 1 -3 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 2 -2 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill -2 202 2 -2 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 3 4 201 3 minecraft:dirt
execute if score #zs room matches 6 run fill -1 202 3 4 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 4 -3 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill -6 202 4 -3 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 4 3 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill -1 202 4 3 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 5 -3 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill -3 202 5 -3 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 6 1 201 6 minecraft:dirt
execute if score #zs room matches 6 run fill -1 202 6 1 202 6 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 7 -30 201 8 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 7 -30 202 8 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 8 -33 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 8 -33 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 8 -29 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill -29 202 8 -29 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 9 -32 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 9 -32 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 8 7 205 10 minecraft:diorite
execute if score #zs room matches 6 run fill 7 206 8 7 206 10 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 9 6 205 9 minecraft:diorite
execute if score #zs room matches 6 run fill 6 206 9 6 206 9 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 9 8 205 9 minecraft:diorite
execute if score #zs room matches 6 run fill 8 206 9 8 206 9 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 2 -8 206 2 minecraft:calcite
execute if score #zs room matches 6 run fill -9 207 2 -8 207 2 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 8 -34 206 8 minecraft:calcite
execute if score #zs room matches 6 run fill -35 207 8 -34 207 8 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 1 -8 206 1 minecraft:diorite
execute if score #zs room matches 6 run fill -12 207 1 -8 207 1 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 2 -10 206 2 minecraft:diorite
execute if score #zs room matches 6 run fill -12 207 2 -10 207 2 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 6 -16 206 7 minecraft:diorite
execute if score #zs room matches 6 run fill -17 207 6 -16 207 7 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 7 -34 206 7 minecraft:diorite
execute if score #zs room matches 6 run fill -35 207 7 -34 207 7 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 7 -18 206 8 minecraft:diorite
execute if score #zs room matches 6 run fill -18 207 7 -18 207 8 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 8 -17 206 8 minecraft:diorite
execute if score #zs room matches 6 run fill -17 207 8 -17 207 8 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 -13 8 207 -12 minecraft:calcite
execute if score #zs room matches 6 run fill 7 208 -13 8 208 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 9 -30 207 10 minecraft:calcite
execute if score #zs room matches 6 run fill -31 208 9 -30 208 10 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 14 -17 207 15 minecraft:diorite
execute if score #zs room matches 6 run fill -18 208 14 -17 208 15 minecraft:podzol
execute if score #zs room matches 6 run fill 0 186 -7 6 199 0 minecraft:stone
execute if score #zs room matches 7 run fill 11 186 -1 16 199 5 minecraft:stone
execute if score #zs room matches 7 run fill 11 186 7 16 199 12 minecraft:stone
execute if score #zs room matches 8 run fill 11 186 14 16 199 19 minecraft:stone
execute if score #zs room matches 8 run fill 1 186 -6 5 186 -1 minecraft:clay
execute if score #zs room matches 8 run fill 1 187 -6 5 188 -1 minecraft:water
execute if score #zs room matches 8 run fill 1 189 -6 5 201 -1 minecraft:air
execute if score #zs room matches 9 run fill 12 186 0 15 186 4 minecraft:clay
execute if score #zs room matches 9 run fill 12 187 0 15 188 4 minecraft:water
execute if score #zs room matches 9 run fill 12 189 0 15 201 4 minecraft:air
execute if score #zs room matches 9 run fill 12 186 8 15 186 11 minecraft:clay
execute if score #zs room matches 9 run fill 12 187 8 15 188 11 minecraft:water
execute if score #zs room matches 9 run fill 12 189 8 15 201 11 minecraft:air
execute if score #zs room matches 9 run fill 12 186 15 15 186 18 minecraft:clay
execute if score #zs room matches 9 run fill 12 187 15 15 188 18 minecraft:water
execute if score #zs room matches 9 run fill 12 189 15 15 201 18 minecraft:air
execute if score #zs room matches 9 run fill 13 199 -13 15 199 -12 minecraft:clay
execute if score #zs room matches 9 run fill 13 200 -13 15 200 -12 minecraft:water
execute if score #zs room matches 9 run fill 18 199 -13 18 199 -12 minecraft:clay
execute if score #zs room matches 9 run fill 18 200 -13 18 200 -12 minecraft:water
execute if score #zs room matches 9 run fill 8 199 -5 12 199 -3 minecraft:clay
execute if score #zs room matches 9 run fill 8 200 -5 12 200 -3 minecraft:water
execute if score #zs room matches 9 run fill 13 199 -4 13 199 -3 minecraft:clay
execute if score #zs room matches 9 run fill 13 200 -4 13 200 -3 minecraft:water
execute if score #zs room matches 9 run fill 8 199 -2 9 199 4 minecraft:clay
execute if score #zs room matches 9 run fill 8 200 -2 9 200 4 minecraft:water
execute if score #zs room matches 9 run fill 7 199 2 7 199 4 minecraft:clay
execute if score #zs room matches 9 run fill 7 200 2 7 200 4 minecraft:water
execute if score #zs room matches 9 run fill -25 199 6 -24 199 6 minecraft:clay
execute if score #zs room matches 9 run fill -25 200 6 -24 200 6 minecraft:water
execute if score #zs room matches 9 run fill -26 199 7 -25 199 9 minecraft:clay
execute if score #zs room matches 9 run fill -26 200 7 -25 200 9 minecraft:water
execute if score #zs room matches 9 run fill 2 199 9 3 199 9 minecraft:clay
execute if score #zs room matches 9 run fill 2 200 9 3 200 9 minecraft:water
execute if score #zs room matches 9 run fill -27 199 10 -26 199 18 minecraft:clay
execute if score #zs room matches 9 run fill -27 200 10 -26 200 18 minecraft:water
execute if score #zs room matches 9 run fill -5 199 12 -4 199 18 minecraft:clay
execute if score #zs room matches 9 run fill -5 200 12 -4 200 18 minecraft:water
execute if score #zs room matches 9 run fill 2 199 12 3 199 14 minecraft:clay
execute if score #zs room matches 9 run fill 2 200 12 3 200 14 minecraft:water
execute if score #zs room matches 9 run fill -36 199 13 -28 199 18 minecraft:clay
execute if score #zs room matches 9 run fill -36 200 13 -28 200 18 minecraft:water
execute if score #zs room matches 9 run fill -25 199 13 -22 199 18 minecraft:clay
execute if score #zs room matches 9 run fill -25 200 13 -22 200 18 minecraft:water
execute if score #zs room matches 9 run fill -3 199 13 -3 199 18 minecraft:clay
execute if score #zs room matches 9 run fill -3 200 13 -3 200 18 minecraft:water
execute if score #zs room matches 9 run fill -37 199 14 -37 199 18 minecraft:clay
execute if score #zs room matches 9 run fill -37 200 14 -37 200 18 minecraft:water
execute if score #zs room matches 9 run fill -21 199 14 -21 199 18 minecraft:clay
execute if score #zs room matches 9 run fill -21 200 14 -21 200 18 minecraft:water
execute if score #zs room matches 9 run fill -2 199 14 -1 199 15 minecraft:clay
execute if score #zs room matches 9 run fill -2 200 14 -1 200 15 minecraft:water
execute if score #zs room matches 9 run fill -13 199 15 -6 199 18 minecraft:clay
execute if score #zs room matches 9 run fill -13 200 15 -6 200 18 minecraft:water
execute if score #zs room matches 9 run fill 3 199 15 4 199 15 minecraft:clay
execute if score #zs room matches 9 run fill 3 200 15 4 200 15 minecraft:water
execute if score #zs room matches 9 run fill 2 199 18 3 199 18 minecraft:clay
execute if score #zs room matches 9 run fill 2 200 18 3 200 18 minecraft:water
execute if score #zs room matches 9 run fill 16 200 -14 16 200 -13 minecraft:spruce_planks
execute if score #zs room matches 9 run fill 17 200 -13 17 200 -12 minecraft:spruce_planks
execute if score #zs room matches 9 run fill 2 200 10 3 200 11 minecraft:spruce_planks
execute if score #zs room matches 9 run fill 3 200 16 4 200 17 minecraft:spruce_planks
execute if score #zs room matches 9 run fill 8 200 -6 13 200 -6 minecraft:sand
execute if score #zs room matches 9 run fill 13 200 -5 14 200 -5 minecraft:sand
execute if score #zs room matches 9 run fill 14 200 -4 14 200 -3 minecraft:sand
execute if score #zs room matches 9 run fill 7 200 5 9 200 5 minecraft:sand
execute if score #zs room matches 9 run fill -5 200 11 -3 200 11 minecraft:sand
execute if score #zs room matches 9 run fill -37 200 12 -28 200 12 minecraft:sand
execute if score #zs room matches 9 run fill -25 200 12 -21 200 12 minecraft:sand
execute if score #zs room matches 9 run fill -3 200 12 -2 200 12 minecraft:sand
execute if score #zs room matches 9 run fill -38 200 13 -37 200 13 minecraft:sand
execute if score #zs room matches 9 run fill -21 200 13 -20 200 13 minecraft:sand
execute if score #zs room matches 9 run fill -2 200 13 -2 200 13 minecraft:sand
execute if score #zs room matches 9 run fill -38 200 14 -38 200 18 minecraft:sand
execute if score #zs room matches 9 run fill -20 200 14 -20 200 18 minecraft:sand
execute if score #zs room matches 9 run fill -14 200 15 -14 200 18 minecraft:sand
execute if score #zs room matches 9 run fill -2 200 16 -2 200 18 minecraft:sand
execute if score #zs room matches 9 run setblock -37 200 15 minecraft:seagrass
execute if score #zs room matches 9 run setblock -36 200 13 minecraft:seagrass
execute if score #zs room matches 9 run setblock -36 200 14 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock -31 200 15 minecraft:seagrass
execute if score #zs room matches 9 run setblock -31 200 16 minecraft:seagrass
execute if score #zs room matches 9 run setblock -30 200 18 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 9 run setblock -29 200 17 minecraft:seagrass
execute if score #zs room matches 9 run setblock -27 200 18 minecraft:seagrass
execute if score #zs room matches 9 run setblock -26 200 9 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 9 run setblock -26 200 12 minecraft:seagrass
execute if score #zs room matches 9 run setblock -26 200 18 minecraft:seagrass
execute if score #zs room matches 9 run setblock -25 200 8 minecraft:seagrass
execute if score #zs room matches 9 run setblock -24 200 14 minecraft:seagrass
execute if score #zs room matches 9 run setblock -13 200 15 minecraft:seagrass
execute if score #zs room matches 9 run setblock -13 200 16 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 9 run setblock -13 200 18 minecraft:seagrass
execute if score #zs room matches 9 run setblock -12 200 18 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 9 run setblock -10 200 18 minecraft:seagrass
execute if score #zs room matches 9 run setblock -5 200 12 minecraft:seagrass
execute if score #zs room matches 9 run setblock -4 200 13 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 9 run setblock -4 200 15 minecraft:seagrass
execute if score #zs room matches 9 run setblock -3 200 15 minecraft:seagrass
execute if score #zs room matches 9 run setblock -2 200 14 minecraft:seagrass
execute if score #zs room matches 9 run setblock -1 200 14 minecraft:seagrass
execute if score #zs room matches 9 run setblock 3 200 14 minecraft:seagrass
execute if score #zs room matches 9 run setblock 8 200 -3 minecraft:seagrass
execute if score #zs room matches 9 run setblock 8 200 -1 minecraft:seagrass
execute if score #zs room matches 9 run setblock 8 200 1 minecraft:seagrass
execute if score #zs room matches 9 run setblock 9 200 1 minecraft:seagrass
execute if score #zs room matches 9 run setblock 12 200 -4 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 9 run setblock 13 200 -4 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock 14 200 -13 minecraft:seagrass
execute if score #zs room matches 10 positioned 13 201 -9 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned 8 201 18 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 8 201 15 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 0 202 8 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 11 201 7 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 7 201 -8 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned 16 201 -4 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned -39 201 6 run function rlk:room/prop/fo_rock
execute if score #zs room matches 10 positioned 16 201 15 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned 16 201 12 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 3 203 3 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -13 201 5 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned 2 202 6 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned 1 201 -16 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned 4 202 5 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned -7 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 3 203 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -14 201 8 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 14 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -33 202 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 1 202 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 14 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -30 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -6 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 10 202 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 6 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 18 201 0 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 0 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 1 201 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 17 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 13 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -4 203 4 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -8 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -1 203 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 1 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -21 202 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -18 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -21 202 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 14 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -14 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 4 201 13 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -38 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -7 201 7 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned 5 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -15 201 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned 11 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 9 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -11 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 run setblock -35 208 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -34 208 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -31 209 10 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -30 209 9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -18 208 7 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -18 209 14 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -17 208 6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -17 208 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -17 209 14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -17 209 15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -12 208 2 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -11 208 1 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -11 208 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -10 208 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -10 208 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -9 208 1 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -9 208 2 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -8 208 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -8 208 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 7 209 -12 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 7 207 8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 8 209 -13 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 8 209 -12 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 8 207 9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 11 positioned -37 201 10 run function rlk:room/prop/fo_tree_b
return 11
