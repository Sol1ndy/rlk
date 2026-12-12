# 구역 건설 (levelup6_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -40 40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 41 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 40 201 -20 40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -20 58 208 -1 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -20 58 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 40 201 0 40 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 0 58 208 18 minecraft:air
execute if score #zs room matches 3 run fill 41 209 0 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 54 200 -8 56 200 -5 minecraft:calcite
execute if score #zs room matches 4 run fill 45 200 6 47 200 8 minecraft:calcite
execute if score #zs room matches 4 run fill 47 200 5 48 200 8 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 40 209 -31 40 210 -26 minecraft:calcite
execute if score #zs room matches 4 run fill 40 201 -34 40 201 -34 minecraft:calcite
execute if score #zs room matches 4 run fill 40 202 -29 40 202 -25 minecraft:diorite
execute if score #zs room matches 4 run fill 40 206 -38 40 209 -34 minecraft:calcite
execute if score #zs room matches 4 run fill 40 210 -28 40 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 210 -35 59 210 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 -28 59 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 201 -36 59 201 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill 43 210 -40 46 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 47 202 -40 50 204 -40 minecraft:diorite
execute if score #zs room matches 4 run fill 50 209 -40 54 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 49 209 -40 52 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 41 204 -40 46 204 -40 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 40 204 -3 40 205 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 40 210 -9 40 210 -7 minecraft:calcite
execute if score #zs room matches 4 run fill 40 202 -18 40 203 -17 minecraft:diorite
execute if score #zs room matches 4 run fill 59 209 -13 59 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 206 -20 59 207 -15 minecraft:prismarine
execute if score #zs room matches 4 run fill 59 201 -19 59 203 -17 minecraft:prismarine
execute if score #zs room matches 4 run fill 59 210 -8 59 210 -4 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 201 9 40 201 13 minecraft:prismarine
execute if score #zs room matches 4 run fill 40 210 4 40 210 8 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 209 15 40 210 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 201 18 40 201 19 minecraft:calcite
execute if score #zs room matches 4 run fill 59 210 15 59 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 205 17 59 205 19 minecraft:calcite
execute if score #zs room matches 4 run fill 48 201 19 49 202 19 minecraft:calcite
execute if score #zs room matches 4 run fill 45 209 19 46 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 48 209 19 48 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 48 203 19 50 204 19 minecraft:diorite
execute if score #zs room matches 4 run fill 48 202 19 53 204 19 minecraft:prismarine
execute if score #zs room matches 4 run fill 47 204 19 52 205 19 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 -20 58 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 40 210 0 40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 0 58 210 18 minecraft:air
execute if score #zs room matches 4 run fill 43 201 -39 43 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 -38 42 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 -34 51 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 -32 51 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 -32 58 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 -31 57 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 -30 50 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 -30 55 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 -29 49 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 -28 48 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 -25 57 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 -24 58 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -8 42 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 -7 41 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 -6 45 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -5 50 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 -4 51 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 -1 50 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 0 49 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 1 48 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 2 47 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 3 46 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 4 44 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 5 41 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 9 50 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 10 46 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 10 51 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 11 45 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 11 52 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 12 44 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 12 52 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 15 45 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 15 51 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 16 46 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 16 50 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 17 49 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 -26 49 201 -26 minecraft:calcite
execute if score #zs room matches 4 run fill 49 202 -26 49 202 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 -31 58 201 -25 minecraft:dirt
execute if score #zs room matches 4 run fill 58 202 -31 58 202 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 -30 57 201 -26 minecraft:dirt
execute if score #zs room matches 4 run fill 56 202 -30 57 202 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 -28 49 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill 49 202 -28 49 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -6 42 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill 42 202 -6 42 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 -5 41 201 3 minecraft:dirt
execute if score #zs room matches 4 run fill 41 202 -5 41 202 3 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 -5 45 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill 43 202 -5 45 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -4 49 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill 46 202 -4 49 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 -3 49 201 -1 minecraft:dirt
execute if score #zs room matches 4 run fill 49 202 -3 49 202 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -1 42 201 3 minecraft:dirt
execute if score #zs room matches 4 run fill 42 202 -1 42 202 3 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 -1 48 201 0 minecraft:dirt
execute if score #zs room matches 4 run fill 48 202 -1 48 202 0 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 0 43 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill 43 202 0 43 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 0 47 201 1 minecraft:dirt
execute if score #zs room matches 5 run fill 47 202 0 47 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 1 46 201 1 minecraft:dirt
execute if score #zs room matches 5 run fill 44 202 1 46 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 10 49 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill 47 202 10 49 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 11 46 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill 46 202 11 46 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 11 50 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill 50 202 11 50 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 12 45 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 45 202 12 45 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 12 51 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 51 202 12 51 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -29 55 202 -29 minecraft:calcite
execute if score #zs room matches 5 run fill 50 203 -29 55 203 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -28 50 202 -26 minecraft:calcite
execute if score #zs room matches 5 run fill 50 203 -28 50 203 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -26 55 202 -26 minecraft:calcite
execute if score #zs room matches 5 run fill 51 203 -26 55 203 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -28 55 202 -27 minecraft:diorite
execute if score #zs room matches 5 run fill 51 203 -28 55 203 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -4 45 202 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 42 203 -4 45 203 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -3 48 202 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 46 203 -3 48 203 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -1 47 202 -1 minecraft:dirt
execute if score #zs room matches 5 run fill 43 203 -1 47 203 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 0 46 202 0 minecraft:dirt
execute if score #zs room matches 5 run fill 44 203 0 46 203 0 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -18 58 206 -17 minecraft:calcite
execute if score #zs room matches 5 run fill 58 207 -18 58 207 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 2 58 206 6 minecraft:calcite
execute if score #zs room matches 5 run fill 58 207 2 58 207 6 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -19 58 206 -19 minecraft:diorite
execute if score #zs room matches 5 run fill 58 207 -19 58 207 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -16 58 206 -16 minecraft:diorite
execute if score #zs room matches 5 run fill 58 207 -16 58 207 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 1 58 206 1 minecraft:diorite
execute if score #zs room matches 5 run fill 58 207 1 58 207 1 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -18 46 207 -17 minecraft:calcite
execute if score #zs room matches 5 run fill 46 208 -18 46 208 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -17 45 207 -17 minecraft:calcite
execute if score #zs room matches 5 run fill 45 208 -17 45 208 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -17 47 207 -17 minecraft:calcite
execute if score #zs room matches 5 run fill 47 208 -17 47 208 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -16 46 207 -16 minecraft:diorite
execute if score #zs room matches 5 run fill 46 208 -16 46 208 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 56 199 -37 58 199 -33 minecraft:clay
execute if score #zs room matches 5 run fill 56 200 -37 58 200 -33 minecraft:water
execute if score #zs room matches 5 run fill 55 199 -34 55 199 -33 minecraft:clay
execute if score #zs room matches 5 run fill 55 200 -34 55 200 -33 minecraft:water
execute if score #zs room matches 5 run fill 43 199 -29 47 199 -28 minecraft:clay
execute if score #zs room matches 5 run fill 43 200 -29 47 200 -28 minecraft:water
execute if score #zs room matches 5 run fill 41 199 -28 42 199 -27 minecraft:clay
execute if score #zs room matches 5 run fill 41 200 -28 42 200 -27 minecraft:water
execute if score #zs room matches 5 run fill 48 199 -25 50 199 -22 minecraft:clay
execute if score #zs room matches 5 run fill 48 200 -25 50 200 -22 minecraft:water
execute if score #zs room matches 5 run fill 52 199 -5 58 199 -4 minecraft:clay
execute if score #zs room matches 5 run fill 52 200 -5 58 200 -4 minecraft:water
execute if score #zs room matches 5 run fill 52 199 -3 53 199 -1 minecraft:clay
execute if score #zs room matches 5 run fill 52 200 -3 53 200 -1 minecraft:water
execute if score #zs room matches 5 run fill 45 199 4 47 199 8 minecraft:clay
execute if score #zs room matches 5 run fill 45 200 4 47 200 8 minecraft:water
execute if score #zs room matches 5 run fill 44 199 5 44 199 7 minecraft:clay
execute if score #zs room matches 5 run fill 44 200 5 44 200 7 minecraft:water
execute if score #zs room matches 5 run fill 48 199 5 50 199 6 minecraft:clay
execute if score #zs room matches 5 run fill 48 200 5 50 200 6 minecraft:water
execute if score #zs room matches 5 run fill 51 199 6 52 199 7 minecraft:clay
execute if score #zs room matches 5 run fill 51 200 6 52 200 7 minecraft:water
execute if score #zs room matches 5 run fill 41 199 7 41 199 8 minecraft:clay
execute if score #zs room matches 5 run fill 41 200 7 41 200 8 minecraft:water
execute if score #zs room matches 5 run fill 48 199 7 48 199 7 minecraft:clay
execute if score #zs room matches 5 run fill 48 200 7 48 200 7 minecraft:water
execute if score #zs room matches 5 run fill 53 199 7 56 199 8 minecraft:clay
execute if score #zs room matches 5 run fill 53 200 7 56 200 8 minecraft:water
execute if score #zs room matches 5 run fill 43 199 16 44 199 18 minecraft:clay
execute if score #zs room matches 5 run fill 43 200 16 44 200 18 minecraft:water
execute if score #zs room matches 5 run fill 45 199 17 45 199 18 minecraft:clay
execute if score #zs room matches 5 run fill 45 200 17 45 200 18 minecraft:water
execute if score #zs room matches 5 run fill 51 199 17 52 199 18 minecraft:clay
execute if score #zs room matches 5 run fill 51 200 17 52 200 18 minecraft:water
execute if score #zs room matches 5 run fill 46 199 18 50 199 18 minecraft:clay
execute if score #zs room matches 5 run fill 46 200 18 50 200 18 minecraft:water
execute if score #zs room matches 5 run fill 43 200 5 43 200 6 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 42 200 6 42 200 7 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 56 200 -38 58 200 -38 minecraft:sand
execute if score #zs room matches 5 run fill 54 200 -34 54 200 -32 minecraft:sand
execute if score #zs room matches 5 run fill 55 200 -32 55 200 -32 minecraft:sand
execute if score #zs room matches 5 run fill 47 200 -25 47 200 -24 minecraft:sand
execute if score #zs room matches 5 run fill 51 200 -24 51 200 -21 minecraft:sand
execute if score #zs room matches 5 run fill 47 200 -22 47 200 -21 minecraft:sand
execute if score #zs room matches 5 run fill 48 200 -21 50 200 -21 minecraft:sand
execute if score #zs room matches 5 run fill 51 200 -5 51 200 -5 minecraft:sand
execute if score #zs room matches 5 run fill 54 200 -3 54 200 0 minecraft:sand
execute if score #zs room matches 5 run fill 51 200 -1 51 200 0 minecraft:sand
execute if score #zs room matches 5 run fill 52 200 0 53 200 0 minecraft:sand
execute if score #zs room matches 5 run fill 49 200 4 49 200 4 minecraft:sand
execute if score #zs room matches 5 run fill 43 200 7 43 200 7 minecraft:sand
execute if score #zs room matches 5 run fill 44 200 8 44 200 9 minecraft:sand
execute if score #zs room matches 5 run fill 48 200 8 48 200 8 minecraft:sand
execute if score #zs room matches 5 run fill 45 200 9 45 200 9 minecraft:sand
execute if score #zs room matches 5 run fill 42 200 15 43 200 15 minecraft:sand
execute if score #zs room matches 5 run fill 42 200 16 42 200 18 minecraft:sand
execute if score #zs room matches 5 run fill 52 200 16 53 200 16 minecraft:sand
execute if score #zs room matches 5 run fill 53 200 17 53 200 18 minecraft:sand
execute if score #zs room matches 5 run setblock 42 200 -28 minecraft:seagrass
execute if score #zs room matches 5 run setblock 43 200 16 minecraft:seagrass
execute if score #zs room matches 5 run setblock 43 200 17 minecraft:seagrass
execute if score #zs room matches 5 run setblock 45 200 4 minecraft:seagrass
execute if score #zs room matches 5 run setblock 46 200 5 minecraft:seagrass
execute if score #zs room matches 5 run setblock 48 200 -22 minecraft:seagrass
execute if score #zs room matches 5 run setblock 49 200 -25 minecraft:seagrass
execute if score #zs room matches 5 run setblock 49 200 -23 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 50 200 -24 minecraft:seagrass
execute if score #zs room matches 5 run setblock 50 200 6 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 50 200 18 minecraft:seagrass
execute if score #zs room matches 5 run setblock 51 200 7 minecraft:seagrass
execute if score #zs room matches 5 run setblock 52 200 -2 minecraft:seagrass
execute if score #zs room matches 5 run setblock 52 200 18 minecraft:seagrass
execute if score #zs room matches 5 run setblock 53 200 -3 minecraft:seagrass
execute if score #zs room matches 5 run setblock 53 200 -2 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 58 200 -37 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 positioned 53 204 -26 run function rlk:room/prop/fo_crates
execute if score #zs room matches 5 positioned 44 202 12 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned 41 201 -11 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned 46 201 -21 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 5 positioned 56 203 -30 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 5 positioned 44 204 -2 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned 48 203 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 52 201 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 44 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 47 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 49 203 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 41 201 -24 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 41 201 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 41 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 44 202 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 43 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 45 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 50 202 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 56 201 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 55 201 -13 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 56 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 46 202 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 56 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 54 201 -36 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 51 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 54 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 49 203 12 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 50 202 -5 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 50 201 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 55 201 0 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 48 203 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 run setblock 46 209 -18 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 46 209 -17 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 46 209 -16 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 47 209 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 58 208 -18 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 58 208 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 58 208 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 58 208 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 58 208 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 58 208 4 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 58 208 5 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 58 208 6 minecraft:birch_leaves[persistent=true] keep
return 6
