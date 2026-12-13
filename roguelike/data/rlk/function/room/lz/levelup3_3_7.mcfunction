# 구역 건설 (levelup3_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -60 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -42 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -42 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -42 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 -40 -41 208 -22 minecraft:air
execute if score #zs room matches 3 run fill -59 209 -40 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -23 200 -28 -22 200 -27 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 200 -39 -38 200 -37 minecraft:moss_block
execute if score #zs room matches 4 run fill -29 200 -33 -26 200 -31 minecraft:moss_block
execute if score #zs room matches 4 run fill -47 200 -59 -45 200 -57 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -51 200 -25 -49 200 -24 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 205 -44 -60 207 -41 minecraft:prismarine
execute if score #zs room matches 4 run fill -60 207 -58 -60 208 -55 minecraft:diorite
execute if score #zs room matches 4 run fill -60 204 -47 -60 205 -45 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 205 -56 -60 206 -56 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 210 -50 -41 210 -47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 203 -51 -41 206 -48 minecraft:calcite
execute if score #zs room matches 4 run fill -41 209 -55 -41 210 -51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -58 208 -60 -54 210 -60 minecraft:diorite
execute if score #zs room matches 4 run fill -48 202 -60 -43 203 -60 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -44 210 -60 -44 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -54 208 -60 -53 209 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -53 201 -60 -52 203 -60 minecraft:calcite
execute if score #zs room matches 4 run fill -42 202 -60 -41 204 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 210 -35 -60 210 -31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 209 -26 -60 210 -23 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 209 -26 -60 210 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -60 209 -33 -60 210 -30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 -37 -60 210 -37 minecraft:diorite
execute if score #zs room matches 5 run fill -53 206 -21 -48 206 -21 minecraft:prismarine
execute if score #zs room matches 5 run fill -50 209 -21 -47 210 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -49 209 -21 -45 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -48 210 -21 -46 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 -31 -21 210 -27 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 210 -24 -21 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 -28 -21 210 -26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 207 -30 -21 210 -29 minecraft:moss_block
execute if score #zs room matches 5 run fill -35 202 -40 -32 202 -40 minecraft:diorite
execute if score #zs room matches 5 run fill -27 201 -40 -23 201 -40 minecraft:diorite
execute if score #zs room matches 5 run fill -37 210 -40 -37 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -39 210 -40 -34 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -35 209 -40 -33 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -31 210 -40 -26 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -28 210 -21 -23 210 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -27 210 -21 -23 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -35 201 -21 -32 201 -21 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -37 204 -21 -35 206 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -41 210 -60 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -60 -42 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -59 -42 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -59 201 -59 -59 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -59 -52 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -56 -58 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -56 -53 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -55 -54 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -54 -55 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -49 -57 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -48 -58 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -48 -54 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -47 -53 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -46 -52 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -44 -50 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -43 -49 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -42 -56 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -42 -50 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -42 -48 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -40 -47 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -38 -57 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -38 -49 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -37 -58 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -36 -56 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -36 -50 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -35 -51 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -35 -49 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -35 -38 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -34 -55 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -34 -43 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -34 -37 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -33 -42 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -33 -38 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -33 -36 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -32 -35 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -31 -44 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -28 -43 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -28 -37 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -27 -42 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -27 -38 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -26 -44 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 -26 -39 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -59 -54 201 -57 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 -59 -54 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -56 -55 201 -56 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 -56 -55 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -43 -53 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 -43 -53 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -42 -54 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 -42 -54 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -42 -51 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 -42 -51 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -41 -56 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -56 202 -41 -56 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -41 -50 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -41 -50 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -39 -57 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 -39 -57 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -39 -49 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 -39 -49 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 -33 -39 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill -41 202 -33 -39 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -32 -42 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 -32 -42 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -32 -38 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -32 -38 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -31 -43 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 -31 -43 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -31 -37 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -31 -37 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -57 -59 206 -57 minecraft:calcite
execute if score #zs room matches 5 run fill -59 207 -57 -59 207 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -52 -59 206 -52 minecraft:calcite
execute if score #zs room matches 5 run fill -59 207 -52 -59 207 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -56 -59 206 -53 minecraft:diorite
execute if score #zs room matches 5 run fill -59 207 -56 -59 207 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -38 -47 207 -37 minecraft:calcite
execute if score #zs room matches 5 run fill -48 208 -38 -47 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -36 -48 207 -36 minecraft:calcite
execute if score #zs room matches 5 run fill -49 208 -36 -48 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -35 -35 207 -34 minecraft:calcite
execute if score #zs room matches 6 run fill -36 208 -35 -35 208 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 -37 -49 207 -37 minecraft:diorite
execute if score #zs room matches 6 run fill -49 208 -37 -49 208 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -44 199 -55 -42 199 -43 minecraft:clay
execute if score #zs room matches 6 run fill -44 200 -55 -42 200 -43 minecraft:water
execute if score #zs room matches 6 run fill -45 199 -54 -45 199 -44 minecraft:clay
execute if score #zs room matches 6 run fill -45 200 -54 -45 200 -44 minecraft:water
execute if score #zs room matches 6 run fill -55 199 -52 -51 199 -49 minecraft:clay
execute if score #zs room matches 6 run fill -55 200 -52 -51 200 -49 minecraft:water
execute if score #zs room matches 6 run fill -56 199 -51 -56 199 -49 minecraft:clay
execute if score #zs room matches 6 run fill -56 200 -51 -56 200 -49 minecraft:water
execute if score #zs room matches 6 run fill -50 199 -51 -50 199 -49 minecraft:clay
execute if score #zs room matches 6 run fill -50 200 -51 -50 200 -49 minecraft:water
execute if score #zs room matches 6 run fill -49 199 -50 -49 199 -49 minecraft:clay
execute if score #zs room matches 6 run fill -49 200 -50 -49 200 -49 minecraft:water
execute if score #zs room matches 6 run fill -46 199 -50 -46 199 -49 minecraft:clay
execute if score #zs room matches 6 run fill -46 200 -50 -46 200 -49 minecraft:water
execute if score #zs room matches 6 run fill -53 199 -48 -51 199 -48 minecraft:clay
execute if score #zs room matches 6 run fill -53 200 -48 -51 200 -48 minecraft:water
execute if score #zs room matches 6 run fill -45 199 -40 -43 199 -40 minecraft:clay
execute if score #zs room matches 6 run fill -45 200 -40 -43 200 -40 minecraft:water
execute if score #zs room matches 6 run fill -31 199 -39 -29 199 -36 minecraft:clay
execute if score #zs room matches 6 run fill -31 200 -39 -29 200 -36 minecraft:water
execute if score #zs room matches 6 run fill -59 199 -36 -59 199 -24 minecraft:clay
execute if score #zs room matches 6 run fill -59 200 -36 -59 200 -24 minecraft:water
execute if score #zs room matches 6 run fill -58 199 -35 -58 199 -24 minecraft:clay
execute if score #zs room matches 6 run fill -58 200 -35 -58 200 -24 minecraft:water
execute if score #zs room matches 6 run fill -45 199 -35 -43 199 -35 minecraft:clay
execute if score #zs room matches 6 run fill -45 200 -35 -43 200 -35 minecraft:water
execute if score #zs room matches 6 run fill -30 199 -35 -28 199 -27 minecraft:clay
execute if score #zs room matches 6 run fill -30 200 -35 -28 200 -27 minecraft:water
execute if score #zs room matches 6 run fill -57 199 -34 -57 199 -24 minecraft:clay
execute if score #zs room matches 6 run fill -57 200 -34 -57 200 -24 minecraft:water
execute if score #zs room matches 6 run fill -56 199 -33 -55 199 -28 minecraft:clay
execute if score #zs room matches 6 run fill -56 200 -33 -55 200 -28 minecraft:water
execute if score #zs room matches 6 run fill -34 199 -32 -31 199 -27 minecraft:clay
execute if score #zs room matches 6 run fill -34 200 -32 -31 200 -27 minecraft:water
execute if score #zs room matches 6 run fill -27 199 -28 -27 199 -27 minecraft:clay
execute if score #zs room matches 6 run fill -27 200 -28 -27 200 -27 minecraft:water
execute if score #zs room matches 6 run fill -56 199 -27 -56 199 -27 minecraft:clay
execute if score #zs room matches 6 run fill -56 200 -27 -56 200 -27 minecraft:water
execute if score #zs room matches 6 run fill -48 200 -50 -48 200 -49 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -47 200 -49 -47 200 -48 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -45 200 -39 -43 200 -36 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -45 200 -56 -42 200 -56 minecraft:sand
execute if score #zs room matches 6 run fill -46 200 -55 -45 200 -55 minecraft:sand
execute if score #zs room matches 6 run fill -46 200 -54 -46 200 -51 minecraft:sand
execute if score #zs room matches 6 run fill -56 200 -53 -56 200 -53 minecraft:sand
execute if score #zs room matches 6 run fill -54 200 -53 -53 200 -53 minecraft:sand
execute if score #zs room matches 6 run fill -50 200 -53 -50 200 -53 minecraft:sand
execute if score #zs room matches 6 run fill -57 200 -51 -57 200 -50 minecraft:sand
execute if score #zs room matches 6 run fill -49 200 -51 -49 200 -51 minecraft:sand
execute if score #zs room matches 6 run fill -50 200 -48 -49 200 -48 minecraft:sand
execute if score #zs room matches 6 run fill -46 200 -48 -46 200 -43 minecraft:sand
execute if score #zs room matches 6 run fill -52 200 -47 -51 200 -47 minecraft:sand
execute if score #zs room matches 6 run fill -45 200 -43 -45 200 -42 minecraft:sand
execute if score #zs room matches 6 run fill -44 200 -42 -42 200 -42 minecraft:sand
execute if score #zs room matches 6 run fill -59 200 -37 -59 200 -37 minecraft:sand
execute if score #zs room matches 6 run fill -32 200 -33 -31 200 -33 minecraft:sand
execute if score #zs room matches 6 run fill -27 200 -29 -27 200 -29 minecraft:sand
execute if score #zs room matches 6 run fill -55 200 -27 -55 200 -27 minecraft:sand
execute if score #zs room matches 6 run fill -35 200 -27 -35 200 -27 minecraft:sand
execute if score #zs room matches 6 run fill -59 200 -23 -57 200 -23 minecraft:sand
execute if score #zs room matches 6 run setblock -59 200 -28 minecraft:seagrass
execute if score #zs room matches 6 run setblock -58 200 -28 minecraft:seagrass
execute if score #zs room matches 6 run setblock -58 200 -25 minecraft:seagrass
execute if score #zs room matches 6 run setblock -58 200 -24 minecraft:seagrass
execute if score #zs room matches 6 run setblock -57 200 -24 minecraft:seagrass
execute if score #zs room matches 6 run setblock -55 200 -51 minecraft:seagrass
execute if score #zs room matches 6 run setblock -55 200 -50 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock -55 200 -29 minecraft:seagrass
execute if score #zs room matches 6 run setblock -54 200 -49 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock -53 200 -52 minecraft:seagrass
execute if score #zs room matches 6 run setblock -52 200 -52 minecraft:seagrass
execute if score #zs room matches 6 run setblock -51 200 -49 minecraft:seagrass
execute if score #zs room matches 6 run setblock -51 200 -48 minecraft:seagrass
execute if score #zs room matches 6 run setblock -45 200 -47 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock -45 200 -40 minecraft:seagrass
execute if score #zs room matches 6 run setblock -44 200 -45 minecraft:seagrass
execute if score #zs room matches 6 run setblock -44 200 -35 minecraft:seagrass
execute if score #zs room matches 6 run setblock -43 200 -48 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock -42 200 -55 minecraft:seagrass
execute if score #zs room matches 6 run setblock -42 200 -46 minecraft:seagrass
execute if score #zs room matches 6 run setblock -34 200 -30 minecraft:seagrass
execute if score #zs room matches 6 run setblock -34 200 -28 minecraft:seagrass
execute if score #zs room matches 6 run setblock -32 200 -29 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock -31 200 -39 minecraft:seagrass
execute if score #zs room matches 6 run setblock -31 200 -31 minecraft:seagrass
execute if score #zs room matches 6 run setblock -30 200 -32 minecraft:seagrass
execute if score #zs room matches 6 run setblock -29 200 -28 minecraft:seagrass
execute if score #zs room matches 6 run setblock -28 200 -30 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock -27 200 -28 minecraft:seagrass
execute if score #zs room matches 6 positioned -55 202 -44 run function rlk:room/prop/fo_rock
execute if score #zs room matches 6 positioned -39 203 -29 run function rlk:room/prop/fo_crates
execute if score #zs room matches 6 positioned -40 201 -36 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -43 202 -27 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned -38 201 -37 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -56 203 -40 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -36 201 -39 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -40 201 -39 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -48 201 -54 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned -44 202 -24 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -55 202 -55 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -45 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -54 203 -38 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -47 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -55 203 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -58 202 -45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -26 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -52 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -56 202 -55 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -49 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -42 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -42 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -43 201 -42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -36 202 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -28 201 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -34 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -41 203 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -45 202 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -54 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -47 201 -41 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -41 202 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -26 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -56 203 -37 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -48 202 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -48 201 -53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 run setblock -59 208 -56 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -59 208 -55 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -59 208 -54 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -49 209 -36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -47 209 -37 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -36 209 -35 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -36 209 -34 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -35 209 -35 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -35 209 -34 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned -48 201 -57 run function rlk:room/prop/fo_tree_b
return 7
