# 구역 건설 (levelup7_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 20 -41 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 20 -42 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 21 -42 208 39 minecraft:air
execute if score #zs room matches 1 run fill -59 209 21 -42 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 40 -41 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 40 -60 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 59 -41 209 59 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 40 -41 208 58 minecraft:air
execute if score #zs room matches 3 run fill -59 209 40 -41 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 40 -21 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 40 -21 209 59 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 40 -22 209 40 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 59 -22 209 59 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 41 -22 208 58 minecraft:air
execute if score #zs room matches 4 run fill -40 209 41 -22 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -30 200 56 -29 200 57 minecraft:moss_block
execute if score #zs room matches 4 run fill -24 200 46 -23 200 49 minecraft:moss_block
execute if score #zs room matches 4 run fill -56 200 47 -55 200 50 minecraft:calcite
execute if score #zs room matches 4 run fill -36 200 49 -33 200 50 minecraft:moss_block
execute if score #zs room matches 4 run fill -27 200 53 -24 200 54 minecraft:calcite
execute if score #zs room matches 4 run fill -60 202 20 -60 203 21 minecraft:prismarine
execute if score #zs room matches 4 run fill -60 204 31 -60 204 31 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -60 208 21 -60 209 23 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 210 38 -60 210 38 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 201 35 -60 201 39 minecraft:diorite
execute if score #zs room matches 4 run fill -60 207 24 -60 208 24 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 201 29 -41 202 29 minecraft:prismarine
execute if score #zs room matches 4 run fill -41 210 28 -41 210 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 209 29 -41 210 34 minecraft:moss_block
execute if score #zs room matches 4 run fill -57 204 20 -54 205 20 minecraft:diorite
execute if score #zs room matches 4 run fill -50 205 20 -49 208 20 minecraft:diorite
execute if score #zs room matches 4 run fill -45 201 20 -41 201 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -57 204 20 -52 207 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -48 209 20 -45 210 20 minecraft:calcite
execute if score #zs room matches 4 run fill -51 209 20 -49 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 201 42 -60 201 46 minecraft:diorite
execute if score #zs room matches 5 run fill -60 209 46 -60 210 47 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 208 50 -60 209 51 minecraft:calcite
execute if score #zs room matches 5 run fill -60 209 54 -60 210 54 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 204 45 -60 206 49 minecraft:prismarine
execute if score #zs room matches 5 run fill -51 209 59 -46 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -48 203 59 -45 205 59 minecraft:calcite
execute if score #zs room matches 5 run fill -57 210 59 -52 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 59 -55 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -53 201 59 -53 204 59 minecraft:diorite
execute if score #zs room matches 5 run fill -59 203 59 -54 204 59 minecraft:diorite
execute if score #zs room matches 5 run fill -21 201 48 -21 201 52 minecraft:dark_prismarine
execute if score #zs room matches 5 run fill -21 210 47 -21 210 52 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 202 40 -21 204 42 minecraft:diorite
execute if score #zs room matches 5 run fill -21 209 48 -21 210 53 minecraft:prismarine
execute if score #zs room matches 5 run fill -28 210 40 -24 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -23 210 40 -21 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -36 201 40 -32 201 40 minecraft:prismarine
execute if score #zs room matches 5 run fill -26 202 59 -23 202 59 minecraft:calcite
execute if score #zs room matches 5 run fill -33 208 59 -33 208 59 minecraft:moss_block
execute if score #zs room matches 5 run fill -24 209 59 -21 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -35 210 59 -31 210 59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 5 run fill -27 207 59 -26 207 59 minecraft:moss_block
execute if score #zs room matches 5 run fill -30 210 59 -26 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -41 210 20 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 20 -42 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 21 -42 210 39 minecraft:air
execute if score #zs room matches 5 run fill -60 210 40 -60 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 59 -41 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 40 -41 210 58 minecraft:air
execute if score #zs room matches 5 run fill -21 210 40 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 40 -22 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 59 -22 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 41 -22 210 58 minecraft:air
execute if score #zs room matches 5 run fill -59 201 23 -56 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 24 -54 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 25 -56 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 25 -53 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 26 -53 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 27 -54 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 27 -52 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 31 -54 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 33 -55 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 34 -57 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 35 -56 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 37 -46 201 41 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 38 -51 201 44 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 38 -45 201 40 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 39 -52 201 43 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 39 -42 201 39 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 41 -38 201 41 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 41 -33 201 43 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 41 -26 201 43 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 42 -47 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 42 -37 201 43 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 43 -50 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 43 -47 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 44 -33 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 44 -27 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 45 -48 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 45 -46 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 45 -28 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 46 -45 201 48 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 46 -29 201 46 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 49 -40 201 49 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 50 -37 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 49 -37 201 49 minecraft:diorite
execute if score #zs room matches 5 run fill -37 202 49 -37 202 49 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 25 -57 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 25 -57 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 27 -56 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill -56 202 27 -56 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 28 -54 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 28 -54 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 31 -55 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 31 -55 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 40 -41 201 41 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 40 -41 202 41 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 41 -45 201 45 minecraft:dirt
execute if score #zs room matches 5 run fill -45 202 41 -45 202 45 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 41 -39 201 41 minecraft:dirt
execute if score #zs room matches 5 run fill -40 202 41 -39 202 41 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 41 -28 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 41 -28 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 42 -46 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill -46 202 42 -46 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 42 -38 201 43 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 42 -38 202 43 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 46 -44 201 48 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 46 -44 202 48 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 47 -40 201 48 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 47 -40 202 48 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 49 -38 201 49 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 49 -38 202 49 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 44 -37 202 47 minecraft:calcite
execute if score #zs room matches 5 run fill -39 203 44 -37 203 47 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 46 -35 202 48 minecraft:calcite
execute if score #zs room matches 5 run fill -36 203 46 -35 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 44 -35 202 45 minecraft:diorite
execute if score #zs room matches 5 run fill -36 203 44 -35 203 45 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 48 -37 202 48 minecraft:diorite
execute if score #zs room matches 5 run fill -39 203 48 -37 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 42 -40 202 45 minecraft:dirt
execute if score #zs room matches 5 run fill -44 203 42 -40 203 45 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 46 -40 202 46 minecraft:dirt
execute if score #zs room matches 6 run fill -43 203 46 -40 203 46 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 44 -53 206 44 minecraft:calcite
execute if score #zs room matches 6 run fill -54 207 44 -53 207 44 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 57 -40 206 58 minecraft:calcite
execute if score #zs room matches 6 run fill -41 207 57 -40 207 58 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 58 -38 206 58 minecraft:calcite
execute if score #zs room matches 6 run fill -39 207 58 -38 207 58 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 43 -53 206 43 minecraft:diorite
execute if score #zs room matches 6 run fill -54 207 43 -53 207 43 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 57 -38 206 57 minecraft:diorite
execute if score #zs room matches 6 run fill -39 207 57 -38 207 57 minecraft:podzol
execute if score #zs room matches 6 run fill -55 201 25 -55 207 27 minecraft:calcite
execute if score #zs room matches 6 run fill -55 208 25 -55 208 27 minecraft:podzol
execute if score #zs room matches 6 run fill -56 201 26 -56 207 26 minecraft:calcite
execute if score #zs room matches 6 run fill -56 208 26 -56 208 26 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 30 -42 207 33 minecraft:calcite
execute if score #zs room matches 6 run fill -44 208 30 -42 208 33 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 43 -48 207 44 minecraft:calcite
execute if score #zs room matches 6 run fill -49 208 43 -48 208 44 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 26 -54 207 26 minecraft:diorite
execute if score #zs room matches 6 run fill -54 208 26 -54 208 26 minecraft:podzol
execute if score #zs room matches 6 run fill -49 199 21 -48 199 22 minecraft:clay
execute if score #zs room matches 6 run fill -49 200 21 -48 200 22 minecraft:water
execute if score #zs room matches 6 run fill -50 199 23 -49 199 23 minecraft:clay
execute if score #zs room matches 6 run fill -50 200 23 -49 200 23 minecraft:water
execute if score #zs room matches 6 run fill -51 199 24 -50 199 29 minecraft:clay
execute if score #zs room matches 6 run fill -51 200 24 -50 200 29 minecraft:water
execute if score #zs room matches 6 run fill -50 199 30 -49 199 31 minecraft:clay
execute if score #zs room matches 6 run fill -50 200 30 -49 200 31 minecraft:water
execute if score #zs room matches 6 run fill -51 199 32 -50 199 36 minecraft:clay
execute if score #zs room matches 6 run fill -51 200 32 -50 200 36 minecraft:water
execute if score #zs room matches 6 run fill -55 199 35 -54 199 38 minecraft:clay
execute if score #zs room matches 6 run fill -55 200 35 -54 200 38 minecraft:water
execute if score #zs room matches 6 run fill -59 199 36 -56 199 39 minecraft:clay
execute if score #zs room matches 6 run fill -59 200 36 -56 200 39 minecraft:water
execute if score #zs room matches 6 run fill -55 199 39 -55 199 39 minecraft:clay
execute if score #zs room matches 6 run fill -55 200 39 -55 200 39 minecraft:water
execute if score #zs room matches 6 run fill -28 199 47 -27 199 54 minecraft:clay
execute if score #zs room matches 6 run fill -28 200 47 -27 200 54 minecraft:water
execute if score #zs room matches 6 run fill -34 199 48 -29 199 50 minecraft:clay
execute if score #zs room matches 6 run fill -34 200 48 -29 200 50 minecraft:water
execute if score #zs room matches 6 run fill -36 199 49 -35 199 51 minecraft:clay
execute if score #zs room matches 6 run fill -36 200 49 -35 200 51 minecraft:water
execute if score #zs room matches 6 run fill -48 199 55 -43 199 56 minecraft:clay
execute if score #zs room matches 6 run fill -48 200 55 -43 200 56 minecraft:water
execute if score #zs room matches 6 run fill -53 200 34 -53 200 39 minecraft:sand
execute if score #zs room matches 6 run fill -54 200 39 -54 200 40 minecraft:sand
execute if score #zs room matches 6 run fill -59 200 40 -55 200 40 minecraft:sand
execute if score #zs room matches 6 run fill -28 200 46 -27 200 46 minecraft:sand
execute if score #zs room matches 6 run fill -29 200 47 -29 200 47 minecraft:sand
execute if score #zs room matches 6 run fill -29 200 51 -29 200 55 minecraft:sand
execute if score #zs room matches 6 run fill -28 200 55 -27 200 55 minecraft:sand
execute if score #zs room matches 6 run setblock -59 200 39 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock -57 200 37 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock -57 200 38 minecraft:seagrass
execute if score #zs room matches 6 run setblock -56 200 38 minecraft:seagrass
execute if score #zs room matches 6 run setblock -56 200 39 minecraft:seagrass
execute if score #zs room matches 6 run setblock -54 200 36 minecraft:seagrass
execute if score #zs room matches 6 run setblock -51 200 25 minecraft:seagrass
execute if score #zs room matches 6 run setblock -51 200 34 minecraft:seagrass
execute if score #zs room matches 6 run setblock -51 200 36 minecraft:seagrass
execute if score #zs room matches 6 run setblock -50 200 23 minecraft:seagrass
execute if score #zs room matches 6 run setblock -50 200 28 minecraft:seagrass
execute if score #zs room matches 6 run setblock -50 200 29 minecraft:seagrass
execute if score #zs room matches 6 run setblock -50 200 35 minecraft:seagrass
execute if score #zs room matches 6 run setblock -49 200 23 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock -49 200 30 minecraft:seagrass
execute if score #zs room matches 6 run setblock -48 200 56 minecraft:seagrass
execute if score #zs room matches 6 run setblock -43 200 55 minecraft:seagrass
execute if score #zs room matches 6 run setblock -34 200 48 minecraft:seagrass
execute if score #zs room matches 6 run setblock -32 200 48 minecraft:seagrass
execute if score #zs room matches 6 run setblock -29 200 48 minecraft:seagrass
execute if score #zs room matches 6 run setblock -28 200 50 minecraft:seagrass
execute if score #zs room matches 6 positioned -59 201 21 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -51 202 39 run function rlk:room/prop/fo_bench
execute if score #zs room matches 6 positioned -33 201 56 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 6 positioned -59 203 28 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -39 204 47 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -54 202 31 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -41 204 45 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -57 201 43 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 6 positioned -25 201 58 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned -46 201 25 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -56 201 56 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -54 201 49 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -25 201 50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -34 201 54 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -44 201 51 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -57 203 25 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -48 201 47 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -59 203 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -46 201 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -51 202 44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -51 202 39 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -45 201 35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -45 202 40 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -53 202 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -52 201 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -52 202 41 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -43 202 39 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -43 201 37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -29 201 55 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -51 201 53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -26 201 55 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -41 202 49 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -49 201 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -58 201 44 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 run setblock -55 209 26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -55 209 27 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -54 209 26 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -54 208 44 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -53 208 44 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -49 209 44 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -48 209 44 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -44 209 30 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -44 209 32 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -44 209 33 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -43 209 30 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -43 209 32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -43 209 33 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -42 209 30 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -42 209 32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -42 209 33 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -41 208 57 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -40 208 58 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -39 208 58 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -38 208 58 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned -42 201 53 run function rlk:room/prop/fo_tree
return 7
