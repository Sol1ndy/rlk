# 구역 건설 (levelup10_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -1 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -1 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -59 18 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -59 18 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -40 18 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -40 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -6 200 -35 -4 200 -32 minecraft:calcite
execute if score #zs room matches 4 run fill -4 200 -23 0 200 -22 minecraft:moss_block
execute if score #zs room matches 4 run fill 10 200 -34 12 200 -32 minecraft:gravel
execute if score #zs room matches 4 run fill 4 200 -25 5 200 -23 minecraft:calcite
execute if score #zs room matches 4 run fill 10 200 -30 13 200 -27 minecraft:gravel
execute if score #zs room matches 4 run fill 4 200 -32 7 200 -31 minecraft:gravel
execute if score #zs room matches 4 run fill -17 200 -37 -15 200 -36 minecraft:calcite
execute if score #zs room matches 4 run fill -20 201 -36 -20 201 -31 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 208 -35 -20 208 -30 minecraft:calcite
execute if score #zs room matches 4 run fill -20 208 -33 -20 210 -28 minecraft:prismarine
execute if score #zs room matches 4 run fill -20 207 -35 -20 209 -35 minecraft:moss_block
execute if score #zs room matches 4 run fill -15 206 -40 -14 208 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -9 210 -40 -8 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -19 209 -40 -17 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -5 209 -40 -5 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -6 210 -40 -6 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -5 210 -21 -2 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -4 209 -21 -4 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -9 201 -21 -6 201 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 0 209 -41 0 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 203 -59 19 205 -55 minecraft:diorite
execute if score #zs room matches 4 run fill 19 209 -55 19 210 -51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 205 -48 19 206 -46 minecraft:diorite
execute if score #zs room matches 4 run fill 19 207 -57 19 209 -56 minecraft:diorite
execute if score #zs room matches 4 run fill 19 209 -55 19 210 -51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 -57 19 203 -53 minecraft:diorite
execute if score #zs room matches 4 run fill 11 209 -60 12 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 13 201 -60 17 201 -60 minecraft:diorite
execute if score #zs room matches 4 run fill 13 210 -60 14 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 17 209 -60 19 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 9 206 -60 11 209 -60 minecraft:calcite
execute if score #zs room matches 4 run fill 16 210 -60 17 210 -60 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 209 -27 19 209 -22 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 204 -29 19 206 -29 minecraft:diorite
execute if score #zs room matches 4 run fill 19 210 -24 19 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 206 -32 19 206 -31 minecraft:calcite
execute if score #zs room matches 4 run fill 19 210 -29 19 210 -27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 10 208 -21 15 208 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 3 210 -21 3 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 1 210 -21 4 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -59 18 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -40 18 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 1 201 -56 3 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -54 1 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -54 3 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -54 13 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -51 8 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -51 12 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -50 8 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -50 10 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -49 6 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -49 9 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -48 5 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -48 7 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -47 12 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -35 18 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -34 15 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -29 -11 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -28 -17 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -28 -13 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -27 -14 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -27 -11 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -26 -15 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -26 16 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -23 -16 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -23 18 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -22 -15 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -54 12 201 -54 minecraft:diorite
execute if score #zs room matches 5 run fill 12 202 -54 12 202 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -54 2 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -54 2 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -53 1 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -53 1 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -53 3 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 -53 3 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -53 12 201 -52 minecraft:dirt
execute if score #zs room matches 5 run fill 12 202 -53 12 202 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -51 5 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 -51 5 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -50 6 201 -50 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -50 6 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -34 18 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 -34 18 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -32 16 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 -32 16 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -26 17 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 -26 17 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -25 -12 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -25 -12 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -25 18 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill 18 202 -25 18 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -24 -13 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 -24 -13 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -23 -15 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -23 -15 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -54 5 202 -52 minecraft:calcite
execute if score #zs room matches 5 run fill 4 203 -54 5 203 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -52 11 202 -52 minecraft:calcite
execute if score #zs room matches 5 run fill 6 203 -52 11 203 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -55 11 202 -55 minecraft:diorite
execute if score #zs room matches 5 run fill 4 203 -55 11 203 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -54 11 202 -53 minecraft:diorite
execute if score #zs room matches 5 run fill 6 203 -54 11 203 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -32 18 202 -27 minecraft:dirt
execute if score #zs room matches 5 run fill 17 203 -32 18 203 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -26 18 202 -26 minecraft:dirt
execute if score #zs room matches 5 run fill 18 203 -26 18 203 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -36 14 205 -36 minecraft:calcite
execute if score #zs room matches 5 run fill 13 206 -36 14 206 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -37 14 205 -37 minecraft:diorite
execute if score #zs room matches 5 run fill 13 206 -37 14 206 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -59 10 207 -59 minecraft:calcite
execute if score #zs room matches 5 run fill 5 208 -59 10 208 -59 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -49 12 207 -49 minecraft:calcite
execute if score #zs room matches 5 run fill 11 208 -49 12 208 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -48 12 207 -48 minecraft:calcite
execute if score #zs room matches 5 run fill 12 208 -48 12 208 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -38 5 207 -37 minecraft:calcite
execute if score #zs room matches 5 run fill 5 208 -38 5 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -37 4 207 -37 minecraft:calcite
execute if score #zs room matches 5 run fill 4 208 -37 4 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -37 6 207 -37 minecraft:calcite
execute if score #zs room matches 5 run fill 6 208 -37 6 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -27 -12 207 -26 minecraft:calcite
execute if score #zs room matches 5 run fill -12 208 -27 -12 208 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -26 -13 207 -25 minecraft:calcite
execute if score #zs room matches 5 run fill -14 208 -26 -13 208 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -48 11 207 -48 minecraft:diorite
execute if score #zs room matches 5 run fill 11 208 -48 11 208 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -36 5 207 -36 minecraft:diorite
execute if score #zs room matches 5 run fill 5 208 -36 5 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -27 -13 207 -27 minecraft:diorite
execute if score #zs room matches 5 run fill -13 208 -27 -13 208 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -9 186 -40 0 199 -31 minecraft:stone
execute if score #zs room matches 6 run fill -9 186 -32 -3 199 -28 minecraft:stone
execute if score #zs room matches 7 run fill -9 186 -26 -3 199 -21 minecraft:stone
execute if score #zs room matches 7 run fill -8 186 -39 -1 186 -32 minecraft:clay
execute if score #zs room matches 7 run fill -8 187 -39 -1 188 -32 minecraft:water
execute if score #zs room matches 7 run fill -8 189 -39 -1 201 -32 minecraft:air
execute if score #zs room matches 7 run fill -8 186 -31 -4 186 -29 minecraft:clay
execute if score #zs room matches 7 run fill -8 187 -31 -4 188 -29 minecraft:water
execute if score #zs room matches 8 run fill -8 189 -31 -4 201 -29 minecraft:air
execute if score #zs room matches 9 run fill -8 186 -25 -4 186 -22 minecraft:clay
execute if score #zs room matches 9 run fill -8 187 -25 -4 188 -22 minecraft:water
execute if score #zs room matches 9 run fill -8 189 -25 -4 201 -22 minecraft:air
execute if score #zs room matches 9 run fill 5 199 -47 8 199 -43 minecraft:clay
execute if score #zs room matches 9 run fill 5 200 -47 8 200 -43 minecraft:water
execute if score #zs room matches 9 run fill 9 199 -46 9 199 -43 minecraft:clay
execute if score #zs room matches 9 run fill 9 200 -46 9 200 -43 minecraft:water
execute if score #zs room matches 9 run fill 6 199 -42 8 199 -42 minecraft:clay
execute if score #zs room matches 9 run fill 6 200 -42 8 200 -42 minecraft:water
execute if score #zs room matches 9 run fill 6 199 -41 7 199 -41 minecraft:clay
execute if score #zs room matches 9 run fill 6 200 -41 7 200 -41 minecraft:water
execute if score #zs room matches 9 run fill 10 199 -40 11 199 -40 minecraft:clay
execute if score #zs room matches 9 run fill 10 200 -40 11 200 -40 minecraft:water
execute if score #zs room matches 9 run fill -15 199 -39 -14 199 -37 minecraft:clay
execute if score #zs room matches 9 run fill -15 200 -39 -14 200 -37 minecraft:water
execute if score #zs room matches 9 run fill 10 199 -35 11 199 -35 minecraft:clay
execute if score #zs room matches 9 run fill 10 200 -35 11 200 -35 minecraft:water
execute if score #zs room matches 9 run fill -15 199 -34 -11 199 -33 minecraft:clay
execute if score #zs room matches 9 run fill -15 200 -34 -11 200 -33 minecraft:water
execute if score #zs room matches 9 run fill -14 199 -32 -11 199 -31 minecraft:clay
execute if score #zs room matches 9 run fill -14 200 -32 -11 200 -31 minecraft:water
execute if score #zs room matches 9 run fill -13 199 -30 -11 199 -30 minecraft:clay
execute if score #zs room matches 9 run fill -13 200 -30 -11 200 -30 minecraft:water
execute if score #zs room matches 9 run fill 3 199 -30 5 199 -27 minecraft:clay
execute if score #zs room matches 9 run fill 3 200 -30 5 200 -27 minecraft:water
execute if score #zs room matches 9 run fill 2 199 -29 2 199 -22 minecraft:clay
execute if score #zs room matches 9 run fill 2 200 -29 2 200 -22 minecraft:water
execute if score #zs room matches 9 run fill 1 199 -27 1 199 -22 minecraft:clay
execute if score #zs room matches 9 run fill 1 200 -27 1 200 -22 minecraft:water
execute if score #zs room matches 9 run fill 0 199 -26 0 199 -22 minecraft:clay
execute if score #zs room matches 9 run fill 0 200 -26 0 200 -22 minecraft:water
execute if score #zs room matches 9 run fill 3 199 -26 3 199 -22 minecraft:clay
execute if score #zs room matches 9 run fill 3 200 -26 3 200 -22 minecraft:water
execute if score #zs room matches 9 run fill 10 200 -39 11 200 -36 minecraft:spruce_planks
execute if score #zs room matches 9 run fill -16 200 -36 -15 200 -36 minecraft:spruce_planks
execute if score #zs room matches 9 run fill -15 200 -35 -14 200 -35 minecraft:spruce_planks
execute if score #zs room matches 9 run fill 8 200 -48 8 200 -48 minecraft:sand
execute if score #zs room matches 9 run fill 4 200 -47 4 200 -47 minecraft:sand
execute if score #zs room matches 9 run fill 10 200 -45 10 200 -42 minecraft:sand
execute if score #zs room matches 9 run fill 4 200 -44 4 200 -42 minecraft:sand
execute if score #zs room matches 9 run fill 5 200 -42 5 200 -42 minecraft:sand
execute if score #zs room matches 9 run fill -13 200 -35 -12 200 -35 minecraft:sand
execute if score #zs room matches 9 run fill -15 200 -32 -15 200 -32 minecraft:sand
execute if score #zs room matches 9 run fill 2 200 -31 4 200 -31 minecraft:sand
execute if score #zs room matches 9 run fill -15 200 -30 -14 200 -30 minecraft:sand
execute if score #zs room matches 9 run fill 2 200 -30 2 200 -30 minecraft:sand
execute if score #zs room matches 9 run fill 1 200 -29 1 200 -28 minecraft:sand
execute if score #zs room matches 9 run fill 0 200 -28 0 200 -27 minecraft:sand
execute if score #zs room matches 9 run fill -1 200 -27 -1 200 -22 minecraft:sand
execute if score #zs room matches 9 run setblock -15 200 -34 minecraft:seagrass
execute if score #zs room matches 9 run setblock -14 200 -39 minecraft:seagrass
execute if score #zs room matches 9 run setblock -14 200 -38 minecraft:seagrass
execute if score #zs room matches 9 run setblock -14 200 -33 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock -13 200 -33 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 9 run setblock -11 200 -31 minecraft:seagrass
execute if score #zs room matches 9 run setblock 0 200 -23 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 9 run setblock 1 200 -22 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock 3 200 -28 minecraft:seagrass
execute if score #zs room matches 9 run setblock 3 200 -27 minecraft:seagrass
execute if score #zs room matches 9 run setblock 3 200 -26 minecraft:seagrass
execute if score #zs room matches 9 run setblock 4 200 -29 minecraft:seagrass
execute if score #zs room matches 9 run setblock 7 200 -41 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 9 run setblock 8 200 -47 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock 8 200 -46 minecraft:seagrass
execute if score #zs room matches 9 run setblock 8 200 -42 minecraft:seagrass
execute if score #zs room matches 9 run setblock 10 200 -40 minecraft:seagrass
execute if score #zs room matches 9 positioned 1 201 -45 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned 2 201 -36 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -19 202 -27 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned -19 201 -32 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned 18 201 -37 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned 15 201 -44 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned -3 201 -28 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 12 202 -45 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned -8 201 -28 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned 7 204 -55 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned 18 201 -41 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned 15 201 -50 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 9 positioned -8 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -9 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 3 203 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 6 201 -39 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 11 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 4 201 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 0 201 -29 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 10 202 -47 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 13 201 -57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -7 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 11 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -3 201 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 9 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 14 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 17 201 -55 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 16 203 -31 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -12 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -18 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 2 202 -55 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 2 201 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 4 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned -2 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 1 201 -45 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 16 203 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 1 201 -45 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned -1 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -2 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 2 201 -47 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 run setblock -14 209 -25 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -13 209 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -12 209 -27 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -12 209 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 4 209 -37 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 5 209 -38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 6 209 -59 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 6 209 -37 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 7 209 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 8 209 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 9 209 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 11 209 -49 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 12 209 -49 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 13 207 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 13 207 -36 minecraft:birch_leaves[persistent=true] keep
return 10
