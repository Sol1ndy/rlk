# 구역 건설 (levelup1_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -21 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -37 200 -9 -35 200 -8 minecraft:gravel
execute if score #zs room matches 4 run fill -28 200 -3 -27 200 -2 minecraft:calcite
execute if score #zs room matches 4 run fill -4 200 -36 -2 200 -33 minecraft:gravel
execute if score #zs room matches 4 run fill -8 200 -31 -6 200 -29 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -20 200 -36 -19 200 -34 minecraft:gravel
execute if score #zs room matches 4 run fill -24 200 -30 -22 200 -29 minecraft:gravel
execute if score #zs room matches 4 run fill -13 200 -26 -11 200 -25 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -30 200 -13 -27 200 -11 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 201 -40 -40 202 -36 minecraft:calcite
execute if score #zs room matches 4 run fill -40 207 -31 -40 207 -26 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 209 -37 -40 210 -32 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 203 -36 -40 204 -33 minecraft:calcite
execute if score #zs room matches 4 run fill -38 210 -40 -38 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -25 210 -40 -23 210 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 206 -40 -36 207 -40 minecraft:calcite
execute if score #zs room matches 4 run fill -39 201 -40 -37 204 -40 minecraft:calcite
execute if score #zs room matches 4 run fill -40 201 -14 -40 203 -10 minecraft:calcite
execute if score #zs room matches 4 run fill -40 210 -6 -40 210 -4 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 -5 -40 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 209 -11 -40 210 -6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 209 -4 -40 210 -3 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 210 -6 -21 210 -5 minecraft:diorite
execute if score #zs room matches 5 run fill -21 204 -14 -21 206 -9 minecraft:calcite
execute if score #zs room matches 5 run fill -21 201 -11 -21 201 -8 minecraft:diorite
execute if score #zs room matches 5 run fill -33 201 -1 -33 204 -1 minecraft:prismarine
execute if score #zs room matches 5 run fill -32 207 -1 -27 210 -1 minecraft:calcite
execute if score #zs room matches 5 run fill -38 201 -1 -35 204 -1 minecraft:diorite
execute if score #zs room matches 5 run fill -39 208 -1 -35 210 -1 minecraft:calcite
execute if score #zs room matches 5 run fill -37 205 -1 -34 207 -1 minecraft:prismarine
execute if score #zs room matches 5 run fill -40 210 -1 -36 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 207 -40 -1 209 -37 minecraft:calcite
execute if score #zs room matches 5 run fill -1 209 -40 -1 210 -37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 206 -22 -1 207 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -11 210 -40 -8 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 203 -40 -20 203 -40 minecraft:prismarine
execute if score #zs room matches 5 run fill -10 203 -40 -7 203 -40 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -19 209 -21 -16 210 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -9 205 -21 -8 208 -21 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -15 201 -21 -14 204 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -13 202 -21 -10 203 -21 minecraft:diorite
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -37 201 -39 -36 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -39 -22 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -38 -21 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -37 -26 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -37 -22 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -36 -35 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -36 -29 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -35 -30 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -35 -24 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -34 -14 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -33 -22 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -33 -17 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -33 -10 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -32 -18 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -32 -9 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -31 -19 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -31 -15 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -31 -9 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -28 -16 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -28 -14 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -28 -10 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -27 -11 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -26 -22 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -26 -16 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -26 -14 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -25 -25 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -25 -20 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -24 -27 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -24 -24 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -24 -22 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -24 -19 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -23 -28 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -23 -26 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -23 -20 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -23 -18 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -21 -29 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -19 -27 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -17 -26 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -16 -24 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -16 -22 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -15 -23 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -14 -24 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -13 -34 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -11 -22 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -10 -25 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -9 -26 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -8 -27 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -3 -26 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -2 -25 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -14 -36 201 -14 minecraft:calcite
execute if score #zs room matches 5 run fill -36 202 -14 -36 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -14 -34 201 -14 minecraft:calcite
execute if score #zs room matches 5 run fill -34 202 -14 -34 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -39 -29 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -39 -29 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -36 -30 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -36 -30 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -32 -11 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 -32 -11 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -31 -14 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 -31 -14 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -31 -10 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -31 -10 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -24 -23 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 -24 -23 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -23 -24 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -23 -24 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -23 -21 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -23 -21 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -22 -26 201 -18 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -22 -26 202 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -22 -20 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -20 202 -22 -20 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -20 -27 201 -20 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -20 -27 202 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -20 -22 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -20 -22 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -14 -35 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -14 -35 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -10 -22 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -10 -22 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -9 -23 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -9 -23 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -8 -25 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -8 -25 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -6 -26 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -6 -26 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -5 -25 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -5 -25 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -3 -23 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -3 -23 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -2 -22 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -2 -22 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -18 -32 202 -17 minecraft:calcite
execute if score #zs room matches 6 run fill -39 203 -18 -32 203 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -16 -34 202 -15 minecraft:calcite
execute if score #zs room matches 6 run fill -39 203 -16 -34 203 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -16 -32 202 -15 minecraft:diorite
execute if score #zs room matches 6 run fill -33 203 -16 -32 203 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 -9 -22 202 -8 minecraft:dirt
execute if score #zs room matches 6 run fill -22 203 -9 -22 203 -8 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -8 -23 202 -8 minecraft:dirt
execute if score #zs room matches 6 run fill -24 203 -8 -23 203 -8 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -6 -25 202 -6 minecraft:dirt
execute if score #zs room matches 6 run fill -25 203 -6 -25 203 -6 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 -3 -22 202 -3 minecraft:dirt
execute if score #zs room matches 6 run fill -22 203 -3 -22 203 -3 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -8 -30 206 -7 minecraft:calcite
execute if score #zs room matches 6 run fill -31 207 -8 -30 207 -7 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -7 -32 206 -7 minecraft:calcite
execute if score #zs room matches 6 run fill -32 207 -7 -32 207 -7 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -6 -31 206 -6 minecraft:diorite
execute if score #zs room matches 6 run fill -32 207 -6 -31 207 -6 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -39 -11 207 -39 minecraft:calcite
execute if score #zs room matches 6 run fill -13 208 -39 -11 208 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -37 -24 207 -37 minecraft:calcite
execute if score #zs room matches 6 run fill -25 208 -37 -24 208 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -36 -24 207 -36 minecraft:calcite
execute if score #zs room matches 6 run fill -24 208 -36 -24 208 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -27 -16 207 -27 minecraft:calcite
execute if score #zs room matches 6 run fill -16 208 -27 -16 208 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -26 -15 207 -26 minecraft:calcite
execute if score #zs room matches 6 run fill -15 208 -26 -15 208 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -7 -22 207 -4 minecraft:calcite
execute if score #zs room matches 6 run fill -24 208 -7 -22 208 -4 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -36 -25 207 -36 minecraft:diorite
execute if score #zs room matches 6 run fill -25 208 -36 -25 208 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -28 -15 207 -27 minecraft:diorite
execute if score #zs room matches 6 run fill -15 208 -28 -15 208 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -27 -14 207 -27 minecraft:diorite
execute if score #zs room matches 6 run fill -14 208 -27 -14 208 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -17 199 -37 -15 199 -35 minecraft:clay
execute if score #zs room matches 6 run fill -17 200 -37 -15 200 -35 minecraft:water
execute if score #zs room matches 6 run fill -39 199 -36 -37 199 -34 minecraft:clay
execute if score #zs room matches 6 run fill -39 200 -36 -37 200 -34 minecraft:water
execute if score #zs room matches 6 run fill -18 199 -36 -18 199 -34 minecraft:clay
execute if score #zs room matches 6 run fill -18 200 -36 -18 200 -34 minecraft:water
execute if score #zs room matches 6 run fill -14 199 -36 -14 199 -35 minecraft:clay
execute if score #zs room matches 6 run fill -14 200 -36 -14 200 -35 minecraft:water
execute if score #zs room matches 6 run fill -36 199 -35 -36 199 -34 minecraft:clay
execute if score #zs room matches 6 run fill -36 200 -35 -36 200 -34 minecraft:water
execute if score #zs room matches 6 run fill -17 199 -34 -17 199 -34 minecraft:clay
execute if score #zs room matches 6 run fill -17 200 -34 -17 200 -34 minecraft:water
execute if score #zs room matches 6 run fill -39 199 -33 -38 199 -28 minecraft:clay
execute if score #zs room matches 6 run fill -39 200 -33 -38 200 -28 minecraft:water
execute if score #zs room matches 6 run fill -37 199 -26 -35 199 -21 minecraft:clay
execute if score #zs room matches 6 run fill -37 200 -26 -35 200 -21 minecraft:water
execute if score #zs room matches 6 run fill -28 199 -15 -27 199 -13 minecraft:clay
execute if score #zs room matches 6 run fill -28 200 -15 -27 200 -13 minecraft:water
execute if score #zs room matches 6 run fill -26 199 -14 -25 199 -11 minecraft:clay
execute if score #zs room matches 6 run fill -26 200 -14 -25 200 -11 minecraft:water
execute if score #zs room matches 6 run fill -24 199 -13 -22 199 -12 minecraft:clay
execute if score #zs room matches 6 run fill -24 200 -13 -22 200 -12 minecraft:water
execute if score #zs room matches 6 run fill -27 199 -12 -27 199 -10 minecraft:clay
execute if score #zs room matches 6 run fill -27 200 -12 -27 200 -10 minecraft:water
execute if score #zs room matches 6 run fill -17 200 -38 -17 200 -38 minecraft:sand
execute if score #zs room matches 6 run fill -15 200 -38 -15 200 -38 minecraft:sand
execute if score #zs room matches 6 run fill -39 200 -37 -38 200 -37 minecraft:sand
execute if score #zs room matches 6 run fill -14 200 -37 -14 200 -37 minecraft:sand
execute if score #zs room matches 6 run fill -13 200 -36 -13 200 -36 minecraft:sand
execute if score #zs room matches 6 run fill -35 200 -34 -35 200 -34 minecraft:sand
execute if score #zs room matches 6 run fill -19 200 -34 -19 200 -33 minecraft:sand
execute if score #zs room matches 6 run fill -13 200 -34 -13 200 -34 minecraft:sand
execute if score #zs room matches 6 run fill -18 200 -33 -18 200 -33 minecraft:sand
execute if score #zs room matches 6 run fill -39 200 -27 -38 200 -27 minecraft:sand
execute if score #zs room matches 6 run fill -29 200 -16 -28 200 -16 minecraft:sand
execute if score #zs room matches 6 run fill -29 200 -14 -29 200 -13 minecraft:sand
execute if score #zs room matches 6 run fill -28 200 -12 -28 200 -9 minecraft:sand
execute if score #zs room matches 6 run fill -27 200 -9 -27 200 -9 minecraft:sand
execute if score #zs room matches 6 run setblock -39 200 -35 minecraft:seagrass
execute if score #zs room matches 6 run setblock -39 200 -33 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock -39 200 -30 minecraft:seagrass
execute if score #zs room matches 6 run setblock -39 200 -29 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock -37 200 -36 minecraft:seagrass
execute if score #zs room matches 6 run setblock -35 200 -25 minecraft:seagrass
execute if score #zs room matches 6 run setblock -25 200 -13 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock -24 200 -13 minecraft:seagrass
execute if score #zs room matches 6 run setblock -17 200 -35 minecraft:seagrass
execute if score #zs room matches 6 run setblock -16 200 -36 minecraft:seagrass
execute if score #zs room matches 6 run setblock -14 200 -36 minecraft:seagrass
execute if score #zs room matches 6 run setblock -14 200 -35 minecraft:seagrass
execute if score #zs room matches 6 positioned -26 203 -20 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -31 201 -18 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -35 201 -12 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -9 202 -28 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -37 201 -6 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -30 201 -24 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned -38 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -26 203 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -26 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -2 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -34 201 -24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -3 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -24 202 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -13 203 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -2 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -26 202 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -33 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -17 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -31 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -24 202 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -3 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -38 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -9 201 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -19 201 -27 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -19 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -4 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -33 204 -18 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -32 201 -5 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -5 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -28 202 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -27 202 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 run setblock -32 208 -7 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -32 208 -6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -31 208 -6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -30 208 -7 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -25 209 -36 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -24 209 -36 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -24 209 -7 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -24 209 -5 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -24 209 -4 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -23 209 -5 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -23 209 -4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -22 209 -7 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -22 209 -4 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -16 209 -27 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -15 209 -28 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -15 209 -26 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -14 209 -27 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -13 209 -39 minecraft:short_grass keep
return 7
