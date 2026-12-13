# 구역 건설 (levelup11_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 20 -41 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 39 -41 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 21 -41 208 38 minecraft:air
execute if score #zs room matches 1 run fill -59 209 21 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 3 run fill -40 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -31 200 11 -27 200 14 minecraft:moss_block
execute if score #zs room matches 4 run fill -37 200 33 -36 200 35 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -60 210 30 -60 210 35 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 32 -60 210 33 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 202 30 -60 205 32 minecraft:moss_block
execute if score #zs room matches 4 run fill -52 201 20 -47 203 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 206 20 -55 209 20 minecraft:calcite
execute if score #zs room matches 4 run fill -59 208 20 -55 210 20 minecraft:diorite
execute if score #zs room matches 4 run fill -56 209 20 -52 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -57 210 39 -55 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -54 209 39 -51 209 39 minecraft:calcite
execute if score #zs room matches 4 run fill -40 207 4 -40 207 7 minecraft:prismarine
execute if score #zs room matches 4 run fill -40 208 3 -40 208 6 minecraft:prismarine
execute if score #zs room matches 4 run fill -40 209 9 -40 210 11 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 209 17 -40 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 201 1 -40 202 3 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 210 3 -40 210 7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 205 8 -21 208 10 minecraft:calcite
execute if score #zs room matches 4 run fill -21 202 0 -21 203 0 minecraft:diorite
execute if score #zs room matches 4 run fill -26 210 0 -26 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -36 210 0 -36 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -22 201 0 -22 203 0 minecraft:diorite
execute if score #zs room matches 4 run fill -21 202 24 -21 205 27 minecraft:calcite
execute if score #zs room matches 4 run fill -21 202 33 -21 205 35 minecraft:diorite
execute if score #zs room matches 4 run fill -21 202 25 -21 205 30 minecraft:moss_block
execute if score #zs room matches 4 run fill -36 201 39 -33 202 39 minecraft:diorite
execute if score #zs room matches 4 run fill -29 209 39 -29 210 39 minecraft:diorite
execute if score #zs room matches 4 run fill -38 209 39 -33 210 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 209 39 -38 210 39 minecraft:calcite
execute if score #zs room matches 4 run fill -27 210 39 -24 210 39 minecraft:calcite
execute if score #zs room matches 4 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 20 -41 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 21 -41 210 38 minecraft:air
execute if score #zs room matches 4 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 4 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 4 run fill -31 201 1 -31 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 1 -23 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 3 -30 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 3 -24 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 4 -29 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 4 -25 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 5 -26 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 19 -33 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 20 -38 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 20 -32 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 21 -44 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 21 -39 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 21 -31 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 21 -24 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 22 -51 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 22 -43 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 22 -37 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 22 -33 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 22 -27 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 22 -22 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 23 -52 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 23 -42 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 23 -33 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 23 -23 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 24 -53 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 24 -42 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 24 -37 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 24 -35 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 24 -29 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 25 -36 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 26 -24 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 28 -22 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 29 -52 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 29 -44 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 30 -53 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 30 -51 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 30 -45 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 30 -43 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 31 -46 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 33 -40 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 34 -43 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 34 -39 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 35 -44 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 35 -38 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 36 -45 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 36 -37 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 1 -24 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -30 202 1 -24 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 3 -25 201 3 minecraft:dirt
execute if score #zs room matches 4 run fill -29 202 3 -25 202 3 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 4 -26 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -28 202 4 -26 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 22 -46 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 22 -46 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 23 -51 201 29 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 23 -51 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 23 -45 201 29 minecraft:dirt
execute if score #zs room matches 5 run fill -45 202 23 -45 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 24 -52 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 24 -52 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 24 -44 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 24 -44 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 34 -40 201 34 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 34 -40 202 34 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 35 -42 201 35 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 35 -42 202 35 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 35 -39 201 35 minecraft:dirt
execute if score #zs room matches 5 run fill -40 202 35 -39 202 35 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 36 -43 201 36 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 36 -43 202 36 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 36 -38 201 36 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 36 -38 202 36 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 37 -38 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 37 -38 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 38 -39 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 38 -39 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 35 -41 202 36 minecraft:dirt
execute if score #zs room matches 5 run fill -41 203 35 -41 203 36 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 36 -42 202 36 minecraft:dirt
execute if score #zs room matches 5 run fill -42 203 36 -42 203 36 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 36 -40 202 38 minecraft:dirt
execute if score #zs room matches 5 run fill -40 203 36 -40 203 38 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 37 -39 202 37 minecraft:dirt
execute if score #zs room matches 5 run fill -39 203 37 -39 203 37 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 3 -32 206 4 minecraft:calcite
execute if score #zs room matches 5 run fill -33 207 3 -32 207 4 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 23 -37 206 23 minecraft:calcite
execute if score #zs room matches 5 run fill -37 207 23 -37 207 23 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 24 -36 206 24 minecraft:calcite
execute if score #zs room matches 5 run fill -36 207 24 -36 207 24 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 22 -36 206 23 minecraft:diorite
execute if score #zs room matches 5 run fill -36 207 22 -36 207 23 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 23 -35 206 23 minecraft:diorite
execute if score #zs room matches 5 run fill -35 207 23 -35 207 23 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 24 -22 207 27 minecraft:calcite
execute if score #zs room matches 5 run fill -22 208 24 -22 208 27 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 28 -56 207 30 minecraft:calcite
execute if score #zs room matches 5 run fill -56 208 28 -56 208 30 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 29 -57 207 29 minecraft:calcite
execute if score #zs room matches 5 run fill -57 208 29 -57 208 29 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 29 -55 207 29 minecraft:calcite
execute if score #zs room matches 5 run fill -55 208 29 -55 208 29 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 37 -41 207 38 minecraft:calcite
execute if score #zs room matches 5 run fill -42 208 37 -41 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 38 -43 207 38 minecraft:calcite
execute if score #zs room matches 5 run fill -44 208 38 -43 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 23 -22 207 23 minecraft:diorite
execute if score #zs room matches 5 run fill -22 208 23 -22 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 33 -47 207 35 minecraft:diorite
execute if score #zs room matches 5 run fill -47 208 33 -47 208 35 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 34 -48 207 34 minecraft:diorite
execute if score #zs room matches 5 run fill -48 208 34 -48 208 34 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 34 -46 207 34 minecraft:diorite
execute if score #zs room matches 5 run fill -46 208 34 -46 208 34 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 37 -43 207 37 minecraft:diorite
execute if score #zs room matches 5 run fill -44 208 37 -43 208 37 minecraft:podzol
execute if score #zs room matches 5 run fill -35 199 7 -34 199 8 minecraft:clay
execute if score #zs room matches 5 run fill -35 200 7 -34 200 8 minecraft:water
execute if score #zs room matches 5 run fill -23 199 7 -22 199 8 minecraft:clay
execute if score #zs room matches 5 run fill -23 200 7 -22 200 8 minecraft:water
execute if score #zs room matches 5 run fill -36 199 8 -36 199 9 minecraft:clay
execute if score #zs room matches 5 run fill -36 200 8 -36 200 9 minecraft:water
execute if score #zs room matches 5 run fill -33 199 8 -30 199 9 minecraft:clay
execute if score #zs room matches 5 run fill -33 200 8 -30 200 9 minecraft:water
execute if score #zs room matches 5 run fill -27 199 8 -27 199 9 minecraft:clay
execute if score #zs room matches 5 run fill -27 200 8 -27 200 9 minecraft:water
execute if score #zs room matches 5 run fill -24 199 8 -24 199 9 minecraft:clay
execute if score #zs room matches 5 run fill -24 200 8 -24 200 9 minecraft:water
execute if score #zs room matches 5 run fill -39 199 9 -37 199 10 minecraft:clay
execute if score #zs room matches 5 run fill -39 200 9 -37 200 10 minecraft:water
execute if score #zs room matches 5 run fill -29 199 9 -28 199 10 minecraft:clay
execute if score #zs room matches 5 run fill -29 200 9 -28 200 10 minecraft:water
execute if score #zs room matches 5 run fill -41 199 25 -41 199 32 minecraft:clay
execute if score #zs room matches 5 run fill -41 200 25 -41 200 32 minecraft:water
execute if score #zs room matches 5 run fill -40 199 29 -39 199 31 minecraft:clay
execute if score #zs room matches 5 run fill -40 200 29 -39 200 31 minecraft:water
execute if score #zs room matches 5 run fill -36 199 29 -35 199 33 minecraft:clay
execute if score #zs room matches 5 run fill -36 200 29 -35 200 33 minecraft:water
execute if score #zs room matches 5 run fill -42 199 30 -42 199 32 minecraft:clay
execute if score #zs room matches 5 run fill -42 200 30 -42 200 32 minecraft:water
execute if score #zs room matches 5 run fill -43 199 31 -43 199 33 minecraft:clay
execute if score #zs room matches 5 run fill -43 200 31 -43 200 33 minecraft:water
execute if score #zs room matches 5 run fill -55 199 32 -53 199 34 minecraft:clay
execute if score #zs room matches 5 run fill -55 200 32 -53 200 34 minecraft:water
execute if score #zs room matches 5 run fill -44 199 32 -44 199 33 minecraft:clay
execute if score #zs room matches 5 run fill -44 200 32 -44 200 33 minecraft:water
execute if score #zs room matches 5 run fill -54 199 35 -52 199 35 minecraft:clay
execute if score #zs room matches 5 run fill -54 200 35 -52 200 35 minecraft:water
execute if score #zs room matches 5 run fill -53 199 36 -51 199 38 minecraft:clay
execute if score #zs room matches 5 run fill -53 200 36 -51 200 38 minecraft:water
execute if score #zs room matches 5 run fill -26 200 8 -26 200 9 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -25 200 9 -25 200 10 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -38 200 30 -38 200 32 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -37 200 31 -37 200 33 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -41 200 24 -40 200 24 minecraft:sand
execute if score #zs room matches 5 run fill -40 200 25 -40 200 28 minecraft:sand
execute if score #zs room matches 5 run fill -37 200 28 -35 200 28 minecraft:sand
execute if score #zs room matches 5 run fill -40 200 32 -40 200 32 minecraft:sand
execute if score #zs room matches 5 run fill -44 200 34 -44 200 34 minecraft:sand
execute if score #zs room matches 5 run fill -37 200 34 -37 200 34 minecraft:sand
execute if score #zs room matches 5 run setblock -53 200 34 minecraft:seagrass
execute if score #zs room matches 5 run setblock -53 200 37 minecraft:seagrass
execute if score #zs room matches 5 run setblock -43 200 32 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 run setblock -41 200 26 minecraft:seagrass
execute if score #zs room matches 5 run setblock -40 200 31 minecraft:seagrass
execute if score #zs room matches 5 run setblock -33 200 8 minecraft:seagrass
execute if score #zs room matches 5 run setblock -31 200 9 minecraft:seagrass
execute if score #zs room matches 5 run setblock -24 200 8 minecraft:seagrass
execute if score #zs room matches 5 positioned -31 202 23 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 5 positioned -47 203 23 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned -30 201 19 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 5 positioned -39 201 15 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned -25 201 17 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 5 positioned -51 203 23 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 5 positioned -48 203 29 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 5 positioned -42 201 21 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned -56 201 24 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned -34 202 19 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned -29 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -24 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -43 202 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -54 202 27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -25 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -28 201 20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -46 201 37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -29 203 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -22 201 11 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned -34 201 17 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned -39 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -38 201 33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -34 201 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -50 203 28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -55 201 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -30 201 34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -37 201 35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -52 201 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -32 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -29 203 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -23 201 20 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -57 201 33 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned -46 201 35 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned -48 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -28 201 37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 run setblock -57 209 29 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -56 209 30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -55 209 29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -48 209 34 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -47 209 35 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -46 209 34 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -43 209 37 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -42 209 37 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -42 209 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -41 209 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -36 208 23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -36 208 24 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -33 208 3 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -33 208 4 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -32 208 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -22 209 23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -22 209 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -22 209 26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned -25 201 13 run function rlk:room/prop/fo_tree
execute if score #zs room matches 6 positioned -27 201 12 run function rlk:room/prop/fo_tree
execute if score #zs room matches 6 positioned -26 201 13 run function rlk:room/prop/p_grass
return 6
