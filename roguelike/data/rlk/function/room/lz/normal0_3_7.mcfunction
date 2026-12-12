# 구역 건설 (normal0_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -21 39 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -40 39 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -40 39 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -21 58 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -39 58 208 -22 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -39 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 25 200 -59 26 200 -57 minecraft:moss_block
execute if score #zs room matches 4 run fill 22 200 -53 23 200 -51 minecraft:moss_block
execute if score #zs room matches 4 run fill 27 200 -53 28 200 -51 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 44 200 -37 48 200 -35 minecraft:moss_block
execute if score #zs room matches 4 run fill 28 200 -52 30 200 -51 minecraft:calcite
execute if score #zs room matches 4 run fill 21 200 -54 23 200 -52 minecraft:gravel
execute if score #zs room matches 4 run fill 26 200 -52 30 200 -49 minecraft:gravel
execute if score #zs room matches 4 run fill 23 200 -54 27 200 -52 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 20 201 -60 20 201 -57 minecraft:prismarine
execute if score #zs room matches 4 run fill 20 208 -53 20 210 -53 minecraft:diorite
execute if score #zs room matches 4 run fill 20 210 -60 20 210 -57 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 210 -58 20 210 -53 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 209 -53 20 210 -53 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 206 -58 20 207 -53 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 209 -45 39 210 -44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -41 39 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -52 39 210 -51 minecraft:calcite
execute if score #zs room matches 4 run fill 39 201 -56 39 201 -52 minecraft:calcite
execute if score #zs room matches 4 run fill 38 210 -60 38 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 29 206 -60 33 206 -60 minecraft:calcite
execute if score #zs room matches 4 run fill 34 210 -60 39 210 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 32 201 -60 37 202 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 209 -38 20 210 -36 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 209 -31 20 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 207 -30 20 209 -30 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 208 -23 20 209 -21 minecraft:prismarine
execute if score #zs room matches 4 run fill 24 209 -21 29 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 32 209 -21 32 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 21 205 -21 21 206 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 59 209 -25 59 210 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 209 -29 59 209 -26 minecraft:diorite
execute if score #zs room matches 4 run fill 59 201 -33 59 203 -32 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 204 -30 59 207 -25 minecraft:calcite
execute if score #zs room matches 4 run fill 43 204 -40 43 206 -40 minecraft:calcite
execute if score #zs room matches 4 run fill 54 201 -40 57 203 -40 minecraft:calcite
execute if score #zs room matches 4 run fill 41 201 -40 45 201 -40 minecraft:calcite
execute if score #zs room matches 4 run fill 45 203 -40 50 206 -40 minecraft:prismarine
execute if score #zs room matches 4 run fill 45 201 -40 50 204 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 49 205 -40 51 205 -40 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 44 208 -21 44 209 -21 minecraft:diorite
execute if score #zs room matches 4 run fill 46 210 -21 51 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 54 204 -21 57 204 -21 minecraft:diorite
execute if score #zs room matches 4 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -21 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 39 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -39 58 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 32 201 -55 34 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -45 26 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -44 25 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -41 25 201 -40 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -40 24 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -40 33 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -39 23 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -39 28 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 -39 34 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -39 51 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -38 27 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -38 29 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -38 33 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -38 35 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -37 26 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 -36 31 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -36 35 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -36 52 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 -36 58 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -35 30 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -35 36 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -35 57 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -33 39 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -32 37 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -30 39 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -28 45 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 -27 45 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 -26 43 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 -25 34 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 -25 44 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -24 36 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -24 42 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -23 38 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -23 41 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -22 39 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -54 32 201 -54 minecraft:calcite
execute if score #zs room matches 4 run fill 32 202 -54 32 202 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 -54 34 201 -54 minecraft:calcite
execute if score #zs room matches 4 run fill 34 202 -54 34 202 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -54 33 201 -54 minecraft:dirt
execute if score #zs room matches 4 run fill 33 202 -54 33 202 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -43 25 201 -42 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 -43 25 202 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -41 24 201 -41 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 -41 24 202 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -40 23 201 -40 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 -40 23 202 -40 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -39 52 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill 52 202 -39 52 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 -39 58 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill 58 202 -39 58 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -37 53 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 53 202 -37 53 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 -37 57 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 57 202 -37 57 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 -36 56 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 54 202 -36 56 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -30 38 201 -24 minecraft:dirt
execute if score #zs room matches 4 run fill 37 202 -30 38 202 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -29 36 201 -25 minecraft:dirt
execute if score #zs room matches 4 run fill 36 202 -29 36 202 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -28 39 201 -23 minecraft:dirt
execute if score #zs room matches 4 run fill 39 202 -28 39 202 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -27 43 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill 40 202 -27 43 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -26 42 201 -25 minecraft:dirt
execute if score #zs room matches 4 run fill 40 202 -26 42 202 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -24 41 201 -24 minecraft:dirt
execute if score #zs room matches 4 run fill 40 202 -24 41 202 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -53 38 202 -53 minecraft:calcite
execute if score #zs room matches 4 run fill 32 203 -53 38 203 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -52 38 202 -51 minecraft:calcite
execute if score #zs room matches 4 run fill 33 203 -52 38 203 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -50 35 202 -49 minecraft:calcite
execute if score #zs room matches 4 run fill 32 203 -50 35 203 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -48 32 202 -48 minecraft:calcite
execute if score #zs room matches 4 run fill 32 203 -48 32 203 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -48 38 202 -48 minecraft:calcite
execute if score #zs room matches 4 run fill 36 203 -48 38 203 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -52 32 202 -51 minecraft:diorite
execute if score #zs room matches 4 run fill 32 203 -52 32 203 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -50 38 202 -49 minecraft:diorite
execute if score #zs room matches 4 run fill 36 203 -50 38 203 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -48 35 202 -48 minecraft:diorite
execute if score #zs room matches 4 run fill 33 203 -48 35 203 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -39 57 202 -38 minecraft:dirt
execute if score #zs room matches 4 run fill 53 203 -39 57 203 -38 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 -37 56 202 -37 minecraft:dirt
execute if score #zs room matches 4 run fill 54 203 -37 56 203 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -23 32 205 -22 minecraft:calcite
execute if score #zs room matches 4 run fill 30 206 -23 32 206 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -22 33 205 -22 minecraft:calcite
execute if score #zs room matches 4 run fill 33 206 -22 33 206 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -23 29 205 -22 minecraft:diorite
execute if score #zs room matches 4 run fill 28 206 -23 29 206 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -23 33 205 -23 minecraft:diorite
execute if score #zs room matches 4 run fill 33 206 -23 33 206 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -38 31 207 -37 minecraft:calcite
execute if score #zs room matches 4 run fill 30 208 -38 31 208 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -38 36 207 -36 minecraft:calcite
execute if score #zs room matches 4 run fill 36 208 -38 36 208 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -37 35 207 -37 minecraft:calcite
execute if score #zs room matches 4 run fill 35 208 -37 35 208 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -37 37 207 -37 minecraft:calcite
execute if score #zs room matches 4 run fill 37 208 -37 37 208 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -36 30 207 -36 minecraft:calcite
execute if score #zs room matches 4 run fill 29 208 -36 30 208 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 -32 49 207 -32 minecraft:calcite
execute if score #zs room matches 4 run fill 48 208 -32 49 208 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -37 29 207 -37 minecraft:diorite
execute if score #zs room matches 4 run fill 29 208 -37 29 208 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 -33 49 207 -33 minecraft:diorite
execute if score #zs room matches 4 run fill 48 208 -33 49 208 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 29 199 -50 29 199 -48 minecraft:clay
execute if score #zs room matches 4 run fill 29 200 -50 29 200 -48 minecraft:water
execute if score #zs room matches 4 run fill 30 199 -49 31 199 -47 minecraft:clay
execute if score #zs room matches 4 run fill 30 200 -49 31 200 -47 minecraft:water
execute if score #zs room matches 4 run fill 26 199 -48 26 199 -46 minecraft:clay
execute if score #zs room matches 4 run fill 26 200 -48 26 200 -46 minecraft:water
execute if score #zs room matches 4 run fill 32 199 -47 38 199 -46 minecraft:clay
execute if score #zs room matches 4 run fill 32 200 -47 38 200 -46 minecraft:water
execute if score #zs room matches 4 run fill 33 199 -45 38 199 -45 minecraft:clay
execute if score #zs room matches 4 run fill 33 200 -45 38 200 -45 minecraft:water
execute if score #zs room matches 4 run fill 25 199 -39 26 199 -38 minecraft:clay
execute if score #zs room matches 4 run fill 25 200 -39 26 200 -38 minecraft:water
execute if score #zs room matches 4 run fill 21 199 -38 24 199 -37 minecraft:clay
execute if score #zs room matches 4 run fill 21 200 -38 24 200 -37 minecraft:water
execute if score #zs room matches 4 run fill 25 199 -37 25 199 -37 minecraft:clay
execute if score #zs room matches 4 run fill 25 200 -37 25 200 -37 minecraft:water
execute if score #zs room matches 4 run fill 51 199 -31 53 199 -30 minecraft:clay
execute if score #zs room matches 4 run fill 51 200 -31 53 200 -30 minecraft:water
execute if score #zs room matches 4 run fill 54 199 -29 55 199 -27 minecraft:clay
execute if score #zs room matches 4 run fill 54 200 -29 55 200 -27 minecraft:water
execute if score #zs room matches 4 run fill 50 199 -27 53 199 -27 minecraft:clay
execute if score #zs room matches 4 run fill 50 200 -27 53 200 -27 minecraft:water
execute if score #zs room matches 4 run fill 51 199 -26 53 199 -26 minecraft:clay
execute if score #zs room matches 4 run fill 51 200 -26 53 200 -26 minecraft:water
execute if score #zs room matches 4 run fill 27 200 -49 28 200 -47 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 51 200 -29 53 200 -28 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 31 200 -46 31 200 -45 minecraft:sand
execute if score #zs room matches 4 run fill 32 200 -45 32 200 -44 minecraft:sand
execute if score #zs room matches 4 run fill 33 200 -44 38 200 -44 minecraft:sand
execute if score #zs room matches 4 run fill 26 200 -40 27 200 -40 minecraft:sand
execute if score #zs room matches 4 run fill 27 200 -39 27 200 -39 minecraft:sand
execute if score #zs room matches 4 run fill 55 200 -30 56 200 -30 minecraft:sand
execute if score #zs room matches 4 run fill 56 200 -29 56 200 -29 minecraft:sand
execute if score #zs room matches 4 run fill 56 200 -27 56 200 -27 minecraft:sand
execute if score #zs room matches 4 run fill 54 200 -26 54 200 -26 minecraft:sand
execute if score #zs room matches 4 run setblock 21 200 -37 minecraft:seagrass
execute if score #zs room matches 4 run setblock 24 200 -38 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 30 200 -49 minecraft:seagrass
execute if score #zs room matches 4 run setblock 34 200 -46 minecraft:seagrass
execute if score #zs room matches 4 run setblock 37 200 -45 minecraft:seagrass
execute if score #zs room matches 4 run setblock 38 200 -45 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 positioned 33 201 -59 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 5 positioned 38 203 -28 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 5 positioned 23 201 -59 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned 45 201 -37 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned 53 204 -39 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned 37 201 -55 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned 40 201 -35 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned 45 201 -29 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 5 positioned 44 201 -22 run function rlk:room/prop/fo_bench
execute if score #zs room matches 5 positioned 24 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 49 201 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 49 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 27 201 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 53 201 -32 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 30 201 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 33 202 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 28 201 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 39 203 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 36 204 -52 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 22 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 22 201 -33 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 43 202 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 38 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 28 201 -44 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 26 201 -31 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 55 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 36 204 -52 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 21 203 -41 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 53 201 -29 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 39 202 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 23 201 -53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 22 203 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 46 201 -25 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 36 202 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 run setblock 28 207 -23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 29 209 -36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 29 207 -23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 30 209 -38 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 30 209 -36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 30 207 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 31 207 -22 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 32 207 -23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 33 207 -23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 35 209 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 36 209 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 48 209 -32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 49 209 -33 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 49 209 -32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned 41 201 -37 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 6 positioned 44 201 -33 run function rlk:room/prop/fo_tree
return 6
