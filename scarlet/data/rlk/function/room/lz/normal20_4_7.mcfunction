# 구역 건설 (normal20_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 40 -41 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 40 -60 209 59 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 40 -41 209 40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 59 -41 209 59 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 41 -41 208 58 minecraft:air
execute if score #zs room matches 1 run fill -59 209 41 -41 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 20 -22 209 20 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 21 -22 208 39 minecraft:air
execute if score #zs room matches 2 run fill -39 209 21 -22 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 40 -21 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 59 -21 209 59 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 40 -21 208 58 minecraft:air
execute if score #zs room matches 3 run fill -40 209 40 -21 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 40 -1 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 40 -1 209 59 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 40 -2 209 40 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 59 -2 209 59 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 41 -2 208 58 minecraft:air
execute if score #zs room matches 4 run fill -20 209 41 -2 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -38 200 49 -35 200 51 minecraft:gravel
execute if score #zs room matches 5 run fill -29 200 51 -27 200 53 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -41 200 42 -38 200 44 minecraft:gravel
execute if score #zs room matches 5 run fill -39 200 50 -35 200 51 minecraft:calcite
execute if score #zs room matches 5 run fill -58 200 45 -56 200 46 minecraft:gravel
execute if score #zs room matches 5 run fill -49 200 44 -48 200 46 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -60 203 51 -60 204 55 minecraft:calcite
execute if score #zs room matches 5 run fill -60 201 54 -60 202 57 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 202 52 -60 202 55 minecraft:calcite
execute if score #zs room matches 5 run fill -60 201 41 -60 201 46 minecraft:calcite
execute if score #zs room matches 5 run fill -60 201 40 -57 201 40 minecraft:diorite
execute if score #zs room matches 5 run fill -47 201 40 -45 202 40 minecraft:diorite
execute if score #zs room matches 5 run fill -60 206 40 -56 206 40 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -55 209 40 -51 210 40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -52 210 40 -50 210 40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 40 -56 210 40 minecraft:diorite
execute if score #zs room matches 5 run fill -49 207 59 -48 207 59 minecraft:diorite
execute if score #zs room matches 5 run fill -59 209 59 -56 210 59 minecraft:diorite
execute if score #zs room matches 5 run fill -49 203 59 -47 203 59 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 210 24 -40 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 210 28 -40 210 29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 32 -40 209 36 minecraft:diorite
execute if score #zs room matches 5 run fill -40 207 28 -40 208 32 minecraft:calcite
execute if score #zs room matches 5 run fill -21 209 21 -21 210 23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 202 25 -21 202 29 minecraft:diorite
execute if score #zs room matches 5 run fill -21 210 20 -21 210 24 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -21 210 35 -21 210 39 minecraft:calcite
execute if score #zs room matches 5 run fill -21 210 24 -21 210 29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -23 204 20 -22 205 20 minecraft:moss_block
execute if score #zs room matches 5 run fill -26 210 20 -26 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -24 202 20 -21 205 20 minecraft:calcite
execute if score #zs room matches 5 run fill -40 210 59 -40 210 59 minecraft:prismarine
execute if score #zs room matches 5 run fill -37 201 59 -35 204 59 minecraft:prismarine
execute if score #zs room matches 5 run fill -1 205 56 -1 208 58 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 207 52 -1 210 53 minecraft:calcite
execute if score #zs room matches 5 run fill -1 210 58 -1 210 58 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 207 54 -1 210 56 minecraft:moss_block
execute if score #zs room matches 5 run fill -6 209 40 -5 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -10 202 40 -9 205 40 minecraft:calcite
execute if score #zs room matches 5 run fill -9 201 40 -8 201 40 minecraft:moss_block
execute if score #zs room matches 5 run fill -16 210 59 -13 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -8 203 59 -4 204 59 minecraft:prismarine
execute if score #zs room matches 5 run fill -15 210 59 -12 210 59 minecraft:calcite
execute if score #zs room matches 5 run fill -14 201 59 -13 201 59 minecraft:diorite
execute if score #zs room matches 5 run fill -18 209 59 -17 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -5 208 59 -2 208 59 minecraft:diorite
execute if score #zs room matches 5 run fill -60 210 40 -60 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 40 -41 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 59 -41 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 41 -41 210 58 minecraft:air
execute if score #zs room matches 5 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 21 -22 210 39 minecraft:air
execute if score #zs room matches 5 run fill -40 210 59 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 40 -21 210 58 minecraft:air
execute if score #zs room matches 5 run fill -1 210 40 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 40 -2 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 59 -2 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 41 -2 210 58 minecraft:air
execute if score #zs room matches 5 run fill -24 201 24 -24 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 25 -23 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 26 -25 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 30 -25 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 31 -25 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 33 -23 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 36 -25 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 37 -26 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 38 -27 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 40 -29 201 41 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 41 -20 201 53 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 41 -11 201 47 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 41 -6 201 41 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 42 -29 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 42 -8 201 43 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 43 -26 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 44 -25 201 52 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 44 -9 201 47 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 45 -28 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 45 -21 201 53 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 46 -10 201 47 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 48 -16 201 49 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 50 -48 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 50 -17 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 51 -52 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 51 -48 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 52 -18 201 52 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 58 -49 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 36 -23 201 37 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 36 -23 202 37 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 37 -25 201 43 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 37 -25 202 43 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 38 -26 201 42 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 38 -26 202 42 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 41 -21 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill -21 202 41 -21 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 41 -8 201 41 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 41 -8 202 41 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 42 -9 201 43 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 42 -9 202 43 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 43 -22 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 43 -22 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 44 -10 201 45 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 44 -10 202 45 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 51 -49 201 57 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 51 -49 202 57 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 58 -51 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 58 -51 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 38 -23 202 42 minecraft:dirt
execute if score #zs room matches 5 run fill -24 203 38 -23 203 42 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 40 -21 202 40 minecraft:dirt
execute if score #zs room matches 5 run fill -22 203 40 -21 203 40 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 41 -22 202 42 minecraft:dirt
execute if score #zs room matches 5 run fill -22 203 41 -22 203 42 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 30 -34 207 30 minecraft:calcite
execute if score #zs room matches 5 run fill -36 208 30 -34 208 30 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 31 -35 207 31 minecraft:calcite
execute if score #zs room matches 5 run fill -36 208 31 -35 208 31 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 57 -17 207 58 minecraft:calcite
execute if score #zs room matches 5 run fill -18 208 57 -17 208 58 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 58 -19 207 58 minecraft:calcite
execute if score #zs room matches 5 run fill -20 208 58 -19 208 58 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 29 -34 207 29 minecraft:diorite
execute if score #zs room matches 5 run fill -35 208 29 -34 208 29 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 34 -22 207 39 minecraft:diorite
execute if score #zs room matches 5 run fill -22 208 34 -22 208 39 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 57 -19 207 57 minecraft:diorite
execute if score #zs room matches 5 run fill -20 208 57 -19 208 57 minecraft:podzol
execute if score #zs room matches 5 run fill -46 186 40 -42 199 51 minecraft:stone
execute if score #zs room matches 5 run fill -60 186 42 -52 199 48 minecraft:stone
execute if score #zs room matches 5 run fill -50 186 42 -45 199 48 minecraft:stone
execute if score #zs room matches 5 run fill -43 186 42 -40 199 48 minecraft:stone
execute if score #zs room matches 5 run fill -46 186 53 -42 199 59 minecraft:stone
execute if score #zs room matches 5 run fill -45 186 41 -43 186 50 minecraft:clay
execute if score #zs room matches 5 run fill -45 187 41 -43 188 50 minecraft:water
execute if score #zs room matches 5 run fill -45 189 41 -43 201 50 minecraft:air
execute if score #zs room matches 5 run fill -59 186 43 -53 186 47 minecraft:clay
execute if score #zs room matches 5 run fill -59 187 43 -53 188 47 minecraft:water
execute if score #zs room matches 5 run fill -59 189 43 -53 201 47 minecraft:air
execute if score #zs room matches 5 run fill -49 186 43 -46 186 47 minecraft:clay
execute if score #zs room matches 5 run fill -49 187 43 -46 188 47 minecraft:water
execute if score #zs room matches 5 run fill -49 189 43 -46 201 47 minecraft:air
execute if score #zs room matches 5 run fill -42 186 43 -41 186 47 minecraft:clay
execute if score #zs room matches 5 run fill -42 187 43 -41 188 47 minecraft:water
execute if score #zs room matches 5 run fill -42 189 43 -41 201 47 minecraft:air
execute if score #zs room matches 5 run fill -45 186 54 -43 186 58 minecraft:clay
execute if score #zs room matches 5 run fill -45 187 54 -43 188 58 minecraft:water
execute if score #zs room matches 5 run fill -45 189 54 -43 201 58 minecraft:air
execute if score #zs room matches 5 run fill -37 199 34 -35 199 36 minecraft:clay
execute if score #zs room matches 5 run fill -37 200 34 -35 200 36 minecraft:water
execute if score #zs room matches 5 run fill -34 199 35 -32 199 36 minecraft:clay
execute if score #zs room matches 5 run fill -34 200 35 -32 200 36 minecraft:water
execute if score #zs room matches 5 run fill -29 199 35 -29 199 36 minecraft:clay
execute if score #zs room matches 5 run fill -29 200 35 -29 200 36 minecraft:water
execute if score #zs room matches 5 run fill -39 199 36 -38 199 37 minecraft:clay
execute if score #zs room matches 5 run fill -39 200 36 -38 200 37 minecraft:water
execute if score #zs room matches 5 run fill -34 199 40 -33 199 40 minecraft:clay
execute if score #zs room matches 5 run fill -34 200 40 -33 200 40 minecraft:water
execute if score #zs room matches 5 run fill -35 199 41 -34 199 41 minecraft:clay
execute if score #zs room matches 5 run fill -35 200 41 -34 200 41 minecraft:water
execute if score #zs room matches 5 run fill -36 199 42 -35 199 42 minecraft:clay
execute if score #zs room matches 5 run fill -36 200 42 -35 200 42 minecraft:water
execute if score #zs room matches 5 run fill -37 199 45 -36 199 45 minecraft:clay
execute if score #zs room matches 5 run fill -37 200 45 -36 200 45 minecraft:water
execute if score #zs room matches 5 run fill -38 199 48 -36 199 58 minecraft:clay
execute if score #zs room matches 5 run fill -38 200 48 -36 200 58 minecraft:water
execute if score #zs room matches 5 run fill -40 199 50 -39 199 56 minecraft:clay
execute if score #zs room matches 5 run fill -40 200 50 -39 200 56 minecraft:water
execute if score #zs room matches 5 run fill -9 199 50 -8 199 54 minecraft:clay
execute if score #zs room matches 5 run fill -9 200 50 -8 200 54 minecraft:water
execute if score #zs room matches 5 run fill -54 199 51 -53 199 58 minecraft:clay
execute if score #zs room matches 5 run fill -54 200 51 -53 200 58 minecraft:water
execute if score #zs room matches 5 run fill -35 199 51 -35 199 58 minecraft:clay
execute if score #zs room matches 5 run fill -35 200 51 -35 200 58 minecraft:water
execute if score #zs room matches 5 run fill -55 199 52 -55 199 58 minecraft:clay
execute if score #zs room matches 5 run fill -55 200 52 -55 200 58 minecraft:water
execute if score #zs room matches 5 run fill -13 199 52 -12 199 53 minecraft:clay
execute if score #zs room matches 5 run fill -13 200 52 -12 200 53 minecraft:water
execute if score #zs room matches 5 run fill -56 199 53 -56 199 58 minecraft:clay
execute if score #zs room matches 5 run fill -56 200 53 -56 200 58 minecraft:water
execute if score #zs room matches 5 run fill -17 199 53 -14 199 54 minecraft:clay
execute if score #zs room matches 5 run fill -17 200 53 -14 200 54 minecraft:water
execute if score #zs room matches 5 run fill -11 199 53 -10 199 54 minecraft:clay
execute if score #zs room matches 5 run fill -11 200 53 -10 200 54 minecraft:water
execute if score #zs room matches 5 run fill -34 199 55 -34 199 56 minecraft:clay
execute if score #zs room matches 5 run fill -34 200 55 -34 200 56 minecraft:water
execute if score #zs room matches 5 run fill -8 199 55 -8 199 55 minecraft:clay
execute if score #zs room matches 5 run fill -8 200 55 -8 200 55 minecraft:water
execute if score #zs room matches 5 run fill -39 199 57 -39 199 58 minecraft:clay
execute if score #zs room matches 5 run fill -39 200 57 -39 200 58 minecraft:water
execute if score #zs room matches 5 run fill -30 200 35 -30 200 36 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -31 200 36 -31 200 37 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -36 200 43 -35 200 44 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -37 200 46 -36 200 46 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -38 200 47 -37 200 47 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -35 200 33 -34 200 33 minecraft:sand
execute if score #zs room matches 5 run fill -38 200 34 -38 200 34 minecraft:sand
execute if score #zs room matches 5 run fill -34 200 34 -34 200 34 minecraft:sand
execute if score #zs room matches 5 run fill -36 200 37 -36 200 37 minecraft:sand
execute if score #zs room matches 5 run fill -34 200 37 -34 200 37 minecraft:sand
execute if score #zs room matches 5 run fill -36 200 47 -36 200 47 minecraft:sand
execute if score #zs room matches 5 run fill -8 200 49 -8 200 49 minecraft:sand
execute if score #zs room matches 5 run fill -10 200 50 -10 200 51 minecraft:sand
execute if score #zs room matches 5 run fill -56 200 51 -55 200 51 minecraft:sand
execute if score #zs room matches 5 run fill -57 200 52 -56 200 52 minecraft:sand
execute if score #zs room matches 5 run fill -57 200 53 -57 200 58 minecraft:sand
execute if score #zs room matches 5 run fill -7 200 55 -7 200 56 minecraft:sand
execute if score #zs room matches 5 run fill -33 200 56 -33 200 57 minecraft:sand
execute if score #zs room matches 5 run fill -8 200 56 -8 200 56 minecraft:sand
execute if score #zs room matches 5 run fill -40 200 57 -40 200 58 minecraft:sand
execute if score #zs room matches 5 run fill -34 200 57 -34 200 58 minecraft:sand
execute if score #zs room matches 5 run setblock -55 200 58 minecraft:seagrass
execute if score #zs room matches 5 run setblock -54 200 53 minecraft:seagrass
execute if score #zs room matches 5 run setblock -54 200 57 minecraft:seagrass
execute if score #zs room matches 5 run setblock -54 200 58 minecraft:seagrass
execute if score #zs room matches 5 run setblock -53 200 58 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -39 200 52 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -39 200 55 minecraft:seagrass
execute if score #zs room matches 5 run setblock -39 200 57 minecraft:seagrass
execute if score #zs room matches 5 run setblock -38 200 48 minecraft:seagrass
execute if score #zs room matches 5 run setblock -38 200 56 minecraft:seagrass
execute if score #zs room matches 5 run setblock -38 200 57 minecraft:seagrass
execute if score #zs room matches 5 run setblock -37 200 35 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -37 200 48 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -37 200 51 minecraft:seagrass
execute if score #zs room matches 5 run setblock -37 200 54 minecraft:seagrass
execute if score #zs room matches 5 run setblock -36 200 49 minecraft:seagrass
execute if score #zs room matches 5 run setblock -36 200 51 minecraft:seagrass
execute if score #zs room matches 5 run setblock -36 200 53 minecraft:seagrass
execute if score #zs room matches 5 run setblock -36 200 54 minecraft:seagrass
execute if score #zs room matches 5 run setblock -35 200 42 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock -35 200 57 minecraft:seagrass
execute if score #zs room matches 5 run setblock -35 200 58 minecraft:seagrass
execute if score #zs room matches 5 run setblock -34 200 36 minecraft:seagrass
execute if score #zs room matches 5 run setblock -34 200 56 minecraft:seagrass
execute if score #zs room matches 5 run setblock -33 200 36 minecraft:seagrass
execute if score #zs room matches 5 run setblock -29 200 36 minecraft:seagrass
execute if score #zs room matches 5 run setblock -17 200 53 minecraft:seagrass
execute if score #zs room matches 5 run setblock -16 200 54 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -14 200 54 minecraft:seagrass
execute if score #zs room matches 5 run setblock -8 200 54 minecraft:seagrass
execute if score #zs room matches 5 run setblock -8 200 55 minecraft:seagrass
execute if score #zs room matches 6 positioned -31 201 58 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned -39 201 29 run function rlk:room/prop/fo_crates
execute if score #zs room matches 8 positioned -24 201 23 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -52 201 46 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 10 positioned -31 202 41 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned -22 202 48 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned -49 203 52 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -22 201 26 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -24 201 55 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned -50 202 58 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned -44 201 53 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned -25 203 39 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -12 201 41 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned -19 201 43 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -26 202 32 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -31 201 30 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -38 201 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -29 202 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -7 201 55 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -52 201 42 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -59 201 54 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -22 201 58 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -17 201 47 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -38 201 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -46 201 48 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -58 201 54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -23 202 26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -25 202 45 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -22 201 54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -26 202 45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -37 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -59 201 53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -39 201 31 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -57 202 50 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -19 202 52 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -49 201 48 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -17 202 49 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -11 201 51 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -29 201 51 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -15 201 50 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -30 201 46 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -30 202 28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -26 203 39 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -5 201 46 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -32 201 22 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -16 201 52 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -58 201 47 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -16 201 51 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -10 202 46 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -26 201 22 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -50 201 49 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -28 201 58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 run setblock -35 209 29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -35 209 30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -34 209 30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -22 209 37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -22 209 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -22 209 39 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -20 209 57 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -19 209 57 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -19 209 58 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -18 209 57 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -17 209 57 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -17 209 58 minecraft:birch_leaves[persistent=true] keep
return 11
