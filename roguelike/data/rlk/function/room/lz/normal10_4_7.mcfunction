# 구역 건설 (normal10_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -39 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -39 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 5 200 -10 8 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 26 200 -32 28 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 2 200 -29 4 200 -26 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 206 -23 0 208 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 209 -40 0 210 -37 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 -35 0 210 -33 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 209 -40 11 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 13 202 -40 15 205 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 2 206 -40 5 208 -40 minecraft:diorite
execute if score #zs room matches 4 run fill 11 208 -40 11 208 -40 minecraft:calcite
execute if score #zs room matches 4 run fill 0 210 -13 0 210 -13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 -4 0 210 -3 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 203 -7 0 204 -4 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 209 -10 19 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 207 -9 19 210 -8 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -15 minecraft:calcite
execute if score #zs room matches 4 run fill 19 204 -1 19 206 -1 minecraft:prismarine
execute if score #zs room matches 4 run fill 2 206 -1 6 207 -1 minecraft:diorite
execute if score #zs room matches 4 run fill 0 209 -1 5 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 14 209 -1 16 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -27 39 209 -27 minecraft:prismarine
execute if score #zs room matches 5 run fill 39 201 -33 39 202 -29 minecraft:calcite
execute if score #zs room matches 5 run fill 39 208 -36 39 208 -36 minecraft:calcite
execute if score #zs room matches 5 run fill 39 210 -29 39 210 -27 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 209 -35 39 209 -31 minecraft:calcite
execute if score #zs room matches 5 run fill 21 209 -40 23 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 35 210 -40 39 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 35 204 -40 38 205 -40 minecraft:diorite
execute if score #zs room matches 5 run fill 37 207 -40 39 208 -40 minecraft:prismarine
execute if score #zs room matches 5 run fill 24 207 -40 25 208 -40 minecraft:prismarine
execute if score #zs room matches 5 run fill 25 208 -21 27 208 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 33 210 -21 33 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 36 201 -21 39 203 -21 minecraft:prismarine
execute if score #zs room matches 5 run fill 31 210 -21 36 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill 23 208 -21 23 208 -21 minecraft:calcite
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 19 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -39 38 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 15 201 -39 16 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -39 23 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -38 15 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -38 23 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -38 38 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -37 36 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -37 38 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -36 34 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -35 16 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -35 22 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -34 17 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -34 21 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -34 33 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -33 16 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -33 20 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -33 34 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -31 35 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -25 13 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -24 6 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -24 14 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -23 5 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -23 14 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -22 4 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -22 15 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -21 3 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -21 15 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -16 4 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -16 14 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -15 5 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -15 13 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -14 6 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -14 12 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -13 11 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -39 21 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 -39 21 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -38 16 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 -38 16 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -38 22 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 22 202 -38 22 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -37 37 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 -37 37 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -36 36 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -36 36 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -36 38 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -36 38 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -34 20 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 18 202 -34 20 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -34 35 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 -34 35 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -33 35 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -33 35 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -24 11 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 -24 11 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -23 6 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -23 6 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -23 12 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill 12 202 -23 12 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -22 5 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 -22 5 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -22 7 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 -22 7 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -22 11 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 -22 11 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -22 13 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 13 202 -22 13 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -21 4 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 -21 4 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -21 14 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill 14 202 -21 14 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -17 6 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -17 6 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -17 12 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill 12 202 -17 12 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -16 7 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 -16 7 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -16 11 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 -16 11 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -15 10 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 -15 10 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -22 10 202 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 8 203 -22 10 203 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -21 7 202 -17 minecraft:dirt
execute if score #zs room matches 5 run fill 7 203 -21 7 203 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -21 11 202 -17 minecraft:dirt
execute if score #zs room matches 5 run fill 11 203 -21 11 203 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -20 6 202 -18 minecraft:dirt
execute if score #zs room matches 5 run fill 6 203 -20 6 203 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -20 12 202 -18 minecraft:dirt
execute if score #zs room matches 5 run fill 12 203 -20 12 203 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -11 2 205 -8 minecraft:calcite
execute if score #zs room matches 5 run fill 1 206 -11 2 206 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -10 3 205 -8 minecraft:calcite
execute if score #zs room matches 5 run fill 3 206 -10 3 206 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -11 3 205 -11 minecraft:diorite
execute if score #zs room matches 5 run fill 3 206 -11 3 206 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -32 38 207 -30 minecraft:calcite
execute if score #zs room matches 6 run fill 36 208 -32 38 208 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -20 1 207 -18 minecraft:calcite
execute if score #zs room matches 6 run fill 1 208 -20 1 208 -18 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -34 38 207 -33 minecraft:diorite
execute if score #zs room matches 6 run fill 36 208 -34 38 208 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -22 1 207 -21 minecraft:diorite
execute if score #zs room matches 6 run fill 1 208 -22 1 208 -21 minecraft:podzol
execute if score #zs room matches 6 run fill 6 199 -37 7 199 -36 minecraft:clay
execute if score #zs room matches 6 run fill 6 200 -37 7 200 -36 minecraft:water
execute if score #zs room matches 6 run fill 11 199 -37 13 199 -36 minecraft:clay
execute if score #zs room matches 6 run fill 11 200 -37 13 200 -36 minecraft:water
execute if score #zs room matches 6 run fill 8 199 -36 10 199 -35 minecraft:clay
execute if score #zs room matches 6 run fill 8 200 -36 10 200 -35 minecraft:water
execute if score #zs room matches 6 run fill 32 199 -33 32 199 -31 minecraft:clay
execute if score #zs room matches 6 run fill 32 200 -33 32 200 -31 minecraft:water
execute if score #zs room matches 6 run fill 21 199 -32 23 199 -30 minecraft:clay
execute if score #zs room matches 6 run fill 21 200 -32 23 200 -30 minecraft:water
execute if score #zs room matches 6 run fill 30 199 -32 31 199 -30 minecraft:clay
execute if score #zs room matches 6 run fill 30 200 -32 31 200 -30 minecraft:water
execute if score #zs room matches 6 run fill 24 199 -31 29 199 -29 minecraft:clay
execute if score #zs room matches 6 run fill 24 200 -31 29 200 -29 minecraft:water
execute if score #zs room matches 6 run fill 15 199 -25 16 199 -23 minecraft:clay
execute if score #zs room matches 6 run fill 15 200 -25 16 200 -23 minecraft:water
execute if score #zs room matches 6 run fill 17 199 -24 17 199 -10 minecraft:clay
execute if score #zs room matches 6 run fill 17 200 -24 17 200 -10 minecraft:water
execute if score #zs room matches 6 run fill 16 199 -22 16 199 -10 minecraft:clay
execute if score #zs room matches 6 run fill 16 200 -22 16 200 -10 minecraft:water
execute if score #zs room matches 6 run fill 18 199 -20 18 199 -10 minecraft:clay
execute if score #zs room matches 6 run fill 18 200 -20 18 200 -10 minecraft:water
execute if score #zs room matches 6 run fill 15 199 -15 15 199 -10 minecraft:clay
execute if score #zs room matches 6 run fill 15 200 -15 15 200 -10 minecraft:water
execute if score #zs room matches 6 run fill 14 199 -14 14 199 -10 minecraft:clay
execute if score #zs room matches 6 run fill 14 200 -14 14 200 -10 minecraft:water
execute if score #zs room matches 6 run fill 13 199 -13 13 199 -11 minecraft:clay
execute if score #zs room matches 6 run fill 13 200 -13 13 200 -11 minecraft:water
execute if score #zs room matches 6 run fill 10 199 -9 11 199 -8 minecraft:clay
execute if score #zs room matches 6 run fill 10 200 -9 11 200 -8 minecraft:water
execute if score #zs room matches 6 run fill 9 199 -8 9 199 -7 minecraft:clay
execute if score #zs room matches 6 run fill 9 200 -8 9 200 -7 minecraft:water
execute if score #zs room matches 6 run fill 12 199 -8 12 199 -7 minecraft:clay
execute if score #zs room matches 6 run fill 12 200 -8 12 200 -7 minecraft:water
execute if score #zs room matches 6 run fill 5 199 -7 8 199 -6 minecraft:clay
execute if score #zs room matches 6 run fill 5 200 -7 8 200 -6 minecraft:water
execute if score #zs room matches 6 run fill 13 199 -7 18 199 -6 minecraft:clay
execute if score #zs room matches 6 run fill 13 200 -7 18 200 -6 minecraft:water
execute if score #zs room matches 6 run fill 15 200 -26 17 200 -26 minecraft:sand
execute if score #zs room matches 6 run fill 14 200 -25 14 200 -25 minecraft:sand
execute if score #zs room matches 6 run fill 17 200 -25 18 200 -25 minecraft:sand
execute if score #zs room matches 6 run fill 18 200 -24 18 200 -21 minecraft:sand
execute if score #zs room matches 6 run fill 19 200 -21 19 200 -21 minecraft:sand
execute if score #zs room matches 6 run fill 12 200 -12 12 200 -10 minecraft:sand
execute if score #zs room matches 6 run fill 13 200 -10 13 200 -9 minecraft:sand
execute if score #zs room matches 6 run fill 14 200 -9 18 200 -9 minecraft:sand
execute if score #zs room matches 6 run setblock 6 200 -7 minecraft:seagrass
execute if score #zs room matches 6 run setblock 7 200 -36 minecraft:seagrass
execute if score #zs room matches 6 run setblock 8 200 -35 minecraft:seagrass
execute if score #zs room matches 6 run setblock 9 200 -36 minecraft:seagrass
execute if score #zs room matches 6 run setblock 9 200 -35 minecraft:seagrass
execute if score #zs room matches 6 run setblock 9 200 -8 minecraft:seagrass
execute if score #zs room matches 6 run setblock 10 200 -35 minecraft:seagrass
execute if score #zs room matches 6 run setblock 11 200 -37 minecraft:seagrass
execute if score #zs room matches 6 run setblock 11 200 -9 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock 12 200 -37 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock 13 200 -37 minecraft:seagrass
execute if score #zs room matches 6 run setblock 13 200 -36 minecraft:seagrass
execute if score #zs room matches 6 run setblock 13 200 -7 minecraft:seagrass
execute if score #zs room matches 6 run setblock 13 200 -6 minecraft:seagrass
execute if score #zs room matches 6 run setblock 16 200 -25 minecraft:seagrass
execute if score #zs room matches 6 run setblock 16 200 -22 minecraft:seagrass
execute if score #zs room matches 6 run setblock 16 200 -19 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock 17 200 -16 minecraft:seagrass
execute if score #zs room matches 6 run setblock 17 200 -10 minecraft:seagrass
execute if score #zs room matches 6 run setblock 18 200 -15 minecraft:seagrass
execute if score #zs room matches 6 run setblock 18 200 -6 minecraft:seagrass
execute if score #zs room matches 6 run setblock 24 200 -31 minecraft:seagrass
execute if score #zs room matches 6 run setblock 27 200 -30 minecraft:seagrass
execute if score #zs room matches 6 run setblock 28 200 -30 minecraft:seagrass
execute if score #zs room matches 6 run setblock 29 200 -31 minecraft:seagrass
execute if score #zs room matches 6 run setblock 30 200 -31 minecraft:seagrass
execute if score #zs room matches 6 run setblock 32 200 -33 minecraft:seagrass
execute if score #zs room matches 6 positioned 16 203 -36 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned 18 203 -37 run function rlk:room/prop/fo_crates
execute if score #zs room matches 6 positioned 7 204 -17 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 6 positioned 26 201 -37 run function rlk:room/prop/fo_crates
execute if score #zs room matches 6 positioned 7 201 -12 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 31 201 -37 run function rlk:room/prop/fo_rock
execute if score #zs room matches 6 positioned 10 201 -39 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned 20 201 -22 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 6 positioned 22 202 -35 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned 35 201 -39 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 6 positioned 4 203 -19 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned 11 203 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 5 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 23 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 12 201 -11 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 13 203 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 9 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 9 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 15 202 -36 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 8 204 -22 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 21 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 37 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 18 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 5 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 6 204 -18 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 14 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 11 201 -7 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 1 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 4 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 5 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 3 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 17 202 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 11 204 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 19 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 3 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 run setblock 1 209 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 1 209 -21 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 1 209 -20 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 1 207 -11 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 1 207 -10 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 1 207 -8 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 2 207 -11 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 2 207 -8 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 3 207 -11 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 3 207 -9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 3 207 -8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 36 209 -34 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 36 209 -33 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 36 209 -32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 36 209 -31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 37 209 -33 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 38 209 -34 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 38 209 -33 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 38 209 -32 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 38 209 -31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 38 209 -30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned 23 201 -25 run function rlk:room/prop/fo_tree_b
return 7
